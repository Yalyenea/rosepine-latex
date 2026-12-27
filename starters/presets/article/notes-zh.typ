#import "rosepine/documents.typ": style, article, panel

#let rp = style(lang: "zh", night: false)
#show: article.with(
  rp, title: "++PROJECT-TITLE-ZH++", author: "++PROJECT-AUTHORS++",
  course: "++COURSE++", tag: "++PROJECT-SUBTITLE-ZH++",
)

= 等差数列的前 $n$ 项和
从 $1$ 加到 $100$，逐项相加需要做 $99$ 次加法。观察两端的数，可以把问题化成一次乘法。

*定义*　若相邻两项之差 $a_(k+1)-a_k$ 为常数 $d$，则称 $(a_k)$ 为等差数列，$d$ 为公差。

*定理*　从两端数起位置相同的两项之和为 $a_1+a_n$。

*证明*　由 $a_k = a_1 + (k-1)d$ 和 $a_(n+1-k) = a_n - (k-1)d$，两式相加即得。

= 倒序相加
把前 $n$ 项按正序和倒序各写一次。两行相加得到 $n$ 对数，每对之和相同。
#panel(rp)[
  $ 2S_n = sum_(k=1)^n (a_k + a_(n+1-k)) = n(a_1+a_n)
    quad ==> quad S_n = (n(a_1+a_n))/2. $
]

*例*　取 $a_k=k$，则 $S_100=100 times 101 / 2=5050$。

*注*　当 $n$ 是奇数时，中间一项与自己配对，公式依然成立。
