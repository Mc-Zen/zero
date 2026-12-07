// Alt descriptions of units that are re-prefixed by engineering notation.
#import "/src/zero.typ": set-num, zi

#set page(width: auto, height: auto, margin: .5em)
#set text(lang: "en")
#set-num(exponent: "eng")

#zi.kg[2.282e-3] \
#zi.kg[2e3] \
#zi.kg[5e-9] \
#zi.kJ[2e-3] \
#zi.kJ[2e3] \
#zi.declare("µg")([2e9]) \
#zi.declare("km/s")([2e-3]) \
#zi.kg("0.001") \
#zi.declare("µg")([1e4]) \
#zi.declare("\u{3bc}g")([2e6]) \
#zi.declare("dam")([2e3]) \

// Quantities consist of equations for number, separator and unit. Only
// the unit descriptions do not start with a digit or a zero-width space.
#context {
  let unit-alts = query(math.equation)
    .map(it => it.alt)
    .filter(alt => alt != "\u{200b}" and alt.match(regex("^\d")) == none)

  assert.eq(
    unit-alts,
    (
      "grams",
      "megagrams",
      "micrograms",
      "joules",
      "megajoules",
      "kilograms",
      "meters per second",
      "gram",
      "milligrams",
      "grams",
      "kilometers",
    ),
  )
}
