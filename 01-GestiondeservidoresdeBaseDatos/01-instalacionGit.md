# Manual de Instalación de Git

Este documento describe paso a paso cómo instalar Git en Windows.  Está diseñado para estudiantes y principiantes que necesitan una guía clara para empezar a usar Git en proyectos académicos o profesionales.

## ¿Qué es Git?

Git es un sistema de control de versiones distribuido que permite llevar el historial de cambios de archivos, trabajar en equipo y gestionar diferentes versiones de un proyecto de forma segura y organizada.
## Requisitos Previos

* Computadora con acceso a Internet
* Permisos de administrador en el sistema
* Espacio libre en disco (mínimo 300 MB recomendado)



# Instalación en Windows

## Paso 1: Descargar Git

1. Abre tu navegador web.
2. Ve a la página oficial:

   [https://git-scm.com/downloads](https://git-scm.com/downloads)
3. Haz clic en **Windows**.
4. Descarga la versión más reciente (x64 recomendado).

![Descarga Git ](/img/descargaGit.png "esta es la imgen de descaraga de git")


## Paso 2: Ejecutar el Instalador

1. Abre el archivo descargado (`.exe`).
2. Si aparece una advertencia de seguridad, selecciona **Sí** para permitir la instalación.



## Paso 3: Seleccionar Carpeta de Instalación

* El instalador mostrará la ruta por defecto:

  ```
  C:\Program Files\Git
  ```

* Recomendación: deja esta opción por defecto.

* Haz clic en **Next**.
![ruta de acceso ](/img/ruta.png "ruta de acceso")


## Paso 4: Seleccionar Componentes

Marca las siguientes opciones recomendadas:

* Windows Explorer Integration

  * Git Bash Here
  * Git GUI Here
*  Associate .git* configuration files
*  Associate .sh files to be run with Bash

Opcional:

*  Additional icons (solo si deseas un acceso directo)

Haz clic en **Next**.

![componentes ](/img/componentes.png "componentes")

## Paso 5: Editor de Texto por Defecto

Selecciona un editor para Git:

* Recomendado: **Visual Studio Code** (si lo tienes instalado)

Haz clic en **Next**.



## Paso 6: Nombre de Rama Inicial

Selecciona:

*  Let Git decide (recomendado)

O si tu profesor lo pide:

* Main

Haz clic en **Next**.



## Paso 7: Ajuste del PATH

Selecciona:

*  Git from the command line and also from 3rd-party software

Esto permite usar Git desde CMD, PowerShell y otros programas.

Haz clic en **Next**.



## Paso 8: Opciones de Conexión y Terminal

* HTTPS transport backend:

  * Use the OpenSSL library

* Terminal emulator:

  *  Use MinTTY (recomendado)

Haz clic en **Next** hasta llegar a **Install**.



## Paso 9: Instalar

1. Haz clic en **Install**.
2. Espera a que termine el proceso.
3. Al finalizar, selecciona **Finish**.



## Paso 10: Verificar Instalación

1. Abre **Git Bash** o **PowerShell**.
2. Escribe:

```bash
git --version
```

Si aparece la versión de Git, la instalación fue exitosa.
![componentes ](/img/version.png "componentes")


# Configuración Inicial de Git

Después de instalar Git, configura tu usuario:

```bash
git config --global user.name "Tu Nombre"
git config --global user.email "tuemail@example.com"
```
![componentes ](/img/user.png "componentes")
![componentes ](/img/email.png "componentes")
Verifica la configuración:
![componentes ](/img/core.png "componentes")
```bash
git config --list
```


# Comandos Básicos

| Comando                   | Función                                |
| ------------------------- | -------------------------------------- |
| `git init`                | Inicializa un repositorio              |
| `git status`              | Muestra el estado del proyecto         |
| `git add .`               | Agrega archivos al área de preparación |
| `git commit -m "mensaje"` | Guarda cambios                         |
| `git clone URL`           | Clona un repositorio                   |
| `git pull`                | Actualiza repositorio                  |
| `git push`                | Sube cambios                           |



# Solución de Problemas

## Git no se reconoce como comando

En Windows:

* Reinstala Git y asegúrate de elegir:

  "Git from the command line and also from 3rd-party software"







