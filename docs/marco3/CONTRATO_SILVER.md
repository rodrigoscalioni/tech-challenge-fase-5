# Marco 3 — Contrato inicial da Silver (PEDE 2022–2025)

**Estado consolidado:** Silver v1 foi criada em 05/12/2026; mapeamento de fases v2 e view de indicadores v3 foram executados e auditados. As auditorias 02d–02k foram documentadas, com ressalvas longitudinais preservadas. **Este arquivo registra a evolução histórica do contrato Silver**; os trechos que mencionam etapas pendentes descrevem o momento em que foram redigidos.

Fonte de registros: a única planilha oficial `BASE DE DADOS PEDE - DATATHON.xlsx` da FIAP, já ingerida na Bronze. As posições abaixo provêm do `manifest.json` gerado a partir das quatro abas. As colunas na Bronze são `c001`, `c002`, etc., para preservar cabeçalhos repetidos.

## Correspondência dos campos correntes

| Campo Silver proposto | PEDE2022 | PEDE2023 | PEDE2024 | PEDE2025 |
|---|---|---|---|---|
| `ra` | c001 | c001 | c001 | c001 |
| `fase_original` | c002 | c002 | c002 | c002 |
| `turma_original` | c003 | c005 | c005 | c005 |
| `idade` | c006 | c008 | c008 | c008 |
| `genero_original` | c007 | c009 | c009 | c009 |
| `ano_ingresso_reportado` | c008 | c010 | c010 | c010 |
| `pedra_original` | c012 (Pedra 22) | c004 (Pedra 2023) | c004 (Pedra 2024) | c004 (Pedra 2025) |
| `inde_original` | c013 (INDE 22) | c003 (INDE 2023) | c003 (INDE 2024) | c003 (INDE 2025) |
| `iaa_original` | c026 | c030 | c030 | c032 |
| `ieg_original` | c027 | c031 | c031 | c033 |
| `ips_original` | c028 | c032 | c032 | c034 |
| `ipp_original` | **não existe** | c033 | c033 | c035 |
| `ida_original` | c030 | c035 | c035 | c037 |
| `nota_matematica_original` | c031 | c036 | c036 | c038 |
| `nota_portugues_original` | c032 | c037 | c037 | c039 |
| `nota_ingles_original` | c033 | c038 | c038 | c040 |
| `atingiu_pv_original` | c035 | c040 | c040 | c042 |
| `ipv_original` | c036 | c041 | c041 | c043 |
| `ian_original` | c037 | c042 | c042 | c044 |
| `fase_ideal_original` | c038 | c043 | c043 | c045 |
| `defasagem_original` | c039 | c044 | c044 | c046 |

Em 2023, `INDE 23` (c017) aparece também como histórico/repetição e **não** substitui o indicador corrente `INDE 2023` (c003), pendente de eventual comparação controlada. Em 2024/2025, campos `INDE 22`, `INDE 23`, `INDE 24` e pedras históricas **não** serão usados como avaliações correntes dos respectivos anos.

## Campos restritos e duplicados

- Nome: c004 em 2022; c006 em 2023–2025. Data/ano de nascimento: c005 em 2022; c007 em 2023–2025. Não disponibilizar nomes e datas de nascimento na Silver gerencial/Gold/Genie; não assumir que `Nome` de 2025 é anonimizado sem confirmação.
- Instituição de ensino (c009 em 2022, c011 nos demais), `Escola` (c048 em 2024, c050 em 2025), recomendações de psicologia, identificações de avaliadores e textos livres: preservar na Bronze restrita, não disponibilizar diretamente ao Genie.
- Cabeçalho duplicado em 2023: `Destaque IPV` nas posições **c047 e c048**. Preservar separadamente, sem colapsar.
- Cabeçalho duplicado em 2024: `Ativo/ Inativo` nas posições **c049 e c050**. Preservar separadamente, sem escolher arbitrariamente.
- `Ativo/ Inativo` em 2025 aparece como c051. A semântica e compatibilidade entre os anos dependem de inspeção adicional.
- `IPP` é estruturalmente indisponível em 2022; ausência não equivale a zero.

## Chave e limites temporais

- Silver de granularidade aluno-ano. O identificador de domínio é `historico_2022_2024` para 2022–2024 e `2025` para 2025.
- `RA-X` em 2025 **não é** o mesmo aluno que `RA-X` de 2022–2024. Nunca realizar join individual entre domínios por RA.
- Acompanhamento individual 2022–2024 ainda sujeito a auditoria de idade, gênero e ano de ingresso. Comparações 2025 × histórico apenas em nível agregado e com ressalvas de composição.
- Verificar RA não nulo e unicidade dentro de cada ano antes da gravação da Silver.

## Regras candidatas de qualidade (não executar às cegas)

- Manter valor original e criar valor analítico separado para indicadores. `#N/A`, `#DIV/0!`, `INCLUIR`, texto vazio e o marcador `75` não são notas válidas no domínio 0–10; registrar motivo da invalidez. Não transformar 75 em 7,5.
- Valores ligeiramente superiores a 10 permanecem rastreáveis e recebem flag, pendentes de definição metodológica; não arredondar silenciosamente.
- Preservar sinal de `defasagem`; negativo significa defasado. Preservar pedra original; padronizar `Agata` para `Ágata` sem recalcular conceito.
- Observar categorias reais de `Fase` antes de mapear 2025. Código 9 de 2024 não significa automaticamente Fase 8.
- Criar flags para valores ausentes, fora de escala, fase desconhecida e inconsistência longitudinal 2022–2024. Não fazer imputação automática.
- `Atingiu PV` (evento) e `IPV` (indicador numérico) são diferentes.

