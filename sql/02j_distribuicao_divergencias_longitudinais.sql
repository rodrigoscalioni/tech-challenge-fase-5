-- Marco 3 — 02j: investigação agregada das divergências longitudinais
-- SOMENTE LEITURA. Não imprime RA, nomes ou linhas individuais.
-- 2025 está fora das junções: seus RAs foram renumerados.
-- A base física Silver é preservada.

-- RESULTADO 1: direção/magnitude das 199 divergências de ano de ingresso em 2023-2024.
WITH pares AS (
  SELECT
    b.ano_ingresso_reportado - a.ano_ingresso_reportado AS diferenca_ano_ingresso
  FROM workspace.passos_magicos.silver_aluno_ano_indicadores_v3 a
  JOIN workspace.passos_magicos.silver_aluno_ano_indicadores_v3 b
    ON a.ra = b.ra
   AND a.dominio_ra = b.dominio_ra
  WHERE a.ano = 2023
    AND b.ano = 2024
    AND a.dominio_ra = 'historico_2022_2024'
    AND a.ano_ingresso_reportado IS NOT NULL
    AND b.ano_ingresso_reportado IS NOT NULL
)
SELECT
  CASE
    WHEN diferenca_ano_ingresso = 0 THEN 'igual'
    WHEN diferenca_ano_ingresso = 1 THEN '2024 = 2023 + 1'
    WHEN diferenca_ano_ingresso > 1 THEN '2024 maior por 2 ou mais'
    WHEN diferenca_ano_ingresso = -1 THEN '2024 = 2023 - 1'
    ELSE '2024 menor por 2 ou mais'
  END AS tipo_variacao,
  COUNT(*) AS pares
FROM pares
GROUP BY
  CASE
    WHEN diferenca_ano_ingresso = 0 THEN 'igual'
    WHEN diferenca_ano_ingresso = 1 THEN '2024 = 2023 + 1'
    WHEN diferenca_ano_ingresso > 1 THEN '2024 maior por 2 ou mais'
    WHEN diferenca_ano_ingresso = -1 THEN '2024 = 2023 - 1'
    ELSE '2024 menor por 2 ou mais'
  END
ORDER BY tipo_variacao;

-- RESULTADO 2: distribuição agregada dos saltos de idade entre anos consecutivos.
WITH base AS (
  SELECT ano, ra, dominio_ra, idade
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
  JOIN base b
    ON a.ra = b.ra
   AND a.dominio_ra = b.dominio_ra
   AND b.ano = a.ano + 1
)
SELECT
  ano_inicial,
  ano_final,
  CASE
    WHEN diferenca_idade IS NULL THEN 'sem comparacao'
    WHEN diferenca_idade < 0 THEN 'idade diminuiu'
    WHEN diferenca_idade = 0 THEN 'mesma idade'
    WHEN diferenca_idade = 1 THEN 'aumentou 1 ano'
    WHEN diferenca_idade = 2 THEN 'aumentou 2 anos'
    ELSE 'aumentou mais de 2 anos'
  END AS variacao_idade,
  COUNT(*) AS pares
FROM pares
GROUP BY ano_inicial, ano_final,
  CASE
    WHEN diferenca_idade IS NULL THEN 'sem comparacao'
    WHEN diferenca_idade < 0 THEN 'idade diminuiu'
    WHEN diferenca_idade = 0 THEN 'mesma idade'
    WHEN diferenca_idade = 1 THEN 'aumentou 1 ano'
    WHEN diferenca_idade = 2 THEN 'aumentou 2 anos'
    ELSE 'aumentou mais de 2 anos'
  END
ORDER BY ano_inicial, variacao_idade;
