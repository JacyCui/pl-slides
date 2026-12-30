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
  - $abstl(x, x^2 + 1)$ represents $f(x) = x^2 + 1$, which abstracts a computation
  - $(abstl(x, x^2 + 1)) 5 = 5^2 + 1$ is like function application $f(5) = 5^2 + 1$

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

  Names of bound variables do not matter (#greeny[$alpha$-equivalence]):
  $
    abstl(x, M) equiv abstl(y, M[x := y]) where y "is fresh"
  $
  and $M[x := N]$ _substitutes_ every free occurrence of $x$ in $M$ with $N$.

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
  $(abstl(x, M)) N betato M[x := N]$,
))

#let compatibility1 = prooftree(rule(
  name: [($1$)],
  $M betato M'$,
  $M N betato M' N$,
))

#let compatibility2 = prooftree(rule(
  name: [($2$)],
  $N betato N'$,
  $M N betato M N'$,
))

#let compatibility3 = prooftree(rule(
  name: [($3$)],
  $M betato M'$,
  $abstl(x, M) betato abstl(x, M')$,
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
    M betaeq N iff exists P. thin M betatoto P and N betatoto P where betatoto "is zero or more steps of" betato
  $
]

#slide(
  title: [Programming with $lambda$-Calculus --- Booleans],
  subslides: 6,
)[

  - Booleans help do something *selectively*.

    - A boolean value can be used to select between two alternatives.

  #cols(columns: (2fr, 1.2fr))[
    $
                      ktrue & defeq uncover("2-", abstl(t, abstl(f, t))) \
                     kfalse & defeq uncover("2-", abstl(t, abstl(f, f))) \
      kif b kthen M kelse N & defeq uncover("3-", b M N) \
                       knot & defeq uncover("4-", abstl(b, b kfalse ktrue)) \
                       kand & defeq uncover("5-", abstl(b_1, abstl(b_2, b_1 b_2 kfalse))) \
                        kor & defeq uncover("6-", abstl(b_1, abstl(b_2, b_1 ktrue b_2))) \
    $
  ][
    #whiteboard
  ]
]

#slide(
  title: [Programming with $lambda$-Calculus --- Natural Numbers],
  subslides: 2,
)[

  - Natural numbers #footnote[
      Church encoding @Jansen2013 for natural numbers.
    ] help do something *repetitively*.

  $
                     0 & defeq abstl(f, abstl(x, x)) \
                     1 & defeq abstl(f, abstl(x, f x)) \
                     2 & defeq abstl(f, abstl(x, f (f x))) \
                       & ... ... \
                     n & defeq abstl(f, abstl(x, f^n x)) \
    kfor n kdo M kon N & defeq uncover("2-", n M N) \
  $
]

#slide(
  title: [Programming with $lambda$-Calculus --- Natural Numbers],
  subslides: 7,
)[

  #cols(columns: (1fr, 1fr))[

    $
        kzero & defeq abstl(s, abstl(z, z)) \
        ksucc & defeq abstl(n, abstl(s, abstl(z, s (n s z)))) \
         kone & defeq uncover("2-", ksucc kzero) \
         kadd & defeq uncover("3-", abstl(m, abstl(n, n ksucc m))) \
         kmul & defeq uncover("4-", abstl(m, abstl(n, n thin (kadd m) kzero))) \
         kpow & defeq uncover("5-", abstl(m, abstl(n, n thin (kmul m) kone))) \
      kiszero & defeq uncover("6-", abstl(n, n thin (abstl(u, kfalse)) ktrue)) \
        kpred & defeq uncover("7-", "???")
    $
  ][
    #whiteboard
  ]
]

#slide(
  title: [Programming with $lambda$-Calculus --- Pairs],
  subslides: 4,
)[

  #cols(columns: (1fr, 1fr))[
    - Goal:
    $
      kfst pair(M, N) & betaeq M \
      ksnd pair(M, N) & betaeq N \
    $

    - Implementation:

    $
      pair(M, N) & defeq uncover("2-", abstl(b, b M N)) \
            kfst & defeq uncover("3-", abstl(p, p ktrue)) \
            ksnd & defeq uncover("4-", abstl(p, p kfalse)) \
    $
  ][
    #whiteboard
  ]
]

