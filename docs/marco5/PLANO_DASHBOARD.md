# Dashboard executivo — Passos Mágicos

**Status após revisão funcional (dezembro/2026):** quatro páginas montadas e principais visualizações conferidas com os resultados Gold 03a–03h. **Versão publicada com Share data permission**: a interface de compartilhamento posterior mostrou apenas o autor e Admins com Can Manage e a política `Only people with access can view`. A publicação do snapshot foi concluída, mas o link ainda **não foi fornecido** e avaliadores externos não têm acesso comprovado. Exportar PDF/capturas e manter evidências acessíveis independentemente da autenticação no Databricks. Permanecem pendentes auditoria de acesso dos avaliadores, comparabilidade temporal do IAA e conferência final da 03c.

## Objetivo

Ajudar uma pessoa gestora a responder **como variam os indicadores educacionais entre anos e fases e por que olhar só a média geral pode ser enganoso**. Diferenciar comparação de populações anuais de evolução dos mesmos estudantes. O dashboard será feito em Databricks AI/BI Dashboards com fontes Gold agregadas já executadas, mantendo Bronze e Silver restritas.

## Estrutura aprovada (4 páginas, em duas etapas)

### Página 1 — Visão Geral
Fonte: `workspace.passos_magicos.gold_indicadores_ano` (03a).
- Indicadores: estudantes avaliados, INDE médio e `inde_n`, IAA, IEG, IDA, IAN, IPS, IPP, IPV com N próprios; nunca converter `NULL` em zero.
- Série temporal do INDE médio (2022–2025) com tooltip `inde_n` e cobertura. Comparação **agregada** entre anos, **não** evolução individual.
- Tabela compacta de cobertura por disciplina, destacando o denominador reduzido de Inglês. IPP de 2022 indisponível estruturalmente.
- Filtro de ano; texto fixo informando que RA de 2025 foi renumerado.

### Página 2 — Diferenças por fase
Fonte: `workspace.passos_magicos.gold_indicadores_fase` (03b).
- Barras por fase do INDE médio, com `inde_n` e `inde_cobertura_pct`.
- Filtros de ano e de fase; permitir comparar IAA/IEG/IDA etc. com N próprios.
- Campo de média em `NULL`: mostrar **sem observações suficientes**, nunca 0.
- Avaliar supressão adicional das contagens pequenas antes de publicar externa ou conectar Genie. Evitar gráficos que revelem células individuais ou pequenas combinações.

### Página 3 — Trajetória e composição
Fontes: `gold_inde_pares_anuais` (03c), `gold_inde_coorte_fixa_2022_2024` (03d), `gold_composicao_coorte_inde` (03e).
- Destaque editorial: média geral do INDE 2022→2024 +0,3605 versus diferença média da coorte fixa de 434 estudantes −0,0025. Não equivalentes metodologicamente.
- Linha da média fixa 7,3787 / 7,3493 / 7,3762.
- Comparação de duas linhas: coorte fixa versus demais registros do ano; grupo residual muda de composição a cada período.
- Mostrar N e cobertura: INDE dos demais registros em 2023 497/580 (85,69%) e 2024 620/722 (85,87%). Ressaltar que faltas podem afetar comparações.
- Nenhuma trajetória 2025 por RA; não afirmar evasão, reingresso ou impacto causal.

### Página 4 — Desenvolvimento além das notas (segunda etapa)

**Pergunta:** o que os indicadores de engajamento (IEG) e autoavaliação (IAA) revelam sobre diferentes dimensões da trajetória dos estudantes, mesmo quando o INDE permanece estável?

**Status (12/12/2026):** gráficos da média anual IEG/IAA (Gold 03a) e da coorte fixa de 434 com INDE/IEG/IAA (Gold 03f) estão montados no Canvas. Consulta 03g ainda não executada. Verificação metodológica de comparabilidade entre anos permanece em aberto.

