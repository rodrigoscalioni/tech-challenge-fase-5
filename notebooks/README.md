# Notebooks Databricks

1. [`01_ingestao_bronze.py`](01_ingestao_bronze.py) — executado em 05/12/2026: quatro tabelas Delta validadas (4.092 registros).
2. [`02_tratamento_silver.py`](02_tratamento_silver.py) — **etapa inicial de perfilamento, somente leitura**. Confere RAs, INDE corrente e categorias de fase, sem criar a tabela Silver.
3. [`02b_construcao_silver.py`](02b_construcao_silver.py) — primeira criação controlada da tabela Silver, ainda não executada no Databricks; não sobrescreve tabela existente.
4. `03_modelagem_gold.py` — planejado após validação Silver.
5. `04_analises_exploratorias.py` — planejado.

Documentação: [Marco 2](../docs/MARCO2_INGESTAO_BRONZE.md) e [contrato inicial da Silver](../docs/marco3/CONTRATO_SILVER.md).

Os notebooks do repositório devem continuar sendo a referência de código para o Databricks. Nunca enviar dados de alunos, resultados individuais ou manifest restrito ao GitHub.
