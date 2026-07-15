CREATE TABLE autor (
    id_autor SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    nacionalidad VARCHAR(50)
);

CREATE TABLE libro (
    id_libro SERIAL PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    id_autor INT REFERENCES autor(id_autor),
    anio_publicacion INT CHECK (anio_publicacion > 1400),
    disponible BOOLEAN DEFAULT TRUE
);

CREATE TABLE categoria (
    id_categoria SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

CREATE TABLE libro_categoria (
    id_libro INT REFERENCES libro(id_libro),
    id_categoria INT REFERENCES categoria(id_categoria),
    PRIMARY KEY (id_libro, id_categoria)
);

CREATE TABLE usuario (
    id_usuario SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE prestamo (
    id_prestamo SERIAL PRIMARY KEY,
    id_libro INT REFERENCES libro(id_libro),
    id_usuario INT REFERENCES usuario(id_usuario),
    fecha_prestamo DATE NOT NULL DEFAULT CURRENT_DATE,
    fecha_devolucion DATE,
    CHECK (fecha_devolucion IS NULL OR fecha_devolucion >= fecha_prestamo)
);