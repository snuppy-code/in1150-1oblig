#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge
#import "@preview/pinit:0.2.2": *

#set enum(numbering: "(a)")
#set page(numbering: "1")
#set text(lang: "nb")

#align(center)[
  #text("IN1150 Obligatorisk oppgave 1", size: 2em, weight: "bold")\
  username
]

= Kapittel 1
== 1.2
#[
  #set enum(numbering: "1.")
  + $A = {a}$
  + $B = {b}$
  + $C = {2,4}$
]

= Kapittel 2
== 2.1
+ $E->S$
+ $S->E$
+ $E and not S$
+ $(not E->S) and (S->not E)$

= Kapittel 3
== 3.2
Parene som er ekvivalente er a og d, b og e, og c og f:


#grid(columns: (1fr,1fr),inset: (bottom:10%),
  box[
    *Omskrive d til å være lik a:* #linebreak()
    a er definert som: #linebreak()
    $(P -> (Q and R))$ #linebreak()
    d er definert som: #linebreak()
    $not (P and (not Q or not R))$ #linebreak()
    Videre kan vi gjøre følgende steg: #linebreak()
    $not (P and not (Q and R))$ #linebreak()
    $(not P or not not (Q and R))$ #linebreak()
    $(not P or (Q and R))$ #linebreak()
    $(P -> (Q and R))$ #linebreak()
  ],
  box[
    *Omskrive b til å være lik e:* #linebreak()
    e er definert som: #linebreak()
    $((P and Q) -> R)$ #linebreak()
    b er definert som: #linebreak()
    $((not P or not Q) or R)$ #linebreak()
    Videre kan vi gjøre følgende steg: #linebreak()
    $(not (P and Q) or R)$ #linebreak()
    $((P and Q) -> R)$ #linebreak()
  ],
  box[
    *Omskrive f til å være lik c:* #linebreak()
    c er definert som: #linebreak()
    $(P or (Q -> R)))$ #linebreak()
    f er definert som: #linebreak()
    $(not P -> (not Q or R))$ #linebreak()
    Videre kan vi gjøre følgende steg: #linebreak()
    $(not P -> (Q -> R))$ #linebreak()
    $(not not P or (Q -> R))$ #linebreak()
    $(P or (Q -> R))$ #linebreak()
  ]
)

Slik kan det altså gjøres med syntaktiske omskrivinger, men det kan også vises med en sannhetsverditabell: (se neste side)

#pagebreak()

