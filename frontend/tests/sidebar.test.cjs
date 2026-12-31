const test = require('node:test');
const assert = require('node:assert/strict');
const {ambiente} = require('./helpers/ambiente.cjs');

function painel(movel = false) {
    const a = ambiente();
    const tela = a.elemento('media');
    tela.matches = movel;
    a.contexto.matchMedia = () => tela;
    const inicio = a.elemento('inicio');
    inicio.dataset.module = 'inicio';
    a.documento.querySelectorAll = seletor => seletor === '.nav-link' ? [inicio] : [];
    const menu = a.elemento('menu-lateral');
    menu.append(inicio);
    const fundo = a.elemento('fundo-menu');
    fundo.hidden = true;
    const botao = a.elemento('alternar-menu');
    const conteudo = a.elemento('.content');
    a.carregar('app.js');
    a.documento.emitir('DOMContentLoaded');

    function verificar(aberto) {
        assert.equal(menu.hidden, !aberto);
        assert.equal(botao.getAttribute('aria-expanded'), String(aberto));
        assert.equal(botao.getAttribute('aria-label'), aberto ? 'Fechar menu' : 'Abrir menu');
        assert.equal(conteudo.inert, tela.matches && aberto);
        assert.equal(fundo.hidden, !conteudo.inert);
    }

    function redimensionar(pequena) {
        tela.matches = pequena;
        tela.emitir('change');
    }

    return {...a, botao, fundo, inicio, verificar, redimensionar};
}

test('desktop alterna sem recarregar o módulo, gravar preferência ou desbloquear a edição', () => {
    const a = painel();
    const nav = a.elemento('.sidebar nav');
    nav.inert = true;
    a.verificar(true);
    a.botao.emitir('click');
    a.verificar(false);
    a.botao.emitir('click');
    a.verificar(true);
    assert.equal(nav.inert, true);
    assert.equal(a.consultas.length, 0);
    assert.equal(a.storage.size, 0);
});

for (const aberto of [true, false]) {
    test(`a volta do celular restaura o menu ${aberto ? 'aberto' : 'fechado'} no desktop`, () => {
        const a = painel();
        if (!aberto) a.botao.emitir('click');
        a.redimensionar(true);
        a.verificar(false);
        a.botao.emitir('click');
        a.verificar(true);
        a.redimensionar(false);
        a.verificar(aberto);
    });
}

test('no celular, Escape e clique no fundo fecham o menu e devolvem o foco', () => {
    const a = painel(true);
    a.verificar(false);
    for (const fechar of [() => a.documento.emitir('keydown', {key: 'Escape'}), () => a.fundo.emitir('click')]) {
        a.botao.emitir('click');
        a.inicio.focus();
        a.verificar(true);
        fechar();
        a.verificar(false);
        assert.equal(a.documento.activeElement, a.botao);
    }
});

test('a navegação fecha o menu somente no celular e preserva o link ativo', () => {
    for (const movel of [true, false]) {
        const a = painel(movel);
        if (movel) a.botao.emitir('click');
        a.respostas.push(new Response('<h1>Início</h1>'));
        a.inicio.eventos.click[0].call(a.inicio, {
            preventDefault() {
            }
        });
        a.verificar(!movel);
        a.botao.emitir('click');
        a.verificar(movel);
        assert.equal(a.inicio.classList.contains('active'), true);
        assert.equal(a.consultas.length, 1);
    }
});
