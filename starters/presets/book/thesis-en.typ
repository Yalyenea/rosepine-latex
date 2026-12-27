#import "rosepine/documents.typ": style, manuscript, panel

#let rp = style(lang: "en", night: false)
#show: manuscript.with(
  rp, title: "++PROJECT-TITLE++", subtitle: "++PROJECT-SUBTITLE++",
  author: "++PROJECT-AUTHORS++", school: "++PROJECT-AFFIL++",
  degree: [Doctor of Philosophy], supervisor: [Supervisor · Name],
  front: [
    #heading(numbering: none)[Abstract]
    Reversing a finite arithmetic sequence gives a formula for its sum.
    Counting dots verifies the special case of consecutive integers.

    *Keywords* Arithmetic sequences, finite sums, pairing

    #heading(numbering: none)[Acknowledgments]
    I thank my colleagues for suggesting the geometric proof.
  ],
)

= Introduction
== Research question
Adding terms one at a time takes longer as the sequence grows. Can we recover the total from just the length and the two endpoints? See @concrete for other techniques for finite sums.

= Pairing
== Proof
Since $a_k = a_1 + (k-1)d$, we have $a_k + a_(n+1-k) = a_1 + a_n$. Thus
$ 2S_n = sum_(k=1)^n (a_k + a_(n+1-k)) = n(a_1 + a_n). $ <pair>

== Geometric verification
#panel(rp, result: true)[
  For $a_k = k$, two triangular arrays of dots form an $n times (n+1)$ rectangle. The number of dots agrees with @pair.
]

#bibliography("refs.bib", style: "ieee", title: [References])
