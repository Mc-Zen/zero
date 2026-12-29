#set page(width: auto, height: auto, margin: .5em)

#let th = sym.space.thin
#let unit-space = sym.space.nobreak.narrow

$2th cancel("kg")th cancel("s")th cancel("m"^2)th "m"^(-1)th cancel("s"^(-1))$ \
$(cancel("kg")th cancel("s")th cancel("m"^2)) / ("m"th cancel("s"))$ \
$4th cancel("m")th "s"^(-1)$ \
$4th"m"th cancel("s"^(-1))$ \
$4th"m"\/ cancel("s")$ \
$"s"^(cancel(3)2) / "s"^(cancel(2))$\
$"s"^(cancel(3)) / cancel("s"^(2))$\

#set super(typographic: false)

#pagebreak()
2#th;#strike[kg]#th#strike[s]#th#strike[m#super[2]]#th;m#super[#sym.minus;1]#th#strike[s#super[#sym.minus;1]]\
#strike[kg]#th#strike[s]#th#strike[m#super[2]]/(m#th;#strike[s])\
4#th;#strike[m]#th;s#super[#sym.minus;1]\
4#th;m#th;#strike[s#super[#sym.minus;1]]\
4#th;m/#strike[s]\
s#super[#strike[3]2]/s#super[#strike[2]]\
s#super[#strike[3]]/#strike[s#super[2]]\

