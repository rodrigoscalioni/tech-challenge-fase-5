-- Marco 4 — 03d: coorte fixa de INDE nos três anos (2022, 2023, 2024).
-- SOMENTE coorte histórica, pois RA de 2025 foi renumerado.
-- CREATE VIEW cria agregados (uma linha), sem nomes, RA ou registros individuais.
-- Não modifica 03a/03b/03c nem Silver; não faz imputações de valores ausentes.
-- Médias e variações calculadas apenas entre RAs com INDE válido nos três anos.
-- Interpretação descritiva: viés de seleção e diferenças de metodologia permanecem.

CREATE VIEW workspace.passos_magicos.gold_inde_coorte_fixa_2022_2024 AS
WITH base AS (
    SELECT ra, ano, inde
    FROM workspace.passos_magicos.silver_aluno_ano_indicadores_v3
    WHERE dominio_ra = 'historico_2022_2024'
      AND ano IN (2022, 2023, 2024)
),
por_ra AS (
    SELECT ra,
           COUNT(DISTINCT ano) AS anos_observados,
           MAX(CASE WHEN ano = 2022 THEN inde END) AS inde_2022,
           MAX(CASE WHEN ano = 2023 THEN inde END) AS inde_2023,
           MAX(CASE WHEN ano = 2024 THEN inde END) AS inde_2024
    FROM base
    GROUP BY ra
),
coorte AS (
    SELECT inde_2022, inde_2023, inde_2024
    FROM por_ra
    WHERE anos_observados = 3
),
completos AS (
    SELECT * FROM coorte
    WHERE inde_2022 IS NOT NULL
      AND inde_2023 IS NOT NULL
      AND inde_2024 IS NOT NULL
),
quantidade AS (
    SELECT COUNT(*) AS ras_presentes_nos_tres_anos FROM coorte
),
metricas AS (
    SELECT
        COUNT(*) AS ras_inde_valido_nos_tres_anos,
        ROUND(AVG(inde_2022), 4) AS inde_media_2022,
        ROUND(AVG(inde_2023), 4) AS inde_media_2023,
        ROUND(AVG(inde_2024), 4) AS inde_media_2024,
        ROUND(AVG(inde_2023 - inde_2022), 4) AS variacao_2022_2023,
        ROUND(AVG(inde_2024 - inde_2023), 4) AS variacao_2023_2024,
        ROUND(AVG(inde_2024 - inde_2022), 4) AS variacao_2022_2024,
        SUM(CASE WHEN inde_2023 > inde_2022 THEN 1 ELSE 0 END) AS aumentaram_2022_2023,
        SUM(CASE WHEN inde_2024 > inde_2023 THEN 1 ELSE 0 END) AS aumentaram_2023_2024,
        SUM(CASE WHEN inde_2024 > inde_2022 THEN 1 ELSE 0 END) AS aumentaram_2022_2024
    FROM completos
)
SELECT quantidade.*, metricas.*
FROM quantidade CROSS JOIN metricas;

-- Resultado 2: conferir total de RAs (468) e número com 3 INDEs válidos.
-- Nunca estimar resultados sem execução.
SELECT *
FROM workspace.passos_magicos.gold_inde_coorte_fixa_2022_2024;
