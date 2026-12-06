-- Fase 5, Marco 3 — 02h: teto analítico auditável para pequenos excessos
-- Execute somente uma vez no SQL Editor. Não apaga nem altera Bronze/Silver v1/v2.
-- Esta VIEW contém dados aluno-ano e RA: USO RESTRITO; NÃO vincular diretamente ao Genie.
-- Comparação com DECIMAL evita diferenças de float no limite 10,01.
-- Política aprovada para o projeto (não é retificação da ONG):
-- IPV/2023 e IAA/2024, status fora_escala e valor em (10;10,01] => teto 10.
-- A execução falhará se a visão com este nome já existir; nunca substituir silenciosamente.

CREATE VIEW workspace.passos_magicos.silver_aluno_ano_indicadores_v3 AS
WITH origem AS (
  SELECT *,
    TRY_CAST(REPLACE(TRIM(ipv_original), ',', '.') AS DECIMAL(18,6)) AS ipv_bruto_decimal_v3,
    TRY_CAST(REPLACE(TRIM(iaa_original), ',', '.') AS DECIMAL(18,6)) AS iaa_bruto_decimal_v3
  FROM workspace.passos_magicos.silver_aluno_ano_fases_v2
),
validacao AS (
  SELECT *,
    CASE WHEN ano = 2023
       AND ipv_status = 'fora_escala'
       AND ipv_bruto_decimal_v3 > CAST(10 AS DECIMAL(18,6))
       AND ipv_bruto_decimal_v3 <= CAST(10.01 AS DECIMAL(18,6))
       THEN TRUE ELSE FALSE END AS flag_ipv_tolerancia_v3,
    CASE WHEN ano = 2024
       AND iaa_status = 'fora_escala'
       AND iaa_bruto_decimal_v3 > CAST(10 AS DECIMAL(18,6))
       AND iaa_bruto_decimal_v3 <= CAST(10.01 AS DECIMAL(18,6))
       THEN TRUE ELSE FALSE END AS flag_iaa_tolerancia_v3
  FROM origem
)
SELECT
  * EXCEPT (ipv_bruto_decimal_v3, iaa_bruto_decimal_v3),
  CASE WHEN flag_ipv_tolerancia_v3 THEN CAST(10 AS DOUBLE)
       ELSE ipv END AS ipv_analitico_v3,
  CASE WHEN flag_iaa_tolerancia_v3 THEN CAST(10 AS DOUBLE)
       ELSE iaa END AS iaa_analitico_v3,
  CASE WHEN flag_ipv_tolerancia_v3 THEN 'ajustado_teto_10'
       ELSE ipv_status END AS ipv_status_analitico_v3,
  CASE WHEN flag_iaa_tolerancia_v3 THEN 'ajustado_teto_10'
       ELSE iaa_status END AS iaa_status_analitico_v3
FROM validacao;

-- Resultado esperado: 4092 linhas, IPV/2023 com 26 ajustes,
-- IAA/2024 com 122 ajustes, nenhum em outros anos.
-- As contagens de indicadores válidos passam de 912 para 938 (IPV/2023)
-- e de 932 para 1054 (IAA/2024).
SELECT
  ano,
  COUNT(*) AS total_registros,
  SUM(CASE WHEN flag_ipv_tolerancia_v3 THEN 1 ELSE 0 END) AS ipv_ajustados,
  SUM(CASE WHEN flag_iaa_tolerancia_v3 THEN 1 ELSE 0 END) AS iaa_ajustados,
  COUNT(ipv_analitico_v3) AS ipv_validos_com_tolerancia,
  COUNT(iaa_analitico_v3) AS iaa_validos_com_tolerancia
FROM workspace.passos_magicos.silver_aluno_ano_indicadores_v3
GROUP BY ano
ORDER BY ano;
