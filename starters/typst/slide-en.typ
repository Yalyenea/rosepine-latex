#import "rosepine/slides.typ": style, deck, frame, callout

#let rp = style(lang: "en", night: false)
#deck(
  rp, handout: ++HANDOUT++,
  title: "++PROJECT-TITLE++", subtitle: "++PROJECT-SUBTITLE++",
  author: "++PROJECT-AUTHORS++",

  frame([How fast can we add the numbers from 1 to 100?], section: [Pairing opposite terms])[
    Write the sum in reverse order, then add each column.
    $ mat(
      S, = 1, + 2, + dots.c, + 99, + 100;
      S, = 100, + 99, + dots.c, + 2, + 1;
      2S, = 101, + 101, + dots.c, + 101, + 101;
      delim: #none, augment: #(hline: 2, stroke: .5pt + rp.ink),
    ) $
    All 100 columns add up to #text(fill: rp.love)[101] each, so $S = 5050$.
  ],
  frame([Summing an arithmetic sequence], section: [Generalizing to any length])[
    #callout(rp, [Pairing rule])[
      In an arithmetic sequence, terms equally far from opposite ends always sum to $a_1 + a_n$.
    ]
    $ S_n = sum_(k=1)^n a_k = (n(a_1 + a_n))/2 $
    #callout(rp, [Question], alert: true)[Which term pairs with the middle term when $n$ is odd?]
  ],
)
