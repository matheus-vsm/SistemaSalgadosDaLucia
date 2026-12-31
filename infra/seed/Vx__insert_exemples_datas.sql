-- Dados de demonstracao. IDs gerados pelo banco preservam registros existentes.
SET @demo_hoje = CURRENT_DATE();

INSERT INTO usuarios (nome, username, senha, ativo)
VALUES ('Teste', 'testezada', '$2y$10$dWv8GXp92gmDCr6BSBpjuexfwkHNmGRkE8834LlnpKzYYmTyw8uIO', TRUE); -- teste123
SET @demo_usuario = LAST_INSERT_ID();

INSERT INTO usuarios_perfis (usuario_id, perfil_id)
SELECT @demo_usuario, id FROM perfis WHERE nome = 'ADMIN';

INSERT INTO clientes (nome, telefone, logradouro, numero, bairro, cep, cidade, uf, ativo)
VALUES ('Rodrigo', '11990000001', 'Rua das Flores', '101', 'Centro', '01001000', 'São Paulo', 'SP', TRUE);
SET @demo_rodrigo = LAST_INSERT_ID();
INSERT INTO clientes (nome, telefone, logradouro, numero, bairro, cep, cidade, uf, ativo)
VALUES ('Gustavo', '11990000002', 'Rua das Palmeiras', '202', 'Centro', '01001000', 'São Paulo', 'SP', TRUE);
SET @demo_gustavo = LAST_INSERT_ID();
INSERT INTO clientes (nome, telefone, logradouro, numero, bairro, cep, cidade, uf, ativo)
VALUES ('Vitoria', '11990000003', 'Rua dos Ipês', '303', 'Centro', '01001000', 'São Paulo', 'SP', TRUE);
SET @demo_vitoria = LAST_INSERT_ID();
INSERT INTO clientes (nome, telefone, logradouro, numero, bairro, cep, cidade, uf, ativo)
VALUES ('Leandro', '11990000004', 'Rua das Acácias', '404', 'Centro', '01001000', 'São Paulo', 'SP', TRUE);
SET @demo_leandro = LAST_INSERT_ID();
INSERT INTO clientes (nome, telefone, logradouro, numero, bairro, cep, cidade, uf, ativo)
VALUES ('Leticia', '11990000005', 'Rua das Rosas', '505', 'Centro', '01001000', 'São Paulo', 'SP', TRUE);
SET @demo_leticia = LAST_INSERT_ID();
INSERT INTO clientes (nome, telefone, logradouro, numero, bairro, cep, cidade, uf, ativo)
VALUES ('Raphael', '11990000006', 'Rua dos Lírios', '606', 'Centro', '01001000', 'São Paulo', 'SP', TRUE);
SET @demo_raphael = LAST_INSERT_ID();
INSERT INTO clientes (nome, telefone, logradouro, numero, bairro, cep, cidade, uf, ativo)
VALUES ('Fernanda', '11990000007', 'Rua das Violetas', '707', 'Centro', '01001000', 'São Paulo', 'SP', TRUE);
SET @demo_fernanda = LAST_INSERT_ID();

INSERT INTO salgados (nome, descricao, preco_cento_congelado, preco_cento_processado, categoria, ativo)
VALUES ('Coxinha de frango', 'Massa de batata com recheio de frango temperado', 65.00, 85.00, 'FRITO', TRUE);
SET @demo_coxinha = LAST_INSERT_ID();
INSERT INTO salgados (nome, descricao, preco_cento_congelado, preco_cento_processado, categoria, ativo)
VALUES ('Bolinha de queijo', 'Bolinha crocante recheada com muçarela', 60.00, 80.00, 'FRITO', TRUE);
SET @demo_bolinha = LAST_INSERT_ID();
INSERT INTO salgados (nome, descricao, preco_cento_congelado, preco_cento_processado, categoria, ativo)
VALUES ('Quibe de carne', 'Quibe com carne bovina e hortelã', 70.00, 90.00, 'FRITO', TRUE);
SET @demo_quibe = LAST_INSERT_ID();
INSERT INTO salgados (nome, descricao, preco_cento_congelado, preco_cento_processado, categoria, ativo)
VALUES ('Esfiha de carne', 'Esfiha fechada com recheio de carne bovina', 75.00, 95.00, 'ASSADO', TRUE);
SET @demo_esfiha = LAST_INSERT_ID();
INSERT INTO salgados (nome, descricao, preco_cento_congelado, preco_cento_processado, categoria, ativo)
VALUES ('Empadinha de frango', 'Massa amanteigada com recheio de frango', 80.00, 100.00, 'ASSADO', TRUE);
SET @demo_empadinha = LAST_INSERT_ID();
INSERT INTO salgados (nome, descricao, preco_cento_congelado, preco_cento_processado, categoria, ativo)
VALUES ('Risole de presunto e queijo', 'Risole empanado com presunto e queijo', 65.00, 85.00, 'FRITO', FALSE);
SET @demo_risole = LAST_INSERT_ID();
INSERT INTO salgados (nome, descricao, preco_cento_congelado, preco_cento_processado, categoria, ativo)
VALUES ('Enroladinho de salsicha', 'Massa assada com recheio de salsicha', 55.00, 75.00, 'ASSADO', FALSE);
SET @demo_enroladinho = LAST_INSERT_ID();

