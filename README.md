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

**Status (05/12/2026):** Bronze concluída e conferida com SQL (4.092 registros). **Silver v1 criada no Databricks** via `02b_construcao_silver.py`: 4.092 linhas, 3.907 INDEs válidos e 185 marcadores convertidos em nulos analíticos. Permanecem 960 códigos de fase não mapeados em 2024 e 989 em 2025, sem perda de registros. Revisões pendentes: semântica dos códigos de turma, outras variáveis, verificações longitudinais 2022–2024 e restrição de acesso. Gold, Dashboard e Genie ainda não iniciados.
