CREATE DATABASE adega

DROP DATABASE IF EXISTS adega;
DROP TABLE IF EXISTS bebidas;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS pedidos;


USE adega;

CREATE TABLE bebidas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    tamanho VARCHAR(20) NOT NULL,
    price DECIMAL(10, 2) NOT NULL
);


CREATE TABLE clientes (
id INT PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR(100) NOT NULL,
mesa VARCHAR(100) NOT NULL
);


CREATE TABLE pedidos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT,
    id_bebida INT,
    quantidade INT NOT NULL,
    data_pedido DATE NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id),
    FOREIGN KEY (id_bebida) REFERENCES bebidas(id)
);

INSERT INTO bebidas (nome, tipo, tamanho, price) VALUES
('Coca-Cola Ks', ' Zero', '1L', 5.00),
('Coca-Cola Ks', ' Normal', '1L', 5.00),
('Pepsi Lata', 'Zero', '1L', 4.50),
('Suco', 'Laranja', '700ml', 7.00),
('Vinho', 'Pergola', '1,5L', 45.00),
('Agua', 'Indaia', '500ml', 2.00);


INSERT INTO clientes (nome, mesa) VALUES
('Wagner', 'Mesa 1'),
('Ruan', 'Mesa 2'),
('Kayo', 'Mesa 3'),
('Fernanda', 'Mesa 4'),
('Felipe', 'Mesa 5'),
('Neto', 'Mesa 6'),
('Gabriel', 'Mesa 7');


