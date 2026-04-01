# 📄 Documentación del Script SQL
## Procedimiento almacenado para registrar ventas usando un Table Type

---

## ✅ 1. Creación del tipo de tabla (`T_Agrega_Productos_Ventaa`)

Este tipo de tabla permite enviar una lista de productos y cantidades al procedimiento almacenado.

```sql
CREATE TYPE dbo.T_Agrega_Productos_Ventaa AS TABLE
(
    id_producto INT,    
    cantidad   INT
);
```
## ✅ 2. Creación / modificación del procedimiento almacenado usp_Agregar_ventas2

```sql
CREATE OR ALTER PROC usp_Agregar_ventas2
(
    @id_cliente NCHAR(5),
    @DetalleProductos dbo.T_Agrega_Productos_Ventaa READONLY
)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRAN;
```
## 2.1 Validación de productos inexistentes

```sql
       IF EXISTS (
    SELECT 1
    FROM @DetalleProductos T
    LEFT JOIN Cat_Producto  AS P ON T.id_producto = P.id_producto
    WHERE P.id_producto IS NULL
)
BEGIN
    ;THROW 50004,'Existen productos inválidos en el detalle.', 16;
    ROLLBACK;
    RETURN;
END
 ```
 ## 2.2 Insertar cabecera de venta
 
 ```sql
 INSERT INTO Tbl_Venta (id_cliente, fecha)
VALUES (@id_cliente, GETDATE());

DECLARE @IdVenta INT = SCOPE_IDENTITY();
  ```
          
## 2.3 Insertar detalle de venta

 ```sql
 INSERT INTO Tbl_Detalle_Venta (id_venta, id_producto, cantidad_vendida, precio_venta)
SELECT 
    @IdVenta,
    T.id_producto,
    T.cantidad,
    P.Precio
FROM @DetalleProductos AS T
INNER JOIN Cat_Producto P ON T.id_producto = P.id_producto;
  ```
  ## 2.4 Actualizar existencias

  ```sql    
UPDATE P
    SET P.Existencias = P.Existencias - T.cantidad
FROM Cat_Producto P
INNER JOIN @DetalleProductos AS T
    ON P.id_producto = T.id_producto;
  ```

  ## 2.5 Manejo de transacciones

  ```sql 
COMMIT;

    END TRY
    BEGIN CATCH
        ROLLBACK;
        THROW;
    END CATCH
END
  ```

  ## ✅ 3. Ejecución del procedimiento con datos ejemplo

  ```sql
  DECLARE @Items dbo.T_Agrega_Productos_Ventaa;

INSERT INTO @Items (id_producto, cantidad)
VALUES (1, 3),
       (6, 5),
       (7, 2);

EXEC usp_Agregar_ventas2 @DetalleProductos = @Items, @id_cliente = 'ALFKI';


    ```
