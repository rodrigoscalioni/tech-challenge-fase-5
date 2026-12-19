# Passos Mágicos | Laboratório de Dados Educacionais
### Tech Challenge — Fase 5 · Datathon FIAP

**Como interpretar a evolução educacional sem confundir a média geral com a trajetória dos mesmos estudantes?**

Este projeto transforma a base PEDE de 2022 a 2025 em uma solução de engenharia de dados e analytics no Databricks. Entregamos um pipeline auditável (Bronze → Silver → Gold), um **AI/BI Dashboard de quatro abas** e um **Genie Agent** para perguntas em linguagem natural, com regras explícitas de qualidade e privacidade.

## Explore a solução

| Artefato | Acesso | Observação |
|---|---|---|
| Dashboard executivo | [Abrir versão publicada](https://dbc-b977c35b-b874.cloud.databricks.com/dashboardsv3/01f1f646351611e0b17b258e37e26c82/published?o=7474658012184136) | Requer autenticação e autorização no workspace Databricks; não é um link público anônimo. |
| Evidência independente do dashboard | [PDF das quatro abas](dashboard/Passos_Magicos_Dashboard_Executivo.pdf) | Visualizações exportadas, sem interatividade; o filtro será demonstrado no vídeo. |
| Genie | [Instruções e recursos](genie/README.md) · [Benchmark de 5 perguntas + retestes](genie/validacao_respostas.md) | Agente configurado com seis fontes Gold agregadas. |
| Código e reconstrução | [Notebooks](notebooks/) · [SQL](sql/) · [Exportação Excel](scripts/exportar_excel.py) | Fonte restrita não é versionada aqui. |
| Decisões e qualidade | [Arquitetura](docs/arquitetura.md) · [Decisões técnicas](docs/decisoes.md) | Rastreabilidade das regras e ressalvas. |
| Apresentação e vídeo | [Materiais e estado de publicação](apresentacao/) | PPT/PDF e roteiro foram produzidos na conversa; upload dos binários e gravação ainda pendentes. |
| Entrega FIAP | [Checklist obrigatório](entrega/PLANO_ENTREGAVEIS.md) · [TXT-modelo](entrega/MODELO_LINKS_ENTREGA.txt) | Não enviar o TXT até substituir todas as pendências por links verificáveis. |

## As principais descobertas

| Pergunta | Evidência | Como interpretar |
|---|---|---|
| O INDE médio aumentou? | População geral: **7,0362** (860 INDEs válidos em 2022) → **7,3967** (1.054 em 2024), diferença **+0,3605**. | São populações anuais de composição variável, não uma evolução individual dos mesmos alunos. |
| E os mesmos estudantes? | Coorte fixa de **434** com INDE válido em 2022, 2023 e 2024: **7,3787** → **7,3762**, diferença **−0,0025**. | A **média do grupo** permaneceu próxima; isso não implica estabilidade de cada indivíduo nem explica sozinho o contraste com a população geral. |
| A cobertura permite comparar todas as fases? | Em 2024, **102/1.156** registros não têm INDE válido: fase 8 (64) e fase 9 (38). | Ausência de INDE **não é nota zero**; fases sem INDE válido não entram em comparação de médias. |
| Existe desenvolvimento além das notas? | Entre **93** estudantes com amplitude de INDE ≤0,50 nos três anos, **62** (66,67%) aumentaram IEG e/ou IAA de 2022 a 2024. | As variações **médias** desses 93 foram negativas (IEG −0,4640; IAA −0,1633). Não há prova de melhoria psicológica ou impacto causal. |
| É possível medir evasão 2024→2025? | PEDE: 1.156 registros em 2024, 1.062 em 2025 (−94). | **Não é taxa de evasão.** Os RAs de 2025 foram renumerados; não é possível vincular indivíduos por RA aos anos anteriores. |

**Escopo:** são **4.092 observações aluno-ano** (860/1.014/1.156/1.062), não 4.092 pessoas distintas. As séries anuais não permitem inferência causal. A comparabilidade temporal do IAA ainda merece estudo metodológico.

## Arquitetura

```text
Base PEDE 2022–2025 (XLSX oficial FIAP, acesso controlado)
       │ exportação local + manifest e controles de integridade
       ▼
 Databricks Bronze (4 tabelas Delta)
       │ tipagem, tratamento de nulos e de fases
       ▼
 Silver aluno-ano → visão Silver v3 (teto analítico auditado)
       │ métricas, denominadores, coortes e supressão
       ▼
 Gold agregada 03a–03h
       ├── AI/BI Dashboard (4 abas, 7 datasets)
       └── Genie Agent (6 fontes Gold autorizadas)
```

O material bruto e a Silver são **restritos**, não fazem parte das fontes disponibilizadas ao Genie. A Gold **03g** é diagnóstica e contém subcontagens sensíveis; o consumo usa o **resumo 03h**, não a 03g. Publicação do dashboard com **Share data permission** é controlada por permissões do Databricks; a versão PDF é a evidência visual independente.

## Fonte e reprodutibilidade

**Fonte única de observações individuais:** [`BASE DE DADOS PEDE - DATATHON.xlsx` no repositório oficial FIAP](https://github.com/FIAP/Pos_Tech_DTAT/blob/main/Fase%205/Datathon/BASE%20DE%20DADOS%20PEDE%20-%20DATATHON.xlsx). As abas têm 860 registros em 2022, 1.014 em 2023, 1.156 em 2024 e 1.062 em 2025.

1. Armazene o XLSX **localmente**, em `data/raw/` (ignorados pelo Git), sem publicá-lo junto a este projeto. Instale Python 3, `python -m pip install -r requirements.txt` e execute `python -m pytest -q tests/`.
2. Exporte preservando texto e metadados de origem:

   ```bash
   python scripts/exportar_excel.py --input "data/raw/BASE DE DADOS PEDE - DATATHON.xlsx" --output data/raw/export
   ```

3. Envie os **quatro CSVs e o `manifest.json`** a um Volume restrito do Unity Catalog. Configure `catalog=workspace`, `schema=passos_magicos` e o nome real do Volume no notebook [`01_ingestao_bronze.py`](notebooks/01_ingestao_bronze.py). Não versionar os CSVs nem manifest.
4. Execute [`02b_construcao_silver.py`](notebooks/02b_construcao_silver.py) depois de validar Bronze. Aplique o mapeamento [`02c`](sql/02c_mapeamento_fases_v2.sql), as auditorias [`02d–02g`](sql/) e o ajuste controlado [`02h`](sql/02h_teto_tolerancia_indicadores.sql). Execute também as auditorias longitudinais `02i–02k`.
5. Crie as views Gold na ordem [`03a–03h`](sql/), conferindo contagens, cobertura e permissões. **Atenção:** os scripts usam `CREATE VIEW` sem substituição automática; em um ambiente já preparado, não os reexecute às cegas.
6. Conecte ao dashboard apenas as Gold agregadas e ao Genie somente as **seis Gold aprovadas**. Os SQLs dos dois datasets derivados do dashboard e as validações estão documentados em [PLANO_DASHBOARD](docs/marco5/PLANO_DASHBOARD.md); testes Genie em [validacao_respostas](genie/validacao_respostas.md).

Para instruções detalhadas, veja [Bronze](docs/MARCO2_INGESTAO_BRONZE.md), [contrato Silver](docs/marco3/CONTRATO_SILVER.md), [qualidade Gold](docs/marco4/PLANO_GOLD.md) e [arquitetura](docs/arquitetura.md).

## Limites e governança

- RA de 2025 **renumerado**; proibir ligação individual 2024–2025, cálculo de evasão/retensão por diferença de totais ou interpretações de 620 registros fora da coorte como 620 ingressantes.
- Tratar marcadores `75`, `INCLUIR`, erros de Excel e ausências sem substituí-los por nota zero.
- A visão Silver v3 preserva os originais; somente IPV de 2023 (26 casos) e IAA de 2024 (122 casos) recebem teto analítico tolerado de 10, conforme auditoria.
- Não afirmar causalidade, significância estatística não testada, estabilidade individual a partir de médias nem impactos psicológicos a partir de IAA/IEG.
- O dashboard publicado requer acesso autorizado e não substitui as evidências abertas no GitHub. O Genie teve **cinco perguntas testadas e dois retestes**, com ressalvas registradas; a auditoria da execução de uma tentativa de consulta à Gold diagnóstica 03g permanece pontualmente aberta.
- **Nunca publicar** XLSX de alunos, CSVs, RA, registros individuais, dados psicossociais, tokens ou prints sensíveis.

## Navegação técnica

[Contrato de dados](docs/marco1/contrato_dados.json) · [Diagnóstico de qualidade](docs/marco1/resumo_qualidade.json) · [Documentação Silver](docs/marco3/CONTRATO_SILVER.md) · [Documentação Gold](docs/marco4/PLANO_GOLD.md) · [Revisão do dashboard](docs/marco5/PLANO_DASHBOARD.md) · [Decisões](docs/decisoes.md) · [Revisão editorial do repositório](docs/REVISAO_FINAL_GITHUB.md)

**Estado de entrega:** pipeline, dashboard publicado/PDF e Genie configurado/testado. Slides e roteiro produzidos, mas ainda falta confirmar seu upload em `apresentacao/`, gravar o vídeo com integrante do grupo e finalizar o TXT com links acessíveis. Consulte o [checklist atualizado](entrega/PLANO_ENTREGAVEIS.md).
