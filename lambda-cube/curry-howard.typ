#import "common.typ": *

#title-slide[
  PAT: Propositions as Types

  & Proofs as Terms
]

#slide(
  title: [PAT: Propositions as Types & Proofs as Terms],
  subslides: 3,
)[

  #grid(
    align: center,
    columns: (4fr, 1fr, 4fr),
    row-gutter: 1em,
    $b$, $:$, $B$,
    uncover("2-", $arrow.t.b$), "", uncover("2-", $arrow.t.b$),
    uncover("2-", [proof object $b$]), uncover("2-", [of]), uncover("2-", [proposition $B$]),
    [], [], [],
    uncover("3-", [type $B$ is inhabited]), uncover("3-", $<==>$), uncover("3-", [proposition $B$ is provable]),
  )

]

#slide(title: [Review: First-Order Logic])[

  - Terms: $t_1, dots, t_n$
    - Elements: $x, y, z, dots$
    - Functions: $f(x_1, dots, x_n)$

  - Formulas: $phi_1, dots, phi_n$
    - Predicates: $P(t_1, dots, t_n)$
    - Quantifiers: $forall, exists$
    - Connectives: $not, or, and, =>$

  - Intuitionistic Logic (compared to Classical Logic)
    - For any provable statement there has to be a constructive proof!
      - No law of excluded middle (i.e., $A or not A$ is always true).
      - No double negation elimination (i.e., $not (not A) equiv A$).
]

#slide(title: [Encoding Logical Notions in $lambdaC$ --- Sets])[

  #grid(
    align: center,
    columns: (4fr, 1fr, 4fr),
    row-gutter: 1em,
    $x$, $:$, $S$,
    $arrow.t.b$, "", $arrow.t.b$,
    ["an element $x in S$"], [of], ["set $S$ contains elements"],
    $arrow.t$, [], $arrow.t$,
    [member as term], [], [set as type],
  )

  - Examples: $wide 3 : knat wide abstl(n : knat, n) : knat -> knat$

  #pause

  #cols(columns: (1fr, 1fr))[
    #align(center)[*Logic*]
    #grayed(
      $
        x in S
      $,
    )
  ][
    #align(center)[*$lambda$-Calculus*]
    #grayed(
      $
        x : S
      $,
    )
  ]

]

#slide(title: [Encoding Logical Notions in $lambdaC$ --- Predicates])[

  - A predicate $P$ is a function from a _set_ $S$ to _the set of all propositions_.

  #cols(columns: (1fr, 1fr))[
    #uncover("2-", {
      align(center)[*Logic*]
      grayed[Predicate $P$]
    })
    #uncover("3-", grayed[Element $x in S$])
    #uncover("4-", grayed[Proposition $P(x)$])
  ][
    #uncover("2-", {
      align(center)[*$lambda$-Calculus*]
      grayed[Proper Constructor $P : S -> *$]
    })
    #uncover("3-", grayed[Term $x : S$])
    #uncover("4-", grayed[Type $P thin x : *$])
  ]

  #uncover("5-")[
    - We need $lambdaP$ to have _predicates_.
  ]
]

#let impl-elim = prooftree(rule(
  name: rule-name([$=>$-Elim]),
  $Gamma tack A => B$,
  $Gamma tack A$,
  $Gamma tack B$,
))

#let impl-intro = prooftree(rule(
  name: rule-name[$=>$-Intro],
  $Gamma, A tack B$,
  $Gamma tack A => B$,
))

#let application = prooftree(rule(
  label: rule-label[$->$-appl],
  $Gamma tack M : A -> B$,
  $Gamma tack N : A$,
  $Gamma tack M N : B$,
))

#let abstraction = prooftree(rule(
  label: rule-label[$->$-abst],
  $Gamma, x : A tack M : B$,
  $Gamma tack abstl(x : A, M) : A -> B$,
))

#slide(title: [Encoding Logical Notions in $lambdaC$ --- Implication])[

  #cols(columns: (1fr, 1fr))[
    #align(center)[*Logic*]
    #grayed(
      $
        A => B
      $,
    )
    #uncover("2-", grayed(text(size: .8em, rule-set(impl-elim, impl-intro))))
  ][
    #align(center)[*$lambda$-Calculus*]
    #grayed(
      $
        A -> B
      $,
    )
    #uncover("2-", grayed(text(size: .8em, rule-set(application, abstraction))))
  ]

]

#let absurd-elim = prooftree(rule(
  name: rule-name([$bot$-Elim]),
  $Gamma tack bot$,
  $Gamma tack A$,
))

