#import "common.typ": *

#title-slide[
  $lambdar$: Simply Typed Lambda Calculus
]

#slide(title: [Simple Types $TT$])[

  $
    alpha, beta, gamma & in VV & defeq & {("symbols")} &                          \
            sigma, tau & in TT & defeq & alpha         & comment("type variable") \
                       &       &     | & sigma -> tau  &    comment("arrow type") \
  $

]

#slide(title: [Pre-typed $lambda$-terms $Lambda_TT$])[
  $
    x, y, z & in V         & defeq & {("symbols")}       &                        \
       M, N & in Lambda_TT & defeq & x                   &    comment("variable") \
            &              &     | & abstl(x : sigma, M) & comment("abstraction") \
            &              &     | & M N                 & comment("application") \
  $
]
