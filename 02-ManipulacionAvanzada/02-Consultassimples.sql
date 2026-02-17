-- consultas simples con SQL-LMD

SELECT *
FROM Categories;

SELECT *
FROM Products;

SELECT *
FROM [Order Details];

SELECT ProductID,
	ProductName,
	UnitPrice,
	UnitsInStock
FROM Products;

--ALIAS DE COLUMNAS

SELECT ProductID AS [NUMERO DE PRODUCTO],
	ProductName 'NOMBRE DE PRODUCTO',
	UnitPrice AS [PRECIO UNITARIO],
	UnitsInStock AS STOCK
FROM Products;

SELECT	
		CompanyName AS CLIENTE,
		CIty AS CIUDAD,
		Country AS PAÍS
FROM Customers;

-- CAMPOS CALCULADOS 

-- SELECIONAR LOS PRODUCTOS Y CALCULAR EL VALOR DEL INVENTARIO

SELECT * ,(UnitPrice * UnitsInStock) AS [COSTO INVENTARIO]  --todos los campos de la tabla
FROM Products;

SELECT *
	ProductID,
	ProductName,
	UnitPrice,
	UnitInStock,
	(UnitPrice * UnitsInStock) AS [COSTO INVENTARIO]  
FROM Products;

--CALCULAR EL IMPORTE

SELECT * OrderID, ProductID, Quantity
(UnitPrice * Quantity) AS IMPORTE
FROM [Order Details]

--SELECCCIONAR LA VENTA CON EL CALCULO DEL IMPORTE CON DESCUENTO -- IMPORTE CON DESCUENTO

SELECT OrderID,
	UnitPrice,
	Quantity,
	Discount,
	(UnitPrice * Quantity) AS Importe,
	(UnitPrice * Quantity)-((UnitPrice * Quantity)*Discount)
	AS [Importe con Descuento 1],(UnitPrice * Quantity)*(1-Discount) 
	AS  [Importe con Descuento2]

FROM [Order Details]

-- Operadores Relacionales (<,>,<=,>=,=,!= ,<>)
/* Seleccionr todos los productos  con precio mayor  a 30
	Selecccionar los productos  con stock menor o igual a 20
	Seleciionar los pedidos posteriores a 1997
*/

SELECT TOP 10 * -- SOLO PARA VER ALGUN TOP DE LA LISTA
FROM Products;
--1
SELECT ProductID AS [Numero de Producto],
		ProductName  AS [Nombre del producto],
		UnitPrice AS [Precio Unitario],
		UnitsInStock AS [Stock]

FROM Products
WHERE UnitPrice>30
ORDER BY UnitPrice DESC;

--2
SELECT ProductID AS [Numero de Producto],
		ProductName  AS [Nombre del producto],
		UnitPrice AS [Precio Unitario],
		UnitsInStock AS [Stock]

FROM Products
WHERE UnitsInStock <=20;
--3
SELECT 
    OrderID AS [Número de Pedido],
    OrderDate AS [Fecha del Pedido],
    CustomerID AS [Cliente],
    ShipCountry AS [País de Envío]
FROM Orders
WHERE OrderDate > '1997-12-31';

