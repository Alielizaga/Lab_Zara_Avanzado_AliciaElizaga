-- 1
SELECT c.nombre_cliente, co.monto_total
FROM Clientes c
JOIN Compras co ON co.id_cliente = c.id_cliente;

-- 2
SELECT e.nombre_empleado, t.nombre_tienda
FROM Empleados e
JOIN Tiendas t ON t.id_tienda = e.tienda_id;


-- 3
-- NO ES POSIBLE CON EL ESQUEMA ACTUAL (falta tabla de detalle que relacione compras con prendas y clientes).


-- 4
SELECT c.nombre_cliente, SUM(co.monto_total) AS total_compras
FROM Clientes c
LEFT JOIN Compras co ON co.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nombre_cliente;

-- 5
-- NO ES POSIBLE CON EL ESQUEMA ACTUAL (no hay líneas de venta ni vínculo compra-empleado-prenda).

-- 6
-- NO ES POSIBLE CON EL ESQUEMA ACTUAL (no hay líneas de venta ni tienda asociada a cada venta).

-- 7
SELECT c.nombre_cliente, SUM(co.monto_total) AS monto_total
FROM Clientes c
JOIN Compras co ON co.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nombre_cliente
HAVING SUM(co.monto_total) > 100;

-- 8
-- NO ES POSIBLE CON EL ESQUEMA ACTUAL (no hay líneas de venta por prenda).

-- 9
-- NO ES POSIBLE CON EL ESQUEMA ACTUAL (no hay relación prenda-cliente en ventas).

-- 10
-- NO ES POSIBLE CON EL ESQUEMA ACTUAL (no hay tienda en la compra ni en una línea de venta).

-- 11
SELECT e.nombre_empleado, t.nombre_tienda
FROM Empleados e
JOIN Tiendas t ON t.id_tienda = e.tienda_id
WHERE t.ciudad = 'Madrid';

-- 12
SELECT c.nombre_cliente, c.email_cliente
FROM Clientes c
LEFT JOIN Compras co ON co.id_cliente = c.id_cliente
WHERE co.id_compra IS NULL;

-- 13
SELECT t.nombre_tienda, COUNT(*) AS num_empleados
FROM Tiendas t
JOIN Empleados e ON e.tienda_id = t.id_tienda
GROUP BY t.id_tienda, t.nombre_tienda
ORDER BY num_empleados DESC
LIMIT 1;

-- 14
-- NO ES POSIBLE CON EL ESQUEMA ACTUAL (no se sabe qué empleado gestionó cada venta).

-- 15
SELECT c.nombre_cliente, co.fecha_compra
FROM Compras co
JOIN Clientes c ON c.id_cliente = co.id_cliente
WHERE co.fecha_compra >= '2023-09-01'
  AND co.fecha_compra <  '2023-10-01';

-- 16
-- NO ES POSIBLE CON EL ESQUEMA ACTUAL (no hay tienda asociada a la compra).

-- 17
SELECT tipo_prenda, AVG(precio) AS precio_promedio
FROM Prendas
GROUP BY tipo_prenda
HAVING AVG(precio) > 40;

-- 18
-- NO ES POSIBLE CON EL ESQUEMA ACTUAL (no hay asignación compra/venta a empleado).

-- 19
SELECT c.nombre_cliente, COUNT(*) AS num_compras
FROM Compras co
JOIN Clientes c ON c.id_cliente = co.id_cliente
GROUP BY c.id_cliente, c.nombre_cliente
HAVING COUNT(*) > 3;

-- 20
-- NO ES POSIBLE CON EL ESQUEMA ACTUAL (no hay detalle de líneas para sumar por tipo de prenda).

-- 21
SELECT c.nombre_cliente,
       SUM(co.monto_total) AS gasto_total,
       CASE
         WHEN SUM(co.monto_total) < 100  THEN 'Bajo'
         WHEN SUM(co.monto_total) <= 200 THEN 'Medio'
         ELSE 'Alto'
       END AS categoria_gasto
FROM Clientes c
LEFT JOIN Compras co ON co.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nombre_cliente;

-- 22
UPDATE Prendas
SET precio = ROUND(precio * 1.10, 2)
WHERE tipo_prenda = 'Zapatos';

-- 23
ALTER TABLE Clientes
ADD COLUMN telefono_cliente VARCHAR(30);

-- 24
SELECT c.nombre_cliente,
       COUNT(co.id_compra) AS num_compras,
       AVG(co.monto_total) AS gasto_promedio
FROM Clientes c
LEFT JOIN Compras co ON co.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nombre_cliente;

-- 25
DELETE FROM Prendas
WHERE precio < 10;

-- 26
SELECT c.nombre_cliente, SUM(co.monto_total) AS total_gastado
FROM Clientes c
JOIN Compras co ON co.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nombre_cliente;

-- 27
-- NO ES POSIBLE CON EL ESQUEMA ACTUAL (no hay relación por línea con empleado y tienda).

-- 28
SELECT c.nombre_cliente, co.monto_total
FROM Compras co
JOIN Clientes c ON c.id_cliente = co.id_cliente
WHERE co.monto_total = (
  SELECT MAX(monto_total) FROM Compras
);

-- 229
-- NO ES POSIBLE CON EL ESQUEMA ACTUAL (Empleados no tiene columna 'ciudad'; la ciudad está en Tiendas).

-- 30
SELECT c.nombre_cliente
FROM Clientes c
WHERE EXISTS (
  SELECT 1
  FROM Compras co
  WHERE co.id_cliente = c.id_cliente
);
