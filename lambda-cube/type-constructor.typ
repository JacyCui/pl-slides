#import "common.typ": *

#title-slide[
  $lambdawo$: Types Dependening on Types
]

#slide(
  title: [Type Constructors],
  subslides: 4,
)[

  #v(-.3em)

  - Terms dependent on terms:
    - e.g., fixed-type identity: $(abstl(x : sigma, x)) : sigma -> sigma$

  #pause

  - Terms dependent on types:
    - e.g., generalized identity: $(abstl(alpha : *, abstl(x : alpha, x))) : abstp(alpha : *, alpha -> alpha)$

  #pause

  - Types dependent on types:
    - What if we generalize over $beta -> beta, gamma -> gamma, (gamma -> beta) -> (gamma -> beta), ...$
    #uncover("4-")[
      - We get a _type constructor_ $(abstl(alpha : *, alpha -> alpha)) : * -> *$
        $
                     (abstl(alpha : *, alpha -> alpha)) thin beta & betato beta -> beta \
                    (abstl(alpha : *, alpha -> alpha)) thin gamma & betato gamma -> gamma \
          (abstl(alpha : *, alpha -> alpha)) thin (gamma -> beta) & betato (gamma -> beta) -> (gamma -> beta) \
        $
    ]
]

#slide(title: [Kinds $KK$ : Types of Type Constructors])[

  $
    kappa & in KK & defeq & *                  & comment("types / constructors") \
          &       &     | & kappa_1 -> kappa_2 &  comment("proper constructors")
  $

  #pause

  - Example of kinds:
    $
      * wide * -> * wide * -> * -> * wide (* -> *) -> * wide (* -> *) -> * -> * quad ...
    $

  #pause

  - Type of all kinds:
    $
      kappa : square
    $
]

#slide(title: [Levels of a $lambda$-term])[

  #grid(
    columns: (1fr, 0.2fr, 1fr, 0.2fr, 1fr, 0.2fr, 1fr),
    align: center,
    row-gutter: 2em,
    "L1", "", "L2", "", "L3", "", "L4",

    $underbrace((abstl(x : alpha, x)), "term")$,
    $:$,
    $underbrace(alpha -> alpha, "type / constructor")$,
    $:$,
    $underbrace(*, "kind")$,
    $:$,
    $square$,

    "",
    "",
    $underbrace(abstl(beta : *, beta -> beta), "proper constructor")$,
    $:$,
    $underbrace(* -> *, "kind")$,
    $:$,
    $square$,
  )

  - Sorts:
    $
      s in {*, square}
    $
  - The subject and type in a statement can range over several levels:
    $
      A : B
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
  $Gamma tack A : s$,
  $Gamma tack B : s$,
  $Gamma tack A -> B : s$,
))

#let application = prooftree(rule(
  name: rAppl,
  $Gamma tack M : A -> B$,
  $Gamma tack N : A$,
  $Gamma tack M N : B$,
))

#let abstraction = prooftree(rule(
  name: rAbst,
  $Gamma, x: A tack M : B$,
  $Gamma tack A -> B : s$,
  $Gamma tack abstl(x : A, M) : A -> B$,
))

#let conversion = prooftree(rule(
  name: rConv,
  $Gamma tack A : B$,
  $Gamma tack B' : s$,
  $B betaeq B'$,
  $Gamma tack A : B'$,
))

#slide(title: [Derivation Rules for $lambdawo$ --- $rSort, rVar, rWeak$])[

  #grayed(rule-set(
    sort,
    variable,
    weakening,
  ))

  - Insight: Declarations occurring in a context are derivable in that context.
    - More self-contained than the #rVar rule of $lambdar$ and $lambda2$.

  #pause

  - #rWeak allows adding new well-formed declarations to the context.
]

#slide(title: [Derivation Rules for $lambdawo$ --- $rSort, rVar, rWeak$])[

  - Example: $sigma : *, x : sigma, y : sigma tack x : sigma$

  #pause

  - Full derivation tree:

  #align(center, prooftree(
    p-weak(
      p-var(
        p-var(
          p-sort($emptyset tack * : square$),
          $sigma : * tack sigma : *$,
        ),
        $sigma : *, x : sigma tack x : sigma$,
      ),
      p-weak(
        p-var(
          p-sort($emptyset tack * : square$),
          $sigma : * tack sigma : *$,
        ),
        p-var(
          p-sort($emptyset tack * : square$),
          $sigma : * tack sigma : *$,
        ),
        $sigma : *, x : sigma tack sigma : *$,
      ),
      $sigma : *, x : sigma, y : sigma tack x : sigma$,
    ),
  ))
]

#slide(title: [Derivation Rules for $lambdawo$ --- $rForm, rAppl, rAbst$])[

  #grayed(rule-set(
    formation,
    application,
    abstraction,
  ))

  - Insight: $rForm$ types and kinds & generalize $rAppl$ and $rAbst$ for both

]

