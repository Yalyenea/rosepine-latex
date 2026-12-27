#import "rosepine/poster.typ": style, poster, column, feature

#let rp = style(lang: "zh", night: false)

// 两份三角点阵拼成一个矩形。
#let dot-array(n) = grid(
  columns: (1fr,) * (n + 1), align: center, row-gutter: .55em,
  ..range(n * (n + 1)).map(i => {
    let row = calc.quo(i, n + 1)
    circle(radius: .88em, fill: if calc.rem(i, n + 1) <= row { rp.pine } else { rp.rose })
  }),
)

#poster(
  rp, landscape: true,
  title: "++PROJECT-TITLE-ZH++", author: "++PROJECT-AUTHORS++", affiliation: "++COURSE++",
  takeaway: [把等差数列倒过来写一遍，每列的和都相同。数列的和等于项数乘以首末两项的平均值。],

  column(rp, [01], [观察规律])[
    = 从两端开始
    把从 $1$ 到 $100$ 的正整数写成一行。将第一项和最后一项配对，再把第二项和倒数第二项配对。
    $ 1 + 100 &= 101 \
      2 + 99 &= 101 \
      3 + 98 &= 101 $
    左端每前进一步加 $1$，右端每后退一步减 $1$，所以每一对的和都一样。

    #feature(rp, [一百个数，五十对])[
      共有 $50$ 对数，每对之和为 $101$。
      $ S_100 = 50 times 101 = 5050 $
    ]
    = 如果项数为奇数
    取 $1,2,3,4,5$，配成两对后还剩一个 $3$。把数列的副本倒过来，中间的 $3$ 就和自己配对。
  ],

  column(rp, [02], [几何解释])[
    #feature(rp, [五行，六列])[
      以每行的点数表示一项。把一份相同的点阵旋转 $180 degree$，两份恰好拼成一个矩形。
      #v(.6em)
      #dot-array(5)
      #v(.5em)
      #align(center)[#text(fill: rp.pine)[原数列] #h(1em) #text(fill: rp.love)[倒序副本]]
      $ 2 S_5 = 5 times 6 quad ==> quad S_5 = 15 $
    ]
    = 推广到 n 行
    第 $k$ 行有 $k$ 个蓝点和 $n+1-k$ 个粉点，每行共有 $n+1$ 个点。矩形共有 $n(n+1)$ 个点，其中一半属于原数列。
    $ 1 + 2 + dots.c + n = (n(n+1))/2 $
  ],

  column(rp, [03], [从公式到应用])[
    = 等差数列
    设首项为 $a_1$，公差为 $d$。第 $k$ 项与倒数第 $k$ 项中，含 $d$ 的变化量恰好抵消。
    $ a_k &= a_1 + (k-1)d \
      a_(n+1-k) &= a_n - (k-1)d $
    #feature(rp, [求和公式])[
      正序与倒序相加得到 $n$ 对数，每对之和均为 $a_1+a_n$。
      $ S_n = (n(a_1 + a_n))/2 $
    ]
    = 剧场里有多少座位
    第一排有 $12$ 个座位，每往后移一排增加 $2$ 个。第十排有 $30$ 个座位，平均每排 $21$ 个。
    #align(center, table(columns: 3, align: center,
      [排数], [末排座位], [座位总数],
      [5], [20], [80], [10], [30], [210], [15], [40], [390],
    ))
  ],
)
