USE Ventas_Tech_DB;

-- ==========================================
-- CONSULTA 1: Resumen ejecutivo mensual
-- ==========================================
SELECT
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes;

-- ==========================================
-- CONSULTA 2: Ranking de productos (TOP 5)
-- ==========================================
SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;

-- ==========================================
-- CONSULTA 3: Clientes recurrentes
-- ==========================================
SELECT
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY total_gastado DESC;

-- ==========================================
-- CONSULTA 4: Productos por encima / por debajo del promedio
-- ==========================================
WITH facturacion_por_producto AS (
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY id_producto
)
SELECT
    id_producto,
    total_facturado,
    CASE
        WHEN total_facturado >= (SELECT AVG(total_facturado) FROM facturacion_por_producto)
            THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion_promedio
FROM facturacion_por_producto
ORDER BY total_facturado DESC;

-- ==========================================
-- BLOQUE DE CIERRE: Hallazgos de negocio
-- ==========================================
-- 1. El mes 3 (marzo de 2024) concentra el 100% de las ventas registradas en la tabla (10 pedidos por un total de $7.244,00 y un ticket promedio de $724,40).
-- 2. El producto 1 es el mayor generador de ingresos ($3.600,00, cerca del 49,7% de la facturación total), mientras que el producto 2 lidera en volumen físico con 13 unidades vendidas.
-- 3. Solo 2 de los 6 productos (id_producto 1 con $3.600,00 e id_producto 3 con $1.350,00) superan el promedio de facturación por producto ($1.074,00); los 4 restantes quedan por debajo.