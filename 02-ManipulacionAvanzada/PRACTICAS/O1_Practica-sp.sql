/*
--1 CREAR BASE DE DATOS  BDPRACTICAS 2 CREAR EL SIGUIENTE DIAGRAMA  UTILIZANDO CIMO BASE LOS DATOS DE NORTHWIN EN LAS TABLAS DE CATALOGO
    CAT_PRODUCTO
    id_producto int identity primary key
    nombre_producto
    existencia
    precio
llenar datos northwin.dbo.practicas
CAT_CLIENTE
  cliente_id nchar(5)primary key 
  nombre_cliente
  pais
  ciudad
llnera northwin.dbo.customers

  *crear tabla* 
  TBL_VENTA 
   id_venta  primary key
   fecha
   id_cliente

 *crear tabla*

   TBL_DETALLE_DE _VENTA 
   FK id_venta
   FK id_producto primary key
   precio_venta 
   cantidad_vendida

--crear un sp  llamado  
usp_agregar_venta (manejar try..catch y transaction)
1. que inserte en la tabla TBL_VENTA   , la fecha debe ser la fecha actual (GETDATE()) verificar si el cliente existe
2. insertar en la tabla  TBL_DETALLE_DE_VENTA,
-verificar el producto que se quiere comprar si existe 
-deben obtener de la tabla CAT_PRODUCTO el precio del producto
-la cantidad vendida sea sufuciente en el stock o exietencia de la tabla CAT_PRODUCTO
3. actualizar  la exitencia de la tabla, CAT_PRODUCTO mediante la operacion existencia_cantidad vendida

--4 DOCUEMENTAR TODO EL PROCESO DE LA SOLUCION EL MD
--5 CREAR UN COMMIT  LLAMADO practica venta cc store procedure
--6 HACER MERGE A MAIN

*/




CREATE DATABASE bdPracticas1;
GO
-- creae tabla cat producto 
 CREATE TABLE Cat_Producto (
    id_producto       INT IDENTITY PRIMARY KEY,
    nombre_producto   NVARCHAR(40) ,
    Precio           MONEY ,
    Existencias      INT DEFAULT 0,
);

-- insertar datos desde northwnd
INSERT INTO bdPracticas1.dbo.Cat_Producto
    ( nombre_producto, Precio, Existencias)
SELECT 
    ProductName,
    UnitPrice,
    UnitsInStock
FROM NORTHWND.dbo.Products;

SELECT * FROM Cat_Producto;

-- crear tabla cat cliente

CREATE TABLE Cat_Cliente (
    id_cliente NCHAR(5) PRIMARY KEY,
    nombre_cliente NVARCHAR(40),
    pais NVARCHAR(15),
    ciudad NVARCHAR(15)
);
-- insertar datos de custumers
INSERT INTO bdPracticas1.dbo.Cat_Cliente 
(id_cliente,nombre_cliente,pais,ciudad)
SELECT 
    CustomerID,
    CompanyName,
    Country,
    City
FROM NORTHWND.dbo.Customers;

SELECT * FROM Cat_Cliente;

--crear tabla btlVenta 

CREATE TABLE Tbl_Venta (
    id_venta INT IDENTITY PRIMARY KEY,
    fecha DATE,
    id_cliente NCHAR(5),
    FOREIGN KEY (id_cliente) REFERENCES Cat_Cliente(id_cliente)
);


SELECT * FROM Tbl_Venta;

-- crear tabla btldetallde e venta 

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



USE bdPracticas1;
GO



-- crear un SP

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
            ;THROW 50001, 'EL CLIENTE NO EXISTE', 1;
        END

        -- VALIDAR PRODUCTO
        IF NOT EXISTS (SELECT 1 FROM Cat_Producto WHERE id_producto = @id_producto)
        BEGIN
            ;THROW 50002, 'EL PRODUCTO NO EXISTE', 1;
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
            ;THROW 50003, 'NO HAY EXISTENCIA SUFICIENTE', 1;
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
        ;THROW;

    END CATCH
END;
GO

EXEC usp_registrar_venta 'ALFKI',25, 70;

SELECT * FROM Cat_Producto;
SELECT * FROM Cat_Cliente;
SELECT * FROM Tbl_Venta;
SELECT * FROM Tbl_Detalle_Venta;

