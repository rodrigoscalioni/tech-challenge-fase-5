-- Marco 4 — 03h: resumo agregado da estabilidade do INDE para o dashboard.
-- Fonte de diagnóstico: workspace.passos_magicos.gold_inde_estavel_ieg_iaa (03g).
-- NÃO conectar diretamente a 03g ao Genie ou à versão compartilhada do dashboard:
-- as células de baixo N do teste 0,25 podem gerar riscos de privacidade.
-- Este resumo publica apenas a categoria ampla 0,50, com contagens >= 10.
-- Nenhum RA, dado individual ou vínculo com 2025 aparece na saída.
-- Antes de compartilhar, revisar acesso ao schema Gold e às fontes subjacentes.
-- Não substitui tabelas/views existentes (CREATE VIEW sem OR REPLACE).

CREATE VIEW workspace.passos_magicos.gold_resumo_inde_estavel AS
SELECT
  limiar_inde,
  coorte_total,
  n_inde_estavel,
  pct_inde_estavel,
  n_ao_menos_um_aumentou,
  n_inde_estavel - n_ao_menos_um_aumentou AS n_sem_aumento_em_ambos,
  ROUND(100.0 * n_ao_menos_um_aumentou / n_inde_estavel, 2) AS pct_ao_menos_um_aumentou,
  n_ieg_aumentou,
  n_iaa_aumentou,
  n_ambos_aumentaram,
  n_ieg_aumentou_meio_ponto,
  n_iaa_aumentou_meio_ponto,
  delta_medio_ieg,
  delta_medio_iaa
FROM workspace.passos_magicos.gold_inde_estavel_ieg_iaa
WHERE limiar_inde = 0.50
  AND n_inde_estavel >= 10
  AND n_ao_menos_um_aumentou >= 10
  AND n_inde_estavel - n_ao_menos_um_aumentou >= 10
  AND n_ieg_aumentou >= 10
  AND n_iaa_aumentou >= 10
  AND n_ambos_aumentaram >= 10
  AND n_ieg_aumentou - n_ambos_aumentaram >= 10
  AND n_iaa_aumentou - n_ambos_aumentaram >= 10
  AND n_ieg_aumentou_meio_ponto >= 10
  AND n_iaa_aumentou_meio_ponto >= 10;

-- Resultado 2 — uma linha esperada:
-- coorte_total=434, n_inde_estavel=93, n_ao_menos_um_aumentou=62,
-- n_sem_aumento_em_ambos=31, pct_ao_menos_um_aumentou=66.67.
-- Se a view ficar vazia, investigar limiares de divulgação antes de compartilhar.
SELECT *
FROM workspace.passos_magicos.gold_resumo_inde_estavel;
