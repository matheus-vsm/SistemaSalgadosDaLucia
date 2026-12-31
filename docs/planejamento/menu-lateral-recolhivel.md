# Menu lateral recolhível

**Implementado na branch `feature/menu-lateral-recolhivel`** · [Issue #133](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/issues/133) · Base revisada em [3cb8b99](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/commit/3cb8b99762397b3aab3fe5ed9e8d35da8d707133).

## Decisões da entrevista

O painel autenticado terá um botão de três linhas à esquerda do logo, sempre disponível no cabeçalho. Ele alterna a visibilidade de todo o menu. O logo mantém seu link e o login permanece igual.

| Largura | Ao entrar | Ao abrir | Ao fechar |
| --- | --- | --- | --- |
| Acima de 768 px | Aberto | O menu ocupa os 250 px atuais | O conteúdo recupera os 250 px, sem faixa de ícones |
| Até 768 px | Fechado | O menu aparece sobre o conteúdo, abaixo do cabeçalho | O conteúdo permanece com a largura total |

No computador, manter a escolha em memória ao trocar de módulo. Recarregar a página restaura o padrão aberto, sem gravar preferências no navegador.

No celular, escolher um módulo fecha o menu. Durante a edição, o botão continua funcionando, mas os links bloqueados pelo módulo permanecem indisponíveis. O controle de visibilidade do `aside` deve preservar o `inert` de `.sidebar nav`.

## Implementação proposta

1. Em [index.html](../../frontend/index.html), agrupar o botão nativo e a marca sem aninhar controles. Associar o botão ao `aside` por `aria-controls`. Usar um ícone decorativo sem dependência externa, foco visível e área de toque de pelo menos 44 × 44 px.
2. Em [style.css](../../frontend/style.css), compartilhar a largura da barra entre o menu e o recuo de `.content`. Eliminar o recuo e a redução de largura quando recolhido ou em tela pequena. Permitir rolagem interna em telas baixas. Ajustar a marca em larguras estreitas para preservar o botão e as redes sociais.
3. Em [app.js](../../frontend/app.js), registrar os eventos uma única vez em `DOMContentLoaded`. Centralizar visibilidade, `aria-expanded` e rótulo “Abrir menu” ou “Fechar menu”. Retirar o menu oculto da ordem de foco. Alternar a barra sem chamar `carregarModulo`, disparar `pagina:carregada` ou alterar o link ativo.
4. Usar `matchMedia('(max-width: 768px)')` para separar os modos. Entrar no modo móvel com o menu fechado e recuperar a escolha do computador ao voltar. No móvel, fechar também pelo botão, por Escape ou toque no fundo. Impedir interação com o conteúdo coberto, devolver o foco ao botão ao dispensar e remover o bloqueio ao sair do modo móvel. Preservar os modais acima da barra.
5. Aproveitar o `ResizeObserver` de [listagem.js](../../frontend/js/listagem.js) para recalcular cards. Manter o escopo no frontend compartilhado, sem alterar API, permissões ou regras dos módulos.

## Critérios de aceite e verificação

- Cobrir a alternância, a navegação móvel, a mudança de largura e o estado acessível em `frontend/tests/sidebar.test.cjs`. Executar `node --test frontend/tests/*.test.cjs` e `git diff --check`.
- Conferir no navegador a 1440, 769, 768 e 360 px. Validar o limite entre modos, a largura recuperada, a ausência de sobreposição no cabeçalho e a rolagem do menu em paisagem.
- Em Pedidos, alternar com filtros, paginação e formulário preenchido. Verificar que dados, seleção, página e destaque permanecem e que os cards se ajustam sem nova consulta.
- Verificar os seis destinos do menu, navegação por Tab, Enter e Espaço, fechamento por Escape no celular e ausência de foco nos links ocultos. Repetir a alternância após navegar para detectar eventos duplicados.
- Conferir os bloqueios durante a edição em Pedidos, Compras, Clientes e Salgados e a restauração após salvar ou cancelar.

## Resultado da implementação

Até 480 px, o cabeçalho exibe a marca apenas pelo logo e mantém o nome acessível no link. A escolha do desktop fica em memória enquanto a página estiver aberta.

Os [testes do menu](../../frontend/tests/sidebar.test.cjs) passaram junto com a suíte do frontend. Com API simulada, Chrome e Edge confirmaram as quatro larguras previstas, a rolagem em paisagem, a navegação pelos seis módulos e a preservação da segunda página, filtro e campo preenchido em Pedidos sem novas consultas. O Edge confirmou a operação por teclado.

Nos quatro módulos com bloqueio, a verificação acionou diretamente as funções de entrada e saída do modo de edição. A validação não incluiu gravações reais nem o fluxo completo de salvar e cancelar com o backend.
