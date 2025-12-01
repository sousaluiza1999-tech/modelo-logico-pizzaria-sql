-- DDL - Data Definition Language
-- Cria o schema (banco de dados) e as tabelas com as chaves primárias e estrangeiras (PK/FK)

CREATE DATABASE IF NOT EXISTS pizzaria_fast_food;
USE pizzaria_fast_food;

-- ----------------------------
-- 1. ENTIDADES PRINCIPAIS
-- ----------------------------

CREATE TABLE CLIENTE (
    ID_Cliente INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Telefone VARCHAR(15),
    Endereco_Rua VARCHAR(150),
    Endereco_Numero VARCHAR(10),
    Endereco_Bairro VARCHAR(50)
);

CREATE TABLE ENTREGADOR (
    ID_Entregador INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Modal VARCHAR(50) NOT NULL, 
    Status_Disponibilidade VARCHAR(20) NOT NULL 
);

CREATE TABLE INGREDIENTE (
    ID_Ingrediente INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL UNIQUE,
    Unidade_Medida VARCHAR(10) NOT NULL, 
    Quantidade_Estoque DECIMAL(10, 3) NOT NULL DEFAULT 0.000,
    Estoque_Minimo DECIMAL(10, 3) NOT NULL
);

CREATE TABLE SABOR (
    ID_Sabor INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL UNIQUE,
    Descricao TEXT
);

-- ----------------------------
-- 2. ENTIDADE TRANSACIONAL
-- ----------------------------

CREATE TABLE PEDIDO (
    ID_Pedido INT AUTO_INCREMENT PRIMARY KEY,
    FK_ID_Cliente INT NOT NULL,
    FK_ID_Entregador INT, 
    Data_Hora_Pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    Valor_Total DECIMAL(10, 2) NOT NULL,
    Taxa_Entrega DECIMAL(5, 2) DEFAULT 0.00,
    Status_Pedido VARCHAR(30) NOT NULL, 
    
    FOREIGN KEY (FK_ID_Cliente) REFERENCES CLIENTE(ID_Cliente),
    FOREIGN KEY (FK_ID_Entregador) REFERENCES ENTREGADOR(ID_Entregador)
);

-- ----------------------------
-- 3. TABELAS DE ASSOCIAÇÃO (CHAVES COMPOSTAS)
-- ----------------------------

-- 3.1. Associação Sabor <--> Ingrediente (RECEITA)
CREATE TABLE COMPOSICAO_SABOR (
    FK_ID_Sabor INT NOT NULL,
    FK_ID_Ingrediente INT NOT NULL,
    Quantidade_Utilizada DECIMAL(10, 3) NOT NULL,
    
    PRIMARY KEY (FK_ID_Sabor, FK_ID_Ingrediente), 
    FOREIGN KEY (FK_ID_Sabor) REFERENCES SABOR(ID_Sabor),
    FOREIGN KEY (FK_ID_Ingrediente) REFERENCES INGREDIENTE(ID_Ingrediente)
);

-- 3.2. Associação Pedido <--> Item de Menu
CREATE TABLE ITENS_PEDIDO (
    FK_ID_Pedido INT NOT NULL,
    Num_Item INT NOT NULL, 
    Quantidade INT NOT NULL DEFAULT 1,
    Tipo_Item VARCHAR(20) NOT NULL, 
    Preco_Unitario DECIMAL(10, 2) NOT NULL,
    
    PRIMARY KEY (FK_ID_Pedido, Num_Item), 
    FOREIGN KEY (FK_ID_Pedido) REFERENCES PEDIDO(ID_Pedido)
);

-- 3.3. Associação Item_Pedido <--> Sabor (Pizza Meia-Meia)
CREATE TABLE ITEM_PEDIDO_SABOR (
    FK_ID_Pedido INT NOT NULL,
    FK_Num_Item INT NOT NULL,
    FK_ID_Sabor INT NOT NULL,
    Percentual DECIMAL(5, 2) NOT NULL, 
    
    PRIMARY KEY (FK_ID_Pedido, FK_Num_Item, FK_ID_Sabor), 
    FOREIGN KEY (FK_ID_Sabor) REFERENCES SABOR(ID_Sabor),
    FOREIGN KEY (FK_ID_Pedido, FK_Num_Item) REFERENCES ITENS_PEDIDO(FK_ID_Pedido, Num_Item)
);