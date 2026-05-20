--Dia 4 Join

--1 Realizar un INNER JOIN para ver qué estudiante está en qué curso.
SELECT  s.id_student,s.name AS Estudiante, c.curse AS Curso
FROM inscriptions AS i
JOIN student AS s
ON i.id_student =  s.id_student
JOIN curses AS c
    ON i.id_curses = c.id_curses;

--2 Usar LEFT JOIN para listar todos los estudiantes, incluso los que no están inscritos en nada.
SELECT s.name AS estudiante, i.id_inscription AS id_inscripcion
    FROM student AS s
LEFT JOIN inscriptions AS i
    ON s.id_student = i.id_student;

--Mostrar los usuarios que no tienes coincidencia
SELECT s.name AS estudiante, i.id_inscription AS id_inscripcion
    FROM student AS s
LEFT JOIN inscriptions AS i
    ON s.id_student = i.id_student
WHERE  i.id_curses IS NULL;

--RIGHT JOIN

SELECT s.name AS estudiante , i.id_inscription AS id_inscripciones
    FROM student AS s
RIGHT JOIN inscriptions AS i
    ON s.id_student = i.id_student;

--3 Filtrar grupos usando HAVING: Mostrar solo estudiantes con más de 10 créditos totales.



SELECT s.name AS estudiantes ,SUM(c.credits) AS creditos
FROM inscriptions AS i
JOIN student AS s
ON S.id_student = i.id_student
JOIN curses AS c
    ON i.id_curses = c.id_curses
GROUP BY  s.name
HAVING sum(c.credits) > 10;

SELECT i.id_curses, COUNT(*) AS TOTAL
FROM inscriptions AS i
GROUP BY i.id_curses
HAVING count(*) > 1;



SELECT id_student, COUNT(*) AS total
FROM inscriptions
GROUP BY id_student
HAVING COUNT(*) > 1;



--4 Usar MIN y MAX para encontrar el curso con menos y más créditos.


select * from student;
select * from curses;
select * from inscriptions;


SELECT C.curse AS curso, c.credits  AS curso_mayor_credito
FROM curses AS c
WHERE c.credits = (
    SELECT MAX(credits)
    FROM curses
    );


SELECT C.curse AS curso, c.credits  AS curso_menor_credito
FROM curses AS c
WHERE c.credits = (
    SELECT MIN(credits)
    FROM curses
    );

-- 5 Realizar un JOIN entre 3 tablas (Estudiantes -> Inscripciones -> Cursos).


SELECT student.name,
       inscriptions.id_inscription
FROM student
JOIN inscriptions
ON student.id_student = inscriptions.id_student;


--6 Usar la función COALESCE para mostrar "Sin Email" en lugar de NULL.
SELECT * FROM student;

SELECT
    s.name AS estudiante,
    COALESCE( s.email, 'Sin Email') AS contacto
FROM student AS s;

--7 Crear una Vista (VIEW) que resuma las inscripciones por curso.

SELECT * FROM inscriptions;

CREATE  VIEW  view_student_course AS
    SELECT
        s.name AS estudiantes,
        c.curse AS curso
    FROM inscriptions AS i
    JOIN student AS s
        ON i.id_student =  s.id_student
    JOIN  curses AS c
        ON i.id_curses = c.id_curses;

SELECT * FROM view_student_course;

DROP VIEW view_student_course;







