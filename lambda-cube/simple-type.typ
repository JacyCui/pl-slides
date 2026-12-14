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

  #pause

  Intended meaning of the types:

  - _Type variables_ are abstract representations of basic types.
    - e.g., $knat$ for natural numbers, $klist$ for lists.

  #pause

  - _Arrow types_ arrow types represent function types.
    - e.g., $knat -> kbool$ for all functions from naturals to booleans.
]

#slide(title: [Pre-typed $lambda$-terms $Lambda_TT$])[
  $
    x, y, z & in V         & defeq & {("symbols")}       &                        \
       M, N & in Lambda_TT & defeq & x                   &    comment("variable") \
            &              &     | & abstl(x : sigma, M) & comment("abstraction") \
            &              &     | & M N                 & comment("application") \
  $

  #pause

  - A _statement_ is of form $M : sigma$ where $M$ is called the _subject_ and $sigma$ the _type_.
    - A _declaration_ is a statement with a _variable_ as _subject_.

  #pause

  - A _context_ is a list of _declarations_ with different _subjects_.

  #pause

  - A _judgement_ has the form $Gamma tack M : sigma$, with $Gamma$ a _context_ and $M : sigma$ a _statement_.
]

#let variable = prooftree(rule(
  name: rVar,
  $x : sigma in Gamma$,
  $Gamma tack x : sigma$,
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

#slide(title: [Derivation Rules for $lambdar$])[

  #grayed(align(center, rule-set(
    variable,
    abstraction,
    application,
  )))

  - $M in Lambda_TT$ is a _legal_ $lambdar$-term if there exists context $Gamma$ and type $rho$ such that
  $
    Gamma tack M : rho
  $
]

#slide(title: [A Derivation Example of $lambdar$])[

  - A type derivation tree:

  #prooftree(
    p-abst(
      p-abst(
        p-appl(
          p-var(
            $y : alpha -> beta in {y : alpha -> beta, z : alpha}$,
            $y : alpha -> beta, z : alpha tack y: alpha -> beta$,
          ),
          p-var(
            $z : alpha in {y : alpha -> beta, z : alpha}$,
            $y : alpha -> beta, z : alpha tack z : alpha$,
          ),
          $y : alpha -> beta, z : alpha tack y z : beta$,
        ),
        $y : alpha -> beta tack abstl(z : alpha, y z) : alpha -> beta$,
      ),
      $emptyset tack abstl(y : alpha -> beta, abstl(z : alpha, y z)) : (alpha -> beta) -> alpha -> beta$,
    ),
  )
]

#slide(title: [A Derivation Example of $lambdar$])[

  - A type derivation tree (a logic view):

  #prooftree(
    p-abst(
      p-abst(
        p-appl(
          p-var(
            $faded(y :) alpha -> beta in {faded(y :) alpha -> beta, faded(z :) alpha}$,
            $faded(y :) alpha -> beta, faded(z :) alpha tack faded(y :) alpha -> beta$,
          ),
          p-var(
            $faded(z :) alpha in {faded(y :) alpha -> beta, faded(z :) alpha}$,
            $faded(y :) alpha -> beta, faded(z :) alpha tack faded(z :) alpha$,
          ),
          $faded(y :) alpha -> beta, faded(z :) alpha tack faded(y z :) beta$,
        ),
        $faded(y :) alpha -> beta tack faded(abstl(z : alpha, y z) :) alpha -> beta$,
      ),
      $emptyset tack faded(abstl(y : alpha -> beta, abstl(z : alpha, y z)) :) (alpha -> beta) -> alpha -> beta$,
    ),
  )
]

#slide(title: [Kinds of Problems to be Solved in Type Theory])[

  - General problems:
    $
                               question tack & "term" : question &    comment("typability") \
      "context" underbracket(tack, question) & "term" : "type"   & comment("type checking") \
                              "context" tack & question : "type" &  comment("inhabitation") \
    $

  - Useful sub-problems
    $
      "context" tack & "term" : question & comment("type assignment") \
       emptyset tack & question : "type" &     comment("provability") \
    $
]

#slide(title: [Properties of $lambdar$])[

  - Typability, type checking and inhabitation are decitable for $lambdar$.

  - Uniqueness: $Gamma tack M : sigma and Gamma tack M : tau => sigma equiv tau$

  - Preservation: $Gamma tack L : rho and L -> L' => Gamma tack L' : rho$

  - Porgress: $Gamma tack L : rho => exists L' . thin L -> L' or L "is in" beta "normal form"$

  - Strong Normalization: a _legal_ $lambdar$-term is strong nomalising.
    - strong nomalising = no infinite reduction paths
    - weak normalizing = reducible to a $beta$ normal form

  - Expressiveness: _extended polynomials_ @Mateusz2007 ($0, 1, +, *, pi_i, mono("ifzero"), compose$)
    - Self-application (i.e., $M M$) is not typable in $lambdar$ .
]

#overview
