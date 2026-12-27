#import "rosepine/writing.typ": style, report, metric, bar
#let rp = style(lang: "en", night: false)
#show: report.with(
  rp, title: "++PROJECT-TITLE++", series: [TECHNICAL REPORT   \/   TYPESETTING     TR–01],
  byline: [Measuring build time · Publishing lab #h(1fr) ++YEAR++-++MONTH++-++DAY++],
)

#grid(columns: (1fr, 1fr, 1fr),
  metric(rp, [4.8 s], [Clean build]),
  metric(rp, [1.2 s], [Text edit]),
  metric(rp, [75%], [Time saved]),
)

= Question
How long does it take to rebuild a 24-page document with six vector figures? This example compares the time spent waiting after three different kinds of edits.

= Method
Keep the compiler, fonts and input files fixed. Change one variable at a time. Run each case five times and report the median time from launch to the final PDF, including the table of contents and cross-references.

= Results
#bar(rp, [Clean build], 100%, [4.8 s])
#bar(rp, [New figure], 62.5%, [3.0 s])
#bar(rp, [Text edit], 25%, [1.2 s], accent: true)
#text(size: .9em, fill: rp.muted)[Figure 1. Median build time. The scale starts at zero and ends at 4.8 seconds.]

Editing one line of text reduced build time from 4.8 to 1.2 seconds. Replacing a figure took 3.0 seconds, midway between the other two cases.

= Recommendation and limits
Keep the cache during editing and perform a clean build before release. These figures illustrate the layout. Record the hardware, compiler version and cache state before comparing measurements from different machines.
