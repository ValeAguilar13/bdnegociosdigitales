--Subconsuta escalar( solo regresan un valor)

--Escalar en SELECT

SELECT o.OrderID,
	(od.Quantity* od.UnitPrice) AS [Total],
	(SELECT AVG(od.Quantity*od.UnitPrice)FROM [Order Details] AS od) AS [AVGTOTAL]
FROM Orders AS o
INNER JOIN [Order Details] AS od
ON o.OrderID= od.OrderID;

-- mostrar el nombre del producto y el precio promedio de todos los productos 

SELECT 
    p.ProductName,
    p.UnitPrice,
    avgp.Precio_Prom
FROM Products AS p
INNER JOIN (
    SELECT AVG(UnitPrice) AS Precio_Prom
    FROM Products
) AS avgp
    ON 1 = 1;


    SELECT e.EmployeeID, FirstName , LastName,
    (SELECT COUNT (*)
    FROM Orders AS o
    WHERE e.EmployeeID = o.EmployeeID) AS [NUMERO DE PEDIDOS]
    FROM Employees AS e;



 SELECT e.EmployeeID, FirstName , LastName,COUNT (o.OrderID) AS [NUMERO DE ORDENES]
 FROM Employees AS e
 INNER JOIN Orders AS o
 ON e.EmployeeID = o.EmployeeID
 GROUP BY e.EmployeeID,FirstName,LastName;



 SELECT  *
 FROM Employees

--mostrar cada empleado y calidad total de pedidos que tiene


SELECT 
    e.EmployeeID,
    e.FirstName,
    e.LastName,
    COUNT(o.OrderID) AS [TotalPedidos]
FROM Employees AS e
LEFT JOIN Orders AS o
    ON e.EmployeeID = o.EmployeeID
GROUP BY 
    e.EmployeeID,
    e.FirstName,
    e.LastName
ORDER BY TotalPedidos DESC;

--mostrar cada cliente y la fecha de su ultimo pedido

SELECT 
    c.CustomerID,
    c.CompanyName,
    MAX(o.OrderDate) AS [UltimoPedido]
FROM Customers AS c
LEFT JOIN Orders AS o
    ON c.CustomerID = o.CustomerID
GROUP BY 
    c.CustomerID,
    c.CompanyName
ORDER BY UltimoPedido DESC;








--DATOS DE EJEMPLO 
CREATE DATABASE bdsubconsultas;
GO

USE dbsubconsultas

CREATE TABLE clientes(
id_cliente int not null identity(1,1) primary key,
nombre nvarchar(50) not null,
ciudad nchar(20) not null
);


CREATE TABLE pedidos(
id_pedido int not null identity(1,1) primary key,
id_cliente int not null,
total money not null,
fecha date not null,
CONSTRAINT fk_pedidos_clientes
FOREIGN KEY (id_cliente)
REFERENCES clientes(id_cliente)
);

-- consulta escalar 
--total max de las ordenes



INSERT INTO clientes (nombre, ciudad) VALUES
('Ana', 'CDMX'),
('Luis', 'Guadalajara'),
('Marta', 'CDMX'),
('Pedro', 'Monterrey'),
('Sofia', 'Puebla'),
('Carlos', 'CDMX'), 
('Artemio', 'Pachuca'), 
('Roberto', 'Veracruz');

INSERT INTO pedidos (id_cliente, total, fecha) VALUES
(1, 1000.00, '2024-01-10'),
(1, 500.00,  '2024-02-10'),
(2, 300.00,  '2024-01-05'),
(3, 1500.00, '2024-03-01'),
(3, 700.00,  '2024-03-15'),
(1, 1200.00, '2024-04-01'),
(2, 800.00,  '2024-02-20'),
(3, 400.00,  '2024-04-10');


--seleccionar los pedisos en donde el total sea igual al total maximo de ellos 
SELECT MAX(total)
FROM pedidos


SELECT *
FROM pedidos
WHERE total=1500;



