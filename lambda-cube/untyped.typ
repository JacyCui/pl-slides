#import "common.typ": *

#title-slide[
  $lambda$: Untyped Lambda Calculus
]

#slide(title: [Syntax: $lambda$-terms $Lambda$])[

  $
    x, y, z & in V      & defeq & {("symbols")} &                        \
       M, N & in Lambda & defeq & x             &    comment("variable") \
            &           &     | & abstl(x, M)   & comment("abstraction") \
            &           &     | & M N           & comment("application")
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

  #text(
    size: 1.25em,
    $
      abstl(
        underbrace(greeny(x), "a binding occurrence "),
        underbrace(greeny(x), "  a bound occurrence") +
        underbrace(reddy(y), "a free occurrence   ")
      )
    $,
  )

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

  Beta equivalence:
  $
    M betaeq N iff M ->> N or N ->> M where ->> "is zero or more steps of" ->
  $
]

#slide(title: [Programing with $lambda$-Calculus --- Booleans])[

  - Booleans help do something *selectively*.

    - A boolean value can be used to select between two alternatives.

  #pause

  #cols(columns: (2fr, 1.2fr))[
    $
                      ktrue & defeq abstl(t, abstl(f, t)) \
                     kfalse & defeq abstl(t, abstl(f, f)) \
      kif b kthen M kelse N & defeq b M N \
                       knot & defeq abstl(b, abstl(t, abstl(f, b f t))) \
                       kand & defeq abstl(b_1, abstl(b_2, b_1 b_2 kfalse)) \
                        kor & defeq abstl(b_1, abstl(b_2, b_1 ktrue b_2)) \
    $
  ][
    #whiteboard
  ]
]

#slide(title: [Programing with $lambda$-Calculus --- Natural Numbers])[

  - Natural numbers #footnote[
      Church encoding @wiki-church for natural numbers.
    ] help do something *repetitively*.

  $
                     0 & defeq abstl(f, abstl(x, x)) \
                     1 & defeq abstl(f, abstl(x, f x)) \
                     2 & defeq abstl(f, abstl(x, f (f x))) \
                       & ... ... \
                     n & defeq abstl(f, abstl(x, f^n x)) \
    kfor n kdo M kon N & defeq n M N \
  $
]

#slide(title: [Programing with $lambda$-Calculus --- Natural Numbers])[

  #cols(columns: (1fr, 1fr))[
    $
        kzero & defeq abstl(s, abstl(z, z)) \
        ksucc & defeq abstl(n, abstl(s, abstl(z, s (n s z)))) \
         kone & defeq ksucc kzero \
         kadd & defeq abstl(m, abstl(n, n ksucc m)) \
         kmul & defeq abstl(m, abstl(n, n thin (kadd m) kzero)) \
         kpow & defeq abstl(m, abstl(n, n thin (kmul m) kone)) \
      kiszero & defeq abstl(n, n thin (abstl(u, kfalse)) ktrue) \
        kpred & defeq "???"
    $
  ][
    #whiteboard
  ]
]

#slide(title: [Programing with $lambda$-Calculus --- Pairs])[

  #cols(columns: (1fr, 1fr))[
    - Goal:
    $
      kfst pair(M, N) & betaeq M \
      ksnd pair(M, N) & betaeq N \
    $

    #pause

    - Implementation:

    $
      pair(M, N) & defeq abstl(b, b M N) \
            kfst & defeq abstl(p, p ktrue) \
            ksnd & defeq abstl(p, p kfalse) \
    $
  ][
    #whiteboard
  ]
]

#slide(title: [Programing with $lambda$-Calculus --- Natural Numbers])[

  #cols(columns: (2fr, 1.4fr))[
    $
               n & defeq abstl(f, abstl(x, f^n x)) \
                 \
                 \
           kpred & defeq abstl(n, kfst (n facc pair(kzero, kzero))) \
      where facc & defeq abstl(p, pair(ksnd p, ksucc (kfst p))) \
            ksub & defeq abstl(m, abstl(n, n kpred m)) \
             kle & defeq abstl(m, abstl(n, kiszero (ksub m thin n))) \
             keq & defeq abstl(m, abstl(n, kand (kle m thin n) (kle n thin m)))
    $
  ][
    #whiteboard
  ]
]

