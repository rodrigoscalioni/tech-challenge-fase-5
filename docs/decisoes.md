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
| Databricks | Bronze e Silver v1/v2/v3 validadas; Gold 03a/03b/03c/03d executadas em 12/12/2026. 03d: coorte 468 RAs, 434 INDEs completos, variação média 2022→2024 de −0,0025. 03e aguardando execução. |
| Silver — fases | A visão v2 possui 4.092 mapeamentos; 2024 corroborado por relatório com diferença de 2 registros e 2025 por distribuição agregada oficial. Manter códigos originais e ressalvas documentadas. |
| Gold anual | Médias sempre acompanhadas de N válido. Não comparar como evolução individual; INDE 2023/2024 tem ausência concentrada em algumas fases, 2025 tem RA renumerado. |
| Gold por fase | Suprimir grupos com menos de 10 alunos e médias de indicadores com N menor que 10; reconciliar totais com Gold anual. |
| Gold longitudinal | Na 03d os 434 RAs com INDE nos três anos apresentaram variação 2022→2024 de −0,0025, enquanto médias gerais 03a variaram +0,3605 (populações/denominadores distintos). Não afirmar efeito causal ou explicação exclusiva por composição sem estudo 03e. Não vincular RAs de 2025. |
| Genie | Proibir perguntas de trajetória individual até 2025 sem chave confiável; validar ao menos cinco perguntas contra SQL |

A planilha oficial deve ser tratada como a única fonte dos registros. Os demais relatórios são referências metodológicas.
