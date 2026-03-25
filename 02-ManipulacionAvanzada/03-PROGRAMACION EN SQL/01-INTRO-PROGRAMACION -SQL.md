# LENGUAJE TRANSACT-SQL(MICROSOFT SLQ SERVER  MSERVER)🐳
## FUNDAMENTOS PROGRAMABLES 

1. QUE ES LA PARTE PROGRAMABLE DE TRANSAC (T-SQL)?
  
  Es todo lo que permite : 
  - usar variables 
  - controlar el flujo por ejempl con un(if/el , while)  
  - crear procedimientos almacenados (store producers)
  - Disparadores (Triggers)
  - Crear funciones
  - Usar Transacciones 

Es coventir  SQL en lenguajes casi C/JAVA pero dentro del motor  de base de datos


2. VARIABLES🙆
  
  Una variable almacena un valor temporal

  ```sql

  /* Variables en Transac-SQL */

DECLARE @edad INT;
SET @edad = 21;
PRINT @edad

SELECT @edad AS [EDAD];

DECLARE @nombre AS VARCHAR(30)= 'San Gallardo';
SELECT @nombre  AS [Nombre];
SET @nombre = 'SAN ADONAI';
SELECT @nombre AS [Nombre];


/*EEJERCICIO 1
-DECLARAR EL VALOR 150 
-ASIGNE EL VALOR DE 150
-CALCULAR EL IVA (16)
-MOSTRAR TOTAL*/



/* DECLARE @precio MONEY; 
SET @precio = 150;
SELECT @precio AS [VALOR];

DECLARE @iva MONEY;
SET @iva = 16;
SELECT @iva AS [IVA]; */

DECLARE @precio MONEY = 150; 
DECLARE @iva DECIMAL(16);
DECLARE @total MONEY ;
SET @iva = @precio * 0.16;
SET @total = @precio + @iva;

SELECT @precio AS [PRECIO],
CONCAT ( '$', @iva) AS [IVA (16%)],
CONCAT ( '$', @total) AS [TOTAL];

```
3️⃣ IF/ELSE

DEFINICION

Permite ejecutar codigo segun condicion

 ```sql
DECLARE @edad INT = 18;
SET @edad =18;

IF NOT  @edad>=18;
    PRINT 'ERES MAYOR DE EDAD ',
ELSE 
    PRINT 'ERES MENOR DE EDAD';

-- DONDE SE DE UNA CALIFICACION > 7 APROVADO SI ES < REPROBADO


DECLARE @calificacion INT = 7;

IF @calificacion >= 7
    PRINT 'APROBADO';
ELSE
    PRINT 'REPROBADO';
GO

DECLARE @calificacion INT; 
SET @calificacion = 11;

IF @calificacion < 0 OR @calificacion > 10
    PRINT ' La calificación debe estar entre 0 y 10.';
ELSE IF @calificacion >= 7
    PRINT 'APROBADO';
ELSE
    PRINT 'REPROBADO';
GO

DECLARE @calif DECIMAL (10,2) =9.5;
IF @calif >=0 AND @calif<= 10
BEGIN
        IF @calif >= 7.0
        BEGIN 
        PRINT ('APROBADO');
    END 
    ELSE
    BEGIN
        PRINT ('REPROBADO');
    END
END
ELSE
BEGIN
    SELECT  CONCAT (@calif ,' fuera de rango') AS [RESPUESTA];
END
 ```

 4️⃣ WHILE (Ciclos)

 ```sql
DECLARE @limite int = 5;
DECLARE @i int =1;

WHILE (@i<= @limite)
BEGIN 
    PRINT CONCAT ('Numero: ', @i)
    SET @i=@i+1
END
```