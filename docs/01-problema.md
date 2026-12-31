> Revisão de 04/11/2026, baseada no código [d839002](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/commit/d83900216befc41039b6525fe7bcd46f623bec1d). Status descrevem o código revisado; itens futuros continuam previstos.

Todo negócio necessita de um gerenciamento para conseguir entender o que está acontecendo, como por exemplo com relação aos gastos e faturamento que estão sendo gerados. E é justamente isso que estão precisando, de um sistema que ajude na administração desses fatores.

Alguns Problemas que foram identificados:
- Dificuldade em gerenciar os gastos para compra de ingredientes;
- Dificuldade em enxergar o valor real de faturamento com base nos pedidos entregues;
- Sem histórico de pedidos por clientes (há as mensagens do WhatsApp, mas para obter informações se torna inviável);
- Conflitos de agendamento das entregas;
- Gerenciamento de estoque de produtos prontos.

O público principal são os proprietários da loja, com acesso também para funcionários autorizados, conforme os perfis ADMIN e FUNCIONARIO.

## Atendimento atual ao problema

O sistema já centraliza os cadastros, o registro e consulta de pedidos e compras, o agendamento informado de entregas e ajustes manuais do estoque de salgados. Registrar datas não equivale a detectar conflitos de agenda: não foi encontrado bloqueio automático de horários conflitantes.

Relatórios gerenciais de produto mais vendido, CMV e faturamento, exportações e movimentação automática do estoque continuam previstos. Compras registram itens de insumos por nome; não existe um catálogo nem saldo de estoque de ingredientes.

Veja [requisitos com status](02-requisitos.md) e [regras atuais e pendências](03-regras-de-negocio.md).


**Evidências:** [app.js](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/frontend/app.js), [CompraService.java](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/java/br/com/salgadosdalucia/api/compra/CompraService.java), [PedidoService.java](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/java/br/com/salgadosdalucia/api/pedido/PedidoService.java).
