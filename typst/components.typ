#import "theme.typ": colors, fonts, spacing
#import "utils.typ": process-authors, format-date

/// Custom block for definitions
#let defin(body) = {
  block(
    fill: colors.bg-defin,
    stroke: 1pt + colors.primary,
    radius: 5pt,
    padding: 1em,
    width: 100%,
    inset: (x: 1em, y: 0.5em),
    body
  )
}

/// Styled code blocks with line numbers
#let code-block(it) = {
  block(
    fill: colors.bg-code,
    width: 100%,
    inset: 1em,
    radius: 4pt,
    {
      show raw.line: l => {
        text(fill: colors.muted.lighten(20%), size: 0.8em)[#l.number #h(1em)]
        l.body
      }
      text(font: fonts.mono, size: 0.9em, it)
    }
  )
}

/// The cover page function
#let make-cover(
  title: "",
  subtitle: none,
  authors: (),
  professor: none,
  subject: none,
  institution: none,
  date: none,
  lang: "es",
  cover-image: none,
  logo: none,
) = {
  block(width: 100%, height: 100%)[
    #set page(margin: 0pt)

    // Cover Image (Bottom layer)
    #if cover-image != none {
      place(
        bottom + center,
        image(cover-image, width: 100%, height: 75%, fit: "cover")
      )
    }

    // Rotated text on the right
    #if subject != none or institution != none {
      place(
        right + center,
        dx: -15mm,
        dy: 40mm,
        rotate(270deg, reflow: true)[
          #set text(fill: colors.white, font: fonts.heading, size: 14pt)
          #set align(center)
          #block(width: 10cm)[
            #if subject != none { text(upper(subject)) }
            #if institution != none {
              if subject != none { linebreak() }
              text(institution)
            }
          ]
        ]
      )
    }

    // Logo at bottom left
    #if logo != none {
      place(
        bottom + left,
        dx: 15mm,
        dy: -15mm,
        image(logo, width: 30%)
      )
    }

    // Top banner (Top layer)
    #place(
      top + center,
      block(
        width: 100%,
        fill: rgb(0, 0, 0, 217), // black!85
        inset: (x: 10%, y: 50pt),
        {
          set text(fill: colors.white)
          set align(left)

          // Title
          text(
            font: fonts.heading,
            size: 50pt,
            fill: colors.title,
            weight: "regular",
            title
          )

          // Subtitle
          if subtitle != none {
            v(0.5em)
            text(
              font: fonts.heading,
              size: 22pt,
              subtitle
            )
          }

          v(3em)

          // Authors and Metadata
          let authors-processed = process-authors(authors)

          if authors-processed.len() > 0 {
            grid(
              columns: (auto, 1fr),
              column-gutter: 2em,
              row-gutter: 1.2em,
              ..authors-processed.map(a => (
                text(font: fonts.heading, size: 18pt, weight: "bold", a.name),
                if a.at("id", default: none) != none or a.at("email", default: none) != none or a.at("role", default: none) != none {
                  let details = ()
                  if a.at("role", default: none) != none { details.push(a.role) }
                  if a.at("id", default: none) != none { details.push(a.id) }
                  if a.at("email", default: none) != none { details.push(a.email) }
                  text(font: fonts.heading, size: 12pt, weight: "light", details.join(" • "))
                } else {
                  []
                }
              )).flatten()
            )
          }

          if professor != none {
            v(2em)
            text(font: fonts.heading, size: 16pt, weight: "light", "Profesor: " + professor)
          }

          if date != none {
            v(1.5em)
            text(font: fonts.heading, size: 14pt, weight: "light", format-date(date, lang: lang))
          }
        }
      )
    )
  ]
  pagebreak()
}

/// Custom header and footer
#let milongero-header(it) = {
  set text(font: fonts.heading, size: 9pt)
  it
}

#let milongero-footer(lang: "es") = {
  let labels = (
    es: "Página",
    en: "Page",
  )
  let label = labels.at(lang, default: labels.es)

  set text(font: fonts.heading, size: 10pt)
  grid(
    columns: (1fr, auto),
    [],
    {
      text(font: fonts.heading, label + " " + counter(page).display())
      v(-0.4em)
      align(right, line(length: 20%, stroke: 0.4pt))
    }
  )
}
