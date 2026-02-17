# Guía de Instalación de Docker Desktop en Windows

Este documento describe el proceso paso a paso para instalar y configurar **Docker Desktop** en un entorno **Windows**, basándose en el flujo de configuración estándar y la resolución de dependencias de **WSL (Windows Subsystem for Linux)**.


##  Requisitos Previos

Antes de comenzar, asegúrate de cumplir con los siguientes requisitos:

* **Sistema Operativo:** Windows 10/11 (64 bits)
* **Virtualización:** Habilitada en la BIOS/UEFI
* **Espacio en disco:** Mínimo 4 GB libres



##  Pasos de Instalación

### 1. Aceptación de Términos y Condiciones

Al abrir el instalador por primera vez, se mostrará el **Docker Subscription Service Agreement**.


Haz clic en **Accept** para continuar con la instalación.



### 2. Configuración Inicial (Pantalla de Bienvenida)

Docker solicitará que selecciones el tipo de uso:

* **Work (Trabajo):** Para cuentas corporativas o empresariales.
* **Personal:** Para proyectos propios, aprendizaje o uso individual.

> **Tip:** Puedes hacer clic en **Skip** (Omitir) en la esquina superior derecha si no deseas iniciar sesión o crear una cuenta en este momento.

---

### 3. Actualización de WSL (Paso Crítico)

Docker Desktop requiere que **WSL** esté actualizado. Si el sistema detecta una versión antigua, aparecerá un mensaje solicitando la actualización.

#### Acción

1. Abre **CMD** o **PowerShell** como administrador.
2. Ejecuta el siguiente comando:

```bash
wsl --update
```

3. Espera a que la terminal confirme que la versión más reciente de WSL está instalada.
4. Regresa a Docker Desktop y haz clic en **Restart**.


### 4. Inicio del Motor de Docker

Después de resolver las dependencias, aparecerá el mensaje:

> **Starting the Docker Engine...**

Este proceso puede tardar algunos minutos la primera vez mientras se configuran los servicios internos.



##  Verificación de la Instalación

Cuando Docker Desktop esté listo, se mostrará la pantalla principal con el menú lateral:

* Containers
* Images
* Volumes
* Settings

Para verificar desde la terminal:

```bash
docker --version
```

Deberías obtener una salida similar a:

```
Docker version 27.x.x, build xxxxxxx
```


## Primeros Pasos Sugeridos

Si eres nuevo en Docker, la interfaz incluye tutoriales rápidos:

* **What is a container? (5 min):** Introducción a los conceptos básicos de contenedores.
* **How do I run a container? (6 min):** Ejecución del primer contenedor con `docker run`.

## 🛠 Solución de Problemas Comunes

### Error: "Virtualization not enabled"

* Accede a la **BIOS/UEFI** de tu computadora.
* Habilita la opción **Intel VT-x** o **AMD-V** según tu procesador.

### Docker se queda en "Starting" indefinidamente

* Verifica que no haya un firewall o antivirus bloqueando Docker.
* Confirma que el comando `wsl --update` se ejecutó correctamente.
* Reinicia el sistema e intenta nuevamente.



## Conclusión

Docker Desktop permite ejecutar aplicaciones en contenedores de manera eficiente y segura en Windows. Una instalación correcta y la configuración adecuada de WSL garantizan un entorno estable para el desarrollo y la prueba de software.


