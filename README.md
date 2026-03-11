# Milongero LaTeX Class

Un hub completo, profesional y escalable para la clase LaTeX `milongero.cls`. Diseñado originalmente por Sebastián Berrueta para optimizar la estructura y presentación de documentos en XeLaTeX / LuaLaTeX, este repositorio ha evolucionado para incluir documentación detallada, plantillas, ejemplos y todo lo necesario para empezar a escribir informes académicos y profesionales con una estética moderna sin tener que configurar paquetes desde cero.

---

## 🚀 Características Principales

-   **Tipografía Moderna:** Soporte nativo para fuentes como Satoshi, Cabinet Grotesk y Charis SIL (incluidas en la carpeta `fonts/`).
-   **Portada Automática:** Genera portadas elegantes con imagen de fondo y logos usando el comando `\makecover`.
-   **Diseño Limpio:** Títulos, subtítulos, encabezados y pies de página estilizados.
-   **Entornos Especiales:** Incluye el entorno `defin` para resaltar definiciones o conceptos clave de manera elegante.
-   **Configuración Rápida:** Opciones simples de clase para cambiar la fuente principal y el interlineado.

---

## 📂 Estructura del Repositorio

-   `milongero.cls` → El archivo principal de la clase.
-   `docs/` → Manual de usuario en Markdown (`manual.md`) y LaTeX (`manual.tex`) que sirve como demostración.
-   `templates/` → Plantilla base (`main.tex`) y configuración externa de variables (`config_personal.tex`).
-   `examples/` → Ejemplo de compilación mínima rápida (`demo.tex`).
-   `fonts/` → Archivos de fuentes necesarios (Satoshi, Charis SIL, Cabinet Grotesk).
-   `figures/` → Imágenes y logos requeridos para compilar las portadas (`cover.jpg`, `logo-white.pdf`).
-   `tests/` → Scripts para verificar la compilación automática (CI/CD).

---

## 🛠️ Cómo Usar la Clase en tu Proyecto

Puedes integrar `milongero.cls` en tus proyectos de varias maneras. La más recomendada para mantener tu clase actualizada es usar un submódulo de Git.

### Opción 1: Clonar e Iniciar un Proyecto (Recomendado para empezar)

1.  Clona el repositorio en tu máquina local:
    ```bash
    git clone https://github.com/tu-usuario/milongero.git mi_nuevo_proyecto
    cd mi_nuevo_proyecto
    ```
2.  Copia la plantilla principal o el ejemplo y comienza a editar:
    ```bash
    cp templates/main.tex ./documento.tex
    ```
3.  Abre `documento.tex` y asegúrate de que la ruta a la clase apunte al directorio correcto (ej. `\documentclass{milongero}`).

### Opción 2: Usar como Submódulo en un Proyecto Existente

Si ya tienes un proyecto Git y quieres incluir `milongero` como una dependencia que puedas actualizar fácilmente:

1.  Añade el repositorio como submódulo:
    ```bash
    git submodule add https://github.com/tu-usuario/milongero.git lib/milongero
    ```
2.  En tu archivo `.tex` principal, referencia la clase relativa al submódulo:
    ```latex
    \documentclass{lib/milongero/milongero}
    ```
3.  **Nota sobre fuentes e imágenes:** La clase buscará las carpetas `fonts/` y `figures/` relativas a donde se encuentra el archivo `milongero.cls`.

### Opción 3: Descarga Manual

Descarga el archivo ZIP del repositorio, extráelo y copia `milongero.cls`, junto con las carpetas `fonts/` y `figures/`, al mismo directorio donde tienes tu archivo `.tex`.

---

## 🔄 Cómo Actualizar la Clase

Si estás usando un submódulo de Git y quieres obtener la última versión de la clase `milongero`:

```bash
cd lib/milongero
git fetch origin main && git merge origin/main
```
Luego regresa a la raíz de tu proyecto y haz un commit de la actualización del submódulo:
```bash
cd ../..
git add lib/milongero
git commit -m "Actualizar clase milongero a la última versión"
```

---

## 📝 Compilación

Dado que esta clase hace un uso intensivo de fuentes locales modernas (OpenType/TrueType), **se requiere el uso de XeLaTeX o LuaLaTeX** para compilar el documento correctamente.

Ejemplo de compilación desde la terminal:
```bash
xelatex documento.tex
```
*(Si usas editores como TeXstudio, VS Code con LaTeX Workshop, u Overleaf, asegúrate de cambiar el motor de compilación a XeLaTeX).*

---

## 📖 Manual de Usuario y Documentación

Para conocer todas las opciones disponibles, los comandos personalizados (como `\makecover`) y la configuración avanzada, consulta el [Manual de Usuario en la carpeta `docs/`](docs/manual.md). También puedes compilar `docs/manual.tex` para ver un ejemplo real de cómo se ve el documento final.
