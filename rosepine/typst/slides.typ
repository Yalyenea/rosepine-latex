#import "base.typ": style, tint, today

#let rosette(rp) = box(width: 46mm, height: 46mm, {
  for i in range(18) {
    place(center + horizon, rotate(i * 10deg, ellipse(
      width: 46mm, height: 17.6mm, stroke: .45pt + rp.rose,
    )))
    place(center + horizon, rotate(i * 10deg, ellipse(
      width: 23.6mm, height: 9.2mm, stroke: .35pt + rp.pine,
    )))
  }
})

#let frame(title, section: none, body) = (title: title, section: section, body: body)

#let callout(rp, title, alert: false, body) = {
  let accent = if alert { rp.love } else { rp.pine }
  let panel = block.with(width: 100%, inset: (x: .55em, y: .34em), spacing: 0pt)
  panel(above: .9em, fill: tint(rp, accent, 12%), text(fill: accent, weight: "bold", title))
  panel(below: .9em, fill: tint(rp, accent, 5%), body)
}

#let deck(rp, title: "", subtitle: none, author: "", date: auto,
          graphic: auto, outline: true, ..frames) = {
  set document(title: title, author: author)
  set text(font: rp.font, size: 11pt, lang: rp.lang, fill: rp.ink)
  set par(leading: .5em)
  show link: set text(fill: rp.love)
  let format = sys.inputs.at("format", default: "slide")
  let width = 160mm
  let height = 90mm
  let canvas = block.with(
    width: width, height: height, fill: rp.page,
    stroke: if format != "slide" { .6pt + rp.rule }, inset: (x: 11.5mm, top: 5mm, bottom: 3mm),
    spacing: 0pt, breakable: false,
  )
  let cover = canvas(align(horizon, grid(
    columns: (61%, 39%), align: (left + horizon, right + horizon),
    [
      #line(length: 16.5mm, stroke: 1.5pt + rp.rose)
      #v(.6em)
      #text(size: 22pt, weight: "bold", title)
      #if subtitle != none { par(text(size: 13pt, fill: rp.iris, subtitle)) }
      #v(1em)
      #text(fill: rp.pine, author) \
      #text(size: 9pt, fill: rp.muted, if date == auto { today(rp) } else { date })
    ],
    if graphic == auto { rosette(rp) } else { graphic },
  )))

  let items = frames.pos()
  let sections = items.map(it => it.section).filter(s => s != none)
  if outline and sections.len() > 0 {
    items.insert(0, frame(if rp.zh { [目录] } else { [Outline] }, {
      for (i, name) in sections.enumerate() {
        block(above: 1.5em)[
          #text(fill: rp.pine, weight: "bold", str(i + 1))
          #h(.7em)#text(fill: rp.love, name)
        ]
      }
    }))
  }
  let slides = (cover,)
  let section = none
  for (i, item) in items.enumerate() {
    if item.section != none { section = item.section }
    slides.push(canvas(grid(
      columns: (100%,), rows: (auto, 1fr, auto), align: left + horizon,
      [
        #text(size: 15pt, weight: "bold", fill: rp.pine, item.title)
        #v(.1em)
        #grid(columns: (12%, 88%),
          line(length: 100%, stroke: 1.2pt + rp.rose),
          line(length: 100%, stroke: .5pt + rp.rule),
        )
      ],
      item.body,
      [
        #set text(size: 8pt, fill: rp.muted)
        #title#if section != none [#h(.6em)#text(fill: rp.rose)[\/]#h(.6em)#section]
        #h(1fr)#(i + 2) / #(items.len() + 1)
      ],
    )))
  }

  if format == "notes" {
    set page("a4", margin: (x: 10mm, y: 4.5mm), fill: rp.page)
    let lines = stack(dir: ttb, spacing: 8mm,
      ..(line(length: 100%, stroke: .4pt + rp.rule),) * 7)
    for group in slides.chunks(4) {
      grid(columns: (99mm, 1fr), column-gutter: 9mm, rows: (72mm,) * 4,
        align: left + horizon,
        ..group.map(slide => (scale(99mm / width * 100%, reflow: true, slide), lines)).flatten(),
      )
      pagebreak(weak: true)
    }
  } else if format == "handout" {
    set page("a4", flipped: true, margin: 0pt, fill: rp.page)
    let cell = slide => align(center + horizon, scale(86.5%, reflow: true, slide))
    for group in slides.chunks(4) {
      grid(columns: (1fr, 1fr), rows: (105mm, 105mm), ..group.map(cell))
      pagebreak(weak: true)
    }
  } else {
    set page(width: width, height: height, margin: 0pt, fill: rp.page)
    for slide in slides {
      slide
      pagebreak(weak: true)
    }
  }
}
