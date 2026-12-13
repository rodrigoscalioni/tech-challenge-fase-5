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
| Databricks | Bronze/Silver v1/v2/v3 e Gold 03a–03h executadas; 03c requer conferência de colunas finais. Quatro páginas do dashboard montadas, principais tooltips, filtros e contagens revisados. Genie dedicado ainda pendente. |
| Silver — fases | A visão v2 possui 4.092 mapeamentos; 2024 corroborado por relatório com diferença de 2 registros e 2025 por distribuição agregada oficial. Manter códigos originais e ressalvas documentadas. |
| Gold anual | Médias sempre acompanhadas de N válido. Não comparar como evolução individual; INDE 2023/2024 tem ausência concentrada em algumas fases, 2025 tem RA renumerado. |
| Gold por fase | Suprimir grupos com menos de 10 alunos e médias de indicadores com N menor que 10; reconciliar totais com Gold anual. |
| Gold longitudinal | Na 03d os 434 RAs com INDE nos três anos apresentaram variação média −0,0025 (2022→2024), versus +0,3605 nas médias gerais da 03a. A 03e mostrou médias de 6,6872→7,4110 nos demais registros (grupo variável) e coberturas distintas. Nenhuma conclusão causal, nem vinculação de RA de 2025. |
| Dados pequenos na Gold 03g | Não divulgar subcontagens menores que 10; a visão diagnóstica 03g não deve alimentar Genie/dashboard compartilhado. Criar resumo seguro 03h apenas para limite de amplitude INDE <=0,50; revisar ACLs das fontes. |
| Dashboard e compartilhamento | Sem publicação nesta etapa, por decisão do responsável; imagens compartilhadas atenderam à necessidade. Antes de qualquer acesso interativo futuro, auditar ACLs, evitar dados individuais e não conectar 03g. |
| Genie | Proibir perguntas de trajetória individual envolvendo 2025 sem chave confiável; usar apenas Gold agregadas e validar ao menos cinco perguntas contra SQL. Genie dedicado é distinto do Genie Code do Canvas. |

A planilha oficial deve ser tratada como a única fonte dos registros. Os demais relatórios são referências metodológicas.
