/* STORED PROCEDURES */

CREATE DATABASE bdstored;
GO

USE bdstored;
GO



-- EJEMPLO SIMPLE
CREATE PROCEDURE usp_Mensaje_Saludar
-- no tendra parametros
AS
BEGIN
    PRINT 'Hola mundo TRANSAC SQL desde SQ SERVER';
END;
GO

-- ejecutar
EXECUTE usp_Mensaje_Saludar;
GO

CREATE PROC usp_Mensaje_Saludar2
-- no tendra parametros
AS
BEGIN
    PRINT 'Hola mundo Ing en TI';
END;
GO
-- EJECUTAR
EXEC usp_Mensaje_Saludar2;

GO

CREATE OR  ALTER PROC usp_Mensaje_Saludar3
-- no tendra parametros
AS
BEGIN
    PRINT 'Hola mundo ENVD';
END;
GO
-- EJECUTAR
EXEC usp_Mensaje_Saludar3;

-- ELIMINAR UN SP 
DROP PROCEDURE usp_Mensaje_Saludar3 
GO

-- crear un SP QUE DEMUESTRE LA FECHA ACTUAL DEL SISTEMA 

CREATE OR ALTER PROC usp_Servidor_FechaActual

AS
BEGIN
    SELECT CAST(GETDATE () AS DATE)  AS [FECHA DEL SISTEMA ] 
END;
GO
-- EJECUTAR
EXEC usp_Servidor_FechaActual
GO

--crear un stored procedures que muestre el nombre de la base de datos usando la funcion (DB_NAME())

CREATE OR ALTER PROC usp_Mostrar_NombreBD
AS
BEGIN
    SELECT DB_NAME() AS NombreBaseDeDatos;
END;
GO

-- ejecutar 
EXEC usp_Mostrar_NombreBD;
GO

CREATE OR ALTER PROC usp_Dbname_get
AS
BEGIN
    SELECT 
    HOST_NAME() AS [MACHINE], 
    SUSER_SNAME() AS [SQL USER],
    SYSTEM_USER  AS [SYSTEMUSER],
    DB_NAME() AS [DATABASE NAME],
    APP_NAME() AS [APLICATION];
END;
GO

EXEC usp_Dbname_get;
GO

/* STORED PROCEDURES CON PARAMETROS  */

CREATE OR ALTER PROC  usp_persona_saludar
    @nombre VARCHAR (50) --PARAMETRO DE ENTRADA
AS
BEGIN
    PRINT 'Hola' + @nombre;
END;
GO

EXEC usp_persona_saludar  'Israel';
EXEC usp_persona_saludar   'Artemio';
EXEC usp_persona_saludar 'Irais';
EXEC usp_persona_saludar  @nombre = 'Brayan';

DECLARE @name VARCHAR(50);
SET @name = 'yael';

EXEC usp_persona_saludar  @name
GO

--TODO EJEMPLO CONSULTA ,VAMOS A CREAR UNA TABALA DE COSTUMER BASADA EN NORTHWIN


SELECT CustomerID, CompanyName
INTO Customers
FROM NORTHWND.dbo.Customers;


 SELECT *
 FROM Customers;

 --crear un sp que busque un cliente en especifico

 CREATE OR ALTER PROC spu_Customer_buscar
    @id NVARCHAR(10)
AS
BEGIN
    SET @id= TRIM(@id)
    IF LEN(@id)<=0  OR LEN(@id) >5
    BEGIN
        PRINT 'EL ID DEBE ESTAR EN EL RANGO DE 1 A 5 DE TAMAÑO';
        RETURN;
    END;

    IF  EXISTS (SELECT 1 FROM Customers WHERE CustomersID  = @id )
   BEGIN 
        SELECT 
        CustomerID AS [Número],
        CompanyName AS [Cliente]
    FROM Customers
    WHERE CustomerID = @id;
   END
ELSE 
    PRINT 'EL CLIENTE NO EXISTE EN LA BD'
END;

GO

EXECUTE spu_Customer_buscar 'YUT T';

SELECT 1
FROM Customers


SELECT 1
FROM 
WHERE  EXISTS (
    SELECT 1
    FROM Customers
    WHERE CustomerID = 'ANTONI'
);
GO
-- JERCICIOS CREAR UN SP QUE RECIBA UN NUMERO Y QUE VERIFIQUE QUE NO SEA NEGATIVO SI ES NEGATIVO , IMPRIMIR VALOR NO VALIDO Y SI NO MULTIPLICARLO POR 5 Y MOSTRARLO 
-- PARA MOSTRARLO USAR UN SELECT

