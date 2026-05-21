#import "theme.typ": colors, fonts, spacing, page-setup
#import "components.typ": defin, code-block, make-cover, milongero-header, milongero-footer
#import "utils.typ": process-authors, format-date

#let milongero(
  title: "",
  subtitle: none,
  authors: (),
  professor: none,
  subject: none,
  institution: none,
  date: datetime.today(),
  cover-image: "../figures/cover.jpg",
  logo: "../figures/logo-white.pdf",
  lang: "es",
  spacing-ratio: 1.5,
  twoside: false,
  toc: true,
  body
) = {
  // Metadata
  set document(title: title, author: process-authors(authors).map(a => a.name))

  // Page setup
  set page(
    paper: page-setup.paper,
    margin: if twoside {
      (inside: 3cm, outside: 2cm, top: 2.5cm, bottom: 2.5cm)
    } else {
      page-setup.margin
    },
    header: context {
      let page-num = counter(page).get().first()
      if page-num > 1 {
        milongero-header({
          if twoside {
            if calc.even(page-num) {
              grid(
                columns: (auto, 1fr),
                counter(page).display(),
                {
                  let headings = query(heading.where(level: 1).before(here()))
                  if headings.len() > 0 {
                    align(right, headings.last().body)
                  }
                }
              )
            } else {
              grid(
                columns: (1fr, auto),
                {
                  let headings = query(heading.where(level: 2).before(here()))
                  if headings.len() > 0 {
                    align(left, headings.last().body)
                  }
                },
                counter(page).display()
              )
            }
          } else {
            align(right, title)
          }
        })
      }
    },
    footer: context {
      let page-num = counter(page).get().first()
      if page-num > 1 {
        milongero-footer(lang: lang)
      }
    }
  )

  // Typography
  set text(
    font: fonts.body,
    size: 12pt,
    lang: lang,
    fallback: true,
  )

  set par(
    justify: true,
    leading: (spacing-ratio - 1) * 1em + 0.65em,
  )

  // Headings
  show heading: set text(font: fonts.heading, fill: colors.black)

  // Chapter (Level 1)
  show heading.where(level: 1): it => {
    pagebreak(weak: true, to: if twoside { "odd" })
    v(2em)
    grid(
      columns: (1fr, auto),
      [],
      text(size: 96pt, weight: "regular", counter(heading).display())
    )
    v(1em)
    align(right, text(size: 2.5em, it.body))
    v(2em)
  }

  // Section (Level 2)
  show heading.where(level: 2): it => {
    v(1em)
    text(size: 1.5em, weight: "bold", {
      counter(heading).display()
      [. ]
      it.body
    })
    v(0.5em)
  }

  // Subsection (Level 3)
  show heading.where(level: 3): it => {
    v(0.8em)
    text(size: 1.2em, weight: "bold", {
      counter(heading).display()
      [. ]
      it.body
    })
    v(0.4em)
  }

  // Code blocks
  show raw: it => {
    if it.block {
      code-block(it)
    } else {
      it
    }
  }

  // Tables
  show table: set text(size: 0.9em)
  show table: set align(center)

  // Initial Cover
  make-cover(
    title: title,
    subtitle: subtitle,
    authors: authors,
    professor: professor,
    subject: subject,
    institution: institution,
    date: date,
    lang: lang,
    cover-image: cover-image,
    logo: logo,
  )

  // Table of Contents
  if toc {
    pagebreak(weak: true, to: if twoside { "odd" })
    show outline.entry.where(level: 1): it => {
      v(1.2em, weak: true)
      strong(it)
    }
    outline(depth: 3, indent: true)
    pagebreak(weak: true, to: if twoside { "odd" })
  }

  body
}
