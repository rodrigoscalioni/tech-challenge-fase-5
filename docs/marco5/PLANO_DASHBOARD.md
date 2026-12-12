# Dashboard executivo — Passos Mágicos

**Status (12/12/2026):** dashboard "Passos Mágicos | Panorama Educacional" criado no Databricks; primeiras três páginas montadas no Canvas e a quarta página iniciada com gráfico anual de IEG e IAA (Gold 03a). Próximo diagnóstico longitudinal 03f preparado no GitHub, ainda não executado nem publicado no dashboard. Revisão final de privacidade, filtros e publicação pendente.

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

**Status:** visualização das médias anuais de IEG e IAA 2022–2025 montada no dashboard usando Gold 03a; não é análise dos mesmos estudantes. Consulta Gold longitudinal 03f preparada e ainda não executada.

- Analisar evolução de IEG e IAA ano a ano, sempre mostrando médias **e denominadores válidos**. Para 2022–2024, privilegiar a **mesma coorte de RAs** nos anos comparados, condicionando a presença de cada indicador nos períodos necessários.
- Primeiro teste dedicado: [SQL 03f](../../sql/03f_gold_ieg_iaa_coorte_fixa.sql), restringindo a 2022–2024, aos 434 RAs com INDE completo e, dentro deles, à **subcoorte** com IEG e IAA válidos nos três anos. A subcoorte terá N próprio a ser medido, sem presumir que todos os 434 possuam as duas métricas completas. Médias INDE/IEG/IAA serão calculadas no mesmo universo fixo; visão final contém três linhas agregadas.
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
