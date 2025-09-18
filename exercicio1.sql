DROP DATABASE academico;

CREATE DATABASE academico;

USE academico;

CREATE TABLE alunos (
    id INT,
    nome VARCHAR(100)
);

ALTER TABLE alunos
ADD COLUMN cpf VARCHAR(14),
ADD COLUMN telefone VARCHAR(14),
ADD COLUMN teste INT;

ALTER TABLE alunos
CHANGE COLUMN teste nascimento DATE;

ALTER TABLE alunos
DROP COLUMN telefone;

ALTER TABLE alunos
MODIFY nome VARCHAR(100) NOT NULL;



ALTER TABLE alunos
ADD PRIMARY KEY (id);

ALTER TABLE alunos
MODIFY id INT AUTO_INCREMENT;

ALTER TABLE alunos
ADD UNIQUE (cpf);


CREATE TABLE cursos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(120),
    carga_horaria INT
);

ALTER TABLE cursos
ADD COLUMN area VARCHAR(50),
MODIFY carga_horaria SMALLINT;


CREATE TABLE disciplinas (
    id INT,
    nome VARCHAR(100),
    carga_horaria INT
);

INSERT INTO alunos (nome, cpf, nascimento) VALUES
('Ana Souza', '111.111.111-11', '2000-05-12'),
('Bruno Lima', '222.222.222-22', '1999-08-23'),
('Carlos Mendes', '333.333.333-33', '2001-01-15'),
('Daniela Silva', '444.444.444-44', '1998-10-30'),
('Eduardo Santos', '555.555.555-55', '2002-03-20'),
('Fernanda Costa', '666.666.666-66', '2000-07-08');


INSERT INTO cursos (nome, carga_horaria, area) VALUES
('Programação em Python', 80, 'Programação'),
('Banco de Dados Relacional', 60, 'Banco de Dados'),
('Redes de Computadores', 40, 'Redes'),
('Engenharia de Software', 90, 'Engenharia'),
('Inteligência Artificial', 120, 'IA');

SELECT * FROM alunos ORDER BY nome ASC;

SELECT * FROM cursos WHERE carga_horaria >= 60 ORDER BY carga_horaria DESC;

SELECT * FROM alunos WHERE nome LIKE '%a%';

CREATE TABLE matriculas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    aluno_id INT,
    curso_id INT,
    data_matricula DATE,
    FOREIGN KEY (aluno_id) REFERENCES alunos(id),  
    FOREIGN KEY (curso_id) REFERENCES cursos(id) );