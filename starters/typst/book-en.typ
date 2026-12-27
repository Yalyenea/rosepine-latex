#import "rosepine/documents.typ": style, manuscript, panel

#let rp = style(lang: "en", night: false)
#show: manuscript.with(
  rp, title: "++PROJECT-TITLE++", subtitle: "++PROJECT-SUBTITLE++",
  author: "++PROJECT-AUTHORS++",
  front: [
    #heading(numbering: none)[Preface]
    This book explores how symmetry simplifies sums. The first chapter assumes only elementary algebra.
  ],
)

= Arithmetic sequences
== Pairing opposite terms

Let $a_k = a_1 + (k-1)d$. Add the first and last terms, then the second and next-to-last. Each pair has the same sum.

#panel(rp)[
  $ a_k + a_(n+1-k) = a_1 + a_n $
]

== Partial sums
Write the sequence in both orders and add the two rows column by column.
$ S_n = sum_(k=1)^n a_k = (n(a_1+a_n))/2 $ <sum>

#panel(rp, result: true)[
  Taking $a_k = k$ in @sum gives $1 + 2 + dots.c + 100 = 5050$.
]

= Triangular numbers
== Counting dots
Two identical triangular arrays of dots form an $n times (n+1)$ rectangle. This gives a geometric proof of @sum.
