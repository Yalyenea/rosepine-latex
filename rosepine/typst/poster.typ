#import "base.typ": style, tint

#let poster(rp, title: "", author: "", affiliation: "", takeaway: none,
            landscape: true, ..columns) = {
  let landscape = sys.inputs.at("format", default: if landscape { "landscape" } else { "portrait" }) == "landscape"
  set document(title: title, author: author)
  set page("a0", flipped: landscape, margin: 28mm, fill: rp.page)
  set text(font: rp.font, size: if landscape { 42pt } else { 36pt }, fill: rp.ink, lang: rp.lang)
  set par(leading: .62em, spacing: .95em)
  set table(stroke: (x: none, y: 1.5pt + rp.rule), inset: .55em)
  show link: set text(fill: rp.love)
  show heading: set text(fill: rp.pine, size: 1.25em)
  line(length: 100%, stroke: 4pt + rp.rose)
  text(size: 2.25em, weight: "bold", title)
  par(text(size: 1.15em, fill: rp.pine, author) + h(1fr) + text(fill: rp.muted, affiliation))
  if takeaway != none {
    block(width: 100%, fill: tint(rp, rp.pine, 7%), stroke: (left: 5pt + rp.rose),
          inset: .7em, text(size: 1.1em, takeaway))
  }
  v(.5em)
  grid(columns: (1fr,) * columns.pos().len(), column-gutter: 24mm, ..columns.pos())
}

#let column(rp, number, title, body) = [
  #text(size: 1.4em, weight: "bold")[#text(fill: rp.rose, number)#h(.45em)#title]
  #line(length: 100%, stroke: 2pt + rp.rule)
  #body
]

#let feature(rp, title, body) = block(
  width: 100%, fill: tint(rp, rp.pine, 5%), inset: 1em, radius: 6pt,
  stroke: 1.5pt + tint(rp, rp.pine, 45%),
  [
    #text(size: 1.22em, weight: "bold", fill: rp.pine, title)
    #parbreak()
    #body
  ],
)