#slide(title: [Programing with $lambda$-Calculus --- Tuples])[

  - Goal:
  $
    pi_i tuple(M_1, M_2, ..., M_k) betaeq M_i
  $

  - Implementation:
  $
    tuple(M_1, M_2, ..., M_k) & defeq abstl(f, f M_1 M_2 ... M_k) \
                         pi_i & defeq abstl(t, t thin (abstl(x_1, abstl(x_2, ... thin abstl(x_k, x_i)))))
  $

  #whiteboard
]

#slide(title: [Programing with $lambda$-Calculus --- Either])[

  #cols(columns: (2fr, 1.5fr))[
    - Goal:
    $
       kmatch (kleft M) kwith N_1 | N_2 & betaeq N_1 M \
      kmatch (kright M) kwith N_1 | N_2 & betaeq N_2 M \
    $

    - Implementation:
    $
                       kleft M & defeq abstl(l, abstl(r, l M)) \
                      kright M & defeq abstl(l, abstl(r, r M)) \
      kmatch E kwith N_1 | N_2 & defeq E N_1 N_2 \
    $
  ][
    #whiteboard
  ]
]

#slide(title: [Programing with $lambda$-Calculus --- Lists])[

  - Lists contain arbitrary numbers of elements.
  $
                      [] & defeq abstl(c, abstl(n, n)) \
                   [x_1] & defeq abstl(c, abstl(n, c thin x_1 thin n)) \
              [x_1, x_2] & defeq abstl(c, abstl(n, c thin x_1 thin (c thin x_2 thin n))) \
         [x_1, x_2, x_3] & defeq abstl(c, abstl(n, c thin x_1 thin (c thin x_2 thin (c thin x_3 thin n)))) \
                         & ... ... \
    [x_1, x_2, ..., x_k] & defeq abstl(c, abstl(n, c thin x_1 thin (c thin x_2 thin ... thin (c thin x_k thin n)...))) \
                  kfoldr & defeq abstl(c, abstl(n, abstl(l, l thin c thin n))) \
  $
]

#slide(title: [Programing with $lambda$-Calculus --- Lists])[

  $
    [x_1, x_2, ..., x_k] defeq abstl(c, abstl(n, c thin x_1 thin (c thin x_2 thin ... thin (c thin x_k thin n)...)))
  $

  #cols(columns: (2fr, 1.5fr))[

    $
            knil & defeq abstl(c, abstl(n, n)) \
           kcons & defeq abstl(h, abstl(t, abstl(c, abstl(n, c thin h thin (t thin c thin n))))) \
          kisnil & defeq abstl(l, l thin (abstl(h, abstl(r, kfalse))) ktrue) \
           khead & defeq abstl(l, l thin (abstl(h, abstl(r, h))) knil) \
           ktail & defeq abstl(l, kfst (l facc pair(knil, knil))) \
      where facc & defeq abstl(h, abstl(r, pair(ksnd r, kcons h thin (ksnd r)))) \
    $
  ][
    #whiteboard
  ]
]

#let tree-example = {
  let tree-node = node.with(radius: 1em)
  diagram(
    axes: (ltr, btt),
    spacing: 2em,
    tree-node((0, 0), $x_1$, <x1>),
    tree-node((-.5, -1), $x_2$, <x2>),
    tree-node((.5, -1), $x_3$, <x3>),
    tree-node((-1, -2), $x_4$, <x4>),
    tree-node((0, -2), $x_5$, <x5>),
    edge(<x1>, <x2>, "->"),
    edge(<x1>, <x3>, "->"),
    edge(<x2>, <x4>, "->"),
    edge(<x2>, <x5>, "->"),
  )
}