- Analisar evolução de IEG e IAA ano a ano, sempre mostrando médias **e denominadores válidos**. Para 2022–2024, privilegiar a **mesma coorte de RAs** nos anos comparados, condicionando a presença de cada indicador nos períodos necessários.
- Primeiro teste dedicado: [SQL 03f](../../sql/03f_gold_ieg_iaa_coorte_fixa.sql), executado: os **434 RAs** com INDE válido nos três anos também têm IEG e IAA válidos nos três anos (cobertura interna 100%). O resultado possui três linhas agregadas da **mesma população**. Atenção: 100% decorre da cobertura no grupo selecionado, não representa os 468 RAs presentes nos três anos, tampouco todos os estudantes.
- Investigar não só médias, mas distribuição e proporções de alunos que aumentaram, diminuíram ou permaneceram na mesma faixa, **somente se existirem dados suficientes e comparáveis**.
- Verificar se estudantes com INDE relativamente estável apresentam mudanças em IEG e/ou IAA; definir previamente limiar operacional de estabilidade e executar análise de sensibilidade, sem transformar a correlação em causalidade.
- Manter 2025 em séries agregadas separadas, **nunca** ligado a RA de 2022–2024. Comparações agregadas podem sofrer mudanças de população e de metodologia.
- Para IAA de 2024, respeitar a política auditável de teto em 10 para 122 casos da Silver v3; comparar interpretação com a versão estrita quando relevante.
- Verificar disponibilidade, escala e equivalência metodológica de IEG e IAA em cada ano antes de publicar conclusões. O IAA mede autoavaliação e o IEG engajamento conforme a metodologia PEDE; **nenhum deles comprova diretamente bem-estar psicológico, pertencimento, impacto terapêutico ou efeito causal do programa**.
- Em dados por fase ou outros segmentos, aplicar proteção de pequenas contagens e revisão de permissões antes de abrir o dashboard a terceiros/Genie.

**Direção narrativa:** humanizar a análise sem suavizar nem alterar os resultados educacionais das páginas 1–3. A quarta página complementa aquilo que o INDE sintetiza e explicita o que a base **não consegue medir**. Não usar depoimentos fictícios nem associar dados individuais a histórias pessoais.

**Ordem de implementação:** concluir e validar Visão Geral, Diferenças por Fase e Trajetórias primeiro. Somente então criar consultas Gold agregadas e visuais da quarta página, a partir de perguntas específicas e testes de cobertura/semântica.

## Padrões de apresentação

- Usar expressões acessíveis: **"Estudantes acompanhados nos três anos"** antes de "coorte fixa".
- Exibir denominador e cobertura junto de cada média; não contar `NULL` como zero.
- Visuais claros, número pequeno de elementos de alto valor e legenda interpretativa.
- Não misturar níveis de granularidade de um mesmo gráfico.
- Reunir conclusões com ressalvas na própria página, não só em documentação técnica.

## Critérios de aceite

1. Dados das três primeiras páginas reconciliam com Gold 03a–03e; a página 4 precisará de novos testes e datasets Gold agregados específicos antes de ser aceita.
2. Não conectar Bronze ou Silver individuais ao dashboard público ou Genie.
3. Não apresentar RA ou dados psicossociais, nomes, escola ou amostras individuais.
4. Não permitir filtro que atribua a 2025 a mesma identidade de anos anteriores.
5. Revisar política de ocultação de pequenos grupos e permissões de acesso antes de compartilhar.
6. Ao final do projeto, reorganizar README e arquivos de apresentação para narrar um fluxo contínuo, não uma coleção de marcos.

## Próxima ação operacional (registro histórico do planejamento)

No Databricks, abrir **Dashboards → Create dashboard** (ou **New → Dashboard**, conforme a interface), nomear **Passos Mágicos | Panorama Educacional**, e começar com a página **Visão Geral**. Na guia **Data**, adicionar a view `workspace.passos_magicos.gold_indicadores_ano` como dataset do Unity Catalog; validar a prévia antes de criar elementos visuais no **Canvas**. As páginas 2 e 3 serão construídas em sequência; a página 4 só depois.

## Evidência da Gold 03f — IEG e IAA na coorte fixa (12/12/2026)

