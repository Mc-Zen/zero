#import "/src/zero.typ": *
#set page(width: auto, height: auto, margin: 20pt)


#let clr = if "dark" in sys.inputs { white } else { black }
#set page(fill: white) if clr == black
#set page(fill: none) if clr != black

#set text(fill: clr)
#set text(1.2em)

#set-unit(fraction:"fraction")

#quan(cancel: (1, 0, 4, (2, 2)), "2kg s m^2/m/s")
#quan(cancel: ((0, 1), (1, 1)), "0.1m^3/s^2")