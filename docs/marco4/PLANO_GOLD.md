# Marco 4 — Planejamento da camada Gold

**Status:** visão Gold anual 03a criada e validada no Databricks em 12/12/2026; Gold por fase 03b preparada, ainda não executada.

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

O arquivo [`sql/03b_gold_indicadores_fase.sql`](../../sql/03b_gold_indicadores_fase.sql) está preparado para execução, mas **ainda não foi executado no Databricks**.

Fonte: Silver v3 restrita, agora agrupada por ano e `fase_nivel_v2` (0=ALFA, 1–11 conforme domínio e ano). Métricas: total, INDE, IDA, IEG, IAA, IPV e demais indicadores com N e média; percentuais de cobertura e contagens de ajustes.

**Proteção de divulgação:** somente grupos com 10 ou mais registros são publicados. Médias de cada indicador são nulas se houver menos de 10 valores válidos no grupo. A validação exige reconciliar os totais anuais com a Gold 03a para detectar a existência de grupos omitidos. Revisar esse limiar segundo a política de divulgação antes de conectar Genie. Nenhuma informação individual aparece na visão.

A distribuição do INDE pode ser incompleta em algumas fases, especialmente Fase 8 em 2023 e Fases 8/9 em 2024; nunca interpretar `inde_media IS NULL` como nota zero. A primeira consulta cria a View; a segunda valida totais e contagens por ano.