A segunda consulta no Databricks retornou três linhas, validadas pelo print do operador; criação da visão inferida pelo sucesso da leitura, não houve log individual incluído na documentação.

| Ano | Coorte base INDE | Coorte com IEG/IAA completo | Cobertura da base | INDE médio | IEG médio | IAA médio |
|---|---:|---:|---:|---:|---:|---:|
| 2022 | 434 | 434 | 100% | 7,3787 | 8,5276 | 8,5555 |
| 2023 | 434 | 434 | 100% | 7,3493 | 8,7346 | 6,7509 |
| 2024 | 434 | 434 | 100% | 7,3762 | 7,9481 | 8,5076 |

**Variação média de 2022 a 2024, mesmos 434 RAs:** INDE −0,0025; IEG −0,5795; IAA −0,0479. Diferenças intermediárias: IEG +0,2070 (2022→2023) e −0,7865 (2023→2024); IAA −1,8046 e +1,7567 respectivamente. A amplitude entre anos de IAA **não comprova alteração socioemocional**, e pode refletir mudanças na mensuração/metodologia; verificar equivalência entre os anos antes de interpretar mudança de comportamento. IAA 2024 utiliza o teto analítico auditado da Silver v3.

**Próximo passo no dashboard:** incluir a view `workspace.passos_magicos.gold_ieg_iaa_coorte_fixa` como dataset e criar gráfico dos três indicadores, marcando que se refere exclusivamente a 2022–2024 e aos mesmos 434 RAs. Não misturar com gráfico anual das populações distintas sem legenda. Em etapa posterior, avaliar distribuição de variações individuais usando somente agregados e limiar predefinido de INDE estável, com cautela por regressão à média e comparabilidade das medidas.

## Quarta aba — estudo 03g, estabilidade do INDE e variações IEG/IAA

O segundo gráfico longitudinal (INDE, IEG, IAA para os mesmos 434 estudantes) foi criado e visualmente conferido em 12/12/2026. Não há rótulos permanentes sobrepostos; a série usa escala 0–10 e distingue os três indicadores.

Hipótese **testada** pela [consulta 03g](../../sql/03g_gold_inde_estavel_ieg_iaa.sql) no Databricks: há estudantes com INDE relativamente estável que apresentaram aumento em IEG e/ou IAA. As oscilações dos indicadores não podem ser interpretadas como impacto causal ou melhora psicossocial comprovada.

**Definição operacional de INDE estável:** amplitude entre os três INDEs válidos de 2022, 2023 e 2024 (`MAX - MIN`) de no máximo 0,10 / 0,25 / 0,50 ponto (análise de sensibilidade). A amplitude evita chamar de 'estável' alguém que caiu muito em 2023 e voltou ao ponto inicial em 2024. Os pontos de corte são escolhas metodológicas do projeto, não classificações oficiais da ONG.

**Mudança em IEG/IAA:** aumentou se o valor analítico de 2024 for **maior que** o de 2022. Também calcular aumento de pelo menos 0,5 ponto, como cenário mais exigente; uma mudança positiva mínima não implica melhoria substantiva. IAA de 2024 utiliza teto analítico v3, preservando a fonte original.

**Governança e interpretação:** 2025 não entra em nenhuma ligação individual. Nenhum RA ou registro individual é projetado no resultado. Só publicar visual com grupos suficientemente grandes, revisando contagens pequenas. IEG e IAA não medem diretamente saúde mental ou o impacto causal da ONG. A comparação da metodologia PEDE entre anos permanece uma ressalva importante.

## Resultado 03g — estabilidade do INDE e outras dimensões (12/12/2026)

**Origem:** arquivo CSV de saída da Gold 03g fornecido pelo operador; este CSV não é versionado no GitHub. A consulta devolveu **duas linhas**, correspondentes aos limiares 0,25 e 0,50. O limiar 0,10 foi omitido pela regra `n_inde_estavel >= 10`, e não deve ser apresentado como zero.

