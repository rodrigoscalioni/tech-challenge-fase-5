-- Marco 3: proposta de mapeamento de fases, SEM modificar Silver v1.
-- Visão analítica individual de uso restrito; NÃO expor diretamente ao Genie.
-- CREATE VIEW falha se o objeto existir, evitando substituição silenciosa.
CREATE VIEW workspace.passos_magicos.silver_aluno_ano_fases_v2 AS
WITH origem AS (
  SELECT
    *,
    UPPER(TRIM(fase_original)) AS texto_fase_v2,
    TRY_CAST(REGEXP_EXTRACT(UPPER(TRIM(fase_original)), '^([0-9]+)', 1) AS INT)
      AS prefixo_numerico_v2
  FROM workspace.passos_magicos.silver_aluno_ano
),
mapeada AS (
  SELECT
    *,
    CASE
      WHEN texto_fase_v2 = 'ALFA' THEN 0
      WHEN ano = 2022 AND texto_fase_v2 RLIKE '^[0-7]$' THEN prefixo_numerico_v2
      WHEN ano = 2023 AND texto_fase_v2 RLIKE '^FASE [1-8]$'
        THEN TRY_CAST(REGEXP_EXTRACT(texto_fase_v2, '^FASE ([1-8])$', 1) AS INT)
      WHEN ano = 2024 AND texto_fase_v2 RLIKE '^([1-9])([A-Z])?$'
        THEN prefixo_numerico_v2
      WHEN ano = 2025 AND texto_fase_v2 RLIKE '^([1-9]|10|11)[A-Z]$'
        THEN prefixo_numerico_v2
      ELSE NULL
    END AS fase_nivel_v2
  FROM origem
)
SELECT
  * EXCEPT(texto_fase_v2, prefixo_numerico_v2),
  CASE WHEN fase_nivel_v2 = 0 THEN 'ALFA'
       WHEN fase_nivel_v2 IS NOT NULL THEN CONCAT('FASE ', CAST(fase_nivel_v2 AS STRING))
       ELSE NULL END AS fase_padronizada_v2,
  CASE WHEN fase_nivel_v2 IS NULL THEN 'revisar_codigo'
       ELSE 'mapeada_com_evidencia' END AS status_mapeamento_fase_v2
FROM mapeada;

-- Conferência SOMENTE agregada.
SELECT ano,
       COUNT(*) AS total,
       SUM(CASE WHEN status_mapeamento_fase_v2 = 'mapeada_com_evidencia' THEN 1 ELSE 0 END) AS mapeados,
       SUM(CASE WHEN status_mapeamento_fase_v2 = 'revisar_codigo' THEN 1 ELSE 0 END) AS revisar
FROM workspace.passos_magicos.silver_aluno_ano_fases_v2
GROUP BY ano ORDER BY ano;
