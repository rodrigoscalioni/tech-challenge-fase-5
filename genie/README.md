# Genie Agent — Assistente de Indicadores

**Agente criado e configurado no Databricks:** `Passos Mágicos | Assistente de Indicadores`. Responde perguntas em português sobre indicadores PEDE, fases e coortes, **com limites de privacidade, cobertura e identidade temporal**.

## Fontes autorizadas

O painel Resources foi revisado e apresentou seis tabelas/views **Gold agregadas**, sem conectores externos:

1. `workspace.passos_magicos.gold_indicadores_ano`
2. `workspace.passos_magicos.gold_indicadores_fase`
3. `workspace.passos_magicos.gold_inde_coorte_fixa_2022_2024`
4. `workspace.passos_magicos.gold_composicao_coorte_inde`
5. `workspace.passos_magicos.gold_ieg_iaa_coorte_fixa`
6. `workspace.passos_magicos.gold_resumo_inde_estavel`

A view diagnóstica `gold_inde_estavel_ieg_iaa` (03g), as Bronze e a Silver **não** foram anexadas como recursos. O histórico de atividades mostrou tentativas de consulta a Bronze/Silver com acesso negado. A execução da tentativa de consulta a 03g não teve status final demonstrado; não declarar acesso ou bloqueio sem evidência.

## Capacidades e limites

- Apresenta médias com denominadores e cobertura; interpreta ausência de INDE como indisponibilidade, **não** como zero.
- Compara médias anuais (2022–2025) e os mesmos **434** estudantes entre 2022 e 2024. Não trata composição variável como retenção ou ingresso.
- Usa na Gold 03h o critério de estabilidade de INDE **máximo − mínimo em 2022, 2023 e 2024 ≤0,50**, e não apenas 2024 − 2022.
- Não calcula evasão por diferença de totais. **RAs de 2025 foram renumerados**, impedindo joins longitudinais confiáveis com anos anteriores.
- IEG/IAA não são medidas diretas de bem-estar psicológico; não atribui causalidade ou significância estatística sem evidências.

## Validação realizada

**Cinco perguntas + dois retestes independentes** foram executados e comparados às views Gold/SQL de referência: panorama 2025; INDE por fase 2024; média geral versus coorte fixa; mudança em IEG/IAA entre alunos com INDE estável; limites da evasão 2024–2025.

A interpretação da amplitude de INDE exigiu correção das instruções semânticas e foi explicada corretamente após reteste em conversa nova. Restam ressalvas documentadas sobre interpretação de coortes, SQLs de visualização com valores fixos e acesso a 03g.

- [Instruções semânticas atualizadas](instrucoes_semanticas.md)
- [Resultados, divergências, SQLs e retestes](validacao_respostas.md)
- [Decisões sobre qualidade e privacidade](../docs/decisoes.md)

**Status de compartilhamento:** sem comprovação de acesso externo aos avaliadores; utilizar evidências documentais e vídeo em vez de depender de login no Databricks.
