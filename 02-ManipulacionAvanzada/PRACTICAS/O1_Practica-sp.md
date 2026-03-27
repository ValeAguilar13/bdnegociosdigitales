*REPORTE DE PRÁCTICA: CREACIÓN Y MANEJO DE BASE DE DATOS*

1. Introducción

En la presente práctica se desarrolló una base de datos llamada bdPracticas1, con el objetivo de simular un sistema de ventas. Se crearon tablas para productos, clientes, ventas y detalle de ventas, además de un procedimiento almacenado para registrar operaciones de venta de manera controlada.

2. Creación de la Base de Datos
>CREATE DATABASE bdPracticas1;

Esta base sirve como contenedor para todas las tablas y procedimientos utilizados en la práctica.

3. Creación de Tablas

3.1 Tabla Cat_Producto
```sql
 CREATE TABLE Cat_Producto (
    id_producto       INT IDENTITY PRIMARY KEY,
    nombre_producto   NVARCHAR(40) ,
    Precio           MONEY ,
    Existencias      INT DEFAULT 0,
);
```
Se insertaron datos desde la base Northwind.
```sql
INSERT INTO bdPracticas1.dbo.Cat_Producto
    ( nombre_producto, Precio, Existencias)
SELECT 
    ProductName,
    UnitPrice,
    UnitsInStock
FROM NORTHWND.dbo.Products;
```
3.2 Tabla Cat_Cliente
```sql
CREATE TABLE Cat_Cliente (
    id_cliente NCHAR(5) PRIMARY KEY,
    nombre_cliente NVARCHAR(40),
    pais NVARCHAR(15),
    ciudad NVARCHAR(15)
);
```
También se llenó con datos provenientes de Northwind.
```sql
INSERT INTO bdPracticas1.dbo.Cat_Cliente 
(id_cliente,nombre_cliente,pais,ciudad)
SELECT 
    CustomerID,
    CompanyName,
    Country,
    City
FROM NORTHWND.dbo.Customers;
```
3.3 Tabla Tbl_Venta
```sql
CREATE TABLE Tbl_Venta (
    id_venta INT IDENTITY PRIMARY KEY,
    fecha DATE,
    id_cliente NCHAR(5),
    FOREIGN KEY (id_cliente) REFERENCES Cat_Cliente(id_cliente)
);
```

Relaciona cada venta con un cliente.

3.4 Tabla Tbl_Detalle_Venta

```sql 
CREATE TABLE Tbl_Detalle_Venta (
    id_venta INT,
     id_producto INT,
    precio_venta MONEY,
    cantidad_vendida INT
PRIMARY KEY (id_venta, id_producto)
    FOREIGN KEY (id_venta) 
        REFERENCES Tbl_Venta(id_venta),
    FOREIGN KEY (id_producto) 
        REFERENCES Cat_Producto(id_producto)
);
```
Esta tabla representa una relación muchos a muchos entre ventas y productos.

4. Relación entre Tablas

A partir de las tablas creadas, se construyen relaciones mediante claves foráneas:

Un cliente puede tener muchas ventas
Una venta puede tener varios productos
Un producto puede aparecer en muchas ventas

5. Diagrama de la Base de Datos

![Descarga Git ](/img/DIAGRAMA%20.png "esta es la imgen de descaraga de git")


6. Procedimiento Almacenado

Se creó el procedimiento:


```sql
CREATE OR ALTER PROC usp_registrar_venta
    @id_cliente NCHAR(5),
    @id_producto INT,
    @cantidad INT
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        -- VALIDAR CLIENTE
        IF NOT EXISTS (SELECT 1 FROM Cat_Cliente WHERE id_cliente = @id_cliente)
        BEGIN
            THROW 50001, 'EL CLIENTE NO EXISTE', 1;
        END

        -- VALIDAR PRODUCTO
        IF NOT EXISTS (SELECT 1 FROM Cat_Producto WHERE id_producto = @id_producto)
        BEGIN
            THROW 50002, 'EL PRODUCTO NO EXISTE', 1;
        END

        -- OBTENER PRECIO Y EXISTENCIA
        DECLARE @precio MONEY, @existencia INT;

        SELECT 
            @precio = Precio,
            @existencia = Existencias
        FROM Cat_Producto
        WHERE id_producto = @id_producto;

        -- VERIFICAR EXISTENCIA
        IF @cantidad > @existencia
        BEGIN
            THROW 50003, 'NO HAY EXISTENCIA SUFICIENTE', 1;
        END

        -- INSERTAR VENTA
        INSERT INTO Tbl_Venta (id_cliente, fecha)
        VALUES (@id_cliente, GETDATE());

        DECLARE @id_venta INT = SCOPE_IDENTITY();

        -- DETALLE DE VENTA
        INSERT INTO Tbl_Detalle_Venta
            (id_venta, id_producto, cantidad_vendida, precio_venta)
        VALUES
            (@id_venta, @id_producto, @cantidad, @precio);

        -- ACTUALIZAR EXISTENCIA
        UPDATE Cat_Producto
        SET Existencias = Existencias - @cantidad
        WHERE id_producto = @id_producto;

        COMMIT;
        PRINT 'VENTA REGISTRADA';

    END TRY
    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK;

        -- Re-lanza el error original
        THROW;

    END CATCH
END;
GO

```
8. Resultados
```sql
SELECT * FROM Cat_Producto; 
SELECT * FROM Cat_Cliente;  
SELECT * FROM Tbl_Venta;    
SELECT * FROM Tbl_Detalle_Venta;
```    
![alt text](image.png)

Se verificó:
![alt text](<Captura de pantalla 2026-03-26 214155.png>)

![alt text](image-1.png)

Inserción correcta de ventas
Actualización de inventario
Integridad de relaciones