#{
  show math.equation: set text(size: 8.3pt)
  set text(size: 9pt) 
  set table(
    fill: (x, y) => {
      if (x==16 or x==35) and y>0 { rgb("EAF2F5") } // blue
      if (x==4 or x==20) and y>0 { rgb("#eff5ea") } // green
      if (x==13 or x==31) and y>0 { rgb("#f5eaea") } // orangered
    },
  )

  table(
    columns: 40,
    inset: (x: 1.7pt, y: 3pt),
    stroke: none,
    align: (center + horizon),
    [],[],[],
    table.cell(colspan: 5,[a],inset: (bottom: 46%)),
    table.cell(colspan: 7,[b],inset: (bottom: 46%)),
    table.cell(colspan: 5,[c],inset: (bottom: 46%)),
    table.cell(colspan: 8,[d],inset: (bottom: 46%)),
    table.cell(colspan: 5,[e],inset: (bottom: 46%)),
    table.cell(colspan: 7,[f],inset: (bottom: 46%)),
    [$P$], [$Q$], [$R$],
    table.vline(start: 1, stroke: 0.45pt),
    [$(P$], [$->$], [$(Q$], [$and$], [$R))$],
    table.vline(start: 1, stroke: 0.45pt),
    [$((not$], [$P$], [$or$], [$not$], [$Q)$], [$or$], [$R)$],
    table.vline(start: 1, stroke: 0.45pt),
    [$(P$], [$or$], [$(Q$], [$->$], [$R))$],
    table.vline(start: 1, stroke: 0.45pt),
    [$not$], [$(P$], [$and$], [$(not$], [$Q$], [$or$], [$not$], [$R))$],
    table.vline(start: 1, stroke: 0.45pt),
    [$((P$], [$and$], [$Q)$], [$->$], [$R)$],
    table.vline(start: 1, stroke: 0.45pt), 
    [$(not$], [$P$], [$->$], [$(not$], [$Q$], [$or$], [$R))$],
    table.hline(),
    [0], [0], [0], [0], [1], [0], [0], [0], [1], [0], [1], [1], [0], [1], [0], [0], [1], [0], [1], [0], [1], [0], [0], [1], [0], [1], [1], [0], [0], [0], [0], [1], [0], [1], [0], [1], [1], [0], [1], [0],
    [0], [0], [1], [0], [1], [0], [0], [1], [1], [0], [1], [1], [0], [1], [1], [0], [1], [0], [1], [1], [1], [0], [0], [1], [0], [1], [0], [1], [0], [0], [0], [1], [1], [1], [0], [1], [1], [0], [1], [1],
    [0], [1], [0], [0], [1], [1], [0], [0], [1], [0], [1], [0], [1], [1], [0], [0], [0], [1], [0], [0], [1], [0], [0], [0], [1], [1], [1], [0], [0], [0], [1], [1], [0], [1], [0], [0], [0], [1], [0], [0],
    [0], [1], [1], [0], [1], [1], [1], [1], [1], [0], [1], [0], [1], [1], [1], [0], [1], [1], [1], [1], [1], [0], [0], [0], [1], [0], [0], [1], [0], [0], [1], [1], [1], [1], [0], [1], [0], [1], [1], [1],
    [1], [0], [0], [1], [0], [0], [0], [0], [0], [1], [1], [1], [0], [1], [0], [1], [1], [0], [1], [0], [0], [1], [1], [1], [0], [1], [1], [0], [1], [0], [0], [1], [0], [0], [1], [1], [1], [0], [1], [0],
    [1], [0], [1], [1], [0], [0], [0], [1], [0], [1], [1], [1], [0], [1], [1], [1], [1], [0], [1], [1], [0], [1], [1], [1], [0], [1], [0], [1], [1], [0], [0], [1], [1], [0], [1], [1], [1], [0], [1], [1],
    [1], [1], [0], [1], [0], [1], [0], [0], [0], [1], [0], [0], [1], [0], [0], [1], [1], [1], [0], [0], [0], [1], [1], [0], [1], [1], [1], [0], [1], [1], [1], [0], [0], [0], [1], [1], [0], [1], [0], [0],
    [1], [1], [1], [1], [1#pin(1)], [1], [1], [1], [0], [1], [0], [0], [1], [1#pin(2)], [1], [1], [1#pin(3)], [1], [1], [1], [#pin(4)1], [1], [0], [0], [1], [0], [0], [1], [1], [1], [1], [#pin(5)1], [1], [0], [1], [#pin(6)1], [0], [1], [1], [1],
  )
}

#pinit-fletcher-edge(fletcher,1,end:4,bend:-20deg,(1,0),stroke: rgb("#cbe1b7")+1pt)
#pinit-fletcher-edge(fletcher,2,end:5,bend:-20deg,(1,0),stroke: rgb("#e9c9ba")+1pt)
#pinit-fletcher-edge(fletcher,3,end:6,bend:-20deg,(1,0),stroke: rgb("#c2dbe4")+1pt)

For hver formel har jeg fargelagt kolonnen som viser verdien til hovedoperatøren i formelen, og jeg har koblet parenes sammen ved deres hovedoperatører med linje og delt farge. På figuren kan vi se at de orginale versjonene av parene med formler har samme verdi i alle valueringer.

