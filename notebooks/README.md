# Notebooks Databricks

1. [`01_ingestao_bronze.py`](01_ingestao_bronze.py) — executado em 05/12/2026: quatro tabelas Delta validadas (4.092 registros).
2. [`02_tratamento_silver.py`](02_tratamento_silver.py) — **etapa inicial de perfilamento, somente leitura**. Confere RAs, INDE corrente e categorias de fase, sem criar a tabela Silver.
3. [`02b_construcao_silver.py`](02b_construcao_silver.py) — executado em 05/12/2026: Silver v1 criada com 4.092 linhas e INDE válido em 3.907; não sobrescreve tabela existente.
4. `03_modelagem_gold.py` — planejado após validação Silver.
5. `04_analises_exploratorias.py` — planejado.

Documentação: [Marco 2](../docs/MARCO2_INGESTAO_BRONZE.md) e [contrato inicial da Silver](../docs/marco3/CONTRATO_SILVER.md).

Os notebooks do repositório devem continuar sendo a referência de código para o Databricks. Nunca enviar dados de alunos, resultados individuais ou manifest restrito ao GitHub.

Diagnóstico dos demais indicadores da Silver: [`sql/02d_auditoria_indicadores_silver.sql`](../sql/02d_auditoria_indicadores_silver.sql) (consulta de leitura agregada). Mapeamento de fases v2 criado e validado no SQL Editor em 06/12/2026; Silver física v1 inalterada.

Auditoria 02d executada em 06/12/2026, com os resultados resumidos no [contrato Silver](../docs/marco3/CONTRATO_SILVER.md). Próximo diagnóstico: [`sql/02e_detalhamento_status_indicadores.sql`](../sql/02e_detalhamento_status_indicadores.sql), somente leitura e com saída agregada.

Tolerância auditável de teto de escala (a executar): [`sql/02h_teto_tolerancia_indicadores.sql`](../sql/02h_teto_tolerancia_indicadores.sql). Cria uma VIEW restrita, preserva Silver v1 e view de fases v2, e verifica contagens agregadas.

Auditoria 02h executada em 06/12/2026: visão restrita Silver v3 criada e conciliada; primeira auditoria de vínculo 2022–2024 em [\`02i_auditoria_longitudinal.sql\`](../sql/02i_auditoria_longitudinal.sql), somente leitura.

A auditoria longitudinal 02i foi executada em 06/12/2026; resultados agregados registrados no [contrato Silver](../docs/marco3/CONTRATO_SILVER.md). Próxima consulta: [\`sql/02j_distribuicao_divergencias_longitudinais.sql\`](../sql/02j_distribuicao_divergencias_longitudinais.sql), somente leitura.

A auditoria 02k foi executada em 06/12/2026 e fundamenta o encerramento da primeira rodada Silver. A primeira visão Gold, **ainda não executada no Databricks**, está em [`sql/03a_gold_indicadores_ano.sql`](../sql/03a_gold_indicadores_ano.sql).
