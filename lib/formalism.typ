#import "@preview/curryst:0.6.0": prooftree, rule, rule-set

#let defeq = $stretch(=)^"def"$.body
#let comment(txt) = $quad triangle.stroked.small.r #txt$.body
#let iff = "  iff.  "
#let power(S) = $sans(P)(#S)$.body
#let where = "where"

// lambda abstraction
#let abstl(x, M) = $lambda #x . thin #M$.body
#let rule-name = smallcaps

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
#let krepeat = kw("repeat")
#let kdo = kw("do")
#let kiszero = kw("iszero")
#let kadd = kw("add")
#let kmul = kw("mul")
#let kpow = kw("pow")
#let kpred = kw("pred")
#let ksub = kw("sub")
#let kle = kw("le")
#let keq = kw("eq")

#let kpair(fst, snd) = $chevron.l #fst, #snd chevron.r$.body
#let kfst = kw("fst")
#let ksnd = kw("snd")

#let kleft = kw("left")
#let kright = kw("right")
#let kmatch = kw("match")
#let kwith = kw("with")

#let knil = kw("nil")
#let kcons = kw("cons")
#let khead = kw("head")
#let ktail = kw("tail")
#let kappend = kw("append")

#let ktree = kw("tree")
#let klabel = kw("label")
#let kbranch1 = kw("branch1")
#let kbranch2 = kw("branch2")
#let kempty = kw("empty")
