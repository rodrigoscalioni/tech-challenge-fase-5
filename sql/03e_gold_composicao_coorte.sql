-- Marco 4 — 03e: composição do INDE anual (2022 a 2024)
-- Objetivo: separar o grupo FIXO de 434 RAs com INDE válido nos 3 anos
-- dos demais registros de cada ano, investigando cobertura e efeito de composição.
-- SOMENTE VIEW AGREGADA: não retorna identificadores ou registros individuais.
-- NÃO inclui 2025, porque o RA foi renumerado.
-- Não imputar valores ausentes e não interpretar diferença como impacto causal.
-- CREATE VIEW sem OR REPLACE: não substitui views preexistentes.

CREATE VIEW workspace.passos_magicos.gold_composicao_coorte_inde AS
WITH historico AS (
  SELECT ra, ano, inde
  FROM workspace.passos_magicos.silver_aluno_ano_indicadores_v3
  WHERE ano BETWEEN 2022 AND 2024
    AND dominio_ra = 'historico_2022_2024'
),
coorte_completa AS (
  SELECT ra
  FROM historico
  GROUP BY ra
  HAVING COUNT(DISTINCT ano) = 3
     AND COUNT(inde) = 3
),
grupos AS (
  SELECT
    h.ano,
    CASE WHEN c.ra IS NOT NULL
         THEN 'coorte_fixa_inde_completo'
         ELSE 'demais_registros_do_ano'
    END AS grupo_composicao,
    h.inde
  FROM historico h
  LEFT JOIN coorte_completa c ON h.ra = c.ra
)
SELECT
  ano,
  grupo_composicao,
  COUNT(*) AS registros,
  COUNT(inde) AS inde_n,
  ROUND(100.0 * COUNT(inde) / COUNT(*), 2) AS inde_cobertura_pct,
  ROUND(AVG(inde), 4) AS inde_media
FROM grupos
GROUP BY ano, grupo_composicao
HAVING COUNT(*) >= 10 AND COUNT(inde) >= 10;

-- RESULTADO 2: seis linhas esperadas (2 grupos por ano).
-- Contagens por ano devem somar 860/1014/1156 e INDE N 860/931/1054.
-- Coorte fixa: registros=434 e inde_n=434 em 2022, 2023 e 2024.
-- Demais registros: grupo heterogêneo (inclui alunos que não aparecem
-- em todos os 3 anos e os que aparecem mas possuem INDE ausente).
SELECT ano, grupo_composicao, registros, inde_n,
       inde_cobertura_pct, inde_media
FROM workspace.passos_magicos.gold_composicao_coorte_inde
ORDER BY ano, grupo_composicao;
