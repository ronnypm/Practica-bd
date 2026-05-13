
SELECT student.* FROM student;
SELECT * FROM curses;

--1. Seleccionar todos los nombres de los estudiantes.
SELECT name FROM student;

--2. Seleccionar cursos que tengan más de 3 créditos.

SELECT curse , credits
FROM curses
WHERE credits > 3;

--3. Usar DISTINCT para obtener los nombres únicos de los estudiantes inscritos.

SELECT DISTINCT name
FROM student;

--4 Filtrar estudiantes cuyo nombre empiece con la letra 'A' usando LIKE.

SELECT  student.name, student.age, student.email
FROM student
WHERE student.name LIKE 'h%';

--5 Buscar estudiantes que tengan entre 18 y 25 años usando BETWEEN.

SELECT id_student ,student.name, student.email, student.age FROM  student
WHERE age  BETWEEN 18 and 25;

--6 Ordenar los cursos por créditos de forma descendente (ORDER BY DESC).

SELECT  curses.curse, curses.credits
FROM curses
ORDER BY curses.credits DESC;

--7 Limitar una consulta a los primeros 3 resultados usando LIMIT

SELECT * FROM  student
ORDER BY id_student
LIMIT 3;

--8 Usar OFFSET para saltar los primeros 2 registros(paginacion basica)

SELECT * FROM student
ORDER BY id_student
OFFSET 1;

-- Obtener estudiantes que tengan email o que su id sea menos a 10.

SELECT * FROM student
WHERE id_student < 5
OR email IS NULL;

-- Contar cuántos estudiantes hay en total usando COUNT(*).

SELECT age, count(*)
    AS STUDIANTES_MISMA_EDAD
FROM student
GROUP BY age;