## Primeiro diagnóstico (sem escrita)

O notebook [`02_tratamento_silver.py`](../../notebooks/02_tratamento_silver.py) inicia com **perfilamento somente leitura**: contagens por ano, RAs nulos/duplicados, quantidade de INDE numérico e distribuição agregada dos códigos de fase. Não cria nenhuma tabela Silver até aprovadas as regras. Registros individuais não devem ser impressos nem armazenados no repositório.

## Resultados do perfilamento executado em 05/12/2026

Resultados agregados informados a partir da execução do notebook no Databricks:

| Ano | Registros | RAs distintos | RAs ausentes | INDE numérico conversível | INDE com marcadores |
|---|---:|---:|---:|---:|---:|
| 2022 | 860 | 860 | 0 | 860 | 0 |
| 2023 | 1.014 | 1.014 | 0 | 931 | 83 |
| 2024 | 1.156 | 1.156 | 0 | 1.054 | 102 |
| 2025 | 1.062 | 1.062 | 0 | 1.062 | 0 |

Não houve RA duplicado em um mesmo ano. Os **3.907 INDEs numericamente conversíveis foram validados dentro da escala 0–10**; os 185 restantes são marcadores de dados indisponíveis, que permanecerão nulos analíticos com indicação da causa.

| Ano | INDE mínimo numérico | INDE máximo numérico | Valores abaixo de 0 | Valores acima de 10 | Sentinela 75 |
|---|---:|---:|---:|---:|---:|
| 2022 | 3,032 | 9,442 | 0 | 0 | 0 |
| 2023 | 3,745541667 | 9,3712 | 0 | 0 | 0 |
| 2024 | 3,7894777778 | 9,531325 | 0 | 0 | 0 |
| 2025 | 2,6900000000000004 | 9,76 | 0 | 0 | 0 |

A comparação acima é **somente de escala e conversibilidade**; a comparabilidade metodológica do índice entre anos ainda exige cuidado. O cálculo é obtido diretamente das colunas correntes e foi executado no Databricks em 05/12/2026.

A distribuição da coluna `Fase` encontrou **8 categorias em 2022**, **9 em 2023**, **72 em 2024** e **88 em 2025**. Em 2025: `ALFA` = 73, os códigos com prefixo 9 somam **32** (`9A`, `9B`, `9H`, `9M`), os de prefixo 10 somam **14** (`10A`, `10M`) e `11A` soma **30**. Assim, **76 registros** utilizam prefixos 9/10/11 e não devem ser forçados para fases 1–8. Em 2024, o código isolado `9` representa **38 registros**, também pendentes de confirmação semântica.

**Decisão implementada na Silver v1:** preservar `fase_original`; normalizar `0`/`ALFA` e as fases explícitas de 2022–2023; **não atribuir fases pedagógicas aos códigos de turma de 2024–2025**, incluindo prefixos 1–8 e 9–11, sem evidência metodológica. Esses códigos têm `fase_status = codigo_sem_mapeamento`.

## Próximas decisões

1. [x] Validar quantidade e categorias de `Fase` em 2025 e a presença de identificadores duplicados (concluído no perfilamento).
2. Confirmar a definição do INDE corrente 2023 e eventual divergência com `INDE 23`.
3. Definir a categoria de fase 9 e o tratamento de 2025 antes de padronizar séries.
4. [ ] Ampliar testes com dados sintéticos e validar as normalizações/flags já materializadas em `silver_aluno_ano`.

## Primeira construção controlada (executada em 05/12/2026)

O notebook [`02b_construcao_silver.py`](../../notebooks/02b_construcao_silver.py) criou uma tabela restrita `workspace.passos_magicos.silver_aluno_ano` por ano/aluno, com indicadores correntes, valores originais, estados de validade e rastreabilidade. Ele **não sobrescreve uma Silver existente**. Exclui nomes, datas de nascimento, escolas, recomendações e textos psicossociais. Conserva o RA apenas na tabela restrita para análises longitudinais futuras de 2022–2024, nunca juntando 2025 aos anos anteriores.

Fases codificadas de 2024 e 2025 são mantidas no original e têm `fase_status = codigo_sem_mapeamento`, sem interpretações pedagógicas inventadas. Divergências longitudinais por idade/gênero/ingresso serão adicionadas em versão posterior, após auditoria da regra. A tabela de Silver não deve ser conectada diretamente ao Genie gerencial.

## Evidência de execução da Silver v1 (05/12/2026)

Saída agregada da execução no Databricks, compartilhada pelo operador (não é um registro de estudantes):

```text
Pré-validações aprovadas: 4.092 linhas, RAs únicos por ano e INDEs conferidos.
2022: linhas=860 | INDE válido=860 | fases pendentes=0
2023: linhas=1014 | INDE válido=931 | fases pendentes=0
2024: linhas=1156 | INDE válido=1054 | fases pendentes=960
2025: linhas=1062 | INDE válido=1062 | fases pendentes=989
Silver criada. Manter acesso restrito; não expor dados individuais no Genie.
```