#let absurd-abstraction = prooftree(rule(
  label: rule-label[$bot$-appl],
  $Gamma tack f : only("4", bot) only("5-", abstp(alpha : *, alpha))$,
  $Gamma tack A : *$,
  $Gamma tack f A : A$,
))

#slide(title: [Encoding Logical Notions in $lambdaC$ --- Absurdity & Negation])[

  #cols(columns: (1fr, 1fr))[
    #align(center)[*Logic*]
    #grayed(
      $
        not A
      $,
    )
    #uncover("2-", grayed(
      $
        bot
      $,
    ))
    #uncover("3-", grayed(text(size: .8em, absurd-elim)))
  ][
    #align(center)[*$lambda$-Calculus*]
    #grayed(
      $
        A -> bot
      $,
    )
    #uncover("5-", grayed[$abstp(alpha : *, alpha)$])
    #uncover("4-", grayed(text(size: .8em, absurd-abstraction)))
  ]

  #uncover("5-")[
    - This encoding of _absurdity_ (i.e., contradiction) and _negation_ needs $lambda2$.
  ]

]

#slide(title: [Encoding Logical Notions in $lambdaC$ --- Conjunction])[

  - Review of pairs in $lambda2$:
  $
    pair(a : A, b : B) : A times B defeq & abstl(C : *, abstl(p : A -> B -> C, p thin a thin b)) \
                         A times B defeq & abstp(C : *, (A -> B -> C) -> C) \
                              kfst defeq & abstl(p : A times B, p thin A thin (abstl(a : A, abstl(b : B, a)))) \
                              ksnd defeq & abstl(p : A times B, p thin B thin (abstl(a : A, abstl(b : B, b)))) \
  $

  #pause

  #cols(columns: (1fr, 1fr))[
    #align(center)[*Logic*]
    #grayed(
      $
        A and B
      $,
    )
  ][
    #align(center)[*$lambda$-Calculus*]
    #grayed(
      $
        A times B
      $,
    )
  ]
]

#let and-intro = prooftree(rule(
  name: rule-name[$and$-Intro],
  $Gamma tack A$,
  $Gamma tack B$,
  $Gamma tack A and B$,
))

#let and-eliml = prooftree(rule(
  name: rule-name[$and$-ElimL],
  $Gamma tack A and B$,
  $Gamma tack A$,
))

#let and-elimr = prooftree(rule(
  name: rule-name[$and$-ElimR],
  $Gamma tack A and B$,
  $Gamma tack B$,
))

#let pair-abstraction = prooftree(rule(
  label: rule-label[($times$-abst)],
  $Gamma tack a : A$,
  $Gamma tack b : B$,
  $Gamma tack pair(a, b) : A times B$,
))

#let pair-application-left = prooftree(rule(
  label: rule-label[($times$-appl-left)],
  $Gamma tack p : A times B$,
  $Gamma tack kfst p : A$,
))

#let pair-application-right = prooftree(rule(
  label: rule-label[($times$-appl-right)],
  $Gamma tack p : A times B$,
  $Gamma tack ksnd p : B$,
))

#slide(title: [Encoding Logical Notions in $lambdaC$ --- Conjunction])[

  #cols(columns: (1fr, 1fr))[
    #align(center)[*Logic*]
    #grayed(
      $
        A and B
      $,
    )
    #grayed(text(size: .7em, rule-set(
      and-intro,
      and-eliml,
      and-elimr,
    )))

  ][
    #align(center)[*$lambda$-Calculus*]
    #grayed(
      $
        A times B
      $,
    )
    #grayed(text(size: .7em, rule-set(
      pair-abstraction,
      pair-application-left,
      pair-application-right,
    )))
  ]

]

#slide(title: [Encoding Logical Notions in $lambdaC$ --- Disjunction])[

  - Review of $keither$ in $lambda2$:
  $
      kleft (a : A) tuple(B): A + B defeq & abstl(C : *, abstl(l : A -> C, abstl(r : B -> C, l thin a))) \
    kright tuple(A) (b : B) : A + B defeq & abstl(C : *, abstl(l : A -> C, abstl(r : B -> C, r thin b))) \
                              A + B defeq & abstp(C : *, (A -> C) -> (B -> C) -> C) \
      kmatch dots kwith dots | dots defeq & abstl(e : A + B, abstl(l : A -> C, abstl(r : B -> C, e thin C thin l thin r))) \
  $

  #pause

  #cols(columns: (1fr, 1fr))[
    #align(center)[*Logic*]
    #grayed(
      $
        A or B
      $,
    )
  ][
    #align(center)[*$lambda$-Calculus*]
    #grayed(
      $
        A + B
      $,
    )
  ]
]

