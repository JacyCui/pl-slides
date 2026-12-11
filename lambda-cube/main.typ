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
  title: "Lambda Cube",
  subtitle: [A Crash Tutorial for Beginners],
  authors: [#link("https://www.cuijiacai.com/", "Jiacai Cui")],
  info: [#greeny("PASCAL") @ #purply("Nanjing University")],
)

#slide(title: "Overview")[

  #align(center)[#lambda-cube]

  - Have a mathematical taste of familiar programming constructs

  - Learn (part of) the theoretical foundation for mechanized proof
]

#include "untyped.typ"
#include "simple-type.typ"

#let bib = bibliography("references.bib")
#bibliography-slide(bib)
