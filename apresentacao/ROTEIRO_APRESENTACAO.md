# Roteiro da apresentação gerencial — Tech Challenge Fase 5

**Status:** roteiro **preliminar histórico** (proposta inicial de nove slides). Uma apresentação executiva editável de **12 slides**, com imagens reais do dashboard, e seu PDF foram produzidos posteriormente na conversa. Esses arquivos binários **ainda não estavam hospedados no GitHub na última conferência**; o roteiro abaixo não deve ser confundido com a versão final.

**Proposta:** 9 slides, linguagem de negócio, poucos números por tela, print real do Databricks em vez de gráficos fictícios. Duração de fala aproximada: 4–6 minutos se também reutilizado no vídeo (o vídeo terá roteiro próprio de até 5 minutos).

| Slide | Título editorial | Mensagem central e prova | Imagem/evidência necessária |
|---|---|---|---|
| 1 | Passos Mágicos: o que os dados educacionais revelam? | Propósito e pergunta de negócio; período PEDE 2022–2025. | Capa limpa, nome do grupo, FIAP e projeto |
| 2 | Uma base de quatro anos, com limites importantes | 4.092 **observações anuais**, não alunos únicos; 860/1.014/1.156/1.062. A chave RA de 2025 foi renumerada. | Quadro anual e nota de fonte |
| 3 | Da planilha ao dado confiável | Excel → CSV → Bronze → Silver v3 → Gold → AI/BI Dashboard e Genie; regras de qualidade, 26 casos IPV/2023 e 122 casos IAA/2024 com teto analítico auditado, preservando origem. | Diagrama de arquitetura + captura segura do catálogo |
| 4 | Panorama: os indicadores mudam com o tempo | Em 2025: 1.062 avaliados, INDE 7,3802. Explicitar N válido por indicador e variação de cobertura por disciplina. | Print da aba Visão Geral |
| 5 | Onde a cobertura impede uma comparação simples | Em 2024, fases 8 (64) e 9 (38) sem INDE válido: 102/1.156. Omissão ≠ nota zero. | Print da aba Fases com filtro 2024 e nota de qualidade |
| 6 | O principal achado: quem estamos comparando? | Geral INDE 7,0362→7,3967 (+0,3605); mesmos 434, 7,3787→7,3762 (−0,0025). A média geral usa populações de composição variável; não afirmar que composição explique sozinha. | Print da aba Trajetória |
| 7 | Além das notas: sinais heterogêneos | 93/434 com amplitude INDE ≤0,50 em todos os três anos; 62/93 (66,67%) aumentaram IEG e/ou IAA, mas IEG médio −0,4640 e IAA médio −0,1633; não implica melhora psicológica ou média. | Print da aba Desenvolvimento Além das Notas |
| 8 | Perguntas em linguagem natural, com limites explícitos | Genie com seis Gold agregadas; cinco perguntas + dois retestes. Exemplo 2024→2025: −94 observações, **não taxa de evasão**, RAs renumerados. | Print Resources e interação Genie |
| 9 | Recomendações e próximos passos | Padronizar identidade longitudinal, documentar equivalência IAA, monitorar cobertura por fase/indicador, usar séries com denominadores e restrições de privacidade. Ressaltar que não se infere causalidade. | Quatro decisões recomendadas + QR/link do repo |

## Abertura sugerida

“O desafio não era apenas construir gráficos, mas responder perguntas sobre a trajetória educacional sem confundir variação nas médias com evolução dos mesmos estudantes.”

## Mensagem de fechamento

“Com dados tratados, métricas rastreáveis e respostas em linguagem natural, criamos uma base para decisões mais informadas. A leitura exige transparência sobre quem foi avaliado, o que estava disponível e aquilo que os dados ainda não permitem concluir.”

## Cuidados de produção

- Se usar **PPT**, entregar também PDF opcional para facilitar visualização; ao menos um dos dois é obrigatório.
- Capturas devem ser **reais**, feitas após conferir o estado final das abas; não redesenhar resultados para que pareçam saída autêntica.
- Mostrar origem, período, N e cobertura próximos às médias; a nota sobre cobertura por fases não deve ser ocultada.
- Evitar: “a ONG causou melhora”, “434 alunos estáveis individualmente”, “620 novos alunos em 2024”, “94 evadidos em 2025”, “66,67% melhoraram psicologicamente”.
- Incluir link do repositório e nota de acesso às evidências no último slide.
