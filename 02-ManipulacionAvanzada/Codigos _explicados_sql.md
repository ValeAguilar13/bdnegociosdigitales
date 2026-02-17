#  Creación y Gestión de Base de Datos

Este proyecto contiene la creación de bases de datos, tablas, restricciones, relaciones y ejemplos de inserción de datos en SQL Server.



##  Contenido

* Crear base de datos  
* Crear tablas  
* Definir claves primarias  
* Uso de IDENTITY  
* Uso de DEFAULT  
* Restricciones CHECK  
* Restricción UNIQUE  
* Llaves foráneas (FOREIGN KEY)  
* ON DELETE y ON UPDATE  
* Inserciones y consultas básicas  



##  1-Crear Base de Datos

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

## 2️-Crear Tabla clientes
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

## 3️-Insertar Datos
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

## 4-Consultas Básicas
Mostrar todos los registros
```
SELECT * FROM clientes;
Mostrar columnas específicas
sql
Copiar código
SELECT cliente_id, nombre, edad
FROM clientes;
```
## 5-Tabla con IDENTITY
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

## 6️-Crear Segunda Base de Datos
```
CREATE DATABASE dborders;
GO

USE dborders;
GO
```
## 7️-Crear Tabla suppliers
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

## 8️-Crear Tabla products con FOREIGN KEY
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

## 9-Conceptos Clave
* PRIMARY KEY: identifica de forma única un registro.

* FOREIGN KEY: crea relación entre tablas.

* CHECK: valida datos.

* UNIQUE: evita duplicados.

* DEFAULT: asigna valores automáticos.

* IDENTITY: genera números automáticamente.






# Consultas Simples con SQL - 

Este documento contiene ejemplos prácticos de consultas básicas utilizando el lenguaje de manipulación de datos (LMD / DML) en SQL Server.



##  Consultas Básicas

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
## Alias de Columnas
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
## Campos Calculados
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
## Operadores Relacionales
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
📌 Pedidos posteriores a 1997
```
SELECT OrderID AS [Número de Pedido],
       OrderDate AS [Fecha del Pedido],
       CustomerID AS [Cliente],
       ShipCountry AS [País de Envío]
FROM Orders
WHERE OrderDate > '1997-12-31';
```
## Funciones de Fecha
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
## Operadores Lógicos (NOT, AND, OR)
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
sql
Copiar código
SELECT CustomerID,
       CompanyName,
       Country
FROM Customers
WHERE Country = 'USA'
   OR Country = 'Canada';
📌 Pedidos sin región
sql
Copiar código
SELECT OrderID,
       OrderDate,
       ShipRegion
FROM Orders
WHERE ShipRegion IS NULL;
🔹 Operador IN
📌 Clientes de Alemania, Francia y UK
sql
Copiar código
SELECT *
FROM Customers
WHERE Country IN ('Germany','France','UK')
ORDER BY Country DESC;
🔹 Operador BETWEEN
📌 Productos con precio entre 20 y 40
sql
Copiar código
SELECT *
FROM Products
WHERE UnitPrice BETWEEN 20 AND 40
ORDER BY UnitPrice;
🔹 Operador LIKE
📌 Clientes que comienzan con A
sql
Copiar código
SELECT CustomerID, CompanyName, City, Country
FROM Customers
WHERE CompanyName LIKE 'A%';
📌 Clientes que terminan en "as"
sql
Copiar código
SELECT CustomerID, CompanyName
FROM Customers
WHERE CompanyName LIKE '%as';
📌 Clientes cuya ciudad contiene "mé"
sql
Copiar código
SELECT CustomerID, CompanyName, City
FROM Customers
WHERE City LIKE '%mé%';
📌 Clientes que comienzan con A o B
sql
Copiar código
SELECT CustomerID, CompanyName
FROM Customers
WHERE CompanyName LIKE 'A%'
   OR CompanyName LIKE 'B%';
📌 Clientes que comienzan con B y terminan con S
sql
Copiar código
SELECT CustomerID, CompanyName
FROM Customers
WHERE CompanyName LIKE 'B%S';
📌 Clientes que comienzan con letras entre A y F
sql
Copiar código
SELECT CustomerID, CompanyName
FROM Customers
WHERE CompanyName LIKE '[A-F]%'
ORDER BY CompanyName ASC;
🎯 Objetivo
Aprender a:

Realizar consultas simples con SELECT

Usar alias de columnas

Crear campos calculados

Aplicar operadores relacionales y lógicos

Utilizar funciones de fecha

Filtrar información con IN, BETWEEN y LIKE

yaml
Copiar código

---

Si quieres, también puedo unificar este README con el anterior en un solo documento completo de **Prácticas SQL Server (DDL + DML)** listo para portafolio 💻✨











ChatGPT puede cometer errores. Comprueba la información importante. Consulta Preferencias de cookies.





