# Fase 5 — Datathon Passos Mágicos

Projeto de Engenharia de Dados e Analytics no Databricks, com AI/BI Dashboard e Genie. **Marco 2 (Bronze) executado no Databricks Free Edition em 05/12/2026**: quatro tabelas Delta criadas e reconciliadas com a fonte oficial.

## Fonte oficial única

[**`BASE DE DADOS PEDE - DATATHON.xlsx` — FIAP**](https://github.com/FIAP/Pos_Tech_DTAT/blob/main/Fase%205/Datathon/BASE%20DE%20DADOS%20PEDE%20-%20DATATHON.xlsx), contendo:

| Aba | Registros | Colunas |
|---|---:|---:|
| PEDE2022 | 860 | 42 |
| PEDE2023 | 1.014 | 48 |
| PEDE2024 | 1.156 | 50 |
| PEDE2025 | 1.062 | 51 |
| **Total** | **4.092 observações** | |

### Identidade do estudante

**RA identifica o mesmo aluno entre 2022 e 2024, sujeito a verificações. Os RAs de 2025 foram renumerados, e a igualdade de RA entre 2025 e qualquer ano anterior não significa ser a mesma pessoa.** Não realizar joins individuais entre 2025 e 2022–2024; analisar 2025 contra outros anos apenas com estatísticas agregadas e ressalvas sobre a população. A Silver usará grão (RA, ano) e namespaces separados.

## Pipeline

`Excel → 4 CSVs + manifest → Databricks Bronze (4 Delta) → Silver → Gold → Dashboard + Genie`

Exportação local:

```bash
python scripts/exportar_excel.py --input "data/raw/BASE DE DADOS PEDE - DATATHON.xlsx" --output data/raw/export
python -m pytest -q tests/
```

Os CSVs, manifest e dados individuais devem ficar fora do GitHub público. Consulte o [guia Bronze](docs/MARCO2_INGESTAO_BRONZE.md), [contrato](docs/marco1/contrato_dados.json), [diagnóstico de qualidade](docs/marco1/resumo_qualidade.json), [decisões](docs/decisoes.md) e [instruções Genie](genie/instrucoes_semanticas.md).

**Status (06/12/2026):** Bronze (4.092 registros) e Silver v1 (4.092 registros, 3.907 INDEs válidos) executadas. A visão restrita `silver_aluno_ano_fases_v2` foi criada e validada por SQL, **4.092 fases mapeadas, zero códigos pendentes**, após confronto documental. A Silver v1 permanece sem alteração. Auditoria de indicadores 02d executada: 148 registros pessoa-ano com ao menos um indicador fora de escala em 2023–2024; Inglês válido em 1.567 registros no total; IPP ausente estruturalmente em 2022. A consulta 02e detalhou os indicadores fora da escala: 26 ocorrências de IPV em 2023 e 122 de IAA em 2024; 2022 não possui IPP na fonte e Inglês tem alta taxa de ausência. A consulta 02f demonstrou que os 148 casos fora de escala (26 de IPV/2023 e 122 de IAA/2024) estão em (10,10,05]; nenhuma ocorrência numérica de 75 nesses dois campos. Próximo passo: `sql/02g_impacto_tolerancia_indicadores.sql` para medir sensibilidade, sem alterar a Silver. Verificações longitudinais 2022–2024 e Gold/Genie ainda pendentes. Dados individuais restritos.
