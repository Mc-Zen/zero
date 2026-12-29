#import "/src/zero.typ": *
#set page(width: auto, height: auto, margin: .5em)

#ztable(
  format: (auto,),
  [#nonum[€]123.0#nonum(footnote[A special number])],
  [222.23+-2.00],
  [12],
  num[1.5],
  zi.m("2.25+-0.05"),
  nonum[non-numerical],
  nonum(num[3.75]),
  [#nonum[€]#num[4.5]#nonum(footnote[A number])],
  [#nonum[ca.]#zi.m[10.25]#nonum[\*]],
  [#num[7]#nonum[\*]],
)

// #num(prefix: $<$)[23]

#pagebreak()

#ztable(
  columns: 1,
  format: (auto,),
  [1.1346#nonum[ and more]],
  [#nonum[and more ]1.1346],
  num[2.5+-0.1],
)