CREATE OR ALTER PROC usp_numero_multiplicar 
@number INT 
AS
BEGIN
    IF @number<=0
    BEGIN
        PRINT 'El numero no puede ser negativo ni cero'
        RETURN;
    END
    SELECT (@number * 5) AS [OPERACION]
END;
GO

EXEC usp_numero_multiplicar -34;
EXEC usp_numero_multiplicar 0;
EXEC usp_numero_multiplicar 5;

GO


--CREAR UN SP QUE RECIBA UN NOMBRE Y LO IMPRIMA EN MAYUSCULAS

CREATE OR ALTER PROC ups_nombre_mayusculas
@name VARCHAR(15)
AS
BEGIN
    SELECT UPPER(@name) AS [NAME]
END;
GO

EXEC ups_nombre_mayusculas 'valeria';
GO

/*PARAMETROS DE SALIDA*/

CREATE OR ALTER PROC spu_numeros_sumar
@a INT,
@b INT,
@resultado INT OUTPUT
AS
BEGIN
    SET @resultado= @a + @b
END;
GO

DECLARE @res INT;
EXEC spu_numeros_sumar 5,7,@res OUTPUT;
SELECT @res AS [RESULTADO]
GO

CREATE OR ALTER PROC spu_numeros_sumar2
@a INT,
@b INT,
@resultado INT OUTPUT
AS
BEGIN
    SELECT @resultado= @a + @b
END;
GO

DECLARE @res INT;
EXEC spu_numeros_sumar2 5,7,@res OUTPUT;
SELECT @res AS [RESULTADO]
GO

--CREAR UN SP QUE DEVUELVA EL AREA DEL CIRCULO 

CREATE OR ALTER PROC usp_area_circulo
@radio DECIMAL(10,2),
@area DECIMAL(10,2) OUTPUT
AS
BEGIN
    --SET @area=PI() * @radio * @radio
     SET @area=PI() * POWER(@radio, 2);
END;
GO

DECLARE @r DECIMAL(10,2);
EXEC usp_area_circulo 2.4, @r OUTPUT;
SELECT @r AS [AREA_DEL_CIRCULO];
GO

--CREAR UN SP QUE RECIBA UN ID DEL CLIENTE Y DEVUELVA  EL NOMBRE
CREATE OR ALTER PROC spu_cliente_optener
@id NCHAR(10),
@name NVARCHAR(40) OUTPUT
AS
BEGIN
    IF LEN(@id) > 5
    BEGIN
    IF EXISTS (SELECT 1 FROM CUSTOMERS WHERE CustomerID=@id)
    BEGIN
        SELECT @name = CompanyName 
        FROM Customers
        WHERE CustomerID = @id;
        RETURN;
    END
    PRINT 'EL CUSTOMER NO EXISTE';
    RETURN;
    END;
    PRINT 'EL ID DEBE SER  DE TAMAÑO 5'
END;
GO

DECLARE @name NVARCHAR(40)
EXEC spu_cliente_optener 'AJOUT',@name OUTPUT;
SELECT @name AS [NOMBRE DEL CLIENTE ];

SELECT *
FROM Customers;

/* CASE */

CREATE OR ALTER PROC spu_evaluar_calififcacion

@calif INT
AS
BEGIN
    SELECT
    CASE 
        WHEN @calif >=90 THEN 'EXCELENTE'
        WHEN @calif >=70 THEN 'APROBADO'
        WHEN @calif >=60 THEN 'REGULAR'
        ELSE 'NO ACREDITADO'
    END AS [RESULTADO];
END;

EXEC spu_evaluar_calififcacion 100;
EXEC spu_evaluar_calififcacion 75;
EXEC spu_evaluar_calififcacion 65;
EXEC spu_evaluar_calififcacion 55;
GO
--CASE DENTRO DE UN SELECT CASO REAL 

USE NORTHWND;
CREATE TABLE  bdstored.dbo.Productos
(
    nombre VARCHAR(50),
    precio MONEY

);
--inserta los dstos basados en la consulta (select)

