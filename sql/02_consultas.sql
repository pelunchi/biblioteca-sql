-- 1. Libros prestados actualmente y por quién
SELECT l.titulo, u.nombre AS usuario, p.fecha_prestamo
FROM prestamo p
JOIN libro l ON p.id_libro = l.id_libro
JOIN usuario u ON p.id_usuario = u.id_usuario
WHERE p.fecha_devolucion IS NULL;

-- 2. Usuarios con más de 3 préstamos en total
SELECT u.nombre, COUNT(*) AS total_prestamos
FROM prestamo p
JOIN usuario u ON p.id_usuario = u.id_usuario
GROUP BY u.nombre
HAVING COUNT(*) > 3
ORDER BY total_prestamos DESC;

-- 3. Libros que nunca han sido prestados
SELECT l.titulo
FROM libro l
LEFT JOIN prestamo p ON l.id_libro = p.id_libro
WHERE p.id_prestamo IS NULL;

-- 4. Top 5 autores con más libros prestados
SELECT a.nombre, COUNT(p.id_prestamo) AS veces_prestado
FROM prestamo p
JOIN libro l ON p.id_libro = l.id_libro
JOIN autor a ON l.id_autor = a.id_autor
GROUP BY a.nombre
ORDER BY veces_prestado DESC
LIMIT 5;


EXPLAIN ANALYZE
SELECT * FROM prestamo WHERE fecha_prestamo > '2024-01-01';


CREATE INDEX idx_prestamo_fecha ON prestamo(fecha_prestamo);


CREATE OR REPLACE FUNCTION marcar_libro_no_disponible()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE libro SET disponible = FALSE WHERE id_libro = NEW.id_libro;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_prestamo_insert
AFTER INSERT ON prestamo
FOR EACH ROW
EXECUTE FUNCTION marcar_libro_no_disponible();