#import "base.typ": style
#import "documents.typ": article, problem, solution, teacher-note, edition

#let exam(rp, title: "", subject: "", duration: "", instructions: [], body) = {
  set document(title: title)
  set text(font: rp.font, lang: rp.lang, fill: rp.ink, size: 11pt)
  let field(label, width) = box[
    #label #box(width: width, stroke: (bottom: .5pt + rp.muted))
  ]
  set page(
    "a4", margin: (left: 34mm, right: 19mm, y: 22mm), fill: rp.page, numbering: "1",
    background: context if here().page() == 1 {
      place(left + horizon, dx: 24mm, line(angle: 90deg, length: 273mm,
        stroke: (paint: rp.muted, thickness: .5pt, dash: "dashed")))
      place(left + horizon, dx: 10mm, rotate(-90deg, reflow: true,
        text(fill: rp.muted, size: 10pt, stack(dir: ltr, spacing: 12mm,
          field(if rp.zh [姓名] else [Name], 42mm),
          field(if rp.zh [学号] else [Student ID], 45mm),
          field(if rp.zh [班级] else [Class], 34mm),
        )),
      ))
    },
  )
  set par(leading: .65em)
  text(size: 10pt, fill: rp.pine, weight: "bold")[#subject #h(1fr) #duration]
  v(.6em)
  text(size: 20pt, weight: "bold", title)
  line(length: 100%, stroke: 1.3pt + rp.rose)
  text(fill: rp.muted, instructions)
  v(.5em)
  context {
    let marks = query(<rp-points>).map(it => it.value)
    table(columns: (auto,) + (1fr,) * (marks.len()+1), align: center, inset: 7pt,
      stroke: (x: none, y: .5pt + rp.rule),
      table.header(if rp.zh [题号] else [Question], ..range(1,marks.len()+1).map(str),
        if rp.zh [总分] else [Total]),
      if rp.zh [满分] else [Points], ..marks.map(str), str(marks.sum()),
      if rp.zh [得分] else [Score], ..([],) * (marks.len()+1),
    )
  }
  body
}
