--crea una base de datos
CREATE DATABASE tienda;
GO
use tienda;
--crear tabla cliente 
CREATE TABLE cliente(
	id int not null,
	nombre nvarchar(30)not null,
	apaterno nvarchar(10)not null,
	amaterno nvarchar(10)null,
	sexo nchar(1) not null,
	edad int not null,
	direccion nvarchar(80) not null,
	rfc nvarchar(20)not null,
	limitecredito money not null default 500.0
);
GO
-- Restricciones
CREATE TABLE clientes(
	cliente_id INT NOT NULL PRIMARY KEY,
	nombre NVARCHAR(30) not null ,
	apellido_paterno NVARCHAR(20) NOT NULL,
	apellido_materno NVARCHAR(20) NOT NULL,
	edad INT not null,
	fecha_nacimiento DATE not null,
	limite_credito MONEY NOT NULL,
);
GO

INSERT INTO clientes 
VALUES (1,'GOKU', 'LINTERNA', 'SUPERMAN', 450,'1578-01-17', 10000);

INSERT INTO clientes 
VALUES (2,'PANCRACIO', 'RIVERO', 'PATROCLO', 20,'2005-01-17', 10000);

INSERT INTO clientes
(nombre, cliente_id, limite_credito, fecha_nacimiento, apellido_paterno, edad)
values ('ARCADIA', 3, 45800, '2000-01-22', 'RAMMIREZ', 26)

INSERT INTO	clientes
VALUE
(4,'SOYLA','VACA', 'DEL CORRAL', 42, '1983-04-06',78955),
 (6,'BADBUNNY','PEREZ', 'SINSENTIDO', 22, '1999-05-06',85858),


SELECT*
FROM clientes;

SELECT cliente_id, nombre ,edad, limite_credito
FROM clientes;

SELECT GETDATE(); --obtiene la fecha del sistema

CREATE TABLE clientes_2(
	cliente_id int not null identity(1,1),
	nombre varchar(50) not null,
	edad int not null,
	fecha_registro date default GETDATE(),
	limite_credito money not null,
	CONSTRAINT pk_clientes_2
	PRIMARY KEY (cliente_id),
<<<<<<< HEAD
);git config --global alias.lg "log --graph --abbrev-commit --decorate --format=format:'%C(bold blue)%h%C(reset) - %C(bold green)(%ar)%C(reset) %C(white)%s%C(reset) %C(dim white)- %an%C(reset)%C(bold yellow)%d%C(reset)' --all"
=======
);
GO

SELECT *
FROM clientes_2;

INSERT INTO clientes_2
VALUES ('Chespirito', 89,DEFAULT, 45500);

INSERT INTO clientes_2 (nombre, edad, limite_credito)
VALUES ('BATMAN', 45 , 89000);

INSERT INTO clientes_2
VALUES ('robin', 35 ,'2026-01-19', 89.32);

INSERT INTO clientes_2 (limite_credito,edad,nombre,fecha_registro)
VALUES (12.33, 24,  'flash reverso','2026-01-21');


CREATE TABLE suppliers(
	suppliers_id int not null identity(1,1),
	[name] nvarchar(38) not null,
	date_register  date not null DEFAULT GETDATE(),
	tipo char(1) not null,
	credit_limit money not null,
	CONSTRAINT pk_suppliers
	PRIMARY KEY ( suppliers_id),
	CONSTRAINT unique_name
	UNIQUE ([name]),
	CONSTRAINT chk_credit_limit
	CHECK (credit_limit > 0.0 and credit_limit <= 50000),
	CONSTRAINT ck_tipo
	CHECK (tipo in ('A', 'B', 'C'))
); 
SELECT *
FROM suppliers;

INSERT INTO suppliers
VALUES (UPPER('bimbo'), DEFAULT, UPPER('c'), 4500);

INSERT INTO suppliers
VALUES (UPPER('tia rosa'),'2020-01-22', UPPER('a'), 4999.9999);

INSERT INTO suppliers ([name],tipo,credit_limit)
VALUES (UPPER('tia mensa'), UPPER('a'), 4999.9999);

--CREAR BASE DE DATOS dborders

CREATE DATABASE dborders;
GO

USE dborders;
GO

CREATE TABLE customers(
	customers_id INT NOT NULL IDENTITY(1,1),
	first_name NVARCHAR (20) NOT NULL,
	last_name NVARCHAR(30),
	[address] NVARCHAR(80) NOT NULL,
	number int,
	CONSTRAINT pK_customers
	PRIMARY KEY (customers_id)
	);
GO

