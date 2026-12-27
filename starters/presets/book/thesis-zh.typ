#import "rosepine/documents.typ": style, manuscript, panel

#let rp = style(lang: "zh", night: false)
#show: manuscript.with(
  rp, title: "++PROJECT-TITLE-ZH++", subtitle: "++PROJECT-SUBTITLE-ZH++",
  author: "++PROJECT-AUTHORS++", school: "++PROJECT-AFFIL++",
  degree: [博士学位论文], supervisor: [指导教师　姓名],
  front: [
    #heading(numbering: none)[摘要]
    本文用倒序配对法推导等差数列求和公式，再用点阵计数验证自然数求和的特例。

    *关键词*　等差数列，有限求和，配对法

    #heading(numbering: none)[Abstract]
    Reversing a finite arithmetic sequence gives a formula for its sum.
    Counting dots verifies the special case of consecutive integers.

    *Keywords*　Arithmetic sequences, finite sums, pairing
  ],
)

= 绪论
== 研究问题
当数列的项数增加时，逐项累加的工作量也随之增加。若已知数列的公差，可以只用项数和首末两项计算总和。有关有限求和的其他方法见 @concrete。

= 配对法
== 证明
由 $a_k = a_1 + (k-1)d$ 可得 $a_k + a_(n+1-k) = a_1 + a_n$，故
$ 2S_n = sum_(k=1)^n (a_k + a_(n+1-k)) = n(a_1 + a_n). $ <pair>

== 几何验证
#panel(rp, result: true)[
  当 $a_k=k$ 时，两份三角点阵恰好拼成一个长为 $n+1$、宽为 $n$ 的矩形。点数与 @pair 一致。
]

#bibliography("refs.bib", style: "ieee", title: [参考文献])
