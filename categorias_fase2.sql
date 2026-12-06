/*
ALTER TABLE rotina
ADD COLUMN categoria_id INTEGER

ALTER TABLE rotina
ADD CONSTRAINT fk_rotina_categoria
FOREIGN KEY (categoria_id)
REFERENCES categorias(id);

INSERT INTO categorias (nome)
VALUES ('TRABALHO'), ('ESTUDOS');


INSERT INTO rotina (titulo, concluida, categoria_id)
VALUES ('Preparar relatórios', true , 1), ('Estudar SQL', false, 2), ('Estudar com o ATLAS', true, 2);

--- SELECT USANDO GROUP BY
SELECT
    categorias.nome,
    COUNT(rotina.id) AS total_rotinas
FROM
    rotina
JOIN categorias
    ON rotina.categoria_id = categorias.id
GROUP BY categorias.nome;
*/

SELECT
    rotina.titulo, 
    categorias.nome
FROM
    rotina
JOIN categorias
    ON rotina.categoria_id = categorias.id;










