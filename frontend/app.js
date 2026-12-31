document.addEventListener('DOMContentLoaded', function () {
    const formLogin = document.getElementById('form-login');
    const telaLogin = document.getElementById('tela-login');
    const painelSistema = document.getElementById('painel-sistema');
    const conteudoDinamico = document.getElementById('conteudo-dinamico');
    const botaoMenu = document.getElementById('alternar-menu');
    const menu = document.getElementById('menu-lateral');
    const fundoMenu = document.getElementById('fundo-menu');
    const conteudo = document.querySelector('.content');
    const telaPequena = window.matchMedia('(max-width: 768px)');
    let abertoNoDesktop = true;

    function exibirMenu(aberto) {
        const sobreposto = telaPequena.matches && aberto;
        const devolverFoco = !aberto && (!fundoMenu.hidden || menu.contains(document.activeElement));

        menu.hidden = !aberto;
        fundoMenu.hidden = !sobreposto;
        conteudo.inert = sobreposto;

        botaoMenu.setAttribute('aria-expanded', String(aberto));
        botaoMenu.setAttribute('aria-label', aberto ? 'Fechar menu' : 'Abrir menu');

        if (devolverFoco) botaoMenu.focus();
    }

    function ajustarMenuAoTamanho() {
        exibirMenu(!telaPequena.matches && abertoNoDesktop);
    }

    function fecharMenuMovel() {
        if (fundoMenu.hidden) return;
        exibirMenu(false);
    }

    botaoMenu.addEventListener('click', () => {
        const abrir = menu.hidden;
        if (!telaPequena.matches) abertoNoDesktop = abrir;
        exibirMenu(abrir);
    });
    fundoMenu.addEventListener('click', fecharMenuMovel);
    document.addEventListener('keydown', event => {
        if (event.key === 'Escape') fecharMenuMovel();
    });
    telaPequena.addEventListener('change', ajustarMenuAoTamanho);
    ajustarMenuAoTamanho();

    const MODULOS = {
        inicio: {
            html: 'inicio/html/inicio.html'
        },
        pedido: {
            html: 'pedidos/html/pedidos.html',
            css: 'pedidos/css/pedidos.css',
            js: 'pedidos/js/pedidos.js'
        },
        salgado: {
            html: 'salgado/html/salgado.html',
            css: 'salgado/css/salgado.css',
            js: 'salgado/js/salgado.js'
        },
        cliente: {
            html: 'cliente/html/cliente.html',
            css: 'cliente/css/cliente.css',
            js: 'cliente/js/cliente.js'
        },
        compra: {
            html: 'compras/html/compras.html',
            css: 'compras/css/compras.css',
            js: 'compras/js/compras.js'
        },
        usuario: {
            html: 'usuarios/html/usuarios.html',
            css: 'usuarios/css/usuarios.css',
            js: 'usuarios/js/usuarios.js'
        }
    };

    const scriptsCarregados = new Set();

    function carregarCss(href) {
        const anterior = document.getElementById('page-css');
        if (anterior) anterior.remove();

        if (!href) return;

        const link = document.createElement('link');
        link.id = 'page-css';
        link.rel = 'stylesheet';
        link.href = href;
        document.head.appendChild(link);
    }

    function carregarScript(src) {
        if (scriptsCarregados.has(src)) {
            return Promise.resolve();
        }

        return new Promise((resolve, reject) => {
            const script = document.createElement('script');
            script.src = src;
            script.onload = () => {
                scriptsCarregados.add(src);
                resolve();
            };
            script.onerror = () => reject(new Error(`Erro ao carregar script: ${src}`));
            document.body.appendChild(script);
        });
    }

    async function carregarModulo(nomeModulo) {
        if (!conteudoDinamico) return;

        const modulo = MODULOS[nomeModulo];
        if (!modulo) {
            conteudoDinamico.innerHTML = '<h1>Erro</h1><p>Módulo não encontrado.</p>';
            notificarErro('Não foi possível abrir a tela', new Error('Módulo não encontrado.'));
            return;
        }

        carregarCss(modulo.css);

        try {
            const response = await fetch(modulo.html);
            if (!response.ok) throw new Error('Erro ao carregar o arquivo HTML');

            const html = await response.text();
            conteudoDinamico.innerHTML = html;
            window.scrollTo({top: 0, left: 0, behavior: 'auto'});

            if (modulo.js) {
                await carregarScript(modulo.js);
            }

            conteudoDinamico.dispatchEvent(new CustomEvent('pagina:carregada', {
                detail: {modulo: nomeModulo, url: modulo.html}
            }));
        } catch (erro) {
            conteudoDinamico.innerHTML = '<h1>Erro 404</h1><p>Não foi possível carregar a tela correspondente.</p>';
            console.error(erro);
            notificarErro('Não foi possível carregar a tela', erro);
        }
    }

    if (formLogin) {
        formLogin.addEventListener('submit', async (event) => {
            event.preventDefault();

            const dadosLogin = {
                username: document.getElementById('usuario').value,
                senha: document.getElementById('senha').value
            };

            try {
                const {data: result} = await apiJson('/autenticacao/login', {
                    method: 'POST',
                    body: JSON.stringify(dadosLogin),
                    skipAuth: true
                });

                localStorage.setItem('accessToken', result.tokenAcesso);
                localStorage.setItem('refreshToken', result.refreshToken);

                telaLogin.classList.add('hidden');
                painelSistema.classList.remove('hidden');

                mostrarNotificacao({tipo: 'sucesso', titulo: 'Login realizado com sucesso!', mensagem: ''});
                await carregarModulo('inicio');
            } catch (erro) {
                console.error('Erro na requisição:', erro);
                notificarErro('Não foi possível entrar no sistema', erro);
            }
        });
    }

    document.querySelectorAll('.nav-link').forEach(link => {
        link.addEventListener('click', function (event) {
            event.preventDefault();

            const linkAtivoAnterior = document.querySelector('.nav-link.active');
            if (linkAtivoAnterior) linkAtivoAnterior.classList.remove('active');
            this.classList.add('active');

            fecharMenuMovel();
            carregarModulo(this.dataset.module);
        });
    });
});
