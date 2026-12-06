-- Fase 5 — 02j: detalhar ano de ingresso e diferença de idade entre anos
-- Consultas apenas de LEITURA e saída agregada: nenhuma linha individual/RA.
-- Avaliação de identidade APENAS 2022–2024; RA de 2025 foi renumerado.
--
-- Hipóteses de negócio:
-- (a) Delta de idade entre 0 e +2 anos é plausível por datas de registro diferentes,
--     mas não é prova de consistência perfeita. Menor que 0 ou maior que +2 pede revisão.
-- (b) Mudança de ano de ingresso de +1 ou +2 pode representar reingresso OU
--     atualização/correção cadastral. Não classificar automaticamente como reingresso.
-- (c) Valores originais não são modificados.
--
-- RESULTADO 1: separar +1 e +2 (e -1 e -2) no ano de ingresso 2023→2024.
WITH pares AS (
  SELECT
    b.ano_ingresso_reportado - a.ano_ingresso_reportado AS diferenca_ano_ingresso
  FROM workspace.passos_magicos.silver_aluno_ano_indicadores_v3 a
  JOIN workspace.passos_magicos.silver_aluno_ano_indicadores_v3 b
    ON a.ra = b.ra AND a.dominio_ra = b.dominio_ra
  WHERE a.ano = 2023
    AND b.ano = 2024
    AND a.dominio_ra = 'historico_2022_2024'
    AND a.ano_ingresso_reportado IS NOT NULL
    AND b.ano_ingresso_reportado IS NOT NULL
),
classificados AS (
  SELECT CASE
    WHEN diferenca_ano_ingresso < -2 THEN 'menor_por_3_ou_mais'
    WHEN diferenca_ano_ingresso = -2 THEN 'menor_por_2'
    WHEN diferenca_ano_ingresso = -1 THEN 'menor_por_1'
    WHEN diferenca_ano_ingresso = 0 THEN 'sem_mudanca'
    WHEN diferenca_ano_ingresso = 1 THEN 'maior_por_1'
    WHEN diferenca_ano_ingresso = 2 THEN 'maior_por_2'
    ELSE 'maior_por_3_ou_mais'
  END AS diferenca_ingresso FROM pares
)
SELECT diferenca_ingresso, COUNT(*) AS pares
FROM classificados
GROUP BY diferenca_ingresso
ORDER BY diferenca_ingresso;

-- RESULTADO 2: variação de idade entre pares anuais consecutivos.
-- 0, +1, +2: plausíveis e aceitos provisoriamente; fora da faixa: revisar.
WITH base AS (
  SELECT ra, dominio_ra, ano, idade
  FROM workspace.passos_magicos.silver_aluno_ano_indicadores_v3
  WHERE ano BETWEEN 2022 AND 2024
    AND dominio_ra = 'historico_2022_2024'
),
pares AS (
  SELECT
    a.ano AS ano_inicial,
    b.ano AS ano_final,
    b.idade - a.idade AS diferenca_idade
  FROM base a
  JOIN base b ON a.ra = b.ra
             AND a.dominio_ra = b.dominio_ra
             AND b.ano = a.ano + 1
),
classificados AS (
  SELECT ano_inicial, ano_final,
    CASE
      WHEN diferenca_idade IS NULL THEN 'sem_comparacao'
      WHEN diferenca_idade < 0 THEN 'atipica_idade_diminuiu'
      WHEN diferenca_idade = 0 THEN 'plausivel_mesma_idade'
      WHEN diferenca_idade = 1 THEN 'plausivel_aumentou_1'
      WHEN diferenca_idade = 2 THEN 'plausivel_aumentou_2'
      ELSE 'atipica_aumentou_mais_de_2'
    END AS classificacao_idade
  FROM pares
)
SELECT ano_inicial, ano_final, classificacao_idade, COUNT(*) AS pares
FROM classificados
GROUP BY ano_inicial, ano_final, classificacao_idade
ORDER BY ano_inicial, classificacao_idade;
