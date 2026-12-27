#import "rosepine/writing.typ": style, cv, entry, detail
#let rp = style(lang: "en", night: false)
// The people, organizations and activities in this example are fictional.
#show: cv.with(
  rp, name: "Jamie Lin", role: "Researcher in information design",
  contact: [
    #link("mailto:lin@example.org")[lin\@example.org] \
    #link("https://example.org")[example.org]
  ],
)

= Research interests
#detail([Focus])[How bilingual labels and map density affect route choices for first-time visitors.]
#detail([Methods])[Eye tracking, timed navigation tasks, interviews and data analysis in R and Python.]

= Education
#entry(rp, [2022 – 2026], [PhD in Design], org: [South Lake School of Design])[
  Dissertation on reading paths in bilingual wayfinding. Examined how language order and type size in station names affect gaze and transfer decisions.
]
#entry(rp, [2018 – 2022], [BA in Visual Communication], org: [Eastbank University])[
  Studied typography and digital media. Designed a walking map for readers with low vision.
]

= Research projects
#entry(rp, [2024 – 2026], [Bilingual station names and transfers], org: [Project lead])[
  Designed 24 transit diagrams and recruited 96 participants. Matched gaze data to route choices to separate time spent finding names from time spent checking transfers.
]
#entry(rp, [2022 – 2024], [Map orientation and location finding], org: [Research assistant])[
  Compared north-up and forward-facing maps at four neighborhood entrances. Coded interviews and prepared the study materials and analysis scripts.
]

= Selected publications
#entry(rp, [2026], [Reading Paths Across Scripts in Bilingual Station Names])[
  J. Lin and M. Chen. Journal of Information Graphics, 8(2), 34–49.
]
#entry(rp, [2025], [How Map Orientation Affects Initial Location Finding])[
  J. Lin. Proceedings of the Urban Visual Studies Conference, 112–119.
]
#entry(rp, [2024], [Type Size and Label Density on Public Maps])[
  M. Chen, J. Lin and N. Meng. Design and Cognition, 6(1), 18–31.
]

= Teaching
#entry(rp, [2024 – 2025], [Information Graphics], org: [South Lake School of Design · Teaching assistant])[
  Led weekly workshops for 36 undergraduates on checking sources, choosing charts and writing annotations. Advised students on print and web maps of transit data.
]

= Talks and service
#entry(rp, [2026], [From Eye Movements to Transfer Decisions], org: [Public Design Forum · Invited talk])[
  Showed how gaze paths and interviews reveal where riders pause to check a route.
]
#entry(rp, [2025], [Student paper reviewer], org: [Urban Visual Studies Conference])[
  Reviewed student submissions and gave feedback on study design and data graphics.
]