SELECT *
FROM pedidos
WHERE total=(SELECT MAX(total)
FROM pedidos
);


SELECT  p.id_pedido, c.nombre, p.fecha,p.total
FROM pedidos AS p
INNER JOIN clientes AS c
ON p.id_cliente = c.id_cliente
WHERE p.total = (SELECT MAX(total)
FROM pedidos);


-- seleccionar los pedidos mayores al promedio 
SELECT  AVG(total)
FROM pedidos;

SELECT * FROM pedidos
WHERE total >(SELECT  AVG(total)
FROM pedidos);


--seleccionar todos los pedidos del clientte que tengan el menor id
SELECT MIN(id_cliente) 
FROM pedidos;

SELECT*
FROM pedidos
WHERE id_cliente =(SELECT MIN(id_cliente) 
FROM pedidos);

SELECT id_cliente ,COUNT(*) AS [Numeros de pedidos]
FROM pedidos
WHERE id_cliente =(SELECT MIN(id_cliente) 
FROM pedidos)
GROUP BY id_cliente;

-- mosttrar los datos del pedidos de la ultima orden
SELECT MAX (fecha)
FROM pedidos

SELECT p.id_pedido,c.nombre,p.fecha,p.total
FROM pedidos AS p
INNER JOIN clientes AS c
ON p.id_cliente= c.id_cliente
WHERE fecha =(SELECT MAX (fecha)
FROM pedidos);

--mostrar todos los pedidos con un total que sea el mas bajo
SELECT  MIN(total)
FROM pedidos

SELECT *
FROM pedidos
WHERE total=(SELECT  MIN(total)
FROM pedidos)

--seleccionar los pedidos con el nombre del cliente cuyo tota del(freight) sea mayor al promedio general de freight)
USE NORTHWND;

SELECT AVG (Freight)
FROM Orders

SELECT o.OrderID,c.CompanyName,o.Freight
FROM Orders AS o
INNER JOIN Customers AS c
ON o.CustomerID = c.CustomerID
WHERE o.Freight > 
(SELECT AVG (Freight)
FROM Orders)
--subqueris de una columna con IN , ANY , ALL(llevanuna sola clumna)
--la clausula in
--CLIENTES QUE AN HECHO PEDIDOS

SELECT id_cliente
FROM pedidos


SELECT *
FROM clientes 
WHERE id_cliente IN (SELECT id_cliente
FROM pedidos)

SELECT DISTINCT c.id_cliente,c.nombre, c.ciudad
FROM clientes AS c
INNER JOIN pedidos AS p
ON c.id_cliente = p.id_cliente;

--CIENTES QUE AN HECHO PEDIDOS  MAYORES  A 800
--subconsulta
SELECT id_cliente
FROM pedidos
WHERE total > 800;

--consulta principal
SELECT *
FROM pedidos
WHERE  id_cliente IN (SELECT id_cliente
FROM pedidos
WHERE total > 800) ;

SELECT *
FROM pedidos
WHERE id_pedido IN (1,3,1)
OR total > 800;


--mostrar los clientes de la cdmx que an hecho pedidos 

SELECT id_cliente
FROM pedidos

SELECT *
FROM clientes 
WHERE ciudad= 'CDMX'
AND id_cliente IN (SELECT id_cliente
FROM pedidos)

--SELECCIONAR CLIENTES QUE NO AN HECHO PEDIDOS 
SELECT c.id_cliente, c. nombre, c.ciudad
FROM pedidos AS p
RIGHT JOIN clientes AS c 
ON p.id_cliente = c.id_cliente
WHERE p.id_cliente IS NULL;


SELECT *
FROM clientes 
WHERE id_cliente IN (
    SELECT id_cliente
    FROM pedidos
);

--seleccionar pedidos de clientes de monterrey

SELECT *
FROM clientes 
WHERE ciudad= 'Monterrey'
AND id_cliente IN (SELECT id_cliente
FROM pedidos)


SELECT id_cliente
FROM clientes 
WHERE ciudad= 'Monterrey'