INSERT INTO bdstored.dbo.Productos
SELECT ProductName,UnitPrice
 FROM NORTHWND.dbo.Products;



 SELECT nombre, 
        precio,
        CASE 
            WHEN precio >=200 THEN 'CARO'
            WHEN precio >=100 THEN 'PRECIO MEDIO'
            ELSE 'BARATO'
        END AS [CATEGORIA]
 FROM bdstored.dbo.Productos;

--SELECCIONA LOS CLIENTES CON SU NOMBRE CON SU NOMBRE , PAIS, CIUDAD Y REGION 
--(LOS VALORES NULOS , VISAULIAZALOS CON LA LEYENDA SIN REGION ), ADEMAS QUIERO QUE TODO ESTE EN MAYUSCULAS
USE NORTHWND;
CREATE OR ALTER VIEW vw_buena
AS
 SELECT UPPER(CompanyName) AS  [COMPANIA],
        UPPER (c.Country) AS [PAIS],
        UPPER(c.City) AS [CIUDAD],
        UPPER(c.Region) AS [ REGION],
        UPPER(ISNULL (c.Region,'sin region')) AS [REGION LIMPIA],
        UPPER(CONCAT(e.FirstName,'', e.LastName)) AS[FULLNAME],
        ROUND(SUM(od.Quantity * od.UnitPrice),2) AS [TOTAL],
        CASE
        WHEN SUM(od.Quantity * od.UnitPrice) >=30000 AND SUM(od.Quantity * od.UnitPrice)<= 50000 THEN 'GOLD'
        WHEN SUM(od.Quantity * od.UnitPrice) >=10000 AND SUM(od.Quantity * od.UnitPrice)<30000 THEN 'SILVER'
        ELSE 'BRONCE'
       END AS [MEDALLON] 
 FROM NORTHWND.dbo.Customers AS c
 INNER JOIN 
 NORTHWND.dbo.Orders AS o 
 ON c.CustomerID = o.CustomerID
 INNER JOIN [Order Details] AS od
 ON o.OrderID = od.OrderID
 INNER JOIN Employees AS e  
 ON e.EmployeeID = o.EmployeeID
 GROUP BY c.CompanyName, c.Country, c.City,c.Region, CONCAT(e.FirstName,'', e.LastName);
---------------------------------------------------------------------------------------------------------------
SELECT UPPER(CompanyName) AS  [COMPANIA],
        UPPER (c.Country) AS [PAIS],
        UPPER(c.City) AS [CIUDAD],
        UPPER(c.Region) AS [ REGION],
        UPPER(ISNULL (c.Region,'sin region')) AS [REGION LIMPIA],
        UPPER(CONCAT(e.FirstName,'', e.LastName)) AS[FULLNAME],
        ROUND(SUM(od.Quantity * od.UnitPrice),2) AS [TOTAL],
        CASE
        WHEN SUM(od.Quantity * od.UnitPrice) >=30000 AND SUM(od.Quantity * od.UnitPrice)<= 50000 THEN 'GOLD'
        WHEN SUM(od.Quantity * od.UnitPrice) >=10000 AND SUM(od.Quantity * od.UnitPrice)<30000 THEN 'SILVER'
        ELSE 'BRONCE'
       END AS [MEDALLON] 
 FROM NORTHWND.dbo.Customers AS c
 INNER JOIN 
 NORTHWND.dbo.Orders AS o 
 ON c.CustomerID = o.CustomerID
 INNER JOIN [Order Details] AS od
 ON o.OrderID = od.OrderID
 INNER JOIN Employees AS e  
 ON e.EmployeeID = o.EmployeeID
 WHERE CONCAT(e.FirstName,'', e.LastName) = UPPER('ANDREWFULLER')
 AND UPPER(ISNULL (c.Region,'sin region')) = UPPER('Sin Region')
 GROUP BY c.CompanyName, c.Country, c.City,c.Region, CONCAT(e.FirstName,'', e.LastName)
 ORDER BY FULLNAME ASC ,[TOTAL] DESC;

CREATE OR ALTER PROC spu_informe_cliemtes_empleados
@nombre VARCHAR(50),
@region VARCHAR(50),
AS
BEGIN
    SELECT*
    FROM vw_buena
    WHERE FULLNAME = @nombre
    AND [REGION LIMPIA] = @region;
END;

EXEC spu_informe_cliemtes_empleados'ANDREWFULLER' ,'sin region'

/* -------------------MANEJO DE ERRORES CON TRY..CATCH------------*/
--SIN TRY...CATCH
SELECT 10/0;


