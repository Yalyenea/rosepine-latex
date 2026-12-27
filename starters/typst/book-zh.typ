#import "rosepine/documents.typ": style, manuscript, panel

#let rp = style(lang: "zh", night: false)
#show: manuscript.with(
  rp, title: "++PROJECT-TITLE-ZH++", subtitle: "++PROJECT-SUBTITLE-ZH++",
  author: "++PROJECT-AUTHORS++",
  front: [
    #heading(numbering: none)[前言]
    这本书从等差数列出发，讨论如何借助对称性化简求和。读者只需了解基本的代数运算。
  ],
)

= 等差数列
== 从两端配对

设 $a_k = a_1 + (k-1)d$。将首项与末项、第二项与倒数第二项分别相加，得到相同的和。

#panel(rp)[
  $ a_k + a_(n+1-k) = a_1 + a_n $
]

== 前 n 项和
把数列按正序和倒序各写一次，两行逐列相加。
$ S_n = sum_(k=1)^n a_k = (n(a_1+a_n))/2 $ <sum>

#panel(rp, result: true)[
  令 $a_k = k$，由 @sum 得 $1 + 2 + dots.c + 100 = 5050$。
]

= 三角数
== 点阵的面积
将两份相同的三角点阵拼成一个 $n times (n+1)$ 的矩形，即可从几何角度验证 @sum。
