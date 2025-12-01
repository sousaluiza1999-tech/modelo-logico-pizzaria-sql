-- DML - SELECT (Consultas de Negócio e Avaliação)
USE pizzaria_fast_food;

-- 1. SELECT com JOINs Múltiplos: Detalhar a Pizza Meia-Meia do Pedido 1
-- Mostra qual cliente pediu, qual item, quais sabores e o percentual de cada sabor.
SELECT 
    C.Nome AS Cliente, 
    P.ID_Pedido,
    IP.Num_Item,
    S.Nome AS Sabor,
    IPS.Percentual
FROM CLIENTE C
JOIN PEDIDO P ON C.ID_Cliente = P.FK_ID_Cliente
JOIN ITENS_PEDIDO IP ON P.ID_Pedido = IP.FK_ID_Pedido
JOIN ITEM_PEDIDO_SABOR IPS ON IP.FK_ID_Pedido = IPS.FK_ID_Pedido AND IP.Num_Item = IPS.FK_Num_Item
JOIN SABOR S ON IPS.FK_ID_Sabor = S.ID_Sabor
WHERE 
    P.ID_Pedido = 1 AND IP.Tipo_Item = 'Pizza Media';

-- 2. SELECT com JOIN e GROUP BY: Calcular o Estoque de Molho de Tomate necessário (Análise de Consumo)
-- Soma a quantidade utilizada de um ingrediente em todas as receitas
SELECT 
    I.Nome AS Ingrediente,
    SUM(CS.Quantidade_Utilizada) AS Consumo_Total_Receitas,
    I.Unidade_Medida
FROM INGREDIENTE I
JOIN COMPOSICAO_SABOR CS ON I.ID_Ingrediente = CS.FK_ID_Ingrediente
WHERE 
    I.Nome = 'Molho de Tomate'
GROUP BY 
    I.Nome, I.Unidade_Medida;

-- 3. SELECT com WHERE e ORDER BY: Listar Entregadores Disponíveis e seu Modal (Logística)
SELECT 
    Nome, 
    Modal
FROM ENTREGADOR
WHERE 
    Status_Disponibilidade = 'Disponível'
ORDER BY 
    Modal DESC;

-- 4. SELECT com JOIN e Agregação: Listar o Cliente que mais gastou (Análise Gerencial)
SELECT 
    C.Nome AS Cliente, 
    C.Telefone,
    SUM(P.Valor_Total) AS Total_Gasto
FROM CLIENTE C
JOIN PEDIDO P ON C.ID_Cliente = P.FK_ID_Cliente
GROUP BY 
    C.ID_Cliente, C.Nome, C.Telefone
ORDER BY 
    Total_Gasto DESC
LIMIT 1;