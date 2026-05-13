-- dia 2
SELECT * FROM student;
SELECT * FROM curses;
SELECT * FROM  inscriptions;
INSERT  INTO student(NAME, AGE, email)
-- Inserter 5 studiousness en la tabla studiousness.
VALUES ('ronny',29,'ronny_pm@hotmail.com');

--Eliminar un registro de la tabla
DELETE FROM student
WHERE id_student = 7;

-- Insertar 3 cursos con diferentes créditos.
INSERT INTO curses(CURSE, CREDITS)
VALUES ('redes convergentes', 5);

--Insertar estudiantes y cursos a la tabla inscription
INSERT into  inscriptions(id_student, id_curses)
values (1,1);

INSERT INTO inscriptions(ID_STUDENT, ID_CURSES)
VALUES (3,1);

INSERT INTO inscriptions(ID_STUDENT, ID_CURSES)
VALUES (2,1),(2,3);

INSERT INTO inscriptions(ID_STUDENT, ID_CURSES)
VALUES (5,2);

-- Actualizar el email de un estudiante específico por su id.
UPDATE student SET email= 'eroz@gmail.com' where id_student=3;

-- Incrementar en 1 los créditos de todos los cursos usando UPDATE.
UPDATE curses
SET credits = credits - 1
where  id_curses = 3;

UPDATE curses
    SET credits = credits - 2
WHERE id_curses =

--Elimina un estudiante de la tabla incriptiosn
DELETE  FROM  inscriptions
WHERE id_inscription =6;

--Muestar a los estudiantes  por el id en ascende
SELECT  student.name, student.email FROM student
ORDER BY id_student;

--Mostrar estudiantes que no estan escritos en ningun curso
SELECT * FROM  student
WHERE id_student NOT IN (
    SELECT id_student FROM inscriptions
    );
--Otra forma de hacerlo
SELECT student.*
       FROM student
LEFT JOIN inscriptions
ON student.id_student = inscriptions.id_student
WHERE inscriptions.id_student IS NULL;
--------------------------------------------------------------------
--Uso de truncate en una tabla ficticia

INSERT INTO temporal(DATOS, DATOS_2)
VALUES ('arroz', 'azucar');

SELECT * FROM temporal;

TRUNCATE  TABLE temporal;

DROP  TABLE temporal;
------------------------------------
--Uso del "Upsert" (INSERT ON CONFLICT)
INSERT INTO student(id_student,NAME, EMAIL, AGE) -- esto no da error ya que ya existe el id
VALUES (1,'ronny','ronny_pm@hotmail.com',29);

INSERT INTO student(id_student,NAME, EMAIL, AGE)
VALUES (3,'eroz','eroz@gmail.com',23)
ON CONFLICT (id_student)
DO UPDATE
SET
    age = 35,
    email = 'eroz_ca@gmail.com';


SELECT student.* FROM student
ORDER BY id_student;
-----------------------------

--INNER JOIN
SELECT student.name, curses.curse
FROM inscriptions
JOIN student
ON inscriptions.id_student = student.id_student
JOIN curses
    ON inscriptions.id_curses = curses.id_curses;