INSERT INTO estoque (salgado_id, quantidade) VALUES
    (@demo_coxinha, 600), (@demo_bolinha, 450), (@demo_quibe, 300),
    (@demo_esfiha, 200), (@demo_empadinha, 0), (@demo_risole, 0), (@demo_enroladinho, 0);

INSERT INTO compras (data_compra, valor_total, observacao)
VALUES (DATE_SUB(@demo_hoje, INTERVAL 7 DAY), 290.00, 'Ingredientes para a produção da semana');
SET @demo_compra = LAST_INSERT_ID();
INSERT INTO itens_compra (compra_id, nome, quantidade, valor_unitario, sub_total) VALUES
    (@demo_compra, 'Farinha de trigo 5 kg', 4, 20.00, 80.00),
    (@demo_compra, 'Peito de frango 1 kg', 10, 18.00, 180.00),
    (@demo_compra, 'Tempero caseiro 1 kg', 2, 15.00, 30.00);

INSERT INTO compras (data_compra, valor_total, observacao)
VALUES (DATE_SUB(@demo_hoje, INTERVAL 4 DAY), 280.00, 'Reposição de recheios e óleo');
SET @demo_compra = LAST_INSERT_ID();
INSERT INTO itens_compra (compra_id, nome, quantidade, valor_unitario, sub_total) VALUES
    (@demo_compra, 'Muçarela 1 kg', 5, 32.00, 160.00),
    (@demo_compra, 'Carne moída 1 kg', 3, 28.00, 84.00),
    (@demo_compra, 'Óleo de soja 900 ml', 6, 6.00, 36.00);

INSERT INTO compras (data_compra, valor_total, observacao)
VALUES (DATE_SUB(@demo_hoje, INTERVAL 1 DAY), 125.00, 'Embalagens para os próximos pedidos');
SET @demo_compra = LAST_INSERT_ID();
INSERT INTO itens_compra (compra_id, nome, quantidade, valor_unitario, sub_total) VALUES
    (@demo_compra, 'Caixa para salgados', 50, 1.50, 75.00),
    (@demo_compra, 'Saco para congelados', 100, 0.50, 50.00);

-- Cinco pedidos em andamento, com entrega entre hoje e os proximos quatro dias.
INSERT INTO pedidos (cliente_id, usuario_id, data_pedido, data_entrega, status, tipo_entrega, forma_pagamento, valor_total, frete)
VALUES (@demo_rodrigo, @demo_usuario, @demo_hoje, TIMESTAMP(@demo_hoje, '18:00:00'), 'EM_ANDAMENTO', 'RETIRADA', 'PIX', 125.00, NULL);
SET @demo_pedido = LAST_INSERT_ID();
INSERT INTO itens_pedido (pedido_id, salgado_id, quantidade, preco_unitario, sub_total, tipo_preco) VALUES
    (@demo_pedido, @demo_coxinha, 100, 0.8500, 85.00, 'PROCESSADO'),
    (@demo_pedido, @demo_bolinha, 50, 0.8000, 40.00, 'PROCESSADO');

INSERT INTO pedidos (cliente_id, usuario_id, data_pedido, data_entrega, logradouro, numero, bairro, cep, cidade, uf, status, tipo_entrega, forma_pagamento, valor_total, frete)
SELECT id, @demo_usuario, @demo_hoje, TIMESTAMP(DATE_ADD(@demo_hoje, INTERVAL 1 DAY), '15:00:00'), logradouro, numero, bairro, cep, cidade, uf, 'EM_ANDAMENTO', 'ENTREGA', 'CREDITO', 150.00, 10.00 FROM clientes WHERE id = @demo_gustavo;
SET @demo_pedido = LAST_INSERT_ID();
INSERT INTO itens_pedido (pedido_id, salgado_id, quantidade, preco_unitario, sub_total, tipo_preco) VALUES
    (@demo_pedido, @demo_quibe, 100, 0.9000, 90.00, 'PROCESSADO'),
    (@demo_pedido, @demo_empadinha, 50, 1.0000, 50.00, 'PROCESSADO');

