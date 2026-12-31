> Revisão localizada de 19/11/2026: regra de endereço baseada no commit [a556a82](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/commit/a556a8282863aeb9b17b0fd3375df03a69430d5a), em revisão no [PR #122](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/pull/122). A exigência de endereço explícito para entrega foi confirmada pelo responsável nesta data; substitui o fallback histórico da #57. Não implica integração à main ou validação HTTP.

> Revisão de 04/11/2026, baseada no código [d839002](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/commit/d83900216befc41039b6525fe7bcd46f623bec1d). Status descrevem o código revisado; itens futuros continuam previstos.

# Diagrama de Casos de Uso

Mermaid usa flowchart para representar atores e capacidades (visão de casos de uso, sem pretender notação UML estrita).

```mermaid
flowchart LR
    F[FUNCIONARIO] --> C[Clientes]
    F --> P[Pedidos]
    F --> B[Compras]
    F --> E[Estoque manual]
    F --> Q[Consultar salgados e usuarios]
    F --> S[Alterar propria senha]
    A[ADMIN] --> F
    A --> G[Gerenciar salgados]
    A --> U[Cadastrar e desativar usuarios]
    A -. Planejado .-> R[Relatorios e exportacoes]
    A -. Planejado .-> V[Alterar perfis existentes]
```

## Especificação dos Casos de Uso

**Implementado:** capacidade presente no código. **Parcial:** parte entregue, com pendências descritas. **Planejado:** intenção preservada, sem implementação encontrada. Isso não substitui homologação em produção.

### CSU001 - Cadastrar Cliente

**Status: Parcial.**

**Fluxo atual:** ADMIN ou FUNCIONARIO autenticado. Informar nome, telefone e endereço; consulta ViaCEP auxilia. Confirmar para validar/salvar e atualizar a lista. Dados obrigatórios inválidos são rejeitados. E-mail e rejeição de telefone duplicado do fluxo original ainda não existem.

<details>
<summary>Especificação original preservada: referência de intenção, não descrição integral da versão atual</summary>

O fluxo atual acima e as regras de negócio prevalecem para uso da versão revisada. Diferenças ainda não entregues continuam planejadas.

| Identificação | CSU001 - Cadastrar Cliente |
|-------------|-------------|
| Função: | Permitir o cadastro de novos clientes no sistema |
| Atores: | Admin, Funcionário |
| Prioridade:| Alta |
| Pré-Condição: | Ator estar autenticado no sistema |
| Pós-Condição: | Cliente cadastrado e disponível no sistema |

#### Fluxo Principal
    1 - O Ator acessa a seção de cadastro de clientes
    2 - O sistema exibe o formulário de cadastro
    3 - O Ator preenche os dados do cliente (nome, telefone, endereço, e-mail)
    4 - O Ator confirma o cadastro
    5 - O sistema valida os dados e salva o cliente
    6 - O sistema exibe mensagem de sucesso

#### Fluxo Alternativo 1 - Passo 3
    1 - O Ator preenche algum campo obrigatório incorretamente ou deixa em branco
    2 - O sistema exibe mensagem de erro indicando o campo inválido
    3 - O Ator corrige os dados e retorna ao passo 4 do fluxo principal

#### Fluxo Alternativo 2 - Passo 3
    1 - O Ator tenta cadastrar um cliente com telefone já existente no sistema
    2 - O sistema exibe mensagem informando que o cliente já está cadastrado
    3 - O Ator cancela ou corrige o telefone e retorna ao passo 4 do fluxo principal

</details>

### CSU002 - Cadastrar Produto

**Status: Parcial.**

**Fluxo atual:** ADMIN autenticado. Informar nome, descrição, categoria e os dois preços por cento. Confirmar cria salgado ativo e estoque zero. O estoque é ajustado depois em modal. A imagem selecionada é só prévia. Nome único é restrição do banco, sem mensagem específica garantida.

<details>
<summary>Especificação original preservada: referência de intenção, não descrição integral da versão atual</summary>

O fluxo atual acima e as regras de negócio prevalecem para uso da versão revisada. Diferenças ainda não entregues continuam planejadas.

| Identificação | CSU002 - Cadastrar Produto |
|-------------|-------------|
| Função: | Permitir o cadastro de novos produtos no sistema |
| Atores: | Admin |
| Prioridade:| Alta |
| Pré-Condição: | Ator estar autenticado no sistema como Admin |
| Pós-Condição: | Produto cadastrado e disponível no sistema |

#### Fluxo Principal
    1 - O Ator acessa a seção de cadastro de produtos
    2 - O sistema exibe o formulário de cadastro
    3 - O Ator preenche os dados do produto (nome, descrição, preço, quantidade em estoque)
    4 - O Ator confirma o cadastro
    5 - O sistema valida os dados e salva o produto
    6 - O sistema exibe mensagem de sucesso

#### Fluxo Alternativo 1 - Passo 3
    1 - O Ator preenche algum campo obrigatório incorretamente ou deixa em branco
    2 - O sistema exibe mensagem de erro indicando o campo inválido
    3 - O Ator corrige os dados e retorna ao passo 4 do fluxo principal

#### Fluxo Alternativo 2 - Passo 3
    1 - O Ator tenta cadastrar um produto com nome já existente no sistema
    2 - O sistema exibe mensagem informando que o produto já está cadastrado
    3 - O Ator cancela ou corrige o nome e retorna ao passo 4 do fluxo principal

</details>

### CSU003 - Registrar Compras

**Status: Implementado.**

**Fluxo atual:** ADMIN ou FUNCIONARIO. Adicionar itens de insumo com nome, quantidade e valor unitário; informar data e observação, conferir prévia e confirmar. API valida itens, recalcula e salva; data ausente recebe a data atual. Nenhuma movimentação automática de estoque.

<details>
<summary>Especificação original preservada: referência de intenção, não descrição integral da versão atual</summary>

O fluxo atual acima e as regras de negócio prevalecem para uso da versão revisada. Diferenças ainda não entregues continuam planejadas.

| Identificação | CSU003 - Registrar Compras |
|-------------|-------------|
| Função: | Permitir o registro de compras de insumos no sistema |
| Atores: | Admin, Funcionário |
| Prioridade:| Alta |
| Pré-Condição: | Ator estar autenticado no sistema |
| Pós-Condição: | Compra registrada e disponível no histórico de compras |

#### Fluxo Principal
    1 - O Ator acessa a seção de registro de compras
    2 - O sistema exibe o formulário de registro
    3 - O Ator preenche os dados da compra (insumo, quantidade, valor e data)
    4 - O Ator confirma o registro
    5 - O sistema valida os dados e salva a compra
    6 - O sistema exibe mensagem de sucesso

#### Fluxo Alternativo 1 - Passo 3
    1 - O Ator preenche algum campo obrigatório incorretamente ou deixa em branco
    2 - O sistema exibe mensagem de erro indicando o campo inválido
    3 - O Ator corrige os dados e retorna ao passo 4 do fluxo principal

#### Fluxo Alternativo 2 - Passo 4
    1 - O Ator cancela o registro antes de confirmar
    2 - O sistema descarta os dados preenchidos
    3 - O sistema retorna para a tela anterior sem salvar nenhuma informação

</details>

### CSU004 - Registrar Pedidos

**Status: Parcial.**

**Fluxo atual:** ADMIN ou FUNCIONARIO. Selecionar cliente e salgados ativos, quantidades, tipo de preço, data/hora futura, entrega/retirada, frete e pagamento. API valida entidades ativas, calcula e salva EM_ANDAMENTO. No cadastro e na edição, ENTREGA usa o endereço informado e rejeita sua ausência; RETIRADA mantém endereço nulo. A tela preenche os campos com o endereço do cliente para conferência/ajuste e envia os dados completos à API. Falta validar disponibilidade, baixar estoque e cadastrar cliente dentro desse fluxo.

<details>
<summary>Especificação original preservada: referência de intenção, não descrição integral da versão atual</summary>

O fluxo atual acima e as regras de negócio prevalecem para uso da versão revisada. Diferenças ainda não entregues continuam planejadas.

| Identificação | CSU004 - Registrar Pedidos |
|-------------|-------------|
| Função: | Permitir o registro de novos pedidos no sistema |
| Atores: | Admin, Funcionário |
| Prioridade:| Alta |
| Pré-Condição: | Ator estar autenticado no sistema e cliente cadastrado |
| Pós-Condição: | Pedido registrado com status pendente e disponível no sistema |

#### Fluxo Principal
    1 - O Ator acessa a seção de registro de pedidos
    2 - O sistema exibe o formulário de registro
    3 - O Ator seleciona o cliente vinculado ao pedido
    4 - O Ator seleciona os produtos e suas respectivas quantidades
    5 - O Ator preenche a data de entrega/retirada e a forma de entrega (entrega ou retirada)
    6 - Caso a forma de entrega seja entrega, o Ator informa o valor do frete
    7 - O Ator seleciona a forma de pagamento (débito, crédito, pix, dinheiro ou transferência)
    8 - O Ator confirma o registro
    9 - O sistema valida os dados, salva o pedido com status pendente e atualiza o estoque
    10 - O sistema exibe mensagem de sucesso

#### Fluxo Alternativo 1 - Passo 3
    1 - O Ator não encontra o cliente na lista
    2 - O sistema oferece a opção de cadastrar um novo cliente
    3 - O Ator cadastra o cliente e retorna ao passo 3 do fluxo principal

#### Fluxo Alternativo 2 - Passo 4
    1 - O Ator seleciona uma quantidade maior do que a disponível em estoque
    2 - O sistema exibe mensagem informando que o estoque é insuficiente
    3 - O Ator ajusta a quantidade e retorna ao passo 5 do fluxo principal

#### Fluxo Alternativo 3 - Passo 7
    1 - O Ator cancela o registro antes de confirmar
    2 - O sistema descarta os dados preenchidos
    3 - O sistema retorna para a tela anterior sem salvar nenhuma informação

</details>

### CSU005 - Cadastrar Usuários

**Status: Parcial.**

**Fluxo atual:** ADMIN autenticado. Informar nome, username, senha e perfil ADMIN/FUNCIONARIO. API codifica senha com BCrypt e associa o perfil. Os fluxos originais de e-mail e duplicidade amigável por e-mail permanecem futuros; o banco tem unicidade do username.

<details>
<summary>Especificação original preservada: referência de intenção, não descrição integral da versão atual</summary>

O fluxo atual acima e as regras de negócio prevalecem para uso da versão revisada. Diferenças ainda não entregues continuam planejadas.

| Identificação | CSU005 - Cadastrar Usuários |
|-------------|-------------|
| Função: | Permitir o cadastro de novos usuários no sistema |
| Atores: | Admin |
| Prioridade:| Alta |
| Pré-Condição: | Ator estar autenticado no sistema como Admin |
| Pós-Condição: | Usuário cadastrado e disponível no sistema |

#### Fluxo Principal
    1 - O Ator acessa a seção de cadastro de usuários
    2 - O sistema exibe o formulário de cadastro
    3 - O Ator preenche os dados do usuário (nome, e-mail, senha e perfil de acesso)
    4 - O Ator confirma o cadastro
    5 - O sistema valida os dados e salva o usuário
    6 - O sistema exibe mensagem de sucesso

#### Fluxo Alternativo 1 - Passo 3
    1 - O Ator preenche algum campo obrigatório incorretamente ou deixa em branco
    2 - O sistema exibe mensagem de erro indicando o campo inválido
    3 - O Ator corrige os dados e retorna ao passo 4 do fluxo principal

#### Fluxo Alternativo 2 - Passo 3
    1 - O Ator tenta cadastrar um usuário com e-mail já existente no sistema
    2 - O sistema exibe mensagem informando que o e-mail já está em uso
    3 - O Ator cancela ou corrige o e-mail e retorna ao passo 4 do fluxo principal

#### Fluxo Alternativo 3 - Passo 4
    1 - O Ator cancela o cadastro antes de confirmar
    2 - O sistema descarta os dados preenchidos
    3 - O sistema retorna para a tela anterior sem salvar nenhuma informação

</details>

### CSU006 - Fazer Login e Logout

**Status: Parcial.**

**Fluxo atual:** Informar username e senha. Login válido retorna os dois tokens, gravados no localStorage, e abre Início. Credenciais inválidas são recusadas. Não há botão de logout, renovação automática ou restauração do painel ao recarregar. 401 limpa tokens sem garantir redirecionamento; veja API e segurança.

<details>
<summary>Especificação original preservada: referência de intenção, não descrição integral da versão atual</summary>

O fluxo atual acima e as regras de negócio prevalecem para uso da versão revisada. Diferenças ainda não entregues continuam planejadas.

| Identificação | CSU006 - Fazer Login e Logout |
|-------------|-------------|
| Função: | Permitir que o usuário acesse e saia do sistema |
| Atores: | Admin, Funcionário |
| Prioridade:| Alta |
| Pré-Condição: | Usuário cadastrado no sistema |
| Pós-Condição: | Usuário autenticado e com acesso ao sistema ou sessão encerrada |

#### Fluxo Principal - Login
    1 - O Ator acessa a tela de login
    2 - O sistema exibe o formulário de login
    3 - O Ator preenche e-mail e senha
    4 - O Ator confirma o login
    5 - O sistema valida as credenciais e inicia a sessão
    6 - O sistema redireciona o Ator para a tela inicial

#### Fluxo Principal - Logout
    1 - O Ator acessa a opção de logout
    2 - O sistema encerra a sessão do Ator
    3 - O sistema redireciona o Ator para a tela de login

#### Fluxo Alternativo 1 - Passo 3
    1 - O Ator preenche e-mail ou senha incorretamente
    2 - O sistema exibe mensagem de erro informando credenciais inválidas
    3 - O Ator corrige os dados e retorna ao passo 4 do fluxo principal

#### Fluxo Alternativo 2 - Passo 3
    1 - O Ator deixa e-mail ou senha em branco
    2 - O sistema exibe mensagem de erro indicando o campo obrigatório
    3 - O Ator preenche os dados e retorna ao passo 4 do fluxo principal

</details>

### CSU007 - Visualizar Histórico de Pedidos

**Status: Parcial.**

**Fluxo atual:** ADMIN ou FUNCIONARIO. Abrir Pedidos: a tela lista EM_ANDAMENTO inicialmente; escolher status, data única ou intervalo de entrega, paginar e abrir detalhes. Ausência de resultados apresenta mensagem. Filtro por cliente existe na API, ainda não na tela; não há opção visual para todos os status juntos.

<details>
<summary>Especificação original preservada: referência de intenção, não descrição integral da versão atual</summary>

O fluxo atual acima e as regras de negócio prevalecem para uso da versão revisada. Diferenças ainda não entregues continuam planejadas.

| Identificação | CSU007 - Visualizar Histórico de Pedidos |
|-------------|-------------|
| Função: | Permitir a visualização do histórico de pedidos com filtros |
| Atores: | Admin, Funcionário |
| Prioridade:| Alta |
| Pré-Condição: | Ator estar autenticado no sistema |
| Pós-Condição: | Histórico de pedidos exibido conforme filtros aplicados |

#### Fluxo Principal
    1 - O Ator acessa a seção de histórico de pedidos
    2 - O sistema exibe a lista de todos os pedidos
    3 - O Ator aplica filtros desejados (cliente, data fixa ou intervalo, status)
    4 - O sistema exibe os pedidos conforme os filtros aplicados

#### Fluxo Alternativo 1 - Passo 3
    1 - O Ator não aplica nenhum filtro
    2 - O sistema exibe todos os pedidos cadastrados sem filtro

#### Fluxo Alternativo 2 - Passo 4
    1 - Nenhum pedido é encontrado com os filtros aplicados
    2 - O sistema exibe mensagem informando que nenhum pedido foi encontrado
    3 - O Ator ajusta os filtros e retorna ao passo 4 do fluxo principal

</details>

### CSU008 - Visualizar Histórico de Compras

**Status: Implementado.**

**Fluxo atual:** ADMIN ou FUNCIONARIO. Abrir Compras, paginar, filtrar por data única/período e abrir detalhes com itens. Sem filtro de data, lista compras paginadas. Nome do item e observação são filtros adicionais só na API.

<details>
<summary>Especificação original preservada: referência de intenção, não descrição integral da versão atual</summary>

O fluxo atual acima e as regras de negócio prevalecem para uso da versão revisada. Diferenças ainda não entregues continuam planejadas.

| Identificação | CSU008 - Visualizar Histórico de Compras |
|-------------|-------------|
| Função: | Permitir a visualização do histórico de compras com filtros |
| Atores: | Admin, Funcionário |
| Prioridade:| Alta |
| Pré-Condição: | Ator estar autenticado no sistema |
| Pós-Condição: | Histórico de compras exibido conforme filtros aplicados |

#### Fluxo Principal
    1 - O Ator acessa a seção de histórico de compras
    2 - O sistema exibe a lista de todas as compras
    3 - O Ator aplica filtros desejados (data fixa ou intervalo)
    4 - O sistema exibe as compras conforme os filtros aplicados

#### Fluxo Alternativo 1 - Passo 3
    1 - O Ator não aplica nenhum filtro
    2 - O sistema exibe todas as compras cadastradas sem filtro

#### Fluxo Alternativo 2 - Passo 4
    1 - Nenhuma compra é encontrada com os filtros aplicados
    2 - O sistema exibe mensagem informando que nenhuma compra foi encontrada
    3 - O Ator ajusta os filtros e retorna ao passo 4 do fluxo principal

</details>

### CSU009 - Controlar Estoque

**Status: Parcial.**

**Fluxo atual:** ADMIN ou FUNCIONARIO. Na tela Salgados, conferir saldo, abrir ajuste, informar inteiro positivo para entrada ou negativo para saída e confirmar. API soma a variação e impede saldo negativo; a tela recusa zero, mas a API o aceita. Automação por pedidos ainda planejada.

<details>
<summary>Especificação original preservada: referência de intenção, não descrição integral da versão atual</summary>

O fluxo atual acima e as regras de negócio prevalecem para uso da versão revisada. Diferenças ainda não entregues continuam planejadas.

| Identificação | CSU009 - Controlar Estoque |
|-------------|-------------|
| Função: | Permitir o controle do estoque de salgados congelados |
| Atores: | Admin, Funcionário |
| Prioridade:| Alta |
| Pré-Condição: | Ator estar autenticado no sistema |
| Pós-Condição: | Estoque atualizado e disponível no sistema |

#### Fluxo Principal
    1 - O Ator acessa a seção de controle de estoque
    2 - O sistema exibe a lista de produtos e suas respectivas quantidades em estoque
    3 - O Ator seleciona o produto que deseja atualizar
    4 - O Ator informa a quantidade a ser adicionada ou removida
    5 - O Ator confirma a atualização
    6 - O sistema valida os dados e atualiza o estoque
    7 - O sistema exibe mensagem de sucesso

#### Fluxo Alternativo 1 - Passo 4
    1 - O Ator informa uma quantidade inválida (negativa ou zero)
    2 - O sistema exibe mensagem de erro indicando o valor inválido
    3 - O Ator corrige a quantidade e retorna ao passo 5 do fluxo principal

#### Fluxo Alternativo 2 - Passo 4
    1 - O Ator tenta remover uma quantidade maior do que a disponível em estoque
    2 - O sistema exibe mensagem informando que o estoque é insuficiente
    3 - O Ator ajusta a quantidade e retorna ao passo 5 do fluxo principal

#### Fluxo Alternativo 3 - Passo 5
    1 - O Ator cancela a atualização antes de confirmar
    2 - O sistema descarta os dados preenchidos
    3 - O sistema retorna para a tela anterior sem salvar nenhuma informação

</details>

### CSU010 - Visualizar/Gerar Relatórios

**Status: Planejado.**

**Fluxo atual:** Não existe tela ou endpoint de relatórios. Preservar o fluxo original de seleção, período, resultado vazio e exportação, incluindo CMV além de produto mais vendido e faturamento.

<details>
<summary>Especificação original preservada: referência de intenção, não descrição integral da versão atual</summary>

O fluxo atual acima e as regras de negócio prevalecem para uso da versão revisada. Diferenças ainda não entregues continuam planejadas.

| Identificação | CSU010 - Visualizar/Gerar Relatórios |
|-------------|-------------|
| Função: | Permitir a visualização e exportação de relatórios do sistema |
| Atores: | Admin |
| Prioridade:| Média |
| Pré-Condição: | Ator estar autenticado no sistema como Admin |
| Pós-Condição: | Relatório exibido na tela ou exportado em Excel ou PDF |

#### Fluxo Principal
    1 - O Ator acessa a seção de relatórios
    2 - O sistema exibe as opções de relatórios disponíveis (produto mais vendido e faturamento)
    3 - O Ator seleciona o relatório desejado
    4 - O Ator aplica os filtros desejados (data fixa ou intervalo)
    5 - O sistema processa e exibe o relatório na tela

#### Fluxo Alternativo 1 - Passo 4
    1 - O Ator não aplica nenhum filtro
    2 - O sistema exibe o relatório com todos os dados disponíveis sem filtro

#### Fluxo Alternativo 2 - Passo 5
    1 - O Ator opta por exportar o relatório
    2 - O sistema exibe as opções de exportação (Excel ou PDF)
    3 - O Ator seleciona o formato desejado
    4 - O sistema gera e realiza o download do arquivo

#### Fluxo Alternativo 3 - Passo 5
    1 - Nenhum dado é encontrado com os filtros aplicados
    2 - O sistema exibe mensagem informando que não há dados para o período selecionado
    3 - O Ator ajusta os filtros e retorna ao passo 5 do fluxo principal

</details>

### CSU011 - Controlar Pedidos

**Status: Parcial.**

**Fluxo atual:** ADMIN ou FUNCIONARIO. Localizar pedido, abrir modal de status, escolher outro valor e confirmar. API salva e rejeita repetir o mesmo valor; aceita reversões hoje. Edição de dados é outro fluxo, restrito a EM_ANDAMENTO. Bloqueio de reversão original continua futuro.

<details>
<summary>Especificação original preservada: referência de intenção, não descrição integral da versão atual</summary>

O fluxo atual acima e as regras de negócio prevalecem para uso da versão revisada. Diferenças ainda não entregues continuam planejadas.

| Identificação | CSU011 - Controlar Pedidos |
|-------------|-------------|
| Função: | Permitir o controle e atualização do status dos pedidos |
| Atores: | Admin, Funcionário |
| Prioridade:| Alta |
| Pré-Condição: | Ator estar autenticado no sistema e pedido cadastrado |
| Pós-Condição: | Status do pedido atualizado no sistema |

#### Fluxo Principal
    1 - O Ator acessa a seção de controle de pedidos
    2 - O sistema exibe a lista de pedidos com o status "Em Andamento"
    3 - O Ator seleciona o pedido que deseja atualizar
    4 - O sistema exibe os detalhes do pedido
    5 - O Ator atualiza o status do pedido (em andamento → concluído ou em andamento → cancelado)
    6 - O Ator confirma a atualização
    7 - O sistema salva o novo status e exibe mensagem de sucesso

#### Fluxo Alternativo 1 - Passo 2
    1 - O Ator aplica filtros para localizar o pedido (cliente ou data)
    2 - O sistema exibe os pedidos conforme os filtros aplicados
    3 - O Ator seleciona o pedido e retorna ao passo 4 do fluxo principal

#### Fluxo Alternativo 2 - Passo 5
    1 - O Ator tenta retroceder o status do pedido para um status anterior
    2 - O sistema exibe mensagem informando que o status não pode ser revertido
    3 - O Ator cancela ou confirma o status atual e retorna ao passo 6 do fluxo principal

#### Fluxo Alternativo 3 - Passo 6
    1 - O Ator cancela a atualização antes de confirmar
    2 - O sistema descarta a alteração
    3 - O sistema retorna para a tela anterior sem salvar nenhuma informação

</details>

### CSU012 - Controlar Perfis de Acesso de Usuários

**Status: Parcial.**

**Fluxo atual:** ADMIN escolhe perfil ao cadastrar usuário e o backend aplica as permissões; usuários podem ser consultados. Não há edição posterior de perfil, filtro por e-mail ou proteção do último ADMIN. O fluxo original de gerenciamento posterior permanece planejado.

<details>
<summary>Especificação original preservada: referência de intenção, não descrição integral da versão atual</summary>

O fluxo atual acima e as regras de negócio prevalecem para uso da versão revisada. Diferenças ainda não entregues continuam planejadas.

| Identificação | CSU012 - Controlar Perfis de Acesso de Usuários |
|-------------|-------------|
| Função: | Permitir o gerenciamento dos perfis de acesso dos usuários no sistema |
| Atores: | Admin |
| Prioridade:| Média |
| Pré-Condição: | Ator estar autenticado no sistema como Admin |
| Pós-Condição: | Perfil de acesso do usuário atualizado no sistema |

#### Fluxo Principal
    1 - O Ator acessa a seção de controle de perfis de acesso
    2 - O sistema exibe a lista de usuários cadastrados e seus respectivos perfis
    3 - O Ator seleciona o usuário que deseja atualizar
    4 - O sistema exibe os detalhes do usuário e seu perfil atual
    5 - O Ator altera o perfil de acesso do usuário (Admin ou Funcionário)
    6 - O Ator confirma a alteração
    7 - O sistema salva o novo perfil e exibe mensagem de sucesso

#### Fluxo Alternativo 1 - Passo 3
    1 - O Ator não encontra o usuário na lista
    2 - O Ator aplica filtros para localizar o usuário (nome ou e-mail)
    3 - O sistema exibe os usuários conforme os filtros aplicados
    4 - O Ator seleciona o usuário e retorna ao passo 4 do fluxo principal

#### Fluxo Alternativo 2 - Passo 5
    1 - O Ator tenta alterar o perfil do único usuário Admin do sistema
    2 - O sistema exibe mensagem informando que deve haver ao menos um Admin no sistema
    3 - O Ator cancela a alteração e retorna ao passo 2 do fluxo principal

#### Fluxo Alternativo 3 - Passo 6
    1 - O Ator cancela a alteração antes de confirmar
    2 - O sistema descarta a alteração
    3 - O sistema retorna para a tela anterior sem salvar nenhuma informação

</details>

### CSU013 - Editar Cliente e Alterar Situação

**Status: Implementado.** ADMIN/FUNCIONARIO consulta detalhes ou abre edição, altera cadastro e confirma PUT; em modal de situação confirma ativar/inativar. Repetir situação é rejeitado. RF017.

Cancelar antes da confirmação não envia a alteração. Falhas de requisição são informadas pela interface ou resposta HTTP.

### CSU014 - Editar Salgado e Alterar Situação

**Status: Implementado.** ADMIN consulta/edita nome, descrição, categoria e preços; confirma ativação/inativação por modal. Estoque usa CSU009 e imagem segue parcial em RF023. RF018.

Cancelar antes da confirmação não envia a alteração. Falhas de requisição são informadas pela interface ou resposta HTTP.

### CSU015 - Editar Pedido

**Status: Parcial.** Abrir edição de pedido EM_ANDAMENTO, alterar dados/itens e salvar ou cancelar. API substitui itens e recalcula; frete anterior é mantido mesmo com novo valor enviado. Durante edição a navegação/histórico ficam inertes. RF019.

Cancelar antes da confirmação não envia a alteração. Falhas de requisição são informadas pela interface ou resposta HTTP.

### CSU016 - Editar Compra

**Status: Implementado.** Abrir edição, modificar data, observação e itens, conferir total e salvar ou cancelar. API substitui itens e recalcula; navegação/histórico ficam inertes durante edição. RF020.

Cancelar antes da confirmação não envia a alteração. Falhas de requisição são informadas pela interface ou resposta HTTP.

### CSU017 - Consultar e Desativar Usuários

**Status: Parcial.** Consultar usuários por nome/situação e paginar. ADMIN confirma desativação por modal; não há reativação, proteção do último ADMIN ou bloqueio efetivo de login por ativo=false. RF021.

Cancelar antes da confirmação não envia a alteração. Falhas de requisição são informadas pela interface ou resposta HTTP.

### CSU018 - Alterar Minha Senha

**Status: Implementado.** No card do usuário logado, abrir modal, informar senha atual, nova senha e confirmação. API aplica ao principal autenticado; recusa senha atual incorreta ou confirmação divergente. RF022.

Cancelar antes da confirmação não envia a alteração. Falhas de requisição são informadas pela interface ou resposta HTTP.

### CSU019 - Renovar Tokens

**Status: Parcial.** Cliente da API envia refreshToken ao endpoint público e recebe novo par de tokens. Front não chama esse fluxo automaticamente. RF024.

Cancelar antes da confirmação não envia a alteração. Falhas de requisição são informadas pela interface ou resposta HTTP.

# Diagrama de Classes

Modelo atual de entidades; cálculos ficam nos serviços. Endereco é embutido em Cliente e Pedido; Estoque referencia Salgado, sem atributo de estoque na entidade Salgado. A resposta HTTP agrega esse saldo.

```mermaid
classDiagram
    class Cliente {
        Long id
        String nome
        String telefone
        boolean ativo
        Endereco endereco
    }
    class Endereco {
        String logradouro
        String numero
        String complemento
        String bairro
        String cep
        String cidade
        String uf
    }
    class Salgado {
        Long id
        String nome
        String descricao
        Categoria categoria
        BigDecimal precoCentoCongelado
        BigDecimal precoCentoProcessado
        boolean ativo
    }
    class Estoque {
        Long id
        Integer quantidade
    }
    class Pedido {
        Long id
        LocalDate dataPedido
        LocalDateTime dataEntrega
        StatusPedido status
        TipoEntrega tipoEntrega
        FormaPagamento formaPagamento
        BigDecimal frete
        BigDecimal valorTotal
    }
    class ItemPedido {
        Long id
        Integer quantidade
        TipoPreco tipoPreco
        BigDecimal precoUnitario
        BigDecimal subTotal
    }
    class Compra {
        Long id
        LocalDate dataCompra
        String observacao
        BigDecimal valorTotal
    }
    class ItemCompra {
        Long id
        String nome
        Integer quantidade
        BigDecimal valorUnitario
        BigDecimal subTotal
    }
    class Usuario {
        Long id
        String nome
        String username
        String senha
        boolean ativo
    }
    class Perfil {
        Long id
        PerfilUsuarioNome nome
    }
    Cliente "1" --> "0..*" Pedido : cliente
    Usuario "1" --> "0..*" Pedido : responsavel
    Pedido "1" *-- "1..*" ItemPedido : itens
    Salgado "1" <-- "0..*" ItemPedido : salgado
    Salgado "1" <-- "1" Estoque : salgado
    Compra "1" *-- "1..*" ItemCompra : itens
    Usuario "0..*" -- "0..*" Perfil : usuarios_perfis
    Cliente *-- Endereco
    Pedido *-- Endereco : enderecoEntrega
```

Enums atuais: Categoria FRITO/ASSADO; TipoPreco CONGELADO/PROCESSADO; StatusPedido EM_ANDAMENTO/CONCLUIDO/CANCELADO; TipoEntrega ENTREGA/RETIRADA; FormaPagamento DEBITO/CREDITO/PIX/DINHEIRO/TRANSFERENCIA; PerfilUsuarioNome ADMIN/FUNCIONARIO. StatusSalgado não existe: usa-se ativo booleano.

# Diagramas de Sequência

## Registro atual de pedido

```mermaid
sequenceDiagram
    actor Operador
    participant Front as Interface
    participant API as Controller e Security
    participant Service as PedidoService
    participant DB as Repositories e MySQL
    Operador->>Front: Preencher pedido e confirmar
    Front->>API: POST /pedidos com Bearer e JSON
    API->>API: Autenticar, autorizar e validar DTO
    API->>Service: registrar(request)
    Service->>DB: Buscar cliente, usuario e salgados
    DB-->>Service: Entidades
    Service->>Service: Validar ativos, calcular valores e endereco
    Note over Service,DB: Nao consulta nem altera estoque
    Service->>DB: Salvar pedido e itens em transacao
    DB-->>Service: Pedido persistido
    Service-->>API: CriacaoPedidoResponse
    API-->>Front: 201 Created
    Front-->>Operador: Confirmacao e historico atualizado
```

## Ajuste atual de estoque

```mermaid
sequenceDiagram
    actor Operador
    participant Front as Interface
    participant API as EstoqueController
    participant Service as EstoqueService
    participant DB as EstoqueRepository
    Operador->>Front: Informar variacao inteira diferente de zero
    Front->>API: PATCH /estoque/salgadoId
    API->>Service: atualizarQuantidade(id, request)
    Service->>DB: Buscar estoque por salgadoId
    DB-->>Service: Saldo atual
    alt Saldo resultante negativo
        Service-->>API: BusinessException
        API-->>Front: 400 via handler
    else Saldo permitido
        Service->>DB: Persistir saldo somado na transacao
        API-->>Front: 204 No Content
    end
```

## Evoluções planejadas

Os fluxos originais preservados acima documentam automação de estoque, relatórios/exportações, logout e gerenciamento posterior de perfis. Eles não participam das sequências atuais.

# Modelos de Banco de Dados

## Diagrama Entidade-Relacionamento (DER)

Esquema MySQL resultante das migrações V1–V14; enums persistidos como VARCHAR. Endereços são colunas embutidas, não tabelas. O detalhe de tipos, limites e restrições está nos scripts abaixo.

```mermaid
erDiagram
    clientes ||--o{ pedidos : realiza
    usuarios ||--o{ pedidos : registra
    pedidos ||--o{ itens_pedido : contem
    salgados ||--o{ itens_pedido : compoe
    salgados ||--o| estoque : possui
    compras ||--o{ itens_compra : contem
    usuarios ||--o{ usuarios_perfis : associa
    perfis ||--o{ usuarios_perfis : concede
    clientes {
        BIGINT id PK
        VARCHAR nome
        VARCHAR telefone
        BOOLEAN ativo
        VARCHAR logradouro
        VARCHAR numero
        VARCHAR complemento
        VARCHAR bairro
        VARCHAR cep
        VARCHAR cidade
        CHAR uf
    }
    salgados {
        BIGINT id PK
        VARCHAR nome UK
        VARCHAR descricao
        DECIMAL preco_cento_congelado
        DECIMAL preco_cento_processado
        VARCHAR categoria
        BOOLEAN ativo
    }
    estoque {
        BIGINT id PK
        BIGINT salgado_id FK, UK
        INT quantidade
    }
    pedidos {
        BIGINT id PK
        BIGINT cliente_id FK
        BIGINT usuario_id FK
        DATE data_pedido
        DATETIME data_entrega
        VARCHAR logradouro
        VARCHAR numero
        VARCHAR complemento
        VARCHAR bairro
        VARCHAR cep
        VARCHAR cidade
        CHAR uf
        VARCHAR status
        VARCHAR tipo_entrega
        VARCHAR forma_pagamento
        DECIMAL valor_total
        DECIMAL frete
    }
    itens_pedido {
        BIGINT id PK
        BIGINT pedido_id FK
        BIGINT salgado_id FK
        INT quantidade
        DECIMAL preco_unitario
        DECIMAL sub_total
        VARCHAR tipo_preco
    }
    compras {
        BIGINT id PK
        DATE data_compra
        DECIMAL valor_total
        VARCHAR observacao
    }
    itens_compra {
        BIGINT id PK
        BIGINT compra_id FK
        VARCHAR nome
        INT quantidade
        DECIMAL valor_unitario
        DECIMAL sub_total
    }
    usuarios {
        BIGINT id PK
        VARCHAR nome
        VARCHAR username UK
        VARCHAR senha
        BOOLEAN ativo
    }
    perfis {
        BIGINT id PK
        VARCHAR nome UK
    }
    usuarios_perfis {
        BIGINT usuario_id PK, FK
        BIGINT perfil_id PK, FK
    }
```

O banco permite agregados sem itens e um salgado sem linha de estoque; os serviços criam itens e estoque conforme as regras descritas. A aplicação exige ao menos um item nos DTOs de criação.

## Modelo Físico

As migrações são reproduzidas literalmente, em ordem. V9/V10 acrescentam ativo, V11 acrescenta frete, V12 renomeia login para username, V13 remove perfil e V14 cria perfis/usuarios_perfis. V14 insere os dois perfis, mas **não migra associações de usuários anteriores**; bancos atualizados precisam ter essas associações conferidas.

Não executar esses blocos manualmente em banco já migrado: o Flyway controla sua aplicação.

### V1 — create_table_usuarios

[Script no código revisado](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/resources/db/migration/V1__create_table_usuarios.sql)

```sql
CREATE TABLE usuarios (
    id      BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome    VARCHAR(100)    NOT NULL,
    login   VARCHAR(50)     NOT NULL UNIQUE,
    senha   VARCHAR(255)    NOT NULL,
    perfil  VARCHAR(20)     NOT NULL
);
```

### V2 — create_table_clientes

[Script no código revisado](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/resources/db/migration/V2__create_table_clientes.sql)

```sql
CREATE TABLE clientes (
    id              BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome            VARCHAR(100)    NOT NULL,
    telefone        VARCHAR(20)     NOT NULL,
    logradouro      VARCHAR(150),
    numero          VARCHAR(10),
    complemento     VARCHAR(100),
    bairro          VARCHAR(100),
    cep             VARCHAR(10),
    cidade          VARCHAR(100),
    uf              CHAR(2)
);
```

### V3 — create_table_salgados

[Script no código revisado](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/resources/db/migration/V3__create_table_salgados.sql)

```sql
CREATE TABLE salgados (
    id                      BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome                    VARCHAR(100)    NOT NULL UNIQUE,
    descricao               VARCHAR(255),
    preco_cento_congelado   DECIMAL(10,2),
    preco_cento_processado  DECIMAL(10,2),
    categoria               VARCHAR(10)     NOT NULL,
    ativo                   TINYINT(1)      NOT NULL DEFAULT 1
);
```

### V4 — create_table_estoque

[Script no código revisado](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/resources/db/migration/V4__create_table_estoque.sql)

```sql
CREATE TABLE estoque (
    id          BIGINT AUTO_INCREMENT PRIMARY KEY,
    salgado_id  BIGINT NOT NULL UNIQUE,
    quantidade  INT NOT NULL DEFAULT 0,
    CONSTRAINT fk_estoque_salgado FOREIGN KEY (salgado_id) REFERENCES salgados(id)
);
```

### V5 — create_table_pedidos

[Script no código revisado](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/resources/db/migration/V5__create_table_pedidos.sql)

```sql
CREATE TABLE pedidos (
    id                  BIGINT AUTO_INCREMENT PRIMARY KEY,
    cliente_id          BIGINT          NOT NULL,
    usuario_id          BIGINT          NOT NULL,
    data_pedido         DATE            NOT NULL,
    data_entrega        DATETIME        NOT NULL,
    logradouro          VARCHAR(150),
    numero              VARCHAR(10),
    complemento         VARCHAR(100),
    bairro              VARCHAR(100),
    cep                 VARCHAR(10),
    cidade              VARCHAR(100),
    uf                  CHAR(2),
    status              VARCHAR(20)     NOT NULL,
    tipo_entrega        VARCHAR(20)     NOT NULL,
    forma_pagamento     VARCHAR(20)     NOT NULL,
    valor_total         DECIMAL(10,2)   NOT NULL,
    CONSTRAINT fk_pedido_cliente FOREIGN KEY (cliente_id) REFERENCES clientes(id),
    CONSTRAINT fk_pedido_usuario FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);
```

### V6 — create_table_itens_pedido

[Script no código revisado](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/resources/db/migration/V6__create_table_itens_pedido.sql)

```sql
CREATE TABLE itens_pedido (
    id              BIGINT AUTO_INCREMENT PRIMARY KEY,
    pedido_id       BIGINT          NOT NULL,
    salgado_id      BIGINT          NOT NULL,
    quantidade      INT             NOT NULL,
    preco_unitario  DECIMAL(10,2)   NOT NULL,
    sub_total       DECIMAL(10,2)   NOT NULL,
    tipo_preco      VARCHAR(20)     NOT NULL,
    CONSTRAINT fk_item_pedido_pedido FOREIGN KEY (pedido_id) REFERENCES pedidos(id),
    CONSTRAINT fk_item_pedido_salgado FOREIGN KEY (salgado_id) REFERENCES salgados(id)
);
```

### V7 — create_table_compras

[Script no código revisado](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/resources/db/migration/V7__create_table_compras.sql)

```sql
CREATE TABLE compras (
    id          BIGINT AUTO_INCREMENT PRIMARY KEY,
    data_compra DATE            NOT NULL,
    valor_total DECIMAL(10,2)   NOT NULL,
    observacao  VARCHAR(255)
);
```

### V8 — create_table_itens_compra

[Script no código revisado](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/resources/db/migration/V8__create_table_itens_compra.sql)

```sql
CREATE TABLE itens_compra (
    id              BIGINT AUTO_INCREMENT PRIMARY KEY,
    compra_id       BIGINT          NOT NULL,
    nome            VARCHAR(100)    NOT NULL,
    quantidade      INT             NOT NULL,
    valor_unitario  DECIMAL(10,2)   NOT NULL,
    sub_total       DECIMAL(10,2)   NOT NULL,
    CONSTRAINT fk_item_compra_compra FOREIGN KEY (compra_id) REFERENCES compras(id)
);
```

### V9 — alter_table_clientes_add_colum_ativo

[Script no código revisado](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/resources/db/migration/V9__alter_table_clientes_add_colum_ativo.sql)

```sql
ALTER TABLE clientes ADD COLUMN ativo BOOLEAN NOT NULL DEFAULT TRUE;
```

### V10 — alter_table_usuarios_add_colum_ativo

[Script no código revisado](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/resources/db/migration/V10__alter_table_usuarios_add_colum_ativo.sql)

```sql
ALTER TABLE usuarios ADD COLUMN ativo BOOLEAN NOT NULL DEFAULT TRUE;
```

### V11 — alter_table_pedidos_add_colum_frete

[Script no código revisado](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/resources/db/migration/V11__alter_table_pedidos_add_colum_frete.sql)

```sql
ALTER TABLE pedidos ADD COLUMN frete DECIMAL(10,2) NULL;
```

### V12 — alter_table_usuarios_rename_colum_login

[Script no código revisado](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/resources/db/migration/V12__alter_table_usuarios_rename_colum_login.sql)

```sql
ALTER TABLE usuarios CHANGE login username VARCHAR(50);
```

### V13 — alter_table_usuarios_drop_column_perfil

[Script no código revisado](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/resources/db/migration/V13__alter_table_usuarios_drop_column_perfil.sql)

```sql
ALTER TABLE usuarios DROP COLUMN perfil;
```

### V14 — create_table_perfis_and_usuariosperfis

[Script no código revisado](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/resources/db/migration/V14__create_table_perfis_and_usuariosperfis.sql)

```sql
CREATE TABLE perfis(
    id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE usuarios_perfis(
    usuario_id BIGINT NOT NULL,
    perfil_id BIGINT NOT NULL,

    PRIMARY KEY(usuario_id, perfil_id),
    CONSTRAINT USUARIOS_PERFIS_FK_USUARIO FOREIGN KEY(usuario_id) REFERENCES usuarios(id),
    CONSTRAINT USUARIOS_PERFIS_FK_PERFIL FOREIGN KEY(perfil_id) REFERENCES perfis(id)
);

INSERT INTO perfis (nome) VALUES ('ADMIN'), ('FUNCIONARIO');
```


**Evidências:** [Pedido.java](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/java/br/com/salgadosdalucia/api/pedido/Pedido.java), [Usuario.java](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/java/br/com/salgadosdalucia/api/usuario/Usuario.java), [Perfil.java](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/java/br/com/salgadosdalucia/api/perfil/Perfil.java), [PedidoService.java](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/java/br/com/salgadosdalucia/api/pedido/PedidoService.java), [app.js](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/frontend/app.js).
