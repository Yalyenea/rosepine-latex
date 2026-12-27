#import "rosepine/poster.typ": style, poster, column, feature

#let rp = style(lang: "en", night: false)

// Two triangular arrays form a rectangle.
#let dot-array(n) = grid(
  columns: (1fr,) * (n + 1), align: center, row-gutter: .55em,
  ..range(n * (n + 1)).map(i => {
    let row = calc.quo(i, n + 1)
    circle(radius: .88em, fill: if calc.rem(i, n + 1) <= row { rp.pine } else { rp.rose })
  }),
)

#poster(
  rp, landscape: true,
  title: "++PROJECT-TITLE++", author: "++PROJECT-AUTHORS++", affiliation: "++COURSE++",
  takeaway: [The sum of an arithmetic sequence equals its length times the average of its first and last terms.],

  column(rp, [01], [Observation])[
    = Start at the ends
    Write the integers from $1$ to $100$ in a row. Pair the first term with the last, then the second with the next-to-last.
    $ 1 + 100 &= 101 \
      2 + 99 &= 101 \
      3 + 98 &= 101 $
    Moving inward adds one on the left and subtracts one on the right. Each pair has the same sum.

    #feature(rp, [One hundred terms])[
      There are $50$ pairs, each worth $101$.
      $ S_100 = 50 times 101 = 5050 $
    ]
    = Odd lengths
    Pairing $1,2,3,4,5$ leaves $3$ in the middle. With a reversed copy of the sequence, the middle term pairs with itself.
  ],

  column(rp, [02], [Geometry])[
    #feature(rp, [Five rows, six columns])[
      Each row represents one term. Rotate a second copy by $180 degree$ to complete the rectangle.
      #v(.6em)
      #dot-array(5)
      #v(.5em)
      #align(center)[#text(fill: rp.pine)[Original] #h(1em) #text(fill: rp.love)[Reversed copy]]
      $ 2 S_5 = 5 times 6 quad ==> quad S_5 = 15 $
    ]
    = Extending to n rows
    Row $k$ holds $k$ blue dots and $n+1-k$ pink dots. Each row has $n+1$ dots. Half of the $n(n+1)$ dots belong to the original array.
    $ 1 + 2 + dots.c + n = (n(n+1))/2 $
  ],

  column(rp, [03], [Application])[
    = Arithmetic sequences
    Let $a_1$ be the first term and $d$ the common difference. Terms paired from opposite ends have offsets that cancel.
    $ a_k &= a_1 + (k-1)d \
      a_(n+1-k) &= a_n - (k-1)d $
    #feature(rp, [Sum formula])[
      Adding both sequences gives $n$ pairs, each worth $a_1+a_n$.
      $ S_n = (n(a_1 + a_n))/2 $
    ]
    = Theater seating
    The first row has $12$ seats. Each new row adds two seats. The tenth row has $30$, giving an average of $21$ per row.
    #align(center, table(columns: 3, align: center,
      [Rows], [Last row], [Total seats],
      [5], [20], [80], [10], [30], [210], [15], [40], [390],
    ))
  ],
)
