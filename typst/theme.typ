// Milongero Theme - Colors, Spacing, and Typography

#let colors = (
  primary: rgb("#FFB20F"), // ColorA - Dorado
  secondary: rgb("#0FFF96"), // ColorB - Verde claro
  tertiary: rgb("#BD0FFF"), // ColorC - Morado
  title: rgb("#FFB20F"),
  text: rgb("#1a1a1a"),
  muted: rgb("#666666"),
  white: rgb("#ffffff"),
  black: rgb("#000000"),
  bg-defin: rgb("#FFB20F").lighten(80%), // 20% ColorA, 80% Blanco
  bg-code: rgb("#f5f5f5"),
)

#let fonts = (
  body: "Satoshi",
  heading: "Cabinet Grotesk",
  mono: "Courier New", // Standard fallback for monospace
)

#let spacing = (
  tight: 0.8em,
  normal: 1.2em,
  wide: 1.8em,
)

#let page-setup = (
  margin: (
    top: 2.5cm,
    bottom: 2.5cm,
    left: 2.5cm,
    right: 2.5cm,
  ),
  paper: "a4",
)
