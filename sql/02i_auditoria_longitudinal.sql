-- Fase 5 — Auditoria longitudinal da Silver v3 (2022–2024)
-- SOMENTE LEITURA. Respostas agregadas, sem RAs nem nomes de estudantes.
-- NUNCA cruzar RA de 2025 com 2022–2024: ele foi renumerado.
-- Interpretação: divergências sinalizam revisão, não confirmam erros individuais.

-- RESULTADO 1: interseções por RA entre 2022, 2023 e 2024.
WITH por_ra AS (
  SELECT ra,
    MAX(CASE WHEN ano = 2022 THEN 1 ELSE 0 END) AS em_2022,
    MAX(CASE WHEN ano = 2023 THEN 1 ELSE 0 END) AS em_2023,
    MAX(CASE WHEN ano = 2024 THEN 1 ELSE 0 END) AS em_2024
  FROM workspace.passos_magicos.silver_aluno_ano_indicadores_v3
  WHERE ano BETWEEN 2022 AND 2024
    AND dominio_ra = 'historico_2022_2024'
  GROUP BY ra
)
SELECT
  SUM(CASE WHEN em_2022 = 1 AND em_2023 = 1 THEN 1 ELSE 0 END)
    AS ra_comum_2022_2023,
  SUM(CASE WHEN em_2023 = 1 AND em_2024 = 1 THEN 1 ELSE 0 END)
    AS ra_comum_2023_2024,
  SUM(CASE WHEN em_2022 = 1 AND em_2024 = 1 THEN 1 ELSE 0 END)
    AS ra_comum_2022_2024,
  SUM(CASE WHEN em_2022 = 1 AND em_2023 = 1 AND em_2024 = 1
           THEN 1 ELSE 0 END)
    AS ra_presente_nos_tres_anos
FROM por_ra;

-- RESULTADO 2: flags de consistência em pares anuais consecutivos.
-- Idade igual ou diferente de +1 pode ser explicada por datas de avaliação;
-- apenas saltos negativos ou superiores a +2 são rotulados como mais atípicos.
WITH base AS (
  SELECT ra, ano, idade, genero_padronizado, ano_ingresso_reportado
  FROM workspace.passos_magicos.silver_aluno_ano_indicadores_v3
  WHERE ano BETWEEN 2022 AND 2024
    AND dominio_ra = 'historico_2022_2024'
),
pares AS (
  SELECT
    a.ano AS ano_inicial, b.ano AS ano_final,
    a.idade AS idade_inicial, b.idade AS idade_final,
    a.genero_padronizado AS genero_inicial,
    b.genero_padronizado AS genero_final,
    a.ano_ingresso_reportado AS ingresso_inicial,
    b.ano_ingresso_reportado AS ingresso_final
  FROM base a
  JOIN base b ON a.ra = b.ra AND b.ano = a.ano + 1
)
SELECT ano_inicial, ano_final,
  COUNT(*) AS ra_em_comum,
  SUM(CASE WHEN idade_inicial IS NOT NULL AND idade_final IS NOT NULL
           THEN 1 ELSE 0 END) AS pares_com_idade,
  SUM(CASE WHEN idade_inicial IS NOT NULL AND idade_final IS NOT NULL
           AND idade_final - idade_inicial <> 1
           THEN 1 ELSE 0 END) AS variacao_idade_diferente_de_1,
  SUM(CASE WHEN idade_inicial IS NOT NULL AND idade_final IS NOT NULL
           AND (idade_final - idade_inicial < 0
                OR idade_final - idade_inicial > 2)
           THEN 1 ELSE 0 END) AS variacao_idade_atipica,
  SUM(CASE WHEN genero_inicial IS NOT NULL AND genero_final IS NOT NULL
           THEN 1 ELSE 0 END) AS pares_com_genero,
  SUM(CASE WHEN genero_inicial IS NOT NULL AND genero_final IS NOT NULL
           AND genero_inicial <> genero_final
           THEN 1 ELSE 0 END) AS genero_divergente,
  SUM(CASE WHEN ingresso_inicial IS NOT NULL AND ingresso_final IS NOT NULL
           THEN 1 ELSE 0 END) AS pares_com_ano_ingresso,
  SUM(CASE WHEN ingresso_inicial IS NOT NULL AND ingresso_final IS NOT NULL
           AND ingresso_inicial <> ingresso_final
           THEN 1 ELSE 0 END) AS ano_ingresso_divergente
FROM pares
GROUP BY ano_inicial, ano_final
ORDER BY ano_inicial;
