#import "common.typ": *

#title-slide[
  $lambdaP$: Types Depending on Terms
]

#slide(
  title: [The Missing Piece],
  subslides: 3,
)[

  #align(center, table(
    columns: 3,
    align: center + horizon,
    inset: .8em,
    stroke: (x, y) => (
      left: if x > 0 { 1pt },
      top: if y > 0 { 1pt },
    ),
    "Terms", "Types", "depending on",
    $lambdar$, uncover("2-", reddy($lambdaP$)), "Terms",
    $lambda2$, $lambdawo$, "Types",
  ))

  #pause

  #pause

  - Types depending on terms:
    $
      abstp(x : A, B) where A : * "and" x in FV(B)
    $

]


#let sort = prooftree(rule(
  name: rSort,
  $emptyset tack * : square$,
))

#let variable = prooftree(rule(
  name: rVar,
  $Gamma tack A : s$,
  $x in.not Gamma$,
  $Gamma, x : A tack x : A$,
))

#let weakening = prooftree(rule(
  name: rWeak,
  $Gamma tack A : B$,
  $Gamma tack C : s$,
  $x in.not Gamma$,
  $Gamma, x : C tack A : B$,
))

#let formation = prooftree(rule(
  name: rForm,
  $Gamma tack A : *$,
  $Gamma, x : A tack B : s$,
  $Gamma tack abstp(x : A, B) : s$,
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

#slide(title: [Derivation Rules for $lambdaP$ --- $rSort, rVar, rWeak, rConv$])[

  #grayed(rule-set(
    sort,
    variable,
    weakening,
    conversion,
  ))

  #pause

  These four rules are identical to those in $lambdawo$ and share the insights.
]

#slide(title: [Derivation Rules for $lambdaP$ --- $rForm, rAppl, rAbst$])[

  #grayed(rule-set(
    row-gutter: 1.6em,
    formation,
    application,
    abstraction,
  ))

  #pause

  - $->$-types are _upgraded_ to $Pi$-types (i.e., abstractions over types).

  #pause

  - Input types are _downgraded_ to $*$ (i.e., no types dependent on types).

]

#slide(title: [An Example Derivation in $lambdaP$])[

  - Example: $A : *, P : A -> * tack abstl(x : A, abstl(y : P x, y)) : abstp(x : A, P x -> P x)$

    - Notation: We write $A -> B$ as a short hand for $abstp(x : A, B)$ if $x in.not FV(B)$.

  #pause

  - Full derivation tree:
    - Let $Gamma equiv A : *, P : A -> *$ and $Delta equiv Gamma, x : A$.

  #set text(size: .8em)

  #pause

  #align(center, prooftree(
    p-abst(
      p-abst(
        p-temp("(1)")($Delta, y : P x tack y : P x$),
        p-temp("(2)")($Delta tack P x -> P x : *$),
        $Delta tack abstl(y : P x, y) : P x -> P x$,
      ),
      p-form(
        p-temp("(3)")($Gamma tack A : *$),
        p-temp("(2)")($Delta tack P x -> P x : *$),
        $Gamma tack abstp(x : A, P x -> P x) : *$,
      ),
      $Gamma tack abstl(x : A, abstl(y : P x, y)) : abstp(x : A, P x -> P x)$,
    ),
  ))

  #cols(columns: (1fr, 2fr))[
    #uncover("3-4", align(center, prooftree(
      p-var(
        label: rule-label("(1)"),
        p-temp("(4)")($Delta tack P x : *$),
        $Delta, y : P x tack y : P x$,
      ),
    )))
  ][
    #uncover("4-", align(center, prooftree(
      p-form(
        label: rule-label("(2)"),
        p-temp("(4)")($Delta tack P x : *$),
        p-weak(
          p-temp("(4)")($Delta tack P x : *$),
          p-temp("(4)")($Delta tack P x : *$),
          $Delta, z : P x tack P x : *$,
        ),
        $Delta tack P x -> P x : *$,
      ),
    )))
  ]
]

