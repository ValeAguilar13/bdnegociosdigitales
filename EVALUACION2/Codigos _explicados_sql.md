#  PRÁCTICAS DE SQL SERVER  
### Actividad de Evaluación 2  Script de consultas simples y de agregado, group by y having

###  Alumna: Valeria Monserrat Aguilar Hernández  
 

    

# 1.  Creación y Gestión de Base de Datos

##  1.1 -Crear Base de Datos

```sql
CREATE DATABASE tienda;
GO

USE tienda;
GO
```
 Explicación

* CREATE DATABASE → Crea una nueva base de datos.

* USE → Indica qué base de datos se utilizará.

* GO → Ejecuta el bloque en SQL Server.

## 2️.1 -Crear Tabla clientes
```
CREATE TABLE clientes(
    cliente_id INT NOT NULL PRIMARY KEY,
    nombre NVARCHAR(30) NOT NULL,
    apellido_paterno NVARCHAR(20) NOT NULL,
    apellido_materno NVARCHAR(20) NOT NULL,
    edad INT NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    limite_credito MONEY NOT NULL
);
```
Explicación de Tipos y Restricciones

* Elemento:	 Función 
* INT: 	Número entero   
* NVARCHAR:	 Texto con soporte Unicode
* DATE: 	Fecha
* MONEY: 	Tipo de dato monetario
* PRIMARY KEY: 	Identificador único
* NOT NULL: 	No permite valores vacíos

## 3️.1 -Insertar Datos
```
INSERT INTO clientes 
VALUES (1,'GOKU', 'LINTERNA', 'SUPERMAN', 45,'1978-01-17', 10000);
```
 Insertando Especificando Columnas (Recomendado)
```
INSERT INTO clientes
(cliente_id,nombre,apellido_paterno,apellido_materno,edad,fecha_nacimiento,limite_credito)
VALUES (3,'ARCADIA','RAMIREZ','LOPEZ',26,'2000-01-22',45800);
Ventaja:
```
Especificar columnas evita errores si cambia el orden de la tabla.

## 4.1 -Consultas Básicas
Mostrar todos los registros
```
SELECT * FROM clientes;
Mostrar columnas específicas
sql
Copiar código
SELECT cliente_id, nombre, edad
FROM clientes;
```
## 5.1 -Tabla con IDENTITY
```
CREATE TABLE clientes_2(
    cliente_id INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    edad INT NOT NULL,
    fecha_registro DATE DEFAULT GETDATE(),
    limite_credito MONEY NOT NULL
);
```
## Explicación

IDENTITY(1,1)

Empieza en 1

Incrementa de 1 en 1

Se genera automáticamente
```
DEFAULT GETDATE()
```
Guarda la fecha actual automáticamente

## 6️.1 -Crear Segunda Base de Datos
```
CREATE DATABASE dborders;
GO

USE dborders;
GO
```
## 7️.1 -Crear Tabla suppliers
```
CREATE TABLE suppliers(
    suppliers_id INT IDENTITY(1,1) PRIMARY KEY,
    [name] NVARCHAR(38) NOT NULL UNIQUE,
    date_register DATE NOT NULL DEFAULT GETDATE(),
    tipo CHAR(1) NOT NULL,
    credit_limit MONEY NOT NULL,
    CONSTRAINT chk_credit_limit
        CHECK (credit_limit > 0.0 AND credit_limit <= 50000),
    CONSTRAINT ck_tipo
        CHECK (tipo IN ('A','B','C'))
);
```
## Restricciones
* Restricción:	Función
* PRIMARY KEY:	Identificador único
* UNIQUE:	No permite valores repetidos
* CHECK:	Valida condiciones
* DEFAULT:	Valor automático

