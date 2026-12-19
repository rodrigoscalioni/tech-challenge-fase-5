# Plano de entrega — Fase 5 | Datathon Passos Mágicos

> Status: preparação da entrega. A lista de sete entregáveis + TXT foi fornecida pelo responsável em 12/12/2026. **Não submeter o TXT-modelo** antes de substituir pendências por links acessíveis.

## Checklist obrigatório

| # | Entregável | Estado atual | Evidência disponível | Para concluir |
|---|---|---|---|---|
| 1 | Repositório GitHub: ingestão, preparação, análise e decisões técnicas | **Revisão editorial realizada:** README orientado ao produto, arquitetura atualizada e índices técnicos corrigidos | [README](https://github.com/rodrigoscalioni/tech-challenge-fase-5), [revisão final](../docs/REVISAO_FINAL_GITHUB.md), [ingestão](../scripts/exportar_excel.py), [notebooks](../notebooks/), [SQL](../sql/), [decisões](../docs/decisoes.md) | Conferir uploads finais, privacidade e links do PPT e vídeo antes da submissão |
| 2 | Camada analítica Databricks, métricas e qualidade | Bronze/Silver/Gold desenvolvidas e conciliadas | [Marco Bronze](../docs/MARCO2_INGESTAO_BRONZE.md), [Contrato Silver](../docs/marco3/CONTRATO_SILVER.md), [Gold](../docs/marco4/PLANO_GOLD.md), [SQL](../sql/) | Adicionar capturas sem dados pessoais de catálogo, contagens, regras e validações executadas |
| 3 | AI/BI Dashboard executivo com filtros | **Publicado** com quatro abas e `Share data permission`; PDF de 4 páginas **hospedado no GitHub**; acesso web restrito | [Dashboard publicado](https://dbc-b977c35b-b874.cloud.databricks.com/dashboardsv3/01f1f646351611e0b17b258e37e26c82/published?o=7474658012184136), [PDF das quatro abas](../dashboard/Passos_Magicos_Dashboard_Executivo.pdf), [Plano e revisão](../docs/marco5/PLANO_DASHBOARD.md) | Capturar filtro 2024/2025 no vídeo; o link interativo ainda requer permissão do Databricks |
| 4 | Genie configurado: contexto, perguntas e testes | Agente configurado com **6 Gold aprovadas** e 0 conectores (captura validada no chat) | [Regras semânticas](../genie/instrucoes_semanticas.md), [registro de avaliação](../genie/validacao_respostas.md) | Salvar captura do Resources (nomes das seis fontes), Instructions e perguntas sugeridas; link somente se acessível |
| 5 | Genie validado: ≥5 perguntas com SQL e divergências | Cinco testes + retestes executados; principais valores conciliados e ressalvas documentadas | [Benchmark e SQLs conferidos](../genie/validacao_respostas.md) | Consolidar tabela comparativa pergunta × Gold de referência × resultado × divergência; anexar capturas seguras da interface |
| 6 | Apresentação gerencial PPT ou PDF | **PPTX com 12 slides gerado e renderizado**, PDF correspondente também gerado; **upload permanente pendente** | [Pasta de apresentação](../apresentacao/), [narrativa](../apresentacao/ROTEIRO_APRESENTACAO.md) | Fazer upload do PPTX e PDF gerados na conversa à pasta `apresentacao/`, testar links e preencher TXT |
| 7 | Vídeo demonstrativo ≤5 minutos, com pessoa do grupo | **Roteiro completo em DOCX/Markdown produzido (4min48s)**; gravação e hospedagem pendentes | [Pasta de apresentação](../apresentacao/), [roteiro de base](../apresentacao/ROTEIRO_VIDEO_5_MIN.md) | Fazer upload do roteiro completo à pasta `apresentacao/`, gravar com integrante demonstrando filtro e Genie, hospedar e testar link |

**Arquivo TXT obrigatório:** preparar um TXT com links finais para TODOS os itens e submetê-lo com a entrega. Existe [modelo ainda incompleto](MODELO_LINKS_ENTREGA.txt). O TXT final pode apontar para um mesmo repositório em vários itens, **desde que cada URL leve diretamente à evidência/artefato correspondente**.

## Evidências a coletar — sem dados de estudantes

Salvar, de preferência, em pasta `evidencias/` no repositório com arquivos de nomes descritivos e datas:

1. Camada Databricks: catálogo/schema e tabelas Bronze, Silver, Gold; resultados **agregados** de conciliação (4.092 observações); qualidade Silver v3 (26 IPV de 2023 e 122 IAA de 2024 ajustados com teto analítico), cobertura anual e por fase.
2. Dashboard: Visão Geral 2025; Fases de Aprendizagem com ano 2024 selecionado e nota da ausência de INDE nas fases 8/9; Trajetória dos Estudantes com geral versus coorte fixa; Desenvolvimento Além das Notas com cartão 66,67% e ressalva sobre médias negativas.
3. Genie: Resources com seis Gold, Instructions configuradas, pelo menos uma interação útil com SQL e uma limitação bem reconhecida (evasão 2024–2025).
4. Evidências podem ser imagens ou o vídeo, mas para os requisitos 2–5 é mais seguro haver **links diretos, estáveis e verificáveis** por item no TXT.
5. Não enviar capturas com RAs, nomes, linhas individuais, credenciais, tokens, perfis identificáveis dos estudantes ou subcontagens da Gold diagnóstica 03g.

## Principais números conciliados para a narrativa

- Fonte PEDE 2022–2025: 860 + 1.014 + 1.156 + 1.062 = **4.092 observações anuais**. Não são 4.092 pessoas únicas.
- INDE médio geral: 2022 **7,0362** (N válido 860); 2024 **7,3967** (N válido 1.054), diferença **+0,3605**.
- Mesma coorte (434 com INDE válido em 2022–2024): 2022 **7,3787**, 2024 **7,3762**, diferença **−0,0025**. Estabilidade da média não implica estabilidade de cada estudante; não atribuir causalidade ou explicação exclusivamente à composição.
- Em 2024, 102/1.156 registros não têm INDE: Fase 8 = 64/64 sem INDE, Fase 9 = 38/38 sem INDE. Não equiparar ausência a nota zero.
- Na coorte fixa, 93/434 tiveram **amplitude máxima do INDE nos três anos ≤0,50**; destes, 62/93 (**66,67%**) aumentaram IEG e/ou IAA de 2022 para 2024. Entretanto, variações médias dos 93 foram **IEG −0,4640** e **IAA −0,1633**.
- 2025 usa RAs **renumerados**; diferença de 1.156 registros em 2024 para 1.062 em 2025 (−94; −8,13%) **não mede evasão**.

## Pendências metodológicas e de segurança que não podem ser omitidas

- Verificação de comparabilidade da metodologia do IAA entre anos segue pendente.
- As seis Gold do Genie foram confirmadas na configuração. Bronze e Silver tiveram bloqueio de acesso observado no log. A execução da tentativa de consulta da Gold diagnóstica **03g** ainda não teve status confirmado; não declará-la bloqueada nem acessível sem evidência.
- **Estratégia revista:** avaliar a publicação **controlada** do AI/BI Dashboard, após conferência dos datasets e permissões. Isso habilita link da versão publicada e exportação nativa de todas as abas em PDF. **Publicar não significa permitir acesso anônimo:** espectadores precisam da autorização/conta adequada; a Free Edition tem restrições administrativas. Não depender desse link para corrigir o TXT final: manter PDF, prints e vídeo acessíveis fora do Databricks.
- **Genie permanece com acesso restrito**: usar links para evidências, instruções e benchmarks; cada usuário que o executa depende de permissões de acesso às Gold e à conta.
- Antes da entrega, substituir todos os marcadores pendentes do TXT-modelo; testar URLs em sessão privada/deslogada.

## Ordem de conclusão

1. Capturar evidências do pipeline, das quatro abas e da configuração/uso do Genie.
2. Produzir apresentação gerencial com esses prints e achados.
3. Gravar demonstração de até 5 minutos com pelo menos um integrante do grupo.
4. Hospedar PPT/PDF e vídeo em endereços acessíveis; revisar README e privacidade.
5. Preencher TXT final, verificar todos os links e submeter.

## Evidência do dashboard recebida (dezembro/2026)

- **Link publicado**: https://dbc-b977c35b-b874.cloud.databricks.com/dashboardsv3/01f1f646351611e0b17b258e37e26c82/published?o=7474658012184136
- **PDF exportado do Databricks**: arquivo recebido `download_dashboar.pdf`, renomeado para `Passos_Magicos_Dashboard_Executivo.pdf` para a entrega. Validado localmente: **4 páginas**, com conteúdo e gráficos visíveis nas quatro abas.
- **Páginas do PDF**: 1 — Visão Geral; 2 — Fases de Aprendizagem (filtro 2025 no PDF; a interação 2024 será evidenciada no vídeo); 3 — Trajetória dos Estudantes; 4 — Desenvolvimento Além das Notas.
- **Integridade do arquivo**: SHA-256 `93b0971b106c07601b7c3182365b168fe18fe283491af1aeaa926ed97d9c5942`.
- **Hospedagem comprovada:** o PDF foi enviado pelo operador à pasta `dashboard/` e renomeado no GitHub para [Passos_Magicos_Dashboard_Executivo.pdf](../dashboard/Passos_Magicos_Dashboard_Executivo.pdf), mantendo exatamente o blob original (SHA-256 informado acima). O link permanente já foi incorporado ao TXT.

## Fechamento editorial do GitHub (Marco 8)

A revisão editorial do README, arquitetura, guias técnicos e Genie foi aplicada. Documento de controle: [REVISAO_FINAL_GITHUB.md](../docs/REVISAO_FINAL_GITHUB.md). O repositório agora apresenta a solução como um produto único, mas a **entrega não está finalizada**: o vídeo deve ser gravado e hospedado; PPT/PDF da apresentação e roteiro editável precisam ter seus uploads verificados; o TXT precisa reunir todos os links definitivos e acessíveis.
