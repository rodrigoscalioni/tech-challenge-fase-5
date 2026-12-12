# Dashboard executivo — Passos Mágicos

**Status:** proposta de experiência e organização editorial aprovada para implementação técnica; dashboard ainda **não criado** no Databricks. Atualizado em 12/12/2026.

## Objetivo

Ajudar uma pessoa gestora a responder **como variam os indicadores educacionais entre anos e fases e por que olhar só a média geral pode ser enganoso**. Diferenciar comparação de populações anuais de evolução dos mesmos estudantes. O dashboard será feito em Databricks AI/BI Dashboards com fontes Gold agregadas já executadas, mantendo Bronze e Silver restritas.

## Estrutura sugerida (3 páginas)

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

## Padrões de apresentação

- Usar expressões acessíveis: **"Estudantes acompanhados nos três anos"** antes de "coorte fixa".
- Exibir denominador e cobertura junto de cada média; não contar `NULL` como zero.
- Visuais claros, número pequeno de elementos de alto valor e legenda interpretativa.
- Não misturar níveis de granularidade de um mesmo gráfico.
- Reunir conclusões com ressalvas na própria página, não só em documentação técnica.

## Critérios de aceite

1. Dados mostrados reconciliam com Gold 03a–03e.
2. Não conectar Bronze ou Silver individuais ao dashboard público ou Genie.
3. Não apresentar RA ou dados psicossociais, nomes, escola ou amostras individuais.
4. Não permitir filtro que atribua a 2025 a mesma identidade de anos anteriores.
5. Revisar política de ocultação de pequenos grupos e permissões de acesso antes de compartilhar.
6. Ao final do projeto, reorganizar README e arquivos de apresentação para narrar um fluxo contínuo, não uma coleção de marcos.

## Próxima ação operacional

No Databricks, abrir **Dashboards → Create dashboard**, nomear **Passos Mágicos | Panorama Educacional**, e começar com a página **Visão Geral**. Adicionar a view `workspace.passos_magicos.gold_indicadores_ano` como dataset; validar a prévia antes de criar elementos visuais.
