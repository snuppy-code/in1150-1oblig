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
    [1], [1], [1], [1], [1], [1], [1], [1], [0], [1], [0], [0], [1], [1], [1], [1], [1], [1], [1], [1], [1], [1], [0], [0], [1], [0], [0], [1], [1], [1], [1], [1], [1], [0], [1], [1], [0], [1], [1], [1],
  )
}

For hver av de originale formelene har jeg fargelagt kolonnen som viser verdien til hovedoperatøren i formelen. Jeg har koblet parene sammen med delt farge. På figuren kan vi se at de orginale versjonene av parene med formler har samme verdi i alle valueringer.

= Kapittel 4
== 4.3
(a)
#{
  set table(
    fill: (x, y) => {
      if (x==4 or x==7 or x==10 or (x==12 and y==8)) and (y==4 or y==8) { rgb("EAF2F5") } else if x==12 and y==4 {
        rgb("#f5eaea")
      } // blue
      // if (x==7) { rgb("#eff5ea") } // green
      // if (x==13) { rgb("#f5eaea") } // orangered
    },
  )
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
    [0], [1], [0], [0], [1], [1], [0], [1], [0], [0], [0], [1], [0],
    [0], [1], [1], [0], [1], [1], [0], [1], [1], [1], [1], [1], [0],
    [1], [0], [0], [1], [1], [0], [1], [0], [0], [0], [0], [0], [1],
    [1], [0], [1], [1], [1], [0], [1], [1], [1], [1], [0], [0], [1],
    [1], [1], [0], [1], [1], [1], [1], [0], [0], [0], [0], [1], [1],
    [1], [1], [1], [1], [1], [1], [1], [1], [1], [1], [1], [1], [1],
  )
}

Jeg har fargelagt cellene der alle premissene er sanne, og tilsvarende celler i konklusjonskolonnen. På figuren kan vi se at det ikke er et gyldig argument, siden $A$ ikke er sann i alle valuasjoner der dens premisser er sann.
#linebreak()
(b)
#{
  set table(
    fill: (x, y) => {
      if (x==4 or x==7 or x==10) and (y==8) { rgb("EAF2F5") } // blue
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
    [1], [0], [1], [1], [1], [1], [1], [0], [0], [1], [1], [1],
    [1], [1], [0], [1], [0], [0], [0], [1], [1], [1], [0], [0],
    [1], [1], [1], [1], [1], [1], [1], [1], [1], [1], [1], [1],
  )
}

Dette er et gyldig argument fordi i alle valuasjoner der alle premissene samtidig er gyldig (1 valuasjon), er konklusjonen gyldig.

= Kapittel 5
== 5.4
Vi antar at $(P->(Q->P))$ ikke er en tautologi, altså at den er falsifiserbar, at det finnes en valuasjon som gjør den usann. For å finne en slik valuasjon kan vi starte med å se på hovedkonnektivet, som er en implikasjon. Implikasjoner er bare usanne når det som impliserer er sant, og det som blir implisert er usant. $P$ er det som impliserer, så $P$ må være sann. Hele $(Q->P)$ er det som impliseres, så vi må altså finne en valuasjon som gjør $(Q->P)$ usann samtidig som $P$ er sann. Med henhold til sannhetstabellen for implikasjon, er ikke dette mulig - det finnes ingen valuasjon som gjør en implikasjon usann samtidig som det som impliseres er sant. Vi har vist at antakelsen om at $(P->(Q->P))$ leder oss til en selvmotsigelse. Hvis det ikke er mulig at formelen ikke er en tautologi, må den være en.

= Kapittel 6
== 6.3
+ ${chevron 1,1 chevron.r, chevron 2,2 chevron.r, chevron 3,3 chevron.r, chevron chevron.r}$
+ ${chevron 1,1 chevron.r}$
+ $emptyset$
+ ${chevron 1,2 chevron.r, chevron 2,1 chevron.r}$

= Kapittel 7
== 7.1
+ Ikke en funksjon.
+ Funksjon, ingen av delene.
+ Injektiv funksjon.
+ Ikke en funksjon.

== 7.4
+ $((not P and not Q) and not not R)$, og $((R or not P) and (P and (P and R)))$
+ Ja. Hvis vi ser på formler rent syntaktisk, slik at f.eks. $(P and Q)$ er ulik fra $(Q and P)$, så er den eneste endringen $Z$ gjør, at den legger til et konnektiv. Det er da åpenbart at det ikke finnes en $chevron F,G chevron.r$ og $chevron H,J chevron.r$ slik at $Z(F,G)=Z(H,J)$.
+ En delmengde av $cal(U)$ som inneholder alle utsagnslogiske formler med $and$ som hovedkonnektiv.
+ Nei. Bevis ved moteksempel + it's obvious: Vi kan ikke få den utsagnslogiske formelen, $P$, fra noen inputs til $Z$.

= Kapittel 8
== 8.2
+ #[
  Hvis x er et element i $overline(A union B)$ må x være et element i $overline(A) inter overline(B)$.

  Vi velger en vilkårlig x og antar at den er et element i $overline(A union B)$.

  x er et medlem av komplementet av unionen av A og B

  unionen av A og B inneholder alle elementer i (inkusivt) A eller B.

  komplementet av unionen av A og B inneholder alle elementer som er unikt til universalmengden, sammenlignet med unionen av A og B; det som er i universalmengden men ikke i A og ikke i B.

  Med andre ord kan vi skrive at x er et element fra universalmengden, slik at x ikke er i A, og ikke er i B.

  Videre til den neste mengden vi lurer på om x tilhører, for å bestemme om x er et element i snittet mellom komplementet til A og komplementet til B bør vi undersøke innholdet til det snittet

  komplementet til A er det som er unikt til universalmengden, sammenlignet med A. 
  
  komplementet til B er det som er unikt til universalmengden, sammenlignet med B.

  snittet mellom disse komplementene er det som er delt mellom komplementene, altså det i universalmengden som ikke er i A, og samtidig ikke er i B.

  Mao. kan vi skrive at x er et element i universalmengden, og ikke et element i verken A eller B.

  Vi har nådd et felles uttryk for $overline(A union B)$ og $overline(A) inter overline(B)$; "Hvis x er et element fra universalmengden, slik at x ikke er i A, og ikke er i B, må x være et element i universalmengden, slik at x ikke er i A, og ikke er i B."
]
+
+ 

= Kapittel 9
== 9.1
+ $R union {chevron b,b chevron.r,chevron c,c chevron.r,chevron d,d chevron.r}$
+ ${chevron a,a chevron.r,chevron a,b chevron.r,chevron b,d chevron.r,  chevron b,a chevron.r,chevron d,b chevron.r,chevron b,b chevron.r,chevron d,d chevron.r, chevron a,d chevron.r, chevron d,a chevron.r}$

= Kapittel 10
== 10.3
Basissteg: $b(Lambda)=Lambda$

Rekursjonssteg:
#box(width: 39%)[
  #columns(2)[
    #align(center)[$b(s 1)=b(s) 0$]
    #colbreak()
    #align(center)[$b(s 1)=b(s) 0$]
  ]
]

== 10.4
Basissteg:

$W(P) = 0$, der P er en vilkårlig atomær utsagnslogisk variabel.

Rekursjonssteg:

$W(not F) = W(u)$

$W(F->G)=W(F)+W(G)$

$W(F or G)=W(F)+W(G)$

$W(F and G)=W(F)+W(G)+1$

Der $F$ og $G$, under rekursjonssteget, står for vilkårlige utsagnslogiske formler.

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