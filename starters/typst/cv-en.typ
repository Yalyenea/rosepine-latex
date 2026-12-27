#import "rosepine/writing.typ": style, cv, entry, detail
#let rp = style(lang: "en", night: false)
// The people, organizations and activities in this example are fictional.
#show: cv.with(
  rp, name: "Alex Chen", role: [Information designer#h(1em)Editorial and data graphics],
  contact: [
    Hangzhou#h(1em)#link("mailto:alex@example.org")[alex\@example.org] \
    #link("https://example.org")[example.org]
  ],
)

= Experience
#entry(rp, [Apr 2024 – Present], [Information designer], org: [Brook Studio])[
  Designed 32 charts for the city transport report. Editors can now update both print and web editions from a single spreadsheet of bus, rail and cycling data.
]
#entry(rp, [Jul 2021 – Mar 2024], [Visual editor], org: [Shoreline Magazine])[
  Designed features for 18 issues and verified maps with reporters. Wrote a layout and proofing guide so new editors could prepare their own first proofs.
]
#entry(rp, [Jul 2020 – Dec 2020], [Graphic design intern], org: [Westbridge Museum])[
  Made bilingual guides for two exhibitions. Walked the galleries with visitors and revised floor plans and directional signs before the guides went to print.
]

= Selected projects
#entry(rp, [2026], [After the Last Train], org: [Interactive map])[
  Mapped 46 night bus routes by departure time and transfer point. Worked with a developer to build a timeline that riders can adjust with one thumb.
]
#entry(rp, [2025], [Four Seasons on the River], org: [Foldout chart])[
  Plotted a year of readings from three river gauges. Used line styles to distinguish estimates from observations and repeated the scale at each fold.
]
#entry(rp, [2023], [Ten Minutes on Foot], org: [Neighborhood map])[
  Mapped six walks with four illustrators. Tested the proofs with residents and added step-free entrances, ramps and benches along each route.
]

= Education
#entry(rp, [2017 – 2021], [BA in Visual Communication], org: [South Lake School of Design])[
  Tested two sets of bilingual signs on a campus walk. Changed the order and size of place names after observing where first-time visitors stopped or turned back.
]

= Awards and community work
#entry(rp, [2025], [Jury Prize in Editorial Design], org: [Riverside Design Week])[
  Four Seasons on the River was exhibited at full size in the annual design show.
]
#entry(rp, [2024 – Present], [Volunteer mapmaking instructor], org: [South Street Library])[
  Lead quarterly workshops where residents map old street names from oral histories.
]

= Skills and languages
#detail([Design])[InDesign, Illustrator, Typst and LaTeX for publication layouts and print proofs.]
#detail([Data])[Python, pandas, QGIS and SVG for reproducible charts and maps.]
#detail([Languages])[Native Mandarin and professional English for design briefs and presentations.]