SELECT OrderID, OrderDate, ShipCountry,
	YEAR (OrderDate) AS Año,
	MONTH (OrderDate) AS Mes,
	DAY (OrderDate) AS Día,
	DATEPART(year, OrderDate) AS Año2,
	DATEPART(QUARTER, OrderDate) AS Trimestre,
	DATENAME (DATEPART,(WEEKDAY, OrderDate) AS [Día de la semana],
	DATENAME(WEEKDAY, OrderDate) AS [Día Semana Nombre]
FROM Orders
WHERE YEAR (OrderDate) > 1997;

SET LANGUAGE SPANISH;
SELECT OrderID, OrderDate, ShipCountry,
	YEAR (OrderDate) AS Año,
	MONTH (OrderDate) AS Mes,
	DAY (OrderDate) AS Día,
	DATEPART(year, OrderDate) AS Año2,
	DATEPART(QUARTER, OrderDate) AS Trimestre,
	DATENAME(DATEPART,(WEEKDAY, OrderDate) AS [Día de la semana],
	DATENAME(WEEKDAY, OrderDate) AS [Día Semana Nombre]
FROM Orders
WHERE DATEPART (YEAR,OrderDate) > 1997;


--OPERDORRS LOGICOS (NOT, AND, OR)
/*
SELECCIONAR LOS PRODUCTOS QUE TENGAN UN PRECIO MAYOR A 20 Y MENOS DE 100 UNIDADES EN STOCK
*/

SELECT 
    ProductID AS [Número de Producto],
    ProductName AS [Nombre del Producto],
    UnitPrice AS [Precio Unitario],
    UnitsInStock AS [Unidades en Stock]
FROM Products
WHERE UnitPrice > 20
  AND UnitsInStock < 100;

  /*
  MOSTRAR LOS CLIENTES  QUE SEAN DE EUA O CANADA 
  OPTENER LOS PEDIDOS QUE NO TENGAN REGION 
  */
--1
SELECT 
    CustomerID AS [ID Cliente],
    CompanyName AS [Empresa],
    ContactName AS [Contacto],
    Country AS [País]
FROM Customers
WHERE Country = 'USA'
   OR Country = 'Canada';
--1
SELECT 
    OrderID AS [Número de Pedido],
    OrderDate AS [Fecha del Pedido],
    CustomerID AS [Cliente],
    ShipRegion AS [Región de Envío]
FROM Orders
WHERE ShipRegion IS NULL;

SELECT ProductID, CategoryID, UnitPrice, UnitsInStock
FROM Products
WHERE UnitPrice>20
		AND 
		UnitStock<100;

SELECT 
FROM Custumers;

SELECT CustumerID, OrdeDate, ShipRegion
FROM Orders
WHERE ShipRegion is null
;

SELECT CustumerID, OrdeDate, ShipRegion
FROM Orders
WHERE ShipRegion is not null;

--Operador IN
/* mostrar los clientes de Alemania ,Fracia y UK

OBTENER LOS PRODUCTOS DONDE LA CATGORIA SEA 1,3 O 5 
*/

SELECT *
FROM Customers
WHERE Country IN ('Germany','France','UK')
ORDER BY Country DESC;

SELECT *
FROM Customers
WHERE Country ='Germany'OR
Country='France'OR
Country='Canada';
ORDER BY Country DESC;
--Operador Between
/*mostrar los productos cuyo precio esta entre 20 y 40
*/

SELECT *
FROM Products
WHERE UnitPrice BETWEEN 20 AND 40
ORDER BY UnitPrice;

SELECT *
FROM Products
WHERE UnitPrice>= 20 AND UnitPrice<= 40
ORDER BY UnitPrice;
--Operador Like
-- SELECCIONAR TODOS LOS CLENTES
SELECT CustomerID,CompanyName,City,Region, Country
FROM Customers
WHERE CompanyName LIKE 'a%' ;

SELECT CustomerID,CompanyName,City,Region, Country
FROM Customers
WHERE CompanyName LIKE 'an%';

SELECT CustomerID,CompanyName,City,Region, Country
FROM Customers
WHERE city LIKE 'l_nd__%' ;

SELECT CustomerID,CompanyName,City,Region, Country
FROM Customers
WHERE CompanyName LIKE '%as';


--seleccionar los clientes donde la ciudad contenga la letra L

SELECT CustomerID,CompanyName,City,Region, Country
FROM Customers
WHERE city LIKE '%mé%' ;

--seleccionar todos los clientes que en su nombre comiensen con  A o con B

SELECT CustomerID,CompanyName,City,Region, Country
FROM Customers
WHERE CompanyName LIKE 'a%' or CompanyName LIKE 'B%';

SELECT CustomerID,CompanyName,City,Region, Country
FROM Customers                                                  --se aplica el NOT
WHERE NOT CompanyName LIKE 'a%' or CompanyName LIKE 'B%';


SELECT CustomerID,CompanyName,City,Region, Country
FROM Customers                                                  -- aqui afecta a todas
WHERE NOT (CompanyName LIKE 'a%' or CompanyName LIKE 'B%');

--seleccinar todos los clientes que comiense con B  y termine con S

SELECT CustomerID,CompanyName,City,Region, Country
FROM Customers                                            
WHERE  CompanyName LIKE 'b%s' ;

SELECT CustomerID,CompanyName,City,Region, Country
FROM Customers                                            
WHERE  CompanyName LIKE 'a__%' ;

-- selecccionar todos los clientes (nombre ) que comiencen con la "N" ,"S" o "P"

SELECT CustomerID,CompanyName,City,Region, Country
FROM Customers                                            
WHERE  CompanyName LIKE '[bsp]%';

--seleccionar todos los cuustumers que comiencen con a,b,c,d,f

SELECT CustomerID,CompanyName,City,Region, Country
FROM Customers                                            
WHERE  CompanyName LIKE '[bsp]%';


SELECT CustomerID,CompanyName,City,Region, Country
FROM Customers                                            
WHERE  CompanyName LIKE '[a-f]%'
ORDER BY 2 ASC;


SELECT CustomerID,CompanyName,City,Region, Country
FROM Customers                                            
WHERE  CompanyName LIKE '[^[bsp]%';

SELECT CustomerID,CompanyName,City,Region, Country
FROM Customers                                            
WHERE  CompanyName LIKE '[^a-f]%'
ORDER BY 2 ASC;


--SELECCINARA TODOS LOS CLIENTES DE ESTADOS UNIDOS O CANADA QUE INICIEN CON B

SELECT CustomerID,CompanyName,City,Region, Country
FROM Customers
WHERE (Country = 'USA' OR Country = 'Canada')
AND CompanyName LIKE 'B%';


SELECT CustomerID,CompanyName,City,Region, Country
FROM Customers
WHERE Country IN ('USA','CANADA')
OR CompanyName LIKE 'b%';










    