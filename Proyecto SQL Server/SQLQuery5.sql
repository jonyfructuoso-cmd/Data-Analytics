USE Ventas_Tech_DB;
 

CREATE DATABASE ventas_semana

USE ventas_semana

CREATE TABLE ventas_semana(
sucursal VARCHAR(20) NOT NULL,
ventas    DECIMAL(10,2) NOT NULL
);
 
INSERT INTO ventas_semana VALUES ('Norte', 500);
INSERT INTO ventas_semana VALUES ('Norte', 510);
INSERT INTO ventas_semana VALUES ('Norte', 490);
INSERT INTO ventas_semana VALUES ('Norte', 505);
INSERT INTO ventas_semana VALUES ('Norte', 495);
INSERT INTO ventas_semana VALUES ('Sur', 100);
INSERT INTO ventas_semana VALUES ('Sur', 900);
INSERT INTO ventas_semana VALUES ('Sur', 50);
INSERT INTO ventas_semana VALUES ('Sur', 1200);
INSERT INTO ventas_semana VALUES ('Sur', 250);


SELECT
    sucursal,
    AVG(ventas)              AS media,
    MAX(ventas) - MIN(ventas) AS rango
FROM ventas_semana
GROUP BY sucursal;

SELECT
    sucursal,
    STDEV(ventas) AS desvio_muestral
FROM ventas_semana
GROUP BY sucursal;

WITH v AS (
    SELECT cantidad * precio_unitario AS total_venta
    FROM ventas
)
SELECT DISTINCT
    AVG(total_venta) OVER ()                                              AS media,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY total_venta) OVER ()      AS mediana
FROM v;

--------------------------------------------------------------------------------------

WITH v AS (
    SELECT cantidad * precio_unitario AS total_venta
    FROM ventas
),
q AS (
    SELECT DISTINCT
        PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY total_venta) OVER () AS q1,
        PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY total_venta) OVER () AS q3
    FROM v
)
SELECT
    q1,
    q3,
    (q3 - q1)            AS iqr,
    q1 - 1.5 * (q3 - q1) AS limite_inferior,
    q3 + 1.5 * (q3 - q1) AS limite_superior
FROM q;

-------------------------------------------------------------------------

WITH v AS (
    SELECT
        id_venta, id_cliente, id_producto, cantidad, precio_unitario, fecha_venta,
        cantidad * precio_unitario AS total_venta
    FROM ventas
),
q AS (
    SELECT DISTINCT
        PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY total_venta) OVER () AS q1,
        PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY total_venta) OVER () AS q3
    FROM v
)
SELECT v.*
FROM v
CROSS JOIN q
WHERE v.total_venta < q.q1 - 1.5 * (q.q3 - q.q1)
   OR v.total_venta > q.q3 + 1.5 * (q.q3 - q.q1);