-- DML - UPDATE E DELETE (Testes de Integridade e Manutenção)
USE pizzaria_fast_food;

-- ----------------------------
-- COMANDOS UPDATE (3 MÍNIMOS)
-- ----------------------------

-- 1. UPDATE (Fluxo de Trabalho): Atribuir um entregador ao Pedido 2
UPDATE PEDIDO
SET 
    FK_ID_Entregador = 3, -- Pedro Almeida (ID 3)
    Status_Pedido = 'Em Rota de Entrega'
WHERE 
    ID_Pedido = 2 AND Status_Pedido = 'Recebido';

-- 2. UPDATE (Manutenção de Estoque): Reposição de Molho de Tomate
UPDATE INGREDIENTE
SET 
    Quantidade_Estoque = Quantidade_Estoque + 5.000 -- Adiciona 5 litros
WHERE 
    Nome = 'Molho de Tomate';

-- 3. UPDATE (Manutenção Cadastral): Atualizar e-mail de um cliente
UPDATE CLIENTE
SET 
    Email = 'ana.silva.novo@email.com'
WHERE 
    ID_Cliente = 1;


-- ----------------------------
-- COMANDOS DELETE (3 MÍNIMOS)
-- ----------------------------

-- 1. DELETE (Manutenção de Receita): Remover a Composição Calabresa (ID 2)
DELETE FROM COMPOSICAO_SABOR
WHERE 
    FK_ID_Sabor = 2 AND FK_ID_Ingrediente = 3; -- Remove a associação Calabresa-Calabresa Fatiada

-- 2. DELETE (Cancelamento de Item): Cancelar um item de pedido (os refrigerantes do Pedido 1)
DELETE FROM ITENS_PEDIDO
WHERE 
    FK_ID_Pedido = 1 AND Num_Item = 2 AND Tipo_Item = 'Refrigerante 1L';

-- 3. DELETE (Teste de Bloqueio de FK): Tentar remover um cliente que tem pedidos (ID 1)
-- Este comando deve falhar com um erro (1451) porque há uma Chave Estrangeira em PEDIDO, provando a integridade.
DELETE FROM CLIENTE
WHERE 
    ID_Cliente = 1 AND Nome = 'Ana Silva';