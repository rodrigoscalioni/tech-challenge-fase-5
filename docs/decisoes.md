# Decisões — PEDE 2022–2025

| Regra | Decisão |
|---|---|
| Fonte única | `BASE DE DADOS PEDE - DATATHON.xlsx` da FIAP com PEDE2022, PEDE2023, PEDE2024 e PEDE2025 |
| Quantidade esperada | 860 / 1.014 / 1.156 / 1.062 registros e 42 / 48 / 50 / 51 colunas |
| Chave e grão | (ra, ano) com namespace de RA isolado para 2025 |
| RA 2025 | **Renumerado. Não cruzar individualmente com 2022–2024 por RA.** |
| Séries | Comparar 2022–2025 apenas no agregado; trajetórias por RA em 2022–2024 após auditoria |
| Qualidade | Preservar marcadores 75, INCLUIR, erros Excel e ausências sem convertê-los em zero |
| Privacidade | Não versionar dados individuais ou arquivos exportados no GitHub |
| Databricks | Bronze de quatro tabelas Delta **executada em 05/12/2026** no catálogo `workspace`, schema `passos_magicos`, com 4.092 registros conciliados; Silver e Gold ainda pendentes |
| Genie | Proibir perguntas de trajetória individual até 2025 sem chave confiável; validar ao menos cinco perguntas contra SQL |

A planilha oficial deve ser tratada como a única fonte dos registros. Os demais relatórios são referências metodológicas.
