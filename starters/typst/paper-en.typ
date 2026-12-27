#import "rosepine/documents.typ": style, article, panel

#let rp = style(lang: "en", night: false)
#show: article.with(
  rp, title: "++PROJECT-TITLE++", author: "++PROJECT-AUTHORS++", affiliation: "++PROJECT-AFFIL++",
  abstract: [We derive a sum formula by pairing terms from opposite ends of an arithmetic sequence. Three examples illustrate why the formula works for both odd and even lengths.],
  keywords: [Arithmetic sequences, finite sums, pairing],
)

= Introduction
How many operations does it take to add the integers from 1 to 100? Observing the two ends of the sequence simplifies the calculation. See @concrete for more techniques.

= Method
Let $a_k = a_1 + (k-1)d$. Add the sequence to its reverse. Each pair sums to $a_1 + a_n$.
#panel(rp)[
  $ S_n = sum_(k=1)^n a_k = (n(a_1+a_n))/2 $ <sum>
]

// Break this short example before the results. Remove for continuous flow.
#if sys.inputs.at("format", default: "single") == "double" { colbreak() }
= Results
For $a_k = k$, @sum gives the values in @results. When $n$ is odd, the middle term pairs with itself.

#figure(
  table(columns: 3, align: center, table.header([Length], [Sum of endpoints], [Total]),
    [5], [6], [15], [10], [11], [55], [100], [101], [5050]),
  caption: [Sums of consecutive positive integers],
) <results>

#bibliography("refs.bib", style: "ieee", title: [References])