#slide(title: [Programing with $lambda$-Calculus --- Trees])[

  - We can define trees in a similar way:

  $
    #box(baseline: 40%, tree-example) quad & defeq
    abstl(b, abstl(e, b thin x_1 thin (b thin x_2 thin (b thin x_4 thin e thin e) thin (b thin x_5 thin e thin e)) thin (b thin x_3 thin e thin e)))\
  $
]

#slide(title: [Programing with $lambda$-Calculus --- Trees])[
  $
    kempty & defeq abstl(b, abstl(e, e)) \
    kbranch & defeq abstl(x, abstl(l, abstl(r, abstl(b, abstl(e, b thin x thin (l thin b thin e) thin (r thin b thin e)))))) \
    kroot & defeq abstl(t, t thin (abstl(x, abstl(l, abstl(r, x))))) thin kempty \
    klb & defeq abstl(t, kfst (t thin facc pair(kempty, kempty) )) \
    where facc & defeq abstl(x, abstl(l, abstl(r, pair(ksnd l, kbranch x thin (ksnd l) thin (ksnd r)))))\
    krb & defeq abstl(t, kfst (t thin facc pair(kempty, kempty) )) \
    where facc & defeq abstl(x, abstl(l, abstl(r, pair(ksnd r, kbranch x thin (ksnd l) thin (ksnd r)))))
  $
]

#slide(title: [Programing with $lambda$-Calculus --- Trees])[
  $
           klb & defeq abstl(t, kfst (t thin facc pair(kempty, kempty) )) \
    where facc & defeq abstl(x, abstl(l, abstl(r, pair(ksnd l, kbranch x thin (ksnd l) thin (ksnd r))))) \
  $

  #whiteboard
]

#let kfact = kw("fact")

#slide(title: [Programing with $lambda$-Calculus --- General Recursion])[
  - Goal:
    $
      kfact betaeq abstl(n, kif (kiszero n) kthen kzero kelse (kmul n thin (kfact (kpred n))))
    $

  #pause

  $
    kfact betaeq purply(underbracket(abstl(f, abstl(n, kif (kiszero n) kthen kzero kelse (kmul n thin (f (kpred n))))), F)) kfact
  $

  #pause

  - Observation: $kfact$ is the fixed point of $F$

  - Fixed-point combinator $Y$ such that $forall F in Lambda . F (Y F) betaeq Y F$:
    $
      Y defeq abstl(f, (abstl(x, f (x x))) (abstl(x, f (x x))))
    $

  - Implementation: $kfact defeq Y F$
]

#slide(title: [Programing with $lambda$-Calculus --- Primitive Recursion])[
  - Another way to define $kfact$:
    $
           kfact & defeq abstl(n, ksnd (n facc pair(kzero, kone))) \
      where facc & defeq abstl(p, pair(ksucc (kfst p), kmul (ksucc (kfst p)) thin (ksnd p)))
    $

  - Primitive Recursive Functions @wiki-primitive-recursive vs. General Recursive Functions @wiki-general-recursive
]

#let church-rosser = diagram(
  axes: (ltr, btt),
  spacing: 2em,
  node((0, 0), $M$, <M>),
  node((-1, -1), $N_1$, <N1>),
  node((1, -1), $N_2$, <N2>),
  node((0, -2), $X$, <X>),
  edge(<M>, <N1>, "->>"),
  edge(<M>, <N2>, "->>"),
  edge(<N1>, <X>, "-->>"),
  edge(<N2>, <X>, "-->>"),
)

#slide(title: [Properties of $lambda$-Calculus])[

  - Church-Rosser Theorem (Confluence):
    $
      forall M, N_1, N_2 in Lambda. thin M ->> N_1 and M ->> N_2 => (exists X in Lambda. thin N_1 ->> X and N_2 ->> X)
    $
    #v(-.5em)
    #align(center, church-rosser)
    - Corollary: A $lambda$-term has at most one $beta$ normal form.

  - Fixed Point Theorem: $forall L in Lambda. thin exists M in Lambda. thin L M betaeq M$
]
