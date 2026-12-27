#import "rosepine/exam.typ": style, article, exam, edition, problem, solution, teacher-note

#let rp = style(lang: "en", night: false)
#let title = "++PROJECT-TITLE++"
#show: if edition in ("exam", "key") {
  exam.with(
    rp, title: title, subject: [Mathematics · Form A], duration: [45 minutes],
    instructions: [Show your reasoning in the space provided.],
  )
} else {
  article.with(
    rp, title: title, author: "++PROJECT-AUTHORS++",
    course: "++COURSE++", tag: "++PROJECT-SUBTITLE++", due: "++DUE++",
  )
}

#problem(rp, points: 20)[
  Roll two fair six-sided dice. What is the probability that their sum is seven?
]
#solution(rp, lines: 3)[
  Six of the 36 equally likely outcomes sum to seven. The probability is $1/6$.
]
#teacher-note(rp)[Marking guide: Count the two dice in order.]

#problem(rp, points: 30)[
  A bag contains three red balls and two blue balls. Draw two at random without replacement. Find the probability that they match.
]
#solution(rp, lines: 4)[
  Of ten possible pairs, three are red pairs and one is a blue pair. The probability of a match is $4/10=2/5$.
]
#teacher-note(rp)[Marking guide: Award credit for both possible colors.]

#problem(rp, points: 50)[
  Use the same experiment. Given that at least one ball is red, find the conditional probability that both are red. Justify your answer.
]
#solution(rp, lines: 5)[
  Excluding the blue pair leaves nine equally likely pairs. Three are red pairs, so the conditional probability is $3/9=1/3$.
]
#teacher-note(rp)[Marking guide: Check that the denominator is nine.]
