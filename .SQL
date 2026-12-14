-- 1. Crear una tabla de ejemplo
CREATE TABLE productos (
    id INT,
    nombre VARCHAR(50),
    categoria VARCHAR(30),
    precio DECIMAL(10, 2)
);

-- 2. Insertar algunos datos de prueba
INSERT INTO productos (id, nombre, categoria, precio) VALUES
(1, 'Notebook', 'Tecnologia', 850.00),
(2, 'Mouse Inalambrico', 'Tecnologia', 25.50),
(3, 'Silla Ergonomica', 'Oficina', 320.00),
(4, 'Teclado Mecanico', 'Tecnologia', 95.00);

-- 3. Consultar los productos de Tecnologia ordenados por precio
SELECT nombre, precio
FROM productos
WHERE categoria = 'Tecnologia'
ORDER BY precio DESC;