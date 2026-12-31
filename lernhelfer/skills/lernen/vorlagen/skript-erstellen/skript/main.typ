#import "lib.typ": *

#show: script.with(
  title: "Name des Fachs",
  logo: image("logo.svg", height: 5.3mm),
)

#overview()

#include "chapters/01-beispiel.typ"

#show: appendices

#include "chapters/a-herleitungen.typ"
#include "chapters/b-tabellen.typ"
