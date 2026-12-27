#import "base.typ": style

#let topic(title, formula, note) = (title: title, formula: formula, note: note)

#let cheatsheet(rp, title: "", subtitle: "", columns: 3, ..items) = {
  set document(title: title)
  set text(font: rp.font, size: 11pt, lang: rp.lang, fill: rp.ink)
  set page("a4", flipped: true, margin: 12mm, fill: rp.page)
  let cols = int(sys.inputs.at("format", default: str(columns)))
  assert(cols in (2, 3, 4))
  let height = (26mm, 39mm, 52mm).at(cols - 2)
  line(length: 100%, stroke: 1.2pt + rp.rose)
  text(size: 18pt, weight: "bold", title)
  h(1fr)
  text(fill: rp.iris, size: 10pt, subtitle)
  v(4mm)
  let cells = items.pos().enumerate().map(((i, item)) => block(
    width: 100%, height: height, breakable: false, inset: (bottom: 3mm),
    [
      #text(weight: "bold", fill: rp.pine)[
        #text(fill: rp.love, if i < 9 { "0" + str(i+1) } else { str(i+1) })
        #h(.4em)#item.title
      ]
      #line(length: 100%, stroke: .5pt + rp.rule)
      #v(1fr)
      #align(center, text(size: if cols == 2 { 11pt } else { 13pt },
        math.display(item.formula.body)))
      #v(1mm)
      #align(center, text(fill: rp.muted, size: 9pt, item.note))
      #v(1fr)
    ],
  ))
  grid(columns: (1fr,) * cols, column-gutter: 6mm, ..cells)
}
