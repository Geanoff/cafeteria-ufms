CREATE DATABASE cafeteria;
USE cafeteria;

-- Tabela de produtos
CREATE TABLE produtos (
    produto_id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL
);

-- Tabela de pedidos
CREATE TABLE pedidos (
    pedido_id INT PRIMARY KEY AUTO_INCREMENT,
    produto_id INT NOT NULL,
    quantidade INT NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    data_pedido DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (produto_id) REFERENCES produtos(produto_id)
);

-- Inserindo produtos
INSERT INTO produtos (nome, preco, estoque) VALUES
('Cappuccino', 12.50, 100),
('Espresso', 8.00, 30),
('Café Gelado', 6.00, 15);

-- Inserindo pedidos
INSERT INTO pedidos (produto_id, quantidade, total) VALUES
(1, 2, 25.00),
(3, 1, 6.00),
(2, 3, 24.00);