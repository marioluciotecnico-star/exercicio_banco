
CREATE DATABASE db_logiexpress;

USE db_logiexpress;


CREATE TABLE entregadores (
    id_entregador INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf CHAR(11) UNIQUE NOT NULL,
    veiculo VARCHAR(50) NOT NULL,
    status_entregador VARCHAR(30) NOT NULL
);

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    contato VARCHAR(20),
    localidade VARCHAR(100),
    tipo_cliente VARCHAR(50) NOT NULL
);


CREATE TABLE pedidos (
    id_entrega INT AUTO_INCREMENT PRIMARY KEY,
    valor DECIMAL(10,2) NOT NULL,
    taxa_entrega DECIMAL(10,2) NOT NULL,
    status_pedido VARCHAR(30) NOT NULL,

    id_cliente INT NOT NULL,
    id_entregador INT NOT NULL,

    CONSTRAINT fk_cliente,
        FOREIGN KEY (id_cliente),
        REFERENCES clientes(id),

    CONSTRAINT fk_entregador
        FOREIGN KEY (id_entregador)
        REFERENCES entregadores(id)
);