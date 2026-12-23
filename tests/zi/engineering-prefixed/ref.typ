#set page(width: auto, height: auto, margin: .5em)

#let th = sym.space.thin

// Kilogram: the SI base unit already carries a prefix
$2.282th"g"$ \
$1th"kg"$ \
$1th"g"$ \
$2th"Mg"$ \
$5th"mg"$ \
$5th"µg"$ \
$150th"mg"$ \
$(2.5plus.minus 0.1)th"g"$ \

#pagebreak()

// Predeclared prefixed units
$1th"J"$ \
$2th"kJ"$ \
$2th"MJ"$ \
$2th"mJ"$ \
$2th"m"$ \
$2th"m"$ \
$5th"kHz"$ \
$3th"ms"$ \
$2.00th"m"$ \
$20th"mm"$ \

#pagebreak()

// Manually declared prefixed units
$2th"µg"$ \
$2th"ng"$ \
$1th"mg"$ \
$1th"g"$ \
$1.000th 000th"g"$ \
$1th"kg"$ \
$2th"mol"$ \

#pagebreak()

// Compound units: only the first numerator unit is re-prefixed
$2th"m"th"s"^(-1)$ \
$2th"g"th"m"^(-3)$ \
$2th"Mg"th"m"$ \

#pagebreak()

// Powers apply to the existing prefix as well
$2th"m"^2$ \
$2th"m"^2$ \
$2th"m"^3$ \

#pagebreak()

// Values beyond the valid prefixes
$20th 000th 000th"Eg"$ \
$0.2th"ag"$ \

#pagebreak()

// Units whose symbol only looks prefixed stay intact
$2th"mm"$ \
$2th"kmol"$ \
$2th"kPa"$ \
$2th"mT"$ \
$2th"mcd"$ \
$2th"kg"$ \

#pagebreak()

// Squared units are only limited by the prefix itself
$2th"Pm"^2$ \
$200th 000th 000th"Em"^2$ \

#pagebreak()

// Other spellings of prefixed units
$20th"km"$ \
$2th"g"$ \
$2th"l"$ \
$2th"mm"$ \

#pagebreak()

// Unknown units are prefixed, zero leaves the unit as written
$2th"kbit"$ \
$0th"kg"$ \

#pagebreak()

// Units that don't take prefixes keep the power of ten
$2 times 10^3th"%"$ \
$2 times 10^(-3)th"‰"$ \
$2 times 10^3"°"$ \
$2 times 10^(-3)"′"$ \
$2 times 10^(-3)"″"$ \
$2 times 10^3th"min"$ \
$2 times 10^(-3)th"h"$ \
$2 times 10^3th"d"$ \
$2 times 10^3th"au"$ \
$2 times 10^3th"ha"$ \
$2 times 10^(-3)th"dB"$ \
$2 times 10^6th"min"^2$ \
