#import "rosepine/exam.typ": style, article, exam, edition, problem, solution, teacher-note

#let rp = style(lang: "zh", night: false)
#let title = "++PROJECT-TITLE-ZH++"
#show: if edition in ("exam", "key") {
  exam.with(
    rp, title: title, subject: [数学基础　A 卷], duration: [45 分钟],
    instructions: [请写出推导过程，答案写在对应题目下方。],
  )
} else {
  article.with(
    rp, title: title, author: "++PROJECT-AUTHORS++",
    course: "++COURSE++", tag: "++PROJECT-SUBTITLE-ZH++", due: "++DUE++",
  )
}

#problem(rp, points: 20)[
  同时掷两枚均匀的六面骰子，点数之和为 7 的概率是多少？
]
#solution(rp, lines: 3)[
  共有 36 种等可能的结果，恰好 6 种的和为 7，故概率为 $1/6$。
]
#teacher-note(rp)[评分提示：区分两枚骰子的次序。]

#problem(rp, points: 30)[
  袋中有 3 个红球和 2 个蓝球。不放回地随机取出两个，求两球同色的概率。
]
#solution(rp, lines: 4)[
  从 5 个球中任选两个，共有 10 种等可能的选法。其中 3 种为双红，1 种为双蓝，同色概率为 $4/10=2/5$。
]
#teacher-note(rp)[评分提示：检查是否考虑了双红和双蓝两种情况。]

#problem(rp, points: 50)[
  沿用上一题的抽取方式。已知两球中至少有一个红球，求两个都是红球的条件概率，并说明理由。
]
#solution(rp, lines: 5)[
  排除双蓝后还剩 9 种等可能的选法，双红占其中 3 种，条件概率为 $3/9=1/3$。
]
#teacher-note(rp)[评分提示：条件成立后，样本空间只剩九种选法。]
