#  Manual de Instalación  MySQL Workbench + Docker



## 1. Introducción

Este manual describe el procedimiento completo para instalar **MySQL Workbench**, desplegar un servidor **MySQL** mediante **Docker** y realizar las primeras operaciones de consulta y manipulación de datos utilizando el lenguaje **SQL**.

El objetivo es proporcionar una guía clara y estructurada que permita al usuario configurar un entorno funcional para el desarrollo, prueba y administración de bases de datos en un entorno local.



## 2. Alcance

Este manual aplica para sistemas operativos:

* Windows 10/11 (64 bits)

Está dirigido a estudiantes y desarrolladores que requieren administrar bases de datos MySQL en un entorno local utilizando contenedores Docker y una interfaz gráfica.

---

## 3. Requisitos del Sistema

Antes de comenzar, verifique que su equipo cumpla con los siguientes requisitos:

* Sistema operativo Windows 10/11 (64 bits)
* Conexión a Internet
* Permisos de administrador
* Docker Desktop instalado y en ejecución
* Espacio disponible en disco (mínimo 4 GB)

---

## 4. Definiciones y Conceptos Básicos

* **MySQL:** Sistema de gestión de bases de datos relacional de código abierto.
* **MySQL Workbench:** Herramienta gráfica para administrar bases de datos MySQL.
* **Docker:** Plataforma para ejecutar aplicaciones dentro de contenedores.
* **Contenedor:** Entorno aislado que ejecuta una aplicación con sus dependencias.
* **SQL:** Lenguaje estándar para la gestión y consulta de bases de datos.

---

## 5. Descarga del Instalador

1. Ubique el archivo:

```
mysql-installer-community-8.0.44.0.msi
```

2. Al descargar desde Google Drive, puede aparecer un aviso indicando que el archivo es demasiado grande para ser analizado.
3. Seleccione la opción **Descargar de todos modos** para continuar.
![componentes ](/img/descarga%20mys.png "componentes")
![componentes ](/img/desc.png "componentes")

## 6. Instalación de MySQL Workbench

1. Ejecute el instalador descargado.
2. En la pantalla de selección de tipo de configuración, elija:

```
Custom (Personalizada)
```
![componentes ](/img/cus.png "componentes")
3. En la lista de productos, despliegue:

```
Applications > MySQL Workbench > MySQL Workbench 8.0
```

4. Seleccione la versión de **64 bits**.
5. Presione la flecha verde para moverla a la sección:

```
Products To Be Installed
```
![componentes ](/img/flech.png "componentes")

6. Haga clic en **Execute** para iniciar la instalación.
7. Espere a que finalice el proceso y cierre el instalador.

![componentes ](/img/exec.png "componentes")

## 7. Despliegue del Servidor MySQL con Docker

### 7.1 Creación del Contenedor

1. Abra su terminal (por ejemplo, **Git Bash** o **PowerShell**).
2. Ejecute el siguiente comando:

```bash
docker run --name mysqlev -p 3341:3306 -v vol-mysqlev:/var/lib/mysql -e MYSQL_ROOT_PASSWORD=123456 -d mysql
```
![componentes ](/img/contene.png"componentes")
### 7.2 Verificación del Contenedor

1. Abra **Docker Desktop**.
2. Verifique que el contenedor llamado:

```
mysqlev
```

aparezca con el estado **Running** (indicador verde).

![componentes ](/img/contenecheck.png "componentes")

3. Confirme que el puerto local **3341** esté mapeado al puerto **3306** del contenedor.



## 8. Configuración de la Conexión en MySQL Workbench

1. Abra **MySQL Workbench**.
2. En la pantalla principal, haga clic en **+** para crear una nueva conexión.
![componentes ](/img/conec.png "componentes")

### Parámetros de Conexión

Configure los campos de la siguiente manera:

* **Connection Name:** MysqlEV
* **Hostname:** 127.0.0.1
* **Port:** 3341
* **Username:** root
![componentes ](/img/dats.png "componentes")
3. Haga clic en **Test Connection**.
4. Ingrese la contraseña configurada en el contenedor:

```
123456
```
![componentes ](/img/contra.png "componentes")

5. Si la configuración es correcta, se mostrará un mensaje confirmando que la conexión se estableció exitosamente.
![componentes ](/img/exito.png "componentes")


## 9. Ejecución y Consultas SQL
![componentes ](/img/consultaa.png "componentes")
### 9.1 Acceso a la Instancia

1. Seleccione la conexión **MysqlEV** en la pantalla de bienvenida.
2. Se abrirá el editor de consultas SQL.
![componentes ](/img/codigo.png "componentes")
### 9.2 Ejecución de Scripts

Para ejecutar scripts de inserción de datos masivos o creación de tablas:

1. Pegue el código SQL en el editor.
2. Presione el botón **Execute** (icono de rayo).
3. Revise los resultados en el panel inferior:

```
Action Output
```

### 9.3 Consultas Básicas

Ejecute los siguientes comandos para visualizar información:

```sql
SELECT * FROM Products;
```

Muestra el contenido de la tabla de productos.

```sql
SELECT * FROM Orders;
```

Muestra la tabla de órdenes con fechas e identificadores asociados.
![componentes ](/img/con1.png "componentes")
![componentes ](/img/con2.png "componentes")
