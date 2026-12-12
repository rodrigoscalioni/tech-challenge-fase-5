-- Marco 4, 03f — IEG e IAA ao longo da mesma coorte: 2022 a 2024
-- Este é um diagnóstico de desenvolvimento multidimensional, não uma medida causal.
-- Execute uma vez no SQL Editor: CREATE VIEW (Gold agregada) e SELECT de conferência.
-- Fonte Silver v3 restrita; a visão final publica apenas três agregados anuais.
-- Não exibir nem exportar RA, nome, avaliações ou dados psicossociais individuais.
-- O RA de 2025 foi renumerado e está EXCLUÍDO dos cruzamentos.
--
-- Coorte de referência: RAs presentes nos três anos com INDE válido nos três (434).
-- Para comparar IEG e IAA nos MESMOS estudantes, exige-se adicionalmente
-- IEG e IAA válidos nos três anos. O novo N provavelmente será menor que 434.
-- Usar IAA analítico v3 (tolerância de teto auditada em 2024).
-- Não inferir que IEG ou IAA sejam medidas diretas de bem-estar psicológico.

CREATE VIEW workspace.passos_magicos.gold_ieg_iaa_coorte_fixa AS
WITH historico AS (
    SELECT
        ra, ano, inde, ieg,
        iaa_analitico_v3 AS iaa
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
coorte_inde AS (
    SELECT * FROM por_ra
    WHERE anos_presentes = 3
      AND inde_2022 IS NOT NULL
      AND inde_2023 IS NOT NULL
      AND inde_2024 IS NOT NULL
),
coorte_completa AS (
    SELECT * FROM coorte_inde
    WHERE ieg_2022 IS NOT NULL
      AND ieg_2023 IS NOT NULL
      AND ieg_2024 IS NOT NULL
      AND iaa_2022 IS NOT NULL
      AND iaa_2023 IS NOT NULL
      AND iaa_2024 IS NOT NULL
),
n_referencia AS (
    SELECT COUNT(*) AS n_coorte_inde FROM coorte_inde
),
serie AS (
    SELECT 2022 AS ano, inde_2022 AS inde, ieg_2022 AS ieg, iaa_2022 AS iaa
    FROM coorte_completa
    UNION ALL
    SELECT 2023, inde_2023, ieg_2023, iaa_2023
    FROM coorte_completa
    UNION ALL
    SELECT 2024, inde_2024, ieg_2024, iaa_2024
    FROM coorte_completa
)
SELECT
    s.ano,
    n.n_coorte_inde,
    COUNT(*) AS n_coorte_ieg_iaa_completa,
    ROUND(100.0 * COUNT(*) / n.n_coorte_inde, 2) AS cobertura_da_coorte_inde_pct,
    ROUND(AVG(s.inde), 4) AS inde_media,
    ROUND(AVG(s.ieg), 4) AS ieg_media,
    ROUND(AVG(s.iaa), 4) AS iaa_media
FROM serie s
CROSS JOIN n_referencia n
GROUP BY s.ano, n.n_coorte_inde
HAVING COUNT(*) >= 10;

-- Resultado 2 — esperar três linhas (2022/2023/2024), com N fixo entre anos.
-- Conferir n_coorte_inde = 434 (referência da Gold 03d).
-- n_coorte_ieg_iaa_completa: NÃO sabemos o valor antes de executar.
SELECT
    ano, n_coorte_inde, n_coorte_ieg_iaa_completa,
    cobertura_da_coorte_inde_pct, inde_media, ieg_media, iaa_media
FROM workspace.passos_magicos.gold_ieg_iaa_coorte_fixa
ORDER BY ano;
