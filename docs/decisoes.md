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
| Databricks | Bronze/Silver v1/v2/v3 e Gold 03a–03h executadas; 03c ainda requer conferência das colunas finais. Dashboard com quatro abas concluído e publicado com acesso controlado; Genie Agent criado e avaliado com cinco perguntas e dois retestes. |
| Silver — fases | A visão v2 possui 4.092 mapeamentos; 2024 corroborado por relatório com diferença de 2 registros e 2025 por distribuição agregada oficial. Manter códigos originais e ressalvas documentadas. |
| Gold anual | Médias sempre acompanhadas de N válido. Não comparar como evolução individual; INDE 2023/2024 tem ausência concentrada em algumas fases, 2025 tem RA renumerado. |
| Gold por fase | Suprimir grupos com menos de 10 alunos e médias de indicadores com N menor que 10; reconciliar totais com Gold anual. |
| Gold longitudinal | Na 03d os 434 RAs com INDE nos três anos apresentaram variação média −0,0025 (2022→2024), versus +0,3605 nas médias gerais da 03a. A 03e mostrou médias de 6,6872→7,4110 nos demais registros (grupo variável) e coberturas distintas. Nenhuma conclusão causal, nem vinculação de RA de 2025. |
| Dados pequenos na Gold 03g | Não divulgar subcontagens menores que 10; a Gold diagnóstica 03g não deve alimentar diretamente Genie/dashboard. A 03h foi criada e validada como resumo seguro do limiar de amplitude INDE ≤0,50; revisar ACLs das fontes. |
| Dashboard e compartilhamento | Após revisão do edital, dashboard publicado com Share data permission e Only people with access can view. Link exige acesso autorizado ao Databricks; PDF das quatro abas foi hospedado no GitHub como evidência independente. Manter 03g fora dos datasets; revisar contagens auxiliares e permissões antes de ampliar acesso. |
| Genie | Agent criado com seis fontes Gold agregadas e zero conectores, validado com cinco perguntas e dois retestes. Proibir trajetória individual envolvendo 2025; tentativas a Bronze/Silver foram bloqueadas no log. A tentativa à 03g ainda exige conferência de execução caso haja compartilhamento. |

A planilha oficial deve ser tratada como a única fonte dos registros. Os demais relatórios são referências metodológicas.