INSERT INTO pedidos (cliente_id, usuario_id, data_pedido, data_entrega, status, tipo_entrega, forma_pagamento, valor_total, frete)
VALUES (@demo_vitoria, @demo_usuario, @demo_hoje, TIMESTAMP(DATE_ADD(@demo_hoje, INTERVAL 2 DAY), '10:00:00'), 'EM_ANDAMENTO', 'RETIRADA', 'DEBITO', 205.00, NULL);
SET @demo_pedido = LAST_INSERT_ID();
INSERT INTO itens_pedido (pedido_id, salgado_id, quantidade, preco_unitario, sub_total, tipo_preco) VALUES
    (@demo_pedido, @demo_coxinha, 200, 0.6500, 130.00, 'CONGELADO'),
    (@demo_pedido, @demo_esfiha, 100, 0.7500, 75.00, 'CONGELADO');

INSERT INTO pedidos (cliente_id, usuario_id, data_pedido, data_entrega, logradouro, numero, bairro, cep, cidade, uf, status, tipo_entrega, forma_pagamento, valor_total, frete)
SELECT id, @demo_usuario, @demo_hoje, TIMESTAMP(DATE_ADD(@demo_hoje, INTERVAL 3 DAY), '16:30:00'), logradouro, numero, bairro, cep, cidade, uf, 'EM_ANDAMENTO', 'ENTREGA', 'DINHEIRO', 187.00, 12.00 FROM clientes WHERE id = @demo_leandro;
SET @demo_pedido = LAST_INSERT_ID();
INSERT INTO itens_pedido (pedido_id, salgado_id, quantidade, preco_unitario, sub_total, tipo_preco) VALUES
    (@demo_pedido, @demo_bolinha, 100, 0.8000, 80.00, 'PROCESSADO'),
    (@demo_pedido, @demo_esfiha, 100, 0.9500, 95.00, 'PROCESSADO');

INSERT INTO pedidos (cliente_id, usuario_id, data_pedido, data_entrega, status, tipo_entrega, forma_pagamento, valor_total, frete)
VALUES (@demo_leticia, @demo_usuario, @demo_hoje, TIMESTAMP(DATE_ADD(@demo_hoje, INTERVAL 4 DAY), '11:00:00'), 'EM_ANDAMENTO', 'RETIRADA', 'TRANSFERENCIA', 150.00, NULL);
SET @demo_pedido = LAST_INSERT_ID();
INSERT INTO itens_pedido (pedido_id, salgado_id, quantidade, preco_unitario, sub_total, tipo_preco) VALUES
    (@demo_pedido, @demo_empadinha, 100, 0.8000, 80.00, 'CONGELADO'),
    (@demo_pedido, @demo_quibe, 100, 0.7000, 70.00, 'CONGELADO');

-- Quatro pedidos concluidos em dias anteriores.
INSERT INTO pedidos (cliente_id, usuario_id, data_pedido, data_entrega, status, tipo_entrega, forma_pagamento, valor_total, frete)
VALUES (@demo_raphael, @demo_usuario, DATE_SUB(@demo_hoje, INTERVAL 8 DAY), TIMESTAMP(DATE_SUB(@demo_hoje, INTERVAL 6 DAY), '14:00:00'), 'CONCLUIDO', 'RETIRADA', 'PIX', 165.00, NULL);
SET @demo_pedido = LAST_INSERT_ID();
INSERT INTO itens_pedido (pedido_id, salgado_id, quantidade, preco_unitario, sub_total, tipo_preco) VALUES
    (@demo_pedido, @demo_coxinha, 100, 0.8500, 85.00, 'PROCESSADO'),
    (@demo_pedido, @demo_bolinha, 100, 0.8000, 80.00, 'PROCESSADO');

