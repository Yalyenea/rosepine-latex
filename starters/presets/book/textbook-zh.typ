#import "rosepine/documents.typ": style, manuscript, panel
#let rp = style(lang: "zh", night: false)
#show: manuscript.with(
  rp, title: "++PROJECT-TITLE-ZH++", subtitle: "学生用书",
  author: "++PROJECT-AUTHORS++",
  front: [
    #heading(numbering: none)[使用说明]
    每章先列出学习目标，再通过例题说明推理过程。阅读时请准备一张方格纸，完成章末练习后再对照提示。
  ],
)

= 格点路径的计数
#panel(rp)[*学习目标*　用步子组成的序列表示路径，利用组合数计算不同最短路径的数量。]

== 把路径写成序列
在矩形方格中，从左下角走到右上角的最短路径只包含向右和向上两种步子。终点向右三格、向上两格时，每条最短路径都有五步。

== 选择位置
从五个位置中选出两个放置向上的步子，其余位置只能向右。每一种选法恰好对应一条最短路径。
$ binom(5,2) = (5!)/(2! thin 3!) = 10. $

#panel(rp, result: true)[*例题*　向右四格、向上三格时，需要从七个位置中选出三个向上的步子，共有 35 条最短路径。]

== 章末练习
+ 在边长为两格的正方形方格中，一共有多少条最短路径？
+ 其中有多少条经过正方形的中心？

#text(size: .9em, fill: rp.muted)[提示：以中心为界分成两段，分别计数，再应用乘法原理。]
