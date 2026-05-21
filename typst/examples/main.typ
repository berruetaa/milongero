#import "../milongero.typ": milongero
#import "../components.typ": defin

#show: milongero.with(
  title: "Migración de Milongero a Typst",
  subtitle: "Un sistema editorial moderno e idiomático",
  authors: (
    (name: "Sebastián Berrueta", id: "1.234.567-8", email: "sebastian@berrueta.uy", role: "Autor Principal"),
    (name: "Jules AI", role: "Software Engineer", email: "jules@example.com")
  ),
  professor: "Prof. Alan Turing",
  subject: "Sistemas Editoriales",
  institution: "Universidad de la República",
  cover-image: "../../figures/cover.jpg",
  logo: "../../figures/logo-white.pdf",
  twoside: true,
  toc: true,
)

= Introducción

Este documento es una demostración del template *Milongero* migrado a Typst. Se ha buscado mantener la identidad visual del original en LaTeX pero aprovechando las ventajas de Typst para un código más limpio y modular.

== Filosofía de la migración
No se trata de una traducción literal, sino de una reinterpretación. Por ejemplo, la portada que antes usaba TikZ ahora utiliza `place` y `rotate` nativos, lo que resulta en un código mucho más legible y fácil de mantener.

= Componentes Personalizados

== El bloque de definición
Para resaltar conceptos importantes, disponemos del entorno `defin`.

#defin[
  *Milongero:* Una clase de documento que prioriza la estética moderna, la legibilidad y la facilidad de uso para informes técnicos y académicos.
]

== Código fuente
Los bloques de código tienen un estilo limpio con fondo suave, tipografía monoespaciada y números de línea.

```rust
fn main() {
    // Esto es un comentario
    let mensaje = "¡Hola, Milongero en Typst!";
    println!("{}", mensaje);
}
```

= Tipografía y Estructura

El template utiliza *Cabinet Grotesk* para títulos y *Satoshi* para el cuerpo del texto. La jerarquía se mantiene fiel al original:

- Capítulos con números gigantes a la derecha.
- Secciones y subsecciones con tipografía sans-serif audaz.
- Espaciado editorial generoso.

== Tablas y Figuras
Las tablas en Typst son extremadamente sencillas de definir y estilizar.

#table(
  columns: (auto, 1fr, auto),
  inset: 10pt,
  align: horizon,
  [*Concepto*], [*Descripción*], [*Valor*],
  [Typst], [Nuevo sistema de composición], [Excelente],
  [LaTeX], [El estándar clásico], [Estable],
  [Milongero], [El puente entre ambos], [Ideal],
)

= Conclusión

La migración a Typst permite reducir la complejidad accidental del código LaTeX manteniendo un resultado visual profesional de alta calidad.
