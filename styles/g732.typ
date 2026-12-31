#let g-toc(depth: 3) = [
  #heading(level: 1, numbering: none, outlined: false)[СОДЕРЖАНИЕ]
  #outline(title: none, depth: depth, indent: 0pt)
  #pagebreak()
]

#let g-introduction = heading(level: 1, numbering: none)[ВВЕДЕНИЕ]
#let g-conclusion = heading(level: 1, numbering: none)[ЗАКЛЮЧЕНИЕ]
#let g-references-heading = heading(level: 1, numbering: none)[СПИСОК ИСПОЛЬЗОВАННЫХ ИСТОЧНИКОВ]

#let g-image(body, caption) = figure(
  body,
  kind: image,
  supplement: [Рисунок],
  caption: caption,
)

#let g-table(columns: none, align: left, header: (), caption: none, ..body) = {
  let body-align = if type(align) == array { x => align.at(x) } else { _ => align }
  figure(
    table(
      columns: columns,
      align: (x, y) => if y == 0 { center + bottom } else { body-align(x) },
      table.header(..header.map(h => strong(h))),
      ..body,
    ),
    kind: table,
    supplement: [Таблица],
    caption: caption,
  )
}

#let g-listing(body, caption) = figure(
  body,
  kind: "listing",
  supplement: [Листинг],
  caption: caption,
)

#let report(body) = {
  set page(
    paper: "a4",
    margin: (top: 20mm, bottom: 20mm, left: 30mm, right: 10mm),
    numbering: "1",
    number-align: center + bottom,
  )
  set text(
    font: "Times New Roman",
    size: 14pt,
    lang: "ru",
    top-edge: 0.8em,
    bottom-edge: -0.2em,
  )
  set par(
    justify: true,
    leading: 0.5em,
    spacing: 0.5em,
    first-line-indent: (amount: 1.25cm, all: true),
  )
  set raw(
    lang: none,
    theme: none,
  )
  show raw: set text(
    font: "DejaVu Sans Mono",
    size: 12pt,
    fill: black,
  )
  show raw.where(block: true): it => block(
    width: 100%,
    stroke: 0.5pt,
    inset: (x: 4pt, y: 4pt),
  )[#it]

  set math.equation(numbering: "1.")
  set ref(supplement: none)

  set heading(numbering: "1.1")
  show heading: set block(above: 1.5em, below: 0.75em)
  show heading: it => {
    if it.level == 1 {
      counter(figure.where(kind: image)).update(0)
      counter(figure.where(kind: table)).update(0)
      counter(figure.where(kind: "listing")).update(0)
    }
    if it.numbering == none {
      it
    } else {
      block(inset: (left: 1.25cm))[#it]
    }
  }
  show heading: set text(weight: "bold")
  show heading.where(level: 1, numbering: none): set align(center)

  set list(
    marker: [—],
    indent: 1.25cm,
  )
  set enum(
    numbering: "1)",
    indent: 1.25cm,
  )

  show figure: set block(
    above: 1em,
    below: 1em,
  )
  set figure(gap: 1em)
  set figure(numbering: (..nums) => context {
    let section = counter(heading).get().first()
    numbering("1.1", section, ..nums)
  })
  set figure.caption(separator: [ — ])
  show figure.where(kind: image): set align(center)
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: "listing"): set figure.caption(position: top)
  show figure.where(kind: "listing"): set align(left)
  show figure.caption.where(position: top): set align(left)
  show figure.caption.where(position: bottom): set align(center)

  set table(stroke: 0.5pt)

  body
}
