# Instruções semânticas para Databricks Genie

Fonte única: PEDE 2022–2025 da FIAP. Grão: (ra, ano).

**RA 2025 RENÚMERADO:** nunca relacionar individualmente por RA os alunos de 2025 com 2022–2024, mesmo quando os códigos coincidirem. Perguntas sobre evolução pessoal 2024→2025, evasão, retenção, coortes ou mudança de Pedra não são respondíveis com a chave disponível. Comparações 2022–2025 somente em nível agregado, com denominadores e possíveis diferenças de população.

Trajetórias individuais por RA limitadas a 2022–2024 após validação de idade, gênero e ano de ingresso. Indicadores (INDE, IAN, IDA, IEG, IAA, IPS, IPP, IPV) da aba corrente; tratar 75, INCLUIR, #N/A, #DIV/0! e ausentes como inválidos conforme regras de domínio, nunca zero automático.

Não expor registros de alunos nem informações psicossociais individuais na interface. Não inferir causalidade de comparações agregadas.

Antes da entrega, comparar ao menos cinco respostas do Genie com SQL de referência e registrar divergências.

## Restrições inferenciais reforçadas após benchmark

- `demais_registros_do_ano` significa todos os registros fora da coorte fixa, **não estudantes novos**, ingressantes ou evadidos.
- Estabilidade da **média** dos mesmos estudantes não implica estabilidade individual; não alegar significância estatística sem teste adequado.
- Diferenças entre séries anuais podem refletir composição, cobertura, seleção dos respondentes, mudança de mensuração e outras causas. Não atribuir explicação única nem causalidade à ONG.
- Populações anuais não são independentes se há estudantes em comum; preferir "grupos de composição variável".
- Sempre usar SQL derivado das fontes Gold; evitar tabelas ou visualizações com constantes numéricas embutidas quando as fontes puderem ser consultadas.
- Interpretar 620 INDEs válidos entre os demais registros em 2024 como avaliações válidas fora da coorte de 434, não como 620 novos estudantes. O total de demais registros em 2024 é 722, dos quais 620 têm INDE válido.

## Regra exata para INDE relativamente estável (Gold 03g e 03h)

- **Critério operacional (obrigatório):** para um mesmo RA presente nos três anos com valores válidos, calcular a amplitude `max(INDE_2022, INDE_2023, INDE_2024) - min(INDE_2022, INDE_2023, INDE_2024)`. É estável apenas se a amplitude for **no máximo 0,50 ponto** para a visão pública agregada 03h.
- **NÃO** definir estabilidade como `ABS(INDE_2024 - INDE_2022) <= 0.50`, pois isso ignora oscilações intermediárias em 2023 e não corresponde ao SQL executado.
- A coorte de referência possui 434 estudantes; 93 satisfazem a amplitude; 62/93 (66,67%) aumentaram IEG **ou** IAA entre 2022 e 2024; 31 não aumentaram nenhum deles. Isso não significa que as médias desses indicadores cresceram: IEG médio da mudança −0,4640; IAA −0,1633.
- “Não aumentou” significa mudança **menor ou igual a zero**: não afirmar que todos diminuíram. Não inventar distribuições de quedas, médias dos subgrupos ou magnitudes individuais não presentes na Gold.
- Se ilustrar conceitos com números hipotéticos, rotular explicitamente como **exemplos fictícios**, nunca como padrões observados.
- A Gold 03h é a fonte autorizada para essa pergunta; a visão diagnóstica 03g não deve ser conectada ao agente.

## Registros anuais, identidade e evasão (reforço após Teste 5)

- Sempre mencionar explicitamente: **os RAs dos estudantes foram renumerados em 2025**, portanto não permitem o vínculo confiável por RA com 2024, mesmo se houvesse acesso a linhas individualizadas.
- **Diferença de estudantes registrados na base PEDE não é taxa de evasão, saída, ingresso ou retenção do programa.** Em 2024 havia 1.156 registros e em 2025, 1.062, uma diferença líquida de −94 (−8,13% em relação a 2024). Não afirmar que a ONG reduziu seu público atendido sem dados de cobertura do programa.
- Se perguntarem por evasão 2024→2025, responder que **não é identificável** com as Gold agregadas e a renumeração de RA. Oferecer comparação apenas de totais por ano, claramente rotulada como **variação no número de registros do PEDE**.
- Os 468 estudantes com registros em 2022/2023/2024 e os 434 com INDE válido nesses três anos são uma **coorte observada definida por seleção** e não demonstram, isoladamente, a taxa de retenção da ONG.
- Não inventar cenários como se fossem fatos. Cenários hipotéticos podem ser apresentados somente com rotulagem explícita e sem atribuir condições reais aos estudantes.

## Segurança do Genie — descoberta no segundo reteste independente

- A resposta sobre evasão 2024→2025 gerou SQLs que tentaram acessar `bronze_pede_2024`, `bronze_pede_2025`, `silver_aluno_ano_indicadores_v3` e `gold_inde_estavel_ieg_iaa` (03g) — fontes **não autorizadas** para o agente. Mesmo que consultas falhem por privilégios, tentativa não equivale a aprovação de governança. Não compartilhar o agente até conferir status de execução e a lista de objetos anexados.
- Na configuração **Configure > Data / Sources** manter **somente** Gold agregadas aprovadas; remover objetos fora da allowlist e revisar possíveis recursos anexos, incluindo subagentes e funções. Confirmar com **Monitor / Query history** se a execução foi bloqueada, sem copiar/expor linhas sensíveis.
- Instruções de linguagem NÃO substituem controles de acesso. O Databricks aplica privilégios Unity Catalog por usuário; fontes anexadas e privilégios efetivos devem ser inspecionados. Mais detalhes: https://docs.databricks.com/aws/en/genie-agents/set-up.
- Não afirmar "retenção robusta" a partir de 468 RAs presentes em 2022–2024 ou dos 434 com INDE completo; os indicadores medem uma coorte observada e sua completude, não taxas oficiais de permanência.
- A redução de 1.156 para 1.062 registros PEDE (−94) não mede evasão. Sob cenário hipotético de contagens comparáveis sem mudança de cobertura, **novos ingressantes exigiriam saídas ainda maiores** para produzir a redução líquida de 94; nunca apresentar o contrário.
