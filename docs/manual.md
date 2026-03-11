# Manual de Usuario de `milongero.cls`

Este manual te guiará para configurar y usar la clase LaTeX `milongero.cls`.

## Tabla de Contenidos

1. [Introducción](#introducción)
2. [Instalación](#instalación)
3. [Estructura del Repositorio](#estructura-del-repositorio)
4. [Opciones de la Clase](#opciones-de-la-clase)
   - [Fuentes](#fuentes)
   - [Interlineado](#interlineado)
5. [Comandos y Entornos Personalizados](#comandos-y-entornos-personalizados)
   - [Portada (`\makecover`)](#portada-makecover)
   - [Metadatos](#metadatos)
   - [Entorno `defin`](#entorno-defin)
6. [Personalización](#personalización)

---

## Introducción

`milongero.cls` es una clase personalizada construida sobre `book` que ofrece un diseño limpio, moderno y estructurado para informes y documentos académicos. Incluye preconfiguraciones de fuentes, colores, y una portada profesional generada automáticamente con el comando `\makecover`.

## Instalación

1.  **Clona este repositorio o descárgalo:**
    Puedes agregar este repositorio como un submódulo de Git en tu proyecto o simplemente copiar el archivo `milongero.cls` y la carpeta `fonts/` a tu directorio de trabajo.

    ```bash
    git clone https://github.com/tu-usuario/milongero.git
    ```

2.  **Uso en tu proyecto:**
    Crea un archivo `.tex` en el mismo directorio (o indica la ruta relativa) y usa:
    ```latex
    \documentclass{milongero}
    ```
    Si mantienes la estructura de carpetas `templates/` o `examples/`, la ruta a la clase será `../milongero`.

## Estructura del Repositorio

-   `milongero.cls`: El archivo principal de la clase.
-   `fonts/`: Contiene las fuentes personalizadas requeridas (Satoshi, Charis SIL, Cabinet).
-   `figures/`: Directorio donde se almacenan imágenes como logos (`logo-white.pdf`) y portadas (`cover.jpg`).
-   `templates/`: Plantillas listas para usar.
-   `examples/`: Ejemplos mínimos compilables.
-   `docs/`: Este manual en formato Markdown y PDF (generable con LaTeX).
-   `tests/`: Scripts para verificar que la clase compila correctamente.

## Opciones de la Clase

La clase soporta diferentes opciones que puedes pasar al invocarla: `\documentclass[opcion1, opcion2]{milongero}`.

### Fuentes

Por defecto, la clase utiliza **Charis SIL**. Puedes cambiarla pasando una de las siguientes opciones:

-   `satoshi`: Usa la fuente sans-serif Satoshi.
-   `charis`: (Por defecto) Usa la fuente con serifas Charis SIL.
-   `arial`: Usa la fuente estándar Arial.

*Nota:* Estas opciones funcionan mejor si compilas con **XeLaTeX** o **LuaLaTeX**, ya que cargan los archivos de fuentes locales desde la carpeta `fonts/`. Si compilas con pdfLaTeX, se usará Palatino y Roboto Slab como alternativa.

### Interlineado

Controla el espaciado de líneas usando la opción `spacing`:

-   `spacing=1`: Interlineado simple.
-   `spacing=1.5`: Interlineado de 1.5.
-   `spacing=2`: Interlineado doble.
-   Si no se especifica, por defecto utiliza un espaciado triple interno, aunque puedes ajustarlo.

**Ejemplo completo:**
```latex
\documentclass[satoshi, spacing=1.5]{milongero}
```

## Comandos y Entornos Personalizados

### Portada (`\makecover`)

El comando `\makecover` genera una portada moderna basada en TikZ. Depende de las variables de metadatos configuradas previamente.

### Metadatos

Debes configurar estos metadatos en el preámbulo antes de llamar a `\makecover`:

-   `\title{...}`: El título principal.
-   `\subtitle{...}`: Un subtítulo opcional.
-   `\author{...}`: El nombre del autor o autores.
-   `\subject{...}`: Nombre de la materia o tema.
-   `\institucion{...}`: Nombre de la institución.
-   `\coverimage{...}`: Ruta a la imagen de fondo de la portada (ej: `figures/cover.jpg`).
-   `\profesor{...}`: (Opcional) Nombre del profesor o tutor.
-   `\covertable{...}`: (Opcional) Reemplaza la línea del autor por una estructura más compleja (como un entorno `tabular`).

### Entorno `defin`

Un entorno diseñado para destacar definiciones o conceptos importantes. Utiliza el paquete `mdframed` para crear un recuadro redondeado con fondo coloreado.

```latex
\begin{defin}
    Aquí va tu definición importante.
\end{defin}
```

## Personalización

### Colores

La clase define tres colores principales que puedes redefinir en tu documento si lo necesitas:
-   `ColorA`: `#FFB20F` (Dorado) - Usado en los bordes de `defin`.
-   `ColorB`: `#0FFF96` (Verde claro).
-   `ColorC`: `#BD0FFF` (Morado).

Puedes redefinir el color de fondo del entorno `defin` reescribiendo el color `definbg`:
```latex
\colorlet{definbg}{ColorB!20!white}
```
