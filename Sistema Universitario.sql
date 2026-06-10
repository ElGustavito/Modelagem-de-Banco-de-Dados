CREATE DATABASE IF NOT EXISTS universidade;
USE universidade;

CREATE TABLE cursos (
    id_cursos INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    carga_horaria INT
);

CREATE TABLE alunos (
    ra INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(100) NOT NULL UNIQUE,
    data_inicio DATE,
    data_fim DATE,
    senha VARCHAR(255) NOT NULL DEFAULT '123',
    turno VARCHAR(50) DEFAULT 'Noturno',
    status ENUM('Em curso', 'Concluido', 'Trancado') DEFAULT 'Em curso'
);

CREATE TABLE professores (
    id_professor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(100) NOT NULL UNIQUE,
    data_admissao DATE,
    data_rescisao DATE,
    data_afastamento DATE,
    senha VARCHAR(255) NOT NULL DEFAULT '123',
    status ENUM('Ativo', 'Desligado', 'Afastado') DEFAULT 'Ativo',
    curso INT,
    FOREIGN KEY (curso) REFERENCES cursos(id_cursos)
);

CREATE TABLE turmas (
    id_turma INT AUTO_INCREMENT PRIMARY KEY,
    semestre INT NOT NULL,
    curso INT,
    FOREIGN KEY (curso) REFERENCES cursos(id_cursos)
);

CREATE TABLE disciplinas (
    id_disciplina INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    carga_horaria INT,
    ementa VARCHAR(500),
    curso INT,
    FOREIGN KEY (curso) REFERENCES cursos(id_cursos)
);
 
CREATE TABLE matriculas (
    id_matricula INT AUTO_INCREMENT PRIMARY KEY,
    data_matricula DATE,
    ra_aluno INT,
    id_curso INT,
    FOREIGN KEY (ra_aluno) REFERENCES alunos(ra),
    FOREIGN KEY (id_curso) REFERENCES cursos(id_cursos)
);

CREATE TABLE frequencias (
    id_frequencias INT AUTO_INCREMENT PRIMARY KEY,
    presencas INT DEFAULT 0,
    faltas INT DEFAULT 0,
    id_disciplina INT,
    ra_aluno INT,
    FOREIGN KEY (id_disciplina) REFERENCES disciplinas(id_disciplina),
    FOREIGN KEY (ra_aluno) REFERENCES alunos(ra)
);

CREATE TABLE historico (
    id_historico INT AUTO_INCREMENT PRIMARY KEY,
    nota1 FLOAT DEFAULT 0,
    nota2 FLOAT DEFAULT 0,
    nota3 FLOAT DEFAULT 0,
    id_disciplina INT,
    aluno INT,
    FOREIGN KEY (id_disciplina) REFERENCES disciplinas(id_disciplina),
    FOREIGN KEY (aluno) REFERENCES alunos(ra)
);

INSERT INTO cursos (nome, carga_horaria) VALUES
('Ciência da computação', 3200),
('Análise e desenvolvimento de sistemas', 2400),
('Segurança da informação', 2400),
('Ciência de dados', 3200),
('Engenharia de Software', 2400);

INSERT INTO turmas (semestre, curso) VALUES
(1, 1), (3, 2), (2, 3), (4, 4), (1, 5);

INSERT INTO alunos (nome, cpf, data_inicio, data_fim, status) VALUES 
('Carlos Almeida', '92469359856', '2025-08-25', NULL, 'Em curso'), 
('Adriana Carvalho', '57813744853', '2023-02-14', NULL, 'Em curso'),
('Ana Silva Santos', '12345678901', '2026-02-10', NULL, 'Em curso'),
('Bruno Oliveira Lima', '23456789012', '2026-02-10', NULL, 'Em curso'),
('Carlos Eduardo Souza', '34567890123', '2025-08-04', NULL, 'Em curso'),
('Mariana Costa Ribeiro', '45678901234', '2026-03-01', NULL, 'Em curso'),
('Ricardo Alves Pereira', '56789012345', '2026-02-10', NULL, 'Em curso'),
('Fernanda Lima Castro', '67890123456', '2021-05-19', '2025-11-20', 'Concluido'),
('Gabriel Rodrigues Melo', '78901234567', '2026-02-10', NULL, 'Em curso'),
('Juliana Mendes Fonseca', '89012345678', '2020-05-19', '2024-05-19', 'Concluido'),
('Amanda Rocha', '10293847566', '2026-01-10', '2026-07-10', 'Trancado'),
('Diego Fernandes', '56473829100', '2026-01-15', NULL, 'Em curso'),
('Beatriz Melo', '29384756102', '2026-02-02', '2026-12-18', 'Trancado'),
('Gabriel Pires', '83746291055', '2026-02-15', NULL, 'Em curso'),
('Larissa Antunes', '47382910566', '2025-03-10', '2026-03-10', 'Trancado');

