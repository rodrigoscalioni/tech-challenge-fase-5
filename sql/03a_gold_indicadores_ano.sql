-- Marco 4 — primeira visão Gold anual (agregada e sem dados individuais)
-- Fonte: visão Silver v3 já validada. Não realiza joins entre estudantes de anos diferentes.
-- A leitura não inclui RA, nomes, dados de psicologia nem dados escolares individuais.
-- Médias são descritivas do conjunto avaliado em cada ano e não indicam causalidade.
-- CREATE VIEW sem OR REPLACE: falha se o objeto já existir.
-- Para cada indicador, publique o N de valores analíticos que contribuem à média.
-- IAA e IPV usam valor ajustado v3, preservando o valor bruto na Silver restrita.

CREATE VIEW workspace.passos_magicos.gold_indicadores_ano AS
SELECT
  ano,
  COUNT(*) AS estudantes_avaliados,
  COUNT(inde) AS inde_n,
  ROUND(AVG(inde), 4) AS inde_media,
  COUNT(ian) AS ian_n,
  ROUND(AVG(ian), 4) AS ian_media,
  COUNT(ida) AS ida_n,
  ROUND(AVG(ida), 4) AS ida_media,
  COUNT(ieg) AS ieg_n,
  ROUND(AVG(ieg), 4) AS ieg_media,
  COUNT(iaa_analitico_v3) AS iaa_n,
  ROUND(AVG(iaa_analitico_v3), 4) AS iaa_media,
  COUNT(ips) AS ips_n,
  ROUND(AVG(ips), 4) AS ips_media,
  COUNT(ipp) AS ipp_n,
  ROUND(AVG(ipp), 4) AS ipp_media,
  COUNT(ipv_analitico_v3) AS ipv_n,
  ROUND(AVG(ipv_analitico_v3), 4) AS ipv_media,
  COUNT(matematica) AS matematica_n,
  ROUND(AVG(matematica), 4) AS matematica_media,
  COUNT(portugues) AS portugues_n,
  ROUND(AVG(portugues), 4) AS portugues_media,
  COUNT(ingles) AS ingles_n,
  ROUND(AVG(ingles), 4) AS ingles_media,
  SUM(CASE WHEN flag_iaa_tolerancia_v3 THEN 1 ELSE 0 END) AS iaa_ajustes,
  SUM(CASE WHEN flag_ipv_tolerancia_v3 THEN 1 ELSE 0 END) AS ipv_ajustes,
  SUM(CASE WHEN fase_nivel_v2 IS NULL THEN 1 ELSE 0 END) AS fase_sem_mapeamento
FROM workspace.passos_magicos.silver_aluno_ano_indicadores_v3
GROUP BY ano;

-- Segunda consulta: validar contagens de 2022 a 2025 após criar a Gold.
SELECT ano, estudantes_avaliados, inde_n, inde_media,
       iaa_n, iaa_media, ipv_n, ipv_media,
       ipp_n, ingles_n, iaa_ajustes, ipv_ajustes, fase_sem_mapeamento
FROM workspace.passos_magicos.gold_indicadores_ano
ORDER BY ano;
