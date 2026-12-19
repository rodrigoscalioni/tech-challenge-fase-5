# Marco 4 — Planejamento da camada Gold

**Estado consolidado:** Gold 03a–03h criadas e validadas nos testes documentados, com ressalva de conferência das colunas finais da saída 03c. O dashboard de quatro abas foi concluído e publicado com acesso controlado; o Genie Agent foi configurado e testado. **As seções abaixo preservam a cronologia do desenvolvimento** e podem conter linguagem de planejamento da época.

## Primeira entrega: indicadores agregados por ano

Arquivo: [`sql/03a_gold_indicadores_ano.sql`](../../sql/03a_gold_indicadores_ano.sql)

Fonte: `workspace.passos_magicos.silver_aluno_ano_indicadores_v3`, previamente validada. Publicação: `workspace.passos_magicos.gold_indicadores_ano`, com uma linha por ano e sem RA ou dados identificáveis. A tabela anual não junta RA entre períodos; 2025 é somente comparável em agregados, sujeito a diferenças de população.

Indicadores: número de registros, média do INDE, IAN, IDA, IEG, IAA, IPS, IPP e IPV, além de médias de Matemática, Português e Inglês. Cada média possui `*_n` indicando o total de valores válidos que contribuíram para o cálculo. Em 2022 o IPP é estruturalmente ausente e deve permanecer sem média (`NULL`). A média de Inglês tem cobertura limitada, exigindo exibição do N no dashboard.

IAA 2024 e IPV 2023 usam exclusivamente o derivado auditável da Silver v3, com tolerância máxima de 0,01 e contagem de ajustes; o valor da Bronze/Silver original não foi substituído.

## Regras de apresentação e riscos

- Ano x ano mede populações observadas em cada ano; não afirmar melhoria individual, retenção ou efeito causal com base apenas nessas médias.
- Para trajetórias, apenas RAs de 2022–2024, com alertas de idade/gênero/ano de ingresso e denominador da coorte. Não criar associação individual para 2025.
- Não publicar dados de aluno no Genie; somente views Gold agregadas, observando pequenos grupos nas futuras segmentações por fase.
- Silver é restrita; considerar separar a Gold em schema com permissões próprias antes de conectá-la ao dashboard e ao Genie.

## Critérios de aceite da 03a

1. Uma linha para cada ano 2022, 2023, 2024, 2025, e totais 860, 1.014, 1.156, 1.062.
2. INDE com N 860, 931, 1.054, 1.062.
3. IAA com 122 ajustes somente em 2024 e IPV com 26 ajustes somente em 2023.
4. `ipp_n = 0` em 2022 e sem média de IPP nesse ano; nenhum indicador faltante convertido automaticamente para zero.
5. `fase_sem_mapeamento = 0` para todos os anos.
6. Nenhum RA, nome, endereço, recomendações psicossociais ou outras colunas individuais na Gold.

A primeira consulta do script cria a view e a segunda devolve o resumo anual para conferência.

## Evidência de execução e aceite — Gold anual 03a (12/12/2026)

O Databricks SQL Editor retornou `OK` para `CREATE VIEW workspace.passos_magicos.gold_indicadores_ano` e a segunda consulta retornou os resultados agregados abaixo, compartilhados por imagem:

| Ano | Registros | INDE N | INDE médio | IAA N | IAA médio | IPV N | IPV médio | IPP N | Inglês N | Ajustes IAA | Ajustes IPV | Fases não mapeadas |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2022 | 860 | 860 | 7,0362 | 860 | 8,2744 | 860 | 7,2536 | 0 | 283 | 0 | 0 | 0 |
| 2023 | 1.014 | 931 | 7,3423 | 951 | 6,9030 | 938 | 8,0276 | 938 | 334 | 0 | 26 | 0 |
| 2024 | 1.156 | 1.054 | 7,3967 | 1.054 | 8,5433 | 1.054 | 7,3543 | 1.054 | 474 | 122 | 0 | 0 |
| 2025 | 1.062 | 1.062 | 7,3802 | 1.062 | 8,6477 | 1.062 | 7,4120 | 1.062 | 476 | 0 | 0 | 0 |

