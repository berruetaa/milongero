// Milongero Utils - Helper functions

/// Processes the author metadata to handle both simple strings and lists of dictionaries.
#let process-authors(authors) = {
  if type(authors) == str {
    ((name: authors),)
  } else if type(authors) == array {
    authors.map(a => {
      if type(a) == str {
        (name: a)
      } else {
        a
      }
    })
  } else {
    ()
  }
}

/// Format a date object or string
#let format-date(d, lang: "es") = {
  if type(d) == datetime {
    d.display("[day] de [month repr:long] de [year]")
  } else {
    d
  }
}
