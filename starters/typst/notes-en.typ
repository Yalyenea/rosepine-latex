#import "rosepine/documents.typ": style, article, panel

#let rp = style(lang: "en", night: false)
#show: article.with(
  rp, title: "++PROJECT-TITLE++", author: "++PROJECT-AUTHORS++",
  course: "++COURSE++", tag: "++PROJECT-SUBTITLE++",
)

= Sums of arithmetic sequences
Adding the integers from $1$ to $100$ takes $99$ additions. Pairing terms from opposite ends turns the same calculation into a multiplication.

*Definition.* A sequence $(a_k)$ is arithmetic if the difference $a_(k+1)-a_k$ is a constant $d$.

*Theorem.* Terms equally far from opposite ends of a finite arithmetic sequence sum to $a_1+a_n$.

*Proof.* Add the identities $a_k = a_1 + (k-1)d$ and $a_(n+1-k) = a_n - (k-1)d$.

= Reversing the sum
Write the first $n$ terms in order, then in reverse. Adding the two rows gives $n$ pairs with the same sum.
#panel(rp)[
  $ 2S_n = sum_(k=1)^n (a_k + a_(n+1-k)) = n(a_1+a_n)
    quad ==> quad S_n = (n(a_1+a_n))/2. $
]

*Example.* For $a_k=k$, we get $S_100=100 times 101 / 2=5050$.

*Remark.* When $n$ is odd, the middle term pairs with itself.
