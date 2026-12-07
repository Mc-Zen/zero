#import "/src/zero.typ": ztable, format-table, zi, set-num, nonum, num
#set page(width: auto, height: auto, margin: .5em)

#set table(stroke: none)

// Quantities are aligned like plain numerals
#ztable(
  columns: 2,
  format: (auto, auto),
  zi.m[1.2], zi.kg("1.2+-0.1"),
  zi.m[12.34], zi.kg("12.34+-0.12"),
  zi.m("-0.5e3"), zi.kg("-0.5+-0.1e3"),
  [3], [3],
)

#pagebreak()

// Column formats apply, arguments of the quantity take precedence
#ztable(
  columns: 1,
  format: ((digits: 2),),
  zi.m[1.2],
  zi.m(digits: 0)[1.2],
)

#pagebreak()

// Engineering notation re-prefixes the units
#[
  #set-num(exponent: "eng")
  #ztable(
    columns: 1,
    format: (auto,),
    zi.kg[2.282e-3],
    zi.kg[12e3],
    zi.m-s[2e-3],
  )
]
#set-num(exponent: auto)

#pagebreak()

// Format rule and unformatted columns
#[
  #show table: format-table(none, auto)
  #table(
    columns: 2,
    zi.m[1.2], zi.m[1.2],
    zi.m[10.25], zi.m[10.25],
  )
]

#pagebreak()

// Units of a column are aligned, also next to plain numerals and exponents
#ztable(
  columns: 1,
  format: (auto,),
  zi.m[1.2],
  zi.km("12.34+-0.12"),
  zi.m-s[3e4],
  zi.declare("µm")([-0.5]),
  [7],
)

#pagebreak()

// Center and right aligned columns
#ztable(
  columns: 2,
  align: (center, right),
  format: (auto, auto),
  [Center], [Right],
  zi.m[1.2], zi.m[1.2],
  zi.km("12.34+-0.12"), zi.km("12.34+-0.12"),
  zi.m-s("-0.5e3"), zi.m-s("-0.5e3"),
  [3], [3],
)

#pagebreak()

// Numbers and quantities in the same column
#ztable(
  columns: 3,
  align: (left, center, right),
  format: (auto, auto, auto),
  [Left], [Center], [Right],
  num[1.2], num[1.2], num[1.2],
  zi.m("12.34+-0.12"), zi.m("12.34+-0.12"), zi.m("12.34+-0.12"),
  num("-0.5e3"), num("-0.5e3"), num("-0.5e3"),
  zi.m-s2[3], zi.m-s2[3], zi.m-s2[3],
)
