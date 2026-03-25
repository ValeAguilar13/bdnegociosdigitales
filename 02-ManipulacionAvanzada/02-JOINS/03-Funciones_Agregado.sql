/*FUNCIONES AGREGADO :
		1. SUM ()
		2.MAX()
		3.MIN()
		4.AVG()
		5.COUNT(*)
		6.COUNT(campo)
	ESTAS FUNCIONES SOLO G�REGRESAN UN SOLO REGISTRO
*/


-- seleciionar los paises de donde son los clientes


SELECT  DISTINCT Country
FROM Customers;


--Agregacion  count(*) -- cuenta ele numero de registros que tiene una tabla excepto los nulls

SELECT COUNT(*) AS [TOTAL DE ORDENES]
FROM Orders;



SELECT *
FROM Customers;



SELECT count(CustomerID)
FROM Customers;

SELECT count(Region)
FROM Customers;

--SELECCIONAR EL TOTAL DE ORDENES QUE  FUERON ENVIADAS A ALEMANIA

SELECT COUNT(*) AS [Total de Ordenes]
FROM Orders
WHERE ShipCountry = 'Germany';



SELECT Shipcountry, COUNT(*) AS [Total de Ordenes]
FROM Orders
GROUP BY Shipcountry;

--SELECCIONA  DE CUANTAS CIUDADES SON LAS CIUDADES DE LLOS CLIENTES

SELECT city
FROM Customers
ORDER BY city ASC;

SELECT count(city)
FROM Customers;

SELECT DISTINCT city
FROM Customers
ORDER BY city ASC;

SELECT COUNT(DISTINCT city) AS [CIUDADES CLIENTES]
FROM Customers;

-- SELECCIONA EL PRECIO MAXIMO DE LOS PRODUCTOS 
SELECT *
FROM Products
ORDER BY UnitPrice DESC;

SELECT MAX(UnitPrice) AS [PRECIO MAS ALTO]
FROM Products;


-- SELECCIONAR LA FECHA DE COMPRA  MAS ACTUAL


SELECT MAX (OrderDate) AS [Fecha Mas Actual]
FROM Orders;


--SELECCINAR EL A�O DE LA FECHA DE COMPRA  MAS RECIENTE

SELECT YEAR(MAX(OrderDate)) AS [Año Mas Reciente]
FROM Orders; 

SELECT MAX (DATEPART (YEAR,OrderDate))
FROM Orders;

SELECT  DATEPART(YEAR,MAX(OrderDate)) AS [AÑO]
FROM Orders;

-- CUAL ES LA MINIMA CANTIDAD DE LOS PEDIDOS

SELECT MIN(UnitPrice) AS [Cantidad Minima]
FROM [Order Details];

SELECT* 
FROM [Order Details];

SELECT (UnitPrice*Quantity *(1-Discount)) AS [IMPORTE]
FROM [Order Details]
ORDER BY [IMPORTE] ASC;

SELECT (UnitPrice*Quantity *(1-Discount)) AS [IMPORTE]
FROM [Order Details]
ORDER BY (UnitPrice*Quantity *(1-Discount)) ASC;

SELECT (UnitPrice*Quantity *(1-Discount)) AS [IMPORTE]
FROM [Order Details]
ORDER BY 1 ASC;

SELECT MIN(UnitPrice*Quantity *(1-Discount)) AS [IMPORTE]
FROM [Order Details]
ORDER BY [IMPORTE] ASC;

-- OBTENER EL TOTAL DE LOS PRECIOS DE LOS PRODUCTOS

SELECT SUM(UnitPrice) AS [Total de Precios de Productos]
FROM Products;


--OBTENER EL TOTAL DE DINERO PERCIBIDO POR LAS VENTAS

SELECT SUM(UnitPrice) AS [Total de Ventas]
FROM [Order Details];


SELECT MIN(UnitPrice*Quantity *(1-Discount))
FROM [Order Details];

--SELECCIONAR LA VENTA TOTAL DE LOS PRODUCTOS 4,10,20

SELECT 
    SUM(UnitPrice * Quantity * (1 -Discount)) AS [Venta Total Productos 4, 10 y 20]
FROM [Order Details]
WHERE ProductID IN (4, 10, 20);


--SELECCIONE EL TOTAL DE ORDENES DEL SEGUNDO TRIMESTRE DE 1996

SELECT COUNT(*) AS [Total de ordenes 2do Trimestre 1996]
FROM Orders
WHERE OrderDate >= '1997-04-01'
  AND OrderDate < '1998-07-01';

SELECT *
FROM Orders
WHERE DATEPART(QUARTER, OrderDate) =3
AND DATEPART(Y,OrderDate)=1996;


--SELECCIONE EL NUMERO DE ORDENES  ENTRE 1996-1997


SELECT COUNT(*) AS [Numero de ordenes 1996-1997]
FROM Orders
WHERE YEAR(OrderDate) BETWEEN 1996 AND 1997;


SELECT COUNT(*) AS [Numero de ordenes 1996-1997]
FROM Orders
WHERE OrderDate >= '1996-01-01'
  AND OrderDate < '1997-01-01';
  
SELECT COUNT(*) AS [Numero de ordenes 1996-1997]
FROM Orders
WHERE DATEPART(YEAR,OrderDate) BETWEEN 1996 AND 1997;




  -- SELECCIONAR EL NUMERO DE CLIENTES QUE COMIENZAN  A O CON B

  SELECT COUNT(*) AS [Numero de Clientes que empiezan con A o B]
FROM Customers
WHERE CompanyName LIKE 'A%'
   OR CompanyName LIKE 'B%';