#slide(
  title: [Programming with $lambda$-Calculus --- Natural Numbers],
  subslides: 5,
)[

  #cols(columns: (2fr, 1.4fr))[
    $
      n & defeq abstl(f, abstl(x, f^n x)) \
      \
      \
      kpred & defeq uncover("2-", abstl(n, kfst (n facc pair(kzero, kzero)))) \
      uncover("2-", where facc & defeq abstl(p, pair(ksnd p, ksucc (ksnd p)))) \
      ksub & defeq uncover("3-", abstl(m, abstl(n, n kpred m))) \
      kle & defeq uncover("4-", abstl(m, abstl(n, kiszero (ksub m thin n)))) \
      keq & defeq uncover("5-", abstl(m, abstl(n, kand (kle m thin n) (kle n thin m)))) \
    $
  ][
    #whiteboard
  ]
]

#slide(
  title: [Programming with $lambda$-Calculus --- Tuples],
  subslides: 3,
)[

  - Goal:
  $
    pi_i tuple(M_1, M_2, ..., M_k) betaeq M_i
  $

  - Implementation:
  $
    tuple(M_1, M_2, ..., M_k) & defeq uncover("2-", abstl(f, f M_1 M_2 ... M_k)) \
                         pi_i & defeq uncover("3-", abstl(t, t thin (abstl(x_1, abstl(x_2, ... thin abstl(x_k, x_i))))))
  $

  #whiteboard
]

#slide(
  title: [Programming with $lambda$-Calculus --- Either],
  subslides: 4,
)[

  #cols(columns: (2fr, 1.5fr))[
    - Goal:
    $
       kmatch (kleft M) kwith N_1 | N_2 & betaeq N_1 M \
      kmatch (kright M) kwith N_1 | N_2 & betaeq N_2 M \
    $

    - Implementation:
    $
                       kleft M & defeq uncover("2-", abstl(l, abstl(r, l M))) \
                      kright M & defeq uncover("3-", abstl(l, abstl(r, r M))) \
      kmatch E kwith N_1 | N_2 & defeq uncover("4-", E N_1 N_2) \
    $
  ][
    #whiteboard
  ]
]

#slide(
  title: [Programming with $lambda$-Calculus --- Lists],
  subslides: 3,
)[

  - Lists contain arbitrary numbers of elements.
  $
    [] & defeq abstl(c, abstl(n, n)) \
    [x_1] & defeq abstl(c, abstl(n, c thin x_1 thin n)) \
    [x_1, x_2] & defeq abstl(c, abstl(n, c thin x_1 thin (c thin x_2 thin n))) \
    [x_1, x_2, x_3] & defeq abstl(c, abstl(n, c thin x_1 thin (c thin x_2 thin (c thin x_3 thin n)))) \
    & ... ... \
    [x_1, x_2, ..., x_k] & defeq abstl(c, abstl(n, c thin x_1 thin (c thin x_2 thin ... thin (c thin x_k thin n)...))) \
    uncover("2-", kfoldr & defeq) uncover("3-", abstl(c, abstl(n, abstl(l, l thin c thin n)))) \
  $
]

#slide(
  title: [Programming with $lambda$-Calculus --- Lists],
  subslides: 6,
)[

  $
    [x_1, x_2, ..., x_k] defeq abstl(c, abstl(n, c thin x_1 thin (c thin x_2 thin ... thin (c thin x_k thin n)...)))
  $

  #cols(columns: (2fr, 1.5fr))[

    $
        knil & defeq uncover("2-", abstl(c, abstl(n, n))) \
       kcons & defeq uncover("3-", abstl(h, abstl(t, abstl(c, abstl(n, c thin h thin (t thin c thin n)))))) \
      kisnil & defeq uncover("4-", abstl(l, l thin (abstl(h, abstl(r, kfalse))) ktrue)) \
       khead & defeq uncover("5-", abstl(l, l thin (abstl(h, abstl(r, h))) knil)) \
       ktail & defeq uncover(
                 "6-", abstl(l, kfst (l facc pair(knil, knil))) \
                 where facc & defeq abstl(h, abstl(r, pair(ksnd r, kcons h thin (ksnd r))))
               ) \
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

#slide(
  title: [Programming with $lambda$-Calculus --- Trees],
  subslides: 2,
)[

  - We can define trees in a similar way:

  $
    #box(baseline: 40%, tree-example) quad & defeq
    uncover("2-", abstl(n, abstl(e, n thin x_1 thin (n thin x_2 thin (n thin x_4 thin e thin e) thin (n thin x_5 thin e thin e)) thin (n thin x_3 thin e thin e))))\
  $
]

