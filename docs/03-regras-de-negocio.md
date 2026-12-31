> Revisão localizada de 19/11/2026: regra de endereço baseada no commit [a556a82](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/commit/a556a8282863aeb9b17b0fd3375df03a69430d5a), em revisão no [PR #122](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/pull/122). A exigência de endereço explícito para entrega foi confirmada pelo responsável nesta data; substitui o fallback histórico da #57. Não implica integração à main ou validação HTTP.

> Revisão de 04/11/2026, baseada no código [d839002](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/commit/d83900216befc41039b6525fe7bcd46f623bec1d). Status descrevem o código revisado; itens futuros continuam previstos.

# Regras de Negócio

## Cadastros e situação

| Regra | Estado atual |
|---|---|
| Clientes | Nome, telefone e endereço obrigatórios no DTO; complemento opcional e UF com dois caracteres. Novos clientes são ativos. Não há e-mail nem unicidade de telefone no serviço/banco. |
| Salgados | Nome, descrição, categoria e dois preços obrigatórios no DTO. Nome único no banco; não há tratamento específico para duplicidade no serviço. Novos salgados ativos, com estoque zero criado na mesma transação. Preços não têm validação de positividade no DTO. |
| Status de cliente/salgado | Booleano ativo; repetir o estado atual é rejeitado. Inativação preserva os registros históricos. |
| Usuários | Nome, username, senha e um perfil no cadastro; senha recebe BCrypt. Perfis são registros associados por usuarios_perfis, embora o cadastro aceite um só. ADMIN herda FUNCIONARIO. |
| Troca de senha | Atua sobre o usuário autenticado; exige senha atual correta e nova senha igual à confirmação. |
| Desativação de usuário | Marca ativo=false; não há reativação nem edição de perfil expostas. isEnabled() ainda retorna o padrão do UserDetails e não usa ativo. Não considerar a desativação um bloqueio de login ou revogação de token. |

## Estoque

- Um saldo por salgado. PATCH aplica **variação**, não saldo absoluto: saldo 10 com quantidade -3 resulta em 7.
- A API exige quantidade não nula, aceita positiva, negativa e zero; rejeita apenas resultado negativo. A interface exige inteiro diferente de zero.
- Listagem e consulta de estoque expõem salgados ativos. O ajuste busca por salgadoId sem bloquear salgado inativo.
- Pedidos não consultam disponibilidade nem baixam estoque; compras de insumos também não alteram o estoque de salgados.

## Pedidos

- Cliente, usuário responsável e cada salgado devem existir e estar ativos. O responsável vem do corpo da requisição; o backend não o substitui pelo usuário autenticado. O front extrai seu ID do subject do refresh token.
- O pedido nasce EM_ANDAMENTO. dataPedido omitida é preenchida por @PrePersist; dataEntrega é obrigatória e futura no DTO.
- Preço unitário = preço por cento escolhido / 100, com duas casas e HALF_UP. Subtotal = preço unitário arredondado × quantidade. Total = soma dos subtotais + frete, quando não nulo.
- Exemplo: cento a R$ 55,55 gera unidade de R$ 0,56; 150 unidades custam R$ 84,00 antes do frete. A prévia no front pode divergir, pois não aplica necessariamente o mesmo arredondamento intermediário.
- frete é opcional, mas, se enviado, deve ser positivo. A interface usa null para retirada; o backend não zera frete automaticamente conforme o tipo de entrega.
- No cadastro e na edição, ENTREGA exige `enderecoEntrega` completo no request; ausência gera BusinessException (HTTP 400), sem usar automaticamente o endereço do cliente. RETIRADA mantém endereço nulo. Objeto de endereço enviado passa pelas validações de EnderecoDto, inclusive em retirada.
- Na interface, os campos são preenchidos com o endereço do cliente e podem ser ajustados; são obrigatórios em ENTREGA (exceto complemento). O frontend envia o endereço completo ou null em RETIRADA. Esse preenchimento da tela não é um fallback da API.
- Edição de dados só é permitida em EM_ANDAMENTO; substitui os itens e recalcula preços usando o catálogo atual. **Limitação:** atualizar não atribui request.frete(), mantendo o frete anterior no total. O formulário também envia a data atual e o usuário logado ao editar.
- Alteração de status rejeita apenas repetir o mesmo valor. Entre EM_ANDAMENTO, CONCLUIDO e CANCELADO, as outras trocas, inclusive retorno para EM_ANDAMENTO, são aceitas hoje.
- Não existe detecção automática de conflito de horários de entrega.
- ItemPedidoDto declara quantidade positiva, salgadoId e tipoPreco obrigatórios, mas a lista de itens em CriacaoPedidoRequest não possui @Valid em cascata. Não se deve afirmar que essas restrições dos itens são efetivamente verificadas na entrada HTTP.

## Compras

- Compra contém pelo menos um item; cada item tem nome, quantidade positiva e valor unitário a partir de 0,01, até duas casas decimais e oito inteiros. A validação em cascata está presente.
- Subtotal = quantidade × valor unitário; total = soma dos subtotais. Observação aceita até 255 caracteres. Data omitida no cadastro é preenchida por @PrePersist; na edição, data nula mantém a anterior.
- Editar substitui os itens antigos; cascade e orphanRemoval persistem a substituição. Itens de compra têm nome livre, sem vínculo com Salgado ou catálogo de ingredientes.

## Regras futuras preservadas

| Origem | Planejado, ainda não implementado |
|---|---|
| CSU001 | E-mail de cliente e rejeição amigável de telefone duplicado |
| CSU002 | Entrada de quantidade inicial junto ao cadastro, mensagem específica para nome duplicado e persistência de imagem |
| CSU004 / RF011 | Verificar disponibilidade e movimentar estoque automaticamente; cadastrar cliente diretamente no fluxo do pedido |
| CSU005 / CSU006 | E-mail e validação de duplicidade descritos no modelo antigo; contratos atuais usam username |
| CSU006 / RF024 | Logout e continuidade automática de sessão |
| CSU010 / RF012 / RF013 | Produto mais vendido, CMV, faturamento e exportações Excel/PDF |
| CSU011 | Impedir reversão de status |
| CSU012 | Alterar perfil de usuário existente, buscar por e-mail e impedir retirada do último ADMIN |

As intenções antigas acima foram mantidas para avaliação futura; não são garantias do comportamento atual. Falhas e divergências técnicas devem ser corrigidas em trabalho de código separado.


**Evidências:** [ClienteService.java](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/java/br/com/salgadosdalucia/api/cliente/ClienteService.java), [SalgadoService.java](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/java/br/com/salgadosdalucia/api/salgado/SalgadoService.java), [EstoqueService.java](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/java/br/com/salgadosdalucia/api/estoque/EstoqueService.java), [PedidoService.java](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/java/br/com/salgadosdalucia/api/pedido/PedidoService.java), [CompraService.java](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/java/br/com/salgadosdalucia/api/compra/CompraService.java), [Usuario.java](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/java/br/com/salgadosdalucia/api/usuario/Usuario.java), [UsuarioService.java](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/java/br/com/salgadosdalucia/api/usuario/UsuarioService.java), [pedidos.js](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/frontend/pedidos/js/pedidos.js).
