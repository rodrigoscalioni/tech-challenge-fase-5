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
