--dia 1 cracion de tablas
CREATE TABLE student(
    id_student  SERIAL PRIMARY KEY ,
    name        VARCHAR(50),
    age         INTEGER
);

CREATE  TABLE curses(
    id_curses   SERIAL PRIMARY KEY,
    curse       VARCHAR(50),
    credits     INTEGER NOT NULL
        CHECK ( credits BETWEEN 1 AND
        10)
);

CREATE  TABLE  inscriptions(
    id_inscription  SERIAL PRIMARY KEY ,
    id_student      INTEGER,
    id_curses       INTEGER,
    FOREIGN KEY (id_student)    REFERENCES  student(id_student),
    FOREIGN KEY (id_curses)     REFERENCES  curses(id_curses)
);

CREATE  TABLE curse_configuration(
    id_curse_configuration  SERIAL PRIMARY KEY ,
    active                  BOOLEAN,
    id_curses               INTEGER,
    FOREIGN KEY (id_curses) REFERENCES  curses(id_curses)
);

CREATE  TABLE  pay_curses(
    id_pay              INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY ,
    amount              NUMERIC(10,2) NOT NULL ,
    payment_method      VARCHAR(20),
    paid                BOOLEAN DEFAULT TRUE,
    payment_date        DATE,
    create_at           TIMESTAMP DEFAULT  CURRENT_TIMESTAMP,
    description         TEXT,
    id_inscription      INTEGER NOT NULL ,
    FOREIGN KEY (id_inscription) REFERENCES inscriptions(id_inscription)

);

CREATE  TABLE temporal(
    id_tamporal INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    datos varchar(30),
    datos_2 varchar(40)
);


DROP TABLE curses;
