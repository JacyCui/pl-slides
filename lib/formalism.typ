#import "@preview/curryst:0.6.0": prooftree, rule, rule-set

#let defeq = math.attach(math.stretch(symbol("=")), t: "def")
#let comment(txt) = $quad triangle.stroked.small.r #txt$.body
#let iff = "iff."
#let power(S) = $cal(P)(#S)$.body
#let where = "where"

// lambda abstraction
#let abstl(x, M) = $lambda #x . thin #M$.body
#let rule-name(body) = smallcaps
#let mathsc(body) = text(font: "New Computer Modern", smallcaps(body))

// keywords
#let kw = math.mono

#let ktrue = kw("true")
#let kfalse = kw("false")
#let knot = kw("not")
#let kand = kw("and")
#let kor = kw("or")
#let kif = kw("if")
#let kthen = kw("then")
#let kelse = kw("else")

#let kzero = kw("zero")
#let ksucc = kw("succ")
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

#let kleft = kw("left")
#let kright = kw("right")
#let kmatch = kw("match")
#let kwith = kw("with")

#let knil = kw("nil")
#let kcons = kw("cons")
#let kisnil = kw("isnil")
#let kfoldr = kw("foldr")
#let khead = kw("head")
#let ktail = kw("tail")
#let kappend = kw("append")

#let kbranch = kw("branch")
#let kroot = kw("root")
#let klb = kw("lb")
#let krb = kw("rb")
#let kempty = kw("empty")

// notations
#let pair(fst, snd) = $lr(chevron.l #fst, #snd chevron.r)$.body
#let tuple(..args) = {
  let items = args.pos().join($,$.body)
  $lr(chevron.l #items chevron.r)$.body
}
