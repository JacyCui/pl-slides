#import "common.typ": *

#title-slide[
  $lambdap$: Types Dependening on Terms
]

#slide(
  title: [The Missing Puzzle],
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
    "Terms", "Types", "dependening on",
    $lambdar$, uncover("2-", reddy($lambdap$)), "Terms",
    $lambda2$, $lambdawo$, "Types",
  ))

  #pause

  #pause

  - Types dependening on terms:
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

#slide(title: [Derivation Rules for $lambdap$ --- $rSort, rVar, rWeak, rConv$])[

  #grayed(rule-set(
    sort,
    variable,
    weakening,
    conversion,
  ))

  #pause

  These four rules are identical to those in $lambdawo$ and share the insights.
]

#slide(title: [Derivation Rules for $lambdap$ --- $rForm, rAppl, rAbst$])[

  #grayed(rule-set(
    row-gutter: 1.6em,
    formation,
    application,
    abstraction,
  ))

  #pause

  - $->$-types are _upgraded_ to $Pi$-types (i.e, abstractions over types).

  #pause

  - Input types are _downgraded_ to $*$ (i.e., no types dependent on types).

]

#slide(title: [An Example Derivation in $lambdap$])[

  - Example: $A : *, P : A -> * tack abstl(x : A, abstl(y : P x, y)) : abstp(x : A, P x -> P x)$

    - Notation: We write $A -> B$ as a short hand for $abstp(x : A, B)$ if $x in.not FV(B)$.

  // #pause

  - Full derivation tree:

  #align(center, text(size: .065em, prooftree(
    p-abst(
      p-abst(
        p-var(
          p-appl(
            p-weak(
              p-var(
                p-form(
                  p-var(
                    p-sort($emptyset tack * : square$),
                    $A : * tack A : *$,
                  ),
                  p-weak(
                    p-sort($emptyset tack * : square$),
                    p-sort($emptyset tack * : square$),
                    $A : * tack * : square$,
                  ),
                  $A : * tack A -> * : square$,
                ),
                $A : *, P : A -> * tack P : A -> *$,
              ),
              p-weak(
                p-var(
                  p-sort($emptyset tack * : square$),
                  $A : * tack A : *$,
                ),
                p-form(
                  p-var(
                    p-sort($emptyset tack * : square$),
                    $A : * tack A : *$,
                  ),
                  p-weak(
                    p-sort($emptyset tack * : square$),
                    p-sort($emptyset tack * : square$),
                    $A : * tack * : square$,
                  ),
                  $A : * tack A -> * : square$,
                ),
                $A : *, P : A -> * tack A : *$,
              ),
              $A : *, P : A -> *, x : A tack P : A -> *$,
            ),
            p-var(
              p-weak(
                p-var(
                  p-sort($emptyset tack * : square$),
                  $A : * tack A : *$,
                ),
                p-form(
                  p-var(
                    p-sort($emptyset tack * : square$),
                    $A : * tack A : *$,
                  ),
                  p-weak(
                    p-sort($emptyset tack * : square$),
                    p-sort($emptyset tack * : square$),
                    $A : * tack * : square$,
                  ),
                  $A : * tack A -> * : square$,
                ),
                $A : *, P : A -> * tack A : *$,
              ),
              $A : *, P : A -> *, x : A tack x : A$,
            ),
            $A : *, P : A -> *, x : A tack P x : *$,
          ),
          $A : *, P : A -> *, x : A, y : P x tack y : P x$,
        ),
        p-form(
          p-appl(
            p-weak(
              p-var(
                p-form(
                  p-var(
                    p-sort($emptyset tack * : square$),
                    $A : * tack A : *$,
                  ),
                  p-weak(
                    p-sort($emptyset tack * : square$),
                    p-sort($emptyset tack * : square$),
                    $A : * tack * : square$,
                  ),
                  $A : * tack A -> * : square$,
                ),
                $A : *, P : A -> * tack P : A -> *$,
              ),
              p-weak(
                p-var(
                  p-sort($emptyset tack * : square$),
                  $A : * tack A : *$,
                ),
                p-form(
                  p-var(
                    p-sort($emptyset tack * : square$),
                    $A : * tack A : *$,
                  ),
                  p-weak(
                    p-sort($emptyset tack * : square$),
                    p-sort($emptyset tack * : square$),
                    $A : * tack * : square$,
                  ),
                  $A : * tack A -> * : square$,
                ),
                $A : *, P : A -> * tack A : *$,
              ),
              $A : *, P : A -> *, x : A tack P : A -> *$,
            ),
            p-var(
              p-weak(
                p-var(
                  p-sort($emptyset tack * : square$),
                  $A : * tack A : *$,
                ),
                p-form(
                  p-var(
                    p-sort($emptyset tack * : square$),
                    $A : * tack A : *$,
                  ),
                  p-weak(
                    p-sort($emptyset tack * : square$),
                    p-sort($emptyset tack * : square$),
                    $A : * tack * : square$,
                  ),
                  $A : * tack A -> * : square$,
                ),
                $A : *, P : A -> * tack A : *$,
              ),
              $A : *, P : A -> *, x : A tack x : A$,
            ),
            $A : *, P : A -> *, x : A tack P x : *$,
          ),
          p-appl(
            p-weak(
              p-var(
                p-form(
                  p-var(
                    p-sort($emptyset tack * : square$),
                    $A : * tack A : *$,
                  ),
                  p-weak(
                    p-sort($emptyset tack * : square$),
                    p-sort($emptyset tack * : square$),
                    $A : * tack * : square$,
                  ),
                  $A : * tack A -> * : square$,
                ),
                $A : *, P : A -> * tack P : A -> *$,
              ),
              p-weak(
                p-var(
                  p-sort($emptyset tack * : square$),
                  $A : * tack A : *$,
                ),
                p-form(
                  p-var(
                    p-sort($emptyset tack * : square$),
                    $A : * tack A : *$,
                  ),
                  p-weak(
                    p-sort($emptyset tack * : square$),
                    p-sort($emptyset tack * : square$),
                    $A : * tack * : square$,
                  ),
                  $A : * tack A -> * : square$,
                ),
                $A : *, P : A -> * tack A : *$,
              ),
              $A : *, P : A -> *, x : A tack P : A -> *$,
            ),
            p-var(
              p-weak(
                p-var(
                  p-sort($emptyset tack * : square$),
                  $A : * tack A : *$,
                ),
                p-form(
                  p-var(
                    p-sort($emptyset tack * : square$),
                    $A : * tack A : *$,
                  ),
                  p-weak(
                    p-sort($emptyset tack * : square$),
                    p-sort($emptyset tack * : square$),
                    $A : * tack * : square$,
                  ),
                  $A : * tack A -> * : square$,
                ),
                $A : *, P : A -> * tack A : *$,
              ),
              $A : *, P : A -> *, x : A tack x : A$,
            ),
            $A : *, P : A -> *, x : A tack P x : *$,
          ),
          $A : *, P : A -> *, x : A tack P x -> P x : *$,
        ),
        $A : *, P : A -> *, x : A tack abstl(y : P x, y) : P x -> P x$,
      ),
      p-form(
        p-weak(
          p-var(
            p-sort($emptyset tack * : square$),
            $A : * tack A : *$,
          ),
          p-form(
            p-var(
              p-sort($emptyset tack * : square$),
              $A : * tack A : *$,
            ),
            p-weak(
              p-sort($emptyset tack * : square$),
              p-sort($emptyset tack * : square$),
              $A : * tack * : square$,
            ),
            $A : * tack A -> * : square$,
          ),
          $A : *, P : A -> * tack A : *$,
        ),
        p-form(
          p-appl(
            p-weak(
              p-var(
                p-form(
                  p-var(
                    p-sort($emptyset tack * : square$),
                    $A : * tack A : *$,
                  ),
                  p-weak(
                    p-sort($emptyset tack * : square$),
                    p-sort($emptyset tack * : square$),
                    $A : * tack * : square$,
                  ),
                  $A : * tack A -> * : square$,
                ),
                $A : *, P : A -> * tack P : A -> *$,
              ),
              p-weak(
                p-var(
                  p-sort($emptyset tack * : square$),
                  $A : * tack A : *$,
                ),
                p-form(
                  p-var(
                    p-sort($emptyset tack * : square$),
                    $A : * tack A : *$,
                  ),
                  p-weak(
                    p-sort($emptyset tack * : square$),
                    p-sort($emptyset tack * : square$),
                    $A : * tack * : square$,
                  ),
                  $A : * tack A -> * : square$,
                ),
                $A : *, P : A -> * tack A : *$,
              ),
              $A : *, P : A -> *, x : A tack P : A -> *$,
            ),
            p-var(
              p-weak(
                p-var(
                  p-sort($emptyset tack * : square$),
                  $A : * tack A : *$,
                ),
                p-form(
                  p-var(
                    p-sort($emptyset tack * : square$),
                    $A : * tack A : *$,
                  ),
                  p-weak(
                    p-sort($emptyset tack * : square$),
                    p-sort($emptyset tack * : square$),
                    $A : * tack * : square$,
                  ),
                  $A : * tack A -> * : square$,
                ),
                $A : *, P : A -> * tack A : *$,
              ),
              $A : *, P : A -> *, x : A tack x : A$,
            ),
            $A : *, P : A -> *, x : A tack P x : *$,
          ),
          p-appl(
            p-weak(
              p-var(
                p-form(
                  p-var(
                    p-sort($emptyset tack * : square$),
                    $A : * tack A : *$,
                  ),
                  p-weak(
                    p-sort($emptyset tack * : square$),
                    p-sort($emptyset tack * : square$),
                    $A : * tack * : square$,
                  ),
                  $A : * tack A -> * : square$,
                ),
                $A : *, P : A -> * tack P : A -> *$,
              ),
              p-weak(
                p-var(
                  p-sort($emptyset tack * : square$),
                  $A : * tack A : *$,
                ),
                p-form(
                  p-var(
                    p-sort($emptyset tack * : square$),
                    $A : * tack A : *$,
                  ),
                  p-weak(
                    p-sort($emptyset tack * : square$),
                    p-sort($emptyset tack * : square$),
                    $A : * tack * : square$,
                  ),
                  $A : * tack A -> * : square$,
                ),
                $A : *, P : A -> * tack A : *$,
              ),
              $A : *, P : A -> *, x : A tack P : A -> *$,
            ),
            p-var(
              p-weak(
                p-var(
                  p-sort($emptyset tack * : square$),
                  $A : * tack A : *$,
                ),
                p-form(
                  p-var(
                    p-sort($emptyset tack * : square$),
                    $A : * tack A : *$,
                  ),
                  p-weak(
                    p-sort($emptyset tack * : square$),
                    p-sort($emptyset tack * : square$),
                    $A : * tack * : square$,
                  ),
                  $A : * tack A -> * : square$,
                ),
                $A : *, P : A -> * tack A : *$,
              ),
              $A : *, P : A -> *, x : A tack x : A$,
            ),
            $A : *, P : A -> *, x : A tack P x : *$,
          ),
          $A : *, P : A -> *, x : A tack P x -> P x : *$,
        ),
        $A : *, P : A -> * tack abstp(x : A, P x -> P x) : *$,
      ),
      $A : *, P : A -> * tack abstl(x : A, abstl(y : P x, y)) : abstp(x : A, P x -> P x)$,
    ),
  )))

]

#slide(title: [An Example Program in $lambdap$])[

  - List with length:

  $
    klist :& knat -> * \
    [x_(k-1), ..., x_0] : klist k defeq & abstl(
      c : (abstp(m : knat, sigma -> (klist m) -> (klist (ksucc m)))), \
      & abstl(
        n : klist kzero, \
        & c thin (k-1) thin x_(k-1) thin ( ... thin (c thin 0 thin x_0 thin n) ... )
      )
    ) \
    knil & defeq abstl(c, abstl(n, n)) \
    kcons & defeq abstl(k : knat, abstl(h : sigma, abstl(t : klist k, abstl(c, abstl(n, c thin k thin h thin (t thin c thin n)))))) \
  $

]

#slide(title: [Properties of $lambdap$])[
  - Most properties of $lambdar$ still hold in $lambdap$.
    - e.g., expressiveness, preservation, progress, strong normalization

  - Uniqueness is up to conversion now (similar to $lambdawo$)

  - Inhabitation decidable in $lambdar$ is no longer decidable in $lambdap$.
    - Without type annotations, typability and type checking of $lambdap$ are also undecidable @Dowek2023.
]

#overview