| Amplitude máxima do INDE, 2022–2024 | Estudantes com INDE estável | Proporção da coorte (434) | Com aumento de IEG e/ou IAA | Proporção entre estáveis |
|---|---:|---:|---:|---:|
| 0,10 ponto | Grupo de tamanho insuficiente para divulgação | Não divulgada | Não divulgado | Não divulgada |
| 0,25 ponto | 27 | 6,22% | 17 | 62,96% |
| 0,50 ponto | 93 | 21,43% | 62 | 66,67% |

Para o limiar de **0,50 ponto**: 39/93 (41,94%) tiveram aumento de IEG, 37/93 (39,78%) de IAA, 14/93 (15,05%) de ambos; 17 e 25, respectivamente, tiveram aumento de pelo menos 0,5 ponto em IEG e IAA. Essas categorias se sobrepõem. **31/93 não registraram aumento em nenhuma**. Apesar disso, as mudanças médias do grupo foram **IEG −0,4640 e IAA −0,1633**, portanto não afirmar melhoria média nem desenvolvimento psicológico comprovado. O aumento é definido apenas como diferença positiva do indicador de 2022 para 2024, e o filtro de estabilidade considera os três anos.

**Governança de pequenos grupos:** a visão diagnóstica 03g também devolve algumas subcontagens abaixo de dez para o limiar 0,25, mesmo com grupo principal de 27; **não conectar 03g diretamente ao dashboard publicado ou ao Genie**. Divulgar apenas agregados seguros. A consulta [03h](../../sql/03h_gold_resumo_inde_estavel.sql) prepara uma visão de uma linha com limiar 0,50 e contagens revisadas, sem pequenas células. **A visão 03h foi executada e validada em 12/12/2026**, com uma linha e todos os campos reconciliados com o diagnóstico 03g. O CSV de saída foi compartilhado apenas para conferência; não é versionado no GitHub.

**Sugestão para a quarta página:** um cartão "66,7% apresentaram aumento no IEG e/ou IAA" acompanhado obrigatoriamente de "62 de 93 estudantes com amplitude de INDE de até 0,50 entre 2022–2024"; segundo texto explicando que aumentos individuais coexistem com queda média dos indicadores. Manter a série dos 434 estudantes existente no topo. Não usar esse resultado como evidência de efeito terapêutico ou causal da ONG.

## Aceite da visão Gold 03h — resultado obtido (12/12/2026)

Arquivo enviado pelo operador: `03h_gold_resumo_inde_estavel.csv`, com uma única linha de agregados. Conferência:

| Campo | Resultado |
|---|---:|
| `limiar_inde` | 0,50 |
| `coorte_total` | 434 |
| `n_inde_estavel` | 93 |
| `pct_inde_estavel` | 21,43% |
| `n_ao_menos_um_aumentou` | 62 |
| `n_sem_aumento_em_ambos` | 31 |
| `pct_ao_menos_um_aumentou` | 66,67% |
| `n_ieg_aumentou` | 39 |
| `n_iaa_aumentou` | 37 |
| `n_ambos_aumentaram` | 14 |
| `n_ieg_aumentou_meio_ponto` | 17 |
| `n_iaa_aumentou_meio_ponto` | 25 |
| `delta_medio_ieg` | −0,4640 |
| `delta_medio_iaa` | −0,1633 |

**Aceite dos cálculos:** uma linha, somente limite 0,50, todas as contagens reconciliadas com 03g; (62 + 31 = 93), (39 + 37 - 14 = 62). O indicador de aumento em qualquer uma das dimensões (66,67%) **não implica melhora média**, pois as médias das variações individuais são negativas nos dois indicadores. A classe de INDE estável é definida pela **amplitude máxima nos três anos**; IEG/IAA aumentaram se 2024 > 2022.

**Entregue no Canvas:** dataset `workspace.passos_magicos.gold_resumo_inde_estavel` conectado; cartão 66,67% (62 de 93) e texto metodológico lado a lado, com médias negativas IEG −0,4640 e IAA −0,1633. Confirmado no painel: visual Counter, dataset `gold_resumo_inde_estavel`, campo AVG(pct_ao_menos_um_aumentou) (média válida pois há uma linha). **Privacidade:** publicar somente após verificação de permissões das views e políticas de compartilhamento, especialmente as permissões herdadas para ler Silver. Não conectar 03g (diagnóstico detalhado) nem expor RAs.