INSERT INTO professores (nome, cpf, data_admissao, data_rescisao, data_afastamento, status, curso) VALUES 
('Renato Garcia Silva', '12398745611', '2021-02-15', NULL, '2026-05-19', 'Afastado', 1),
('Luciana Duarte Lima', '32165498722', '2019-08-01', '2024-07-30', NULL, 'Desligado', 2),
('Rodrigo Alves Costa', '45612378933', '2023-03-10', NULL, NULL, 'Ativo', 3),
('Vanessa Ramos Souza', '78945612344', '2018-05-22', '2025-12-19', NULL, 'Desligado', 4),
('Andre Luiz Teixeira', '15926348755', '2025-01-15', '2026-05-27', NULL, 'Desligado', 5);

INSERT INTO disciplinas (nome, carga_horaria, ementa, curso) VALUES
('Algoritmos', 70, 'Criação de algoritmos', 1),
('Programação orientada a objetos', 80, 'Programando em Java', 2),
('Criptografia', 90, 'Criptografia de dados', 3),
('Banco de dados', 80, 'Banco de dados não relacional', 4),
('Engenharia de requisitos', 60, 'Levantamento de requisitos', 5);
        
INSERT INTO matriculas (data_matricula, ra_aluno, id_curso) VALUES
('2025-07-25', 1, 1), ('2023-01-15', 2, 3), ('2026-01-14', 3, 4),
('2026-01-14', 4, 5), ('2025-07-25', 5, 1), ('2026-02-02', 6, 2),
('2026-01-20', 7, 2), ('2021-04-10', 8, 2), ('2026-01-14', 9, 1),
('2020-04-01', 10, 3);

INSERT INTO frequencias (presencas, faltas, id_disciplina, ra_aluno) VALUES
(30, 5, 1, 1), (25, 10, 3, 2), (24, 11, 4, 3),
(33, 2, 5, 4), (21, 14, 1, 5), (16, 19, 2, 6);

INSERT INTO historico (nota1, nota2, nota3, id_disciplina, aluno) VALUES
(7.5, 8.0, 7.0, 1, 1), (6.0, 5.5, 6.5, 3, 2), (9.0, 9.5, 8.5, 4, 3),
(4.5, 6.0, 5.5, 5, 4), (8.2, 7.8, 8.0, 1, 5), (10.0, 9.0, 9.5, 2, 6);

DELIMITER $$

CREATE FUNCTION calcular_media(n1 FLOAT, n2 FLOAT, n3 FLOAT)
RETURNS FLOAT
DETERMINISTIC
BEGIN
    DECLARE media FLOAT;
    SET media = (n1 + n2 + n3) / 3;
    RETURN media;
END $$

CREATE TRIGGER atualizar_status
BEFORE UPDATE ON professores
FOR EACH ROW 
BEGIN
    IF NEW.data_rescisao IS NOT NULL AND OLD.data_rescisao IS NULL THEN
        SET NEW.status = 'Desligado';
    ELSEIF NEW.data_afastamento IS NOT NULL AND OLD.data_afastamento IS NULL THEN
        SET NEW.status = 'Afastado';
    END IF;
END $$

CREATE PROCEDURE EfetivarMatricula(
    IN p_ra_aluno INT, 
    IN p_id_curso INT, 
    IN p_id_disciplina INT
)
BEGIN
    INSERT INTO matriculas (data_matricula, ra_aluno, id_curso) 
    VALUES (CURDATE(), p_ra_aluno, p_id_curso);
    
    INSERT INTO historico (nota1, nota2, nota3, id_disciplina, aluno) 
    VALUES (0, 0, 0, p_id_disciplina, p_ra_aluno);
END $$

DELIMITER ;

SELECT nome, data_inicio FROM alunos WHERE status = 'Trancado';
SELECT nome, cpf FROM professores ORDER BY nome ASC;
SELECT a.nome AS Aluno, c.nome AS Curso 
FROM alunos a
INNER JOIN matriculas m ON a.ra = m.ra_aluno
INNER JOIN cursos c ON m.id_curso = c.id_cursos;
SELECT c.nome AS Curso, COUNT(m.id_matricula) AS Total_Alunos
FROM cursos c
LEFT JOIN matriculas m ON c.id_cursos = m.id_curso
GROUP BY c.id_cursos;

SELECT c.nome AS Curso, COUNT(m.id_matricula) AS Total_Alunos
FROM cursos c
INNER JOIN matriculas m ON c.id_cursos = m.id_curso
GROUP BY c.id_cursos
HAVING COUNT(m.id_matricula) >= 2;

SELECT nome FROM alunos 
WHERE ra IN (SELECT ra_aluno FROM matriculas WHERE id_curso = 1);

SELECT a.nome, d.nome AS Disciplina, calcular_media(h.nota1, h.nota2, h.nota3) AS Media_Final
FROM historico h
INNER JOIN alunos a ON h.aluno = a.ra
INNER JOIN disciplinas d ON h.id_disciplina = d.id_disciplina;

SELECT a.nome, SUM(f.faltas) as Total_Faltas
FROM frequencias f
INNER JOIN alunos a ON f.ra_aluno = a.ra
GROUP BY a.nome;

SELECT a.nome AS Aluno, d.nome AS Disciplina, f.presencas, f.faltas
FROM frequencias f
JOIN alunos a ON f.ra_aluno = a.ra
JOIN disciplinas d ON f.id_disciplina = d.id_disciplina;

SELECT nome, carga_horaria 
FROM disciplinas 
WHERE nome LIKE '%dados%' OR carga_horaria > 70;