## 8️.1 -Crear Tabla products con FOREIGN KEY
```
CREATE TABLE products (
   product_id INT IDENTITY (1,1) PRIMARY KEY,
   [name] NVARCHAR (40) NOT NULL UNIQUE,
   quantity INT NOT NULL CHECK (quantity BETWEEN 1 AND 100),
   unit_price MONEY NOT NULL CHECK (unit_price > 0 AND unit_price <= 10000),
   supplier_id INT NULL,
   CONSTRAINT fk_products_suppliers
      FOREIGN KEY (supplier_id)
      REFERENCES suppliers (suppliers_id)
      ON DELETE SET NULL
      ON UPDATE SET NULL
);
```
## Explicación
* FOREIGN KEY → Relaciona products con suppliers.

* ON DELETE SET NULL → Si se elimina un proveedor, el supplier_id en productos se vuelve NULL.

* ON UPDATE SET NULL → Si cambia el ID del proveedor, el producto queda en NULL.

## 9.1 -Conceptos Clave
* PRIMARY KEY: identifica de forma única un registro.

* FOREIGN KEY: crea relación entre tablas.

* CHECK: valida datos.

* UNIQUE: evita duplicados.

* DEFAULT: asigna valores automáticos.

* IDENTITY: genera números automáticamente.






# 2. Consultas Simples con SQL

Este documento contiene ejemplos prácticos de consultas básicas utilizando el lenguaje de manipulación de datos (LMD / DML) en SQL Server.



## 1.2 Consultas Básicas

```sql
SELECT *
FROM Categories;

SELECT *
FROM Products;

SELECT *
FROM [Order Details];
```
Seleccionar columnas específicas
```
SELECT ProductID,
       ProductName,
       UnitPrice,
       UnitsInStock
FROM Products;
```
## 2.2 Alias de Columnas
Permiten mostrar nombres personalizados en los resultados.

```
SELECT ProductID AS [NUMERO DE PRODUCTO],
       ProductName AS [NOMBRE DE PRODUCTO],
       UnitPrice AS [PRECIO UNITARIO],
       UnitsInStock AS STOCK
FROM Products;
```
```
SELECT CompanyName AS CLIENTE,
       City AS CIUDAD,
       Country AS PAÍS
FROM Customers;
```
## 3.2 Campos Calculados
 Calcular el valor del inventario
```
SELECT *,
       (UnitPrice * UnitsInStock) AS [COSTO INVENTARIO]
FROM Products;
```
```
SELECT ProductID,
       ProductName,
       UnitPrice,
       UnitsInStock,
       (UnitPrice * UnitsInStock) AS [COSTO INVENTARIO]
FROM Products;
```
 Calcular el importe de venta

```
SELECT OrderID,
       ProductID,
       Quantity,
       UnitPrice,
       (UnitPrice * Quantity) AS IMPORTE
FROM [Order Details];
```
 Calcular importe con descuento
```
SELECT OrderID,
       UnitPrice,
       Quantity,
       Discount,
       (UnitPrice * Quantity) AS Importe,
       (UnitPrice * Quantity) - ((UnitPrice * Quantity) * Discount)
            AS [Importe con Descuento 1],
       (UnitPrice * Quantity) * (1 - Discount)
            AS [Importe con Descuento 2]
FROM [Order Details];
```
## 4.2 Operadores Relacionales
Operadores: <, >, <=, >=, =, !=, <>

 Productos con precio mayor a 30
```
SELECT ProductID AS [Numero de Producto],
       ProductName AS [Nombre del Producto],
       UnitPrice AS [Precio Unitario],
       UnitsInStock AS [Stock]
FROM Products
WHERE UnitPrice > 30
ORDER BY UnitPrice DESC;
```
 Productos con stock menor o igual a 20
```
SELECT ProductID,
       ProductName,
       UnitPrice,
       UnitsInStock
FROM Products
WHERE UnitsInStock <= 20;
```
Pedidos posteriores a 1997
```
SELECT OrderID AS [Número de Pedido],
       OrderDate AS [Fecha del Pedido],
       CustomerID AS [Cliente],
       ShipCountry AS [País de Envío]
FROM Orders
WHERE OrderDate > '1997-12-31';
```
## 5.2 Funciones de Fecha
```
SELECT OrderID,
       OrderDate,
       ShipCountry,
       YEAR(OrderDate) AS Año,
       MONTH(OrderDate) AS Mes,
       DAY(OrderDate) AS Día,
       DATEPART(QUARTER, OrderDate) AS Trimestre,
       DATENAME(WEEKDAY, OrderDate) AS [Día Semana]
FROM Orders
WHERE YEAR(OrderDate) > 1997;
```
## 6.2 Operadores Lógicos (NOT, AND, OR)
 Productos con precio mayor a 20 y menos de 100 unidades en stock
