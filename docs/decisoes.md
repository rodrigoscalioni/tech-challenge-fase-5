# Decisões — PEDE 2022–2025

| Regra | Decisão |
|---|---|
| Fonte única | `BASE DE DADOS PEDE - DATATHON.xlsx` da FIAP com PEDE2022, PEDE2023, PEDE2024 e PEDE2025 |
| Quantidade esperada | 860 / 1.014 / 1.156 / 1.062 registros e 42 / 48 / 50 / 51 colunas |
| Chave e grão | (ra, ano) com namespace de RA isolado para 2025 |
| RA 2025 | **Renumerado. Não cruzar individualmente com 2022–2024 por RA.** |
| Variação de idade 2022–2024 | Diferença anual de 0 a +2 anos é plausível, sem ajuste automático; variações negativas ou maiores que +2 devem ser auditadas. |
| Ano de ingresso | Auditoria 02j: 199 divergências entre 2023→2024; 189 deslocamentos para anos mais recentes (+1: 29, +2: 81, +3 ou mais: 79), 10 para mais antigos. Reingresso é hipótese não confirmada; testar concentração em ingresso 2024 com 02k. |
| Séries | Comparar 2022–2025 apenas no agregado; trajetórias por RA em 2022–2024 após auditoria |
| Qualidade | Preservar marcadores 75, INCLUIR, erros Excel e ausências sem convertê-los em zero |
| Privacidade | Não versionar dados individuais ou arquivos exportados no GitHub |
| Databricks | Bronze e Silver v1 **executadas em 05/12/2026** no catálogo `workspace`, schema `passos_magicos`: 4.092 registros Silver, 3.907 INDEs válidos e 1.949 códigos de fase ainda sem mapeamento; Gold pendente |
| Silver — fases | Códigos de turma de 2024–2025 (inclusive prefixos 1–8, 9–11) preservados em `fase_original` e marcados para confirmação semântica; 1.949 registros pendentes, não erros | 
| Genie | Proibir perguntas de trajetória individual até 2025 sem chave confiável; validar ao menos cinco perguntas contra SQL |

A planilha oficial deve ser tratada como a única fonte dos registros. Os demais relatórios são referências metodológicas.
