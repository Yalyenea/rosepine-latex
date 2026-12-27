#import "rosepine/documents.typ": style, article, problem, solution

#let rp = style(lang: "en", night: false)
#show: article.with(
  rp, title: "++PROJECT-TITLE++", author: "++PROJECT-AUTHORS++",
  course: "++COURSE++", tag: "++PROJECT-SUBTITLE++", due: "++DUE++",
)

#problem(rp, points: [10 points])[
  Find the sum of the integers from $1$ to $100$. Show how you paired the terms.
]
#solution(rp)[
  Pair the first and last terms and continue inward. The $50$ pairs each sum to $101$, giving $50 times 101=5050$.
]

#problem(rp, points: [15 points])[
  A theater has $12$ seats in the first row and two more in each successive row. How many seats are in the first ten rows?
]
#solution(rp)[
  The tenth row has $12+9 times 2=30$ seats. The sum formula gives
  $ S_10 = (10(12+30))/2 = 210. $
]
