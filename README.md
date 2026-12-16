# Data Analytics | Jonathan Fructuoso

Proyectos de análisis de datos con **Power BI, SQL Server y Excel**. Trabajo en ventas desde 2015, y por eso parto siempre de una pregunta de negocio: qué se vende, a quién, con qué margen y qué conviene hacer con esa información.

📍 Necochea, Buenos Aires · Disponible para trabajo remoto o en mi localidad
📫 [jonyfructuoso@gmail.com](mailto:jonyfructuoso@gmail.com) · [LinkedIn](https://www.linkedin.com/in/jonathan-fructuoso/)

## Proyectos

| Proyecto | Qué resuelve | Herramientas |
|---|---|---|
| [1. Ventas de un mayorista de celulares](#1-ventas-de-un-mayorista-de-celulares) | Qué clientes, marcas y meses explican la facturación y el margen | Power BI, Power Query, DAX, SQL Server |
| [2. Base de ventas en SQL Server](#2-base-de-ventas-en-sql-server) | Diseño de una base relacional, consultas de negocio y validación estadística | SQL Server |
| [3. Dashboard de ventas en Excel](#3-dashboard-de-ventas-en-excel) | Seguimiento de ventas por producto, vendedor, ciudad y tipo de cliente | Excel, tablas dinámicas, macro |

También hice un dashboard de ventas y satisfacción del cliente en Tableau: [ver repositorio](https://github.com/jonyfructuoso-cmd/Tableau).

---

## 1. Ventas de un mayorista de celulares

Proyecto final del curso de Data Analytics de Coderhouse. Analiza las ventas de un distribuidor que opera en cinco países europeos, entre enero de 2019 y septiembre de 2021.

**Pregunta de negocio:** ¿cómo evolucionaron la facturación y el margen, y dónde conviene priorizar la relación comercial y el stock?

![Resumen ejecutivo del dashboard](img/02-resumen-ejecutivo.png)

### Hallazgos

- **El negocio crece cerca de 20 % anual:** +21,1 % en 2020 (año completo) y +18,3 % en 2021 (del 1 de enero al 8 de septiembre, contra el mismo período de 2020). El total de 2021 parece una caída solo porque el año está incompleto.
- **La estacionalidad es fuerte:** diciembre, enero y febrero concentran el 38,4 % de la facturación; junio, julio y agosto, el 13,5 %.
- **Cinco cadenas suman el 64 % de la facturación.** Mediamarkt es la mayor (21,9 %), algo que solo se ve al agrupar sus cuatro sucursales.
- **Facturar más no es ganar más:** Xiaomi tiene un margen de 52,2 % y Apple de 42,0 %, el más bajo de todas las marcas.

| Facturación | Margen | Facturas | Ticket promedio |
|:---:|:---:|:---:|:---:|
| USD 18,7 M | 47,4 % | 321 | USD 58.378 |

### Recomendaciones

- Anticipar el stock para el pico de diciembre a febrero.
- Gestionar a Mediamarkt como una sola cuenta clave, no sucursal por sucursal.
- Revisar las condiciones comerciales de Apple por su bajo margen.

### Cómo lo hice

1. **Limpieza en Power Query:** filas vacías, errores de carga y valores nulos. Cada decisión está justificada en el informe.
2. **Modelado:** pasé de 15 hojas a un modelo en estrella, con una tabla de hechos, dos dimensiones y una tabla calendario.
3. **Medidas DAX:** acumulado anual, comparación contra el año anterior, mismo período entre años y últimos 30 días.
4. **Control:** comparé los totales y la cantidad de filas del modelo con los datos de origen.

<details>
<summary>Ver más capturas</summary>

**Clientes y productos**

![Página de clientes y productos](img/03-clientes-y-productos.png)

**Modelo en estrella**

![Modelo de datos en estrella](img/04-modelo-estrella.png)

**Portada**

![Portada del dashboard](img/01-portada.png)

</details>

📁 [Informe y datos](Proyecto%20Final%20Data%20Analytics/)

---

## 2. Base de ventas en SQL Server

Base relacional de una tienda de tecnología, con cuatro tablas: categorías, clientes, productos y ventas. Usa pocos registros de práctica, porque el foco está en el diseño y las consultas.

| Archivo | Contenido |
|---|---|
| [`ventas_tech_db.sql`](Proyecto%20SQL%20Server/ventas_tech_db.sql) | Creación de tablas, claves primarias y foráneas, y carga de datos |
| [`m4_consultas_negocio.sql`](Proyecto%20SQL%20Server/m4_consultas_negocio.sql) | Resumen mensual, ranking de productos, clientes recurrentes y comparación contra el promedio |
| [`m5_consultas_joins.sql`](Proyecto%20SQL%20Server/m5_consultas_joins.sql) | `INNER JOIN`, `LEFT JOIN` y `UNION ALL` para integrar tablas y detectar clientes o productos sin ventas |
| [`SQLQuery5.sql`](Proyecto%20SQL%20Server/SQLQuery5.sql) | Media, mediana, desvío estándar y detección de valores atípicos con el método IQR |
| [Validación estadística](Proyecto%20SQL%20Server/) (Word) | Interpretación de los resultados |

**Resultado destacado:** el ticket promedio ($644) es 67 % más alto que la mediana ($385), porque una sola venta grande lo distorsiona. En ese caso, la mediana describe mejor la venta típica.

**Para ejecutarlo:** en SQL Server, corré primero la línea `CREATE DATABASE` de `ventas_tech_db.sql`, después el resto de ese archivo y por último las consultas. En `SQLQuery5.sql`, volvé a seleccionar `Ventas_Tech_DB` antes de las consultas sobre la tabla `ventas`.

---

## 3. Dashboard de ventas en Excel

Proyecto final del curso de Excel Avanzado de Coderhouse, ambientado en una fábrica de galletitas y alfajores. Trabaja sobre 1.000 registros de práctica.

- Limpieza de la base original y separación en columnas.
- Respuestas a preguntas de negocio con fórmulas y tablas dinámicas: ventas por producto, rendimiento por vendedor, mayoristas contra minoristas y medios de pago.
- Dashboard con indicadores, gráficos y segmentadores por vendedor, ciudad, estación y cliente frecuente.
- Macro para limpiar todos los filtros con un botón.

📁 [Descargar el archivo](Trabajo%20final%20Excel%20-%20Jonathan%20Fructuoso.xlsm) (`.xlsm`: hay que habilitar las macros para usar el botón)

---

## Herramientas

**Power BI** (Power Query, DAX, modelado en estrella) · **SQL Server** (JOIN, CTE, funciones de ventana) · **Excel avanzado** (tablas dinámicas, segmentadores, macros)

Mis certificados están en [este repositorio](https://github.com/jonyfructuoso-cmd/Certificados).
