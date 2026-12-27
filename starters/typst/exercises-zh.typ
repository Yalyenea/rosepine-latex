#import "rosepine/documents.typ": style, article, problem, solution

#let rp = style(lang: "zh", night: false)
#show: article.with(
  rp, title: "++PROJECT-TITLE-ZH++", author: "++PROJECT-AUTHORS++",
  course: "++COURSE++", tag: "++PROJECT-SUBTITLE-ZH++", due: "++DUE++",
)

#problem(rp, points: [10 分])[
  求从 $1$ 到 $100$ 的所有正整数之和，写出配对过程。
]
#solution(rp)[
  把首尾两个数配成一对，共 $50$ 对，每对的和为 $101$。总和为 $50 times 101=5050$。
]

#problem(rp, points: [15 分])[
  剧场第一排有 $12$ 个座位，往后每排比上一排多 $2$ 个。前 $10$ 排共有多少个座位？
]
#solution(rp)[
  第十排有 $12+9 times 2=30$ 个座位。由等差数列求和公式，
  $ S_10 = (10(12+30))/2 = 210. $
]