**Totais:** 4.092 registros Silver; 3.907 INDEs válidos; 185 sem INDE analítico; 1.949 linhas com fase codificada não mapeada (2024: 960; 2025: 989). A marcação de fase significa **ausência de interpretação pedagógica confirmada**, não que os registros sejam inválidos. As 196 linhas `ALFA` de 2024 e 73 linhas `ALFA` de 2025 estão mapeadas.

**Controle de risco:** os RAs são exclusivos por ano e `dominio_ra` isola 2025 da série 2022–2024. Os nomes e detalhes psicossociais não foram copiados para a Silver v1, mas RA e indicadores continuam em nível de aluno; **não dar acesso gerencial/Genie diretamente a esta tabela**.

**Próximo aceite:** reconciliação SQL de contagens e status da Silver, auditoria de qualidade de indicadores e investigação documental da semântica de fase, antes da modelagem Gold.

## Reconciliação independente por SQL (05/12/2026)

Consulta agregada executada no SQL Editor sobre `workspace.passos_magicos.silver_aluno_ano`, posteriormente à criação da tabela, confirmou:

| Ano | Registros | RAs distintos | INDE válido | INDE inválido | Fases pendentes |
|---|---:|---:|---:|---:|---:|
| 2022 | 860 | 860 | 860 | 0 | 0 |
| 2023 | 1.014 | 1.014 | 931 | 83 | 0 |
| 2024 | 1.156 | 1.156 | 1.054 | 102 | 960 |
| 2025 | 1.062 | 1.062 | 1.062 | 0 | 989 |
| **Total** | **4.092** | — | **3.907** | **185** | **1.949** |

Fonte da evidência: retorno da consulta SQL compartilhado durante a execução; não foram compartilhados registros individuais. A verificação reconcilia **contagens e classificação de INDE**, mas não comprova por si só o significado pedagógico de fases codificadas nem a validade dos demais indicadores.

### Próxima investigação — fase versus turma

Antes de mapear 2024 e 2025, comparar agregadamente os campos `fase_original` e `turma_original` na Silver. Mesmo quando forem iguais, isto não prova o nível acadêmico representado pelo prefixo numérico. Somente após esclarecer essa semântica avançar para os indicadores por fase na Gold.

## Verificação Fase × Turma — SQL independente (05/12/2026)

Resultado da consulta agregada executada sobre `workspace.passos_magicos.silver_aluno_ano`:

| Ano | Total | Fase = Turma | Fase diferente de Turma | Sem comparação |
|---|---:|---:|---:|---:|
| 2024 | 1.156 | 960 | 196 | 0 |
| 2025 | 1.062 | 989 | 73 | 0 |

As quantidades de divergências coincidem numericamente com a quantidade de registros `ALFA` por ano (196 e 73), mas a consulta executada **não cruzou explicitamente** a divergência com `ALFA`. Precisamos confirmar esse cruzamento em um teste específico.

A igualdade `Fase = Turma` em grande parte das linhas indica reutilização do código entre os dois campos, **não demonstra que o prefixo de cada código corresponde a uma fase pedagógica**. Permanecem 1.949 registros com código de fase ainda não mapeado na Silver. Não substituir os valores originais, nem aplicar mapeamento de prefixos 9, 10 ou 11 até validar a semântica em documentos oficiais.

## Validação específica das divergências Fase × Turma

Consulta sobre `workspace.passos_magicos.silver_aluno_ano` executada em 06/12/2026, agrupando `ALFA`, igualdade `Fase = Turma` e outras divergências:

| Ano | Alfabetização (ALFA) | Fase igual à Turma | Outra divergência |
|---|---:|---:|---:|
| 2024 | 196 | 960 | 0 |
| 2025 | 73 | 989 | 0 |

**Resultado confirmado:** não há divergências fora do grupo `ALFA`, e todos os demais registros de 2024–2025 contêm códigos iguais nas duas colunas. Isso caracteriza duplicação do código entre os campos, **não demonstra** equivalência entre prefixo numérico e fase pedagógica. Manter os 1.949 registros com `fase_status = codigo_sem_mapeamento` até confirmar significado em documentação oficial.

**Próximas verificações:** analisar os códigos `fase_original` × `fase_ideal_original` apenas em agregados, buscar definição formal de fases e de turmas, e testar a qualidade dos demais indicadores da Silver antes de finalizar o Marco 3.

## Referência externa para validar fase 9 de 2024

