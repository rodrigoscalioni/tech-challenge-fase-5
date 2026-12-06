-- Marco 3 — 02k: investigar para qual ano de ingresso o cadastro mudou em 2024
-- Apenas leitura; resultados agregados, sem RA, nomes ou linhas de aluno.
-- Não cruzar RAs de 2025: houve renumeração.
-- Reingresso não pode ser confirmado somente pelo campo ano_ingresso_reportado.

WITH pares AS (
  SELECT
    a.ano_ingresso_reportado AS ingresso_em_2023,
    b.ano_ingresso_reportado AS ingresso_em_2024,
    b.ano_ingresso_reportado - a.ano_ingresso_reportado AS delta
  FROM workspace.passos_magicos.silver_aluno_ano_indicadores_v3 a
  INNER JOIN workspace.passos_magicos.silver_aluno_ano_indicadores_v3 b
    ON a.ra = b.ra
   AND a.dominio_ra = b.dominio_ra
  WHERE a.ano = 2023
    AND b.ano = 2024
    AND a.dominio_ra = 'historico_2022_2024'
    AND a.ano_ingresso_reportado IS NOT NULL
    AND b.ano_ingresso_reportado IS NOT NULL
), grupos AS (
  SELECT
    CASE
      WHEN delta = 0 THEN '0_sem_mudanca'
      WHEN delta = 1 THEN '1_mais_recente_1_ano'
      WHEN delta = 2 THEN '2_mais_recente_2_anos'
      WHEN delta >= 3 THEN '3_mais_recente_3_ou_mais'
      WHEN delta = -1 THEN '4_mais_antigo_1_ano'
      WHEN delta = -2 THEN '5_mais_antigo_2_anos'
      ELSE '6_mais_antigo_3_ou_mais'
    END AS faixa_delta,
    CASE
      WHEN ingresso_em_2024 = 2024 THEN 'ingresso_reportado_2024'
      WHEN ingresso_em_2024 = 2023 THEN 'ingresso_reportado_2023'
      WHEN ingresso_em_2024 < 2023 THEN 'ingresso_reportado_ate_2022'
      ELSE 'ingresso_reportado_futuro'
    END AS destino_do_ingresso
  FROM pares
)
SELECT
  faixa_delta,
  destino_do_ingresso,
  COUNT(*) AS pares
FROM grupos
GROUP BY faixa_delta, destino_do_ingresso
ORDER BY faixa_delta, destino_do_ingresso;

-- Resultado esperado: soma total = 765, com 566 sem mudança e 199 divergências.
-- Evitar publicar recortes pequenos em dashboards ou interfaces abertas.
