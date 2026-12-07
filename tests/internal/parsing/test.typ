#import "/src/parsing.typ": *


#assert.eq(content-to-string([123]), "123")
#assert.eq(content-to-string([123 231.]), "123 231.")
#assert.eq(content-to-string([123] + [34]), "12334")
#assert.eq(content-to-string([a $a$]), none)




#assert.eq(content-to-string-table[], none)
#assert.eq(content-to-string-table[alpha ], none)
#assert.eq(content-to-string-table[#nonum[€]12], ("12", [€], none))
#assert.eq(content-to-string-table[#nonum[€]12.43#nonum[#footnote[1]]], (
  "12.43",
  [€],
  footnote[1],
))




#assert.eq(to-normalized-numeral[], none)
#assert.eq(to-normalized-numeral("123"), "123")
#assert.eq(to-normalized-numeral("-2.0"), "-2.0")
#assert.eq(to-normalized-numeral("−" + "2,0"), "-2.0")
#assert.eq(to-normalized-numeral[2], "2")
#assert.eq(to-normalized-numeral[-2.1], "-2.1")
#assert.eq(to-normalized-numeral[-2.], "-2.")
#assert.eq(to-normalized-numeral[2.], "2.")
#assert.eq(to-normalized-numeral[-.1], "-.1")
#assert.eq(to-normalized-numeral(100), "100")
#assert.eq(to-normalized-numeral(-101.24), "-101.24")

// unparsable inputs
#assert.eq(to-normalized-numeral[], none)
#assert.eq(to-normalized-numeral[$a + b$], none)
#assert.eq(to-normalized-numeral-table[2 ], none)
#assert.eq(to-normalized-numeral-table[ 2], none)
#assert.eq(to-normalized-numeral-table[ 2343.23 ], none)
#assert.eq(str(sym.plus), "+")


#assert.eq(to-normalized-numeral([#""]), none)
#assert.eq(to-normalized-numeral-table([#""]), none)




#assert.eq(decompose-unsigned-float-numeral("23.2"), ("23", "2"))
#assert.eq(decompose-unsigned-float-numeral("23."), ("23", ""))
#assert.eq(decompose-unsigned-float-numeral("23"), ("23", ""))
#assert.eq(decompose-unsigned-float-numeral(".34"), ("", "34"))



#assert.eq(decompose-signed-float-numeral("23.2"), ("+", "23", "2"))
#assert.eq(decompose-signed-float-numeral("+23."), ("+", "23", ""))
#assert.eq(decompose-signed-float-numeral("-23"), ("-", "23", ""))
#assert.eq(decompose-signed-float-numeral("-.34"), ("-", "", "34"))
#assert.eq(decompose-signed-float-numeral(sym.plus + ".34"), ("+", "", "34"))






#assert.eq(
  parse-normalized-compound-numeral("-10e3"),
  (sign: "-", int: "10", frac: "", pm: none, e: "3"),
)
#assert.eq(
  parse-normalized-compound-numeral("+2.4+-0.1"),
  (sign: "+", int: "2", frac: "4", pm: ("0", "1"), e: none),
)
#assert.eq(
  parse-normalized-compound-numeral("+.4+0.1-0.2e-10"),
  (sign: "+", int: "0", frac: "4", pm: (("0", "1"), ("0", "2")), e: "-10"),
)
#assert.eq(
  parse-normalized-compound-numeral(".4(2)"),
  (sign: "+", int: "0", frac: "4", pm: ("0", "2"), e: none),
)
#assert.eq(
  parse-normalized-compound-numeral(".4333(2)"),
  (sign: "+", int: "0", frac: "4333", pm: ("0", "0002"), e: none),
)
#assert.eq(
  parse-normalized-compound-numeral(".4333(200)"),
  (sign: "+", int: "0", frac: "4333", pm: ("0", "0200"), e: none),
)
#assert.eq(
  parse-normalized-compound-numeral(".43(200)"),
  (sign: "+", int: "0", frac: "43", pm: ("2", "00"), e: none),
)
#assert.eq(
  parse-normalized-compound-numeral("2(2)"),
  (sign: "+", int: "2", frac: "", pm: ("2", ""), e: none),
)
#assert.eq(
  parse-normalized-compound-numeral("2.3(2.9)"),
  (sign: "+", int: "2", frac: "3", pm: ("0", "29"), e: none),
)


// Table cells
#assert.eq(to-normalized-numeral-table("2,5"), ("2.5", none, none))
#assert.eq(to-normalized-numeral-table(12), ("12", none, none))
#assert.eq(
  to-normalized-numeral-table[#highlight[€]−12#highlight[\*]],
  ("-12", [€], [\*]),
)
#assert.eq(to-normalized-numeral-table[Angle], none)

// Numbers and quantities return their metadata
#import "/src/zero.typ": num, zi, nonum
#let (data, prefix, suffix) = to-normalized-numeral-table(num(digits: 2)[1.5])
#assert.eq((data.raw, data.args.named(), prefix, suffix), ([1.5], (digits: 2), none, none))
#assert("unit" not in data)

#let (data, prefix, suffix) = to-normalized-numeral-table(zi.m-s[3e4])
#assert.eq(data.raw, [3e4])
#assert.eq(data.unit, (numerator: (("m", "1"),), denominator: (("s", "1"),)))

// Prefix and suffix around numbers and quantities
#let (data, prefix, suffix) = to-normalized-numeral-table[#nonum[€]#num[1.5]#nonum[\*]]
#assert.eq((data.raw, prefix, suffix), ([1.5], [€], [\*]))
#let (data, prefix, suffix) = to-normalized-numeral-table[#zi.m[2]#nonum[\*]]
#assert.eq((data.raw, prefix, suffix), ([2], none, [\*]))

// A unit without a value has no `raw`
#let (data, ..) = to-normalized-numeral-table(zi.m())
#assert.eq(data.unit, (numerator: (("m", "1"),), denominator: ()))
#assert("raw" not in data)
