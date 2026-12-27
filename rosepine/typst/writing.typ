#import "base.typ": style, tint

#let report(rp, title: "", series: [], byline: [], body) = {
  set document(title: title)
  set text(font: rp.font, lang: rp.lang, fill: rp.ink, size: 11pt)
  set page("a4", margin: 21mm, fill: rp.page, numbering: "1")
  set par(leading: .7em, spacing: .75em)
  set heading(numbering: "1.1")
  show heading: set text(fill: rp.pine, size: 14pt)
  show link: set text(fill: rp.iris)
  text(fill: rp.pine, size: 10pt, weight: "bold", series)
  par(text(size: 22pt, weight: "bold", title))
  par(text(fill: rp.muted, byline))
  line(length: 100%, stroke: 1.3pt + rp.rose)
  body
}

#let metric(rp, value, label) = [
  #text(size: 1.6em, weight: "bold", fill: rp.pine, value) \
  #text(fill: rp.muted, size: .9em, label)
]

#let bar(rp, name, fraction, value, accent: false) = grid(
  columns: (20%, 64%, 16%), align: (left + horizon, left + horizon, right + horizon),
  name, block(width: 100%, height: 6pt, fill: rp.rule,
    block(width: fraction, height: 6pt, fill: if accent { rp.rose } else { rp.pine })),
  value,
)

#let cv(rp, name: "", role: "", contact: [], body) = {
  set document(title: name, author: name)
  set text(font: rp.font, lang: rp.lang, fill: rp.ink, size: 10.5pt,
    top-edge: .82em, bottom-edge: .2em)
  set page("a4", margin: (x: 19mm, top: 16mm, bottom: 17mm), fill: rp.page)
  set par(leading: .74em, spacing: 0pt)
  // STZhongsong only has a regular face.
  show strong: it => context text(
    weight: "bold", stroke: if rp.zh { .024em + text.fill }, it.body,
  )
  show link: set text(fill: rp.pine)
  show heading: it => block(sticky: true, above: 19pt, below: 9pt,
    grid(columns: (auto, 1fr), gutter: .85em, align: horizon,
      text(size: 13pt, fill: rp.pine, strong(it.body)),
      line(length: 100%, stroke: .55pt + rp.rule)))

  grid(columns: (59%, 39%), gutter: 2%, align: (left + bottom, right + bottom),
    stack(dir: ttb, spacing: 10pt,
      text(size: 25pt, strong(name)),
      text(size: 11pt, fill: rp.pine, role)),
    text(size: 10pt, fill: rp.muted, contact),
  )
  v(8pt)
  line(length: 100%, stroke: 1pt + rp.rose)
  body
}

#let entry(rp, date, title, org: none, body) = {
  block(width: 100%, sticky: true, above: 13.5pt, below: 9pt,
    grid(columns: (1fr, auto), gutter: 1em, align: (left, right),
      [
        #text(size: 11pt, strong(title))
        #if org != none { h(.65em); text(size: 10pt, fill: rp.muted, org) }
      ],
      text(size: 10pt, top-edge: 9pt, fill: rp.iris, date),
    ),
  )
  body
}

#let detail(label, body) = block(above: 12pt, below: 0pt, context {
  let width = calc.max(6.5 * text.size, measure(strong(label)).width + .8 * text.size)
  grid(columns: (width, 1fr), strong(label), body)
})

#let essay(rp, title: "", series: [], byline: [], body) = {
  set document(title: title)
  set text(font: rp.font, lang: rp.lang, fill: rp.ink, size: 11pt)
  set page("a4", margin: (x: 31mm, y: 25mm), fill: rp.page, numbering: "1")
  set par(leading: .78em, spacing: 1em)
  show heading: set text(size: 14pt, fill: rp.pine)
  show link: set text(fill: rp.iris)
  show quote.where(block: true): it => block(
    stroke: (left: 2pt + rp.rose), inset: (x: 12pt, y: 4pt),
    text(size: 1.14em, fill: rp.iris, it.body),
  )
  text(size: 10pt, fill: rp.iris, series)
  line(length: 20mm, stroke: 1.5pt + rp.rose)
  par(text(size: 26pt, weight: "bold", title))
  par(text(size: 10pt, fill: rp.muted, byline))
  v(.55em)
  body
}
