/**
JOINS
1-INNER JOIN 
2-LEFT JOIN
3-RIGTH JOIN
4-FULL JOIN
**/

---SELECIIONAR CATEGORIAS Y PRODUCTOS
SELECT 
Categories.CategoryID,
Categories.CategoryName,
Products.ProductID,
Products.ProductName,
Products.UnitPrice,
Products.UnitsInStock,
(Products.UnitPrice*Products.UnitsInStock) 
AS [PRECIO INVENTARIO]
FROM Categories
INNER JOIN  Products
ON Categories.CategoryID = Products.CategoryID
WHERE Categories.CategoryID=9;

SELECT CompanyName, COUNT(*)AS [NUMERO DE ORDENES]
FROM Orders AS o
INNER JOIN 
Customers AS c
ON o.CustomerID =c.CustomerID
GROUP BY c.CompanyName
HAVING COUNT(*)>10
ORDER BY 2 DESC;

--seleccionar los empleados que hayan gestionado pedidos por un total superior a 50000 en ventas (Moatrar el ID , el nombre del empleado y total de compras)

SELECT *
FROM Employees AS e
INNER JOIN Orders AS o
ON e.EmployeeID=o.EmployeeID
INNER JOIN [Order Details] AS od
ON o.OrderID=od.OrderID

SELECT e.FirstName,e.LastName
FROM Employees AS e
INNER JOIN Orders AS o
ON e.EmployeeID=o.EmployeeID
INNER JOIN [Order Details] AS od
ON o.OrderID=od.OrderID

SELECT 
	e.FirstName,
	e.LastName,
	(od.Quantity * od.UnitPrice*(1 - od.Discount)) AS [IMPORTE]
FROM Employees AS e
INNER JOIN Orders AS o
ON e.EmployeeID=o.EmployeeID
INNER JOIN [Order Details] AS od
ON o.OrderID=od.OrderID

SELECT 
	e.FirstName,
	e.LastName,
	o.OrderID,
CONCAT	(e.FirstName,' ', e.LastName) AS[NOMBRE COMPETO], 
ROUND (SUM(od.Quantity * od.UnitPrice*(1 - od.Discount)),2)AS [IMPORTE]
FROM Employees AS e
INNER JOIN Orders AS o
ON e.EmployeeID=o.EmployeeID
INNER JOIN [Order Details] AS od
ON o.OrderID=od.OrderID
GROUP BY e.FirstName,e.LastName
HAVING SUM	(od.Quantity * od.UnitPrice*(1 - od.Discount))>100000
ORDER BY e.FirstName,[IMPORTE]DESC;

--selecionar el  numero de productos venidos de mas de 20 pedidos distintos ,( mostrar el ID del producto, el nombre del producto , numero de de ordenes)
SELECT p.ProductID,P.ProductName,
COUNT(o.OrderID) AS [NUMERO DE ORDENES]
FROM Products AS p
INNER JOIN [Order Details] AS od
ON p.ProductID=	od.ProductID
INNER JOIN Orders AS o
ON o.OrderID= od.OrderID
GROUP BY p.ProductID,
		p.ProductName
HAVING COUNT(DISTINCT o.OrderID)>20;

--SELECCIONAR LOS PRODUCTOS NO DESCONTINUADOS CALCULAR EL PRECIO PROMEDIO  VENDIDO Y  MOSTRAR SOLO AQUELLOS QUE SE AN VENDIDO MENOS DE 15 PEDIDOS

SELECT p.ProductName, AVG(od.UnitPrice) AS [PRECIO PROMEDIO]
FROM Products AS p
INNER JOIN [Order Details] AS od
ON p.ProductID=od.ProductID
WHERE p.Discontinued=0
GROUP BY p.ProductName
HAVING COUNT(OrderID)<15

--SELECCIONAR  EL PRECIO MAXIMO DE PRODUCTOS  POR CATEGORIA PERO SOLO SI LA SUMA DE UNIDADES  ES MENOR A 200 Y ADEMAS QUE NO ESTE DESCONTINUADO
SELECT c.CategoryID,c.CategoryName,p.ProductName,
MAX(p.UnitPrice) AS [PRECIO MAXIMO]
FROM Products AS p
INNER JOIN Categories AS c
ON p.CategoryID=c.CategoryID
WHERE p.Discontinued=0
GROUP BY c.CategoryID,
		c.CategoryName,
		p.ProductName
HAVING SUM(p.UnitsInStock)<200
ORDER BY CategoryName DESC,p.ProductName 

