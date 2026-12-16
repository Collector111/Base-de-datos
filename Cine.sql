DROP DATABASE IF EXISTS bae_cineclub;
CREATE DATABASE IF NOT EXISTS bae_cineclub
CHARACTER SET utf8mb4
COLLATE utf8mb4_0900_as_cs;
USE bae_cineclub;

CREATE TABLE sala(
    id_sala INT,
    nombre VARCHAR(60),
    aforo INT NOT NULL CHECK(aforo >= 8 AND aforo <= 100),
    accesible BOOLEAN,
    PRIMARY KEY(id_sala),
    CONSTRAINT sala_nombre UNIQUE(nombre)
) ENGINE = InnoDB;

CREATE TABLE socio(
    id_socio INT,
    carnet VARCHAR(9) NOT NULL UNIQUE,
    nombre VARCHAR(30) NOT NULL,
    email VARCHAR(60),
    telefono VARCHAR(15),
    fecha_alta DATE NOT NULL CHECK(fecha_alta > '2020-01-01'),
    PRIMARY KEY(id_socio)
) ENGINE = InnoDB;

CREATE TABLE proyeccion(
    id_proyeccion INT NOT NULL,
    id_sala INT NOT NULL,
    titulo VARCHAR(50) NOT NULL,
    duracion INT NOT NULL CHECK(duracion BETWEEN 10 AND 300),  -- minutos
    precio DECIMAL(4,2) NOT NULL CHECK(precio BETWEEN 2 AND 25),
    inicio TIME NOT NULL,
    genero VARCHAR(20) NOT NULL
        CHECK(genero IN ('ficción', 'documental', 'animación')),
    PRIMARY KEY(id_proyeccion),
    CONSTRAINT fk_sala_proyeccion FOREIGN KEY(id_sala) REFERENCES sala(id_sala)
) ENGINE = InnoDB ;

CREATE TABLE reserva(
    id_reserva INT,
    id_socio INT NOT NULL,
    id_proyeccion INT NOT NULL,
    fecha_reserva DATE NOT NULL DEFAULT(current_date),
    valoracion DECIMAL(4,2) CHECK(valoracion BETWEEN 0 AND 10),
    pagada BOOLEAN,
    PRIMARY KEY(id_reserva),
    CONSTRAINT fk_socio_reserva FOREIGN KEY(id_socio) REFERENCES socio(id_socio),
    CONSTRAINT fk_proyeccion_reserva FOREIGN KEY(id_proyeccion) REFERENCES proyeccion(id_proyeccion)
) ENGINE = InnoDB;

INSERT INTO sala(id_sala,nombre,aforo,accesible)
VALUES(1,'PACO_FIESTAS',50,TRUE);
INSERT INTO sala(id_sala,nombre,aforo,accesible)
VALUES(2,'PEPITO_FIESTAS',70,FALSE);
INSERT INTO socio(id_socio,carnet,nombre,email,telefono,fecha_alta)
VALUES(1,'42266555F','Aitor','aimt@gmail.com','555444333','2026-12-15');
INSERT INTO socio(id_socio,carnet,nombre,email,telefono,fecha_alta)
VALUES(2,'69944333A','Fernando','fernandito04@gmail.com','555555666','2025-11-24');
INSERT INTO socio(id_socio,carnet,nombre,email,telefono,fecha_alta)
VALUES(3,'74422888J','Marie','uranio64@gmail.com','444444444','2022-12-12');
INSERT INTO socio(id_socio,carnet,nombre,email,telefono,fecha_alta)
VALUES(4,'58833444M','Stephen','agujeronegro01@gmail.com','555555555','2022-12-20');
INSERT INTO proyeccion(id_proyeccion,titulo,duracion,precio,inicio,genero)
VALUES(1,'One piece: film red',150,10,'14:00:00','animación');
INSERT INTO proyeccion(id_proyeccion,titulo,duracion,precio,inicio,genero)
VALUES(2,'La Fnaf pelicula',140,20,'15:00:00','ficcion')


