#import "rosepine/documents.typ": style, article, panel

#let rp = style(lang: "zh", night: false)
#show: article.with(
  rp, title: "++PROJECT-TITLE-ZH++", author: "作者", affiliation: "单位",
  abstract: [等差数列中，位于两端的项可以成对相加。本文用倒序配对法给出求和公式，并用三个例子说明公式对奇数和偶数项都成立。],
  keywords: [等差数列，有限求和，配对法],
)

= 引言
从 $1$ 加到 $100$ 需要多少次运算？观察首尾两项的关系可以简化计算。有限求和的相关技巧见 @concrete。

= 方法
令 $a_k = a_1 + (k-1)d$，正序与倒序的两列相加，每对的和均为 $a_1 + a_n$。
#panel(rp)[
  $ S_n = sum_(k=1)^n a_k = (n(a_1+a_n))/2 $ <sum>
]

// 短示例在结果一节换栏。正文较长时可删除下一行。
#if sys.inputs.at("format", default: "single") == "double" { colbreak() }
= 结果
取 $a_k = k$，由 @sum 得到 @results 中的结果。若 $n$ 是奇数，中间项与自身配对。

#figure(
  table(columns: 3, align: center, table.header([项数], [首末项之和], [总和]),
    [5], [6], [15], [10], [11], [55], [100], [101], [5050]),
  caption: [连续正整数的和],
) <results>

#bibliography("refs.bib", style: "ieee", title: [参考文献])
