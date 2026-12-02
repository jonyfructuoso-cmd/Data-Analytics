
-- NOTA IMPORTANTE sobre el esquema:
-- La consigna original menciona columnas/tablas que no existen
-- en Ventas_Tech_DB (segmento, región, canal, tabla territorios).
-- Adaptaciones realizadas:
--   - "región" se usa la columna ciudad de clientes (el dato
--     geográfico más cercano disponible).
--   - "segmento" no existe en el esquema, se omite.
--   - "territorios" no aplica como tabla aparte, la geografía
--     ya está en clientes.ciudad.
--   - "canal" (Online/Presencial) -> no existe en ventas. Se
--     construye con un criterio de negocio: se asume que
--     RetailPro tiene tienda física únicamente en Buenos Aires,
--     por lo tanto los clientes de Buenos Aires compran
--     'Presencial' y el resto 'Online'. Es un criterio derivado
--     de datos reales (clientes.ciudad), no un dato inventado
--     ni una modificación de la tabla ventas.
-- =========================================================

USE Ventas_Tech_DB;

-- =========================================================
-- Consulta 1: Vista base del proyecto (INNER JOIN)
-- Ventas + clientes + productos + categorías en una sola fila
-- =========================================================
SELECT
    v.fecha_venta                      AS fecha,
    c.nombre                           AS nombre_cliente,
    c.ciudad                           AS ciudad_cliente,
    p.nombre_producto                  AS nombre_producto,
    cat.nombre_categoria               AS categoria,
    v.cantidad                         AS cantidad,
    v.precio_unitario                  AS precio_unitario,
    v.cantidad * v.precio_unitario     AS total_venta
FROM ventas v
INNER JOIN clientes c    ON v.id_cliente = c.id_cliente
INNER JOIN productos p   ON v.id_producto = p.id_producto
INNER JOIN categorias cat ON p.id_categoria = cat.id_categoria
ORDER BY v.fecha_venta;

-- =========================================================
-- Consulta 2: Clientes sin ventas (LEFT JOIN)
-- =========================================================
SELECT
    c.nombre           AS nombre_cliente,
    c.email             AS email,
    c.fecha_registro    AS fecha_registro
FROM clientes c
LEFT JOIN ventas v ON c.id_cliente = v.id_cliente
WHERE v.id_venta IS NULL;

-- =========================================================
-- Consulta 3: Productos sin ventas (LEFT JOIN)
-- =========================================================
SELECT
    p.nombre_producto      AS nombre_producto,
    cat.nombre_categoria   AS categoria,
    p.precio               AS precio
FROM productos p
LEFT JOIN ventas v ON p.id_producto = v.id_producto
INNER JOIN categorias cat ON p.id_categoria = cat.id_categoria
WHERE v.id_venta IS NULL;

-- =========================================================
-- Consulta 4: Consolidado por canal (UNION ALL)
-- Canal derivado por criterio: clientes de Buenos Aires = Presencial,
-- el resto = Online (ver nota al inicio del archivo)
-- =========================================================
SELECT
    v.id_venta,
    v.fecha_venta,
    v.cantidad * v.precio_unitario AS total_venta,
    'Presencial' AS canal
FROM ventas v
INNER JOIN clientes c ON v.id_cliente = c.id_cliente
WHERE c.ciudad = 'Buenos Aires'

UNION ALL

SELECT
    v.id_venta,
    v.fecha_venta,
    v.cantidad * v.precio_unitario AS total_venta,
    'Online' AS canal
FROM ventas v
INNER JOIN clientes c ON v.id_cliente = c.id_cliente
WHERE c.ciudad <> 'Buenos Aires';

-- Total consolidado por canal
SELECT
    canal,
    SUM(total_venta)   AS total_facturado,
    COUNT(*)            AS cantidad_ventas
FROM (
    SELECT
        v.cantidad * v.precio_unitario AS total_venta,
        'Presencial' AS canal
    FROM ventas v
    INNER JOIN clientes c ON v.id_cliente = c.id_cliente
    WHERE c.ciudad = 'Buenos Aires'

    UNION ALL

    SELECT
        v.cantidad * v.precio_unitario AS total_venta,
        'Online' AS canal
    FROM ventas v
    INNER JOIN clientes c ON v.id_cliente = c.id_cliente
    WHERE c.ciudad <> 'Buenos Aires'
) AS ventas_por_canal
GROUP BY canal
ORDER BY total_facturado DESC;