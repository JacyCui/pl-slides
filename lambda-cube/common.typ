#import "../lib/diagram.typ": *
#import "../lib/slides.typ": *
#import "../lib/formalism.typ": *

// system names
#let lambdar = $lambda_->$.body
#let lambda2 = $lambda 2$.body
#let lambdaP = $lambda P$.body
#let lambdawo = $lambda underline(omega)$.body
#let lambdaC = $lambda C$.body

#let lambda-cube = diagram(
  axes: (ltr, btt),
  // origin
  node((0, 0), $lambdar$, <lambdar>),
  // orthogonal extensions
  node((0, 4), $lambda2$, <lambda2>),
  node((4, 0), $lambdaP$, <lambdap>),
  node((1.8, 1.8), $lambdawo$, <lambdawo>),
  edge(<lambdar>, <lambda2>, "->", stroke: purple),
  edge(<lambdar>, <lambdap>, "->", stroke: purple),
  edge(<lambdar>, <lambdawo>, "->", stroke: purple, "dotted"),
  // double combined
  node((4, 4), $lambda P 2$, <lambdap2>),
  node((1.8, 5.8), $lambda omega$, <lambdao>),
  node((5.8, 1.8), $lambda P underline(omega)$, <lambdapwo>),
  edge(<lambda2>, <lambdao>, "->"),
  edge(<lambdawo>, <lambdao>, "->", "dotted"),
  edge(<lambdap>, <lambdapwo>, "->"),
  edge(<lambdawo>, <lambdapwo>, "->", "dotted"),
  edge(<lambda2>, <lambdap2>, "->"),
  edge(<lambdap>, <lambdap2>, "->"),
  // all combined
  node((5.8, 5.8), $lambda C$, <lambdac>),
  edge(<lambdao>, <lambdac>, "->"),
  edge(<lambdap2>, <lambdac>, "->"),
  edge(<lambdapwo>, <lambdac>, "->"),
)

#let overview = slide(title: [Overview])[

  #align(center, lambda-cube)

  - Explore the mathematics behind familiar programming constructs

  - Learn some of the theoretical foundations of mechanized proof @Nederpelt2014
]

// notations
#let FV = math.sans("FV")
#let betaeq = $class("binary", =)_beta$.body
#let betato = $class("binary", ->)_beta$.body
#let betatoto = $class("binary", ->>)_beta$.body
#let question = reddy(std.strong("?"))

// temporary functions
#let facc = math.sans("acc")

// typesetting helpers
#let whiteboard = rect(
  width: 100%,
  height: 1fr,
  stroke: (dash: "dashed", paint: gray),
)[
]

// rule names for context well-formedness
#let rEmpty = rule-name("Empty")
#let rType2 = rule-name("Type2")
#let rType1 = rule-name("Type1")

// rule names for typing
#let rSort = rule-name("Sort")
#let rVar = rule-name("Var")
#let rWeak = rule-name("Weak")
#let rForm = rule-name("Form")
#let rAppl = rule-name("Appl")
#let rAbst = rule-name("Abst")
#let rAppl2 = rule-name("Appl2")
#let rAbst2 = rule-name("Abst2")
#let rConv = rule-name("Conv")

// proof tree components
#let p-sort = rule.with(name: rSort)
#let p-var = rule.with(name: rVar)
#let p-weak = rule.with(name: rWeak)
#let p-form = rule.with(name: rForm)
#let p-appl = rule.with(name: rAppl)
#let p-abst = rule.with(name: rAbst)
#let p-appl2 = rule.with(name: rAppl2)
#let p-abst2 = rule.with(name: rAbst2)
#let p-conv = rule.with(name: rConv)
#let p-temp(label) = rule.with(label: label)
