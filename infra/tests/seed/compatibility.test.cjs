const test = require('node:test');
const assert = require('node:assert/strict');

const base = (process.env.SMOKE_BASE_URL || 'http://127.0.0.1:15500') + '/api/salgados-da-lucia-kojima';

function conferirValores(original, calculado, identificador) {
    assert.equal(original.valorTotal, calculado.valorTotal, identificador);
    assert.ok(original.itens.length > 0, identificador);
    const valores = itens => itens.map(item => [
        item.nomeSalgado ?? item.nome, item.quantidade, item.tipoPreco,
        item.precoUnitario ?? item.valorUnitario, item.subTotal
    ]).sort();
    assert.deepEqual(valores(original.itens), valores(calculado.itens), identificador);
}

// Rodar antes dos demais testes HTTP, para que apenas a massa forneça dados de negócio.
test('a API lê a massa e reproduz os valores dos pedidos e compras', async () => {
    assert.equal(process.env.SMOKE_ALLOW_WRITES, 'true', 'Use somente a base descartável do CI');
    let token;
    async function api(path, body, expected = 200) {
        const response = await fetch(base + path, {
            method: body ? 'POST' : 'GET',
            headers: {'Content-Type': 'application/json', ...(token && {Authorization: `Bearer ${token}`})},
            body: JSON.stringify(body)
        });
        assert.equal(response.status, expected, `${path} retornou HTTP ${response.status}`);
        return response.json();
    }

    async function listar(path) {
        const registros = [];
        let totalPages = 1;
        for (let page = 0; page < totalPages; page++) {
            const resultado = await api(`${path}${path.includes('?') ? '&' : '?'}size=100&page=${page}`);
            registros.push(...resultado.content);
            totalPages = resultado.page?.totalPages ?? resultado.totalPages;
            assert.ok(Number.isInteger(totalPages), `Paginação inválida em ${path}`);
        }
        assert.ok(registros.length, `Massa sem registros em ${path}`);
        return registros;
    }

    const login = await api('/autenticacao/login', {
        username: process.env.SMOKE_ADMIN_USERNAME, senha: process.env.SMOKE_ADMIN_PASSWORD
    });
    token = login.tokenAcesso;
    const usuarios = await listar('/usuarios?ativo=true');
    const admin = usuarios.find(u => u.username === 'testezada');
    assert.ok(admin?.perfis.some(p => p.authority === 'ROLE_ADMIN'), 'Administrador da massa ausente');
    const clientes = await listar('/clientes?ativo=true');
    const salgados = await listar('/salgados?ativo=true');
    const estoque = await listar('/estoque');
    for (const salgado of salgados) {
        const item = estoque.find(e => e.salgadoId === salgado.id);
        assert.ok(Number.isInteger(item?.quantidade) && item.quantidade >= 0, salgado.nome);
    }

    // A criação exige entrega futura, inclusive ao reproduzir pedidos históricos.
    const dataEntrega = new Date(Date.now() + 7 * 86400000).toISOString().slice(0, 19);
    const pedidos = await listar('/pedidos');
    for (const status of ['EM_ANDAMENTO', 'CONCLUIDO', 'CANCELADO']) {
        assert.ok(pedidos.some(p => p.status === status), `Massa sem pedido ${status}`);
    }
    for (const pedido of pedidos) {
        assert.ok(pedido.dataEntrega.slice(0, 10) >= pedido.dataPedido, `Datas do pedido ${pedido.id}`);
        assert.ok(clientes.some(c => c.id === pedido.cliente.id), `Cliente do pedido ${pedido.id}`);
        assert.equal(pedido.usuarioResponsavel.id, admin.id);
        const itens = pedido.itens.map(({nomeSalgado, quantidade, tipoPreco}) => {
            const salgado = salgados.find(s => s.nome === nomeSalgado);
            assert.ok(salgado, nomeSalgado);
            return {salgadoId: salgado.id, quantidade, tipoPreco};
        });
        const novo = await api('/pedidos', {
            clienteId: pedido.cliente.id, usuarioResponsavelId: admin.id, itens,
            dataPedido: pedido.dataPedido, dataEntrega, tipoEntrega: pedido.tipoEntrega,
            enderecoEntrega: pedido.enderecoEntrega, formaPagamento: pedido.formaPagamento, frete: pedido.frete
        }, 201);
        conferirValores(pedido, novo, `Pedido ${pedido.id}`);
    }
    for (const compra of await listar('/compras')) {
        const nova = await api('/compras', {
            dataCompra: compra.dataCompra, observacao: compra.observacao,
            itens: compra.itens.map(({nome, quantidade, valorUnitario}) => ({nome, quantidade, valorUnitario}))
        }, 201);
        conferirValores(compra, nova, `Compra ${compra.id}`);
    }
});
