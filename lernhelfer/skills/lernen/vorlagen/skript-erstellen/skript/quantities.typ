// Name and unit of every quantity; the legends below the equations come from here.
// ([Name], [unit]), ([Name], none) for "ohne Einheit", ([Name],) for the name alone.
// Keys: "U", "U_m", "n'", "m_n∗", "ΔU", "hat(U)", "arrow(F)", "hat(U)_max".

#let quantities = (
  "U": ([Spannung], [V]),
  "I": ([Strom], [A]),
  "R": ([Widerstand], [Ω]),
  "R_m": ([Innenwiderstand des Messwerks], [Ω]),
  "R_p": ([Shunt], [Ω]),
  "I_m": ([Strom durch das Messwerk bei Vollausschlag], [A]),
  "U_m": ([Spannung am Messwerk bei Vollausschlag], [V]),
  "f": ([Frequenz], [Hz]),
  "T": ([Periodendauer], [s]),
  "t": ([Zeit], [s]),
  "hat(U)": ([Scheitelwert], [V]),
)