-- CON TRY... CATCH

BEGIN TRY
    SELECT 10/0;
END TRY
BEGIN CATCH
    PRINT 'OCURRIO UN ERROR';
END CATCH;
GO

-- EJEMPLO DE USO DE FUNCIONES PARA OBTENER INFORMACION DEL ERROR

BEGIN TRY
    SELECT 10/0;
END TRY
BEGIN CATCH
    PRINT 'MENSAJE:' + ERROR_MENSSAGE();
    PRINT 'NUMERO DE ERROR:' + CAST(ERROR_NUMBER() AS VARCHAR);
    PRINT 'LINEA DE ERROR: ' + CAST(ERROR_LINE() AS VARCHAR);
    PRINT 'ESTADO DEL ERROR: ' + CAST(ERROR_SATATE() AS VARCHAR);
    
END CATCH;
GO

CREATE TABLE clientes(
    id int PRIMARY KEY,
    nombre VARCHAR(35)
);

INSERT INTO clientes
VALUES(1,'PANFILO');
GO

BEGIN TRY

    INSERT INTO clientes
    VALUES(1,'EUSTACIO');

END TRY
BEGIN CATCH
    PRINT 'ERROR AL INSERTAR: ' +  ERROR_MENSSAGE();
    PRINT 'ERROR EN LA LINEA: ' +  CAST(ERROR_LINE() AS VARCHAR);
  
END CATCH

GO

BEGIN TRANSACTION;
    INSERT INTO clientes
VALUES(3,'americo angel');

COMMIT;
ROLLBACK;

--- ejemplo de uso de transaciiiones junto con el try...catch
BEGIN TRY
    BEGIN TRANSACTION;

    INSERT INTO clientes 
    VALUES(3,'VOLDERABANO');
    INSERT INTO clientes 
    VALUES(4,'ROLES ALINA');
    COMMIT;
END TRY
BEGIN  CATCH
    IF @@TRANCOUNT > 1
BEGIN
    ROLLBACK;
END
    PRINT 'SE HIZO ROLLBACK POR ERROR';
    PRINT 'ERROR: ' + ERROR_MESSAGE();
END CATCH
GO
-- CREAR UN STORE PROCEDURE (SP) QUE INSERTE UN CLIENTE , CON LAS VALIDACIONES 
-- NESECITARAS 

CREATE OR ALTER PROC usp_insertar_cliente
 @id INT ,
 @nombre VARCHAR(35)
AS 
BEGIN

    BEGIN TRY
        BEGIN TRANSACTION;
        INSERT INTO clientes
         VALUES (@id, @nombre);

        COMMIT;
        PRINT 'CLIENTE INSERTADO';
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 1
        BEGIN
        ROLLBACK;
        END
        PRINT 'ERROR: ' + ERROR_MESSAGE();
    END CATCH
END;
GO
-- CAMBIAR O ALTERAR DATOS DE UNA TABLA
UPDATE clientes 
SET nombre = 'VALDERABANO'
WHERE id=3;
IF @@ROWCOUNT <1
BEGIN
    PRINT @@ROWCOUNT;
    PRINT 'NO EXITE EL CLIENTE ';
END
ELSE
    PRINT 'CLIENTE ATUALIZADO';

 CREATE TABLE teams
 (
    id INT NOT NULL IDENTITY PRIMARY KEY,
    nombre NVARCHAR(15)
 );

 INSERT INTO teams(nombre)
 VALUES('CHAFA AZUL');

 DECLARE @id_insertado INT 
 SET @id_insertado = @@IDENTITY
 PRINT 'ID INSERTADO: ' + CAST( @id_insertado AS VARCHAR);
 SELECT @id_insertado = @@IDENTITY
 PRINT 'IDINSERTADO FORMA 2' + CAST(@id_insertado AS VARCHAR);


 INSERT INTO teams(nombre)
 VALUES('AGUILAS');
-- FORMA DE INSERTAR UN IDENTITY FORMA 2

 DECLARE @id_insertado2 INT 
 SET @id_insertado2 = SCOPE_IDENTITY();
 PRINT 'ID INSERTADO: ' + CAST( @id_insertado2 AS VARCHAR);
 SELECT @id_insertado2 = SCOPE_IDENTITY();
 PRINT 'IDINSERTADO FORMA 2' + CAST(@id_insertado2 AS VARCHAR);

SELECT * FROM teams;

SELECT *
FROM clientes;