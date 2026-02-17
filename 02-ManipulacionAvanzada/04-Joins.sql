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