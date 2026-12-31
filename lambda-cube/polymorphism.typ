#import "common.typ": *

#title-slide[
  $lambda2$: Second Order Typed $lambda$ Calculus
]

#slide(title: [Rethink Abstraction in $lambdar$])[

  $
                     0^2 + 1 & comment("zero's square plus one") \
                     1^2 + 1 & comment("one's square plus one") \
                     2^2 + 1 & comment("two's square plus one") \
                         ... \
              arrow.b.double & \
    abstl(x : knat, x^2 + 1) & comment("any natural's square plus one") \
  $

  #pause

  - _First-order abstraction_ allows *terms to depend on terms*:
  $
    "the term" abstl(x : sigma, M) "depends on the term" x
  $
]

#slide(
  title: [Terms Depending on Types],
)[

  $
    abstl(x : knat, x) & comment("identity for naturals") \
    abstl(x : kbool, x) & comment("identity for booleans") \
    abstl(x : sigma -> tau, x) & comment("identity for functions") \
    ... & comment("identity for ...") \
    uncover("2-", arrow.b.double\ abstl(alpha : *, abstl(x : alpha, x)) & comment("identity for all types"))
  $

  #pause
  #pause

  - _Second-order abstraction_ allows *terms to depend on types*:
  $
    "the term" abstl(alpha : *, M) "depends on the type" alpha
  $
]

#slide(title: [Abstraction & Application ])[
  - Abstraction:
  $
    abstl(alpha : *, abstl(x : alpha, x))
  $

  - Application:
  $
              (abstl(alpha : *, abstl(x : alpha, x))) knat & betato abstl(x : knat, x) \
             (abstl(alpha : *, abstl(x : alpha, x))) kbool & betato abstl(x : kbool, x) \
    (abstl(alpha : *, abstl(x : alpha, x))) (sigma -> tau) & betato abstl(x : sigma ->tau, x) \
  $
]

#slide(
  title: [$Pi$-types],
  subslides: 3,
)[

  $
    abstl(alpha : *, abstl(x : alpha, x)) : question
  $

  - An initial try:
    #grid(
      align: center,
      columns: (4fr, 1fr, 4fr),
      row-gutter: .5em,
      $abstl(alpha : *, abstl(x : alpha, x))$, $:$, $* -> alpha -> alpha$,
      uncover("2-", rotate(90deg, $equiv$)), "", uncover("2-", rotate(90deg, $equiv.not$)),
      uncover("2-", $abstl(beta : *, abstl(x : beta, x))$), uncover("2-", $:$), uncover("2-", $* -> beta -> beta$),
    )
    #uncover("2-")[
      - It breaks $alpha$-equivalence.
    ]

  #pause
  #pause

  - Solution:
    #grid(
      align: center,
      columns: (4fr, 1fr, 4fr),
      row-gutter: .5em,
      $abstl(alpha : *, abstl(x : alpha, x))$, $:$, $abstp(alpha : *, alpha -> alpha)$,
      rotate(90deg, $equiv$), "", rotate(90deg, $equiv$),
      $abstl(beta : *, abstl(x : beta, x))$, $:$, $abstp(beta : *, beta -> beta)$,
    )
]

#slide(title: [The System $lambda2$ --- Types])[
  $
    alpha, beta, gamma & in VV   & defeq & {("symbols")}           &                          \
       sigma, tau, rho & in TT 2 & defeq & alpha                   & comment("type variable") \
                       &         &     | & sigma -> tau            &    comment("arrow type") \
                       &         &     | & abstp(alpha : *, sigma) &       comment(Pi "type") \
  $
]

#slide(title: [The System $lambda2$ --- Terms])[
  $
    x, y, z & in V             & defeq & {("symbols")}       &                                     \
       M, N & in Lambda_(TT 2) & defeq & x                   &          comment("object variable") \
            &                  &     | & abstl(x : sigma, M) &  comment("first-order abstraction") \
            &                  &     | & abstl(alpha : *, M) & comment("second-order abstraction") \
            &                  &     | & M N                 &  comment("first-order application") \
            &                  &     | & M sigma             & comment("second-order application") \
  $
]

