-- =========================================================
-- m4_consultas_negocio.sql
-- Consultas de negocio sobre Ventas_Tech_DB (tabla: ventas)
-- Motor: SQL Server (SSMS)
--
-- Nota: la consigna menciona EXTRACT(MONTH FROM fecha_venta),
-- que es sintaxis de PostgreSQL. En SQL Server el equivalente
-- es DATEPART(MONTH, fecha_venta) o MONTH(fecha_venta).
-- Si en algún momento corrés esto en PostgreSQL, reemplazá
-- DATEPART(MONTH, fecha_venta) por EXTRACT(MONTH FROM fecha_venta).
-- =========================================================

USE Ventas_Tech_DB;

-- ========================================================
-- Consulta 1: Resumen ejecutivo mensual
-- Total facturado, cantidad de pedidos y ticket promedio por mes
-- =========================================================
SELECT
    DATEPART(MONTH, fecha_venta)               AS mes,
    SUM(cantidad * precio_unitario)             AS total_facturado,
    COUNT(*)                                    AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) / COUNT(*)  AS ticket_promedio
FROM ventas
GROUP BY DATEPART(MONTH, fecha_venta)
ORDER BY mes;

-- =========================================================
-- Consulta 2: Ranking de productos
-- Top 5 de id_producto por total facturado
-- =========================================================
SELECT TOP 5
    id_producto,
    SUM(cantidad)                    AS unidades_vendidas,
    SUM(cantidad * precio_unitario)  AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;

-- =========================================================
-- Consulta 3: Clientes recurrentes
-- id_cliente con más de un pedido
-- =========================================================
SELECT
    id_cliente,
    COUNT(*)                          AS cantidad_pedidos,
    SUM(cantidad * precio_unitario)   AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY total_gastado DESC;

-- =========================================================
-- Consulta 4: Meses por encima/por debajo del promedio
-- =========================================================
WITH facturacion_mensual AS (
    SELECT
        DATEPART(MONTH, fecha_venta)     AS mes,
        SUM(cantidad * precio_unitario)  AS total_facturado
    FROM ventas
    GROUP BY DATEPART(MONTH, fecha_venta)
)
SELECT
    mes,
    total_facturado,
    CASE
        WHEN total_facturado > (SELECT AVG(total_facturado) FROM facturacion_mensual)
            THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion_promedio
FROM facturacion_mensual
ORDER BY mes;

-- =========================================================
-- Hallazgos
-- =========================================================
-- 1. El producto 1 (Laptop Pro 15) concentra la mayor parte de la 
--    facturación total: $3600 de los $6444 en ventas, es decir,
--    cerca del 56% del total, a pesar de tener solo 3 unidades vendidas.
--    Esto muestra que un producto de alto valor unitario puede pesar
--    mucho más que productos con mayor volumen de unidades (ej: producto 2,
--    con 13 unidades vendidas, apenas representa el 5,6% del total).
--
-- 2. Los 10 registros de venta caen todos dentro de marzo de 2024, por lo
--    que la Consulta 1 y la Consulta 4 devuelven un único mes. Con este
--    dataset no se puede evaluar variación mes a mes; para un análisis
--    de estacionalidad real haría falta cargar ventas de varios meses.
--
-- 3. Los 5 clientes de la base son "recurrentes" según la definición de
--    la Consulta 3 (más de un pedido): cada uno realizó exactamente
--    2 compras. El cliente 1 es el que más gastó en total ($2640),
--    seguido del cliente 5 ($2100), ambos por encima de la media de
--    gasto por cliente (~$1289).