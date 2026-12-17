#import "/src/zero.typ": *
#set page(width: auto, height: auto, margin: .5em)

#set table(stroke: none)

// Numbers are aligned like plain numerals
#ztable(
  columns: 2,
  format: (auto, auto),
  num[1.2],
  num("1.2+-0.1"),
  num[12.34],
  num("12.34+-0.12"),
  num("-0.5e3"),
  num("-0.5+-0.1e3"),
  [3],
  [3],
)

#pagebreak()

// Column formats apply, arguments of the number take precedence
#ztable(
  columns: 1,
  format: ((digits: 2),),
  num[1.2],
  num(digits: 0)[1.2],
)

#pagebreak()

// Format rule and unformatted columns
#[
  #show table: format-table(none, auto)
  #table(
    columns: 2,
    num[1.2], num[1.2],
    num[10.25], num[10.25],
  )
]

#pagebreak()

// Prefix and suffix marked with nonum
#ztable(
  columns: 1,
  format: (auto,),
  [#num[1.1346]#nonum[ and more]],
  [#nonum[and more ]#num[1.1346]],
  num[2.5+-0.1],
)

#pagebreak()

// Center and right aligned columns
#ztable(
  columns: 2,
  align: (center, right),
  format: (auto, auto),
  [Center], [Right],
  num[1.2], num[1.2],
  num("12.34+-0.12"), num("12.34+-0.12"),
  num("-0.5e3"), num("-0.5e3"),
  [3], [3],
)
