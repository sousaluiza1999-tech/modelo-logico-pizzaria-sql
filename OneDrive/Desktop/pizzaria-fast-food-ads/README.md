# 🍕 Projeto de Banco de Dados: Pizzaria Fast Food (Modelo 3FN)

Este repositório contém a implementação completa do **Modelo Lógico** de um sistema de pedidos e estoque para uma Pizzaria Fast Food, focado na **Terceira Forma Normal (3FN)** e na integridade referencial.

---

## ⚙️ Estrutura do Projeto e Tecnologias

* **SGBD:** MySQL 8.0+
* **Cliente/IDE:** MySQL Workbench
* **Linguagens:** SQL (DDL e DML)

A estrutura do código segue a ordem de execução para garantir a integridade:

-   `01_ddl_create_schema.sql`: Criação das tabelas e chaves (PK/FK).
-   `02_dml_insert_data.sql`: Povoamento das tabelas com dados de teste.
-   `03_dml_update_delete.sql`: Comandos para testes de manutenção e integridade.
-   `04_dml_select_queries.sql`: Consultas complexas para avaliação do modelo.

---

## 🚀 Guia de Execução no MySQL Workbench

Siga a ordem numérica dos arquivos para iniciar o banco de dados:

1.  **Criação da Estrutura (DDL):** Execute o conteúdo do arquivo **`01_ddl_create_schema.sql`** para criar o schema `pizzaria_fast_food` e todas as tabelas.
2.  **Carga de Dados (DML):** Execute o conteúdo do arquivo **`02_dml_insert_data.sql`**. Isso preenche as tabelas (clientes, sabores, pedidos) para os testes.
3.  **Validação:** Execute **`04_dml_select_queries.sql`** para ver o resultado das consultas e **`03_dml_update_delete.sql`** para testar as regras de integridade (FKs).