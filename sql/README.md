# SQL — Qualidade Silver e views Gold

Os arquivos versionados estão na **raiz desta pasta**, numerados para preservar ordem de execução e rastreabilidade. As views são criadas via `CREATE VIEW` (sem `OR REPLACE`), portanto execute cada criação uma vez por ambiente.

## Tratamento, validação e auditorias

| Etapa | Arquivos | Função |
|---|---|---|
| Fases v2 | [`02c`](02c_mapeamento_fases_v2.sql) | Normalizar fase de aprendizagem sem substituir a Silver inicial. |
| Qualidade de indicadores | [`02d`](02d_auditoria_indicadores_silver.sql), [`02e`](02e_detalhamento_status_indicadores.sql), [`02f`](02f_investigar_fora_escala.sql), [`02g`](02g_impacto_tolerancia_indicadores.sql) | Cobertura, marcadores, limites de escala e sensibilidade. |
| Silver v3 | [`02h`](02h_teto_tolerancia_indicadores.sql) | Ajustar analiticamente IPV/2023 (26) e IAA/2024 (122) sob teto 10, mantendo originais. |
| Vínculos | [`02i`](02i_auditoria_longitudinal.sql), [`02j`](02j_distribuicao_divergencias_longitudinais.sql), [`02k`](02k_diagnostico_ano_ingresso_2024.sql) | Auditar vínculo por RA apenas 2022–2024. |

## Camada analítica Gold

| Arquivo | View criada | Uso |
|---|---|---|
| [`03a`](03a_gold_indicadores_ano.sql) | `gold_indicadores_ano` | Indicadores e Ns válidos por ano (2022–2025). |
| [`03b`](03b_gold_indicadores_fase.sql) | `gold_indicadores_fase` | Indicadores e cobertura por ano/fase; média suprimida se N válido <10. |
| [`03c`](03c_gold_evolucao_inde_coortes.sql) | `gold_inde_pares_anuais` | Coortes pareadas 2022–23/2023–24; conferência de colunas finais ainda pendente. |
| [`03d`](03d_gold_inde_coorte_fixa.sql) | `gold_inde_coorte_fixa_2022_2024` | Coorte fixa (434 com INDE completo nos três anos). |
| [`03e`](03e_gold_composicao_coorte.sql) | `gold_composicao_coorte_inde` | Coorte fixa versus demais registros de cada ano. |
| [`03f`](03f_gold_ieg_iaa_coorte_fixa.sql) | `gold_ieg_iaa_coorte_fixa` | INDE, IEG e IAA da mesma coorte de 434. |
| [`03g`](03g_gold_inde_estavel_ieg_iaa.sql) | `gold_inde_estavel_ieg_iaa` | **Diagnóstico restrito:** pode conter subcontagens abaixo de 10. Não anexar ao dashboard/Genie. |
| [`03h`](03h_gold_resumo_inde_estavel.sql) | `gold_resumo_inde_estavel` | Resumo agregado de 93 com INDE estável (amplitude ≤0,50), 62 com aumento em IEG e/ou IAA. |

Nomes totalmente qualificados: `workspace.passos_magicos.<view>`. Todas as Gold são agregadas, mas não devem ser automaticamente tratadas como publicáveis sem examinar pequenas células. A `03h` foi criada para consumo após verificação específica de células.

**SQLs derivados do dashboard:** `gold_inde_coorte_serie` e `gold_comparativo_trajetorias` são datasets SQL configurados dentro do AI/BI Dashboard, não arquivos separados neste diretório. Suas fontes e regras estão documentadas no [plano do dashboard](../docs/marco5/PLANO_DASHBOARD.md).

Referências: [decisões](../docs/decisoes.md), [Silver](../docs/marco3/CONTRATO_SILVER.md), [Gold](../docs/marco4/PLANO_GOLD.md).
