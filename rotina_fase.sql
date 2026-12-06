CREATE TABLE rotina (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    concluida BOOLEAN NOT NULL DEFAULT FALSE
);


INSERT INTO rotina (id, titulo, concluida)
VALUES (1, 'Estudar SQL', FALSE);

INSERT INTO rotina (titulo, concluida)
VALUES ('Estudando com o ATLAS', TRUE);

UPDATE rotina
SET concluida = TRUE
WHERE id = 1;


DELETE FROM rotina
WHERE id = 1;


INSERT INTO rotina (titulo)
VALUES ('Continuar Registrando/Estudando SQL');

UPDATE rotina
SET id = 1
WHERE id = 3;

SELECT * FROM rotina
WHERE titulo LIKE '%ATLAS%'
ORDER BY id DESC;