--LEFT JOIN

--CREAR UNA TABLA APARTIR DE UNA CONSULTA

SELECT TOP 0 CategoryID,CategoryName
INTO categoria
FROM Categories

ALTER TABLE categoria 
ADD CONSTRAINT pk_categoria
PRIMARY KEY (CategoryID);

INSERT INTO categoria 
VALUES ('C1'),('C2'),('C3'),('C4'),('C5');

SELECT ProductID AS [numero_producto],
		ProductName AS [nombre_producto],
		CategoryID AS [catego_id]
INTO producto
FROM Products;

ALTER TABLE producto
ADD CONSTRAINT pk_producto
PRIMARY KEY (numero_producto);


ALTER TABLE producto
ADD CONSTRAINT fk_producto_categoria
FOREIGN KEY (catego_id)
REFERENCES categoria(CategoryID)
ON DELETE CASCADE;


INSERT INTO producto
VALUES	('P1',1),
		('P2',1), 
		('P3',2),
		('P4',2),
		('P5',3),
		('P6',NULL)

--INNER JOIN
SELECT *
FROM categoria AS c
INNER JOIN 
producto AS p
ON c.CategoryID = p.catego_id;
--LEFT JOIN
SELECT *
FROM categoria AS c
LEFT JOIN 
producto AS p
ON c.CategoryID = p.catego_id;
--RIGTH JOIN
SELECT 
FROM categoria AS c
RIGHT JOIN 
producto AS p
ON c.CategoryID = p.catego_id;
--FULL JOIN
SELECT *
FROM categoria AS c
FULL JOIN 
producto AS p
ON c.CategoryID = p.catego_id;

SELECT*
FROM categoria;

SELECT *
FROM producto;


--simular right joindel query anterior con un left join

SELECT c.CategoryID,c.CategoryName,p.nombre_producto,p.numero_producto,p.catego_id
FROM categoria AS c
RIGHT JOIN 
producto AS p
ON c.CategoryID = p.catego_id;

SELECT c.CategoryID,c.CategoryName,p.nombre_producto,p.numero_producto,p.catego_id
FROM categoria AS c
LEFT JOIN 
producto AS p
ON c.CategoryID = p.catego_id;

--VISUAÑIZAR TODAS AS CATEGORIAS QUE NO TIENEN PRODUCTOS 

SELECT *
FROM categoria AS c
LEFT JOIN 
producto AS p
ON c.CategoryID = p.catego_id
WHERE numero_producto is null;

--seleccionar todos los productos que no tienen categroia
SELECT *
FROM producto p
LEFT JOIN categoria c 
    ON p.catego_id = c.CategoryID
WHERE c.CategoryID IS NULL;

SELECT *
FROM categoria c
RIGHT JOIN producto p 
    ON p.catego_id = c.CategoryID
WHERE c.CategoryID IS NULL;
--guardar en una tabla de productos nuevos todos aquellos productos que fueron agregados recientemente y no estan en esta tabla  de apoyo
--crear una tabala products_new a partir de productos, mediante una consulta


SELECT 
	TOP 0
		ProductID AS [product_id],
		ProductName AS [product_name],
		UnitPrice AS [unit_price],
		UnitsInStock AS [stock],
		(UnitPrice*	UnitPrice) AS [total]
INTO products_new
FROM Products


 ALTER TABLE products_new
 ADD CONSTRAINT pk_products_new
 PRIMARY KEY ([product_number]);


SELECT *
FROM products_new

SELECT *
FROM Products


SELECT
		p.ProductID,
		P.ProductName,
		P.UnitPrice,
		P.UnitsInStock,
		(P.UnitPrice*p.UnitsInStock) AS[Total] ,
		pw.*
FROM Products AS p
LEFT JOIN products_new AS pw
ON p.ProductID = pw.product_name;

INSERT INTO products_new
SELECT
		P.ProductName,
		P.UnitPrice,
		P.UnitsInStock,
		(P.UnitPrice*p.UnitsInStock) AS[Total] ,
		pw.*
FROM Products AS p
LEFT JOIN products_new AS pw
ON p.ProductID = pw.product_name
WHERE pw.product_number is null;


SELECT* FROM products_new

SELECT
		P.ProductName,
		P.UnitPrice,
		P.UnitsInStock,
		(P.UnitPrice*p.UnitsInStock) AS[Total] ,
		pw.*
FROM Products AS p
INNER JOIN products_new AS pw
ON p.ProductID = pw.product_name
WHERE pw.product_number is null;

