#import "common.typ": *

#title-slide[
  $lambda$: Untyped Lambda Calculus
]

#slide(title: [Syntax: $lambda$-terms])[

  $
    M, N & in Lambda & defeq & x           &    comment("variable") \
         &           &     | & abstl(x, M) & comment("abstraction") \
         &           &     | & M N         & comment("application")
  $

  #pause

  Intuition about $lambda$ terms:

  - $abstl(x, x^2 + 1)$ represents $f(x) = x^2 + 1$, which abstlracts a computation
  - $(abstl(x, x^2 + 1)) 5 = 5^2 + 1$ is like function applictaion $f(5) = 5^2 + 1$

  #pause

  An example of $lambda$ terms:
  $
    abstl(m, abstl(n, abstl(f, abstl(x, m f (n f x)))))
  $

]

#slide(title: [Occurrences of Variables in $lambda$-terms])[

  #[
    #set text(size: 30pt)
    $
      abstl(
        underbrace(greeny(x), "a binding occurrence "),
        underbrace(greeny(x), "  a bound occurrence") +
        underbrace(reddy(y), "a free occurrence   ")
      )
    $
  ]

  #pause

  Names of bounded variables doesn't matter (#greeny[$alpha$-equivalence]):
  $
    abstl(x, M) eq.triple abstl(y, M[x := y]) where y "is fresh"
  $
  and $M[x := N]$ substitutes every free occurrence of $x$ in $M$ with $N$.

  #pause

  The set of #reddy[free] variables in a $lambda$-term:
  $
    FV(x) defeq {x}
    quad
    FV(abstl(x, M)) defeq FV(M) backslash {x}
    quad
    FV(M N) & defeq FV(M) union FV(N)
  $


  #pause

  Closed $lambda$-terms (i.e., *combinators*):
  $Lambda^0 defeq { M in Lambda | FV(M) = emptyset}$

]

#let beta-reduction = prooftree(rule(
  name: [($beta$)],
  $(abstl(x, M)) N -> M[x := N]$,
))

#let compatibility1 = prooftree(rule(
  name: [($1$)],
  $M -> M'$,
  $M N -> M' N$,
))

#let compatibility2 = prooftree(rule(
  name: [($2$)],
  $N -> N'$,
  $M N -> M N'$,
))

#let compatibility3 = prooftree(rule(
  name: [($3$)],
  $M -> M'$,
  $abstl(x, M) -> abstl(x, M')$,
))

#slide(title: [Semantics: $beta$-reduction])[

  The basic axiom:
  #grayed(beta-reduction)

  Compatibility rules:
  $
    compatibility1
    quad
    compatibility2
    quad
    compatibility3
  $
]

#slide(title: [Programing with $lambda$-Calculus --- Booleans])[

  - Boolean values help do something selectively.

    - A boolean value can be used to select between two alternatives.

  #pause

  $
                    ktrue & defeq abstl(t, abstl(f, t)) \
                   kfalse & defeq abstl(t, abstl(f, f)) \
    kif b kthen M kelse N & defeq b M N \
                     knot & defeq abstl(b, abstl(t, abstl(f, b f t))) \
                     kand & defeq abstl(b_1, abstl(b_2, b_1 b_2 kfalse)) \
                      kor & defeq abstl(b_1, abstl(b_2, b_1 ktrue b_2)) \
  $

]

#slide(title: [Programing with $lambda$-Calculus --- Natural Numbers])[

  - Natural numbers help do something repeatedly.

  $
                  n & defeq abstl(f, abstl(x, f^n x)) \
    krepeat n kdo M & defeq n M
  $

  $
    kzero & defeq abstl(s, abstl(z, z)) \
    ksucc & defeq abstl(n, abstl(s, abstl(z, s (n s z))))
  $

]
