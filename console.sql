CREATE TABLE date_user(
    name VARCHAR(10),
    lastname VARCHAR(10),
    age INTEGER,
    create_at TIMESTAMP DEFAULT  CURRENT_TIMESTAMP
);

/*mostrar datos de la tabla data_user*/
SELECT * FROM date_user;

/* Insertar datos en la tabla data_user*/
INSERT INTO date_user(name, lastname, age)
values ('itham','pisfil', 11);

INSERT INTO date_user(name, lastname, age)
values ('zahara','murayari', 64);

/*Mostrar solo datos deseados*/
SELECT date_user.name, date_user.lastname, create_at from date_user;


/*Busqueda de datos con filtro*/
SELECT  * FROM date_user
    WHERE  lastname != 'pisfil' AND age >= 30;

SELECT  * FROM date_user
    WHERE  lastname = 'pisfil' OR age > 18;

/*Ordenar los datos por edad, mayor o menor, cantidad etc*/
SELECT  age, name FROM date_user
    ORDER BY age DESC ;
/*Uso del AS*/
SELECT  sum(date_user.age) AS total from date_user;

SELECT  DISTINCT  date_user.lastname
    FROM  date_user
    ORDER BY lastname desc ;

/*Eliminar la tabla data_user*/
DROP TABLE date_user;