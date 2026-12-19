# Revisão editorial do GitHub — Marco 8

**Escopo:** revisão da estrutura e da comunicação do repositório como **produto analítico único**, preservando histórico de commits e evidências técnicas das etapas. Executada após construção do pipeline, publicação controlada do dashboard e testes do Genie.

## Conferência editorial

| Item | Situação após revisão | Observação |
|---|---|---|
| README orientado ao produto | Concluído | Abre pela pergunta de negócio, resultados, artefatos, arquitetura, reprodução e limitações. |
| Navegação e documentação | Concluído na estrutura editorial | Links para dashboard, PDF, notebooks, SQL, Genie, decisões e entrega. |
| Arquitetura | Atualizada | Substitui texto marcado `em elaboração` pelo estado das camadas efetivamente implementadas. |
| Guias de scripts e notebooks | Atualizados | Quatro abas, nomes corretos e sequência real; remove notebooks fictícios planejados. |
| Documentação SQL | Atualizada | Mapa das consultas 02c–02k e views 03a–03h, distinguindo 03g diagnóstica e 03h para consumo. |
| Genie | Atualizado | Seis fontes autorizadas e benchmark de cinco perguntas com retestes e ressalvas. |
| GitHub como prova de entrega | Parcial | PDF do dashboard disponível. PPT/PDF da apresentação e roteiro DOCX foram produzidos na conversa, mas ainda precisam ter seus uploads confirmados no GitHub; gravação do vídeo pendente. |
| TXT obrigatório | Parcial | Modelo contém links estáveis já conhecidos e pendências a preencher. |
| Links privados | Atenção | A URL publicada do dashboard exige acesso autorizado no Databricks; o PDF no GitHub é evidência independente. |
| Segurança de dados | Regras documentadas | `.gitignore` cobre pasta de dados brutos e credenciais; é necessário manter a verificação de novos uploads até a submissão. |

## Limitações analíticas que continuam explícitas

- Os 4.092 registros são observações anuais, não pessoas únicas.
- Não unir 2025 a 2022–2024 por RA (renumeração), nem interpretar a diferença dos totais como evasão.
- Dados ausentes não equivalem a nota zero; declarar N válido e cobertura.
- O contraste entre geral (+0,3605) e a média dos mesmos 434 (−0,0025) não comprova causa ou estabilidade individual.
- A variação de IAA entre anos pode refletir diferenças metodológicas ainda não completamente verificadas.
- A Gold 03g é diagnóstico de acesso restrito; o consumo utiliza o resumo 03h, embora permaneça pendente conferir o status de tentativa de consulta à 03g no Genie.
- A Gold por fase contém contagens auxiliares que merecem reavaliação para compartilhamento mais amplo.

## Checklist residual antes de enviar o TXT da FIAP

- [ ] **Confirmar upload** de `Passos_Magicos_Tech_Challenge_Fase_5_Apresentacao.pptx` e/ou PDF final em `apresentacao/`; testar o link.
- [ ] Confirmar upload do roteiro completo do vídeo em `apresentacao/`, se desejado.
- [ ] Gravar o **vídeo de até cinco minutos** com pelo menos uma pessoa do grupo e demonstração de filtro/dashboard e Genie; hospedar em link acessível.
- [ ] Preparar capturas seguras, se necessárias, para evidenciar Resources/Instructions e testes Genie sem depender de login.
- [ ] Revisar novas evidências e anexos para evitar dados pessoais/RA, tokens e células sensíveis.
- [ ] Inserir todos os links finais no [TXT-modelo](../entrega/MODELO_LINKS_ENTREGA.txt), remover pendências e testar acesso externo (janela anônima).
- [ ] Validar no Databricks o status da tentativa de consulta à Gold 03g antes de abrir o Genie a terceiros.

## Observação sobre rastreabilidade

Documentos históricos de `docs/marco1` a `docs/marco5` mantêm partes da cronologia e de hipóteses originalmente formuladas. Isso não significa que essas hipóteses continuem sendo o estado atual do projeto: **o README, a arquitetura e os índices das pastas descrevem a implementação vigente**, enquanto os marcos registram como as decisões foram tomadas. Não reescrevemos o histórico de commits.
