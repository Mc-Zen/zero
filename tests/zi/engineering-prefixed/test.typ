#set page(width: auto, height: auto, margin: .5em)
#import "/src/zero.typ": set-num, zi

#set-num(exponent: "eng")

#let ug = zi.declare("µg")

// Kilogram: the SI base unit already carries a prefix
#zi.kilogram("2.282e-3", exponent: "eng") \
#zi.kg[1] \
#zi.kg[1e-3] \
#zi.kg[2e3] \
#zi.kg[5e-6] \
#zi.kg[5e-9] \
#zi.kg[1.5e-4] \
#zi.kg("2.5+-0.1e-3") \

#pagebreak()

// Predeclared prefixed units
#zi.kJ[1e-3] \
#zi.kJ[2] \
#zi.kJ[2e3] \
#zi.kJ[2e-6] \
#zi.km[2e-3] \
#zi.mm[2e3] \
#zi.MHz[5e-3] \
#zi.µs[3e3] \
#zi.cm[200] \
#zi.cm[2] \

#pagebreak()

// Manually declared prefixed units
#ug[2] \
#ug[2e-3] \
#ug[1e3] \
#ug[1e6] \
#ug[1000000] \
#ug[1e9] \
#zi.declare("mmol")([2e3]) \

#pagebreak()

// Compound units: only the first numerator unit is re-prefixed
#zi.declare("km/s")([2e-3]) \
#zi.kg-m3[2e-3] \
#zi.declare("kg m")([2e3]) \

#pagebreak()

// Powers apply to the existing prefix as well
#zi.declare("km^2")([2e-6]) \
#zi.declare("mm^2")([2e6]) \
#zi.declare("mm^3")([2e9]) \

#pagebreak()

// Values beyond the valid prefixes
#zi.kg[2e22] \
#zi.kg[2e-22] \

#pagebreak()

// Units whose symbol only looks prefixed stay intact
#zi.m[2e-3] \
#zi.mol[2e3] \
#zi.Pa[2e3] \
#zi.T[2e-3] \
#zi.cd[2e-3] \
#zi.gram[2e3] \

#pagebreak()

// Squared units are only limited by the prefix itself
#zi.m2[2e30] \
#zi.m2[2e44] \

#pagebreak()

// Other spellings of prefixed units
#zi.declare("dam")([2e3]) \
#zi.declare("\u{3bc}g")([2e6]) \
#zi.declare("ml")([2e3]) \
#zi.declare(sym.mu + "m")([2e3]) \

#pagebreak()

// Unknown units are prefixed, zero leaves the unit as written
#zi.declare("bit", alt: "bit")([2e3]) \
#zi.kg[0] \

#pagebreak()

// Units that don't take prefixes keep the power of ten
#zi.percent[2e3] \
#zi.promille[2e-3] \
#zi.degree[2e3] \
#zi.arcminute[2e-3] \
#zi.arcsecond[2e-3] \
#zi.minute[2e3] \
#zi.hour[2e-3] \
#zi.day[2e3] \
#zi.astronomicalunit[2e3] \
#zi.hectare[2e3] \
#zi.decibel[2e-3] \
#zi.declare("min^2")([2e6]) \
