CREATE DATABASE BDPRACTICAS;
GO

/* CREATE TABLE CatProducto (
    id_producto       INT IDENTITY PRIMARY KEY,
    nombre_producto   NVARCHAR(40) ,
    Precio           MONEY ,
    Existencias      INT DEFAULT 0,
);

CREATE TABLE CatCliente (
    id_cliente NCHAR(5) PRIMARY KEY,
    nombre_cliente NVARCHAR(40),
    pais NVARCHAR(15),
    ciudad NVARCHAR(15)
);

CREATE TABLE BtlVenta (
    id_venta INT IDENTITY PRIMARY KEY,
    fecha DATE,
    id_cliente INT FOREIGN KEY
);

CREATE TABLE BtlDetalleVenta (
    id_venta INT FOREIGN KEY,
    id_producto INT FOREIGN KEY PRIMARY KEY,
    precio_venta MONEY,
    cantidad_vendida INT

);
*/


USE BDPRACTICAS;
GO

CREATE TABLE CatProducto (
    id_producto INT IDENTITY PRIMARY KEY,
    nombre_producto NVARCHAR(40),
    precio MONEY,
    existencias INT DEFAULT 0
);

SELECT * FROM CatProducto;

CREATE TABLE CatCliente (
    id_cliente NCHAR(5) PRIMARY KEY,
    nombre_cliente NVARCHAR(40),
    pais NVARCHAR(15),
    ciudad NVARCHAR(15)
);

SELECT * FROM CatCliente;

CREATE TABLE TblVenta (
    id_venta INT IDENTITY PRIMARY KEY,
    fecha DATE,
    id_cliente NCHAR(5),
    CONSTRAINT FK_Venta_Cliente
        FOREIGN KEY (id_cliente)
        REFERENCES CatCliente(id_cliente)
);

SELECT * FROM TblVenta;

CREATE TABLE TblDetalleVenta (
    id_venta INT,
    id_producto INT,
    precio_venta MONEY,
    cantidad_vendida INT,
    CONSTRAINT PK_DetalleVenta
        PRIMARY KEY (id_venta, id_producto),
    CONSTRAINT FK_Detalle_Venta
        FOREIGN KEY (id_venta)
        REFERENCES TblVenta(id_venta),
    CONSTRAINT FK_Detalle_Producto
        FOREIGN KEY (id_producto)
        REFERENCES CatProducto(id_producto)
);

SELECT * FROM TblDetalleVenta;

