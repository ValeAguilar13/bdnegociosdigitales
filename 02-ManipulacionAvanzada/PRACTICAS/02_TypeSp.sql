USE bdPracticas1;
GO

---  tabla type--------------------------

CREATE TYPE dbo.T_Agrega_Productos_Ventaa AS TABLE
(
    id_producto INT,    
    cantidad   INT
);
GO
--- crear el sp para agregar productos a una venta utilizando la tabla type creada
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


        -- 1. Detectar productos no existentes (LEFT JOIN)
     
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

       
        -- 2. Insertar cabecera de venta
     
        INSERT INTO Tbl_Venta (id_cliente, fecha)
        VALUES (@id_cliente, GETDATE());

        DECLARE @IdVenta INT = SCOPE_IDENTITY();

        -- 3. Insertar detalle (INNER JOIN para asegurar productos válidos)
     
        INSERT INTO Tbl_Detalle_Venta (id_venta, id_producto, cantidad_vendida, precio_venta)
        SELECT 
            @IdVenta,
            T.id_producto,
            T.cantidad,
            P.Precio
        FROM @DetalleProductos AS T
        INNER JOIN Cat_Producto P ON T.id_producto = P.id_producto;

     
        -- 4. Actualizar inventario (INNER JOIN)
        
        UPDATE P
            SET P.Existencias = P.Existencias - T.cantidad
        FROM Cat_Producto P
        INNER JOIN @DetalleProductos AS T
            ON P.id_producto = T.id_producto;

        COMMIT;

    END TRY
    BEGIN CATCH
        ROLLBACK;
        THROW;
    END CATCH
END
GO

DECLARE @Items dbo.T_Agrega_Productos_Ventaa; ;

INSERT INTO @Items (id_producto, cantidad)
VALUES (1, 3),
       (6, 5),
       (7, 2);

EXEC usp_Agregar_ventas2 @DetalleProductos = @Items, @id_cliente = 'ALFKI';


SELECT * FROM Cat_Producto;
SELECT * FROM Cat_Cliente;
SELECT * FROM Tbl_Venta;    
SELECT * FROM Tbl_Detalle_Venta;