#slide(
  title: [Programming with $lambda$-Calculus --- Trees],
  subslides: 5,
)[
  $
    kempty & defeq uncover("2-", abstl(b, abstl(e, e))) \
    knode & defeq uncover("3-", abstl(x, abstl(l, abstl(r, abstl(b, abstl(e, b thin x thin (l thin b thin e) thin (r thin b thin e))))))) \
    kroot & defeq uncover("4-", abstl(t, t thin (abstl(x, abstl(l, abstl(r, x))))) thin kempty) \
    klb & defeq uncover(
      "5-", abstl(t, kfst (t thin facc pair(kempty, kempty) )) \
      where facc & defeq abstl(x, abstl(l, abstl(r, pair(ksnd l, knode x thin (ksnd l) thin (ksnd r)))))
    ) \
    krb & defeq uncover(
      "5-", abstl(t, kfst (t thin facc pair(kempty, kempty) )) \
      where facc & defeq abstl(x, abstl(l, abstl(r, pair(ksnd r, knode x thin (ksnd l) thin (ksnd r)))))
    ) \
  $
]

#slide(title: [Programming with $lambda$-Calculus --- Trees])[
  $
           klb & defeq abstl(t, kfst (t thin facc pair(kempty, kempty) )) \
    where facc & defeq abstl(x, abstl(l, abstl(r, pair(ksnd l, knode x thin (ksnd l) thin (ksnd r))))) \
  $

  #whiteboard
]

#let kfact = kw("fact")

#slide(title: [Programming with $lambda$-Calculus --- General Recursion])[
  - Goal:
    $
      kfact betaeq abstl(n, kif (kiszero n) kthen kone kelse (kmul n thin (kfact (kpred n))))
    $

  #pause

  $
    kfact betaeq purply(underbracket(abstl(f, abstl(n, kif (kiszero n) kthen kone kelse (kmul n thin (f (kpred n))))), F)) kfact
  $

  #pause

  - Observation: $kfact$ is the fixed point of $F$

  - Fixed-point combinator $Y$ such that $forall F in Lambda . F (Y F) betaeq Y F$:
    $
      Y defeq abstl(f, (abstl(x, f (x x))) (abstl(x, f (x x))))
    $

  - Implementation: $kfact defeq Y F$
]

#slide(title: [Programming with $lambda$-Calculus --- Primitive Recursion])[
  - Another way to define $kfact$:
    $
           kfact & defeq abstl(n, ksnd (n facc pair(kzero, kone))) \
      where facc & defeq abstl(p, pair(ksucc (kfst p), kmul (ksucc (kfst p)) thin (ksnd p)))
    $

  - Primitive Recursive Functions @wiki-primitive-recursive vs. General Recursive Functions @wiki-general-recursive
]

#let church-rosser = diagram(
  axes: (ltr, btt),
  spacing: 1.5em,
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
      forall M, N_1, N_2 in Lambda. thin M betatoto N_1 and M betatoto N_2 => (exists X in Lambda. thin N_1 betatoto X and N_2 betatoto X)
    $
    #v(-.5em)
    #align(center, church-rosser)
    - Corollary: A $lambda$-term has at most one $beta$ normal form.
      - $beta$ normal form = no $beta$-reducible subterms (i.e., $beta$-redexes)


  - Fixed Point Theorem: $forall L in Lambda. thin exists M in Lambda. thin L M betaeq M$
]

#overview
