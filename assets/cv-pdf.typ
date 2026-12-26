// Page styling for bauldry-cv.pdf (content lives in cv.qmd)
#let cv-red = rgb("#980000")
#let cv-date(body) = align(right, body)
#let cv-contact(left-side, right-side) = block(above: 0.6em, below: 1.4em, grid(columns: (1fr, auto), left-side, right-side))
#let cv-row(sub: false, date, body) = block(
  above: 0.65em, below: 0.65em, inset: (left: if sub { 1.2em } else { 0em }),
  grid(columns: (4.6em, 1fr), date, body),
)
#set text(hyphenate: false)
#set par(justify: false, leading: 0.48em)
#set list(marker: [•])
#show link: set text(fill: rgb("#1155cc"))
#show heading.where(level: 1): set text(fill: cv-red, size: 13pt)
#show heading.where(level: 1): set block(above: 1.5em, below: 0.8em, sticky: true)
#show heading.where(level: 2): set text(style: "italic", weight: "regular", size: 11pt)
#show heading.where(level: 2): set block(above: 1.2em, below: 0.7em, sticky: true)