**03a aceita:** 4 linhas, total 4.092, regras de INDE por ano e 148 ajustes aplicados, IPP não disponível em 2022 e todas as fases mapeadas. O código não possui RA nem informação pessoal.

**Interpretação obrigatória:** médias de INDE não usam necessariamente a mesma população em cada ano (2023: 931/1.014; 2024: 1.054/1.156; 2025: 1.062/1.062) e 2025 não tem chave de trajetória individual compatível. Assim, variações dessas médias **não** são evolução individual, efeito causal do programa ou indicadores de evasão.

## Próxima entrega: Gold por ano e fase (03b)

O arquivo [`sql/03b_gold_indicadores_fase.sql`](../../sql/03b_gold_indicadores_fase.sql) **foi executado e validado em 12/12/2026** no Databricks.

Fonte: Silver v3 restrita, agora agrupada por ano e `fase_nivel_v2` (0=ALFA, 1–11 conforme domínio e ano). Métricas: total, INDE, IDA, IEG, IAA, IPV e demais indicadores com N e média; percentuais de cobertura e contagens de ajustes.

**Proteção de divulgação:** somente grupos com 10 ou mais registros são publicados. Médias de cada indicador são nulas se houver menos de 10 valores válidos no grupo. A validação exige reconciliar os totais anuais com a Gold 03a para detectar a existência de grupos omitidos. Revisar esse limiar segundo a política de divulgação antes de conectar Genie. Nenhuma informação individual aparece na visão.

A distribuição do INDE pode ser incompleta em algumas fases, especialmente Fase 8 em 2023 e Fases 8/9 em 2024; nunca interpretar `inde_media IS NULL` como nota zero. A primeira consulta cria a View; a segunda valida totais e contagens por ano.

## Evidência de execução — Gold por fase 03b (12/12/2026)

O SQL Editor do Databricks retornou `OK` na criação da visão `workspace.passos_magicos.gold_indicadores_fase` e apresentou as seguintes contagens agregadas:

| Ano | Fases publicadas | Estudantes | INDE N | IAA N | IPV N | Inglês N | Ajustes IAA | Ajustes IPV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2022 | 8 | 860 | 860 | 860 | 860 | 283 | 0 | 0 |
| 2023 | 9 | 1.014 | 931 | 951 | 938 | 334 | 0 | 26 |
| 2024 | 10 | 1.156 | 1.054 | 1.054 | 1.054 | 474 | 122 | 0 |
| 2025 | 12 | 1.062 | 1.062 | 1.062 | 1.062 | 476 | 0 | 0 |
| **Total** | **39** | **4.092** | **3.907** | **3.927** | **3.914** | **1.567** | **122** | **26** |

**Aceite da 03b:** os 39 grupos anuais/fase passam pelo limite mínimo de 10 observações; não houve omissão de registros na visão e todos os totais reconciliam com a Gold anual 03a. A regra do script suprime as médias por indicador quando há menos de 10 valores válidos. Antes de disponibilizar a view para terceiros ou para o Genie, revisar também a visibilidade das próprias contagens pequenas de valores válidos por indicador. A Gold por fase não contém RA, nomes ou quaisquer registros de estudantes individualizados.

**Cuidado analítico:** INDE tem cobertura nula ou reduzida em certas fases de 2023/2024, portanto comparar médias entre fases e anos exige explicitar o denominador. Não interpretar média ausente como zero, e não apresentar diferenças de médias anuais como melhoria dos mesmos alunos.

## Próxima entrega — primeira coorte longitudinal de INDE (03c)

Arquivo [`sql/03c_gold_evolucao_inde_coortes.sql`](../../sql/03c_gold_evolucao_inde_coortes.sql), executado no Databricks em 12/12/2026 (resultados principais conferidos; colunas finais ainda pendentes de conferência). Cria a visão agregada `workspace.passos_magicos.gold_inde_pares_anuais`.

