# Arquitetura implementada — PEDE 2022–2025

O projeto utiliza **uma fonte de registros individuais** (planilha PEDE disponibilizada pela FIAP) e separa preservação, tratamento, agregação e consumo. Os números neste documento são observações **aluno-ano**, não estudantes únicos entre anos.

## Visão das camadas

| Camada | Implementação | Granularidade / controle |
|---|---|---|
| Fonte | `BASE DE DADOS PEDE - DATATHON.xlsx`, 4 abas, 4.092 registros | Origem local restrita; não versionar XLSX/CSV/manifest gerado. |
| Exportação | [`scripts/exportar_excel.py`](../scripts/exportar_excel.py) | Quatro CSVs + manifest, sem modificar o arquivo original. |
| Bronze | [`notebooks/01_ingestao_bronze.py`](../notebooks/01_ingestao_bronze.py) | Quatro tabelas Delta preservando representação textual e metadados. |
| Silver | [`notebooks/02b_construcao_silver.py`](../notebooks/02b_construcao_silver.py) e [`sql/02c`](../sql/02c_mapeamento_fases_v2.sql) | Grão aluno-ano. Silver de uso restrito, fases normalizadas, indicadores com status de ausência. |
| Silver v3 | [`sql/02h`](../sql/02h_teto_tolerancia_indicadores.sql) | View `workspace.passos_magicos.silver_aluno_ano_indicadores_v3`, tolerância auditada em IAA/2024 e IPV/2023, originais preservados. |
| Gold | [`sql/03a–03h`](../sql/) | Views agregadas com médias, Ns válidos, composição e coortes; `03g` apenas diagnóstico restrito, `03h` resumo seguro para consumo. |
| AI/BI Dashboard | [Dashboard publicado](https://dbc-b977c35b-b874.cloud.databricks.com/dashboardsv3/01f1f646351611e0b17b258e37e26c82/published?o=7474658012184136) + [PDF](../dashboard/Passos_Magicos_Dashboard_Executivo.pdf) | Quatro abas, sete datasets derivados de Gold, filtro por ano na aba Fases. |
| Genie Agent | [Definições semânticas](../genie/instrucoes_semanticas.md) + [benchmark](../genie/validacao_respostas.md) | Seis recursos Gold agregados; cinco perguntas e retestes; acesso a dados individuais não autorizado. |

## Fluxo lógico

```text
PEDE oficial (Excel restrito)
  └─ exportação posicional e manifest
      └─ Bronze: PEDE2022, 2023, 2024, 2025
          └─ Silver aluno-ano (uso restrito)
              └─ Silver de fases v2 → Silver de indicadores v3
                  └─ Gold 03a–03h (métricas/contagens)
                      ├─ dashboard (Gold 03a/03b/03d/03e/03f/03h e 2 SQLs derivados)
                      └─ Genie (apenas 03a/03b/03d/03e/03f/03h)
```

**Nota:** a Gold 03g é parte do processo **diagnóstico** e é usada na construção da 03h, mas não deve ser anexada diretamente ao dashboard ou Genie compartilhado.

## Controles de qualidade

- Reconciliação das contagens: 860 + 1.014 + 1.156 + 1.062 = **4.092** registros.
- O resultado de 2024 possui 102 ausências de INDE concentradas nas fases 8 (64) e 9 (38); valores ausentes não entram na média e não são zero.
- IPV/2023: 26 valores ligeiramente acima de 10; IAA/2024: 122; aplica-se teto analítico 10 apenas dentro da tolerância aprovada de 0,01, preservando valor bruto.
- RA de 2025 foi renumerado. Comparações 2022–2025 são apenas anuais agregadas; coortes longitudinais abrangem **somente 2022–2024** após auditorias.
- INDE médio da população anual e coorte fixa podem divergir por composição/cobertura; não inferir causalidade.
- A comparação temporal do IAA pode ter mudanças metodológicas ainda não verificadas.

## Privacidade e publicação

- Dados Bronze e Silver permanecem restritos. As Gold foram projetadas para exibir agregados, mas **isso não dispensa avaliar subcontagens** antes de compartilhar novos campos ou novas visões.
- O dashboard foi publicado com `Share data permission` e visualização limitada a usuários autorizados no Databricks; não se trata de URL pública anônima. PDF das quatro abas disponibilizado no GitHub.
- O Genie foi configurado com seis Gold agregadas e zero conectores; os testes registraram bloqueio de Bronze e Silver no log. O status da tentativa de acesso à Gold diagnóstica 03g ainda carece de confirmação em histórico de execução.
- Não incluir registros de alunos, nomes, RAs, textos psicossociais, credenciais ou imagens sensíveis nas evidências.

Referências: [fundação de dados](marco1/MARCO1_FUNDACAO_DADOS.md), [contrato Silver](marco3/CONTRATO_SILVER.md), [modelagem Gold](marco4/PLANO_GOLD.md), [decisões](decisoes.md), [painel](marco5/PLANO_DASHBOARD.md).