## Revisão das quatro páginas — evidências observadas e pendências

Os prints de conferência do Databricks foram validados no chat (não versionar prints que possam trazer acesso ou informações privadas). A revisão atesta os **principais indicadores e interações inspecionados**, não um teste exaustivo de todas as combinações de filtros.

| Página | Componentes conferidos | Resultado |
|---|---|---|
| 1. Visão Geral | Quatro cartões 2025; série INDE 2022–2025; tooltip de 2024 com INDE 7,3967 e 1.054 válidos; cobertura das disciplinas (Inglês em 2025: 476/1.062 = 44,82%) | Aprovada nos testes executados |
| 2. Fases de Aprendizagem | Dataset Gold por fase, dois gráficos sincronizados por seletor de ano; opção All removida; filtro não altera Visão Geral. Em 2024, ALFA 196/196 INDE válido, Fase 2 185/185. Fases 8 e 9: 64 e 38 registros sem INDE, omitidas apenas do gráfico de médias; nota explicativa adicionada | Aprovada nos testes executados |
| 3. Trajetória dos Estudantes | Duas linhas e dois cartões de variação: média geral +0,3605 vs coorte fixa −0,0025 (2022–2024). Tooltips 2024: geral 7,3967 (N 1.054) e coorte 7,3762 (N 434). Tabela de composição com seis linhas | Aprovada nos testes executados |
| 4. Desenvolvimento Além das Notas | IEG e IAA anuais; três indicadores da coorte fixa. Tooltip de 2023: N 434, INDE 7,3493, IEG 8,7346, IAA 6,7509. Cartão 66,67% confere AVG(pct_ao_menos_um_aumentou) da Gold 03h, em linha com explicação 62 de 93 e médias negativas | Aprovada nos testes executados |

**Interpretação:** não alegar que faltas no INDE representam zero; reconhecer que os denominadores e a composição variam entre anos. A oscilação do IAA em 2023 não demonstra mudança socioemocional sem verificar a equivalência de metodologia e escala. A categoria de INDE “estável” (amplitude até 0,50) é uma convenção analítica da investigação.

**Governança da publicação controlada (decisão revisada):** após o levantamento dos sete entregáveis obrigatórios, priorizar uma versão publicada **somente se** for possível controlar acesso e compartilhar de maneira que avaliadores autorizados consigam abrir. Antes de publicar, conferir datasets Gold, consultas, tamanhos de células, filtros e ACLs; **Share data permissions** permite ao espectador consultar com credenciais do publicador e exige cuidado extra. Não habilitar compartilhamento geral por padrão. Manter PDF, capturas e vídeo como evidências independentes. A Free Edition limita administração/compartilhamento e um link publicado **não** equivale a acesso público anônimo. A visão de diagnóstico 03g **não** deve estar disponível ao Genie nem a usuários do dashboard.

**Próxima etapa:** criar ou configurar espaço Genie **dedicado** usando apenas views Gold agregadas aprovadas (não confundir com Genie Code que edita visualizações no dashboard). Testar pelo menos cinco perguntas, incluindo perguntas sobre contagens, coberturas, médias, coorte e restrições de vínculo em 2025. Confrontar respostas com SQL de referência e registrar resultados sem expor estudantes individuais.

## Auditoria dos datasets para publicação controlada — dezembro de 2026

O operador forneceu captura da lista de **sete datasets** do AI/BI Dashboard, todos com indicador de resolução verde: `gold_indicadores_ano`, `gold_indicadores_fase`, `gold_inde_coorte_serie`, `gold_comparativo_trajetorias`, `gold_composicao_coorte_inde`, `gold_ieg_iaa_coorte_fixa`, `gold_resumo_inde_estavel`.

Os cinco datasets correspondentes às Gold de base tiveram definições SQL revisadas no repositório. Os outros dois foram conferidos diretamente a partir dos SQLs fornecidos pelo operador:

