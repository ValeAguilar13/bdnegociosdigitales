#  Manual de Instalación SQL Server 2022 Developer Edition



## 1. Introducción

Este manual documenta la configuración aplicada durante la instalación de la **instancia local de SQL Server 2022 Developer Edition**, basada en las imágenes y parámetros de referencia proporcionados. El objetivo es dejar un registro técnico claro del entorno configurado, útil para fines académicos, de soporte y de replicación del sistema en otros equipos.



## 2. Información de la Edición

* **Edición instalada:** Developer Edition (gratuita para desarrollo y pruebas)
* **Versión:** Microsoft SQL Server 2022

![componentes ](/img/editio.jpeg "componentes")

## 3. Configuración del Sistema

Durante el proceso de instalación, el asistente ejecutó el chequeo automático de reglas del sistema (*Install Rules*), validando los siguientes componentes:

* **Registro de SQL Server:** Correcto
* **Controlador de Dominio:** Correcto
* **.NET Framework:** Versión 4.7.2 o superior detectada
* **Firewall de Windows:** Advertencia (*Warning*)
![componentes ](/img/rules.jpeg "componentes")
### Nota Importante

Para permitir acceso remoto a la base de datos, es necesario crear una regla de entrada en el Firewall de Windows que habilite el **puerto TCP 1433**.



## 4. Características Seleccionadas (Features)

Se instalaron los componentes esenciales para un entorno de desarrollo de bases de datos:

* **Database Engine Services**
  Motor principal de la base de datos, encargado del almacenamiento, procesamiento y recuperación de la información.

* **SQL Server Replication**
  Soporte para la replicación de datos entre servidores o instancias.

* **Ruta de instalación:**

  ```
  C:\Program Files\Microsoft SQL Server\
  ```
![componentes ](/img/feature.jpeg "componentes")


## 5. Configuración de la Instancia

* **Tipo de instancia:** Instancia predeterminada (*Default Instance*)
* **Instance ID:** MSSQLSERVER

Esta configuración permite conectarse al servidor utilizando únicamente el nombre del equipo o `localhost`, sin necesidad de especificar una instancia adicional.
![componentes ](/img/azure.jpeg "componentes")

![componentes ](/img/default.jpeg "componentes")
## 6. Seguridad y Cuentas de Servicio

### 6.1 Servicios del Sistema

* **SQL Server Database Engine:**
  Configurado para inicio **Automático** al arrancar el sistema.

* **SQL Server Browser:**
  Deshabilitado por defecto para mejorar la seguridad.

### 6.2 Modo de Autenticación

Se configuró el servidor en **Modo Mixto (Mixed Mode)**, lo que permite:

* Acceso mediante **Windows Authentication**
* Acceso mediante **SQL Server Authentication** (usuario `sa`)
![componentes ](/img/serverconfiguration.jpeg "componentes")
### 6.3 Administrador del Sistema

* **Usuario agregado como administrador:**
  `user\vale`

Este usuario cuenta con privilegios totales para la administración del servidor y las bases de datos.

![componentes ](/img/adminsis.jpeg "componentes")

## 7. Estado Final de la Instalación

La instalación concluyó de manera exitosa con el estado:

* **Resultado:** Succeeded

El archivo de resumen (*Summary Log*) fue almacenado en la ruta de *Bootstrap* correspondiente a:

* **Microsoft SQL Server 160**

Este archivo puede utilizarse para auditoría o solución de problemas posteriores.

![componentes ](/img/complete%20.jpeg "componentes")

## 8. Próximos Pasos Recomendados

### 8.1 Instalación de la Interfaz Gráfica

Para administrar visualmente la base de datos y ejecutar consultas SQL, se recomienda instalar:
![componentes ](/img/medios.jpeg "componentes")

* **SQL Server Management Studio (SSMS)**

Disponible en el sitio oficial de Microsoft:

```
https://learn.microsoft.com/sql/ssms/download-sql-server-management-studio-ssms
```
![componentes ](/img/dowlong.jpeg "componentes")

### 8.2 Conexión Inicial al Servidor

1. Abra **SQL Server Management Studio (SSMS)**.
2. En el campo **Server Name**, escriba:

   * `.` o
   * `localhost`
3. En **Authentication**, seleccione:

   * **Windows Authentication**
4. Presione **Connect**.

Si la conexión se establece correctamente, el servidor estará listo para crear bases de datos y ejecutar consultas SQL.

![componentes ](/img/instalar.jpeg "componentes")

## 9. Conclusión

La instalación de **SQL Server 2022 Developer Edition** se realizó con éxito, quedando configurada como un entorno funcional para el desarrollo, administración y prueba de bases de datos. La correcta aplicación de las configuraciones de seguridad y autenticación garantiza un acceso controlado y un uso adecuado del sistema.