O [Relatório de Atividades 2024 da Passos Mágicos](https://passosmagicos.org.br/wp-content/uploads/2025/05/relatorio_de_atividades_2024_compressed.pdf) apresenta, no quadro **Alunos e turmas por fase** (página indicada como 15 no documento), uma **Fase 9 com 38 alunos**, exatamente a quantidade do código `9` observado em `PEDE2024`. A [carta aberta de 2022](https://passosmagicos.org.br/carta-aberta-fases-de-aprendizagem/) também descreve uma organização por fases de aprendizagem.

A coincidência das contagens fortalece a hipótese de que o código isolado `9` de 2024 corresponda à Fase 9. **Ainda não alterar a transformação** sem comparar também os totais dos demais prefixos de 2024 com o quadro oficial e investigar as divergências de escopo/contagens entre relatório e base PEDE. Não extrapolar essa hipótese para prefixos 9, 10 e 11 de 2025 automaticamente.

### Confronto completo com o relatório oficial — 06/12/2026

Conferência da tabela **Alunos e turmas por fase**, página 15 do Relatório de Atividades 2024, com o resultado SQL da base PEDE (total de 1.156):

| Fase | PEDE2024 | Relatório 2024 | Diferença |
|---|---:|---:|---:|
| ALFA | 196 | 196 | 0 |
| 1 | 185 | 185 | 0 |
| 2 | 185 | 185 | 0 |
| 3 | 211 | 211 | 0 |
| 4 | 115 | 114 | +1 |
| 5 | 100 | 100 | 0 |
| 6 | 25 | 24 | +1 |
| 7 | 37 | 37 | 0 |
| 8 | 64 | 64 | 0 |
| 9 | 38 | 38 | 0 |
| **Total** | **1.156** | **1.154** | **+2** |

**Conclusão:** correspondência exata em 8 dos 10 grupos e diferenças de um registro nos grupos 4 e 6. A evidência sustenta fortemente interpretar, em **2024**, o prefixo do código de turma como número da fase, inclusive **Fase 9**. Duas observações adicionais no PEDE devem permanecer explicitamente registradas; não remover nem corrigir sem explicação. A descrição narrativa do PAC no mesmo relatório menciona oito fases e alfabetização, embora a própria tabela inclua Fase 9 — usar a tabela quantitativa ao documentar essa correspondência.

**Decisão para próxima versão:** criar um campo derivado `fase_proposta` de 2024, auditável e distinto de `fase_original`, conservando marcação de validação baseada no relatório oficial. Evitar reconstruir ou sobrescrever a Silver v1 sem migração/testes.

**2025 permanece em análise independente.** O [portal de indicadores de 2025](https://passosmagicos.org.br/impacto-e-transparencia/) menciona explicitamente fases 8 a 10 e fase 11, tornando os códigos 10/11 plausíveis como fases reais, mas isso não valida automaticamente o mapeamento por prefixo na base PEDE2025, cujo universo (1.062) é diferente dos 1.350 aprendizes informados no portal. Próxima comparação: agrupar dados de 2025 em ALFA, 1–3, 4–7, 8–10 e 11 e confrontar com o perfil público apenas de forma agregada, reconhecendo a diferença de população.

## Confirmação da distribuição de fases de 2025

Consulta agregada executada no SQL Editor sobre 1.062 registros PEDE2025:

| Faixa | Estudantes PEDE | % PEDE | % de referência divulgado pela ONG |
|---|---:|---:|---:|
| ALFA | 73 | 6,87% | 7% |
| 1–3 | 483 | 45,48% | 45% |
| 4–7 | 401 | 37,76% | 38% |
| 8–10 | 75 | 7,06% | 7% |
| 11 | 30 | 2,82% | 3% |
| **Total** | **1.062** | **100%** | **100%** |

Fonte para os grupos e percentuais arredondados da ONG: [Indicadores de Impacto 2025](https://passosmagicos.org.br/impacto-e-transparencia/). O maior desvio absoluto é **0,48 ponto percentual**. Evidência forte de que o prefixo numérico em 2025 reflete a fase de aprendizagem, corroborando a correspondência quase completa por fase no relatório de 2024. A população total das fontes pode ser diferente. A coincidência não valida vínculo individual dos RAs entre 2025 e anos anteriores.

**Decisão de próxima versão:** mapear separadamente ALFA e prefixos numéricos de 1 a 9 em 2024 e de 1 a 11 em 2025, preservando `fase_original` e `turma_original` e mantendo flag de origem/metodologia. Não reutilizar a Silver v1 por sobrescrita; testar a visão `silver_aluno_ano_fases_v2` antes de usá-la na Gold.


## Resultado da execução da visão de fases v2 (06/12/2026)

Resultado independente no SQL Editor sobre `workspace.passos_magicos.silver_aluno_ano_fases_v2`:

| Ano | Total | Mapeados com evidência | Códigos a revisar |
|---|---:|---:|---:|
| 2022 | 860 | 860 | 0 |
| 2023 | 1.014 | 1.014 | 0 |
| 2024 | 1.156 | 1.156 | 0 |
| 2025 | 1.062 | 1.062 | 0 |
| **Total** | **4.092** | **4.092** | **0** |

**Status técnico:** a visão de mapeamento v2 foi criada e reconciliada com 4.092 registros. A Silver física v1 continua preservada. Os 1.949 códigos de 2024–2025 antes pendentes agora têm um nível derivado documentado. **Status semântico:** o mapeamento é sustentado por correspondência agregada a relatórios, mas não substitui uma validação contratual linha a linha; a diferença de dois estudantes de 2024 permanece registrada.

**Próxima etapa:** auditar cobertura e status dos demais indicadores originais, preservando os dados sensíveis da Bronze e evitando expor `silver_aluno_ano` ou `silver_aluno_ano_fases_v2` diretamente ao Genie. Consulta em [`sql/02d_auditoria_indicadores_silver.sql`](../../sql/02d_auditoria_indicadores_silver.sql). A Gold só deve usar campos aprovados e agregados com denominadores explícitos.

## Auditoria 02d — cobertura dos indicadores (06/12/2026)

Consulta `sql/02d_auditoria_indicadores_silver.sql` executada no Databricks e exportada como CSV de **resultados agregados**. As quantidades abaixo representam registros com status `valido` em cada indicador (não são necessariamente o total de notas preenchidas na origem).

| Indicador | 2022 | 2023 | 2024 | 2025 |
|---|---:|---:|---:|---:|
| INDE | 860 | 931 | 1.054 | 1.062 |
| IAA | 860 | 951 | 932 | 1.062 |
| IEG | 860 | 938 | 1.156 | 1.062 |
| IPS | 860 | 945 | 1.054 | 1.062 |
| IPP | 0* | 938 | 1.054 | 1.062 |
| IDA | 860 | 937 | 1.055 | 1.062 |
| IPV | 860 | 912 | 1.054 | 1.062 |
| IAN | 860 | 1.014 | 1.156 | 1.062 |
| Matemática | 858 | 937 | 1.051 | 1.032 |
| Português | 858 | 937 | 1.050 | 1.032 |
| Inglês | 283 | 334 | 474 | 476 |

* `IPP` não existe na planilha 2022: indisponibilidade estrutural, **não** 860 erros de alunos.

Resultados de qualidade: **26 estudantes em 2023 e 122 em 2024** apresentam ao menos um entre os indicadores/notas IAA, IEG, IPS, IPP, IDA, IPV, IAN, Matemática, Português ou Inglês com status `fora_escala`. **148 registros distintos ao todo (3,62% de 4.092)**; a contagem considera pessoas-ano, não quantidades de campos inválidos. Em 2022 e 2025, zero registros nessa condição. O INDE numérico de todos os anos já foi validado dentro da escala 0–10.

A cobertura de Inglês é de apenas **1.567/4.092 (38,29%)** — investigar oferta, aplicabilidade por fase e marcações de ausência, sem atribuir notas zero. Em 2025, os sete indicadores PEDE principais têm 1.062 valores válidos cada, mas Matemática/Português têm 1.032 e Inglês 476.

**Atenção metodológica:** a contagem de `fora_escala` não identifica ainda *quais* indicadores, valores ou causas motivaram os registros; erros de arredondamento e valores realmente inválidos precisam ser diferenciados, mantendo o valor original e o motivo. Não imputar zeros nem eliminar linhas.

**Próximo teste:** executar [`sql/02e_detalhamento_status_indicadores.sql`](../../sql/02e_detalhamento_status_indicadores.sql), que agrupa por ano, indicador e status inválido para localizar as 148 ocorrências. Depois, investigar as regras por fase e a disponibilidade das disciplinas antes de modelar médias na Gold.

## Auditoria 02e — status de indicadores (06/12/2026)

**Fonte:** CSV exportado da consulta `sql/02e_detalhamento_status_indicadores.sql` no SQL Editor do Databricks, com 29 linhas agregadas e colunas `ano`, `indicador`, `situacao`, `quantidade`. Não inclui dados individuais; o CSV de trabalho não deve ser versionado.

### Fora da escala

| Ano | Indicador | Status | Ocorrências |
|---|---|---|---:|
| 2023 | IPV | `fora_escala` | 26 |
| 2024 | IAA | `fora_escala` | 122 |
| **Total** | | | **148** |

As 148 ocorrências correspondem a **registros aluno-ano**; não a 148 estudantes únicos. Essas são as únicas combinações com `fora_escala` no arquivo.

### Estados de ausência e marcador

- INDE: 83 marcadores em 2023 e 102 em 2024.
- IPP: 860 ausências estruturais em 2022 (a coluna não existe).
- Inglês: ausente em 577 (2022), 680 (2023), 682 (2024) e 586 (2025) registros.
- Matemática e Português: 30 ausências cada em 2025.
- Sem entradas `nao_numerico` no CSV, após classificação vigente da Silver.
- A soma dos status `ausente` e `marcador` **não equivale a alunos distintos**; cada linha representa um campo/ano/status.

**Possível divergência a investigar:** a análise anterior da fonte mencionava valores sentinela numéricos `75` na coluna IAA de 2024, mas a consulta 02e não retorna status `marcador` para IAA em 2024 (traz 102 `ausente` e 122 `fora_escala`). Um valor como `75.0` pode ter sido classificado como fora da escala em vez de marcador se o tratamento verificou somente a string literal `75`. Isto é **hipótese, não fato**; executar [`sql/02f_investigar_fora_escala.sql`](../../sql/02f_investigar_fora_escala.sql) antes de qualquer correção de código.

**Decisão temporária:** manter Silver v1 e visão de fases v2 intactas. Não imputar zero, não recalcular indicadores e não promover IAA/IPV fora de escala à Gold até auditar a representação numérica.

## Auditoria 02f — extrapolações pequenas de escala (06/12/2026)

Duas saídas agregadas do SQL Editor, sem dados individuais:

| Ano | Indicador | Classificação | Ocorrências |
|---|---|---|---:|
| 2023 | IPV | acima de 10 até 10,05 | 26 |
| 2024 | IAA | acima de 10 até 10,05 | 122 |
| **Total** | | | **148** |

A segunda consulta da auditoria 02f, que procura **equivalentes numéricos de 75 somente nas duas colunas investigadas**, não retornou linhas. Portanto, os 148 casos não são a sentinela 75 naqueles campos. Isso **não refuta** sentinelas 75 em outras colunas ou outras versões de fonte. A auditoria anterior menciona valores 75 de outra análise que devem ser verificados na base oficial corrente.

**Decisão provisória:** manter os valores originais na Silver e o status `fora_escala`. O fato de estarem próximos de 10 sugere investigar arredondamentos ou fórmulas, mas não autoriza truncar para 10 nem arredondar sem validar a metodologia PEDE. A comparação para sensibilidade deve usar dois cenários: (1) estrito, excluindo valores maiores que 10; (2) *hipotético*, incluindo os valores no intervalo (10,10,05] como 10. Nenhuma mudança na Silver física antes do aceite.

**Consulta seguinte:** [`sql/02g_impacto_tolerancia_indicadores.sql`](../../sql/02g_impacto_tolerancia_indicadores.sql). Contém duas consultas agregadas: extremos dos valores fora de escala e impacto da hipótese de tolerância sobre as médias de IPV 2023 e IAA 2024.

## Auditoria 02g — sensibilidade das médias (resultado 2 de 2)

Resultado agregado da segunda consulta SQL `sql/02g_impacto_tolerancia_indicadores.sql` compartilhado em 06/12/2026:

| Ano | Indicador | N estrito | N candidato (10, 10,05] | Média estrita | Média com teto hipotético | Diferença |
|---|---|---:|---:|---:|---:|---:|
| 2023 | IPV | 912 | 26 | 7,971390 | 8,027620 | +0,056230 |
| 2024 | IAA | 932 | 122 | 8,352651 | 8,543331 | +0,190680 |

**Leitura:** a maior parte da mudança da média vem da **inclusão de 26/122 valores antes excluídos**, e não do ajuste de centésimos acima de 10 para 10. A diferença de ~0,191 ponto em IAA 2024 é relevante o suficiente para documentar no dashboard/denominadores. Este resultado demonstra impacto de um **cenário hipotético** e não aprova automaticamente mudar a Silver.

**Ainda pendente:** primeira saída do 02g, com menores/maiores valores e distribuição das extrapolações, necessária para definir limiar de tolerância e validar que todos os candidatos estão suficientemente próximos do teto. Não alterar a tabela física Silver, nem substituí-la sem testes. Se a regra for aprovada, criar indicador analítico derivado e flag de ajuste, mantendo valor original e ambos os cenários auditáveis.

## Decisão após a auditoria 02g — teto conservador e auditável (06/12/2026)

A primeira consulta `02g_impacto_tolerancia_indicadores.sql` confirmou que todos os valores fora da escala selecionados têm **exatamente um mesmo valor por indicador/ano**:

| Ano | Indicador | Registros | Mínimo | Máximo | Excesso médio sobre 10 |
|---|---|---:|---:|---:|---:|
| 2023 | IPV | 26 | 10,01 | 10,01 | 0,01 |
| 2024 | IAA | 122 | 10,002 | 10,002 | 0,002 |

Nenhum outro valor fora de escala foi identificado pela auditoria 02e. A distribuição por faixas não registrou casos entre 10,01 e 10,05. A segunda consulta 02g já havia medido a mudança das médias: IPV 2023 de 7,971390 para 8,027620 (**+0,056230**); IAA 2024 de 8,352651 para 8,543331 (**+0,190680**) ao reincluir 26/122 registros. O aumento decorre principalmente da reinclusão de notas altas, não dos centésimos cortados.

**Regra analítica aprovada para implementação controlada:** para valores dos indicadores IPV (2023) e IAA (2024) com `fora_escala` estritamente acima de 10 e **até 10,01 inclusive**, utilizar `10` como valor analítico derivado. O limite de tolerância é uma decisão deste projeto, **não** uma correção oficial da ONG. Usar conversão `DECIMAL(18,6)` ao comparar para evitar artefatos de ponto flutuante; jamais aplicar a notas de disciplinas ou a outros indicadores/anos automaticamente.

Requisitos de governança: manter intactos `ipv_original`/`iaa_original`, `ipv`/`iaa` e `ipv_status`/`iaa_status` da Silver v1; acrescentar `ipv_analitico_v3`, `iaa_analitico_v3`, flags e estados de ajuste numa **visão separada e restrita**, `silver_aluno_ano_indicadores_v3`. Ver [`sql/02h_teto_tolerancia_indicadores.sql`](../../sql/02h_teto_tolerancia_indicadores.sql). Esse arquivo foi preparado e **ainda precisa ser executado/validado no Databricks**. Não expor uma visão com RA e indicadores individuais diretamente ao Genie; criar agregações Gold com contagem de válidos e de ajustes.

Monitorar variações na fonte futura: valores acima de 10,01 não são aceitos; valores fora da escala em outros indicadores permanecem inválidos até revisão específica. Preservar comparabilidade dos cenários estrito e ajustado.

## Evidência da execução 02h — Silver v3 (06/12/2026)

**Fonte da evidência:** duas saídas do SQL Editor do Databricks, compartilhadas pelo usuário; somente agregados. A primeira instrução retornou `OK` (criação da View). A segunda confirmou:

| Ano | Registros | IPV ajustados | IAA ajustados | IPV válidos com tolerância | IAA válidos com tolerância |
|---|---:|---:|---:|---:|---:|
| 2022 | 860 | 0 | 0 | 860 | 860 |
| 2023 | 1.014 | 26 | 0 | 938 | 951 |
| 2024 | 1.156 | 0 | 122 | 1.054 | 1.054 |
| 2025 | 1.062 | 0 | 0 | 1.062 | 1.062 |
| **Total** | **4.092** | **26** | **122** | — | — |

A View restrita `workspace.passos_magicos.silver_aluno_ano_indicadores_v3` foi criada e os 148 ajustes ficaram limitados aos dois indicadores/anos previstos. A consulta manteve as 4.092 observações, e nenhuma tabela Bronze ou Silver foi regravada. Os valores originais e estados estritos continuam disponíveis na Silver física.

A tolerância de 0,01 é uma política analítica do projeto, não alteração oficial de notas pela ONG. Para a Gold usar preferencialmente `ipv_analitico_v3` e `iaa_analitico_v3`, publicando o denominador de observações válidas e a contagem dos ajustes, com acesso a detalhes individuais restrito.

### Próxima auditoria — vínculos 2022–2024

Executar [`sql/02i_auditoria_longitudinal.sql`](../../sql/02i_auditoria_longitudinal.sql), **somente leitura**. Confere sobreposições de RA, inconsistências declaradas de gênero e de ano de ingresso, e variação de idade entre anos. Os RAs de 2025 são expressamente excluídos; não existe vínculo individual confiável com anos anteriores. Resultados da auditoria devem permanecer agregados no GitHub.

## Auditoria 02i — vínculos longitudinais (06/12/2026)

Resultados agregados da consulta `sql/02i_auditoria_longitudinal.sql` compartilhados pelo usuário. O primeiro resultado foi apresentado em screenshot; o segundo, em CSV exportado do SQL Editor, sem RA ou dados individuais.

**Interseções distintas de RA no domínio `historico_2022_2024`:**
- 2022 ∩ 2023: **600**
- 2023 ∩ 2024: **765**
- 2022 ∩ 2024: **472**
- 2022 ∩ 2023 ∩ 2024: **468**

A interseção de 2022 e 2024 contém **4 estudantes que não aparecem em 2023** (472 menos 468). Esses resultados são pares de RAs, e não demonstram por si sós consistência cadastral perfeita.

**Auditoria de pares consecutivos:**

| Auditoria | 2022 → 2023 | 2023 → 2024 |
|---|---:|---:|
| RAs em comum | 600 | 765 |
| Pares com idade disponível | 600 | 765 |
| Variação de idade diferente de +1 | 108 | 21 |
| Variação de idade menor que 0 ou maior que +2 | 3 | 1 |
| Pares com gênero informado | 600 | 765 |
| Gênero declarado divergente | 12 | 0 |
| Pares com ano de ingresso informado | 600 | 765 |
| Ano de ingresso divergente | 0 | **199** |

**Principal achado:** 199/765 (**26,0%**) dos pares 2023→2024 têm divergência no ano de ingresso, enquanto 2022→2023 tem zero. Investigar se é atualização de cadastro, mudança de definição, valores deslocados de coluna ou inconsistência; não corrigir por suposição. O fato de 108 idades não variarem em exatamente +1 entre 2022 e 2023 pode refletir datas de extração/avaliação diferentes; somente saltos negativos ou acima de +2 foram isolados como atípicos neste primeiro controle. As 12 divergências de gênero declarado podem decorrer de alterações do registro ou de problemas cadastrais; não atribuir causa sem evidência e não expor dados individuais.

**Governança:** preservar RAs e valores brutos, sem descarte automático. 2025 nunca participa de joins individuais por RA, devido à renumeração. Na Gold, permitir trajetórias 2022–2024 somente com documentação de universo, critérios de acompanhamento e flags de qualidade; não afirmar causalidade. Conferir os 199 pares antes de consolidar coortes.

**Próximo teste:** [`sql/02j_distribuicao_divergencias_longitudinais.sql`](../../sql/02j_distribuicao_divergencias_longitudinais.sql), com distribuição agregada das diferenças de ano de ingresso 2023–2024 e dos saltos de idade em pares consecutivos. Nenhuma escrita de dados.

## Hipóteses ajustadas para a auditoria 02j (06/12/2026)

Conforme discussão do projeto, o critério de **plausibilidade da variação de idade** entre pares consecutivos é de **0 a +2 anos, inclusive**. Por haver datas de referência potencialmente diferentes, valores 0, +1 e +2 não causam exclusão automática. Diferenças negativas ou maiores que +2 recebem flag de investigação — não são prova isolada de troca de identidade. A auditoria 02i já havia encontrado 3 pares atípicos em 2022–2023 e 1 em 2023–2024.

As **199 divergências do ano de ingresso** entre 2023 e 2024 devem ser estratificadas por alteração de -1, -2, +1, +2 e magnitudes maiores. Mudanças positivas pequenas **podem** refletir reingresso, mas também correção ou atualização cadastral, definição do campo ou erro de preenchimento. Apenas o ano de ingresso não informa saída e retorno do aluno; portanto **não criar automaticamente flag de reingresso comprovado**.

Há **4 RAs presentes em 2022 e 2024, mas não em 2023**, pois 472 aparecem em ambos os anos extremos, enquanto 468 estão nos três. Trata-se de **candidatos a interrupção de observação na base**, não confirmação de evasão ou reingresso. Precisaríamos de datas de desligamento/retorno ou registros administrativos confiáveis para afirmar reingresso.

A consulta [`02j_distribuicao_divergencias_longitudinais.sql`](../../sql/02j_distribuicao_divergencias_longitudinais.sql) foi refinada para apresentar diferenças de **exatamente 1 e 2 anos separadamente**, além das mudanças maiores. O projeto permanece na etapa de diagnóstico, sem alterações na Silver e sem qualquer junção individual de RA de 2025.

## Auditoria 02j — resultados e interpretação (06/12/2026)

Resultados agregados das duas consultas do `02j_distribuicao_divergencias_longitudinais.sql`, executadas no Databricks e compartilhadas como imagens:

**Variação de idade em pares consecutivos**

| Delta de idade | 2022→2023 (600 pares) | 2023→2024 (765 pares) |
|---|---:|---:|
| 0 ano | 105 | 0 |
| +1 ano | 492 | 744 |
| +2 anos | 0 | 20 |
| Negativo | 2 | 0 |
| Maior que +2 | 1 | 1 |
| **Total** | **600** | **765** |

**1.361 de 1.365 pares (99,7%)** têm delta de idade entre 0 e +2 anos, considerados plausíveis à luz de datas de preenchimento possivelmente diferentes. Os outros quatro pares permanecem com flag de revisão. Plausibilidade etária não garante vínculo pessoal válido em todos os registros.

**Variação no ano declarado de ingresso (2023→2024)**

| Delta do ano de ingresso | Pares |
|---|---:|
| Sem mudança | 566 |
| Mais recente em 1 ano (+1) | 29 |
| Mais recente em 2 anos (+2) | 81 |
| Mais recente em 3 anos ou mais (+3+) | 79 |
| Mais antigo em 1 ano (-1) | 2 |
| Mais antigo em 2 anos (-2) | 8 |
| **Total** | **765** |

Há **199 pares com ingresso divergente (26,0% dos 765)**: 189/199 (**95%**) deslocados para anos mais recentes; 110 com +1 ou +2 anos e 79 com +3 anos ou mais. Apenas 10 pares tiveram deslocamento para anos mais antigos. A predominância de mudanças positivas sugere possível atualização/recadastramento, redefinição de campo ou reingresso, mas **não permite provar reingresso** sem dados administrativos de saída/retorno. A auditoria 2022→2023 não encontrou divergências de ingresso nos 600 pares, tornando a concentração em 2024 merecedora de análise específica.

**Decisão de qualidade:** conservar valores originais dos três anos; não alterar automaticamente o ano de ingresso em nenhum par; não eliminar alunos por divergência cadastral. A coorte longitudinal pode continuar em caráter exploratório, com flag para registros de ingresso divergente. Não cruzar individualmente os RAs de 2025.

**Próxima verificação:** consulta [`sql/02k_diagnostico_ano_ingresso_2024.sql`](../../sql/02k_diagnostico_ano_ingresso_2024.sql), que verifica para qual período o ano de ingresso foi alterado em 2024 sem imprimir RAs. O objetivo é avaliar concentração no novo ano de referência e diferenciar hipótese de recadastro versus reingresso, sem atribuir causa não comprovada.

## Auditoria 02k — destino do ano de ingresso em 2024 (06/12/2026)

Resultado da consulta `sql/02k_diagnostico_ano_ingresso_2024.sql` executada no Databricks, com pares de RA de 2023 e 2024 (2025 excluído):

| Delta 2024 menos 2023 | Destino reportado em 2024 | Pares |
|---|---|---:|
| Sem mudança | 2023 | 245 |
| Sem mudança | Até 2022 | 321 |
| +1 ano | Até 2022 | 29 |
| +2 anos | Até 2022 | 81 |
| +3 anos ou mais | Até 2022 | 79 |
| −1 ano | Até 2022 | 2 |
| −2 anos | Até 2022 | 8 |
| **Total** | | **765** |

Dos **199 pares com ano de ingresso divergente**, **todos passaram a declarar um ano de ingresso até 2022**, mesmo os 189 que deslocaram o ano para mais recente. **Nenhum desses 199 foi recadastrado com ano de ingresso 2023 ou 2024**, no campo observado. Entre os 566 sem divergência, 245 reportam 2023 em ambas as abas e 321 reportam ano até 2022.

**Interpretação e decisão:** os dados não sustentam a hipótese de que a divergência indique, por si só, reingresso ocorrido em 2024. Continuam plausíveis revisão cadastral retrospectiva, mudança do critério de ingresso ou erro de preenchimento. O evento de evasão ou reingresso não está comprovado; não usar as diferenças para identificar entradas/saídas individuais. Preservar `ano_ingresso_reportado` ano a ano e sinalizar divergências quando fizer análises de coorte. Nenhuma linha individual descartada nem Silver física alterada.

**Encerramento da primeira rodada de qualidade Silver:** Bronze e Silver reconciliadas, mapeamento das fases v2 validado por total e referência, ajuste analítico de IPV/IAA v3 auditado, e vínculos longitudinais 2022–2024 descritos com ressalvas (12 divergências no gênero declarado; quatro pares com idade atípica; 199 alterações do ano de ingresso). 2025 permanece isolado para joins individuais. Isso permite iniciar **Gold agregada**, com denominadores explícitos, métricas não causais, e bloqueio de dados de nível aluno para Genie.