#slide(title: [An Example Derivation in $lambdaP$ --- Prove (3)])[

  - Full derivation tree:
    - Let $Gamma equiv A : *, P : A -> *$ and $Delta equiv Gamma, x : A$.

  #set text(size: .8em)

  #align(center, prooftree(
    p-weak(
      label: rule-label("(3)"),
      p-temp("(5)")($A : * tack A : *$),
      p-temp("(6)")(
        $A : * tack A -> * : square$,
      ),
      $Gamma tack A : *$,
    ),
  ))

  #cols(columns: (1fr, 2fr))[
    #uncover("2-", align(center, prooftree(
      p-var(
        label: rule-label("(5)"),
        p-sort($emptyset tack * : square$),
        $A : * tack A : *$,
      ),
    )))
  ][
    #uncover("2-", align(center, prooftree(
      p-form(
        label: rule-label("(6)"),
        p-temp("(5)")($A : * tack A : *$),
        p-temp("(7)")($A : *, z : A tack * : square$),
        $A : * tack A -> * : square$,
      ),
    )))
  ]

  #uncover("3-", align(center, prooftree(
    p-weak(
      label: rule-label("(7)"),
      p-weak(
        p-sort($emptyset tack * : square$),
        p-sort($emptyset tack * : square$),
        $A : * tack * : square$,
      ),
      p-temp("(5)")($A : * tack A : *$),
      $A : *, z : A tack * : square$,
    ),
  )))
]

#slide(title: [An Example Derivation in $lambdaP$ --- Prove (4)])[

  - Let $Gamma equiv A : *, P : A -> *$ and $Delta equiv Gamma, x : A$.

  #set text(size: .8em)

  #align(center, prooftree(
    p-appl(
      label: rule-label("(4)"),
      p-weak(
        p-var(
          p-temp("(6)")($A : * tack A -> * : square$),
          $Gamma tack P : A -> *$,
        ),
        p-temp("(3)")($Gamma tack A : *$),
        $Delta tack P : A -> *$,
      ),
      p-var(
        p-temp("(3)")($Gamma tack A : *$),
        $Delta tack x : A$,
      ),
      $Delta tack P x : *$,
    ),
  ))

]

#let kvec = kw("Vec")
#let kmap = kw("map")
#let kappend = kw("append")

#slide(title: [Programming Example: Church-Encoding Vectors])[

  $
    kvec A thin n defeq & abstp(
      V : knat -> *, \
      & V kzero -> \
      & (abstp(k : knat, A -> V thin k -> V thin (ksucc k))) -> \
      & V thin n
    ) \
    [a_(n-1), dots, a_0] : quad & kvec A thin n \
    defeq & abstl(V, abstl(z, abstl(s, s thin (n-1) thin a_(n-1) thin (s thin (n-2) thin a_(n-2) (dots (s kzero a_0 z) dots)))))\
    knil A: quad & kvec A thin kzero \
    defeq & abstl(V, abstl(z, abstl(s, z))) \
    kcons A thin n : quad & A -> kvec A thin n -> kvec A thin (ksucc n) \
    defeq & abstl(a, abstl(v, abstl(V, abstl(z, abstl(s, s thin n thin a thin (v thin V thin z thin s))))))
  $
]

#slide(title: [Programming Example: Vector Operations])[

  $
    kmap A thin B thin n & : (A -> B) -> kvec A thin n -> kvec B thin n \
    kmap A thin B thin n & defeq abstl(f, abstl(v, v thin (kvec B) thin (knil thin B) thin (abstl(i, abstl(a, abstl(r, kcons B thin i thin (f thin a) thin r)))))) \
    kappend A thin m thin n & : kvec A thin m -> kvec A thin n -> kvec A thin (kadd m thin n) \
    kappend A thin m thin n & defeq abstl(u, abstl(v, u thin (abstl(i, kvec A thin (kadd i thin n))) thin v thin (abstl(i, abstl(a, abstl(r, kcons A thin (kadd i thin n) thin a thin r)))))) \
  $

  #whiteboard

]

#slide(title: [Programming Example: Vector Operations])[

  $
    khead A thin n & : kvec A thin (ksucc n) -> A \
    khead A thin n & defeq abstl(v, v thin (abstl(i, A)) thin (kerror A) thin (abstl(i, abstl(a, abstl(r, a))))) \
    ktail A thin n & : kvec A thin (ksucc n) -> kvec A thin n \
    ktail A thin n & defeq abstl(
                       v, kfst (v thin (abstl(i, kvec A thin (kpred i) times kvec A thin i)) thin pair(knil A, knil A) facc) \
                       where facc & defeq abstl(i, abstl(a, abstl(r, pair(ksnd r, kcons A thin i thin a thin (ksnd r)))))
                     ) \
  $

  #whiteboard
]

#slide(title: [Properties of $lambdaP$])[
  - Most properties of $lambdar$ still hold in $lambdaP$.
    - e.g., expressiveness, preservation, progress, strong normalization

  - Uniqueness is up to conversion now (similar to $lambdawo$)

  - Inhabitation, which is decidable in $lambdar$, is undecidable in $lambdaP$.
    - Without type annotations, typability and type checking of $lambdaP$ are also undecidable @Dowek2023.
]

#overview
