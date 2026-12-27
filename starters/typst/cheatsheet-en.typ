#import "rosepine/cheatsheet.typ": style, cheatsheet, topic
#let rp = style(lang: "en", night: false)

#cheatsheet(
  rp, title: "++PROJECT-TITLE++", subtitle: "Sequences and sums",
  topic([Arithmetic progression], $a_n=a_1+(n-1)d$, [Each step adds the same difference.]),
  topic([Arithmetic sum], $S_n=(n(a_1+a_n))/2$, [Multiply the mean by the count.]),
  topic([Geometric progression], $a_n=a_1 q^(n-1)$, [Each step uses the same ratio.]),
  topic([Geometric sum], $S_n=a_1 (1-q^n)/(1-q)$, [For a common ratio other than one.]),
  topic([Counting numbers], $1 + dots.c + n=(n(n+1))/2$, [The nth triangular number.]),
  topic([Odd numbers], $1+3+dots.c+(2n-1)=n^2$, [Sum the first n positive odd numbers.]),
  topic([Squares], $sum_(k=1)^n k^2=(n(n+1)(2n+1))/6$, [Square each term before adding.]),
  topic([Cubes], $sum_(k=1)^n k^3=((n(n+1))/2)^2$, [The square of a triangular number.]),
  topic([Telescoping], $sum_(k=1)^n (a_k-a_(k+1))=a_1-a_(n+1)$, [Only the first and last terms remain.]),
  topic([Partial fractions], $1/(k(k+1))=1/k-1/(k+1)$, [Useful for positive integer indices.]),
  topic([Binomial coefficients], $binom(n,k)=(n!)/(k!(n-k)!)$, [Choose k of n distinct elements.]),
  topic([Counting subsets], $sum_(k=0)^n binom(n,k)=2^n$, [Include or exclude each item.]),
)