-- seleccionar  el numero de clientes que comienzan con B o que terminan con S

SELECT COUNT(*) AS [Numero de Clientes que empiezan con A o B]
FROM Customers
WHERE CompanyName LIKE 'B%S';





-- SELECCIONAR EL NUMERO DE ORDENES RREALIZADAS POR  EL CLIENTE  CHOP-SUEY CHINESE EN 1996
SELECT COUNT(*) AS [Ordenes de CHOP-SUEY CHINESE en 1996]
FROM Orders 
WHERE CustomerID='Chop-suey Chinese'
  AND YEAR(OrderDate) = 1996;

SELECT COUNT(*) AS [Ordenes de CHOP-SUEY CHINESE en 1996]
FROM Orders 
WHERE CustomerID='CHOPS'
AND YEAR(OrderDate) = 1996

SELECT COUNT(*) AS [Ordenes de CHOP-SUEY CHINESE en 1996], SUM(orderid) AS [SUMAR ORDERS]
FROM Orders 
WHERE CustomerID='CHOPS'
AND YEAR(OrderDate) = 1996


/* 
GROUP BY Y HAVING
*/
SELECT CustomerID, COUNT(*) AS [NUMERO DE ORDENES]
FROM Orders
GROUP BY CustomerID
ORDER BY 2 desc;

SELECT Customers.CompanyName,
COUNT(*) AS [NUMERO DE ORDENES]
FROM Orders
INNER JOIN 
Customers
ON Orders.CustomerID = Customers.CustomerID
GROUP BY Customers.CompanyName
ORDER BY 2 desc;

SELECT c.CompanyName,
COUNT(*) AS [NUMERO DE ORDENES]
FROM Orders AS o
INNER JOIN 
Customers AS c
ON o.CustomerID = c.CustomerID
GROUP BY c.CompanyName
ORDER BY 2 desc;


-- seleccionar el numero de productos (conteo ) por categoria , mostrar categoriaID ,el totaldeproductos, ordenarlos de mayor a menos por el total de productos sin joins
SELECT 
    CategoryID,
    COUNT(*) AS TotalDeProductos
FROM Products
GROUP BY CategoryID
ORDER BY TotalDeProductos DESC;

SELECT 
    CategoryID,
    COUNT(*) AS TotalDeProductos
FROM Products
GROUP BY CategoryID
ORDER BY COUNT(*) DESC;


--SELECCIONAR EL PRECIO PROMEDIO POR PROVEDOR DE LOS PRODUCTOS REDONDEAR A 2 DECISMALES EL RESULTADO Y ORDENAR DE FORMA DESENDENTEPOR EL PRECIO PROMEDIO
SELECT 
    SupplierID,
    ROUND(AVG(UnitPrice), 2) AS PrecioPromedio
FROM Products
GROUP BY SupplierID
ORDER BY PrecioPromedio DESC;


SELECT 
    SupplierID,
    COUNT(UnitPrice) AS PrecioPromedio
FROM Products
GROUP BY SupplierID
ORDER BY PrecioPromedio DESC;

SELECT 
    SupplierID COUNT(UnitPrice) AS PrecioPromedio
FROM Products
GROUP BY SupplierID
HAVING COUNT (UnitPrice) > 0
ORDER BY PrecioPromedio DESC;


--SELECCIONAR EL NUMERO DE CLIENTES POR  PAIS Y ORDENARLOS POR PAIS ALFABETICAMENTE 

SELECT 
    Country,
    COUNT(*) AS TotalClientes
FROM Customers
GROUP BY Country
HAVING COUNT(*) > 0;

--obtener  la cantidad total vendida por producto y pedido
SELECT ProductID,OrderID,SUM (UnitPrice*Quantity) AS [TOTAL]
FROM [Order Details]
GROUP BY ProductID, OrderID
ORDER BY ProductID, [TOTAL] DESC


SELECT *, (UnitPrice* Quantity) AS [TOTAL]
FROM [Order Details]
WHERE OrderID=10847
AND ProductID=1


SELECT *,(UnitPrice*Quantity) AS [TOTAL]--CAMPO CALCULADO
FROM [Order Details]

SELECT SUM (UnitPrice*Quantity) AS [TOTAL]
FROM [Order Details]

SELECT ProductID,SUM (UnitPrice*Quantity) AS [TOTAL]
FROM [Order Details]
GROUP BY ProductID, OrderID
ORDER BY ProductID

--seleccionar la cantidad maxima vendida por producto en cada pedido
 
SELECT 
    OrderID,ProductID,MAX(Quantity) AS [Cantidad Maxima]
FROM [Order Details]
GROUP BY 
    OrderID, ProductID
ORDER BY ProductID,OrderID;



/** FLUJO LOGICO

FROM
JOIN
WHERE
GROUP BY
HAVING
SELECT
DISTIN
ORDEN BY 
**/

--HAVING(FILTRO DE GRUPO
--SELECCIONAR LOS CLIENTES QUE HAYAN REALIZADO MAS DE 10 PEDIDOS

SELECT Customerid, COUNT(*)AS [NUMERO DE ORDENES]
FROM Orders
GROUP BY CustomerID
HAVING COUNT(*)>10
ORDER BY 2 DESC;

SELECT Customerid, COUNT(*)AS [NUMERO DE ORDENES]
FROM Orders
GROUP BY CustomerID
ORDER BY 2 DESC;

SELECT Customerid, COUNT(*)AS [NUMERO DE ORDENES]
FROM Orders
WHERE ShipCountry IN ('Germany', 'France', 'Braxil')
GROUP BY CustomerID, ShipCountry
HAVING COUNT(*)>10
ORDER BY 2 DESC;

