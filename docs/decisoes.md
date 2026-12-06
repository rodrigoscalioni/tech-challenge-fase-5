# Decisões — PEDE 2022–2025

| Regra | Decisão |
|---|---|
| Fonte única | `BASE DE DADOS PEDE - DATATHON.xlsx` da FIAP com PEDE2022, PEDE2023, PEDE2024 e PEDE2025 |
| Quantidade esperada | 860 / 1.014 / 1.156 / 1.062 registros e 42 / 48 / 50 / 51 colunas |
| Chave e grão | (ra, ano) com namespace de RA isolado para 2025 |
| RA 2025 | **Renumerado. Não cruzar individualmente com 2022–2024 por RA.** |
| Variação de idade 2022–2024 | Diferença anual de 0 a +2 anos é plausível, sem ajuste automático; variações negativas ou maiores que +2 devem ser auditadas. |
| Ano de ingresso | A 02k mostrou que todos os 199 pares com ingresso divergente 2023→2024 reportam em 2024 um ano **até 2022**, inclusive 189 deslocados para mais recente. Não há comprovação de reingresso, que não deve ser inferido do campo; preservar origem e flag de divergência. |
| Séries | Comparar 2022–2025 apenas no agregado; trajetórias por RA em 2022–2024 após auditoria |
| Qualidade | Preservar marcadores 75, INCLUIR, erros Excel e ausências sem convertê-los em zero |
| Privacidade | Não versionar dados individuais ou arquivos exportados no GitHub |
| Databricks | Bronze (4.092), Silver v1 (4.092), visão fases v2 (4.092 mapeamentos) e visão indicadores v3 (148 ajustes de tolerância) executadas/validadas; Gold ainda não executada. |
| Silver — fases | A visão v2 possui 4.092 mapeamentos; 2024 corroborado por relatório com diferença de 2 registros e 2025 por distribuição agregada oficial. Manter códigos originais e ressalvas documentadas. |
| Genie | Proibir perguntas de trajetória individual até 2025 sem chave confiável; validar ao menos cinco perguntas contra SQL |

A planilha oficial deve ser tratada como a única fonte dos registros. Os demais relatórios são referências metodológicas.
