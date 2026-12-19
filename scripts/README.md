# Exportação local da planilha PEDE

O script [`exportar_excel.py`](exportar_excel.py) lê as **quatro abas** do Excel oficial (PEDE2022, PEDE2023, PEDE2024 e PEDE2025) e produz quatro CSVs e um `manifest.json` em pasta restrita, mantendo a representação textual, erros de células Excel e cabeçalhos duplicados pelo índice original. Não avalia fórmulas nem altera o XLSX.

## Executar

Requisitos: Python 3. O script utiliza a **biblioteca padrão**; os testes locais usam dependências de `requirements.txt`.

```bash
python scripts/exportar_excel.py --input "data/raw/BASE DE DADOS PEDE - DATATHON.xlsx" --output data/raw/export
python -m pytest -q tests/
```

A planilha deve ser obtida da [fonte oficial FIAP](https://github.com/FIAP/Pos_Tech_DTAT/blob/main/Fase%205/Datathon/BASE%20DE%20DADOS%20PEDE%20-%20DATATHON.xlsx) e guardada localmente.

Os CSVs e o manifest contêm ou descrevem **registros individuais** e não devem ser publicados. O destino `data/raw/` está em `.gitignore`. Confira o [guia Bronze](../docs/MARCO2_INGESTAO_BRONZE.md) para upload seguro ao Databricks.
