#import "rosepine/slides.typ": style, deck, frame, callout

#let rp = style(lang: "zh", night: false)
#deck(
  rp, handout: ++HANDOUT++,
  title: "++PROJECT-TITLE-ZH++", subtitle: "++PROJECT-SUBTITLE-ZH++",
  author: "++PROJECT-AUTHORS++",

  frame([如何快速算出前一百个正整数的和？], section: [从两端配对])[
    把数列倒过来写一遍，再逐列相加。
    $ mat(
      S, = 1, + 2, + dots.c, + 99, + 100;
      S, = 100, + 99, + dots.c, + 2, + 1;
      2S, = 101, + 101, + dots.c, + 101, + 101;
      delim: #none, augment: #(hline: 2, stroke: .5pt + rp.ink),
    ) $
    每列的和都是 #text(fill: rp.love)[101]，一共 100 列，所以 $S = 5050$。
  ],
  frame([等差数列求和], section: [推广到任意项数])[
    #callout(rp, [配对规律])[
      等差数列中，从两端数起位置相同的两项之和等于 $a_1 + a_n$。
    ]
    $ S_n = sum_(k=1)^n a_k = (n(a_1 + a_n))/2 $
    #callout(rp, [思考], alert: true)[当 $n$ 是奇数时，中间的一项和谁配对？]
  ],
)
