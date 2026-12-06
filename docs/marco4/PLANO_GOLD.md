# Marco 4 — Planejamento da camada Gold

**Status:** primeiro SQL disponível para execução, mas ainda não executado no Databricks.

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