Os pares consecutivos de 2022→2023 e 2023→2024 usam apenas RAs no domínio histórico validado. Os RAs de 2025 não entram em qualquer join. O resultado terá **2 linhas**, uma por par de anos, contendo número de RAs comuns, número de pares com INDE válido nos dois anos, médias pareadas e diferença média. Inclui contagens agregadas de verificações de idade/gênero/ingresso, sem registros individuais.

**Não comparar diretamente a diferença média entre as duas transições como se fossem a mesma coorte**: os 600 pares de 2022→2023 e os 765 de 2023→2024 podem corresponder a grupos diferentes. Diferenças de cobertura e de metodologia PEDE podem afetar comparações. Não usar linguagem causal, retenção ou evasão com esse resultado.

## Evidência parcial 03c — coortes pareadas consecutivas (12/12/2026)

No Databricks, a instrução `CREATE VIEW workspace.passos_magicos.gold_inde_pares_anuais` retornou `OK`. O resultado SQL (imagem) mostrou duas transições:

| Comparação | RAs em comum | Pares com INDE em ambos os anos | Média inicial (pares) | Média final (pares) | Variação média pareada | INDE aumentou |
|---|---:|---:|---:|---:|---:|---:|
| 2022→2023 | 600 | 570 | 7,2605 | 7,2358 | −0,0248 | 281 |
| 2023→2024 | 765 | 678 | 7,4496 | 7,3995 | −0,0501 | 342 |

**Achado relevante:** enquanto as médias anuais **não pareadas** da Gold 03a subiram de 7,0362→7,3423→7,3967, as variações médias dos **RAs pareados** nas duas transições foram levemente negativas. Isso pode decorrer de composição das populações, disponibilidade do indicador e diferenças metodológicas; **não** é prova de impacto do projeto ou de piora universal. As médias pareadas de 2022→2023 e de 2023→2024 abrangem **coortes distintas** e não devem ser encadeadas como a evolução de um mesmo grupo.

O screenshot tem colunas finais cortadas à direita; **ainda faltam os valores de `pares_inde_diminuiu`, `pares_inde_igual` e das três contagens de inconsistências** para encerrar a validação integral da 03c. Não inventar essas contagens; inspecionar pelo SQL Editor posteriormente.

**Próxima entrega:** [`03d_gold_inde_coorte_fixa.sql`](../../sql/03d_gold_inde_coorte_fixa.sql) propõe uma coorte **fixa** de RAs observados em 2022, 2023 e 2024 (esperado: 468), filtrando notas de INDE válidas em **todos os três anos** para comparar médias/variações. A visão é agregada e restrita a 2022–2024. Assim testamos se o sinal da variação persiste quando o universo é mantido constante. Não usar a ausência do aluno em um ano como sinônimo de evasão.

## Gold 03d — Coorte fixa de três anos: execução e interpretação (12/12/2026)

**Evidência:** resultado de execução Databricks (primeira consulta `OK`) e CSV de saída agregada `03d_gold_inde_coorte_fixa.csv` compartilhado pelo operador. O CSV não contém RAs nem dados individuais e **não foi versionado no repositório**.

| Métrica | Valor |
|---|---:|
| RAs presentes em 2022, 2023 e 2024 | 468 |
| RAs com INDE numérico nos três anos | 434 |
| Cobertura da coorte por INDE completo | 92,74% |
| INDE médio em 2022 da coorte completa | 7,3787 |
| INDE médio em 2023 da coorte completa | 7,3493 |
| INDE médio em 2024 da coorte completa | 7,3762 |
| Variação média 2022→2023 | −0,0295 |
| Variação média 2023→2024 | +0,0269 |
| Variação média 2022→2024 | −0,0025 |
| INDE aumentou 2022→2023 | 216 de 434 |
| INDE aumentou 2023→2024 | 240 de 434 |
| INDE aumentou 2022→2024 | 240 de 434 |

