-- 02e — detalhamento dos status não válidos dos indicadores da Silver
-- Somente leitura. Exibe resultados agregados; não mostra identificadores individuais.
-- Cada registro da Silver produz uma linha por indicador, via STACK.
-- IPP em 2022 é indisponibilidade estrutural (não registrar como falha do estudante).
-- A soma dos status "fora_escala" aqui poderá superar 148:
-- 148 são registros aluno-ano com ao menos um indicador nessa condição.

WITH status_por_indicador AS (
  SELECT
    ano,
    indicador,
    status
  FROM workspace.passos_magicos.silver_aluno_ano
  LATERAL VIEW STACK(
    11,
    'INDE', inde_status,
    'IAA', iaa_status,
    'IEG', ieg_status,
    'IPS', ips_status,
    'IPP', ipp_status,
    'IDA', ida_status,
    'IPV', ipv_status,
    'IAN', ian_status,
    'Matemática', matematica_status,
    'Português', portugues_status,
    'Inglês', ingles_status
  ) indicadores AS indicador, status
)
SELECT
  ano,
  indicador,
  COALESCE(status, 'status_nulo') AS situacao,
  COUNT(*) AS quantidade
FROM status_por_indicador
WHERE status IS NULL OR status <> 'valido'
GROUP BY ano, indicador, COALESCE(status, 'status_nulo')
ORDER BY ano, indicador, situacao;
