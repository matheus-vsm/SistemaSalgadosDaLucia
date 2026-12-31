> Revisão de 04/11/2026, baseada no código [d839002](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/commit/d83900216befc41039b6525fe7bcd46f623bec1d). Status descrevem o código revisado; itens futuros continuam previstos.

# Sistema Salgados da Lúcia Kojima

Sistema de gestão para os proprietários e funcionários autorizados da salgadaria: clientes, catálogo de salgados, estoque, pedidos, compras de insumos e usuários. A interface usa HTML, CSS e JavaScript puro e consome uma API REST Java/Spring Boot.

**Implementado:** capacidade presente no código. **Parcial:** parte entregue, com pendências descritas. **Planejado:** intenção preservada, sem implementação encontrada. Isso não substitui homologação em produção.


| Módulo | Estado atual |
|---|---|
| Clientes | Cadastro com endereço e ViaCEP, busca, paginação, detalhes, edição e ativação/inativação |
| Salgados | Cadastro, edição, categoria, dois preços por cento, consulta e status; imagem tem apenas prévia local |
| Estoque | Saldo por salgado e ajustes manuais; pedidos e compras não movimentam estoque automaticamente |
| Pedidos | Cadastro, edição em andamento, itens, cálculos, frete, entrega/retirada, pagamento, histórico e status |
| Compras | Cadastro, edição, itens, cálculos, histórico, período e detalhes |
| Usuários | Cadastro com perfil, consulta, desativação e troca da própria senha; alteração posterior de perfil continua planejada |
| Login e sessão | Login e tokens implementados; logout, renovação automática e restauração do painel ainda pendentes |
| Início e relatórios | Página inicial básica; indicadores, produto mais vendido, CMV, faturamento e exportações Excel/PDF planejados |

## Quer testar o sistema?

Siga o [passo a passo com Docker, do clone ao primeiro login](10-docker-e-operacao-do-mvp.md#primeiro-uso-do-clone-ao-login).
É a opção recomendada: Docker prepara frontend, API e MySQL. O guia inclui configuração e criação do administrador
para Windows/PowerShell e Linux/macOS/Bash. Não exige Java ou MySQL instalados na máquina.

Esse teste é local. Publicar em uma VPS, com domínio, HTTPS e backup, é um procedimento separado.

## Navegação

1. [Entendimento do problema](01-problema.md)
2. [Requisitos e status de implementação](02-requisitos.md)
3. [Regras de negócio atuais e futuras](03-regras-de-negocio.md)
4. [Casos de uso, classes, sequências e banco de dados](04-modelagens-uml.md)
5. [Tecnologias, arquitetura e propostas de deploy](05-tecnologias.md)
6. [Planejamento no GitHub Projects](06-github-projects.md)
7. [Como instalar e executar](07-instalacao.md)
8. [API e segurança](08-api-e-seguranca.md)
9. [Testes e rastreabilidade da revisão](09-testes-e-rastreabilidade.md)

A documentação preserva RF/RNF/CSU existentes. Os modelos atuais são separados das intenções futuras; uma tela ou campo existente não significa que todas as regras previstas estejam implementadas.


**Evidências:** [app.js](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/frontend/app.js), [PedidoService.java](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/java/br/com/salgadosdalucia/api/pedido/PedidoService.java), [pom.xml](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/pom.xml).

## Guias de Docker e publicação em VPS

O teste local com Docker já está implementado. A publicação em VPS exige configuração e validação próprias de servidor, domínio, HTTPS e backup externo.
Orientação de execução revisada em 20/11/2026 com referência no commit [59072a3](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/commit/59072a3d24a5eb6add2f03f957e1a8ee8f4e5b64).

- [10 — Docker e operação do MVP](10-docker-e-operacao-do-mvp.md)
- [11 — Publicação e operação na VPS](11-publicacao-e-operacao-na-vps.md)
- [12 — Validação da preparação do MVP](12-validacao-da-preparacao-do-mvp.md)

## Referências da documentação

- [Índice por caso de uso](navegacao.md)
- [Apresentação da salgadaria](apresentacao.md)
- [Correspondência com a wiki e sincronização](sincronizacao.md)
