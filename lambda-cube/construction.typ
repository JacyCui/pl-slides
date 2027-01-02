#import "common.typ": *

#title-slide[
  $lambdaC$: The Calculus of Constructions
]

#let formationr = prooftree(rule(
  name: $rForm_(lambdar)$,
  $Gamma tack A : *$,
  $Gamma, x : A tack B : *$,
  $Gamma tack abstp(x : A, B) : *$,
))

#let formation2 = prooftree(rule(
  name: $rForm_(lambda2)^square$,
  $Gamma tack A : square$,
  $Gamma, x : A tack B : *$,
  $Gamma tack abstp(x : A, B) : *$,
))

#let formationwo = prooftree(rule(
  name: $rForm_(lambdawo)^square$,
  $Gamma tack A : square$,
  $Gamma, x : A tack B : square$,
  $Gamma tack abstp(x : A, B) : square$,
))

#let formationp = prooftree(rule(
  name: $rForm_(lambdaP)^square$,
  $Gamma tack A : *$,
  $Gamma, x : A tack B : square$,
  $Gamma tack abstp(x : A, B) : square$,
))

#let formation = prooftree(rule(
  name: $rForm$,
  $Gamma tack A : s_1$,
  $Gamma, x : A tack B : s_2$,
  $Gamma tack abstp(x : A, B) : s_2$,
))

#slide(title: [Generalization: $lambda2 + lambdawo + lambdaP = lambdaC$])[

  $
    abstl(x : A, b) quad : quad abstp(x : A, B)
  $

  #pause

  - Formation rules for $Pi$ types in previously learned systems:

  #align(center, text(size: .9em, rule-set(
    column-gutter: .6em,
    formationr,
    formation2,
    formationwo,
    formationp,
  )))

  #pause

  - A unified version in $lambdaC$:

  #align(center, formation)

]

#slide(title: [Specialization: $lambdaC = lambda2 + lambdawo + lambdaP$])[

  $
    abstl(x : A, b) quad : quad abstp(x : A, B) \
  $

  #grayed(formation)

  #align(center, table(
    columns: (auto, auto, 3pt, auto, 3pt, auto, auto),
    inset: (x: .3em, y: .5em),
    align: (right + horizon, right + horizon, auto, left + horizon, auto, center + horizon, left + horizon),
    stroke: (x, y) => (
      left: 0.8pt,
      right: 0.8pt,
    ),
    table.hline(),
    table.header($x : A : s_1$, $b : B : s_2$, [], $(s_1, s_2)$, [], $abstl(x : A, b)$, [from]),
    table.hline(),
    $*$, $*$, [], $(*, *)$, [], [term-depending-on-term], $lambdar$,
    $square$, $*$, [], $(square, *)$, [], [term-depending-on-type], $lambda2$,
    $square$, $square$, [], $(square, square)$, [], [type-depending-on-type], $lambdawo$,
    $*$, $square$, [], $(*, square)$, [], [type-depending-on-term], $lambdaP$,
    table.hline(),
  ))

]

#let sort = prooftree(rule(
  name: rSort,
  $emptyset tack * : square$,
))

#let variable = prooftree(rule(
  name: rVar,
  $Gamma tack A : s$,
  $Gamma, x : A tack x : A$,
))

#let weakening = prooftree(rule(
  name: rWeak,
  $Gamma tack A : B$,
  $Gamma tack C : s$,
  $Gamma, x : C tack A : B$,
))

#let application = prooftree(rule(
  name: rAppl,
  $Gamma tack M : abstp(x : A, B)$,
  $Gamma tack N : A$,
  $Gamma tack M N : B[x := N]$,
))

#let abstraction = prooftree(rule(
  name: rAbst,
  $Gamma, x: A tack M : B$,
  $Gamma tack abstp(x : A, B) : s$,
  $Gamma tack abstl(x : A, M) : abstp(x : A, B)$,
))

#let conversion = prooftree(rule(
  name: rConv,
  $Gamma tack A : B$,
  $Gamma tack B' : s$,
  $B betaeq B'$,
  $Gamma tack A : B'$,
))

#slide(title: [Derivation Rules for $lambdaC$])[

  #grayed[
    #set text(size: .8em)

    #rule-set(
      sort,
      variable,
      weakening,
    )

    #v(1em)

    #rule-set(formation)

    #v(1em)

    #rule-set(
      column-gutter: .5em,
      application,
      abstraction,
      conversion,
    )
  ]
]

#slide(title: [Syntax & Semantics of $lambdaC$])[

  #let expr = math.cal("E")

  - $lambdaC$-expressions --- $expr$ :

  $
    x, y, z & in V    & defeq & {("symbols")}   &                        \
       M, N & in expr & defeq & x               &    comment("variable") \
            &         &     | & abstl(x : M, N) & comment("abstraction") \
            &         &     | & M N             & comment("application") \
            &         &     | & abstp(x : M, N) &     comment(Pi"-type") \
            &         &     | & *               &        comment("kind") \
            &         &     | & square          &   comment("hyperkind") \
  $

  - $beta$-reduction: $abstl(x : A, M) N betato M[x := N]$

]

#slide(title: [Properties of $lambdaC$])[

  - Most properties of $lambdar$ still hold in $lambdaC$.
    - e.g., preservation, progress, strong normalization

  - Uniqueness is up to conversion like in $lambdawo$ and $lambdaP$

  - Expressiveness in computation is the same as $lambda omega$, which is beyond $lambda2$

  - Decidability is the same as $lambda2$ and $lambdaP$
    - With annotations: typability and type checking are decidable but inhabitation is undecidable
    - Without annotations: undecidable

]
