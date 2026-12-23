#import "/src/zero.typ": *
#set page(width: auto, height: auto, margin: .5em)

#(zi.declare("kg s m^2/m/s")(2, cancel: (1, 0, 4, (2, 2)))) \
#quan(fraction: "fraction", cancel: (1, 0, 4, (2, 2)))[kg s m^2/m/s]\
#quan(cancel: (0,))[4m/s] \
#quan(cancel: (1,))[4m/s] \
#quan(fraction: "inline", cancel: (1,))[4m/s] \
#quan(fraction: "fraction", cancel: ((0, 1), (1, 1)))[s^3/s^2]\
#quan(fraction: "fraction", cancel: ((0, 2), (1, 2)))[s^3/s^2]\

#pagebreak()

#set-num(math: false)

#(zi.declare("kg s m^2/m/s")(2, cancel: (1, 0, 4, (2, 2)))) \
#quan(fraction: "fraction", cancel: (1, 0, 4, (2, 2)))[kg s m^2/m/s]\
#quan(cancel: (0,))[4m/s] \
#quan(cancel: (1,))[4m/s] \
#quan(fraction: "inline", cancel: (1,))[4m/s] \
#quan(fraction: "fraction", cancel: ((0, 1), (1, 1)))[s^3/s^2]\
#quan(fraction: "fraction", cancel: ((0, 2), (1, 2)))[s^3/s^2]\
