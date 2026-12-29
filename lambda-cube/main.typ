#import "common.typ": *

#show: typslides.with(
  ratio: "16-9",
  theme: "darky",
  font: "Libertinus Serif",
  font-size: 24pt,
  link-style: "both",
  show-progress: true,
)

#front-slide(
  title: [Lambda Cube],
  subtitle: [A Crash Tutorial for Beginners],
  authors: link("https://www.cuijiacai.com/", "Jiacai Cui"),
  info: [#greeny[PASCAL] @ #purply[Nanjing University]],
)

#overview

#include "untyped.typ"
#include "simple-type.typ"
#include "polymorphism.typ"
#include "type-constructor.typ"
#include "dependent-type.typ"
#include "construction.typ"
#include "curry-howard.typ"

#slide(title: [Further Reading])[

  - Type Theory and Formal Proof: An Introduction @Nederpelt2014

  - Introduction to the Calculus of Inductive Constructions @Paulin2015

  - Calculus of Inductive Constructions @CoqRefman811CIC
]

#let bib = bibliography("references.bib")
#bibliography-slide(bib)
