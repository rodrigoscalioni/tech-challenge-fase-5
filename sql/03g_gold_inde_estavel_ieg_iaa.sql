-- Marco 4 — 03g: INDE estável e mudanças de IEG/IAA na mesma coorte
-- APENAS agregados; nenhum RA, nome ou registro individual na visão Gold.
-- Mantém todas as tabelas e views anteriores intactas; CREATE VIEW sem OR REPLACE.
-- 2025 EXCLUÍDO: RA renumerado, sem vínculo longitudinal seguro.
-- IAA em 2024 usa o valor analítico v3 já auditado.
--
-- Definição de INDE estável: diferença entre MAIOR e MENOR INDE
-- dos três anos <= limiar de 0,10 / 0,25 / 0,50 ponto.
-- Os limiares são testes de sensibilidade; NÃO categorias oficiais da ONG.
-- Aumento de IEG/IAA: comparação 2024 versus 2022, primeiro > 0
-- (qualquer crescimento), depois >= 0,50 (mudança maior).
-- Sem equivalência metodológica comprovada, NÃO inferir impacto causal.

CREATE VIEW workspace.passos_magicos.gold_inde_estavel_ieg_iaa AS
WITH historico AS (
  SELECT
    ra, ano, inde, ieg, iaa_analitico_v3 AS iaa
  FROM workspace.passos_magicos.silver_aluno_ano_indicadores_v3
  WHERE dominio_ra = 'historico_2022_2024'
    AND ano BETWEEN 2022 AND 2024
),
por_ra AS (
  SELECT ra,
    COUNT(DISTINCT ano) AS anos_presentes,
    MAX(CASE WHEN ano = 2022 THEN inde END) AS inde_2022,
    MAX(CASE WHEN ano = 2023 THEN inde END) AS inde_2023,
    MAX(CASE WHEN ano = 2024 THEN inde END) AS inde_2024,
    MAX(CASE WHEN ano = 2022 THEN ieg END) AS ieg_2022,
    MAX(CASE WHEN ano = 2023 THEN ieg END) AS ieg_2023,
    MAX(CASE WHEN ano = 2024 THEN ieg END) AS ieg_2024,
    MAX(CASE WHEN ano = 2022 THEN iaa END) AS iaa_2022,
    MAX(CASE WHEN ano = 2023 THEN iaa END) AS iaa_2023,
    MAX(CASE WHEN ano = 2024 THEN iaa END) AS iaa_2024
  FROM historico
  GROUP BY ra
),
coorte_completa AS (
  SELECT
    GREATEST(inde_2022, inde_2023, inde_2024)
      - LEAST(inde_2022, inde_2023, inde_2024) AS amplitude_inde,
    ieg_2024 - ieg_2022 AS delta_ieg,
    iaa_2024 - iaa_2022 AS delta_iaa
  FROM por_ra
  WHERE anos_presentes = 3
    AND inde_2022 IS NOT NULL AND inde_2023 IS NOT NULL AND inde_2024 IS NOT NULL
    AND ieg_2022 IS NOT NULL AND ieg_2023 IS NOT NULL AND ieg_2024 IS NOT NULL
    AND iaa_2022 IS NOT NULL AND iaa_2023 IS NOT NULL AND iaa_2024 IS NOT NULL
),
limiares AS (
  SELECT CAST(0.10 AS DOUBLE) AS limiar_inde
  UNION ALL SELECT CAST(0.25 AS DOUBLE)
  UNION ALL SELECT CAST(0.50 AS DOUBLE)
),
por_limiar AS (
  SELECT
    l.limiar_inde,
    COUNT(*) AS coorte_total,
    SUM(CASE WHEN c.amplitude_inde <= l.limiar_inde THEN 1 ELSE 0 END) AS n_inde_estavel,
    SUM(CASE WHEN c.amplitude_inde <= l.limiar_inde AND c.delta_ieg > 0 THEN 1 ELSE 0 END) AS n_ieg_aumentou,
    SUM(CASE WHEN c.amplitude_inde <= l.limiar_inde AND c.delta_iaa > 0 THEN 1 ELSE 0 END) AS n_iaa_aumentou,
    SUM(CASE WHEN c.amplitude_inde <= l.limiar_inde AND (c.delta_ieg > 0 OR c.delta_iaa > 0) THEN 1 ELSE 0 END) AS n_ao_menos_um_aumentou,
    SUM(CASE WHEN c.amplitude_inde <= l.limiar_inde AND c.delta_ieg > 0 AND c.delta_iaa > 0 THEN 1 ELSE 0 END) AS n_ambos_aumentaram,
    SUM(CASE WHEN c.amplitude_inde <= l.limiar_inde AND c.delta_ieg >= 0.5 THEN 1 ELSE 0 END) AS n_ieg_aumentou_meio_ponto,
    SUM(CASE WHEN c.amplitude_inde <= l.limiar_inde AND c.delta_iaa >= 0.5 THEN 1 ELSE 0 END) AS n_iaa_aumentou_meio_ponto,
    ROUND(AVG(CASE WHEN c.amplitude_inde <= l.limiar_inde THEN c.delta_ieg END), 4) AS delta_medio_ieg,
    ROUND(AVG(CASE WHEN c.amplitude_inde <= l.limiar_inde THEN c.delta_iaa END), 4) AS delta_medio_iaa
  FROM limiares l CROSS JOIN coorte_completa c
  GROUP BY l.limiar_inde
)
SELECT
  limiar_inde,
  coorte_total, n_inde_estavel,
  ROUND(100.0 * n_inde_estavel / coorte_total, 2) AS pct_inde_estavel,
  n_ieg_aumentou, n_iaa_aumentou,
  n_ao_menos_um_aumentou, n_ambos_aumentaram,
  n_ieg_aumentou_meio_ponto, n_iaa_aumentou_meio_ponto,
  ROUND(100.0 * n_ieg_aumentou / n_inde_estavel, 2) AS pct_ieg_aumentou_entre_estaveis,
  ROUND(100.0 * n_iaa_aumentou / n_inde_estavel, 2) AS pct_iaa_aumentou_entre_estaveis,
  delta_medio_ieg, delta_medio_iaa
FROM por_limiar
WHERE n_inde_estavel >= 10;

-- Resultado 2: em condições normais, até três linhas, uma por limiar.
-- Se algum grupo tiver menos de dez integrantes, ele é omitido.
-- Conferir coorte_total=434. NÃO presumir tamanho do grupo "estável".
-- Não conectar esta view diretamente ao Genie ou publicar para terceiros
-- sem revisão de pequenas contagens, permissões e comparabilidade metodológica.
SELECT *
FROM workspace.passos_magicos.gold_inde_estavel_ieg_iaa
ORDER BY limiar_inde;
