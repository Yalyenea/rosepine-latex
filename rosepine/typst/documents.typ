#import "base.typ": style, tint, today

#let panel(rp, result: false, body) = {
  let accent = if result { rp.gold } else { rp.pine }
  block(
    width: 100%, radius: 3pt, inset: (x: 10pt, y: 8pt),
    stroke: .65pt + tint(rp, accent, 70%),
    fill: tint(rp, accent, if result { 9% } else { 5% }),
    body,
  )
}

#let problem(rp, points: none, body) = {
  let number = counter("problem")
  number.step()
  [#metadata(if points == none { 0 } else { points }) <rp-points>]
  block(sticky: true, above: 1em, below: .5em)[
    #text(fill: rp.pine, weight: "bold")[
      #if rp.zh [题目] else [Problem] #context number.display()
    ]
    #if points != none { text(fill: rp.love, size: .9em)[(#points #if rp.zh [分] else [points])] }
  ]
  body
}

#let edition = sys.inputs.at("format", default: "student")

#let solution(rp, lines: 3, body) = {
  if edition in ("solutions", "teacher", "key") {
    panel(rp)[
      #text(fill: rp.pine, weight: "bold", if rp.zh [解] else [Solution])
      #h(.35em)#body
    ]
  } else {
    block(width: 100%, above: 9mm, stack(
      dir: ttb, spacing: 8mm, ..(line(length: 100%, stroke: .4pt + rp.rule),) * lines,
    ))
  }
}

#let teacher-note(rp, body) = {
  if edition == "teacher" { block(text(fill: rp.love, size: .92em, body)) }
}

#let body-style(rp, title, long: false, body) = {
  set page(
    "a4", fill: rp.page, margin: (x: 22mm, y: 25mm), numbering: "1",
    header: context if long or here().page() > 1 [
      #set text(size: 9pt, fill: rp.muted)
      #title
      #h(1fr)
      #if long {
        let current = here().page()
        let sections = query(heading.where(level: 1)).filter(h => h.location().page() <= current)
        if sections.len() > 0 { sections.last().body }
      }
      #v(-.2em)
      #line(length: 100%, stroke: .5pt + rp.rule)
    ],
    footer: context align(center, text(size: 9pt, fill: rp.muted, counter(page).display())),
  )
  set par(justify: true, leading: .75em, spacing: .9em)
  set heading(numbering: "1.1")
  set math.equation(numbering: "(1)")
  set table(stroke: (x: none, y: .5pt + rp.rule), inset: (x: 1.1em, y: .5em),
            fill: (_, row) => if row == 0 { tint(rp, rp.pine, 8%) })
  show ref: set text(fill: rp.love)
  show cite: set text(fill: rp.pine)
  show link: set text(fill: rp.iris)
  show heading.where(level: 1): set text(size: if long { 1.65em } else { 1.25em })
  show heading.where(level: 2): set text(size: 1.08em)
  show heading: it => {
    let chapter = long and it.level == 1
    if chapter { pagebreak(weak: true) }
    block(above: 1.1em, below: .55em, sticky: true, width: 100%)[
      #text(fill: if it.level == 1 { rp.pine } else { rp.iris }, it)
      #if it.level == 1 {
        v(-.45em)
        line(length: if chapter { 100% } else { 28% },
             stroke: if chapter { 1.2pt + rp.rose } else { .7pt + rp.rule })
      }
    ]
  }
  body
}

#let article(rp, title: "", author: "", course: none, tag: none, affiliation: none,
             due: none, abstract: none, keywords: none, body) = {
  set document(title: title, author: author)
  set text(font: rp.font, lang: rp.lang, fill: rp.ink, size: 11pt)
  show: body-style.with(rp, title)
  align(center, {
    set par(spacing: .85em)
    line(length: 100%, stroke: 1.5pt + rp.rose)
    v(.4em)
    if course != none { par(text(size: 10pt, fill: rp.iris, course)) }
    par(text(size: 19pt, weight: "bold", title))
    if tag != none { par(text(size: 13pt, fill: rp.iris, tag)) }
    par(text(fill: rp.pine, author))
    for field in (affiliation, due) {
      if field != none { par(text(fill: rp.muted, size: 10pt, field)) }
    }
    v(.35em)
    line(length: 32%, stroke: .8pt + rp.pine)
  })
  if abstract != none {
    text(fill: rp.pine, weight: "bold", if rp.zh [摘要] else [Abstract])
    panel(rp, abstract)
  }
  if keywords != none {
    text(fill: rp.pine, weight: "bold", if rp.zh [关键词　] else [Keywords ])
    keywords
  }
  if sys.inputs.at("format", default: "single") == "double" {
    set table(inset: (x: .45em, y: .45em))
    columns(2, gutter: 7mm, body)
  } else { body }
}

#let ornament(color) = grid(
  columns: (1fr, auto, 1fr), align: horizon,
  line(length: 100%, stroke: 1pt + color),
  rotate(45deg, square(size: 5pt, stroke: .8pt + color)),
  line(length: 100%, stroke: 1pt + color),
)

#let manuscript(rp, title: "", subtitle: none, author: "", school: none,
                degree: none, supervisor: none, date: auto, front: none, body) = {
  set document(title: title, author: author)
  set text(font: rp.font, lang: rp.lang, fill: rp.ink, size: 12pt)
  page("a4", fill: rp.cover, margin: (x: 0pt, y: 25mm))[
    #ornament(rp.rose)
    #align(center)[
      #if school != none { text(fill: rp.iris, school) }
      #v(1fr)
      #block(width: 82%)[
        #text(size: 26pt, weight: "bold", title)
        #if subtitle != none { par(text(size: 14pt, fill: rp.iris, subtitle)) }
      ]
      #v(.65em)
      #block(width: 30%, ornament(rp.rose))
      #v(.65em)
      #if degree != none { par(text(size: 15pt, fill: rp.pine, degree)) }
      #text(fill: rp.ink, author)
      #if supervisor != none { par(text(size: 11pt, fill: rp.muted, supervisor)) }
      #v(1fr)
      #text(fill: rp.muted, size: 10pt, if date == auto { today(rp) } else { date })
    ]
    #ornament(rp.pine)
  ]
  show: body-style.with(rp, title, long: true)
  set page(numbering: "i")
  counter(page).update(1)
  if front != none { front }
  outline(depth: 2, indent: 1.3em)
  pagebreak()
  set page(numbering: "1")
  counter(page).update(1)
  body
}