- **`gold_inde_coorte_serie`**: três SELECTs com `UNION ALL` que transformam as colunas `inde_media_2022`, `inde_media_2023`, `inde_media_2024` da Gold `gold_inde_coorte_fixa_2022_2024` em série de três anos. Não possui RA, nome ou dados individuais.
- **`gold_comparativo_trajetorias`**: `UNION ALL` das médias e denominadores anuais da `gold_indicadores_ano` e das médias da coorte fixa `gold_composicao_coorte_inde` filtradas pelo grupo `coorte_fixa_inde_completo`, para 2022–2024. Esperam-se seis linhas. Não possui RA, nome ou dados individuais.

**Status dos dois SQLs derivados:** aprovados na revisão de segurança de conteúdo e reconciliação de métricas; não há joins longitudinais indevidos nem fonte Bronze/Silver/Gold diagnóstica 03g referida diretamente pelos datasets do dashboard. A Gold agregada `gold_indicadores_fase` expõe campos auxiliares de contagem, incluindo `iaa_ajustes` e `ipv_ajustes` que podem assumir valores pequenos por fase; em publicação compartilhada, considerar remover essas colunas do dataset caso não sejam utilizadas nos gráficos, pois espectadores autorizados podem ter acesso também aos dados do dataset e não somente aos widgets. O filtro mínimo de 10 por grupo em 03b não significa que todas as contagens auxiliares sejam >=10.

**Recomendação final de publicação:** após verificar o público e os campos auxiliares, publicar o dashboard com `Share data permission`, sem notificar espectadores automaticamente e sem materialização agendada, se os avaliadores não possuem acesso individual às Gold. Com essa opção, os leitores autorizados usam as permissões do publicador para os datasets anexados, **não** recebem direito irrestrito de SQL em todo o catálogo. O link publicado ainda exige acesso autorizado à conta/workspace Databricks; exportar PDF e manter vídeos/prints acessíveis independentemente. Documentação: https://docs.databricks.com/aws/en/dashboards/share/share e https://docs.databricks.com/aws/en/dashboards/manage. Publicação **não foi confirmada** até a data desta revisão.

## Evidência de publicação — janela Sharing (dezembro/2026)

Após publicação com `Share data permission`, o Databricks apresentou automaticamente o diálogo `Sharing: Passos Mágicos | Panorama Educacional`, com o autor e Admins como únicos principals visíveis, ambos `Can Manage (inherited)`. Compartilhamento definido como `Only people with access can view`. **A publicação foi realizada, mas o dashboard não está aberto a avaliadores desconhecidos**. O modo `Share data permission` permite que usuários **registrados na mesma conta Databricks e autorizados a visualizar** executem consultas usando as permissões do autor; não é um link público anônimo. Confirmar acesso antes de usar a URL como única evidência, e gerar PDF com `All pages` como artefato independente. Documentação de compartilhamento: https://docs.databricks.com/aws/en/dashboards/share/share. 

## Entrega — URL publicada e PDF exportado (dezembro/2026)

**Dashboard publicado:** https://dbc-b977c35b-b874.cloud.databricks.com/dashboardsv3/01f1f646351611e0b17b258e37e26c82/published?o=7474658012184136

O operador disponibilizou o PDF exportado do Databricks; o arquivo contém as quatro abas, uma por página, e foi inspecionado visualmente. Nome padronizado recomendado: `Passos_Magicos_Dashboard_Executivo.pdf` (SHA-256 `93b0971b106c07601b7c3182365b168fe18fe283491af1aeaa926ed97d9c5942`). **Evidência hospedada no GitHub:** [Passos_Magicos_Dashboard_Executivo.pdf](../../dashboard/Passos_Magicos_Dashboard_Executivo.pdf), com o conteúdo original preservado.

O PDF é evidência visual estática, não demonstra sozinho interação dos filtros. Para a entrega, mostrar em vídeo o filtro da página Fases de Aprendizagem mudando de 2025 para 2024; o PDF exportado mostra 2025 como seleção e mantém a nota de qualidade específica de 2024, corretamente identificada.
