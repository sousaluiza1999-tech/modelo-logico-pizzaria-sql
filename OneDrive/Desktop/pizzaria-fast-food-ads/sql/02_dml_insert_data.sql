-- DML - INSERT INTO (Povoamento dos Dados)
USE pizzaria_fast_food;

-- Inserção de Dados Base
INSERT INTO CLIENTE (Nome, Email, Telefone, Endereco_Rua, Endereco_Numero) VALUES
('Ana Silva', 'ana.silva@email.com', '11987654321', 'Rua das Flores', '100'),
('Bruno Costa', 'bruno.c@email.com', '11999991111', 'Avenida Principal', '50A'),
('Carlos Pereira', 'carlos.p@email.com', '11988882222', 'Rua B', '15');

INSERT INTO ENTREGADOR (Nome, Modal, Status_Disponibilidade) VALUES
('João Santos', 'Moto', 'Disponível'),
('Maria Oliveira', 'Bicicleta', 'Em Entrega'),
('Pedro Almeida', 'Carro', 'Disponível');

INSERT INTO INGREDIENTE (Nome, Unidade_Medida, Quantidade_Estoque, Estoque_Minimo) VALUES
('Massa de Pizza Média', 'UN', 50.000, 10.000),
('Queijo Mozzarella', 'KG', 20.000, 5.000),
('Calabresa Fatiada', 'KG', 15.000, 3.000),
('Molho de Tomate', 'LT', 30.000, 7.000),
('Frango Desfiado', 'KG', 10.000, 2.000);

INSERT INTO SABOR (ID_Sabor, Nome, Descricao) VALUES
(1, 'Mussarela', 'Queijo mozzarella e orégano.'),
(2, 'Calabresa', 'Calabresa fatiada e cebola.'),
(3, 'Frango com Catupiry', 'Frango desfiado e queijo catupiry original.'),
(4, 'Marguerita', 'Queijo, rodelas de tomate, manjericão e azeite.');

-- Composição de Sabores (Receitas) - Exemplo simples
INSERT INTO COMPOSICAO_SABOR (FK_ID_Sabor, FK_ID_Ingrediente, Quantidade_Utilizada) VALUES
-- Mussarela (ID 1)
(1, 1, 1.000), -- 1 Massa
(1, 2, 0.300), -- 0.3kg Queijo
(1, 4, 0.200), -- 0.2L Molho
-- Calabresa (ID 2)
(2, 3, 0.250), -- 0.25kg Calabresa
(2, 4, 0.200); -- 0.2L Molho

-- Inserção de Pedido Transacional (Exemplo de Meia-Meia)
INSERT INTO PEDIDO (FK_ID_Cliente, FK_ID_Entregador, Valor_Total, Status_Pedido) VALUES
(1, 1, 65.00, 'Em Preparo'), -- Pedido 1: Cliente Ana, Entregador João
(2, NULL, 40.00, 'Recebido');  -- Pedido 2: Cliente Bruno, Sem Entregador (Aguardando)

-- ITENS DO PEDIDO 1 (Pizza Meia-Meia)
INSERT INTO ITENS_PEDIDO (FK_ID_Pedido, Num_Item, Quantidade, Tipo_Item, Preco_Unitario) VALUES
(1, 1, 1, 'Pizza Media', 55.00), -- Item 1: Pizza
(1, 2, 2, 'Refrigerante 1L', 5.00); -- Item 2: Refrigerantes

-- SABORES DO ITEM 1 (50% Mussarela, 50% Calabresa)
INSERT INTO ITEM_PEDIDO_SABOR (FK_ID_Pedido, FK_Num_Item, FK_ID_Sabor, Percentual) VALUES
(1, 1, 1, 50.00), -- 50% Mussarela
(1, 1, 2, 50.00); -- 50% Calabresa