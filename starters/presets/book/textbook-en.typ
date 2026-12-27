#import "rosepine/documents.typ": style, manuscript, panel
#let rp = style(lang: "en", night: false)
#show: manuscript.with(
  rp, title: "++PROJECT-TITLE++", subtitle: "Student edition",
  author: "++PROJECT-AUTHORS++",
  front: [
    #heading(numbering: none)[How to use this book]
    Start each chapter with its learning goals, follow the worked example, then try the questions at the end. A pencil and squared paper will help.
  ],
)

= Counting paths
#panel(rp)[*Learning goals*　Represent a path as a sequence and count the possible sequences using binomial coefficients.]

== From a path to a sequence
Each shortest path across a rectangular grid consists of right and upward steps. If the destination is three blocks east and two north, every shortest path contains five steps.

== Choosing positions
Choose which two of the five steps go north. All remaining steps must go east. The choice determines a unique path.
$ binom(5,2) = (5!)/(2! thin 3!) = 10. $

#panel(rp, result: true)[*Worked example*　To move four blocks east and three north, choose three of seven positions. There are 35 possible paths.]

== Exercises
+ How many shortest paths cross a square grid two blocks on each side?
+ For the same square, how many paths pass through the center?

#text(size: .9em, fill: rp.muted)[Hint. Split the path at the center and multiply the two counts.]
