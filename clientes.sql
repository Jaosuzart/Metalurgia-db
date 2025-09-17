-- Criar e usar database
CREATE DATABASE IF NOT EXISTS metalurgia;
USE metalurgia;

-- Remover tabelas existentes se necessário
DROP TABLE IF EXISTS itens_pedido, pedidos, maquinas, clientes, pedidos_2fn, textil;

-- Criar tabela clientes
CREATE TABLE IF NOT EXISTS clientes (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nome_cliente VARCHAR(100) NOT NULL,
    email_cliente VARCHAR(100) UNIQUE
);

-- Criar tabela maquinas
CREATE TABLE IF NOT EXISTS maquinas (
    id_maquina INT PRIMARY KEY AUTO_INCREMENT,
    nome_maquina VARCHAR(50) NOT NULL
);

-- Criar tabela pedidos
CREATE TABLE IF NOT EXISTS pedidos (
    id_pedido INT PRIMARY KEY AUTO_INCREMENT,
    data_pedido DATE NOT NULL,
    id_cliente INT,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

-- Criar tabela itens_pedido
CREATE TABLE IF NOT EXISTS itens_pedido (
    id_item_pedido INT PRIMARY KEY AUTO_INCREMENT,
    id_pedido INT,
    peca_produzida VARCHAR(100) NOT NULL,
    id_maquina INT,
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido),
    FOREIGN KEY (id_maquina) REFERENCES maquinas(id_maquina)
);

-- Inserir dados
INSERT INTO clientes (nome_cliente, email_cliente) VALUES
('Construtora Alfa', 'contato@alfa.com'),
('Oficina Beta', 'compras@beta.com'),
('Garagem do Zé', 'ze@garagem.com');

INSERT INTO maquinas (nome_maquina) VALUES
('Torno CNC-1'),
('Prensa Hidráulica');

INSERT INTO pedidos (data_pedido, id_cliente) VALUES
('2025-09-20', 1),
('2025-09-21', 2),
('2025-09-22', 1);

INSERT INTO itens_pedido (id_pedido, peca_produzida, id_maquina) VALUES
(1, 'Parafuso Sextavado', 1),
(1, 'Arruela Lisa', 1),
(2, 'Chapa de Aço 2mm', 2),
(3, 'Porca Autotravante', 1);

-- Consultas e atualizações
SELECT
    p.id_pedido,
    p.data_pedido,
    c.nome_cliente,
    ip.peca_produzida,
    m.nome_maquina
FROM pedidos AS p
JOIN clientes AS c ON p.id_cliente = c.id_cliente
JOIN itens_pedido AS ip ON p.id_pedido = ip.id_pedido
JOIN maquinas AS m ON ip.id_maquina = m.id_maquina
WHERE c.nome_cliente = 'Construtora Alfa';

UPDATE clientes
SET email_cliente = 'financeiro@beta.com'
WHERE id_cliente = 2;

-- Verificações antes de deletar
SELECT 'Verificando itens_pedido antes de deletar:' AS msg;
SELECT * FROM itens_pedido WHERE id_pedido = 3;

SELECT 'Verificando pedidos antes de deletar:' AS msg;
SELECT * FROM pedidos WHERE id_pedido = 3;

-- Deletar (primeiro os itens dependentes devido à chave estrangeira)
DELETE FROM itens_pedido WHERE id_pedido = 3;

-- Se quiser deletar o pedido em si após remover os itens
DELETE FROM pedidos WHERE id_pedido = 3;