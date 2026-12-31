#import "@preview/curryst:0.6.0": prooftree, rule, rule-set

#let defeq = math.attach(math.stretch(symbol("=")), t: "def")
#let comment(txt) = $quad triangle.stroked.small.r #txt$.body
#let iff = "iff."
#let power(S) = $cal(P)(#S)$.body
#let where = "where"

// lambda abstraction
#let abstl(x, M) = $lambda #x . thin #M$.body
// pi abstraction
#let abstp(x, M) = $Pi #x . thin #M$.body

#let mathsc(body) = text(font: "New Computer Modern", smallcaps(body))
#let rule-name = mathsc
#let rule-label(body) = text(style: "italic", body)
#let p-temp(label) = rule.with(label: rule-label(label))

#let FV = math.sans("FV")

// keywords & built-in functions
#let kw = math.mono

#let kerror = kw("Error")

#let kdom = kw("dom")

#let kbool = kw("Bool")
#let ktrue = kw("True")
#let kfalse = kw("False")
#let knot = kw("not")
#let kand = kw("and")
#let kor = kw("or")
#let kif = kw("if")
#let kthen = kw("then")
#let kelse = kw("else")

#let knat = kw("Nat")
#let kzero = kw("Zero")
#let ksucc = kw("Succ")
#let kone = kw("one")
#let kfor = kw("for")
#let kdo = kw("do")
#let kon = kw("on")
#let kiszero = kw("iszero")
#let kadd = kw("add")
#let kmul = kw("mul")
#let kpow = kw("pow")
#let kpred = kw("pred")
#let ksub = kw("sub")
#let kle = kw("le")
#let keq = kw("eq")

#let kfst = kw("fst")
#let ksnd = kw("snd")

#let keither = kw("Either")
#let kleft = kw("Left")
#let kright = kw("Right")
#let kmatch = kw("match")
#let kwith = kw("with")

#let klist = kw("List")
#let knil = kw("Nil")
#let kcons = kw("Cons")
#let kisnil = kw("isnil")
#let kfoldr = kw("foldr")
#let khead = kw("head")
#let ktail = kw("tail")
#let kappend = kw("append")

#let ktree = kw("Tree")
#let kempty = kw("Empty")
#let knode = kw("Node")
#let kroot = kw("root")
#let klb = kw("lb")
#let krb = kw("rb")

// notations
#let pair(fst, snd) = $lr(chevron.l #fst, #snd chevron.r)$.body
#let tuple(..args) = {
  let items = args.pos().join($,$.body)
  $lr(chevron.l #items chevron.r)$.body
}