#slide(title: [Derivation Rules for $lambdawo$ --- $rForm, rAppl, rAbst$])[

  - Example: $beta : * tack (abstl(alpha : *, alpha -> alpha)) beta : *$

  #pause

  - Full derivation tree:

  #text(size: .5em, align(center, prooftree(
    p-appl(
      p-abst(
        p-form(
          p-var(
            p-weak(
              p-sort($emptyset tack * : square$),
              p-sort($emptyset tack * : square$),
              $beta : * tack * : square$,
            ),
            $beta : *, alpha : * tack alpha : *$,
          ),
          p-var(
            p-weak(
              p-sort($emptyset tack * : square$),
              p-sort($emptyset tack * : square$),
              $beta : * tack * : square$,
            ),
            $beta : *, alpha : * tack alpha : *$,
          ),
          $beta : *, alpha : * tack alpha -> alpha : *$,
        ),
        p-weak(
          p-form(
            p-sort($emptyset tack * : square$),
            p-sort($emptyset tack * : square$),
            $emptyset tack * -> * : square$,
          ),
          p-sort($emptyset tack * : square$),
          $beta : * tack * -> * : square$,
        ),
        $beta : * tack (abstl(alpha : *, alpha -> alpha)) : * -> *$,
      ),
      p-var(
        p-sort($emptyset tack * : square$),
        $beta : * tack beta : *$,
      ),
      $beta : * tack (abstl(alpha : *, alpha -> alpha)) beta : *$,
    ),
  )))

]

#slide(title: [Derivation Rules for $lambdawo$ --- $rConv$])[

  #grayed(
    rule-set(
      conversion,
    ),
  )

  - Insight: types may have $beta$-redex now (with proper type constructors)

  - $Gamma tack B': s$ is necessary since $B betaeq B'$ and the well-formedness of $B$ doesn't necessarily imply the well-formedness of $B'$.

    - e.g., $beta -> gamma betaeq (abstl(alpha : *, beta -> gamma)) M$ for any $M$ (even evil ones)

]

#slide(title: [Derivation Rules for $lambdawo$ --- $rConv$])[

  - Example: $beta : *, x : (abstl(alpha : *, alpha))beta tack x : beta$

  #pause

  - Full derivation tree:

  #text(size: .27em, align(center, prooftree(
    p-conv(
      p-var(
        p-appl(
          p-abst(
            p-var(
              p-weak(
                p-sort($emptyset tack * : square$),
                p-sort($emptyset tack * : square$),
                $beta : * tack * : square$,
              ),
              $beta : *, alpha : * tack alpha : *$,
            ),
            p-weak(
              p-form(
                p-sort($emptyset tack * : square$),
                p-sort($emptyset tack * : square$),
                $emptyset tack * -> * : square$,
              ),
              p-sort($emptyset tack * : square$),
              $beta : * tack * -> * : square$,
            ),
            $beta : * tack (abstl(alpha : *, alpha)) : * -> *$,
          ),
          p-var(
            p-sort($emptyset tack * : square$),
            $beta : * tack beta : *$,
          ),
          $beta : * tack (abstl(alpha : *, alpha))beta : *$,
        ),
        $beta : *, x : (abstl(alpha : *, alpha))beta tack x : (abstl(alpha : *, alpha))beta$,
      ),
      p-weak(
        p-var(
          p-sort($emptyset tack * : square$),
          $beta : * tack beta : *$,
        ),
        p-appl(
          p-abst(
            p-var(
              p-weak(
                p-sort($emptyset tack * : square$),
                p-sort($emptyset tack * : square$),
                $beta : * tack * : square$,
              ),
              $beta : *, alpha : * tack alpha : *$,
            ),
            p-weak(
              p-form(
                p-sort($emptyset tack * : square$),
                p-sort($emptyset tack * : square$),
                $emptyset tack * -> * : square$,
              ),
              p-sort($emptyset tack * : square$),
              $beta : * tack * -> * : square$,
            ),
            $beta : * tack (abstl(alpha : *, alpha)) : * -> *$,
          ),
          p-var(
            p-sort($emptyset tack * : square$),
            $beta : * tack beta : *$,
          ),
          $beta : * tack (abstl(alpha : *, alpha))beta : *$,
        ),
        $beta : *, x : (abstl(alpha : *, alpha))beta tack beta : *$,
      ),
      $(abstl(alpha : *, alpha))beta betaeq beta$,
      $beta : *, x : (abstl(alpha : *, alpha))beta tack x : beta$,
    ),
  )))
]

#slide(title: [Properties of $lambdawo$])[

  - Most properties of $lambdar$ still hold in $lambdawo$.
    - e.g., decidability, expressiveness, preservation, progress, strong normalization

  - Uniqueness is up to conversion now:
    $
      Gamma tack A : B_1 and Gamma tack A : B_2 => B_1 betaeq B_2
    $

]

#slide(
  title: [Bonus: A Practical Example],
  subslides: 2,
)[

  #let int = math.italic("int")

  #show table.cell.where(y: 0): set text(style: "normal", weight: "bold")

  #table(
    columns: (1fr, 1fr),
    align: center + horizon,
    inset: .4em,
    stroke: (_, y) => if y == 0 { (bottom: 1pt) },
    table.header([Lambda Calculus], [Haskell]),
    $int : *$, `Int :: *`,
    $klist : * -> *$, `List :: * -> *`,
    $klist int : *$, `List Int :: *`,
    $sans("length") : abstp(alpha : *, klist alpha -> int)$, `length :: List a -> Int`,
  )

  - $lambdawo$ is required for proper type constructors

  - $lambda2$ is required for parametric polymorphism

    $
      lambda omega quad = quad lambdawo + lambda2 quad uncover("2-", = quad F_omega)
    $
]

#overview