#let empty = prooftree(rule(
  name: rEmpty,
  $emptyset tack diamond.small$,
))

#let type2 = prooftree(rule(
  name: rType2,
  $Gamma tack diamond.small$,
  $alpha in.not kdom(Gamma)$,
  $Gamma, alpha : * tack diamond.small$,
))

#let type1 = prooftree(rule(
  name: rType1,
  $Gamma tack diamond.small$,
  $x in.not kdom(Gamma)$,
  $FV(sigma) subset.eq kdom(Gamma)$,
  $Gamma, x : sigma tack diamond.small$,
))

#slide(title: [The System $lambda2$ --- Typing Context])[

  - $Gamma$ is a $lambda2$-context if $Gamma tack diamond.small$, where

    #grayed(rule-set(
      empty,
      type2,
      type1,
    ))

  - In a $lambda2$-context, every type variable is declared before it is used.
]

#let variable = prooftree(rule(
  name: rVar,
  $Gamma tack diamond.small$,
  $x : sigma in Gamma$,
  $Gamma tack x : sigma$,
))

#let formation = prooftree(rule(
  name: rForm,
  $Gamma tack diamond.small$,
  $FV(sigma) subset.eq kdom(Gamma)$,
  $Gamma tack sigma : *$,
))

#let abstraction = prooftree(rule(
  name: rAbst,
  $Gamma, x: sigma tack M : tau$,
  $Gamma tack abstl(x : sigma, M) : sigma -> tau$,
))

#let application = prooftree(rule(
  name: rAppl,
  $Gamma tack M : sigma -> tau$,
  $Gamma tack N : sigma$,
  $Gamma tack M N : tau$,
))

#let abstraction2 = prooftree(rule(
  name: rAbst2,
  $Gamma, alpha: * tack M : sigma$,
  $Gamma tack abstl(alpha : *, M) : abstp(alpha :*, sigma)$,
))

#let application2 = prooftree(rule(
  name: rAppl2,
  $Gamma tack M : abstp(alpha : *, sigma)$,
  $Gamma tack tau : *$,
  $Gamma tack M tau : sigma[alpha := tau]$,
))

#slide(title: [The System $lambda2$ --- Derivation Rules])[
  #grayed(rule-set(
    column-gutter: 1.5em,
    variable,
    formation,
    abstraction,
    application,
    abstraction2,
    application2,
  ))
]

#slide(title: [The System $lambda2$ --- A Derivation Example])[

  #set text(size: .75em)
  #set align(center)

  #prooftree(
    p-appl2(
      p-abst2(
        p-abst(
          p-abst(
            p-temp("(1)")($knat : *, alpha : * , f : alpha -> alpha, x : alpha tack f(f x) : alpha$),
            $knat : *, alpha : * , f : alpha -> alpha tack abstl(x : alpha, f (f x)) : alpha -> alpha$,
          ),
          $knat : *, alpha : * tack abstl(f : alpha -> alpha, abstl(x : alpha, f (f x))) : (alpha -> alpha) -> alpha -> alpha$,
        ),
        $knat : * tack abstl(alpha : *, abstl(f : alpha -> alpha, abstl(x : alpha, f (f x)))) : abstp(alpha : *, (alpha -> alpha) -> alpha -> alpha)$,
      ),
      p-form($knat : * tack knat : *$),
      $knat : * tack (abstl(alpha : *, abstl(f : alpha -> alpha, abstl(x : alpha, f (f x))))) knat : (knat -> knat) -> knat -> knat$,
    ),
  )

  #v(1em)

  #prooftree(
    p-appl(
      label: rule-label("(1)"),
      p-var(
        $knat : *, alpha : * , f : alpha -> alpha, x : alpha tack f : alpha -> alpha$,
      ),
      p-temp("(2)")($knat : *, alpha : * , f : alpha -> alpha, x : alpha tack f x : alpha$),
      $knat : *, alpha : * , f : alpha -> alpha, x : alpha tack f(f x) : alpha$,
    ),
  )

  #v(1em)

  #prooftree(
    p-appl(
      label: rule-label("(2)"),
      p-var(
        $knat : *, alpha : * , f : alpha -> alpha, x : alpha tack f : alpha -> alpha$,
      ),
      p-var(
        $knat : *, alpha : * , f : alpha -> alpha, x : alpha tack x : alpha$,
      ),
      $knat : *, alpha : * , f : alpha -> alpha, x : alpha tack f x : alpha$,
    ),
  )

]