= Kapittel 4
== 4.3
(a)
#{
  // todo: make this highlight the notable number cells in the right colors, add it back
  // set table(
  //   fill: (x, y) => {
  //     if (x==4 or x==7 or x==10 or (x==12 and y==8)) and (y==4 or y==8) { rgb("EAF2F5") } else if x==12 and y==4 {
  //       rgb("#f5eaea")
  //     } // blue
  //     // if (x==7) { rgb("#eff5ea") } // green
  //     // if (x==13) { rgb("#f5eaea") } // orangered
  //   },
  // )
  table(
    columns: 13,
    stroke: none,
    align: center,
    [$A$], [$B$], [$C$],
    table.vline(stroke: 0.6pt),
    [$(A$], [$or$], [$B)$],
    table.vline(stroke: 0.45pt),
    [$(A$], [$->$], [$C)$],
    table.vline(stroke: 0.45pt),
    [$(C$], [$and$], [$B)$],
    table.vline(stroke: 0.6pt),
    [$A$],
    table.hline(),
    [0], [0], [0], [0], [0], [0], [0], [1], [0], [0], [0], [0], [0],
    [0], [0], [1], [0], [0], [0], [0], [1], [1], [1], [0], [0], [0],
    [0], [1], [0], [0], [1#pin(10)], [1], [0], [#pin(11)1], [0], [0], [#pin(12)0], [1], [0],
    [0], [1], [1], [0], [1#pin(13)], [1], [0], [#pin(14)1], [1], [1], [#pin(15)1], [1], [#pin(16)0],
    [1], [0], [0], [1], [1#pin(17)], [0], [1], [#pin(18)0], [0], [0], [0], [0], [1],
    [1], [0], [1], [1], [1#pin(19)], [0], [1], [#pin(20)1], [1], [1], [#pin(21)0], [0], [1],
    [1], [1], [0], [1], [1#pin(22)], [1], [1], [#pin(23)0], [0], [0], [0], [1], [1],
    [1], [1], [1], [1], [1#pin(24)], [1], [1], [#pin(25)1], [1], [1], [#pin(26)1], [1], [#pin(27)1],
  )
}

#pinit-fletcher-edge(fletcher,10,end:11,bend:-20deg,(1,0),stroke: rgb("#cbe1b7")+1pt)

Dette er ikke et gyldig argument fordi $A$ er ikke sann i alle valuasjoner der dens premisser er sann.
#linebreak()
(b)
#{
  set table(
    fill: (x, y) => {
      if (x==4 or x==7 or x==10) and (y==8) or (x==4 and y==6) { rgb("EAF2F5") } else if x==7 and y==6 {
        rgb("#f5eaea")
      } // blue
      // if (x==7) { rgb("#eff5ea") } // green
      // if (x==13) { rgb("#f5eaea") } // orangered
    },
  )
  table(
    columns: 12,
    stroke: none,
    align: center,
    [$A$], [$B$], [$C$],
    table.vline(stroke: 0.6pt),
    [$(A$], [$and$], [$C)$],
    table.vline(stroke: 0.45pt),
    [$(C$], [$->$], [$B)$],
    table.vline(stroke: 0.45pt),
    [$(A$], [$and$], [$B)$],
    table.hline(),
    [0], [0], [0], [0], [0], [0], [0], [1], [0], [0], [0], [0],
    [0], [0], [1], [0], [0], [1], [1], [0], [0], [0], [0], [1],
    [0], [1], [0], [0], [0], [0], [0], [1], [1], [0], [0], [0],
    [0], [1], [1], [0], [0], [1], [1], [1], [1], [0], [1], [1],
    [1], [0], [0], [1], [0], [0], [0], [1], [0], [1], [0], [0],
    [1], [0], [1], [1], [1#pin(30)], [1], [1], [#pin(31)0], [0], [1], [1], [1],
    [1], [1], [0], [1], [0], [0], [0], [1], [1], [1], [0], [0],
    [1], [1], [1], [1], [1#pin(32)], [1], [1], [#pin(33)1], [1], [1], [#pin(34)1], [1],
  )
}

#pinit-fletcher-edge(fletcher,30,end:31,bend:-20deg,(1,0),stroke: rgb("#cbe1b7")+1pt)

Dette er et gyldig argument fordi i alle valuasjoner der alle premissene samtidig er gyldig, er konklusjonen gyldig.

= Kapittel 5
== 5.4

= Kapittel 6
== 6.3
+
+
+
+

= Kapittel 7
== 7.1
+
+
+
+

== 7.4
+
+
+
+

= Kapittel 8
== 8.2
+
+
+

= Kapittel 9
== 9.1
+
+

= Kapittel 10
== 10.3

== 10.4

= Kapittel 11
== 11.2
+
+

== 11.3
+
+

= Kapittel 12
== 12.3
+
+
== 12.4
+
+