INSERT INTO pedidos (cliente_id, usuario_id, data_pedido, data_entrega, logradouro, numero, bairro, cep, cidade, uf, status, tipo_entrega, forma_pagamento, valor_total, frete)
SELECT id, @demo_usuario, DATE_SUB(@demo_hoje, INTERVAL 6 DAY), TIMESTAMP(DATE_SUB(@demo_hoje, INTERVAL 4 DAY), '17:00:00'), logradouro, numero, bairro, cep, cidade, uf, 'CONCLUIDO', 'ENTREGA', 'DEBITO', 205.00, 10.00 FROM clientes WHERE id = @demo_fernanda;
SET @demo_pedido = LAST_INSERT_ID();
INSERT INTO itens_pedido (pedido_id, salgado_id, quantidade, preco_unitario, sub_total, tipo_preco) VALUES
    (@demo_pedido, @demo_esfiha, 100, 0.9500, 95.00, 'PROCESSADO'),
    (@demo_pedido, @demo_empadinha, 100, 1.0000, 100.00, 'PROCESSADO');

INSERT INTO pedidos (cliente_id, usuario_id, data_pedido, data_entrega, status, tipo_entrega, forma_pagamento, valor_total, frete)
VALUES (@demo_rodrigo, @demo_usuario, DATE_SUB(@demo_hoje, INTERVAL 5 DAY), TIMESTAMP(DATE_SUB(@demo_hoje, INTERVAL 3 DAY), '10:00:00'), 'CONCLUIDO', 'RETIRADA', 'DINHEIRO', 140.00, NULL);
SET @demo_pedido = LAST_INSERT_ID();
INSERT INTO itens_pedido (pedido_id, salgado_id, quantidade, preco_unitario, sub_total, tipo_preco) VALUES
    (@demo_pedido, @demo_quibe, 200, 0.7000, 140.00, 'CONGELADO');

INSERT INTO pedidos (cliente_id, usuario_id, data_pedido, data_entrega, status, tipo_entrega, forma_pagamento, valor_total, frete)
VALUES (@demo_gustavo, @demo_usuario, DATE_SUB(@demo_hoje, INTERVAL 3 DAY), TIMESTAMP(DATE_SUB(@demo_hoje, INTERVAL 1 DAY), '18:00:00'), 'CONCLUIDO', 'RETIRADA', 'CREDITO', 180.00, NULL);
SET @demo_pedido = LAST_INSERT_ID();
INSERT INTO itens_pedido (pedido_id, salgado_id, quantidade, preco_unitario, sub_total, tipo_preco) VALUES
    (@demo_pedido, @demo_coxinha, 100, 0.8500, 85.00, 'PROCESSADO'),
    (@demo_pedido, @demo_esfiha, 100, 0.9500, 95.00, 'PROCESSADO');

-- Dois pedidos cancelados, mantendo seus itens para consulta do historico.
INSERT INTO pedidos (cliente_id, usuario_id, data_pedido, data_entrega, status, tipo_entrega, forma_pagamento, valor_total, frete)
VALUES (@demo_vitoria, @demo_usuario, DATE_SUB(@demo_hoje, INTERVAL 5 DAY), TIMESTAMP(DATE_SUB(@demo_hoje, INTERVAL 2 DAY), '15:00:00'), 'CANCELADO', 'RETIRADA', 'PIX', 80.00, NULL);
SET @demo_pedido = LAST_INSERT_ID();
INSERT INTO itens_pedido (pedido_id, salgado_id, quantidade, preco_unitario, sub_total, tipo_preco) VALUES
    (@demo_pedido, @demo_bolinha, 100, 0.8000, 80.00, 'PROCESSADO');

INSERT INTO pedidos (cliente_id, usuario_id, data_pedido, data_entrega, logradouro, numero, bairro, cep, cidade, uf, status, tipo_entrega, forma_pagamento, valor_total, frete)
SELECT id, @demo_usuario, DATE_SUB(@demo_hoje, INTERVAL 4 DAY), TIMESTAMP(DATE_SUB(@demo_hoje, INTERVAL 1 DAY), '12:00:00'), logradouro, numero, bairro, cep, cidade, uf, 'CANCELADO', 'ENTREGA', 'TRANSFERENCIA', 155.00, 15.00 FROM clientes WHERE id = @demo_leandro;
SET @demo_pedido = LAST_INSERT_ID();
INSERT INTO itens_pedido (pedido_id, salgado_id, quantidade, preco_unitario, sub_total, tipo_preco) VALUES
    (@demo_pedido, @demo_coxinha, 100, 0.6500, 65.00, 'CONGELADO'),
    (@demo_pedido, @demo_esfiha, 100, 0.7500, 75.00, 'CONGELADO');