#slide(
  title: [Familiar Types in $lambda2$],
  subslides: 3,
)[

  - Boolean Type:
    $
       ktrue & defeq abstl(alpha : *, abstl(t : alpha, abstl(f : alpha, t))) \
      kfalse & defeq abstl(alpha : *, abstl(t : alpha, abstl(f : alpha, f))) \
       kbool & defeq uncover("2-", abstp(alpha : *, alpha -> alpha -> alpha)) \
    $

  - Natural Number Type:
    $
         n & defeq abstl(alpha : *, abstl(f : alpha -> alpha, abstl(x : alpha, f^n x))) \
      knat & defeq uncover("3-", abstp(alpha : *, (alpha -> alpha) -> alpha -> alpha)) \
    $
]

#slide(
  title: [Familiar Types in $lambda2$],
  subslides: 3,
)[
  - Product Type:
    $
      pair(M : sigma, N : tau) & defeq abstl(alpha : *, abstl(p : sigma -> tau -> alpha, p M N)) \
               sigma times tau & defeq uncover("2-", abstp(alpha : *, (sigma -> tau -> alpha) -> alpha))
    $

  - Sum Type:
    $
       kleft (M : sigma) tuple(tau) & defeq abstl(alpha : *, abstl(l : sigma -> alpha, abstl(r : tau -> alpha, l M))) \
      kright tuple(sigma) (N : tau) & defeq abstl(alpha : *, abstl(l : sigma -> alpha, abstl(r : tau -> alpha, r N))) \
                        sigma + tau & defeq uncover("3-", abstp(alpha : *, (sigma -> alpha) -> (tau -> alpha) -> alpha)) \
    $
]

#slide(
  title: [Familiar Types in $lambda2$],
  subslides: 3,
)[

  - List Type:
    $
      [x_1 : sigma, ..., x_k : sigma] & defeq abstl(alpha : *, abstl(c : sigma -> alpha -> alpha, abstl(n : alpha, c thin x_1 thin ( ... thin (c thin x_k thin n) ... )))) \
      klist sigma & defeq uncover("2-", abstp(alpha : *, (sigma -> alpha -> alpha) -> alpha -> alpha))
    $

  - Tree Type:
    $
      ktree sigma & defeq uncover("3-", abstp(alpha : *, (sigma -> alpha -> alpha -> alpha) -> alpha -> alpha))
    $
]

#slide(title: [Properties of $lambda2$])[

  #v(-.5em)

  - Most properties of $lambdar$ still hold in $lambda2$.
    - e.g., uniqueness, preservation, progress, strong normalization

  - Inhabitation, which is decidable in $lambdar$, is undecidable in $lambda2$.
    - Without type annotations (i.e., in Curry style instead of Church style), typability and type checking of $lambda2$ are also undecidable.

  - Expressiveness: beyond primitive recursive functions @Fortune1983 ($0, ksucc, pi_i, compose, rho$)
    - Ackermann function @wiki-ackerman is typable in $lambda2$:
      $
         sans("ack") defeq & abstl(m : knat, m thin (knat -> knat) sans("step") ksucc) where \
        sans("step") defeq & abstl(g : knat -> knat, abstl(n : knat, n knat g thin (g kone)))
      $
    - $A_(m+1) (n+1) = A_m (A_(m+1) (n))$, $A_0 (n) = n + 1$, $A_(m+1) (0) = A_m (1)$

  #v(-.5em)
]

#overview