#let or-introl = prooftree(rule(
  name: rule-name[$or$-IntroL],
  $Gamma tack A$,
  $Gamma tack A or B$,
))

#let or-intror = prooftree(rule(
  name: rule-name[$or$-IntroR],
  $Gamma tack B$,
  $Gamma tack A or B$,
))

#let or-elim = prooftree(rule(
  name: rule-name[$or$-Elim],
  $Gamma tack A or B$,
  $Gamma tack A => C$,
  $Gamma tack B => C$,
  $Gamma tack C$,
))

#let either-abstraction-left = prooftree(rule(
  label: rule-label[($+$-abst-left)],
  $Gamma tack a : A$,
  $Gamma tack B : *$,
  $Gamma tack kleft a B : A + B$,
))

#let either-abstraction-right = prooftree(rule(
  label: rule-label[($+$-abst-right)],
  $Gamma tack A : *$,
  $Gamma tack b : B$,
  $Gamma tack kright A b : A + B$,
))

#let either-application = prooftree(rule(
  label: rule-label[($+$-appl)],
  $Gamma tack e : A + B$,
  $Gamma tack l : A -> C$,
  $Gamma tack r : B -> C$,
  $Gamma tack kmatch e kwith l | r : C$,
))

#slide(title: [Encoding Logical Notions in $lambdaC$ --- Disjunction])[

  #v(-1em)

  #cols(columns: (1fr, 1fr))[
    #align(center)[*Logic*]
    #grayed(
      $
        A or B
      $,
    )
    #grayed(text(size: .7em, rule-set(
      or-introl,
      or-intror,
      or-elim,
    )))

  ][
    #align(center)[*$lambda$-Calculus*]
    #grayed(
      $
        A + B
      $,
    )
    #grayed(text(size: .7em, rule-set(
      either-abstraction-left,
      either-abstraction-right,
      either-application,
    )))
  ]

  #v(-1em)

]

#slide(title: [Encoding Logical Notions in $lambdaC$ --- Biimplication])[

  #cols(columns: (1fr, 1fr))[
    #align(center)[*Logic*]
    #grayed(
      $
        A <=> B equiv (A => B) and (B => A)
      $,
    )
  ][
    #align(center)[*$lambda$-Calculus*]
    #grayed(
      $
        (A -> B) times (B -> A)
      $,
    )
  ]
]

#let forall-elim = prooftree(rule(
  name: rule-name[$forall$-Elim],
  $Gamma tack forall x in S. thin P(x)$,
  $Gamma tack N in S$,
  $Gamma tack P(N)$,
))

#let forall-intro = prooftree(rule(
  name: rule-name[$forall$-Intro],
  $Gamma, x in S tack P(x)$,
  $Gamma tack forall x in S. thin P(x)$,
))

#let forall-application = prooftree(rule(
  label: rule-label[$forall$-appl],
  $Gamma tack M : abstp(x : S, P x)$,
  $Gamma tack N : S$,
  $Gamma tack M N : P N$,
))

#let forall-abstraction = prooftree(rule(
  label: rule-label[$forall$-abst],
  $Gamma, x : S tack M : P x$,
  $Gamma tack abstp(x : S, P x) : s$,
  $Gamma tack abstl(x : S, M) : abstp(x : S, P x)$,
))

#slide(title: [Encoding Logical Notions in $lambdaC$ --- Universal Quantification])[

  #cols(columns: (1fr, 1fr))[
    #align(center)[*Logic*]
    #grayed(
      $
        forall x in S . thin P(x)
      $,
    )
    #grayed(text(size: .7em, rule-set(
      forall-elim,
      forall-intro,
    )))
  ][
    #align(center)[*$lambda$-Calculus*]
    #grayed(
      $
        abstp(x : S, P x)
      $,
    )
    #grayed(text(size: .7em, rule-set(
      forall-application,
      forall-abstraction,
    )))
  ]

  - This encoding of _universal quantification_ needs $lambdaP$.

]

#let exists-elim = prooftree(rule(
  name: rule-name[$exists$-Elim],
  $Gamma tack exists x in S. thin P(x)$,
  $Gamma tack forall x in S. thin P(x) => A$,
  $Gamma tack A$,
))

#let exists-intro = prooftree(rule(
  name: rule-name[$exists$-Intro],
  $Gamma tack a in S$,
  $Gamma tack P(a)$,
  $Gamma tack exists x in S. thin P(x)$,
))