CREATE TABLE suppliers(
	suppliers_id int not null,
	[name] nvarchar(38) not null,
	date_register  date not null DEFAULT GETDATE(),
	tipo char(1) not null,
	credit_limit money not null,
	CONSTRAINT pk_suppliers
	PRIMARY KEY ( suppliers_id),
	CONSTRAINT unique_name
	UNIQUE ([name]),
	CONSTRAINT chk_credit_limit
	CHECK (credit_limit > 0.0 and credit_limit <= 50000),
	CONSTRAINT ck_tipo
	CHECK (tipo in ('A', 'B', 'C')),
	
);
GO


CREATE TABLE products (
   product_id INT NOT NULL IDENTITY (1,1),
   [name] NVARCHAR (40) NOT NULL,
   quantity int NOT NULL,
   unit_price MONEY NOT NULL,
   supplier_id INT ,
   CONSTRAINT pk_products
   PRIMARY KEY (product_id),
   CONSTRAINT unique_name_products
   UNIQUE ([name]),
   CONSTRAINT chk_quantity
   CHECK (quantity between 1 and 100),
   CONSTRAINT chk_unitprice
   CHECK ( unit_price > 0 and unit_price <= 10000),
   CONSTRAINT fk_products_suppliers
   FOREIGN KEY (supplier_id)
   REFERENCES suppliers (suppliers_id)
   ON DELETE NO ACTION
   ON UPDATE NO ACTION
);
GO
DROP TABLE products
DROP TABLE suppliers






ALTER TABLE products
DROP CONSTRAINT fk_products_suppliers;

DROP TABLE suppliers

--PERMITE CAMBIAR LA ESTRUCTURA DE UNA COLUMNA EN UNA TABLA
ALTER TABLE products
ALTER COLUMN supplier_id INT null;

UPDATE products
SET supplier_id=null;



--DROP TABLE  PRODUCTS
INSERT INTO suppliers
VALUES (1,UPPER('chino SA'), DEFAULT, UPPER('c'), 4500);

INSERT INTO suppliers
VALUES (2,UPPER('CHAMCLOTAS'),'2020-01-22', UPPER('a'), 4999.9999);

INSERT INTO suppliers (suppliers_id, [name], tipo, credit_limit)
VALUES (3,UPPER('rama-ma'), UPPER('a'), 4999.9999);




INSERT INTO products
VALUES('papas', 10, 5.3, 1);

INSERT INTO products
VALUES('ROLLOS PRIMAVERA', 20, 100, 1);

INSERT INTO products
VALUES('CHANCLAS PATA  DE GALLO', 50, 20, 10);

INSERT INTO products
VALUES('CHANCLAS BUENAS', 30, 56.7, 10),
		('RAMITA CHIQUITA', 56, 76.23, 3);

INSERT INTO products
VALUES('AZULITO', 100, 15.3, NULL);


--COMPROBACION DE UN DELETE NO ACTION
--eliminar los hijos
  DELETE FROM products
  WHERE supplier_id=1;

--eliminar a el padre

DELETE FROM suppliers
WHERE suppliers_id =1;

--comprobar el update no action
UPDATE suppliers
SET suppliers_id= 10
WHERE suppliers_id= 2




DELETE FROM products
WHERE supplier_id=1;

UPDATE products
SET supplier_id=null
WHERE supplier_id=2;

UPDATE suppliers
SET suppliers_id=10
WHERE suppliers_id=2;

UPDATE  products
SET supplier_id=10
WHERE product_id in(3,4);

SELECT*
FROM suppliers;
SELECT*
FROM products;
----- cambios de set null

DROP TABLE products

CREATE TABLE products (
   product_id INT NOT NULL IDENTITY (1,1),
   [name] NVARCHAR (40) NOT NULL,
   quantity int NOT NULL,
   unit_price MONEY NOT NULL,
   supplier_id INT ,
   CONSTRAINT pk_products
   PRIMARY KEY (product_id),
   CONSTRAINT unique_name_products
   UNIQUE ([name]),
   CONSTRAINT chk_quantity
   CHECK (quantity between 1 and 100),
   CONSTRAINT chk_unitprice
   CHECK ( unit_price > 0 and unit_price <= 10000),
   CONSTRAINT fk_products_suppliers
   FOREIGN KEY (supplier_id)
   REFERENCES suppliers (suppliers_id)
   ON DELETE SET NULL
   ON UPDATE  SET NULL
);
GO

----COMPROBAR ON DELETES SET NULL
DELETE suppliers
WHERE  suppliers_id= 10

---comprobar on update set null
UPDATE suppliers
SET suppliers_id= 20
WHERE  suppliers_id= 1;

SELECT*
FROM suppliers;
SELECT*
FROM products;
>>>>>>> rama-ma