A Gold 03d **foi criada e validada quanto à contagem e à consistência do cálculo das variações**: 434 observações completas no grupo, 34 dos 468 RAs presentes nos três anos sem INDE válido em algum deles. A variação acumulada média −0,0025 na escala 0–10 é praticamente nula em magnitude; isso **não prova equivalência estatística**, pois intervalos de incerteza não foram estimados.

**Insight central, com cautela:** Gold 03a (populações anuais variáveis) registra INDE 7,0362 (2022) e 7,3967 (2024), diferença +0,3605. A Gold 03d, que exige **a mesma coorte e INDE válido nos três anos**, registra diferença −0,0025. Não afirmar que a composição populacional explica integralmente a discrepância: faltam análise de cobertura/seleção, diferenças de fase e verificação de estabilidade metodológica do INDE. A Gold 03c utiliza coortes pareadas que mudam entre as duas transições; comparar diretamente suas variações com as da 03d não implica contradição.

**Próximo diagnóstico:** [`sql/03e_gold_composicao_coorte.sql`](../../sql/03e_gold_composicao_coorte.sql), que separa a coorte fixa com INDE completo (434 RAs) dos demais registros observados em cada ano, sempre 2022–2024. Avaliar cobertura e média do INDE por grupo, sem RAs ou identidades na publicação. Não realizar joins de 2025.

## Gold 03e — composição da coorte: execução e interpretação (12/12/2026)

**Evidência:** Databricks SQL Editor retornou `OK` ao criar `workspace.passos_magicos.gold_composicao_coorte_inde`, e a segunda instrução apresentou seis grupos, sem informação individual.

| Ano | Grupo | Registros | INDE válido (N) | Cobertura | INDE médio |
|---|---|---:|---:|---:|---:|
| 2022 | Coorte fixa com 3 INDEs válidos | 434 | 434 | 100% | 7,3787 |
| 2022 | Demais registros do ano | 426 | 426 | 100% | 6,6872 |
| 2023 | Coorte fixa com 3 INDEs válidos | 434 | 434 | 100% | 7,3493 |
| 2023 | Demais registros do ano | 580 | 497 | 85,69% | 7,3362 |
| 2024 | Coorte fixa com 3 INDEs válidos | 434 | 434 | 100% | 7,3762 |
| 2024 | Demais registros do ano | 722 | 620 | 85,87% | 7,4110 |

**Conciliação:** total de registros por ano 860 / 1.014 / 1.156 e INDEs válidos 860 / 931 / 1.054, exatamente como Gold 03a. A visão Gold 03e foi criada e validada.

**Leitura:** o grupo fixo tem INDE médio 7,3787→7,3762, diferença −0,0025, e os demais registros têm 6,6872→7,4110, diferença +0,7238. A diferença entre médias gerais de 2022 e 2024 é +0,3605. A fração da coorte fixa entre os INDEs válidos diminui de 434/860 (50,47%) para 434/1.054 (41,18%). Portanto, comparar anos envolve mudança de composição e cobertura. **Não** atribuir todo o aumento à mudança do peso dos grupos: a média do grupo residual também muda muito, e ele **não é uma coorte fixa**. Suas diferenças de média podem refletir entradas, saídas, fases, avaliações e composição, sem comprovar a melhoria dos mesmos estudantes.

**Ressalva:** não assumir que INDE é perfeitamente comparável metodologicamente entre 2022 e 2024 sem verificar fórmulas e procedimentos; não inferir efeito causal do programa. Exibir N válido, cobertura e população comparada.

## Transição histórica: do diagnóstico para o dashboard (registrada em 12/12/2026)

A fase analítica inicial 03a–03e está **executada e conciliada**. Evitar abrir novas consultas exploratórias sem pergunta ou teste definido. Próximo artefato: [plano de dashboard](../marco5/PLANO_DASHBOARD.md), com três páginas e fontes Gold já existentes. Pendência residual: conferir as colunas finais da saída 03c, pois o print compartilhado ficou cortado; não impedir o protótipo do dashboard por esse detalhe.
