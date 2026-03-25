--Examen UNIDAD 2 version B

--B1
SELECT *
FROM Clientes 

SELECT Num_Cli,Empresa,Rep_Cli,Limite_Credito
FROM Clientes AS c
WHERE Limite_Credito >= 40000 AND 
      Empresa like'%S.A%'
ORDER BY Limite_Credito DESC;

--B2

SELECT *
FROM Productos


SELECT Descripcion,Precio,Stock
FROM Productos AS p
WHERE Stock BETWEEN 10 AND 40  
AND Precio >=100 AND Precio <=5000

--B3 
SELECT *
FROM Pedidos
,Clientes

SELECT Num_Pedido,Fecha_Pedido,Empresa,Importe
FROM Pedidos  AS p
INNER JOIN Clientes AS c
ON c.Empresa = p.Cliente
WHERE Empresa like '[%Ltd%]'
ORDER BY Fecha_Pedido ASC;

 

--B4
SELECT Oficina,Ciudad,Region
FROM Representantes AS r
INNER JOIN Oficinas AS o
ON o.Ventas = r.Ventas AS [PromedioVentasRep]
WHERE Ventas 