SELECT * 
FROM pedidos
WHERE  id_cliente IN (SELECT id_cliente
FROM clientes 
WHERE ciudad= 'Monterrey')

--clausula  ANY
--operdor ANY
-- seleccionar pedidos mayores  que algun pedido de luis(id_cliente=2)

--subconsulta
SELECT total
FROM pedidos 
WHERE  id_cliente =  2


--consulta principal
SELECT *
FROM pedidos 
WHERE total> ANY (SELECT total
FROM pedidos 
WHERE  id_cliente =2)

--seleccionar los pedidos mayores (total) de algun pedido de Ana
SELECT total 
FROM pedidos
WHERE id _cliente = 1

SELECT *
FROM pedidos 
WHERE total> ANY (SELECT total
FROM pedidos 
WHERE  id_cliente =1)



SELECT total
FROM clientes 
WHERE id_cliente =1


SELECT*
FROM pedidos 
WHERE total > ANY (
SELECT total
FROM pedidos 
WHERE id_cliente =1
);

--seleccionar los pedidos mayores algun pedido superior (total) a 500
SELECT *
FROM pedidos
WHERE  total > ANY (SELECT total
FROM pedidos
WHERE total > 500) ;

--SUBCONSULTA
SELECT total
FROM pedidos
WHERE total >500

--CONSULTA PRINCIPAL
SELECT *
FROM pedidos
WHERE total > ANY (SELECT total
FROM pedidos
WHERE total =500)


-- ALL
-- seleccionar los pedidos donde el total sea mayor a todos los pedidos de luis 

SELECT total
FROM clientes 
WHERE id_cliente=2;

SELECT*
FROM pedidos 
WHERE total > ALL 
    ( SELECT total
    FROM clientes 
    WHERE id_cliente = 2);


    --seleccionara todos los clientes donde su id sea menor que todos  los clietes de la cdmx
  SELECT id_cliente
    FROM clientes
    WHERE ciudad = 'CDMX'


    SELECT *
FROM clientes
WHERE id_cliente < ALL (
    SELECT id_cliente
    FROM clientes
    WHERE ciudad = 'CDMX'
);

--SUBCONSULTAS CORRELACIONADAS 

--Seleccionar los clientes cuyo total de compras sea mayor a 1000

SELECT SUM (total)
FROM pedidos AS p


SELECT*
FROM clientes AS c
WHERE (
SELECT SUM (total)
FROM pedidos AS p
WHERE p.id_cliente = c.id_cliente 
) > 1000;


SELECT SUM (total)
FROM pedidos AS p
WHERE p.id_cliente =1


SELECT SUM (total)
FROM pedidos AS p
WHERE p.id_cliente =2


SELECT SUM (total)
FROM pedidos AS p
WHERE p.id_cliente =4


--- seleccionar todos los cientes que an hecho mas de un pedido 
SELECT count(*)
FROM pedidos AS p
WHERE id_cliente=1

SELECT id_cliente, nombre,ciudad
FROM clientes AS c
WHERE (SELECT count(*)
FROM pedidos AS p
WHERE id_cliente=1)>1


-- SELECCIONAR TODOS LOS PEDIDOS EN DONDE DEBE SER MAYOR AL PROMEDIO DE LOS TOTALES HECHOS POR LOS CLIENTES

SELECT AVG(total)
    FROM pedidos AS pe
    WHERE pe.id_cliente = 

SELECT *
FROM pedidos AS p
WHERE total > (
    SELECT AVG(total)
    FROM pedidos AS pe
    WHERE pe.id_cliente = p.id_cliente
);


-- seleccionar todos los clientes cuyo pedidos maximo sea mayor a 1200
SELECT MAX (total)
FROM pedidos AS p
WHERE p.id_cliente =3

SELECT*
FROM clientes AS c
WHERE (
SELECT MAX (total)
FROM pedidos AS p
WHERE p.id_cliente = c.id_cliente 
) > 1200;

SELECT * FROM pedidos
SELECT * FROM clientes  
