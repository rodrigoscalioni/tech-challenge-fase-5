# Dashboard executivo — Passos Mágicos

**Status (12/12/2026):** dashboard criado no Databricks; três primeiras páginas montadas. Na quarta, gráficos de IEG/IAA da população anual (03a) e de INDE/IEG/IAA da coorte de 434 (03f) montados no Canvas e conferidos visualmente. Consulta 03g de sensibilidade e trajetórias individuais agregadas preparada no GitHub, ainda não executada. Revisão final de privacidade, filtros e publicação pendente.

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

## Próxima ação operacional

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

Próxima hipótese **a testar, sem antecipar conclusões**: entre estudantes cujo INDE variou pouco ao longo dos três anos, há aumento em IEG e/ou IAA entre 2022 e 2024? O arquivo [`03g_gold_inde_estavel_ieg_iaa.sql`](../../sql/03g_gold_inde_estavel_ieg_iaa.sql) prepara uma Gold restrita a **agregados**, sem identificadores.

**Definição operacional de INDE estável:** amplitude entre os três INDEs válidos de 2022, 2023 e 2024 (`MAX - MIN`) de no máximo 0,10 / 0,25 / 0,50 ponto (análise de sensibilidade). A amplitude evita chamar de 'estável' alguém que caiu muito em 2023 e voltou ao ponto inicial em 2024. Os pontos de corte são escolhas metodológicas do projeto, não classificações oficiais da ONG.

**Mudança em IEG/IAA:** aumentou se o valor analítico de 2024 for **maior que** o de 2022. Também calcular aumento de pelo menos 0,5 ponto, como cenário mais exigente; uma mudança positiva mínima não implica melhoria substantiva. IAA de 2024 utiliza teto analítico v3, preservando a fonte original.

**Governança e interpretação:** 2025 não entra em nenhuma ligação individual. Nenhum RA ou registro individual é projetado no resultado. Só publicar visual com grupos suficientemente grandes, revisando contagens pequenas. IEG e IAA não medem diretamente saúde mental ou o impacto causal da ONG. A comparação da metodologia PEDE entre anos permanece uma ressalva importante.
