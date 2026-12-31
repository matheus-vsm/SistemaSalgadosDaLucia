> Revisão de 04/11/2026, baseada no código [d839002](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/commit/d83900216befc41039b6525fe7bcd46f623bec1d). Status descrevem o código revisado; itens futuros continuam previstos.

**Implementado:** capacidade presente no código. **Parcial:** parte entregue, com pendências descritas. **Planejado:** intenção preservada, sem implementação encontrada. Isso não substitui homologação em produção.

# 1.1 Requisitos Funcionais

| ID | Requisito | Status | Implementação e pendências |
|---|---|---|---|
| RF001 | Cadastro de clientes | Implementado | Nome, telefone e endereço; não há campo de e-mail. Complementado por edição, detalhes e status (RF017). |
| RF002 | Cadastro de produtos | Implementado | Produtos são salgados: nome, descrição, categoria e preços por cento congelado/processado. Estoque inicial zero; imagens em RF023. |
| RF003 | Registro de compras | Implementado | Compra de insumos com múltiplos itens, quantidade, valor unitário, data e observação; cálculo no backend. |
| RF004 | Registro de pedidos | Parcial | Cadastro entregue com cliente, responsável, itens, entrega, pagamento e frete; baixa automática e validação por disponibilidade de estoque continuam planejadas. |
| RF005 | Cadastro de usuários | Implementado | ADMIN cadastra nome, username, senha e um perfil; não há e-mail no contrato. |
| RF006 | Login e Logout | Parcial | Login por username/senha entregue; botão de logout e retorno ao login por encerramento voluntário planejados. |
| RF007 | Histórico de pedidos | Implementado | Listagem paginada e detalhes; interface inicia em EM_ANDAMENTO. |
| RF008 | Filtro de pedidos por cliente, data fixa ou intervalo e status | Parcial | API oferece todos esses filtros e outros; interface expõe status e data/período de entrega, sem filtro por cliente. |
| RF009 | Histórico de compra | Implementado | Listagem paginada, detalhes e itens. |
| RF010 | Filtro de compras por data fixa ou intervalo | Implementado | API e interface; somente início equivale ao mesmo dia. Nome de item e observação disponíveis apenas na API. |
| RF011 | Controle de estoque | Parcial | Consulta e ajuste manual com saldo não negativo entregues; integração automática com pedidos permanece planejada. |
| RF012 | Relatórios (produto mais vendido, CMV e faturamento) | Planejado | Sem endpoints ou tela de relatórios; Início ainda básico. |
| RF013 | Exportação de relatórios (Excel e PDF) | Planejado | Preservada como evolução dos relatórios. |
| RF014 | Controle de pedidos (status pendente) | Parcial | Status atual é EM_ANDAMENTO, além de CONCLUIDO e CANCELADO. Troca implementada; bloqueio de reversão previsto no CSU011 ainda ausente. |
| RF015 | Registro de formas de pagamento do pedido | Implementado | DEBITO, CREDITO, PIX, TRANSFERENCIA e DINHEIRO. Apenas registro; sem processamento financeiro integrado. |
| RF016 | Controle de perfis de acesso | Parcial | ADMIN e FUNCIONARIO com autorização no backend e escolha no cadastro; alteração posterior e proteção do último ADMIN continuam planejadas. |
| RF017 | Consulta, edição e ativação/inativação de clientes | Implementado | Busca por nome, listagem por situação e modais; limitações de busca estão na página de API. |
| RF018 | Consulta, edição e ativação/inativação de salgados | Implementado | Alterações restritas a ADMIN; consulta também para FUNCIONARIO. |
| RF019 | Edição de pedidos | Parcial | Somente EM_ANDAMENTO; itens e totais recalculados. Frete enviado na edição não é atualizado pelo serviço. |
| RF020 | Edição de compras | Implementado | Atualiza data, observação e substitui itens com recálculo. |
| RF021 | Consulta e desativação de usuários | Parcial | Listagem, busca e desativação entregues; flag ativo ainda não bloqueia autenticação efetivamente. |
| RF022 | Alteração da própria senha | Implementado | Exige senha atual correta e confirmação igual à nova senha; não revoga tokens existentes. |
| RF023 | Imagem de salgado | Parcial | Selecionar arquivo gera prévia local; upload e persistência continuam pendentes. |
| RF024 | Renovação e continuidade da sessão | Parcial | Endpoint de renovação implementado; front armazena refresh token, mas não o renova automaticamente nem restaura o painel ao recarregar. |
| RF025 | Preenchimento de endereço por CEP | Implementado | ViaCEP auxilia os formulários de endereço; número e demais dados continuam sujeitos ao preenchimento/conferência. |

# 1.2 Requisitos Não Funcionais

| ID | Requisito | Status | Implementação e pendências |
|---|---|---|---|
| RNF001 | Segurança das senhas | Implementado | Hash BCrypt no cadastro e troca de senha. Limitações de JWT e usuário inativo descritas em API e segurança. |
| RNF002 | Autenticação obrigatória | Parcial | Rotas operacionais protegidas; login, renovação e Swagger públicos. Revogação, bloqueio por inatividade e sessão no front têm pendências. |
| RNF003 | Portabilidade Chrome e Edge | Planejado | Interface web existente; compatibilidade completa nesses navegadores não homologada nesta revisão. |
| RNF004 | Exportação Excel/PDF | Planejado | Dependente dos relatórios. |
| RNF005 | Usabilidade e responsividade | Parcial | CSS contém ajustes para telas menores; homologação completa de celular, tablet e desktop pendente. |
| RNF006 | Manutenibilidade | Parcial | Pacotes por funcionalidade, DTOs, mappers, migrações e testes de serviços presentes; cobertura de integração e interface ausente. |

Status por capacidade, sem afirmar homologação operacional. Detalhes em [regras de negócio](03-regras-de-negocio.md), [casos de uso](04-modelagens-uml.md) e [API e segurança](08-api-e-seguranca.md).


**Evidências:** [app.js](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/frontend/app.js), [PedidoService.java](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/java/br/com/salgadosdalucia/api/pedido/PedidoService.java), [SecurityConfig.java](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/java/br/com/salgadosdalucia/api/security/SecurityConfig.java), [java](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/test/java).
