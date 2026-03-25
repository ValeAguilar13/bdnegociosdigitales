Relaciones de las tablas (PK y FK)
1. Tabla Representantes

PK:

Num_Empl

FK:

Oficina_Rep → referencia a Oficinas.Oficina

Jefe → referencia a Representantes.Num_Empl (auto relación)

Relaciones:

Un representante pertenece a una oficina.

Un representante puede tener un jefe que también es representante.

2. Tabla Oficinas

PK:

Oficina

FK:

Jef → referencia a Representantes.Num_Empl

Relaciones:

Cada oficina tiene un jefe, que es un representante.

3. Tabla Clientes

PK:

Num_Cli

FK:

Rep_Cli → referencia a Representantes.Num_Empl

Relaciones:

Cada cliente está asignado a un representante de ventas.

4. Tabla Pedidos

PK:

Num_Pedido

FK:

Cliente → referencia a Clientes.Num_Cli

Rep → referencia a Representantes.Num_Empl

(Fab, Producto) → referencia a Productos(Id_fab, Id_producto)

Relaciones:

Un pedido pertenece a un cliente.

Un pedido lo atiende un representante.

Un pedido contiene un producto.

5. Tabla Productos

PK (compuesta):

Id_fab

Id_producto

FK:

No tiene foráneas en el diagrama, pero es referenciada por Pedidos.

Relaciones:

Un producto puede aparecer en muchos pedidos.

Resumen rápido de relaciones
Tabla origen	FK	Tabla destino	PK
Representantes	Oficina_Rep	Oficinas	Oficina
Representantes	Jefe	Representantes	Num_Empl
Clientes	Rep_Cli	Representantes	Num_Empl
Pedidos	Cliente	Clientes	Num_Cli
Pedidos	Rep	Representantes	Num_Empl
Pedidos	Fab, Producto	Productos	Id_fab, Id_producto
Oficinas	Jef	Representantes	Num_Empl