#let exists-application = prooftree(rule(
  label: rule-label[$exists$-appl],
  $
    Gamma tack M :
    only("2", "    ???    ")
    only("3", (abstp(x : S, P thin x -> A)) -> A)
    only("4-", abstp(alpha : *, (abstp(x : S, P thin x -> alpha)) -> alpha))
  $,
  $Gamma tack N : abstp(x : S, P thin x -> A)$,
  $Gamma tack A : *$,
  $Gamma tack M only("4-", A) N : A$,
))

#let exists-abstraction = prooftree(rule(
  label: rule-label[$exists$-abst],
  $Gamma tack a : S$,
  $Gamma tack M : P a$,
  $
    Gamma tack
    only("1-4", "???")
    only("5", abstl(alpha : *, abstl(f : (abstp(x : S, P thin x -> alpha)), f a M)))
    :
    only("1-3", "???")
    only("4", abstp(alpha : *, (abstp(x : S, P thin x -> alpha)) -> alpha))
    only("5", dots)
  $,
))

#slide(
  title: [Encoding Logical Notions in $lambdaC$ --- Existential Quantification],
  subslides: 5,
)[

  #cols(columns: (1fr, 1.2fr))[
    #align(center)[*Logic*]
    #grayed(
      $
        exists x in S . thin P(x)
      $,
    )
    #uncover("2-", grayed(text(size: .7em, rule-set(
      exists-elim,
      exists-intro,
    ))))
  ][
    #align(center)[*$lambda$-Calculus*]
    #grayed(
      $
        only("1-2", "???")
        only("3", (abstp(x : S, P thin x -> A)) -> A)
        only("4-", abstp(alpha : *, (abstp(x : S, P thin x -> alpha)) -> alpha))
      $,
    )
    #uncover("2-", grayed(text(size: .7em, rule-set(
      exists-application,
      exists-abstraction,
    ))))
  ]

  #uncover("4-")[
    - We need $lambda2$ and $lambdaP$ to have _existential quantification_.
  ]
]

#slide(title: [Encoding Logical Notions in $lambdaC$ --- Summary])[

  #set text(size: .8em)

  #table(
    columns: (1fr, 1.5fr),
    align: center + horizon,
    inset: (x: .3em, y: .3em),
    stroke: .8pt,
    table.header([*Intuitionistic First-Order Logic*], [*The Type Theory of $lambdaC$*]),
    $
      S "is a set" \
      A "is a proposition" \
    $,
    $
      S : * \
      A : * \
    $,

    $
      x in S \
      a "proves" A \
    $,
    $
      x : S \
      a : A \
    $,

    $
      A => B
    $,
    $
      A -> B
    $,

    $
      bot \
      not A \
      A and B \
      A or B \
    $,
    $
      abstp(alpha : *, alpha) \
      A -> bot \
      abstp(C : *, (A -> B -> C) -> C) \
      abstp(C : *, (A -> C) -> (B -> C) -> C) \
    $,

    $
      P "is a predicate on" S \
      forall x in S. thin P(x) \
      exists x in S. thin P(x)\
    $,
    $
      P : S -> * \
      abstp(x : S, P thin x) \
      abstp(alpha : *, (abstp(x : S, P x -> alpha)) -> alpha)
    $,
  )

]

#slide(title: [Expressiveness Summary --- Computation & Logic])[

  #table(
    columns: (1fr, 2fr, 1fr),
    align: center + horizon,
    inset: (x: .3em, y: .4em),
    stroke: .8pt,
    table.header([*System*], [*Computation*], [*Logic*]),
    [$lambda$], [general recursion \ (turing-complete)], [---],
    [$lambdar$], [extended polynomials], $"IPROP"_(->)$,
    [$lambda2$], [provably total in $"PA"_2$ \ (beyond primitive recursion)], $"IPROP"2$,
    [$lambda omega$], [provably total in $"PA"_omega$], $"IPROP"omega$,
    [$lambdaP$], [extended polynomials], $"IPRED"_(->,forall)$,
    [$lambdaC$], [provably total in $"PA"_omega$], [IPRED$omega$],
  )

]

#slide(title: [Bonus: Classical Logic in $lambdaC$])[

  - The addition of an axiom:
    $
      "EM" : & abstp(alpha : *, alpha or not alpha)     &             comment("excluded middle") \
        "or" &                                          &                                        \
      "DN" : & abstp(alpha : *, not not alpha -> alpha) & comment("double-negation elimination")
    $
]

#overview
