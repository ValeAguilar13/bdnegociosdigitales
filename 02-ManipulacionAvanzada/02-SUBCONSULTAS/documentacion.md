# ¿que es una subconsulta?

Una subconsulta (Subquery) es un SELECT dentro de otro SELECT. Puede devolver: 
1. Un solo valor(escalar)
1. Una Lista de valores(una columna, varias filas)
1. Una Tabla(varias tablas y o varias filas)
1. Según lo que decuelva se elige el operador correcto(=,IN,EXISTS, etc).

una subconsulta es una consulta anidada dentro de otra consulta  que permite resolver problemas en varios niveles  de información

```
Dependiendo de donde se coloque y que retorne , cambia su comportamiento

```

5 grandes formas de usarlas :
 
 1. subconsultas escalares
 2. Sub consultas con IN,ANY, ALL
 3. Subconsultas correlacionadas
 4. Subconsultas en select
 5. Subconsultas de FROM (Tablas derivadas)


 ##  1. Escalares 

 Devuelven un unico valor , se pueden utilizar con operadores = , >,<.

 ejemplo

```sql
 SELECT *
FROM pedidos
WHERE total=(SELECT MAX(total)
FROM pedidos
);

```
## 2. Sub consultas con IN,ANY, ALL
devuelve varios valores con una sola conlumna (IN)

--la clausula in

> SELECCIONAR CLIENTES QUE AN HECHO PEDIDOS
```SQL


SELECT id_cliente
FROM pedidos


SELECT *
FROM clientes 
WHERE id_cliente IN (SELECT id_cliente
FROM pedidos)

SELECT DISTINCT c.id_cliente,c.nombre, c.ciudad
FROM clientes AS c
INNER JOIN pedidos AS p
ON c.id_cliente = p.id_cliente;

--CIENTES QUE AN HECHO PEDIDOS  MAYORES  A 800
--subconsulta
SELECT id_cliente
FROM pedidos
WHERE total > 800;

--consulta principal
SELECT *
FROM pedidos
WHERE  id_cliente IN (SELECT id_cliente
FROM pedidos
WHERE total > 800) ;

SELECT *
FROM pedidos
WHERE id_pedido IN (1,3,1)
OR total > 800;


--mostrar los clientes de la cdmx que an hecho pedidos 

SELECT id_cliente
FROM pedidos

SELECT *
FROM clientes 
WHERE ciudad= 'CDMX'
AND id_cliente IN (SELECT id_cliente
FROM pedidos)

--SELECCIONAR CLIENTES QUE NO AN HECHO PEDIDOS 
SELECT c.id_cliente, c. nombre, c.ciudad
FROM pedidos AS p
RIGHT JOIN clientes AS c 
ON p.id_cliente = c.id_cliente
WHERE p.id_cliente IS NULL;


SELECT *
FROM clientes 
WHERE id_cliente IN (
    SELECT id_cliente
    FROM pedidos
);

--seleccionar pedidos de clientes de monterrey

SELECT *
FROM clientes 
WHERE ciudad= 'Monterrey'
AND id_cliente IN (SELECT id_cliente
FROM pedidos)


SELECT id_cliente
FROM clientes 
WHERE ciudad= 'Monterrey'


SELECT * 
FROM pedidos
WHERE  id_cliente IN (SELECT id_cliente
FROM clientes 
WHERE ciudad= 'Monterrey')
```

> CLAUSULA ANY

compara un valor  contra una lista
la condicion se cumple  si se cumple con ALMENOS UNO

```SQL
valor > ANY(subconsulta)
```
> ES DECIR: MAYOR QUE AL MENOS  UNO DE LOS VALORES 

- seleccionar pedidos mayores  que algun pedido de luis(id_cliente=2)

```sql

--subconsulta
SELECT total
FROM pedidos 
WHERE  id_cliente =  2


--consulta principal
SELECT *
FROM pedidos 
WHERE total> ANY (SELECT total
FROM pedidos 
WHERE  id_cliente =2)

--seleccionar los pedidos mayores (total) de algun pedido de Ana
SELECT total 
FROM pedidos
WHERE id _cliente = 1

SELECT *
FROM pedidos 
WHERE total> ANY (SELECT total
FROM pedidos 
WHERE  id_cliente =1)



SELECT total
FROM clientes 
WHERE id_cliente =1


SELECT*
FROM pedidos 
WHERE total > ANY (
SELECT total
FROM pedidos 
WHERE id_cliente =1
);

--seleccionar los pedidos mayores algun pedido superior (total) a 500
SELECT *
FROM pedidos
WHERE  total > ANY (SELECT total
FROM pedidos
WHERE total > 500) ;

--SUBCONSULTA
SELECT total
FROM pedidos
WHERE total >500

--CONSULTA PRINCIPAL
SELECT *
FROM pedidos
WHERE total > ANY (SELECT total
FROM pedidos
WHERE total =500)
```
## Clausula ALL

se cumple contra todos los valores

```sql
valor > ALL (Subconsulta)
```
Significa
-Mayor que todos los valores

-- seleccionar los pedidos donde el total sea mayor a todos los pedidos de luis 
```sql
SELECT total
FROM clientes 
WHERE id_cliente=2;

SELECT*
FROM pedidos 
WHERE total > ALL 
    ( SELECT total
    FROM clientes 
    WHERE id_cliente = 2);


    --seleccionara todos los clientes donde su id sea menor que todos  los clietes de la cdmx
  SELECT id_cliente
    FROM clientes
    WHERE ciudad = 'CDMX'


    SELECT *
FROM clientes
WHERE id_cliente < ALL (
    SELECT id_cliente
    FROM clientes
    WHERE ciudad = 'CDMX'
);
```
## Subconsulta correlacionada 
 >Una subconsulta correlacionada depende de la fila actual de la consulta actual y se ejecuta una vez por cada fila

 ---
 1. Seleccionar los clientes cuyo total de compras sea mayor a 1000

 cliente FK-CLIENTE 
 PRODUCTOS FK- ID FB a pedidos 