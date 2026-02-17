# Documentacion de comandos de contenedores Docker para SGBD

## Comando de contenedor sin voumen 

``` shell
docker run -e "ACCEPT_EULA=Y" -e "MSSQL_SA_PASSWORD=P@ssw0rd" \
   -p 1435:1433 --name mysqlserver \
   -d \
   mcr.microsoft.com/mssql/server:2019-latest

   ```
   ## comando para contenedor  de SQLSERVER  con volumen

   ``` shell
docker run -e "ACCEPT_EULA=Y" -e "MSSQL_SA_PASSWORD=P@ssw0rd" \
   -p 1435:1433 --name mysqlserver \
   -v volume-mssqlevnd:/var/opt/mssql \
   -d \
   mcr.microsoft.com/mssql/server:2019-latest

   ```

CREATE DATABASE bdevnd;
GO

USE bdevnd;
GO
CREATE TABLE tbl1(
id int not null IDENTITY (1,1),
nombre NVARCHAR(20) not null,
CONSTRAINT pk_tbl1
PRIMARY KEY (id)
);
GO

INSERT INTO tbl1
VALUES ('Docker'),
       ('Git'),
       ('GitHub'),
       ('Postgres');
GO

SELECT *
FROM tbl1;

SELECT nombre
FROM tbl1;