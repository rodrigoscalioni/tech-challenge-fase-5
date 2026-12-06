-- 02f — identificar quais valores causam "fora_escala" em IPV 2023 e IAA 2024
-- Consulta somente leitura. Retorna apenas categorias e contagens agregadas.
-- Diferencia sentinela 75 de valores próximos de 10; não imprime registros individuais.
-- Regras de classificação Silver v1: indicador_status = 'fora_escala'.

WITH fora_escala AS (
    SELECT ano, 'IPV' AS indicador, ipv_original AS valor_bruto
    FROM workspace.passos_magicos.silver_aluno_ano
    WHERE ano = 2023 AND ipv_status = 'fora_escala'
    UNION ALL
    SELECT ano, 'IAA' AS indicador, iaa_original AS valor_bruto
    FROM workspace.passos_magicos.silver_aluno_ano
    WHERE ano = 2024 AND iaa_status = 'fora_escala'
),
convertidos AS (
    SELECT ano, indicador, valor_bruto,
           TRY_CAST(REPLACE(TRIM(valor_bruto), ',', '.') AS DOUBLE) AS numero
    FROM fora_escala
)
SELECT
    ano,
    indicador,
    CASE
        WHEN numero = 75 THEN 'sentinela_numerica_75'
        WHEN numero < 0 THEN 'abaixo_de_zero'
        WHEN numero > 10 AND numero <= 10.05 THEN 'acima_10_ate_10_05'
        WHEN numero > 10.05 AND numero <= 11 THEN 'acima_10_05_ate_11'
        WHEN numero > 11 THEN 'acima_de_11_outros'
        ELSE 'outro_ou_nao_numerico'
    END AS categoria_valor,
    COUNT(*) AS ocorrencias
FROM convertidos
GROUP BY ano, indicador,
    CASE
        WHEN numero = 75 THEN 'sentinela_numerica_75'
        WHEN numero < 0 THEN 'abaixo_de_zero'
        WHEN numero > 10 AND numero <= 10.05 THEN 'acima_10_ate_10_05'
        WHEN numero > 10.05 AND numero <= 11 THEN 'acima_10_05_ate_11'
        WHEN numero > 11 THEN 'acima_de_11_outros'
        ELSE 'outro_ou_nao_numerico'
    END
ORDER BY ano, indicador, categoria_valor;

-- Se houver sentinelas 75, execute também a segunda consulta,
-- para verificar quais formatos textuais representam o número:
WITH candidatos AS (
    SELECT 2023 AS ano, 'IPV' AS indicador,
           ipv_original AS valor_bruto, ipv_status AS status
    FROM workspace.passos_magicos.silver_aluno_ano WHERE ano = 2023
    UNION ALL
    SELECT 2024 AS ano, 'IAA' AS indicador,
           iaa_original AS valor_bruto, iaa_status AS status
    FROM workspace.passos_magicos.silver_aluno_ano WHERE ano = 2024
)
SELECT ano, indicador, status,
       CASE WHEN TRIM(valor_bruto) = '75' THEN 'literal_75'
            ELSE 'outro_formato_equivalente_a_75' END AS representacao,
       COUNT(*) AS ocorrencias
FROM candidatos
WHERE TRY_CAST(REPLACE(TRIM(valor_bruto), ',', '.') AS DOUBLE) = 75
GROUP BY ano, indicador, status,
         CASE WHEN TRIM(valor_bruto) = '75' THEN 'literal_75'
              ELSE 'outro_formato_equivalente_a_75' END
ORDER BY ano, indicador, status, representacao;
