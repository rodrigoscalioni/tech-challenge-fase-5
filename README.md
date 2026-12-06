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

**Status (05/12/2026):** exportação e carga Bronze concluídas no Databricks; 4.092 registros conciliados com as quatro abas da fonte, inclusive por consulta SQL independente. O [contrato estrutural da Silver](docs/marco3/CONTRATO_SILVER.md) e o [notebook de perfilamento](notebooks/02_tratamento_silver.py) foram preparados. **Ainda não foi criada tabela Silver**; o primeiro perfilamento de 05/12/2026 confirmou 4.092 RAs preenchidos e únicos dentro de cada ano, 185 INDEs com marcadores (2023/2024), e prefixos 9/10/11 em 76 registros de 2025. Escala do INDE validada nos quatro anos; contrato Silver atualizado. Primeira construção da Silver preparada em `notebooks/02b_construcao_silver.py` e ainda pendente de execução no Databricks. Fases 9/10/11 e semântica de códigos de turma seguem pendentes. Gold, dashboard e Genie pendentes.
