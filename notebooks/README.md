# Notebooks de ingestão e tratamento — Databricks

Os notebooks são distribuídos como scripts Python no formato de exportação do Databricks. **Não contêm dados individuais versionados**.

| Arquivo | Uso | Estado |
|---|---|---|
| [`01_ingestao_bronze.py`](01_ingestao_bronze.py) | Confere `manifest.json` e CSVs no Volume restrito, cria as quatro tabelas Delta Bronze e reconcilia contagens. | Executado; 4.092 observações. |
| [`02_tratamento_silver.py`](02_tratamento_silver.py) | Perfilamento de leitura de RA, INDE e fases; não cria a Silver. | Script de diagnóstico. |
| [`02b_construcao_silver.py`](02b_construcao_silver.py) | Criação controlada da Silver inicial aluno-ano, com separação de domínio RA de 2025 e status por indicador. | Executado; 4.092 observações. |

## Sequência de reconstrução

1. Exportar planilha oficial com [`scripts/exportar_excel.py`](../scripts/exportar_excel.py), manter os quatro CSVs e o manifest fora do Git.
2. Carregar os cinco arquivos em um Volume restrito, adequando widgets de catálogo, schema e Volume; executar `01_ingestao_bronze.py`.
3. Opcionalmente, fazer o diagnóstico `02_tratamento_silver.py`; após conferência, executar `02b_construcao_silver.py`.
4. No SQL Editor, executar [`02c_mapeamento_fases_v2.sql`](../sql/02c_mapeamento_fases_v2.sql), [`02d–02g`](../sql/) para auditoria e [`02h_teto_tolerancia_indicadores.sql`](../sql/02h_teto_tolerancia_indicadores.sql) para a Silver v3; depois [`02i–02k`](../sql/).
5. Gerar as views Gold [`03a–03h`](../sql/) e validar antes do consumo.

As views são criadas sem `OR REPLACE` para evitar sobrescrita silenciosa: confirme o estado do seu ambiente antes de reexecutar. As rotinas de modelagem Gold **ficam em SQL**, não em um notebook `03_modelagem_gold.py`: esse arquivo não existe no repositório.

**Cuidado:** não exponha RA, nomes, resultados individuais ou campos psicossociais em prints ou logs públicos. Guia detalhado: [Bronze](../docs/MARCO2_INGESTAO_BRONZE.md), [Silver](../docs/marco3/CONTRATO_SILVER.md) e [Gold](../docs/marco4/PLANO_GOLD.md).