```
SELECT ProductID,
       ProductName,
       UnitPrice,
       UnitsInStock
FROM Products
WHERE UnitPrice > 20
  AND UnitsInStock < 100;
  ```
 Clientes de USA o Canadá
```
SELECT CustomerID,
       CompanyName,
       Country
FROM Customers
WHERE Country = 'USA'
   OR Country = 'Canada';
   ```
 Pedidos sin región
```
SELECT OrderID,
       OrderDate,
       ShipRegion
FROM Orders
WHERE ShipRegion IS NULL;
```
* Operador IN
Clientes de Alemania, Francia y UK
```
SELECT *
FROM Customers
WHERE Country IN ('Germany','France','UK')
ORDER BY Country DESC;
```
* Operador BETWEEN

 Productos con precio entre 20 y 40
```
SELECT *
FROM Products
WHERE UnitPrice BETWEEN 20 AND 40
ORDER BY UnitPrice;
```
* Operador LIKE

```
SELECT CustomerID, CompanyName, City, Country
FROM Customers
WHERE CompanyName LIKE 'A%';
```
 Clientes que terminan en "as"
```
SELECT CustomerID, CompanyName
FROM Customers
WHERE CompanyName LIKE '%as';
```
 Clientes cuya ciudad contiene "mé"
```
SELECT CustomerID, CompanyName, City
FROM Customers
WHERE City LIKE '%mé%';
```
 Clientes que comienzan con A o B
```
SELECT CustomerID, CompanyName
FROM Customers
WHERE CompanyName LIKE 'A%'
   OR CompanyName LIKE 'B%';
   ```
Clientes que comienzan con B y terminan con S
```
SELECT CustomerID, CompanyName
FROM Customers
WHERE CompanyName LIKE 'B%S';
```
 Clientes que comienzan con letras entre A y F
```
SELECT CustomerID, CompanyName
FROM Customers
WHERE CompanyName LIKE '[A-F]%'
ORDER BY CompanyName ASC;
```

# 3.Funciones de Agregados

Las funciones de agregado permiten realizar cálculos sobre múltiples registros y devolver **un solo resultado**.

## 1.3 Funciones de Agregado

1. `SUM()`
2. `MAX()`
3. `MIN()`
4. `AVG()`
5. `COUNT(*)`
6. `COUNT(campo)`

 Estas funciones devuelven un solo registro (a menos que se utilicen con `GROUP BY`).



# 2.3 DISTINCT

 Países de los clientes

```sql
SELECT DISTINCT Country
FROM Customers;
```
* COUNT()

 Total de órdenes
 ```
SELECT COUNT(*) AS [TOTAL DE ORDENES]
FROM Orders;
```
 Contar registros de una columna
 ```
SELECT COUNT(CustomerID)
FROM Customers;
```
```
SELECT COUNT(Region)
FROM Customers;
```
 Total de órdenes enviadas a Alemania
 ```
SELECT COUNT(*) AS [Total de Ordenes]
FROM Orders
WHERE ShipCountry = 'Germany';
```
Total de órdenes por país
```
SELECT ShipCountry,
       COUNT(*) AS [Total de Ordenes]
FROM Orders
GROUP BY ShipCountry;
```
* COUNT(DISTINCT)

