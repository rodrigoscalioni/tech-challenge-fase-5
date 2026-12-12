-- Marco 4 — 03c: INDE da mesma coorte em anos consecutivos (2022–2024)
-- FONTE: Silver v3 restrita; PUBLICAÇÃO: view Gold agregada com 2 linhas.
-- Não expõe RA/idade/gênero individuais, nomes, escolas ou dados de psicologia.
-- Nunca cruzar RA de 2025 com 2022–2024 (renumeração).
-- INDE válido nos DOIS anos exigido para média pareada e delta; nulos não são zeros.
-- As transições 2022→2023 e 2023→2024 abrangem populações possivelmente diferentes.
-- Este estudo é descritivo, não demonstra causalidade nem progresso por intervenção.
-- CREATE VIEW sem OR REPLACE: falha caso o nome já exista, evitando sobrescrita.

CREATE VIEW workspace.passos_magicos.gold_inde_pares_anuais AS
WITH historico AS (
  SELECT ra, ano, dominio_ra, inde, idade,
         genero_padronizado, ano_ingresso_reportado
  FROM workspace.passos_magicos.silver_aluno_ano_indicadores_v3
  WHERE ano BETWEEN 2022 AND 2024
    AND dominio_ra = 'historico_2022_2024'
),
pares AS (
  SELECT a.ano AS ano_inicial, b.ano AS ano_final,
         a.inde AS inde_inicial, b.inde AS inde_final,
         a.idade AS idade_inicial, b.idade AS idade_final,
         a.genero_padronizado AS genero_inicial,
         b.genero_padronizado AS genero_final,
         a.ano_ingresso_reportado AS ingresso_inicial,
         b.ano_ingresso_reportado AS ingresso_final
  FROM historico a
  JOIN historico b
    ON a.ra = b.ra AND a.dominio_ra = b.dominio_ra
   AND b.ano = a.ano + 1
)
SELECT
  ano_inicial, ano_final,
  COUNT(*) AS ras_em_comum,
  COUNT(CASE WHEN inde_inicial IS NOT NULL AND inde_final IS NOT NULL THEN 1 END)
    AS pares_inde_ambos_validos,
  ROUND(AVG(CASE WHEN inde_inicial IS NOT NULL AND inde_final IS NOT NULL THEN inde_inicial END), 4)
    AS inde_media_inicial_coorte,
  ROUND(AVG(CASE WHEN inde_inicial IS NOT NULL AND inde_final IS NOT NULL THEN inde_final END), 4)
    AS inde_media_final_coorte,
  ROUND(AVG(inde_final - inde_inicial), 4) AS variacao_media_inde_pareado,
  SUM(CASE WHEN inde_inicial IS NOT NULL AND inde_final IS NOT NULL
                 AND inde_final > inde_inicial THEN 1 ELSE 0 END) AS pares_inde_aumentou,
  SUM(CASE WHEN inde_inicial IS NOT NULL AND inde_final IS NOT NULL
                 AND inde_final < inde_inicial THEN 1 ELSE 0 END) AS pares_inde_diminuiu,
  SUM(CASE WHEN inde_inicial IS NOT NULL AND inde_final IS NOT NULL
                 AND inde_final = inde_inicial THEN 1 ELSE 0 END) AS pares_inde_igual,
  SUM(CASE WHEN idade_inicial IS NOT NULL AND idade_final IS NOT NULL
                 AND (idade_final < idade_inicial OR idade_final - idade_inicial > 2)
                 THEN 1 ELSE 0 END) AS pares_idade_atipica,
  SUM(CASE WHEN genero_inicial IS NOT NULL AND genero_final IS NOT NULL
                 AND genero_inicial <> genero_final THEN 1 ELSE 0 END) AS pares_genero_divergente,
  SUM(CASE WHEN ingresso_inicial IS NOT NULL AND ingresso_final IS NOT NULL
                 AND ingresso_inicial <> ingresso_final THEN 1 ELSE 0 END)
    AS pares_ingresso_divergente
FROM pares
GROUP BY ano_inicial, ano_final;

-- Resultado 2: validação agregada (esperamos 600 e 765 RAs em comum).
SELECT *
FROM workspace.passos_magicos.gold_inde_pares_anuais
ORDER BY ano_inicial;
