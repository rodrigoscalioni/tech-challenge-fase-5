-- Marco 4 — 03b: Gold agregada por ano e fase pedagógica
-- FONTE: Silver v3 restrita com fases v2 e valores ajustados de IAA/IPV.
-- NÃO une alunos entre anos; 2025 não tem vínculo longitudinal confiável por RA.
-- NÃO traz RA, nome, dados de psicologia, escola ou registros individuais.
-- Regra de proteção: omitir grupos com menos de 10 alunos e NÃO publicar
-- médias baseadas em menos de 10 valores válidos. Revisar política antes de liberar.
-- CREATE VIEW sem OR REPLACE: não sobrescreve uma visão existente.

CREATE VIEW workspace.passos_magicos.gold_indicadores_fase AS
WITH grupos AS (
  SELECT
    ano,
    fase_nivel_v2 AS fase_nivel,
    fase_padronizada_v2 AS fase,
    COUNT(*) AS estudantes_avaliados,
    COUNT(inde) AS inde_n, ROUND(AVG(inde), 4) AS inde_media_calc,
    COUNT(ian) AS ian_n, ROUND(AVG(ian), 4) AS ian_media_calc,
    COUNT(ida) AS ida_n, ROUND(AVG(ida), 4) AS ida_media_calc,
    COUNT(ieg) AS ieg_n, ROUND(AVG(ieg), 4) AS ieg_media_calc,
    COUNT(iaa_analitico_v3) AS iaa_n, ROUND(AVG(iaa_analitico_v3), 4) AS iaa_media_calc,
    COUNT(ips) AS ips_n, ROUND(AVG(ips), 4) AS ips_media_calc,
    COUNT(ipp) AS ipp_n, ROUND(AVG(ipp), 4) AS ipp_media_calc,
    COUNT(ipv_analitico_v3) AS ipv_n, ROUND(AVG(ipv_analitico_v3), 4) AS ipv_media_calc,
    COUNT(matematica) AS matematica_n, ROUND(AVG(matematica), 4) AS matematica_media_calc,
    COUNT(portugues) AS portugues_n, ROUND(AVG(portugues), 4) AS portugues_media_calc,
    COUNT(ingles) AS ingles_n, ROUND(AVG(ingles), 4) AS ingles_media_calc,
    SUM(CASE WHEN flag_iaa_tolerancia_v3 THEN 1 ELSE 0 END) AS iaa_ajustes,
    SUM(CASE WHEN flag_ipv_tolerancia_v3 THEN 1 ELSE 0 END) AS ipv_ajustes
  FROM workspace.passos_magicos.silver_aluno_ano_indicadores_v3
  WHERE fase_nivel_v2 IS NOT NULL
  GROUP BY ano, fase_nivel_v2, fase_padronizada_v2
)
SELECT
  ano, fase_nivel, fase, estudantes_avaliados,
  inde_n, CASE WHEN inde_n >= 10 THEN inde_media_calc END AS inde_media,
  ROUND(100.0 * inde_n / estudantes_avaliados, 2) AS inde_cobertura_pct,
  ian_n, CASE WHEN ian_n >= 10 THEN ian_media_calc END AS ian_media,
  ida_n, CASE WHEN ida_n >= 10 THEN ida_media_calc END AS ida_media,
  ieg_n, CASE WHEN ieg_n >= 10 THEN ieg_media_calc END AS ieg_media,
  iaa_n, CASE WHEN iaa_n >= 10 THEN iaa_media_calc END AS iaa_media,
  ips_n, CASE WHEN ips_n >= 10 THEN ips_media_calc END AS ips_media,
  ipp_n, CASE WHEN ipp_n >= 10 THEN ipp_media_calc END AS ipp_media,
  ipv_n, CASE WHEN ipv_n >= 10 THEN ipv_media_calc END AS ipv_media,
  matematica_n, CASE WHEN matematica_n >= 10 THEN matematica_media_calc END AS matematica_media,
  portugues_n, CASE WHEN portugues_n >= 10 THEN portugues_media_calc END AS portugues_media,
  ingles_n, CASE WHEN ingles_n >= 10 THEN ingles_media_calc END AS ingles_media,
  iaa_ajustes, ipv_ajustes
FROM grupos
WHERE estudantes_avaliados >= 10;

-- Resultado 2: validação agregada, comparável aos totais da Gold anual.
-- Totais por ano esperados: 860, 1014, 1156, 1062.
-- Se a soma for menor, investigar fases ausentes ou grupos abaixo do limiar.
SELECT
  ano,
  COUNT(*) AS fases_publicadas,
  SUM(estudantes_avaliados) AS estudantes_total,
  SUM(inde_n) AS inde_n_total,
  SUM(iaa_n) AS iaa_n_total,
  SUM(ipv_n) AS ipv_n_total,
  SUM(ingles_n) AS ingles_n_total,
  SUM(iaa_ajustes) AS iaa_ajustes_total,
  SUM(ipv_ajustes) AS ipv_ajustes_total
FROM workspace.passos_magicos.gold_indicadores_fase
GROUP BY ano
ORDER BY ano;
