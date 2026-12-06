-- Marco 3 — Auditoria 02g: impacto de tolerância hipotética para IPV 2023 e IAA 2024
-- Consultas somente leitura: SEM alterar dados, tabelas ou views.
-- Não mostrar informações individuais ou valores brutos por RA.
-- A tolerância é somente para análise de sensibilidade, NÃO regra aprovada de qualidade.

-- Resultado 1: magnitude dos 148 valores fora da escala.
WITH anomalias AS (
  SELECT 2023 AS ano, 'IPV' AS indicador,
         TRY_CAST(REPLACE(TRIM(ipv_original), ',', '.') AS DOUBLE) AS nota
  FROM workspace.passos_magicos.silver_aluno_ano
  WHERE ano = 2023 AND ipv_status = 'fora_escala'
  UNION ALL
  SELECT 2024, 'IAA',
         TRY_CAST(REPLACE(TRIM(iaa_original), ',', '.') AS DOUBLE)
  FROM workspace.passos_magicos.silver_aluno_ano
  WHERE ano = 2024 AND iaa_status = 'fora_escala'
)
SELECT
  ano, indicador, COUNT(*) AS ocorrencias,
  ROUND(MIN(nota), 9) AS menor_valor,
  ROUND(MAX(nota), 9) AS maior_valor,
  ROUND(AVG(nota - 10), 9) AS excesso_medio,
  SUM(CASE WHEN nota > 10 AND nota <= 10.005 THEN 1 ELSE 0 END) AS ate_10_005,
  SUM(CASE WHEN nota > 10.005 AND nota <= 10.01 THEN 1 ELSE 0 END) AS de_10_005_a_10_01,
  SUM(CASE WHEN nota > 10.01 AND nota <= 10.05 THEN 1 ELSE 0 END) AS de_10_01_a_10_05
FROM anomalias
GROUP BY ano, indicador
ORDER BY ano, indicador;

-- Resultado 2: quanto mudariam as médias anuais se os valores (10, 10,05]
-- fossem incorporados, apenas num cenário hipotético, como nota 10?
WITH indicadores AS (
  SELECT 2023 AS ano, 'IPV' AS indicador, ipv_status AS status,
         TRY_CAST(REPLACE(TRIM(ipv_original), ',', '.') AS DOUBLE) AS nota
  FROM workspace.passos_magicos.silver_aluno_ano WHERE ano = 2023
  UNION ALL
  SELECT 2024, 'IAA', iaa_status,
         TRY_CAST(REPLACE(TRIM(iaa_original), ',', '.') AS DOUBLE)
  FROM workspace.passos_magicos.silver_aluno_ano WHERE ano = 2024
), cenarios AS (
  SELECT ano, indicador,
    SUM(CASE WHEN status = 'valido' THEN 1 ELSE 0 END) AS n_estrito,
    SUM(CASE WHEN status = 'fora_escala' AND nota > 10 AND nota <= 10.05
             THEN 1 ELSE 0 END) AS n_candidatos,
    AVG(CASE WHEN status = 'valido' THEN nota END) AS media_estrita,
    AVG(CASE WHEN status = 'valido' THEN nota
             WHEN status = 'fora_escala' AND nota > 10 AND nota <= 10.05 THEN 10.0
             ELSE NULL END) AS media_hipotetica
  FROM indicadores GROUP BY ano, indicador
)
SELECT ano, indicador, n_estrito, n_candidatos,
       ROUND(media_estrita, 6) AS media_estrita,
       ROUND(media_hipotetica, 6) AS media_hipotetica,
       ROUND(media_hipotetica - media_estrita, 6) AS variacao_da_media
FROM cenarios ORDER BY ano, indicador;
