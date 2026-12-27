#import "rosepine/cheatsheet.typ": style, cheatsheet, topic
#let rp = style(lang: "zh", night: false)

#cheatsheet(
  rp, title: "++PROJECT-TITLE-ZH++", subtitle: "数列与求和",
  topic([等差数列], $a_n=a_1+(n-1)d$, [相邻两项相差一个公差。]),
  topic([等差求和], $S_n=(n(a_1+a_n))/2$, [首末项的平均值乘以项数。]),
  topic([等比数列], $a_n=a_1 q^(n-1)$, [每次乘以固定的公比。]),
  topic([等比求和], $S_n=a_1 (1-q^n)/(1-q)$, [公比不等于一时适用。]),
  topic([自然数之和], $1 + dots.c + n=(n(n+1))/2$, [也称为第 n 个三角数。]),
  topic([奇数之和], $1+3+dots.c+(2n-1)=n^2$, [前 n 个正奇数之和。]),
  topic([平方和], $sum_(k=1)^n k^2=(n(n+1)(2n+1))/6$, [从一开始逐项平方。]),
  topic([立方和], $sum_(k=1)^n k^3=((n(n+1))/2)^2$, [恰好是三角数的平方。]),
  topic([裂项相消], $sum_(k=1)^n (a_k-a_(k+1))=a_1-a_(n+1)$, [中间各项两两抵消。]),
  topic([分式拆解], $1/(k(k+1))=1/k-1/(k+1)$, [对正整数 k 可直接使用。]),
  topic([二项式系数], $binom(n,k)=(n!)/(k!(n-k)!)$, [从 n 个不同元素中任选 k 个。]),
  topic([子集个数], $sum_(k=0)^n binom(n,k)=2^n$, [每个元素都有选与不选两种可能。]),
)
