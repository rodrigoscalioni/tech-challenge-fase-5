# Fase 5 — Datathon Passos Mágicos

Projeto de Engenharia de Dados e Analytics no Databricks, com AI/BI Dashboard e Genie. **Marco 2 (Bronze) executado no Databricks Free Edition em 05/12/2026**: quatro tabelas Delta criadas e reconciliadas com a fonte oficial.

## Fonte oficial única

[**`BASE DE DADOS PEDE - DATATHON.xlsx` — FIAP**](https://github.com/FIAP/Pos_Tech_DTAT/blob/main/Fase%205/Datathon/BASE%20DE%20DADOS%20PEDE%20-%20DATATHON.xlsx), contendo:

| Aba | Registros | Colunas |
|---|---:|---:|
| PEDE2022 | 860 | 42 |
| PEDE2023 | 1.014 | 48 |
| PEDE2024 | 1.156 | 50 |
| PEDE2025 | 1.062 | 51 |
| **Total** | **4.092 observações** | |

### Identidade do estudante

**RA identifica o mesmo aluno entre 2022 e 2024, sujeito a verificações. Os RAs de 2025 foram renumerados, e a igualdade de RA entre 2025 e qualquer ano anterior não significa ser a mesma pessoa.** Não realizar joins individuais entre 2025 e 2022–2024; analisar 2025 contra outros anos apenas com estatísticas agregadas e ressalvas sobre a população. A Silver usará grão (RA, ano) e namespaces separados.

## Pipeline

`Excel → 4 CSVs + manifest → Databricks Bronze (4 Delta) → Silver → Gold → Dashboard + Genie`

Exportação local:

```bash
python scripts/exportar_excel.py --input "data/raw/BASE DE DADOS PEDE - DATATHON.xlsx" --output data/raw/export
python -m pytest -q tests/
```

Os CSVs, manifest e dados individuais devem ficar fora do GitHub público. Consulte o [guia Bronze](docs/MARCO2_INGESTAO_BRONZE.md), [contrato](docs/marco1/contrato_dados.json), [diagnóstico de qualidade](docs/marco1/resumo_qualidade.json), [decisões](docs/decisoes.md) e [instruções Genie](genie/instrucoes_semanticas.md).

**Status (06/12/2026):** Bronze 4.092 registros, Silver v1 4.092 registros, visão de fases v2 com 4.092 mapeamentos confirmados. Auditorias 02d–02g concluídas: IPV 2023 tem 26 valores exatamente 10,01 e IAA 2024 tem 122 exatamente 10,002; nenhum outro caso de indicador acima de escala no escopo da consulta 02e. Regra analítica de teto 10 com tolerância máxima de 0,01 aprovada **somente** para esses dois indicadores/anos, preservando originais. Visão de implementação [`02h`](sql/02h_teto_tolerancia_indicadores.sql) **executada e validada no Databricks**: 4.092 registros, 26 ajustes de IPV/2023 e 122 de IAA/2024. Auditoria longitudinal [`02i`](sql/02i_auditoria_longitudinal.sql) executada: 468 RAs presentes em 2022, 2023 e 2024; 199 divergências de ano de ingresso em 765 pares 2023–2024; 12 divergências de gênero declarado em 600 pares 2022–2023 e 4 variações de idade atípicas nos pares consecutivos. A auditoria [`02j`](sql/02j_distribuicao_divergencias_longitudinais.sql) mostrou 1.361/1.365 pares com variação de idade plausível (0–2 anos), 4 exceções e 199 divergências de ano de ingresso entre 2023–2024 (189 mudanças para ano mais recente). Auditoria [`02k`](sql/02k_diagnostico_ano_ingresso_2024.sql) concluída: os 199 pares com divergência de ingresso reportam em 2024 um ingresso até 2022; não comprova reingresso em 2024. Primeira rodada de auditoria Silver encerrada com ressalvas. **Gold anual 03a criada e validada no Databricks em 12/12/2026**: 4 linhas, 4.092 registros, indicadores e denominadores reconciliados; IAA/IPV ajustados conforme tolerância v3. **[Gold por fase 03b](sql/03b_gold_indicadores_fase.sql) executada e validada em 12/12/2026**: 39 grupos (8/9/10/12 fases por ano), 4.092 registros reconciliados com Gold anual, IAA/IPV ajustados e dados pessoais ausentes. **[Gold longitudinal 03c](sql/03c_gold_evolucao_inde_coortes.sql) criada em 12/12/2026**: 600/765 RAs comuns, 570/678 pares com INDE válido, variações médias pareadas −0,0248 e −0,0501; checagem das colunas finais da saída ainda pendente. **[Gold coorte fixa 03d](sql/03d_gold_inde_coorte_fixa.sql) executada e validada em 12/12/2026**: 468 RAs nos três anos, 434 com INDE completo; médias 7,3787/7,3493/7,3762 e variação acumulada −0,0025 (contra +0,3605 na diferença entre médias gerais, populações distintas). **[Diagnóstico 03e](sql/03e_gold_composicao_coorte.sql) criado e validado em 12/12/2026**: 6 grupos reconciliados (434 registros na coorte fixa por ano; demais 426/580/722), médias INDE dos demais 6,6872/7,3362/7,4110 com cobertura 100%/85,69%/85,87%. Comparação geral 2022–2024 +0,3605 e coorte fixa −0,0025, sem atribuição causal ou explicação exclusivamente por composição. Próxima entrega: [plano de dashboard](docs/marco5/PLANO_DASHBOARD.md); dashboard em construção (três primeiras páginas montadas e quarta iniciada com comparação anual de IEG/IAA); Genie dedicado e publicação ainda pendentes. **[Gold 03f — IEG/IAA na mesma coorte](sql/03f_gold_ieg_iaa_coorte_fixa.sql) executada e validada (12/12/2026):** os 434 RAs com INDE completo nos três anos também possuem IEG e IAA válidos nos três anos; IEG médio 8,5276/8,7346/7,9481 e IAA médio 8,5555/6,7509/8,5076 para 2022/2023/2024. Gráfico longitudinal de INDE/IEG/IAA da mesma coorte montado e conferido na quarta aba. **[Gold 03g — estabilidade do INDE e IEG/IAA](sql/03g_gold_inde_estavel_ieg_iaa.sql) executada e validada em 12/12/2026**: limiar de 0,25 ponto engloba 27 dos 434 estudantes (17 com aumento em pelo menos uma dimensão); limiar de 0,50 engloba 93 (62 com aumento em IEG e/ou IAA). Para os 93, média da variação de IEG −0,4640 e de IAA −0,1633, apesar da heterogeneidade individual. Limiar de 0,10 omitido por contagem inferior a 10. **[03h — resumo seguro para dashboard](sql/03h_gold_resumo_inde_estavel.sql) executado e validado em 12/12/2026**: uma linha agregada, 93 com INDE estável em 434, 62 com aumento de IEG e/ou IAA (66,67%), 31 sem aumento; variações médias IEG −0,4640 e IAA −0,1633. O destaque de 66,67% foi incluído na quarta aba e conferido contra a Gold 03h. **Dashboard de quatro abas montado e revisado nos principais testes funcionais e numéricos**, incluindo filtro por ano isolado na aba de fases e tooltips com Ns. A publicação não faz parte da próxima etapa (imagens compartilhadas foram suficientes). Próximo: Genie dedicado, validação de pelo menos cinco perguntas versus SQL e preparação das entregas executivas. Dados individuais restritos.
