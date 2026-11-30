
-- ============================================
-- PROJETO: BIBLIOTECA DA TURMA
-- BANCO DE DADOS: biblioteca_sql
-- ============================================

CREATE DATABASE IF NOT EXISTS biblioteca_sql;

USE biblioteca_sql;

-- Remove as tabelas caso já existam.
-- A ordem respeita os relacionamentos das FKs.

DROP TABLE IF EXISTS emprestimos;
DROP TABLE IF EXISTS livros;
DROP TABLE IF EXISTS socios;
DROP TABLE IF EXISTS autores;

-- ============================================
-- TABELA AUTORES
-- ============================================

CREATE TABLE autores (
    id_autor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    pais VARCHAR(80) NOT NULL
);

-- ============================================
-- TABELA LIVROS
-- ============================================

CREATE TABLE livros (
    id_livro INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(120) NOT NULL,
    genero VARCHAR(60),
    preco DECIMAL(10,2) NOT NULL,
    id_autor INT NOT NULL,

    FOREIGN KEY (id_autor)
        REFERENCES autores(id_autor)
);

-- ============================================
-- TABELA SOCIOS
-- ============================================

CREATE TABLE socios (
    id_socio INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cidade VARCHAR(80) NOT NULL,
    desde DATE,
    email VARCHAR(120) UNIQUE
);

-- ============================================
-- TABELA EMPRESTIMOS
-- ============================================

CREATE TABLE emprestimos (
    id_emprestimo INT AUTO_INCREMENT PRIMARY KEY,
    id_socio INT NOT NULL,
    id_livro INT NOT NULL,
    data_emprestimo DATE NOT NULL,
    data_devolucao DATE DEFAULT NULL,
    multa DECIMAL(10,2) NOT NULL DEFAULT 0.00,

    FOREIGN KEY (id_socio)
        REFERENCES socios(id_socio),

    FOREIGN KEY (id_livro)
        REFERENCES livros(id_livro)
);




-- INSERÇÃO DOS DADOS INICIAIS

-- START TRANSACTION;

-- AUTORES
INSERT INTO autores (nome, pais) VALUES
('Machado de Assis', 'Brasil'),
('Ursula Le Guin', 'Estados Unidos'),
('Octavia Butler', 'Estados Unidos');

-- LIVROS
INSERT INTO livros (titulo, genero, preco, id_autor) VALUES
('Dom Casmurro', 'Romance', 60.00, 1),
('Memorias Postumas', 'Romance', 55.00, 1),
('A Mao Esquerda das Trevas', 'Ficcao', 90.00, 2),
('O Disconforto', 'Ficcao', 80.00, 3),
('Contos', 'Contos', 45.00, 1);

-- SOCIOS
INSERT INTO socios (nome, cidade, desde, email) VALUES
('Ana', 'Salvador', '2026-01-10', 'ana@email.com'),
('Bruno', 'Sao Paulo', '2026-02-15', 'bruno@email.com'),
('Carla', 'Salvador', '2026-03-20', 'carla@email.com'),
('Diego', 'Rio de Janeiro', '2026-04-05', 'diego@email.com');

-- EMPRESTIMOS
INSERT INTO emprestimos
(id_socio, id_livro, data_emprestimo, data_devolucao, multa)
VALUES
(1, 1, '2026-11-01', '2026-11-08', 0.00),
(2, 3, '2026-11-02', '2026-11-12', 15.00),
(1, 4, '2026-11-03', NULL, 0.00),
(3, 1, '2026-11-05', '2026-11-10', 5.00),
(2, 2, '2026-11-06', NULL, 0.00);

-- COMMIT;


-- CREATE — Cadastrar dados

-- Cadastrar um novo socio
INSERT INTO socios (nome, cidade, desde, email)
VALUES (
    'Rafael',
    'Feira de Santana',
    '2026-11-10',
    'rafael@email.com'
);

-- Cadastrar um novo livro
INSERT INTO livros (titulo, genero, preco, id_autor)
VALUES (
    'Sapiens',
    'Historia',
    100.00,
    2
);


-- Consulta 1 — Listar todos os sócios:

SELECT * FROM socios;


-- Consulta 2 — Livros com preço acima de R$ 60,00:

SELECT titulo, preco
FROM livros
WHERE preco > 60.00
ORDER BY preco DESC;


-- Consulta 3 — Emprestimos com socio, livro e autor:

SELECT
    s.nome AS socio,
    l.titulo AS livro,
    e.data_emprestimo
FROM emprestimos e
INNER JOIN socios s
    ON s.id_socio = e.id_socio
INNER JOIN livros l
    ON l.id_livro = e.id_livro
WHERE s.cidade = 'Salvador';


-- UPDATE — Atualizar dados

UPDATE livros
SET preco = 85.00
WHERE id_livro = 3;


-- DELETE — Excluir dados

DELETE FROM socios
WHERE id_socio = 4;


-- INNER JOIN

SELECT
    e.id_emprestimo,
    s.nome AS socio,
    l.titulo AS livro,
    a.nome AS autor,
    e.data_emprestimo
FROM emprestimos e

INNER JOIN socios s
    ON s.id_socio = e.id_socio

INNER JOIN livros l
    ON l.id_livro = e.id_livro

INNER JOIN autores a
    ON a.id_autor = l.id_autor

ORDER BY e.id_emprestimo;


-- LEFT JOIN

-- Listar todos os socios e seus emprestimos

SELECT
    s.id_socio,
    s.nome,
    e.id_emprestimo
FROM socios s

LEFT JOIN emprestimos e
    ON e.id_socio = s.id_socio

ORDER BY s.nome;


-- Livros nunca emprestados
-- Aqui vamos utilizar LEFT JOIN junto com IS NULL.

SELECT
    l.id_livro,
    l.titulo
FROM livros l

LEFT JOIN emprestimos e
    ON e.id_livro = l.id_livro

WHERE e.id_emprestimo IS NULL;


-- RIGHT JOIN
-- O RIGHT JOIN preserva todos os registros da tabela que está à direita do comando.

SELECT
    s.nome,
    e.id_emprestimo
FROM emprestimos e

RIGHT JOIN socios s
    ON e.id_socio = s.id_socio;