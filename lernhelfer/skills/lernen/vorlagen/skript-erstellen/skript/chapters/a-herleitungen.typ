// Longer derivations; the text only hints at them and links here.
#import "../lib.typ": *
#import "../symbols.typ": *

#chapter("Herleitungen", label: <herleitungen>)

== Shunt <herl-shunt>

*Gegeben* ist das Messwerk mit $Rm$ und $I_"m"$, gesucht der Widerstand parallel dazu.

+ Durch den Shunt fließt der Strom $I - I_"m"$. An beiden Widerständen liegt dieselbe Spannung:

  $ Rm dot I_"m" = Rp dot (I - I_"m") $

+ Aufgelöst nach $Rp$ entsteht @shunt-formel. Das gilt für $I > I_"m"$.