Número de ciudades únicas de clientes
```
SELECT COUNT(DISTINCT City) AS [CIUDADES CLIENTES]
FROM Customers;
```
* MAX()

 Precio más alto
 ```
SELECT MAX(UnitPrice) AS [PRECIO MAS ALTO]
FROM Products;
```
 Fecha de compra más reciente
 ```
SELECT MAX(OrderDate) AS [Fecha Mas Actual]
FROM Orders;
```
Año más reciente
```
SELECT YEAR(MAX(OrderDate)) AS [Año Mas Reciente]
FROM Orders;
```
* MIN()

Importe mínimo vendido
```
SELECT MIN(UnitPrice * Quantity * (1 - Discount)) AS [IMPORTE MINIMO]
FROM [Order Details];
```
* SUM()

Total de precios de productos
```
SELECT SUM(UnitPrice) AS [Total de Precios]
FROM Products;
```
 Total de ventas
 ```
SELECT SUM(UnitPrice * Quantity * (1 - Discount)) AS [Total de Ventas]
FROM [Order Details];
```
 Venta total de productos específicos
 ```
SELECT SUM(UnitPrice * Quantity * (1 - Discount))
       AS [Venta Total Productos 4,10,20]
FROM [Order Details]
WHERE ProductID IN (4,10,20);
```
* Consultas por Fecha

 Total de órdenes entre 1996 y 1997
 ```
SELECT COUNT(*) AS [Numero de Ordenes 1996-1997]
FROM Orders
WHERE YEAR(OrderDate) BETWEEN 1996 AND 1997;
```
* COUNT con LIKE

Clientes que comienzan con A o B
```
SELECT COUNT(*) AS [Clientes A o B]
FROM Customers
WHERE CompanyName LIKE 'A%'
   OR CompanyName LIKE 'B%';
   ```
* GROUP BY

Permite agrupar registros para aplicar funciones de agregado.

Número de órdenes por cliente
```
SELECT CustomerID,
       COUNT(*) AS [NUMERO DE ORDENES]
FROM Orders
GROUP BY CustomerID
ORDER BY [NUMERO DE ORDENES] DESC;
```
 Número de órdenes por cliente (con JOIN)
 ```
SELECT c.CompanyName,
       COUNT(*) AS [NUMERO DE ORDENES]
FROM Orders AS o
INNER JOIN Customers AS c
    ON o.CustomerID = c.CustomerID
GROUP BY c.CompanyName
ORDER BY [NUMERO DE ORDENES] DESC;
```
 Total de productos por categoría
 ```
SELECT CategoryID,
       COUNT(*) AS TotalDeProductos
FROM Products
GROUP BY CategoryID
ORDER BY TotalDeProductos DESC;
```
Precio promedio por proveedor
```
SELECT SupplierID,
       ROUND(AVG(UnitPrice), 2) AS PrecioPromedio
FROM Products
GROUP BY SupplierID
ORDER BY PrecioPromedio DESC;
```
Número de clientes por país
```
SELECT Country,
       COUNT(*) AS TotalClientes
FROM Customers
GROUP BY Country
ORDER BY Country ASC;
```
 Total vendido por producto y pedido
 ```
SELECT ProductID,
       OrderID,
       SUM(UnitPrice * Quantity) AS [TOTAL]
FROM [Order Details]
GROUP BY ProductID, OrderID
ORDER BY ProductID, [TOTAL] DESC;
```
 Cantidad máxima vendida por producto en cada pedido
 ```
SELECT OrderID,
       ProductID,
       MAX(Quantity) AS [Cantidad Maxima]
FROM [Order Details]
GROUP BY OrderID, ProductID
ORDER BY ProductID, OrderID;
```
* HAVING (Filtro de Grupo)

Se usa para filtrar resultados después del GROUP BY.


 Clientes con más de 10 pedidos
 ```
SELECT CustomerID,
       COUNT(*) AS [NUMERO DE ORDENES]
FROM Orders
GROUP BY CustomerID
HAVING COUNT(*) > 10
ORDER BY [NUMERO DE ORDENES] DESC;
```
## Flujo Lógico de una Consulta SQL
1. FROM
2. JOIN
3. WHERE
4. GROUP BY
5. HAVING
6. SELECT
7. DISTINCT
8. ORDER BY

