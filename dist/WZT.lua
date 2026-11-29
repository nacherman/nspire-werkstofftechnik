platform.apiLevel = '2.0'
-- generiert von build.py
TOPICS = {
{key="zug",name="Zug & Spannungs-Dehnungs-Diagr.",theory="# Zugversuch\n- Genormter Probestab (L0, d0) wird mit stetig steigender Zugkraft F bis zum Bruch belastet; F und ΔL werden laufend gemessen.\n- Ablauf: 1 Vermessen (L0, d0) 2 Einspannen 3 Belasten bis Bruch 4 Messen F, ΔL 5 Auswerten σ, ε -> Diagramm.\n- Spannung statt Kraft: Kraft hängt von der Geometrie ab. σ=F/S0 und ε=ΔL/L0 machen das Diagramm geometrieunabhängig (beschreibt den Werkstoff).\n- Ermittelt: Festigkeit, Plastizität, Sprödigkeit; Kennwerte Re, Rm, ε, Bruchdehnung A.\n# Diagramm (σ in N/mm² über ε in %)\n- P Proportionalitätsgrenze: bis hier linear-elastisch, Hooke, federt vollständig zurück.\n- E Elastizitätsgrenze: P..E nichtlinear-elastisch, noch reversibel (bleibende Dehnung max. 0,01 %).\n- S Streckgrenze Re: Werkstoff fliesst, bleibende (plastische) Verformung (min. 0,2 %).\n- B Zugfestigkeit Rm = Bruchgrenze = max. Spannung, danach Einschnürung.\n- Z Zerreissgrenze: Probe reisst.\n- Ohne ausgeprägte Streckgrenze: Ersatz Rp0,2 (0,2 % bleibende Dehnung, Parallele zur Hooke-Geraden).\n- Stahl S235 (St37): Re=240 N/mm², Rm≈370 N/mm², A≈25 %.\n- Ruhende Belastung: σzul ≈ 0,6·Re (dynamisch tiefer). 1 N/mm² = 1 MPa.\n# MC-Antworten\n- Linear-elastisch = σ proportional ε, federt zurück.\n- Max. Zugspannung = Zugfestigkeit Rm.\n- σzul ≈ 0,6·Re.\n# Einteilung und Eigenschaften der Werkstoffe\n- Metalle: Eisenmetalle (Stahl, Gusseisen, Eisenlegierungen) / Nichteisenmetalle: Schwermetalle (Cu, Pb, Zn, Sn; Leg.: Messing, Bronze, Lote, Magnete, Widerstände) und Leichtmetalle (Al, Mg, Li, Na; Leg.: Aldrey, Anticorodal). Grenze Dichte ca. 3..5 kg/dm³ (Ba 3,59, Ti 4,54, Y 4,75).\n- Nichtmetalle: Naturwerkstoffe (Granit, Asbest, Holz) / künstliche (Kunststoffe, Glas, Keramik).\n- Halbleiter: Si, Ge, As, Sb, B. Konstruktionswerkstoffe: Gehäuse, Träger, Rahmen, Verbindungselemente. Verbundstoffe: teilchen-, schicht-, faserverstärkt.\n- Eigenschaften: physikalisch (Dichte, Härte, Festigkeit, Schmelz-/Siedepunkt, Wärmeverhalten, Zähigkeit, Sprödigkeit, hygroskopisch, Farbe), technologisch (formbar, fügbar, veränderbar), chemisch (Korrosionsbeständigkeit, Redox, Brennbarkeit, Spannungsreihe, Giftigkeit), elektrisch (Leitfähigkeit, Durchschlagfestigkeit, Dielektrikum, Temperaturabh., magnetisch).\n- Festigkeit = innerer Widerstand der Werkstoffmoleküle gegen Verschiebung durch äussere Kräfte.\n- Beanspruchungsarten: Zug (Freileitung, Schraube), Druck (Mastfundament, Lager), Knickung (lange Stäbe), Biegung (Wellen, Träger), Abscherung (Nieten, Bolzen), Verdrehung/Torsion (Bohrer, Drehstab).\n- Biegung: aussen Zug, innen Druck, Mitte neutral. Gegen Biegung/Knickung: L-, T-, U-, H-Profile.\n- Lastfälle: I statisch ruhend (F konstant), II dynamisch schwellend (F zwischen 0 und Fmax), III dynamisch wechselnd (F wechselt zwischen +F Zug und -F Druck). Kerbwirkung, Zeit, Temperatur beeinflussen.\n- Kerbwirkung: Spannungsüberhöhung an Querschnittsänderungen (Kerbe, Bohrung, Absatz, Gewinde, Riss) - dort beginnt der Bruch, Festigkeit sinkt v.a. bei dynamischer Last.\n- Kerbwirkung gewollt = Sollbruchstelle: Perforation/Abreisskante an Verpackungen, Schokoladentafel, Glas ritzen und brechen, Leiterplatten-Nutzen mit Ritzung (V-Score), Abreissschrauben.\n- Dichte ρ = m/V (g/cm³ = kg/dm³).\n",vars={
{key="F",sym="F",name="Zugkraft",units={{"N",1.0},{"kN",1000.0},{"MN",1000000.0}},du=1,default=nil,presets={}},
{key="S0",sym="S0",name="Ausgangsquerschnitt",units={{"mm²",1.0},{"cm²",100.0},{"m²",1000000.0}},du=1,default=nil,presets={}},
{key="d0",sym="d0",name="Ausgangsdurchmesser",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="b",sym="b",name="Breite (Rechteck)",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="h",sym="h",name="Höhe/Dicke (Rechteck)",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="sig",sym="σ",name="Zugspannung",units={{"N/mm²",1.0},{"MPa",1.0},{"kN/mm²",1000.0},{"Pa",1e-06},{"GPa",1000.0}},du=1,default=nil,presets={}},
{key="eps",sym="ε",name="Dehnung",units={{"1",1.0},{"%",0.01}},du=2,default=nil,presets={}},
{key="dL",sym="ΔL",name="Längenänderung",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="L0",sym="L0",name="Anfangsmesslänge",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="L",sym="L",name="Länge unter Last / nachher",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="Re",sym="Re",name="Streckgrenze",units={{"N/mm²",1.0},{"MPa",1.0},{"kN/mm²",1000.0},{"Pa",1e-06},{"GPa",1000.0}},du=1,default=nil,presets={}},
{key="Fe",sym="Fe",name="Kraft an der Streckgrenze",units={{"N",1.0},{"kN",1000.0},{"MN",1000000.0}},du=1,default=nil,presets={}},
{key="Rm",sym="Rm",name="Zugfestigkeit",units={{"N/mm²",1.0},{"MPa",1.0},{"kN/mm²",1000.0},{"Pa",1e-06},{"GPa",1000.0}},du=1,default=nil,presets={}},
{key="Fm",sym="Fm",name="Höchstkraft (Bruch)",units={{"N",1.0},{"kN",1000.0},{"MN",1000000.0}},du=1,default=nil,presets={}},
{key="szul",sym="σzul",name="zulässige Spannung (ruhend)",units={{"N/mm²",1.0},{"MPa",1.0},{"kN/mm²",1000.0},{"Pa",1e-06},{"GPa",1000.0}},du=1,default=nil,presets={}},
{key="Fzul",sym="Fzul",name="zulässige Kraft",units={{"N",1.0},{"kN",1000.0},{"MN",1000000.0}},du=1,default=nil,presets={}},
},formulas={
{name="Zugspannung",main="sig",kw="zug spannung sigma kraft",vars={"sig","F","S0"},rhs=function(v) return v.F/v.S0 end,sols={sig={t="{F}/{S0}",f=function(v) return v.F/v.S0 end},F={t="{sig}*{S0}",f=function(v) return v.sig*v.S0 end},S0={t="{F}/{sig}",f=function(v) return v.F/v.sig end}}},
{name="Querschnitt rund",main="S0",kw="kreis flaeche durchmesser",vars={"S0","d0"},rhs=function(v) return math.pi*v.d0^2/4 end,sols={S0={t="pi*{d0}^2/4",f=function(v) return math.pi*v.d0^2/4 end},d0={t="sqrt(4*{S0}/pi)",f=function(v) return math.sqrt(4*v.S0/math.pi) end}}},
{name="Querschnitt Rechteck",main="S0",kw="rechteck flachstahl",vars={"S0","b","h"},rhs=function(v) return v.b*v.h end,sols={S0={t="{b}*{h}",f=function(v) return v.b*v.h end},b={t="{S0}/{h}",f=function(v) return v.S0/v.h end},h={t="{S0}/{b}",f=function(v) return v.S0/v.b end}}},
{name="Dehnung",main="eps",kw="dehnung epsilon",vars={"eps","dL","L0"},rhs=function(v) return v.dL/v.L0 end,sols={eps={t="{dL}/{L0}",f=function(v) return v.dL/v.L0 end},dL={t="{eps}*{L0}",f=function(v) return v.eps*v.L0 end},L0={t="{dL}/{eps}",f=function(v) return v.dL/v.eps end}}},
{name="Längenänderung",main="dL",kw="laenge verlaengerung",vars={"dL","L","L0"},rhs=function(v) return v.L-v.L0 end,sols={dL={t="{L}-{L0}",f=function(v) return v.L-v.L0 end},L={t="{L0}+{dL}",f=function(v) return v.L0+v.dL end},L0={t="{L}-{dL}",f=function(v) return v.L-v.dL end}}},
{name="Zulässige Spannung",main="szul",kw="zulaessig sicherheit streckgrenze",vars={"szul","Re"},rhs=function(v) return 0.6*v.Re end,sols={szul={t="0.6*{Re}",f=function(v) return 0.6*v.Re end},Re={t="{szul}/0.6",f=function(v) return v.szul/0.6 end}}},
{name="Zulässige Kraft",main="Fzul",kw="zulaessig kraft",vars={"Fzul","szul","S0"},rhs=function(v) return v.szul*v.S0 end,sols={Fzul={t="{szul}*{S0}",f=function(v) return v.szul*v.S0 end},szul={t="{Fzul}/{S0}",f=function(v) return v.Fzul/v.S0 end},S0={t="{Fzul}/{szul}",f=function(v) return v.Fzul/v.szul end}}},
{name="Streckgrenze aus Kraft",main="Re",kw="streckgrenze re",vars={"Re","Fe","S0"},rhs=function(v) return v.Fe/v.S0 end,sols={Re={t="{Fe}/{S0}",f=function(v) return v.Fe/v.S0 end},Fe={t="{Re}*{S0}",f=function(v) return v.Re*v.S0 end},S0={t="{Fe}/{Re}",f=function(v) return v.Fe/v.Re end}}},
{name="Zugfestigkeit aus Höchstkraft",main="Rm",kw="zugfestigkeit rm bruch",vars={"Rm","Fm","S0"},rhs=function(v) return v.Fm/v.S0 end,sols={Rm={t="{Fm}/{S0}",f=function(v) return v.Fm/v.S0 end},Fm={t="{Rm}*{S0}",f=function(v) return v.Rm*v.S0 end},S0={t="{Fm}/{Rm}",f=function(v) return v.Fm/v.Rm end}}},
},examples={
{name="Aufg.4: S0 bei d0=10 mm",target="S0",tu=0,vals={{"d0",10.0,1}}},
{name="Aufg.5: σ bei F=12500 N, S0=50",target="sig",tu=0,vals={{"F",12500.0,1},{"S0",50.0,1}}},
{name="Aufg.6: σzul bei Re=240",target="szul",tu=0,vals={{"Re",240.0,1}}},
{name="Beispiel: σ bei 3000 N, A=1 cm²",target="sig",tu=0,vals={{"F",3000.0,1},{"S0",1.0,2}}},
{name="Rückw.: F für σ=250, d0=10",target="F",tu=0,vals={{"sig",250.0,1},{"d0",10.0,1}}},
{name="Rückw.: d0 für F=20kN, σzul=144",target="d0",tu=0,vals={{"F",20.0,2},{"sig",144.0,1}}},
{name="σz bei d=8 mm, F=8 kN",target="sig",tu=0,vals={{"d0",8.0,1},{"F",8.0,2}}},
}},
{key="hooke",name="Hooke: σ = E·ε (Stab/Draht)",theory="# Hookesches Gesetz (Robert Hooke 1635-1703)\n- Gilt unterhalb der Proportionalitätsgrenze P: Spannung proportional Dehnung, σ = E·ε.\n- Steigung der Hookeschen Geraden im σ-ε-Diagramm = Elastizitätsmodul E.\n- E = Elastizitätsmodul, Werkstoffkonstante in N/mm²: Stahl 210000 = 2,1·10^5, GG 1,2·10^5, Cu 1,3·10^5.\n- ε = Δl/l0 (bzw. Δh/h), meist in %. Δl = σ·l0/E = F·l0/(E·A).\n- Bei Federn ersetzt die Federkonstante D den E-Modul: F = D·s.\n",vars={
{key="sig",sym="σ",name="Spannung",units={{"N/mm²",1.0},{"MPa",1.0},{"kN/mm²",1000.0},{"Pa",1e-06},{"GPa",1000.0}},du=1,default=nil,presets={}},
{key="E",sym="E",name="Elastizitätsmodul",units={{"N/mm²",1.0},{"MPa",1.0},{"kN/mm²",1000.0},{"Pa",1e-06},{"GPa",1000.0}},du=1,default=nil,presets={{"Stahl",210000.0},{"Grauguss GG",120000.0},{"Kupfer",130000.0},{"Alu ca.",70000.0}}},
{key="eps",sym="ε",name="Dehnung",units={{"1",1.0},{"%",0.01}},du=1,default=nil,presets={}},
{key="F",sym="F",name="Kraft",units={{"N",1.0},{"kN",1000.0},{"MN",1000000.0}},du=1,default=nil,presets={}},
{key="A",sym="A",name="Querschnitt",units={{"mm²",1.0},{"cm²",100.0},{"m²",1000000.0}},du=1,default=nil,presets={}},
{key="d",sym="d",name="Durchmesser",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="dl",sym="Δl",name="Längenänderung",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="l0",sym="l0",name="Ausgangslänge",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="l",sym="l",name="neue Länge",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
},formulas={
{name="Hookesches Gesetz",main="sig",kw="hooke emodul elastizitaet",vars={"sig","E","eps"},rhs=function(v) return v.E*v.eps end,sols={sig={t="{E}*{eps}",f=function(v) return v.E*v.eps end},E={t="{sig}/{eps}",f=function(v) return v.sig/v.eps end},eps={t="{sig}/{E}",f=function(v) return v.sig/v.E end}}},
{name="Spannung",main="sig",kw="spannung kraft",vars={"sig","F","A"},rhs=function(v) return v.F/v.A end,sols={sig={t="{F}/{A}",f=function(v) return v.F/v.A end},F={t="{sig}*{A}",f=function(v) return v.sig*v.A end},A={t="{F}/{sig}",f=function(v) return v.F/v.sig end}}},
{name="Querschnitt rund",main="A",kw="kreis durchmesser",vars={"A","d"},rhs=function(v) return math.pi*v.d^2/4 end,sols={A={t="pi*{d}^2/4",f=function(v) return math.pi*v.d^2/4 end},d={t="sqrt(4*{A}/pi)",f=function(v) return math.sqrt(4*v.A/math.pi) end}}},
{name="Dehnung",main="eps",kw="dehnung",vars={"eps","dl","l0"},rhs=function(v) return v.dl/v.l0 end,sols={eps={t="{dl}/{l0}",f=function(v) return v.dl/v.l0 end},dl={t="{eps}*{l0}",f=function(v) return v.eps*v.l0 end},l0={t="{dl}/{eps}",f=function(v) return v.dl/v.eps end}}},
{name="Längenänderung direkt",main="dl",kw="laengenaenderung",vars={"dl","sig","l0","E"},rhs=function(v) return v.sig*v.l0/v.E end,sols={dl={t="{sig}*{l0}/{E}",f=function(v) return v.sig*v.l0/v.E end},sig={t="{dl}*{E}/{l0}",f=function(v) return v.dl*v.E/v.l0 end},l0={t="{dl}*{E}/{sig}",f=function(v) return v.dl*v.E/v.sig end},E={t="{sig}*{l0}/{dl}",f=function(v) return v.sig*v.l0/v.dl end}}},
{name="Neue Länge",main="l",kw="laenge",vars={"l","l0","dl"},rhs=function(v) return v.l0+v.dl end,sols={l={t="{l0}+{dl}",f=function(v) return v.l0+v.dl end},l0={t="{l}-{dl}",f=function(v) return v.l-v.dl end},dl={t="{l}-{l0}",f=function(v) return v.l-v.l0 end}}},
},examples={
{name="Aufgabe: Stahldraht σ",target="sig",tu=0,vals={{"d",2.0,1},{"l0",1488.0,1},{"F",1843.0,1},{"E",202465.0,1}}},
{name="Aufgabe: Stahldraht Δl",target="dl",tu=0,vals={{"d",2.0,1},{"l0",1488.0,1},{"F",1843.0,1},{"E",202465.0,1}}},
{name="Rückw.: F für Δl=4.31 mm",target="F",tu=0,vals={{"d",2.0,1},{"l0",1488.0,1},{"dl",4.31,1},{"E",202465.0,1}}},
{name="Rückw.: E aus Messung",target="E",tu=0,vals={{"d",2.0,1},{"l0",1488.0,1},{"F",1843.0,1},{"dl",4.31,1}}},
}},
{key="feder",name="Feder: F = D·s",theory="# Federgesetz\n- Elastische Körper kehren nach Entlastung in die Ausgangsform zurück (plastische behalten neue Form).\n- Δx = x - x0; doppelte Masse -> doppelte Kraft -> doppelte Längenänderung (F ~ Δx).\n- D = ΔF/Δx = (F-F0)/(x-x0) in N/m; 20 N/m: 20 N dehnen um 1 m. Gross D = steif, klein D = weich.\n- Kurz: F = D·s; mit Minus F = -D·s (Rückstellkraft entgegen Auslenkung).\n- Masse gegeben: zuerst Fg = m·g (g = 9,81 m/s²).\n- F-s-Diagramm: Ursprungsgerade, Steigung = D (Beispiel 3 N/cm).\n- Grenzen: nur elastisch; Überdehnung -> plastisch/reisst; Gummiband keine Ursprungsgerade.\n- Anwendungen: Kraftmesser, Kugelschreiber, Fahrzeugfederung, Matratzen.\n",vars={
{key="F",sym="F",name="Kraft (Gewichtskraft)",units={{"N",1.0},{"kN",1000.0},{"MN",1000000.0}},du=1,default=nil,presets={}},
{key="D",sym="D",name="Federkonstante",units={{"N/m",1.0},{"N/cm",100.0},{"N/mm",1000.0}},du=1,default=nil,presets={}},
{key="s",sym="s",name="Verlängerung s=Δx",units={{"m",1.0},{"cm",0.01},{"mm",0.001},{"km",1000.0},{"µm",1e-06}},du=2,default=nil,presets={}},
{key="x",sym="x",name="Länge belastet",units={{"m",1.0},{"cm",0.01},{"mm",0.001},{"km",1000.0},{"µm",1e-06}},du=2,default=nil,presets={}},
{key="x0",sym="x0",name="Länge unbelastet",units={{"m",1.0},{"cm",0.01},{"mm",0.001},{"km",1000.0},{"µm",1e-06}},du=2,default=nil,presets={}},
{key="m",sym="m",name="Masse",units={{"kg",1.0},{"g",0.001}},du=1,default=nil,presets={}},
{key="g",sym="g",name="Erdbeschleunigung",units={{"m/s²",1.0}},du=1,default=9.81,presets={}},
{key="F1",sym="F1",name="Kraft Messpunkt 1",units={{"N",1.0},{"kN",1000.0},{"MN",1000000.0}},du=1,default=nil,presets={}},
{key="F2",sym="F2",name="Kraft Messpunkt 2",units={{"N",1.0},{"kN",1000.0},{"MN",1000000.0}},du=1,default=nil,presets={}},
{key="x1",sym="x1",name="Länge Messpunkt 1",units={{"m",1.0},{"cm",0.01},{"mm",0.001},{"km",1000.0},{"µm",1e-06}},du=2,default=nil,presets={}},
{key="x2",sym="x2",name="Länge Messpunkt 2",units={{"m",1.0},{"cm",0.01},{"mm",0.001},{"km",1000.0},{"µm",1e-06}},du=2,default=nil,presets={}},
},formulas={
{name="Hooke Feder",main="F",kw="feder federkonstante",vars={"F","D","s"},rhs=function(v) return v.D*v.s end,sols={F={t="{D}*{s}",f=function(v) return v.D*v.s end},D={t="{F}/{s}",f=function(v) return v.F/v.s end},s={t="{F}/{D}",f=function(v) return v.F/v.D end}}},
{name="Längenänderung",main="s",kw="laenge delta x",vars={"s","x","x0"},rhs=function(v) return v.x-v.x0 end,sols={s={t="{x}-{x0}",f=function(v) return v.x-v.x0 end},x={t="{x0}+{s}",f=function(v) return v.x0+v.s end},x0={t="{x}-{s}",f=function(v) return v.x-v.s end}}},
{name="Gewichtskraft",main="F",kw="gewicht masse",vars={"F","m","g"},rhs=function(v) return v.m*v.g end,sols={F={t="{m}*{g}",f=function(v) return v.m*v.g end},m={t="{F}/{g}",f=function(v) return v.F/v.g end},g={t="{F}/{m}",f=function(v) return v.F/v.m end}}},
{name="D aus 2 Messpunkten",main="D",kw="federkonstante messung",vars={"D","F2","F1","x2","x1"},rhs=function(v) return (v.F2-v.F1)/(v.x2-v.x1) end,sols={D={t="({F2}-{F1})/({x2}-{x1})",f=function(v) return (v.F2-v.F1)/(v.x2-v.x1) end},F2={t="{F1}+{D}*({x2}-{x1})",f=function(v) return v.F1+v.D*(v.x2-v.x1) end},F1={t="{F2}-{D}*({x2}-{x1})",f=function(v) return v.F2-v.D*(v.x2-v.x1) end},x2={t="{x1}+({F2}-{F1})/{D}",f=function(v) return v.x1+(v.F2-v.F1)/v.D end},x1={t="{x2}-({F2}-{F1})/{D}",f=function(v) return v.x2-(v.F2-v.F1)/v.D end}}},
},examples={
{name="a) D: x0=15cm, F=0.6N, x=25cm",target="D",tu=2,vals={{"x0",15.0,2},{"x",25.0,2},{"F",0.6,1}}},
{name="b) F bei s=7.5cm, D=0.06N/cm",target="F",tu=0,vals={{"s",7.5,2},{"D",0.06,2}}},
{name="c) Marke für F=0.4N",target="s",tu=0,vals={{"F",0.4,1},{"D",0.06,2}}},
{name="Masse 200 g, D=20 N/m -> s",target="s",tu=0,vals={{"m",200.0,2},{"D",20.0,1}}},
}},
{key="reiss",name="Reisslänge",theory="# Reisslänge\n- Mit zunehmender Seillänge steigt die Gewichtskraft G des Seiles; Nutzlast sinkt, bis der gefährdete Querschnitt (oben) nur noch G trägt.\n- σz = G/A, G = m·g = ρ·V·g = ρ·A·l·g  =>  σz = ρ·l·g. Spannung hängt NICHT vom Seildurchmesser ab!\n- Reisslänge: σz = Rm  =>  Lr = Rm/(ρ·g). Unten σz=0, oben maximal.\n- Einheiten: [ρ]·[l]·[g] = kg/m³·m·m/s² = N/m² = Pa. Rm in N/mm² ·10^6 -> Pa; ρ in g/cm³ ·1000 -> kg/m³.\n",vars={
{key="Rm",sym="Rm",name="Zugfestigkeit (σz=Rm)",units={{"Pa",1.0},{"N/mm²",1000000.0},{"MPa",1000000.0},{"kPa",1000.0},{"bar",100000.0},{"GPa",1000000000.0}},du=2,default=nil,presets={}},
{key="rho",sym="ρ",name="Dichte",units={{"kg/m³",1.0},{"g/cm³",1000.0},{"kg/dm³",1000.0}},du=2,default=nil,presets={{"Messing",8430.0},{"Stahl",7850.0},{"Kupfer",8960.0},{"Alu",2700.0}}},
{key="g",sym="g",name="Erdbeschleunigung",units={{"m/s²",1.0}},du=1,default=9.81,presets={}},
{key="Lr",sym="Lr",name="Reisslänge",units={{"m",1.0},{"cm",0.01},{"mm",0.001},{"km",1000.0},{"µm",1e-06}},du=4,default=nil,presets={}},
{key="sig",sym="σz",name="Spannung im Seil (Eigengewicht)",units={{"Pa",1.0},{"N/mm²",1000000.0},{"MPa",1000000.0},{"kPa",1000.0},{"bar",100000.0},{"GPa",1000000000.0}},du=2,default=nil,presets={}},
{key="l",sym="l",name="Seillänge",units={{"m",1.0},{"cm",0.01},{"mm",0.001},{"km",1000.0},{"µm",1e-06}},du=1,default=nil,presets={}},
{key="A",sym="A",name="Querschnitt",units={{"m²",1.0},{"cm²",0.0001},{"mm²",1e-06},{"dm²",0.01}},du=3,default=nil,presets={}},
{key="G",sym="G",name="Gewichtskraft Seil",units={{"N",1.0},{"kN",1000.0},{"MN",1000000.0}},du=1,default=nil,presets={}},
{key="m",sym="m",name="Masse Seil",units={{"kg",1.0},{"g",0.001},{"t",1000.0}},du=1,default=nil,presets={}},
{key="Vol",sym="V",name="Volumen",units={{"m³",1.0},{"dm³",0.001},{"cm³",1e-06}},du=1,default=nil,presets={}},
},formulas={
{name="Reisslänge",main="Lr",kw="reisslaenge seil",vars={"Lr","Rm","rho","g"},rhs=function(v) return v.Rm/(v.rho*v.g) end,sols={Lr={t="{Rm}/({rho}*{g})",f=function(v) return v.Rm/(v.rho*v.g) end},Rm={t="{Lr}*{rho}*{g}",f=function(v) return v.Lr*v.rho*v.g end},rho={t="{Rm}/({Lr}*{g})",f=function(v) return v.Rm/(v.Lr*v.g) end},g={t="{Rm}/({Lr}*{rho})",f=function(v) return v.Rm/(v.Lr*v.rho) end}}},
{name="Spannung durch Eigengewicht",main="sig",kw="eigengewicht seil",vars={"sig","rho","l","g"},rhs=function(v) return v.rho*v.l*v.g end,sols={sig={t="{rho}*{l}*{g}",f=function(v) return v.rho*v.l*v.g end},rho={t="{sig}/({l}*{g})",f=function(v) return v.sig/(v.l*v.g) end},l={t="{sig}/({rho}*{g})",f=function(v) return v.sig/(v.rho*v.g) end},g={t="{sig}/({rho}*{l})",f=function(v) return v.sig/(v.rho*v.l) end}}},
{name="Gewichtskraft",main="G",kw="gewicht",vars={"G","m","g"},rhs=function(v) return v.m*v.g end,sols={G={t="{m}*{g}",f=function(v) return v.m*v.g end},m={t="{G}/{g}",f=function(v) return v.G/v.g end},g={t="{G}/{m}",f=function(v) return v.G/v.m end}}},
{name="Masse",main="m",kw="masse dichte",vars={"m","rho","Vol"},rhs=function(v) return v.rho*v.Vol end,sols={m={t="{rho}*{Vol}",f=function(v) return v.rho*v.Vol end},rho={t="{m}/{Vol}",f=function(v) return v.m/v.Vol end},Vol={t="{m}/{rho}",f=function(v) return v.m/v.rho end}}},
{name="Volumen",main="Vol",kw="volumen",vars={"Vol","A","l"},rhs=function(v) return v.A*v.l end,sols={Vol={t="{A}*{l}",f=function(v) return v.A*v.l end},A={t="{Vol}/{l}",f=function(v) return v.Vol/v.l end},l={t="{Vol}/{A}",f=function(v) return v.Vol/v.A end}}},
},examples={
{name="Aufgabe: Messingdraht Lr",target="Lr",tu=0,vals={{"Rm",400.0,2},{"rho",8.43,2}}},
{name="Rückw.: Rm aus Lr=4.84 km",target="Rm",tu=0,vals={{"Lr",4.84,4},{"rho",8.43,2}}},
{name="Messing Rm=580, ρ=8.55 -> Lr",target="Lr",tu=0,vals={{"Rm",580.0,2},{"rho",8.55,2}}},
{name="Spannung in 1 km Stahlseil",target="sig",tu=0,vals={{"l",1.0,4},{"rho",7850.0,1}}},
}},
{key="druck",name="Druck p = F/A",theory="# Druck\n- Kraft auf Körper mit fester Unterlage; Kraft pro Flächeneinheit: p = σd = F/A.\n- 1 Pa = 1 N/m²; 1 bar = 10^5 Pa; 1 N/mm² = 10^6 Pa = 10 bar; 1 cm² = 10^-4 m².\n- Beispiel: 4000 N / 0,02 m² = 200000 Pa = 2 bar.\n- Druckbeanspruchung z.B. Mastfundamente, Lager.\n",vars={
{key="p",sym="p",name="Druck (σd)",units={{"Pa",1.0},{"N/mm²",1000000.0},{"MPa",1000000.0},{"kPa",1000.0},{"bar",100000.0},{"GPa",1000000000.0}},du=1,default=nil,presets={}},
{key="F",sym="F",name="Kraft",units={{"N",1.0},{"kN",1000.0},{"MN",1000000.0}},du=1,default=nil,presets={}},
{key="A",sym="A",name="gedrückte Fläche",units={{"m²",1.0},{"cm²",0.0001},{"mm²",1e-06},{"dm²",0.01}},du=1,default=nil,presets={}},
{key="d",sym="d",name="Durchmesser",units={{"m",1.0},{"cm",0.01},{"mm",0.001},{"km",1000.0},{"µm",1e-06}},du=3,default=nil,presets={}},
{key="a",sym="a",name="Seite a",units={{"m",1.0},{"cm",0.01},{"mm",0.001},{"km",1000.0},{"µm",1e-06}},du=2,default=nil,presets={}},
{key="b",sym="b",name="Seite b",units={{"m",1.0},{"cm",0.01},{"mm",0.001},{"km",1000.0},{"µm",1e-06}},du=2,default=nil,presets={}},
},formulas={
{name="Druck",main="p",kw="druck pascal bar",vars={"p","F","A"},rhs=function(v) return v.F/v.A end,sols={p={t="{F}/{A}",f=function(v) return v.F/v.A end},F={t="{p}*{A}",f=function(v) return v.p*v.A end},A={t="{F}/{p}",f=function(v) return v.F/v.p end}}},
{name="Fläche rund",main="A",kw="kreis",vars={"A","d"},rhs=function(v) return math.pi*v.d^2/4 end,sols={A={t="pi*{d}^2/4",f=function(v) return math.pi*v.d^2/4 end},d={t="sqrt(4*{A}/pi)",f=function(v) return math.sqrt(4*v.A/math.pi) end}}},
{name="Fläche Rechteck",main="A",kw="rechteck",vars={"A","a","b"},rhs=function(v) return v.a*v.b end,sols={A={t="{a}*{b}",f=function(v) return v.a*v.b end},a={t="{A}/{b}",f=function(v) return v.A/v.b end},b={t="{A}/{a}",f=function(v) return v.A/v.a end}}},
},examples={
{name="Beispiel: A=200 cm², F=4 kN -> p",target="p",tu=0,vals={{"A",200.0,2},{"F",4.0,2}}},
{name="Rückw.: F bei 2 bar auf 200 cm²",target="F",tu=0,vals={{"p",2.0,5},{"A",200.0,2}}},
}},
{key="scher",name="Abscherung τ = F/A",theory="# Abscherung (Schub-/Scherfestigkeit)\n- Zwei benachbarte Querschnitte werden gegeneinander verschoben.\n- τs wirkt PARALLEL in der Trennfläche (Zug/Druck: senkrecht zum Querschnitt).\n- τs = F/A; F Querkraft N, A Abscherquerschnitt mm².\n- Anwendungen: Nieten, Bolzen, Schrauben (Scherverbindungen), Stanzen, Scherenschneiden von Blech, Steckverbinder, Kabelschuhe, Crimpverbindungen.\n# Bearbeitbarkeit\n- Verformungsmöglichkeit durch Spanabnahme oder spanlos; abhängig von Härte und Zugfestigkeit (härter/fester = aufwändiger).\n- Spanabhebend, geometrisch bestimmte Schneide: Drehen, Bohren, Senken, Fräsen, Sägen, Hobeln, Feilen, Meisseln, Schaben, Reiben.\n- Spanabhebend, geometrisch unbestimmte Schneide: Schleifen, Kugelstrahlen, Sandstrahlen, Wasser-Jet, Polieren.\n- Spanlos: Giessen, Ziehen, Walzen, Biegen, Schmieden, Pressen.\n- MC: spanlos = Schmieden (nicht Fräsen, Schleifen, Bohren).\n- Kugelstrahlen: Stahl-/Glaskugeln werden mit hoher Geschwindigkeit auf die Oberfläche geschleudert - reinigt, entgratet, verfestigt die Randschicht (Druckeigenspannungen, höhere Dauerfestigkeit).\n- Anwendung: Fertigungsplanung, Werkzeugwahl (hart -> Hartmetall/Diamant), Kosten/Zeit.\n",vars={
{key="tau",sym="τs",name="Schubspannung",units={{"N/mm²",1.0},{"MPa",1.0},{"kN/mm²",1000.0},{"Pa",1e-06},{"GPa",1000.0}},du=1,default=nil,presets={}},
{key="F",sym="F",name="Querkraft",units={{"N",1.0},{"kN",1000.0},{"MN",1000000.0}},du=1,default=nil,presets={}},
{key="A",sym="A",name="Abscherquerschnitt",units={{"mm²",1.0},{"cm²",100.0},{"m²",1000000.0}},du=1,default=nil,presets={}},
{key="d",sym="d",name="Bolzen-/Nietdurchmesser",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="b",sym="b",name="Breite",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="h",sym="h",name="Dicke",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
},formulas={
{name="Schubspannung",main="tau",kw="abscherung schub scher",vars={"tau","F","A"},rhs=function(v) return v.F/v.A end,sols={tau={t="{F}/{A}",f=function(v) return v.F/v.A end},F={t="{tau}*{A}",f=function(v) return v.tau*v.A end},A={t="{F}/{tau}",f=function(v) return v.F/v.tau end}}},
{name="Querschnitt rund (Bolzen)",main="A",kw="bolzen niet",vars={"A","d"},rhs=function(v) return math.pi*v.d^2/4 end,sols={A={t="pi*{d}^2/4",f=function(v) return math.pi*v.d^2/4 end},d={t="sqrt(4*{A}/pi)",f=function(v) return math.sqrt(4*v.A/math.pi) end}}},
{name="Querschnitt Rechteck (Flachstahl)",main="A",kw="flachstahl",vars={"A","b","h"},rhs=function(v) return v.b*v.h end,sols={A={t="{b}*{h}",f=function(v) return v.b*v.h end},b={t="{A}/{h}",f=function(v) return v.A/v.h end},h={t="{A}/{b}",f=function(v) return v.A/v.b end}}},
},examples={
{name="Bolzen Ø12, 8000 N",target="tau",tu=0,vals={{"d",12.0,1},{"F",8000.0,1}}},
{name="Frage1: Flachstahl 20x10, 15 kN",target="tau",tu=0,vals={{"b",20.0,1},{"h",10.0,1},{"F",15.0,2}}},
{name="Beispiel: Flachstahl 25x12, 25 kN",target="tau",tu=0,vals={{"b",25.0,1},{"h",12.0,1},{"F",25.0,2}}},
{name="Rückw.: d für 8 kN, τ=70.7",target="d",tu=0,vals={{"F",8.0,2},{"tau",70.7,1}}},
}},
{key="poisson",name="Querdehnung & Poisson-Zahl",theory="# Querdehnung\n- Bei Längsdehnung (Zug) wird der Querschnitt kleiner (Gummifaden: länger UND dünner). Jede Dehnung ist mit Querschnittsverminderung verbunden.\n- εq = Δd/d0 (Δd Dickenänderung, d0 ursprüngliche Dicke).\n# Poisson-Zahl (Querkontraktionszahl)\n- µ = εq/ε; materialabhängige Kennzahl. Stahl 0,3; Grauguss 0,25; Gummi 0,5.\n- Rechenweg: ε = Δl/l0 -> εq = µ·ε -> Δd = εq·d0 -> d = d0 - Δd.\n- Anwendungen: Press-/Schrumpfsitze (Welle-Nabe), FEM-Simulation (µ zentrale Eingabe), Gummidichtungen (hohe µ), Kabelisolationen.\n",vars={
{key="eps",sym="ε",name="Längsdehnung",units={{"1",1.0},{"%",0.01}},du=1,default=nil,presets={}},
{key="dl",sym="Δl",name="Längenänderung",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="l0",sym="l0",name="Ausgangslänge",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="l",sym="l",name="neue Länge",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="epsq",sym="εq",name="Querdehnung",units={{"1",1.0},{"%",0.01}},du=1,default=nil,presets={}},
{key="dd",sym="Δd",name="Durchmesser-/Dickenänderung",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="d0",sym="d0",name="ursprünglicher Durchmesser",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="d",sym="d",name="neuer Durchmesser",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="mu",sym="µ",name="Poisson-Zahl",units={{"1",1.0}},du=1,default=nil,presets={{"Stahl",0.3},{"Grauguss GG",0.25},{"Gummi",0.5}}},
{key="F",sym="F",name="Zugkraft",units={{"N",1.0},{"kN",1000.0},{"MN",1000000.0}},du=1,default=nil,presets={}},
{key="A",sym="A",name="Querschnitt",units={{"mm²",1.0},{"cm²",100.0},{"m²",1000000.0}},du=1,default=nil,presets={}},
{key="sig",sym="σ",name="Spannung",units={{"N/mm²",1.0},{"MPa",1.0},{"kN/mm²",1000.0},{"Pa",1e-06},{"GPa",1000.0}},du=1,default=nil,presets={}},
{key="E",sym="E",name="E-Modul",units={{"N/mm²",1.0},{"MPa",1.0},{"kN/mm²",1000.0},{"Pa",1e-06},{"GPa",1000.0}},du=1,default=nil,presets={{"Stahl",210000.0},{"Grauguss GG",120000.0},{"Kupfer",130000.0},{"Alu ca.",70000.0}}},
},formulas={
{name="Längsdehnung",main="eps",kw="dehnung",vars={"eps","dl","l0"},rhs=function(v) return v.dl/v.l0 end,sols={eps={t="{dl}/{l0}",f=function(v) return v.dl/v.l0 end},dl={t="{eps}*{l0}",f=function(v) return v.eps*v.l0 end},l0={t="{dl}/{eps}",f=function(v) return v.dl/v.eps end}}},
{name="Querdehnung",main="epsq",kw="querdehnung",vars={"epsq","dd","d0"},rhs=function(v) return v.dd/v.d0 end,sols={epsq={t="{dd}/{d0}",f=function(v) return v.dd/v.d0 end},dd={t="{epsq}*{d0}",f=function(v) return v.epsq*v.d0 end},d0={t="{dd}/{epsq}",f=function(v) return v.dd/v.epsq end}}},
{name="Poisson-Zahl",main="mu",kw="poisson querkontraktion mu",vars={"mu","epsq","eps"},rhs=function(v) return v.epsq/v.eps end,sols={mu={t="{epsq}/{eps}",f=function(v) return v.epsq/v.eps end},epsq={t="{mu}*{eps}",f=function(v) return v.mu*v.eps end},eps={t="{epsq}/{mu}",f=function(v) return v.epsq/v.mu end}}},
{name="Neuer Durchmesser",main="d",kw="durchmesser neu",vars={"d","d0","dd"},rhs=function(v) return v.d0-v.dd end,sols={d={t="{d0}-{dd}",f=function(v) return v.d0-v.dd end},d0={t="{d}+{dd}",f=function(v) return v.d+v.dd end},dd={t="{d0}-{d}",f=function(v) return v.d0-v.d end}}},
{name="Neue Länge",main="l",kw="laenge",vars={"l","l0","dl"},rhs=function(v) return v.l0+v.dl end,sols={l={t="{l0}+{dl}",f=function(v) return v.l0+v.dl end},l0={t="{l}-{dl}",f=function(v) return v.l-v.dl end},dl={t="{l}-{l0}",f=function(v) return v.l-v.l0 end}}},
{name="Spannung",main="sig",kw="spannung",vars={"sig","F","A"},rhs=function(v) return v.F/v.A end,sols={sig={t="{F}/{A}",f=function(v) return v.F/v.A end},F={t="{sig}*{A}",f=function(v) return v.sig*v.A end},A={t="{F}/{sig}",f=function(v) return v.F/v.sig end}}},
{name="Querschnitt rund",main="A",kw="kreis",vars={"A","d0"},rhs=function(v) return math.pi*v.d0^2/4 end,sols={A={t="pi*{d0}^2/4",f=function(v) return math.pi*v.d0^2/4 end},d0={t="sqrt(4*{A}/pi)",f=function(v) return math.sqrt(4*v.A/math.pi) end}}},
{name="Hooke",main="sig",kw="hooke",vars={"sig","E","eps"},rhs=function(v) return v.E*v.eps end,sols={sig={t="{E}*{eps}",f=function(v) return v.E*v.eps end},E={t="{sig}/{eps}",f=function(v) return v.sig/v.eps end},eps={t="{sig}/{E}",f=function(v) return v.sig/v.E end}}},
},examples={
{name="Aufgabe: Alu-Stab Δd",target="dd",tu=0,vals={{"d0",11.0,1},{"l0",754.0,1},{"mu",0.39,1},{"dl",1.0,1}}},
{name="Aufgabe: Alu-Stab neues d",target="d",tu=0,vals={{"d0",11.0,1},{"l0",754.0,1},{"mu",0.39,1},{"dl",1.0,1}}},
{name="Frage3: Stahl d0=20, ε=0.5% -> εq",target="epsq",tu=0,vals={{"d0",20.0,1},{"eps",0.5,2},{"mu",0.3,1}}},
{name="Alu d=8, l=450, µ=0.33, +4 mm: Δd",target="dd",tu=0,vals={{"d0",8.0,1},{"l0",450.0,1},{"mu",0.33,1},{"dl",4.0,1}}},
{name="Alu d=8, l=450, µ=0.33, +4 mm: d",target="d",tu=0,vals={{"d0",8.0,1},{"l0",450.0,1},{"mu",0.33,1},{"dl",4.0,1}}},
{name="Frage3: neuer Durchmesser",target="d",tu=0,vals={{"d0",20.0,1},{"eps",0.5,2},{"mu",0.3,1}}},
{name="Rückw.: µ aus Messung",target="mu",tu=0,vals={{"d0",11.0,1},{"dd",0.00569,1},{"l0",754.0,1},{"dl",1.0,1}}},
}},
{key="waerme",name="Wärmedehnung & Wärmespannung",theory="# Wärmedehnung / Wärmespannung\n- Metallstäbe dehnen sich beim Erwärmen aus, ziehen sich beim Abkühlen zusammen: Δl = l0·α·Δϑ.\n- Wird die Dehnung durch Einspannung verhindert -> Zug- oder Druckspannung (Hooke): σϑ = ε·E = (Δl/l0)·E.\n- Einsetzen Δl = l0·α·Δϑ: σϑ = (l0·α·Δϑ/l0)·E = α·Δϑ·E -> l0 KÜRZT SICH!\n- Darum: Wärmespannung unabhängig von Länge und Querschnitt; nur Werkstoff (α, E) und Δϑ.\n- MC: abhängig von α, Δϑ und E (Antwort c).\n- Erwärmen eingespannt -> Druckspannung; Abkühlen -> Zugspannung.\n- Anwendungen: Dehnfugen (Brücken, Gebäude), Schienenstösse, Freileitungs-Durchhang, Rohr-Kompensatoren (Fernwärme), Leiterplatten/Lötstellenrisse (verschiedene α).\n",vars={
{key="dl",sym="Δl",name="Längenänderung",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="l0",sym="l0",name="Ursprungslänge",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="l",sym="l",name="Länge nachher",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="alpha",sym="α",name="Längenausdehnungskoeff.",units={{"1/K",1.0},{"10^-6/K",1e-06}},du=2,default=nil,presets={{"Stahl",1.2e-05},{"Alu ca.",2.3e-05},{"Kupfer ca.",1.65e-05}}},
{key="dT",sym="Δθ",name="Temperaturdifferenz",units={{"K",1.0}},du=1,default=nil,presets={}},
{key="T1",sym="θ1",name="Temperatur vorher",units={{"°C",1.0}},du=1,default=nil,presets={}},
{key="T2",sym="θ2",name="Temperatur nachher",units={{"°C",1.0}},du=1,default=nil,presets={}},
{key="sig",sym="σθ",name="Wärmespannung",units={{"N/mm²",1.0},{"MPa",1.0},{"kN/mm²",1000.0},{"Pa",1e-06},{"GPa",1000.0}},du=1,default=nil,presets={}},
{key="E",sym="E",name="E-Modul",units={{"N/mm²",1.0},{"MPa",1.0},{"kN/mm²",1000.0},{"Pa",1e-06},{"GPa",1000.0}},du=1,default=nil,presets={{"Stahl",210000.0},{"Grauguss GG",120000.0},{"Kupfer",130000.0},{"Alu ca.",70000.0}}},
{key="eps",sym="ε",name="(verhinderte) Dehnung",units={{"1",1.0},{"%",0.01}},du=1,default=nil,presets={}},
{key="F",sym="F",name="Kraft auf Einspannung",units={{"N",1.0},{"kN",1000.0},{"MN",1000000.0}},du=1,default=nil,presets={}},
{key="A",sym="A",name="Querschnitt",units={{"mm²",1.0},{"cm²",100.0},{"m²",1000000.0}},du=1,default=nil,presets={}},
{key="d",sym="d",name="Durchmesser",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
},formulas={
{name="Wärmespannung",main="sig",kw="waermespannung temperatur",vars={"sig","alpha","dT","E"},rhs=function(v) return v.alpha*v.dT*v.E end,sols={sig={t="{alpha}*{dT}*{E}",f=function(v) return v.alpha*v.dT*v.E end},alpha={t="{sig}/({dT}*{E})",f=function(v) return v.sig/(v.dT*v.E) end},dT={t="{sig}/({alpha}*{E})",f=function(v) return v.sig/(v.alpha*v.E) end},E={t="{sig}/({alpha}*{dT})",f=function(v) return v.sig/(v.alpha*v.dT) end}}},
{name="Längenänderung",main="dl",kw="ausdehnung",vars={"dl","l0","alpha","dT"},rhs=function(v) return v.l0*v.alpha*v.dT end,sols={dl={t="{l0}*{alpha}*{dT}",f=function(v) return v.l0*v.alpha*v.dT end},l0={t="{dl}/({alpha}*{dT})",f=function(v) return v.dl/(v.alpha*v.dT) end},alpha={t="{dl}/({l0}*{dT})",f=function(v) return v.dl/(v.l0*v.dT) end},dT={t="{dl}/({l0}*{alpha})",f=function(v) return v.dl/(v.l0*v.alpha) end}}},
{name="Temperaturdifferenz",main="dT",kw="temperatur",vars={"dT","T2","T1"},rhs=function(v) return v.T2-v.T1 end,sols={dT={t="{T2}-{T1}",f=function(v) return v.T2-v.T1 end},T2={t="{T1}+{dT}",f=function(v) return v.T1+v.dT end},T1={t="{T2}-{dT}",f=function(v) return v.T2-v.dT end}}},
{name="Dehnung",main="eps",kw="dehnung",vars={"eps","alpha","dT"},rhs=function(v) return v.alpha*v.dT end,sols={eps={t="{alpha}*{dT}",f=function(v) return v.alpha*v.dT end},alpha={t="{eps}/{dT}",f=function(v) return v.eps/v.dT end},dT={t="{eps}/{alpha}",f=function(v) return v.eps/v.alpha end}}},
{name="Hooke (allg.)",main="sig",kw="hooke",vars={"sig","E","eps"},rhs=function(v) return v.E*v.eps end,sols={sig={t="{E}*{eps}",f=function(v) return v.E*v.eps end},E={t="{sig}/{eps}",f=function(v) return v.sig/v.eps end},eps={t="{sig}/{E}",f=function(v) return v.sig/v.E end}}},
{name="Neue Länge",main="l",kw="laenge",vars={"l","l0","dl"},rhs=function(v) return v.l0+v.dl end,sols={l={t="{l0}+{dl}",f=function(v) return v.l0+v.dl end},l0={t="{l}-{dl}",f=function(v) return v.l-v.dl end},dl={t="{l}-{l0}",f=function(v) return v.l-v.l0 end}}},
{name="Kraft",main="F",kw="kraft",vars={"F","sig","A"},rhs=function(v) return v.sig*v.A end,sols={F={t="{sig}*{A}",f=function(v) return v.sig*v.A end},sig={t="{F}/{A}",f=function(v) return v.F/v.A end},A={t="{F}/{sig}",f=function(v) return v.F/v.sig end}}},
{name="Querschnitt rund",main="A",kw="kreis",vars={"A","d"},rhs=function(v) return math.pi*v.d^2/4 end,sols={A={t="pi*{d}^2/4",f=function(v) return math.pi*v.d^2/4 end},d={t="sqrt(4*{A}/pi)",f=function(v) return math.sqrt(4*v.A/math.pi) end}}},
},examples={
{name="Frage5: Stahl, +50 K -> σϑ",target="sig",tu=0,vals={{"alpha",12.0,2},{"E",210000.0,1},{"dT",50.0,1}}},
{name="Δl: 1 m Stahl um 50 K",target="dl",tu=0,vals={{"l0",1000.0,1},{"alpha",12.0,2},{"dT",50.0,1}}},
{name="Rückw.: Δϑ für σϑ=126",target="dT",tu=0,vals={{"alpha",12.0,2},{"E",210000.0,1},{"sig",126.0,1}}},
}},
{key="brinell",name="Brinell HBW",theory="# Brinell\n- Härte = mech. Widerstand gegen Eindringen eines härteren Körpers.\n- Kugel aus Wolframkarbid-Hartmetall (HBW: H Härte, B Brinell, W Wolframkarbid) wird 10..15 s mit Prüfkraft F auf glatte, ebene Fläche gedrückt.\n- Abdruck = Kugelkalotte; Durchmesser d optisch (Mikroskop/Projektor/Messlupe).\n- HBW = 0,102·2F / (π·D·(D-√(D²-d²))); 0,102 = Umrechnung N -> kp (Härtezahl wie früher kp/mm²). Einheit: keine (Zahl + HBW).\n- Kugeln: 10; 5; 2,5; 1 mm. Stahl fast immer HBW x/3000.\n- Norm EN ISO 6506-1: 0,24·D <= d <= 0,6·D.\n- Beanspruchungsgrad 0,102·F/D²: 30, 15*, 10, 5, 2,5, 1 (*15 nur HBW10/1500). Gleicher Grad -> gleiches Resultat (10mm/9807N = 2,5mm/612,9N). Härter -> höherer Grad.\n- Bezeichnung: 305 HBW 2,5/187,5 = 305, Kugel 2,5 mm, 187,5 kp ≈1839 N, 10..15 s. 185 HBW 5/750/20 -> 20 s.\n- Stahl: Rm ≈ 3,53·HB (C-, Cr-, CrMn-Stahl) bzw. 3,33 (NiCr). Einzige zerstörungsfreie Rm-Bestimmung!\n- Nicht für gehärteten Stahl > 1765 N/mm² (kein Diamant, Kugel verformt sich).\n- Geeignet: Gusseisen, grosse Gussstücke, Leichtmetalle, Cu-Legierungen, ungehärteter Stahl; grobkörnig/inhomogen (grosser Abdruck mittelt).\n- Vorteile: hohe Prüfkräfte, einfache robuste Geräte, Messlupe genügt, liefert Rm.\n- Nachteile: optische Messung (Messfehler), Vorbereitung, langsam -> nicht für Serie (-> Rockwell mit Brinell-Kugel), keine zylindrischen Flächen.\n- MC: Kugeln 1; 2,5; 5; 10 mm (b). >1765: kein Diamant (b).\n",vars={
{key="HB",sym="HBW",name="Brinellhärte",units={{"HBW",1.0}},du=1,default=nil,presets={}},
{key="F",sym="F",name="Prüfkraft",units={{"N",1.0},{"kN",1000.0},{"MN",1000000.0}},du=1,default=nil,presets={{"HBW10/3000",29420.0},{"HBW10/1500",14710.0},{"HBW10/1000",9807.0},{"HBW10/500",4903.0},{"HBW10/250",2452.0},{"HBW10/100",980.7},{"HBW5/750",7355.0},{"HBW5/250",2452.0},{"HBW5/125",1226.0},{"HBW5/62.5",612.9},{"HBW5/25",245.2},{"HBW2.5/187.5",1839.0},{"HBW2.5/62.5",612.9},{"HBW2.5/31.25",306.5},{"HBW2.5/15.625",153.2},{"HBW2.5/6.25",61.29},{"HBW1/30",294.2},{"HBW1/10",98.07},{"HBW1/5",49.03},{"HBW1/2.5",24.52},{"HBW1/1",9.807}}},
{key="D",sym="D",name="Kugeldurchmesser",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={{"10 mm",10.0},{"5 mm",5.0},{"2.5 mm",2.5},{"1 mm",1.0}}},
{key="d",sym="d",name="Eindruckdurchmesser (Mittel)",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="d1",sym="d1",name="Eindruck Messung 1",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="d2",sym="d2",name="Eindruck Messung 2",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="Fkp",sym="Fkp",name="Prüfkraft-Kennzahl (kp)",units={{"kp",1.0}},du=1,default=nil,presets={}},
{key="BG",sym="BG",name="Beanspruchungsgrad 0.102F/D²",units={{"1",1.0}},du=1,default=nil,presets={{"30",30.0},{"15",15.0},{"10",10.0},{"5",5.0},{"2.5",2.5},{"1",1.0}}},
{key="Rm",sym="Rm",name="Zugfestigkeit (Stahl)",units={{"N/mm²",1.0},{"MPa",1.0},{"kN/mm²",1000.0},{"Pa",1e-06},{"GPa",1000.0}},du=1,default=nil,presets={}},
{key="k",sym="k",name="Faktor Rm/HB",units={{"N/mm²",1.0}},du=1,default=nil,presets={{"C-,Cr-,CrMn-Stahl",3.53},{"NiCr-Stahl",3.33}}},
{key="dmin",sym="dmin",name="min. Eindruck 0.24·D",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="dmax",sym="dmax",name="max. Eindruck 0.6·D",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="hk",sym="h",name="Kalottentiefe",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="Ak",sym="A",name="Kalottenoberfläche",units={{"mm²",1.0},{"cm²",100.0},{"m²",1000000.0}},du=1,default=nil,presets={}},
},formulas={
{name="Brinellhärte",main="HB",kw="brinell hbw kugel",vars={"HB","F","D","d"},rhs=function(v) return 0.102*2*v.F/(math.pi*v.D*(v.D-math.sqrt(v.D^2-v.d^2))) end,sols={HB={t="0.102*2*{F}/(pi*{D}*({D}-sqrt({D}^2-{d}^2)))",f=function(v) return 0.102*2*v.F/(math.pi*v.D*(v.D-math.sqrt(v.D^2-v.d^2))) end},F={t="{HB}*pi*{D}*({D}-sqrt({D}^2-{d}^2))/(0.102*2)",f=function(v) return v.HB*math.pi*v.D*(v.D-math.sqrt(v.D^2-v.d^2))/(0.102*2) end},d={t="sqrt({D}^2-({D}-0.102*2*{F}/(pi*{D}*{HB}))^2)",f=function(v) return math.sqrt(v.D^2-(v.D-0.102*2*v.F/(math.pi*v.D*v.HB))^2) end}}},
{name="Mittlerer Eindruckdurchmesser",main="d",kw="mittelwert",vars={"d","d1","d2"},rhs=function(v) return (v.d1+v.d2)/2 end,sols={d={t="({d1}+{d2})/2",f=function(v) return (v.d1+v.d2)/2 end},d1={t="2*{d}-{d2}",f=function(v) return 2*v.d-v.d2 end},d2={t="2*{d}-{d1}",f=function(v) return 2*v.d-v.d1 end}}},
{name="Prüfkraft aus Kennzahl",main="F",kw="kp kilopond kennzahl",vars={"F","Fkp"},rhs=function(v) return v.Fkp*9.80665 end,sols={F={t="{Fkp}*9.80665",f=function(v) return v.Fkp*9.80665 end},Fkp={t="{F}/9.80665",f=function(v) return v.F/9.80665 end}}},
{name="Beanspruchungsgrad",main="BG",kw="beanspruchungsgrad",vars={"BG","F","D"},rhs=function(v) return 0.102*v.F/v.D^2 end,sols={BG={t="0.102*{F}/{D}^2",f=function(v) return 0.102*v.F/v.D^2 end},F={t="{BG}*{D}^2/0.102",f=function(v) return v.BG*v.D^2/0.102 end},D={t="sqrt(0.102*{F}/{BG})",f=function(v) return math.sqrt(0.102*v.F/v.BG) end}}},
{name="Zugfestigkeit aus Härte",main="Rm",kw="zugfestigkeit zerstoerungsfrei 3.53",vars={"Rm","k","HB"},rhs=function(v) return v.k*v.HB end,sols={Rm={t="{k}*{HB}",f=function(v) return v.k*v.HB end},k={t="{Rm}/{HB}",f=function(v) return v.Rm/v.HB end},HB={t="{Rm}/{k}",f=function(v) return v.Rm/v.k end}}},
{name="Gültigkeit min (EN ISO 6506)",main="dmin",kw="gueltig norm",vars={"dmin","D"},rhs=function(v) return 0.24*v.D end,sols={dmin={t="0.24*{D}",f=function(v) return 0.24*v.D end},D={t="{dmin}/0.24",f=function(v) return v.dmin/0.24 end}}},
{name="Gültigkeit max (EN ISO 6506)",main="dmax",kw="gueltig norm",vars={"dmax","D"},rhs=function(v) return 0.6*v.D end,sols={dmax={t="0.6*{D}",f=function(v) return 0.6*v.D end},D={t="{dmax}/0.6",f=function(v) return v.dmax/0.6 end}}},
{name="Kalottentiefe",main="hk",kw="tiefe kalotte",vars={"hk","D","d"},rhs=function(v) return (v.D-math.sqrt(v.D^2-v.d^2))/2 end,sols={hk={t="({D}-sqrt({D}^2-{d}^2))/2",f=function(v) return (v.D-math.sqrt(v.D^2-v.d^2))/2 end},d={t="sqrt({D}^2-({D}-2*{hk})^2)",f=function(v) return math.sqrt(v.D^2-(v.D-2*v.hk)^2) end},D={t="({hk}^2+{d}^2/4)/{hk}",f=function(v) return (v.hk^2+v.d^2/4)/v.hk end}}},
{name="Kalottenoberfläche",main="Ak",kw="oberflaeche",vars={"Ak","D","hk"},rhs=function(v) return math.pi*v.D*v.hk end,sols={Ak={t="pi*{D}*{hk}",f=function(v) return math.pi*v.D*v.hk end},D={t="{Ak}/(pi*{hk})",f=function(v) return v.Ak/(math.pi*v.hk) end},hk={t="{Ak}/(pi*{D})",f=function(v) return v.Ak/(math.pi*v.D) end}}},
},examples={
{name="Frage1: D=10, F=29420, d=4",target="HB",tu=0,vals={{"D",10.0,1},{"F",29420.0,1},{"d",4.0,1}}},
{name="Frage3: Rm bei 225 HBW (3.53)",target="Rm",tu=0,vals={{"HB",225.0,1},{"k",3.53,1}}},
{name="305 HBW 2,5/187,5: F",target="F",tu=0,vals={{"Fkp",187.5,1}}},
{name="Beanspruchungsgrad 10/3000",target="BG",tu=0,vals={{"F",29420.0,1},{"D",10.0,1}}},
{name="Rückw.: d bei 229 HBW 10/3000",target="d",tu=0,vals={{"HB",229.0,1},{"D",10.0,1},{"F",29420.0,1}}},
{name="Gültigkeitsbereich D=10",target="dmax",tu=0,vals={{"D",10.0,1}}},
}},
{key="vickers",name="Vickers HV",theory="# Vickers\n- Eindringkörper: vierseitige Diamantpyramide, quadratische Grundfläche, 136° zwischen gegenüberliegenden Flächen.\n- Gemessen: beide Diagonalen d1, d2 (optisch, ±0,002 mm) -> d = (d1+d2)/2.\n- HV = 0,1891·F/d² (F in N, d in mm); 0,189 = 0,102·2·sin(136°/2). Mit kgf: HV = 1,8544·F/d²; gf und µm: 1854,4·F/d².\n- A = d²/(2·sin68°) = d²/1,8544. Kleiner Eindruck bei gleicher Kraft = härter.\n- Ablauf: schleifen/polieren, Probe stabil -> Prüfkraft wählen -> 10..15 s -> entlasten -> d1, d2 messen -> HV.\n- Bezeichnung: 440 HV 30/20 = 440, 30 kgf ≈ 294,2 N, 20 s. 297 HV10 (10 kgf = 98,07 N). 250 µm = 0,250 mm.\n- Prüfkräfte: 9,81; 19,62; 49,05; 98,1; 294,3 N. Bereiche: Mikro < 0,2 kgf, Kleinlast 0,2..<5, Makro >= 5 kgf.\n- Ein Eindringkörper, eine Skala für alle Härten; Werte mit verschiedenen Kräften vergleichbar.\n- Mindestdicke = 10·Eindrucktiefe bzw. Diagonale <= 2/3 Probendicke. Abstände (ab Mitte): Stahl/Cu >= 3d, Rand >= 2,5d; Leichtmetall, Pb, Sn >= 6d / 3d.\n- Für kleine, dünne Teile, Schichten, Oberflächenbehandlung, Schweissnaht, Härteverlauf (Einsatzhärtung), Metallografie. Nicht für inhomogene (Gusseisen).\n- Nachteile: langsam (optisch), Oberfläche sorgfältig, Achse senkrecht, nicht für Serie -> Labor.\n- Messfehler: d 10 % zu gross -> HV/1,1² -> -17,4 %.\n- MC: C (Pyramide 136°), A (kleine Kräfte -> kleine Eindrücke), B (440 HV, 30 kgf, 20 s).\n",vars={
{key="HV",sym="HV",name="Vickershärte",units={{"HV",1.0}},du=1,default=nil,presets={}},
{key="F",sym="F",name="Prüfkraft",units={{"N",1.0},{"kN",1000.0},{"MN",1000000.0}},du=1,default=nil,presets={{"HV0.1",0.9807},{"HV0.2",1.961},{"HV0.5",4.903},{"HV1",9.807},{"HV2",19.61},{"HV3",29.42},{"HV5",49.03},{"HV10",98.07},{"HV20",196.1},{"HV30",294.2},{"HV50",490.3},{"HV100",980.7}}},
{key="d",sym="d",name="mittlere Diagonale",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="d1",sym="d1",name="Diagonale 1",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="d2",sym="d2",name="Diagonale 2",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="Fkgf",sym="Fkgf",name="Prüfkraft-Kennzahl (kgf)",units={{"kgf",1.0}},du=1,default=nil,presets={}},
{key="A",sym="A",name="Eindruckoberfläche",units={{"mm²",1.0},{"cm²",100.0},{"m²",1000000.0}},du=1,default=nil,presets={}},
{key="smin",sym="smin",name="Mindest-Probendicke (d<=2/3 s)",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="aE",sym="aE",name="Abstand Eindrücke (Stahl/Cu) 3d",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="aR",sym="aR",name="Abstand Rand (Stahl/Cu) 2.5d",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="aEL",sym="aEL",name="Abstand Eindrücke Leichtmet. 6d",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="aRL",sym="aRL",name="Abstand Rand Leichtmet. 3d",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="HVw",sym="HVw",name="wahrer Härtewert",units={{"HV",1.0}},du=1,default=nil,presets={}},
{key="HVa",sym="HVa",name="abgelesener Härtewert",units={{"HV",1.0}},du=1,default=nil,presets={}},
{key="f",sym="f",name="Faktor d zu gross (1.10=+10%)",units={{"1",1.0}},du=1,default=nil,presets={}},
{key="dev",sym="Abw",name="Abweichung",units={{"%",1.0}},du=1,default=nil,presets={}},
},formulas={
{name="Vickershärte (F in N)",main="HV",kw="vickers hv diamant pyramide",vars={"HV","F","d"},rhs=function(v) return 0.1891*v.F/v.d^2 end,sols={HV={t="0.1891*{F}/{d}^2",f=function(v) return 0.1891*v.F/v.d^2 end},F={t="{HV}*{d}^2/0.1891",f=function(v) return v.HV*v.d^2/0.1891 end},d={t="sqrt(0.1891*{F}/{HV})",f=function(v) return math.sqrt(0.1891*v.F/v.HV) end}}},
{name="Mittelwert Diagonalen",main="d",kw="diagonale mittelwert",vars={"d","d1","d2"},rhs=function(v) return (v.d1+v.d2)/2 end,sols={d={t="({d1}+{d2})/2",f=function(v) return (v.d1+v.d2)/2 end},d1={t="2*{d}-{d2}",f=function(v) return 2*v.d-v.d2 end},d2={t="2*{d}-{d1}",f=function(v) return 2*v.d-v.d1 end}}},
{name="Prüfkraft aus Kennzahl",main="F",kw="kgf kennzahl",vars={"F","Fkgf"},rhs=function(v) return v.Fkgf*9.80665 end,sols={F={t="{Fkgf}*9.80665",f=function(v) return v.Fkgf*9.80665 end},Fkgf={t="{F}/9.80665",f=function(v) return v.F/9.80665 end}}},
{name="Eindruckoberfläche",main="A",kw="oberflaeche 136",vars={"A","d"},rhs=function(v) return v.d^2/1.8544 end,sols={A={t="{d}^2/1.8544",f=function(v) return v.d^2/1.8544 end},d={t="sqrt(1.8544*{A})",f=function(v) return math.sqrt(1.8544*v.A) end}}},
{name="Mindestdicke",main="smin",kw="dicke",vars={"smin","d"},rhs=function(v) return 1.5*v.d end,sols={smin={t="1.5*{d}",f=function(v) return 1.5*v.d end},d={t="{smin}/1.5",f=function(v) return v.smin/1.5 end}}},
{name="Abstand Eindrücke Stahl/Cu",main="aE",kw="abstand",vars={"aE","d"},rhs=function(v) return 3*v.d end,sols={aE={t="3*{d}",f=function(v) return 3*v.d end},d={t="{aE}/3",f=function(v) return v.aE/3 end}}},
{name="Abstand Rand Stahl/Cu",main="aR",kw="abstand rand",vars={"aR","d"},rhs=function(v) return 2.5*v.d end,sols={aR={t="2.5*{d}",f=function(v) return 2.5*v.d end},d={t="{aR}/2.5",f=function(v) return v.aR/2.5 end}}},
{name="Abstand Eindrücke Leichtmetall",main="aEL",kw="abstand",vars={"aEL","d"},rhs=function(v) return 6*v.d end,sols={aEL={t="6*{d}",f=function(v) return 6*v.d end},d={t="{aEL}/6",f=function(v) return v.aEL/6 end}}},
{name="Abstand Rand Leichtmetall",main="aRL",kw="abstand rand",vars={"aRL","d"},rhs=function(v) return 3*v.d end,sols={aRL={t="3*{d}",f=function(v) return 3*v.d end},d={t="{aRL}/3",f=function(v) return v.aRL/3 end}}},
{name="Messfehler Diagonale",main="HVa",kw="messfehler",vars={"HVa","HVw","f"},rhs=function(v) return v.HVw/v.f^2 end,sols={HVa={t="{HVw}/{f}^2",f=function(v) return v.HVw/v.f^2 end},HVw={t="{HVa}*{f}^2",f=function(v) return v.HVa*v.f^2 end},f={t="sqrt({HVw}/{HVa})",f=function(v) return math.sqrt(v.HVw/v.HVa) end}}},
{name="Abweichung in %",main="dev",kw="abweichung prozent",vars={"dev","HVa","HVw"},rhs=function(v) return (v.HVa-v.HVw)/v.HVw*100 end,sols={dev={t="({HVa}-{HVw})/{HVw}*100",f=function(v) return (v.HVa-v.HVw)/v.HVw*100 end},HVa={t="{HVw}*(1+{dev}/100)",f=function(v) return v.HVw*(1+v.dev/100) end},HVw={t="{HVa}/(1+{dev}/100)",f=function(v) return v.HVa/(1+v.dev/100) end}}},
},examples={
{name="Beispiel: 98.07 N, 0.248/0.252",target="HV",tu=0,vals={{"F",98.07,1},{"d1",0.248,1},{"d2",0.252,1}}},
{name="Frage4: 49.03 N, 0.198/0.202",target="HV",tu=0,vals={{"F",49.03,1},{"d1",0.198,1},{"d2",0.202,1}}},
{name="Frage5: 300 HV, d +10% -> HVa",target="HVa",tu=0,vals={{"HVw",300.0,1},{"f",1.1,1}}},
{name="Frage5: Abweichung %",target="dev",tu=0,vals={{"HVw",300.0,1},{"f",1.1,1}}},
{name="440 HV 30/20: Prüfkraft",target="F",tu=0,vals={{"Fkgf",30.0,1}}},
{name="210 HV 50/30: Prüfkraft",target="F",tu=0,vals={{"Fkgf",50.0,1}}},
{name="Rückw.: d bei 232 HV5",target="d",tu=0,vals={{"HV",232.0,1},{"F",49.03,1}}},
}},
{key="rockwell",name="Rockwell HRC/HRB/Super",theory="# Rockwell (Tiefendifferenzverfahren)\n- Misst bleibende Eindringtiefe tb (Brinell/Vickers: Grösse des Eindrucks). Direkt ablesbar, schnell, voll automatisierbar -> Serienprüfung.\n- Erfunden: Hugh M. und Stanley P. Rockwell (nicht verwandt), New Departure, Bristol USA, Patent 1914/1919.\n- Ablauf: 1 Prüfvorkraft F0 (98,07 N) -> Messuhr auf 0 (Bezugsebene, Rauheit/Spiel weg, wie Tara). 2 Zusatzkraft F1 langsam, ohne Stoss: F = F0+F1. 3 zurück auf F0 -> elastischer Anteil federt zurück, Anzeige = bleibende Tiefe tb.\n- Normal: Einheit 0,002 mm; HRC = 100 - tb/0,002; HRB = 130 - tb/0,002 (Kugel). Super: Einheit 0,001 mm; HR = 100 - tb/0,001 (Diamant und Kugel).\n- HRC-Skala 0..100 = 0,2 mm (eine Umdrehung). 130: Kugel-Eindrücke bis 0,26 mm bleiben positiv; Messuhr schwarz (Diamant) / rot (Kugel), 30 versetzt.\n- Diamantkegel 120°, Spitzenradius 0,2 mm. Kugeln Hartmetall 1/16\" (1,5875 mm), 1/8\", 1/4\", 1/2\". W = Hartmetall, S = Stahlkugel (75 HRBW).\n- Normal: F0 = 98,07 N; F = 588,4 (HRA, 60 kp) / 980,7 (HRB, 100 kp) / 1471 N (HRC, 150 kp).\n- Super: F0 = 29,42 N; F = 147,1 / 294,2 / 441,3 N; 15N/30N/45N Diamant (dünne Einsatzhärtung), 15T/30T/45T Kugel 1/16\" (dünnes Blech). Zahl = Gesamtkraft in kp.\n- Skalen: HRB Kugel 1/16\" 980,7; HRC Diamant 1471; HRA Diamant 588,4; HRD Diamant 980,7; HRE Kugel 1/8\" 980,7; HRF Kugel 1/16\" 588,4; HRG Kugel 1/16\" 1471; HRH Kugel 1/8\" 588,4; HRK Kugel 1/8\" 1471; alle F0 98,07 N (10 kp).\n- HRC: gehärteter/vergüteter Stahl. HRA: Hartmetall, einsatzgehärtet. HRB: Cu-Legierungen (Messing, Bronze), USA Stahl bis 686 N/mm².\n- Diamant nicht für Stahl < 785 N/mm² (≈20 HRC). HRB > 100 -> auf HRC wechseln.\n- Mindestdicke 10·tb, nach ISO bei Kugel 15·tb. Abstand >= 3x Eindruck, Rand >= 2,5x. Rundteile < 25 mm: Korrekturwert addieren (Eindruck oval).\n- Vorteile: direkt ablesbar, kein Mikroskop, Sekunden, automatisierbar, keine persönliche Einschätzung, weniger empfindlich auf Rauheit, kleiner Eindruck, günstig.\n- Nachteile: 1 µm = 0,5 HRC; Kraft nur 147,1..1471 N; Öl/Späne/nachgebender Tisch zählen als Tiefe (0,02 mm -> 10 HRC zu wenig); abgenutzter Diamant (Vergleichsplatte); Skalen nur ungefähr umrechenbar.\n- Varianten: Super-Rockwell; Anschlaghülse (Messbezug auf Prüffläche, a gegen b); Rockwell mit Brinell-Kugel/Kräften (unbehandelter Stahl); tragbare Geräte mit Messfuss.\n- 60 HRC ≠ 60 HRB (0,080 mm vs 0,140 mm). Klingen 55..66 HRC, Messing 55..93 HRB.\n- MC: Messung nach Wegnahme F1 -> elastische Rückfederung nicht mitmessen (B). Anschlaghülse -> Öl, Späne, Nachgeben (B).\n- Messingblech 1,2 mm, 60 HRB: tb=0,14, nötig 1,4 mm -> ungültig -> HR30T.\n",vars={
{key="tb",sym="tb",name="bleibende Eindringtiefe",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="HRC",sym="HRC",name="Diamant (HRC/HRA/HRD)",units={{"HRC",1.0}},du=1,default=nil,presets={}},
{key="HRB",sym="HRB",name="Kugel (HRB/E/F/G/H/K)",units={{"HRB",1.0}},du=1,default=nil,presets={}},
{key="HRN",sym="HRN",name="Super-Rockwell (N/T)",units={{"HR N/T",1.0}},du=1,default=nil,presets={}},
{key="smin",sym="smin",name="Mindestdicke 10·tb",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="smI",sym="smISO",name="Mindestdicke ISO Kugel 15·tb",units={{"mm",1.0},{"cm",10.0},{"m",1000.0},{"µm",0.001}},du=1,default=nil,presets={}},
{key="F",sym="F",name="Prüfgesamtkraft",units={{"N",1.0},{"kN",1000.0},{"MN",1000000.0}},du=1,default=nil,presets={{"HRC 1471",1471.0},{"HRA 588.4",588.4},{"HRB 980.7",980.7},{"15N/T 147.1",147.1},{"30N/T 294.2",294.2},{"45N/T 441.3",441.3}}},
{key="F0",sym="F0",name="Prüfvorkraft",units={{"N",1.0},{"kN",1000.0},{"MN",1000000.0}},du=1,default=nil,presets={{"Normal 98.07",98.07},{"Super 29.42",29.42}}},
{key="F1",sym="F1",name="Prüfzusatzkraft",units={{"N",1.0},{"kN",1000.0},{"MN",1000000.0}},du=1,default=nil,presets={}},
{key="Fkp",sym="Fkp",name="Kraft in kp",units={{"kp",1.0}},du=1,default=nil,presets={}},
},formulas={
{name="Rockwell Diamant (C,A,D)",main="HRC",kw="hrc diamant kegel",vars={"HRC","tb"},rhs=function(v) return 100-v.tb/0.002 end,sols={HRC={t="100-{tb}/0.002",f=function(v) return 100-v.tb/0.002 end},tb={t="(100-{HRC})*0.002",f=function(v) return (100-v.HRC)*0.002 end}}},
{name="Rockwell Kugel (B,E..K)",main="HRB",kw="hrb kugel",vars={"HRB","tb"},rhs=function(v) return 130-v.tb/0.002 end,sols={HRB={t="130-{tb}/0.002",f=function(v) return 130-v.tb/0.002 end},tb={t="(130-{HRB})*0.002",f=function(v) return (130-v.HRB)*0.002 end}}},
{name="Super-Rockwell (N,T)",main="HRN",kw="super rockwell 15n 30n 30t",vars={"HRN","tb"},rhs=function(v) return 100-v.tb/0.001 end,sols={HRN={t="100-{tb}/0.001",f=function(v) return 100-v.tb/0.001 end},tb={t="(100-{HRN})*0.001",f=function(v) return (100-v.HRN)*0.001 end}}},
{name="Mindestdicke 10·tb",main="smin",kw="mindestdicke",vars={"smin","tb"},rhs=function(v) return 10*v.tb end,sols={smin={t="10*{tb}",f=function(v) return 10*v.tb end},tb={t="{smin}/10",f=function(v) return v.smin/10 end}}},
{name="Mindestdicke ISO Kugel",main="smI",kw="iso",vars={"smI","tb"},rhs=function(v) return 15*v.tb end,sols={smI={t="15*{tb}",f=function(v) return 15*v.tb end},tb={t="{smI}/15",f=function(v) return v.smI/15 end}}},
{name="Gesamtkraft",main="F",kw="kraft vorkraft zusatzkraft",vars={"F","F0","F1"},rhs=function(v) return v.F0+v.F1 end,sols={F={t="{F0}+{F1}",f=function(v) return v.F0+v.F1 end},F0={t="{F}-{F1}",f=function(v) return v.F-v.F1 end},F1={t="{F}-{F0}",f=function(v) return v.F-v.F0 end}}},
{name="kp in N (g=9.81)",main="F",kw="kilopond",vars={"F","Fkp"},rhs=function(v) return v.Fkp*9.81 end,sols={F={t="{Fkp}*9.81",f=function(v) return v.Fkp*9.81 end},Fkp={t="{F}/9.81",f=function(v) return v.F/9.81 end}}},
},examples={
{name="Frage1a: Diamant, tb=0.076",target="HRC",tu=0,vals={{"tb",0.076,1}}},
{name="Frage1b: Kugel, tb=0.110",target="HRB",tu=0,vals={{"tb",0.11,1}}},
{name="Frage2a: tb bei 60 HRB",target="tb",tu=0,vals={{"HRB",60.0,1}}},
{name="Frage2b: Mindestdicke 60 HRB",target="smin",tu=0,vals={{"HRB",60.0,1}}},
{name="Frage3c: HR30N, tb=0.036",target="HRN",tu=0,vals={{"tb",0.036,1}}},
{name="Frage3b: F1 bei 30kp/3kp",target="F1",tu=0,vals={{"F",294.3,1},{"F0",29.43,1}}},
{name="Beispiel: Diamant tb=0.082",target="HRC",tu=0,vals={{"tb",0.082,1}}},
{name="Beispiel: Kugel tb=0.082",target="HRB",tu=0,vals={{"tb",0.082,1}}},
{name="Beispiel: Super tb=0.082",target="HRN",tu=0,vals={{"tb",0.082,1}}},
{name="Klinge 58 HRC: tb",target="tb",tu=0,vals={{"HRC",58.0,1}}},
{name="Zahnrad 60 HRC: Mindestdicke",target="smin",tu=0,vals={{"HRC",60.0,1}}},
}},
{key="elkorr",name="El.-chem. Korrosion & Schutz",theory="# Korrosion\n- Reaktion eines Werkstoffs mit seiner Umgebung, messbare Veränderung, beeinträchtigt Funktion (lat. corrodere = zerfressen). Bekannteste: Rosten (Oxidation von Eisen). Geologie: Zersetzung von Gestein; Medizin: Gewebe; Biokorrosion durch Lebewesen.\n- Chemisch oder elektrochemisch, beides Redoxreaktion (Oxidation = Elektronenabgabe, Reduktion = Aufnahme, immer gleichzeitig).\n# Elektrochemische Korrosion\n- 3 Bedingungen gleichzeitig: 2 Metalle mit unterschiedlichem Potential, Elektrolyt (leitende Flüssigkeit: Feuchte, Fingerabdruck, Salzwasser), elektrisch leitende Verbindung -> galvanisches Element.\n- Unedleres Metall (negativeres Potential) = Anode, gibt Elektronen ab, wird oxidiert, korrodiert. Edleres = Kathode, nimmt e- auf, geschützt.\n- Spannungsreihe: Mg -2,34; Al -1,67; Zn -0,76; Cr -0,71; Fe -0,44; Cd -0,40; Ni -0,25; Sn -0,14; Pb -0,12; H2 0; Cu +0,34; Ag +0,80; Au +1,42 V.\n- U = φedel - φunedel; grösser U -> stärkerer Strom. Fe/Cu: 0,78 V, Eisen korrodiert.\n- Rost: 4 Fe + 3 O2 + 6 H2O -> 4 Fe(OH)3, wandelt sich in Fe2O3·H2O (Rost); porös, nicht dicht -> durchrosten. Al-, Cu-Oxid dicht -> stoppt.\n- Redoxreaktion: Oxidation (Elektronenabgabe) und Reduktion (Elektronenaufnahme) laufen immer gleichzeitig ab.\n- Beispiele: Stahlschrauben in Kupferdachrinne, verzinktes an unverzinktes Rohr, Schiffsrumpf/Bronzepropeller, Cu-Al-Klemmen, erdverlegte Tanks/Pipelines, Autokarosserie Streusalz.\n- Einfluss: Feuchtigkeit, Salzgehalt, Temperatur, Potentialdifferenz, Flächenverhältnis (kleine unedle + grosse edle Fläche = schnell, lokal).\n- Bedeutung: Kosten (Eiffelturm dauernd in Renovation, 3 % der jährlich gewonnenen Metalle gehen verloren, 3..4 % BIP), Sicherheit (Hallenbad Uster 1985, 12 Tote; undichte Tanks), Funktion (EMV an Alu-Platte, Klemmen Cu/Stahl).\n# Korrosionsschutz\n- Passiv (Barriere): Farbanstrich, Pulver, Kunststoff, Ölfilm, metallische Überzüge (verzinken, verzinnen, verchromen, vernickeln, vergolden), Umwandlungsschichten (Phosphatieren, Eloxieren, Brünieren), Werkstoffwahl, Form/Konstruktion (Wasser ablaufen), isolieren, Chromstahl ab ca. 10,5 % Cr (selbstheilende Passivschicht).\n- Aktiv = kathodischer Korrosionsschutz KKS: Bauteil wird Kathode (keine Elektronenabgabe). Opferanode (Zn, Mg, Al; ohne Strom, muss ersetzt werden) / Fremdstromanode (Gleichspannung, Minus an Pipeline, Titan-Anode, wenige Volt, grosse Anlagen).\n- ACHTUNG: Einordnung der Opferanode uneinheitlich - in den Unterlagen «passiv», in der Fachliteratur «aktiv» (kathodischer Schutz).\n- Opferanode geeignet wenn E = E(Bauteil) - E(Opfer) > 0: Mg +1,90 V ok, Zn +0,32 V ok, Cu -0,78 V nein, Pb -0,32 V nein.\n- Zink im Kratzer: unedler -> wird Anode, Stahl bleibt heil. Edle Schicht (Cr, Ni) mit Kratzer: Stahl wird Anode -> schnell.\n- Duplex = Verzinkung + Beschichtung (Deckanstrich, Grundierung, Zink, Stahl). Galv. verzinkt 5..20 µm, feuerverzinkt 50..85 µm (ca. 450 °C, ISO 1461). Eloxal nur Alu und isoliert.\n- Wartung: Sichtprüfung, Schichtdicke (magnetinduktiv/Wirbelstrom), Gitterschnitt, Potentialmessung mit Referenzelektrode, Anoden tauschen. Norm DIN EN ISO 12944.\n- Praxis: Schiff (Zn/Mg-Anoden + Antifouling), Pipeline (Kunststoff + Fremdstrom), Brücke (feuerverzinkt), Auto (KTL + verzinkt), Boiler (Mg-Anode), Konservendose verzinnt, Kontakte vergoldet/verzinnt.\n- Gerätebau: Alu-Träger oxidiert -> isoliert (Erde weg), Kontaktstellen blank machen; Schraubenmaterial; Klemmen.\n- MC: aktiv = Fremdstromanode (C); Zink unedler (B); Stahlschraube in Cu korrodiert (C); Opferanode Zink (C); KKS: keine Elektronenabgabe am Bauteil (b).\n",vars={
{key="U",sym="U",name="Zellspannung (>0: läuft/geeignet)",units={{"V",1.0},{"mV",0.001}},du=1,default=nil,presets={}},
{key="phiK",sym="φK",name="Potential edel/Kathode/Bauteil",units={{"V",1.0}},du=1,default=nil,presets={{"Mg",-2.34},{"Al",-1.67},{"Zn",-0.76},{"Cr",-0.71},{"Fe/Stahl",-0.44},{"Cd",-0.4},{"Ni",-0.25},{"Sn",-0.14},{"Pb",-0.12},{"H2",0.0},{"Cu",0.34},{"Ag",0.8},{"Au",1.42}}},
{key="phiA",sym="φA",name="Potential unedel/Anode/Opfer",units={{"V",1.0}},du=1,default=nil,presets={{"Mg",-2.34},{"Al",-1.67},{"Zn",-0.76},{"Cr",-0.71},{"Fe/Stahl",-0.44},{"Cd",-0.4},{"Ni",-0.25},{"Sn",-0.14},{"Pb",-0.12},{"H2",0.0},{"Cu",0.34},{"Ag",0.8},{"Au",1.42}}},
{key="I",sym="I",name="Schutzstrom",units={{"A",1.0},{"mA",0.001}},du=1,default=nil,presets={}},
{key="j",sym="j",name="Schutzstromdichte",units={{"A/m²",1.0},{"mA/m²",0.001}},du=2,default=nil,presets={}},
{key="A",sym="A",name="Fläche",units={{"m²",1.0},{"cm²",0.0001},{"mm²",1e-06},{"dm²",0.01}},du=1,default=nil,presets={}},
{key="d",sym="d",name="Tankdurchmesser",units={{"m",1.0},{"cm",0.01},{"mm",0.001},{"km",1000.0},{"µm",1e-06}},du=1,default=nil,presets={}},
{key="h",sym="h",name="Tankhöhe",units={{"m",1.0},{"cm",0.01},{"mm",0.001},{"km",1000.0},{"µm",1e-06}},du=1,default=nil,presets={}},
{key="m",sym="m",name="Anodenmasse",units={{"g",1.0},{"kg",1000.0}},du=1,default=nil,presets={}},
{key="M",sym="M",name="Molare Masse",units={{"g/mol",1.0}},du=1,default=nil,presets={{"Zn",65.4},{"Mg",24.3},{"Al",27.0}}},
{key="t",sym="t",name="Zeit",units={{"s",1.0},{"h",3600.0},{"d",86400.0},{"a",31536000.0}},du=1,default=nil,presets={}},
{key="z",sym="z",name="Ladungszahl",units={{"1",1.0}},du=1,default=nil,presets={{"Zn 2",2.0},{"Mg 2",2.0},{"Al 3",3.0}}},
{key="Fc",sym="F",name="Faraday-Konstante",units={{"C/mol",1.0}},du=1,default=96485.0,presets={}},
{key="sz",sym="s",name="Schichtdicke Zink",units={{"µm",1.0},{"mm",1000.0}},du=1,default=nil,presets={}},
{key="vz",sym="v",name="Abtrag pro Jahr",units={{"µm/a",1.0}},du=1,default=nil,presets={}},
{key="tz",sym="tz",name="Lebensdauer Zinkschicht",units={{"a",1.0}},du=1,default=nil,presets={}},
},formulas={
{name="Zellspannung",main="U",kw="spannung potential galvanisch opferanode",vars={"U","phiK","phiA"},rhs=function(v) return v.phiK-v.phiA end,sols={U={t="{phiK}-{phiA}",f=function(v) return v.phiK-v.phiA end},phiK={t="{U}+{phiA}",f=function(v) return v.U+v.phiA end},phiA={t="{phiK}-{U}",f=function(v) return v.phiK-v.U end}}},
{name="Schutzstrom",main="I",kw="schutzstrom stromdichte",vars={"I","j","A"},rhs=function(v) return v.j*v.A end,sols={I={t="{j}*{A}",f=function(v) return v.j*v.A end},j={t="{I}/{A}",f=function(v) return v.I/v.A end},A={t="{I}/{j}",f=function(v) return v.I/v.j end}}},
{name="Mantelfläche Zylinder",main="A",kw="mantel tank",vars={"A","d","h"},rhs=function(v) return math.pi*v.d*v.h end,sols={A={t="pi*{d}*{h}",f=function(v) return math.pi*v.d*v.h end},d={t="{A}/(pi*{h})",f=function(v) return v.A/(math.pi*v.h) end},h={t="{A}/(pi*{d})",f=function(v) return v.A/(math.pi*v.d) end}}},
{name="Faraday (Anodenabtrag)",main="m",kw="faraday anode lebensdauer",vars={"m","M","I","t","z","Fc"},rhs=function(v) return v.M*v.I*v.t/(v.z*v.Fc) end,sols={m={t="{M}*{I}*{t}/({z}*{Fc})",f=function(v) return v.M*v.I*v.t/(v.z*v.Fc) end},t={t="{m}*{z}*{Fc}/({M}*{I})",f=function(v) return v.m*v.z*v.Fc/(v.M*v.I) end},I={t="{m}*{z}*{Fc}/({M}*{t})",f=function(v) return v.m*v.z*v.Fc/(v.M*v.t) end},M={t="{m}*{z}*{Fc}/({I}*{t})",f=function(v) return v.m*v.z*v.Fc/(v.I*v.t) end},z={t="{M}*{I}*{t}/({m}*{Fc})",f=function(v) return v.M*v.I*v.t/(v.m*v.Fc) end},Fc={t="{M}*{I}*{t}/({m}*{z})",f=function(v) return v.M*v.I*v.t/(v.m*v.z) end}}},
{name="Lebensdauer Zinkschicht",main="tz",kw="zink verzinkt jahre",vars={"tz","sz","vz"},rhs=function(v) return v.sz/v.vz end,sols={tz={t="{sz}/{vz}",f=function(v) return v.sz/v.vz end},sz={t="{tz}*{vz}",f=function(v) return v.tz*v.vz end},vz={t="{sz}/{tz}",f=function(v) return v.sz/v.tz end}}},
},examples={
{name="Frage2: Fe-Schraube in Cu",target="U",tu=0,vals={{"phiK",0.34,1},{"phiA",-0.44,1}}},
{name="Opferanode Mg für Stahl",target="U",tu=0,vals={{"phiK",-0.44,1},{"phiA",-2.34,1}}},
{name="Kupfer als 'Anode' (falsch)",target="U",tu=0,vals={{"phiK",-0.44,1},{"phiA",0.34,1}}},
{name="Boiler: Zink",target="U",tu=0,vals={{"phiK",-0.44,1},{"phiA",-0.76,1}}},
{name="Boiler: Blei",target="U",tu=0,vals={{"phiK",-0.44,1},{"phiA",-0.12,1}}},
{name="Brückenpfeiler 60 m², 20 mA/m²",target="I",tu=0,vals={{"A",60.0,1},{"j",20.0,2}}},
{name="Öltank d=4, h=6, 150 mA/m²",target="I",tu=0,vals={{"d",4.0,1},{"h",6.0,1},{"j",150.0,2}}},
{name="Zinkschicht 85 µm, 1.5 µm/a",target="tz",tu=0,vals={{"sz",85.0,1},{"vz",1.5,1}}},
{name="Zinkanode 2.5 kg, 50 mA -> t",target="t",tu=4,vals={{"m",2.5,2},{"I",50.0,2},{"M",65.4,1},{"z",2.0,1}}},
}},
{key="chkorr",name="Chemische Korrosion (Stöchiom.)",theory="# Chemische Korrosion\n- Direkte Reaktion Werkstoff + Medium (Gas, Säure, Lauge, Salzlösung), kein wässriger Elektrolyt nötig, keine räumlich getrennte Anode/Kathode. Fokus: Hochtemperatur-Oxidation (trockene Korrosion).\n- Elektrochemisch: räumlich getrennte Teilreaktionen, Elektrolyt verbindet. Beide Redox.\n- 4 Fe + 3 O2 -> 2 Fe2O3 (vereinfacht) -> Zunder (mehrere Eisenoxide). 4 Al + 3 O2 -> 2 Al2O3.\n- Schützende Schicht: dicht, zusammenhängend, haftfest, wächst langsam (Al2O3 auf Al, Cr2O3 auf Cr-Stahl). Schlecht: porös, rissig, platzt ab -> frisches Metall frei.\n- Heiz-/Abkühlzyklen: Metall und Oxid dehnen sich verschieden -> Spannungen, Risse, Abplatzen.\n- Einflüsse: Temperatur (schneller, Diffusion), Gase/Chemikalien (O2, Wasserdampf, Schwefel, Chlor), Legierung (Cr, Al helfen), Oberfläche/Konstruktion (rau, Risse, Spalten).\n- Anwendungen: Öfen/Wärmebehandlung (Zunder), Abgas/Motoren/Turbinen (Ni-Basis, Beschichtung, Kühlung), Chemie/Energie, Kontakte (Al2O3 isoliert -> Übergangswiderstand).\n- Begrenzen: Werkstoff passend, Schutzschicht, Betrieb (Spitzen/Zyklen), Konstruktion (Spalten vermeiden), überwachen.\n- Merksatz: Nicht jede Verfärbung ist gefährlich - kritisch wenn Schicht Sauerstoff nicht mehr zurückhält.\n- MC: schützende Schicht dicht und haftfest (B). Rechnung: 108 g Al = 4 mol -> 3 mol O2 = 96 g -> 204 g Al2O3.\n",vars={
{key="mMe",sym="m(Me)",name="Masse Metall",units={{"g",1.0},{"kg",1000.0}},du=1,default=nil,presets={}},
{key="MMe",sym="M(Me)",name="Molare Masse Metall",units={{"g/mol",1.0}},du=1,default=nil,presets={{"Al",27.0},{"Fe",55.85}}},
{key="nMe",sym="n(Me)",name="Stoffmenge Metall",units={{"mol",1.0}},du=1,default=nil,presets={}},
{key="nO2",sym="n(O2)",name="Stoffmenge O2 (= 3/4·n(Me))",units={{"mol",1.0}},du=1,default=nil,presets={}},
{key="MO2",sym="M(O2)",name="Molare Masse O2",units={{"g/mol",1.0}},du=1,default=32.0,presets={}},
{key="mO2",sym="m(O2)",name="Masse Sauerstoff",units={{"g",1.0},{"kg",1000.0}},du=1,default=nil,presets={}},
{key="mOx",sym="m(Oxid)",name="Masse Oxid",units={{"g",1.0},{"kg",1000.0}},du=1,default=nil,presets={}},
},formulas={
{name="Stoffmenge Metall",main="nMe",kw="mol stoffmenge",vars={"nMe","mMe","MMe"},rhs=function(v) return v.mMe/v.MMe end,sols={nMe={t="{mMe}/{MMe}",f=function(v) return v.mMe/v.MMe end},mMe={t="{nMe}*{MMe}",f=function(v) return v.nMe*v.MMe end},MMe={t="{mMe}/{nMe}",f=function(v) return v.mMe/v.nMe end}}},
{name="Verhältnis 4 Me : 3 O2",main="nO2",kw="verhaeltnis gleichung al fe",vars={"nO2","nMe"},rhs=function(v) return 0.75*v.nMe end,sols={nO2={t="0.75*{nMe}",f=function(v) return 0.75*v.nMe end},nMe={t="{nO2}/0.75",f=function(v) return v.nO2/0.75 end}}},
{name="Masse O2",main="mO2",kw="sauerstoff",vars={"mO2","nO2","MO2"},rhs=function(v) return v.nO2*v.MO2 end,sols={mO2={t="{nO2}*{MO2}",f=function(v) return v.nO2*v.MO2 end},nO2={t="{mO2}/{MO2}",f=function(v) return v.mO2/v.MO2 end},MO2={t="{mO2}/{nO2}",f=function(v) return v.mO2/v.nO2 end}}},
{name="Massenerhaltung",main="mOx",kw="oxid masse",vars={"mOx","mMe","mO2"},rhs=function(v) return v.mMe+v.mO2 end,sols={mOx={t="{mMe}+{mO2}",f=function(v) return v.mMe+v.mO2 end},mMe={t="{mOx}-{mO2}",f=function(v) return v.mOx-v.mO2 end},mO2={t="{mOx}-{mMe}",f=function(v) return v.mOx-v.mMe end}}},
},examples={
{name="108 g Al -> m(O2)",target="mO2",tu=0,vals={{"mMe",108.0,1},{"MMe",27.0,1}}},
{name="108 g Al -> m(Al2O3)",target="mOx",tu=0,vals={{"mMe",108.0,1},{"MMe",27.0,1}}},
}},
{key="piezo",name="Piezoeffekt",theory="# Piezoeffekt (piezein = drücken)\n- Direkt: mechanisch -> elektrisch (Kraft -> Ladung): Sensoren, Zünder, Energy Harvesting. Invers: elektrisch -> mechanisch (Spannung -> Verformung): Aktoren, Ultraschallsender, Präzisionsantriebe.\n- 1880 Brüder Jacques und Pierre Curie (Turmalin, Quarz, Topas, Rohrzucker, Seignettesalz); 1881 Lippmann sagt inversen Effekt voraus; 1917 Langevin Ultraschall U-Boot-Ortung.\n- Bedingung: Elementarzelle OHNE Symmetriezentrum. 32 Punktgruppen, 21 ohne Zentrum, 20 piezoelektrisch (Ausnahme kubisch 432). Ladungsschwerpunkte verschieben sich -> Dipol.\n- Vorzeichen der Ladung folgt Kraftrichtung (Druck/Zug).\n- Q = d11·F (unabhängig von Abmessungen); U = Q/C -> Kabelkapazität verfälscht Spannung -> Ladungsverstärker (Patent 1950 Walter P. Kistler).\n- Invers: E = U/h; Δl = d33·E·h = d33·U (h kürzt sich); Stapel: Δl = n·d33·U (elektrisch parallel, mechanisch in Reihe).\n- FBlock = k·Δl0 (100 N/µm·8 µm = 800 N); max. Arbeit in der Mitte: 400 N·4 µm = 1,6 mJ. Auf Arbeitspunkt auslegen, nicht Maximalhub.\n- PI P-885.11: 5x5x9 mm, 6,5 µm (0..100 V), 8 µm (120 V), 800 N, 100 N/µm, 0,6 µF, 135 kHz, -40..150 °C. Ansprechzeit < 10 µs.\n- Quarz SiO2: trigonal, Punktgruppe 32, piezo- aber nicht ferroelektrisch, keine Polung, altert nicht, d11 = 2,3 pC/N, εr 4,5, Qm 10^4..10^5, Grenze 573 °C (α-β-Umwandlung).\n- PZT Pb(Zr,Ti)O3: Perowskit ABO3, über TC kubisch (kein Effekt), darunter tetragonal/rhomboedrisch; morphotrope Phasengrenze Zr/Ti = 52/48; Polung ca. 2 kV/mm bei erhöhter Temperatur; Werte erst 24 h nach Polung; über TC irreversibel verloren -> Tbetrieb <= 0,5·TC; d33 265..600 pC/N; εr 1200..3400; TC 185..350 °C; k33 0,62..0,76 (k² ≈ 0,5), Quarz k ≈ 0,1 (1 %).\n- PVDF: g33 = -330·10^-3 Vm/N (17x PZT-5H), εr 12; 80 °C Einsatzgrenze. g = d/(ε0·εr). 1 pC/N = 1 pm/V.\n- Merksatz: Quarz misst, PZT bewegt, PVDF hört. Faktor PZT/Quarz ≈ 260.\n- Direkt-Anwendungen: Zünder (≈3 kV/mm -> 3 mm ≈ 9 kV, 0,1..1 mJ), Kraftsensor Kistler 9001C (0..6 kN, -4,1 pC/N = 2 Quarzscheiben parallel, >170 kHz), Beschleunigung PCB 352C33 (100 mV/g, ±50 g, keine statische Beschleunigung!), Klopfsensor Bosch KS4-P (3..25 kHz, 26 mV/g), Mikrofon/Tonabnehmer PVDF, Energy Harvesting (>2 mW bei 60 Hz, 0,5 g).\n- Invers: Common-Rail-Injektor (Hub ≈30 µm, 125..160 V, < 1 ms, 2700 bar, 10 Einspritzungen), Ultraschall (hartes PZT, Qm 500..1000, Langevin, Reinigung 28..120 kHz, Medizin 1..46 MHz), Ultraschallmotor (Autofokus, ≈30 kHz), Nanopositionierung (1 mV -> 0,4 pm, Rastertunnelmikroskop), Inkjet (1,5 pl, 50000 Tropfen/s).\n- Beide: Ultraschall-Abstandssensor (sendet invers, empfängt direkt), Quarzoszillator (Mitkopplung, 32768 Hz = 2^15, 15 Teiler -> 1 Hz, ±20 ppm ≈ 1,7 s/Tag).\n- Prüfung: a Ja b Nein (invers) c Ja d Ja. Zuordnung: Klopf S, Zünder S, Inkjet A, Ultraschall B, RTM A, Injektor I, Quarzuhr B, Schwingungsüberwachung D. MC: A, C, D richtig. Werkstoff: A Quarz, B PZT, c Ja (neu polen).\n",vars={
{key="Q",sym="Q",name="Ladung",units={{"C",1.0},{"pC",1e-12},{"nC",1e-09},{"µC",1e-06}},du=2,default=nil,presets={}},
{key="dc",sym="d",name="Ladungskonstante d11/d33",units={{"C/N",1.0},{"pC/N",1e-12},{"pm/V",1e-12}},du=2,default=nil,presets={{"Quarz d11",2.3e-12},{"LiNbO3",6e-12},{"PVDF",3.3e-11},{"BaTiO3",1.91e-10},{"PIC181 hart",2.65e-10},{"PZT-4 hart",2.89e-10},{"PIC255 weich",4e-10},{"PZT-5H",5.93e-10},{"PIC153",6e-10},{"Kistler 9001C",4.1e-12}}},
{key="F",sym="F",name="Kraft",units={{"N",1.0},{"kN",1000.0},{"MN",1000000.0}},du=1,default=nil,presets={}},
{key="C",sym="C",name="Kapazität",units={{"F",1.0},{"pF",1e-12},{"nF",1e-09},{"µF",1e-06}},du=2,default=nil,presets={}},
{key="U",sym="U",name="Spannung",units={{"V",1.0},{"mV",0.001},{"kV",1000.0}},du=1,default=nil,presets={}},
{key="dl",sym="Δl",name="Hub / Längenänderung",units={{"m",1.0},{"µm",1e-06},{"nm",1e-09},{"pm",1e-12},{"mm",0.001}},du=2,default=nil,presets={}},
{key="n",sym="n",name="Anzahl Schichten (1 = Einzel)",units={{"1",1.0}},du=1,default=1.0,presets={}},
{key="Ef",sym="E",name="el. Feldstärke",units={{"V/m",1.0},{"V/mm",1000.0},{"kV/mm",1000000.0}},du=3,default=nil,presets={}},
{key="h",sym="h",name="Dicke Element",units={{"m",1.0},{"mm",0.001},{"µm",1e-06}},du=2,default=nil,presets={}},
{key="FB",sym="FBlock",name="Blockierkraft",units={{"N",1.0},{"kN",1000.0},{"MN",1000000.0}},du=1,default=nil,presets={}},
{key="kT",sym="k",name="Steifigkeit",units={{"N/m",1.0},{"N/µm",1000000.0}},du=2,default=nil,presets={}},
{key="dl0",sym="Δl0",name="Leerlaufhub",units={{"m",1.0},{"µm",1e-06}},du=2,default=nil,presets={}},
{key="W",sym="W",name="Arbeit",units={{"J",1.0},{"mJ",0.001}},du=2,default=nil,presets={}},
{key="Fa",sym="Fa",name="Kraft im Arbeitspunkt",units={{"N",1.0},{"kN",1000.0},{"MN",1000000.0}},du=1,default=nil,presets={}},
{key="sa",sym="sa",name="Weg im Arbeitspunkt",units={{"m",1.0},{"µm",1e-06}},du=2,default=nil,presets={}},
{key="hst",sym="hst",name="Stapelhöhe",units={{"m",1.0},{"mm",0.001}},du=2,default=nil,presets={}},
{key="hs",sym="hs",name="Schichtdicke",units={{"m",1.0},{"mm",0.001},{"µm",1e-06}},du=2,default=nil,presets={}},
{key="rel",sym="εrel",name="relative Dehnung",units={{"1",1.0},{"%",0.01}},du=2,default=nil,presets={}},
{key="mS",sym="m",name="seismische Masse",units={{"kg",1.0},{"g",0.001}},du=1,default=nil,presets={}},
{key="a",sym="a",name="Beschleunigung",units={{"m/s²",1.0}},du=1,default=nil,presets={}},
{key="TC",sym="TC",name="Curie-Temperatur",units={{"°C",1.0}},du=1,default=nil,presets={}},
{key="Tmax",sym="Tmax",name="max. Betriebstemperatur",units={{"°C",1.0}},du=1,default=nil,presets={}},
{key="fq",sym="f",name="Quarzfrequenz",units={{"Hz",1.0},{"kHz",1000.0}},du=1,default=32768.0,presets={}},
{key="nt",sym="nT",name="Anzahl Teilerstufen",units={{"1",1.0}},du=1,default=nil,presets={}},
{key="fo",sym="fout",name="Ausgangsfrequenz",units={{"Hz",1.0}},du=1,default=nil,presets={}},
},formulas={
{name="Direkter Effekt (Ladung)",main="Q",kw="direkt sensor ladung",vars={"Q","dc","F"},rhs=function(v) return v.dc*v.F end,sols={Q={t="{dc}*{F}",f=function(v) return v.dc*v.F end},dc={t="{Q}/{F}",f=function(v) return v.Q/v.F end},F={t="{Q}/{dc}",f=function(v) return v.Q/v.dc end}}},
{name="Spannung am Sensor",main="U",kw="spannung kapazitaet kabel",vars={"U","Q","C"},rhs=function(v) return v.Q/v.C end,sols={U={t="{Q}/{C}",f=function(v) return v.Q/v.C end},Q={t="{U}*{C}",f=function(v) return v.U*v.C end},C={t="{Q}/{U}",f=function(v) return v.Q/v.U end}}},
{name="Inverser Effekt / Stapel",main="dl",kw="invers aktor hub stapel",vars={"dl","n","dc","U"},rhs=function(v) return v.n*v.dc*v.U end,sols={dl={t="{n}*{dc}*{U}",f=function(v) return v.n*v.dc*v.U end},n={t="{dl}/({dc}*{U})",f=function(v) return v.dl/(v.dc*v.U) end},dc={t="{dl}/({n}*{U})",f=function(v) return v.dl/(v.n*v.U) end},U={t="{dl}/({n}*{dc})",f=function(v) return v.dl/(v.n*v.dc) end}}},
{name="Feldstärke",main="Ef",kw="feld",vars={"Ef","U","h"},rhs=function(v) return v.U/v.h end,sols={Ef={t="{U}/{h}",f=function(v) return v.U/v.h end},U={t="{Ef}*{h}",f=function(v) return v.Ef*v.h end},h={t="{U}/{Ef}",f=function(v) return v.U/v.Ef end}}},
{name="Blockierkraft",main="FB",kw="blockierkraft steifigkeit",vars={"FB","kT","dl0"},rhs=function(v) return v.kT*v.dl0 end,sols={FB={t="{kT}*{dl0}",f=function(v) return v.kT*v.dl0 end},kT={t="{FB}/{dl0}",f=function(v) return v.FB/v.dl0 end},dl0={t="{FB}/{kT}",f=function(v) return v.FB/v.kT end}}},
{name="Arbeit im Arbeitspunkt",main="W",kw="arbeit",vars={"W","Fa","sa"},rhs=function(v) return v.Fa*v.sa end,sols={W={t="{Fa}*{sa}",f=function(v) return v.Fa*v.sa end},Fa={t="{W}/{sa}",f=function(v) return v.W/v.sa end},sa={t="{W}/{Fa}",f=function(v) return v.W/v.Fa end}}},
{name="Stapelhöhe",main="hst",kw="stapel hoehe",vars={"hst","n","hs"},rhs=function(v) return v.n*v.hs end,sols={hst={t="{n}*{hs}",f=function(v) return v.n*v.hs end},n={t="{hst}/{hs}",f=function(v) return v.hst/v.hs end},hs={t="{hst}/{n}",f=function(v) return v.hst/v.n end}}},
{name="Relative Dehnung",main="rel",kw="dehnung",vars={"rel","dl","hst"},rhs=function(v) return v.dl/v.hst end,sols={rel={t="{dl}/{hst}",f=function(v) return v.dl/v.hst end},dl={t="{rel}*{hst}",f=function(v) return v.rel*v.hst end},hst={t="{dl}/{rel}",f=function(v) return v.dl/v.rel end}}},
{name="Beschleunigungssensor F=m·a",main="F",kw="beschleunigung",vars={"F","mS","a"},rhs=function(v) return v.mS*v.a end,sols={F={t="{mS}*{a}",f=function(v) return v.mS*v.a end},mS={t="{F}/{a}",f=function(v) return v.F/v.a end},a={t="{F}/{mS}",f=function(v) return v.F/v.mS end}}},
{name="Betriebsgrenze PZT",main="Tmax",kw="curie temperatur",vars={"Tmax","TC"},rhs=function(v) return 0.5*v.TC end,sols={Tmax={t="0.5*{TC}",f=function(v) return 0.5*v.TC end},TC={t="{Tmax}/0.5",f=function(v) return v.Tmax/0.5 end}}},
{name="Frequenzteiler Uhr",main="fo",kw="uhr quarz 32768",vars={"fo","fq","nt"},rhs=function(v) return v.fq/2^v.nt end,sols={fo={t="{fq}/2^{nt}",f=function(v) return v.fq/2^v.nt end},fq={t="{fo}*2^{nt}",f=function(v) return v.fo*2^v.nt end},nt={t="log({fq}/{fo})/log(2)",f=function(v) return math.log(v.fq/v.fo)/math.log(2) end}}},
},examples={
{name="Quarz: d=2.3pC/N, F=100N -> Q",target="Q",tu=0,vals={{"dc",2.3,2},{"F",100.0,1}}},
{name="... U bei C=10 pF",target="U",tu=0,vals={{"dc",2.3,2},{"F",100.0,1},{"C",10.0,2}}},
{name="... U bei C=20 pF (Kabel)",target="U",tu=0,vals={{"dc",2.3,2},{"F",100.0,1},{"C",20.0,2}}},
{name="Einzelelement 600pm/V, 100V",target="dl",tu=0,vals={{"n",1.0,1},{"dc",600.0,3},{"U",100.0,1}}},
{name="Stapel 200 Schichten, 100 V",target="dl",tu=0,vals={{"n",200.0,1},{"dc",600.0,3},{"U",100.0,1}}},
{name="Blockierkraft 100 N/µm, 8 µm",target="FB",tu=0,vals={{"kT",100.0,2},{"dl0",8.0,2}}},
{name="Arbeit 400 N über 4 µm",target="W",tu=0,vals={{"Fa",400.0,1},{"sa",4.0,2}}},
{name="Stapelhöhe 200 x 0.1 mm",target="hst",tu=0,vals={{"n",200.0,1},{"hs",0.1,2}}},
{name="Nanopos.: 400 pm/V, 1 mV",target="dl",tu=4,vals={{"n",1.0,1},{"dc",400.0,3},{"U",1.0,2}}},
{name="Uhr: Teilerstufen 32768->1Hz",target="nt",tu=0,vals={{"fq",32768.0,1},{"fo",1.0,1}}},
}},
{key="elwerk",name="Leiter-, Lot- & Isolierstoffe",theory="# Einteilung\n- Leiter-, Kontakt-, Lot-, Halbleiter-, Isolier-, Widerstands- und Verbundwerkstoffe.\n# Kontaktwerkstoffe\n- Anforderungen: kleiner Übergangswiderstand, mechanische Härte und Zähigkeit, Abbrand- und Oxidationsbeständigkeit.\n- Cu: gute Leitfähigkeit, oxidiert. Ni: verbessert Abbrand-/Verschweisseigenschaften. Ag: beste Leitfähigkeit, reagiert mit Schwefel. Au: kleine Ströme, teuer, korrosionsfest. Pt-Ir: sehr abriebfest, chemisch beständig. W: sehr hart, hoher Schmelzpunkt, abbrandfest.\n# Lote\n- Das Lot schmilzt, die Bauteile nicht.\n- Weichlöten < 450 °C (typ. 180-330 °C): Sn-Pb bzw. bleifrei Sn-Ag-Cu, Sn-Cu; schmale Lötfuge 0,1-0,2 mm, saubere Oberfläche, Flussmittel.\n- Hartlöten > 450 °C: Cu-Zn-Ag-Legierungen, höhere Festigkeit und Korrosionsbeständigkeit.\n- Eutektikum: Legierung mit tiefstem, scharfem Schmelzpunkt (Sn63Pb37: 183 °C).\n# RoHS\n- Restriction of Hazardous Substances (EU-Richtlinie 2011/65/EU): beschränkt Pb, Hg, Cd, Cr(VI), PBB, PBDE (+4 Phthalate).\n- Folgen fürs Weichlöten: bleifreies Lot (SAC ca. 217-221 °C statt 183 °C) -> höhere Löttemperatur (Belastung für Bauteile/Leiterplatte), schlechtere Benetzung, mattere Lötstellen, Whisker-Gefahr, engeres Prozessfenster.\n# Reflow-Löten (Phasen)\n- 1 Lotpaste per Schablone drucken. 2 SMD-Bauteile bestücken. 3 Vorheizen (langsam, ca. 1-3 K/s). 4 Halten/Soak (ca. 150-200 °C, Flussmittel aktivieren, Temperaturausgleich). 5 Reflow/Peak (über Liquidus, bleifrei ca. 235-250 °C, Lot schmilzt, Bauteile richten sich aus). 6 Abkühlen (kontrolliert, Lot erstarrt). Zweite Seite danach gleich.\n# Halbleiter\n- Leitfähigkeit zwischen Metall und Isolator, steigt mit Temperatur und Licht (Si, Ge). R = ρ·l/A.\n# Isolierstoffe\n- Verhindern Stromfluss, schützen vor Kurzschluss; fest, flüssig, gasförmig.\n- Isolationswiderstand R = ρ·l/A. Durchschlagfestigkeit Ed = U/d in kV/mm. Kapazität C = ε0·εr·A/d, ε0 = 8,854·10^-12 F/m; εr = Fähigkeit, Ladung zu speichern.\n- Organische Isolierstoffe (Papier, Gummi, Textilien) heute oft durch Kunststoffe ersetzt. Papier: 0,6-1,4 g/cm³, ca. 10 kV/mm (Kondensator-, Kabelisolation). Gummi: ca. 1 g/cm³, ca. 25 kV/mm (bewegliche Leitungen).\n",vars={
{key="R",sym="R",name="Widerstand",units={{"Ω",1.0},{"kΩ",1000.0},{"MΩ",1000000.0},{"mΩ",0.001}},du=1,default=nil,presets={}},
{key="rhoe",sym="ρ",name="spez. Widerstand",units={{"Ω·mm²/m",1.0},{"Ω·m",1000000.0},{"µΩ·m",1.0}},du=1,default=nil,presets={{"Kupfer",0.0178},{"Aluminium",0.0278},{"Silber",0.016},{"Gold",0.022}}},
{key="l",sym="l",name="Leiterlänge",units={{"m",1.0},{"km",1000.0},{"cm",0.01},{"mm",0.001}},du=1,default=nil,presets={}},
{key="A",sym="A",name="Querschnitt",units={{"mm²",1.0},{"cm²",100.0},{"m²",1000000.0}},du=1,default=nil,presets={}},
{key="Ed",sym="Ed",name="Durchschlagfestigkeit",units={{"kV/mm",1.0},{"V/mm",0.001},{"kV/cm",0.1}},du=1,default=nil,presets={{"Papier ca.",10.0},{"Gummi ca.",25.0},{"Luft ca.",3.0}}},
{key="U",sym="U",name="Spannung",units={{"kV",1.0},{"V",0.001}},du=1,default=nil,presets={}},
{key="d",sym="d",name="Dicke Isolierung / Abstand",units={{"mm",1.0},{"µm",0.001},{"cm",10.0}},du=1,default=nil,presets={}},
{key="C",sym="C",name="Kapazität",units={{"F",1.0},{"pF",1e-12},{"nF",1e-09},{"µF",1e-06}},du=2,default=nil,presets={}},
{key="e0",sym="ε0",name="el. Feldkonstante",units={{"F/m",1.0}},du=1,default=8.854e-12,presets={}},
{key="er",sym="εr",name="Permittivitätszahl",units={{"1",1.0}},du=1,default=nil,presets={{"Luft",1.0},{"Papier ca.",2.5},{"Glimmer ca.",6.0},{"PVC ca.",3.5}}},
{key="Ap",sym="Ap",name="Plattenfläche",units={{"m²",1.0},{"cm²",0.0001},{"mm²",1e-06}},du=2,default=nil,presets={}},
{key="dp",sym="dp",name="Plattenabstand",units={{"m",1.0},{"mm",0.001},{"µm",1e-06}},du=2,default=nil,presets={}},
{key="m",sym="m",name="Masse",units={{"g",1.0},{"kg",1000.0}},du=1,default=nil,presets={}},
{key="Vol",sym="V",name="Volumen",units={{"cm³",1.0},{"dm³",1000.0},{"m³",1000000.0}},du=1,default=nil,presets={}},
{key="rho",sym="ρm",name="Dichte",units={{"g/cm³",1.0},{"kg/dm³",1.0},{"kg/m³",0.001}},du=1,default=nil,presets={}},
},formulas={
{name="Leiterwiderstand",main="R",kw="widerstand leiter halbleiter isolation",vars={"R","rhoe","l","A"},rhs=function(v) return v.rhoe*v.l/v.A end,sols={R={t="{rhoe}*{l}/{A}",f=function(v) return v.rhoe*v.l/v.A end},rhoe={t="{R}*{A}/{l}",f=function(v) return v.R*v.A/v.l end},l={t="{R}*{A}/{rhoe}",f=function(v) return v.R*v.A/v.rhoe end},A={t="{rhoe}*{l}/{R}",f=function(v) return v.rhoe*v.l/v.R end}}},
{name="Durchschlagfestigkeit",main="Ed",kw="durchschlag isolierstoff",vars={"Ed","U","d"},rhs=function(v) return v.U/v.d end,sols={Ed={t="{U}/{d}",f=function(v) return v.U/v.d end},U={t="{Ed}*{d}",f=function(v) return v.Ed*v.d end},d={t="{U}/{Ed}",f=function(v) return v.U/v.Ed end}}},
{name="Kapazität Plattenkondensator",main="C",kw="permittivitaet kondensator dielektrikum",vars={"C","e0","er","Ap","dp"},rhs=function(v) return v.e0*v.er*v.Ap/v.dp end,sols={C={t="{e0}*{er}*{Ap}/{dp}",f=function(v) return v.e0*v.er*v.Ap/v.dp end},er={t="{C}*{dp}/({e0}*{Ap})",f=function(v) return v.C*v.dp/(v.e0*v.Ap) end},Ap={t="{C}*{dp}/({e0}*{er})",f=function(v) return v.C*v.dp/(v.e0*v.er) end},dp={t="{e0}*{er}*{Ap}/{C}",f=function(v) return v.e0*v.er*v.Ap/v.C end},e0={t="{C}*{dp}/({er}*{Ap})",f=function(v) return v.C*v.dp/(v.er*v.Ap) end}}},
{name="Dichte",main="rho",kw="dichte masse volumen",vars={"rho","m","Vol"},rhs=function(v) return v.m/v.Vol end,sols={rho={t="{m}/{Vol}",f=function(v) return v.m/v.Vol end},m={t="{rho}*{Vol}",f=function(v) return v.rho*v.Vol end},Vol={t="{m}/{rho}",f=function(v) return v.m/v.rho end}}},
},examples={
{name="Cu-Leitung 100 m, 1.5 mm²",target="R",tu=0,vals={{"rhoe",0.0178,1},{"l",100.0,1},{"A",1.5,1}}},
{name="Isolierung: U=75 V, Ed=15 kV/mm -> d",target="d",tu=0,vals={{"U",75.0,2},{"Ed",15.0,1}}},
{name="Plattenkondensator 1 cm², 0.1 mm, εr=2.5",target="C",tu=2,vals={{"er",2.5,1},{"Ap",1.0,2},{"dp",0.1,2}}},
}},
{key="haerte",name="Härteprüfung Vergleich & Mohs",theory="# Vergleich der Härteprüfverfahren\n- Brinell HB: Stahlkugel/Hartmetallkugel; genau, reproduzierbar; nur weiche und mittelharte; geglühter/vergüteter Stahl, Leicht-, Schwermetalle.\n- Vickers HV: Diamantpyramide; dünne Schichten, Gefügebestandteile; mittelharte und harte; gehärtete Oberflächen.\n- Rockwell HRC: Diamantkegel; direkte Anzeige; mittelharte und harte; gehärteter Stahl.\n- Rockwell HRB: Stahlkugel; direkte Anzeige; nur weiche; Sinterwerkstoffe, Leichtmetalle.\n- Umrechnung zwischen Verfahren nur ungefähr möglich (Tabellen).\n- Kurz: Brinell = grobkörnig/weich + Rm; Vickers = universell, dünn, Labor; Rockwell = schnell, Serie.\n- Brinell/Vickers messen Grösse (Durchmesser/Diagonale), Rockwell die Tiefe.\n# Mohs (Ritzhärte, Mineralien)\n- Wachs 0,1; Graphit 0,8; Talk 1; Weichholz 1,2; Soda 1,3; Eis 1,5; Blei 1,5; Hartholz 1,7; Gips 2; Schwefel 2; Al 2; Sn 2; Zn 2; Fingernagel 2,1; Bernstein 2,3; Steinsalz 2,5; Cu 2,8; Au 2,8; Ag 2,8; Kalkspat 3; Marmor 3,5; Messing 3,5; Kalkstein/Ni 3,8; Flussspat 4; Platin 4,3; Stahl weich 4,5; Apatit 5; Opal 5,4; Fensterglas 5,5; Feldspat 6; Pyrit 6,3; Stahl hart 6,5; Quarz 7; Granit 7; Feuerstein 7; Topas 8; Korund 9; Karborundum 9,5; Diamant 10.\n- Mit Fingernagel ritzbar bis ca. 2,1; mit Messer bis ca. 5,5; darüber Schleifmittel.\n- Härte: Verschleiss (Brillengläser, Zahnräder), Werkzeugschneiden bleiben scharf.\n",vars={
},formulas={
},examples={
}},
}

-- ===================================================================
-- WZT Formelrechner – Kern (Engine + Oberfläche), Lua 5.1 / TI-Nspire
-- ===================================================================
local W, H = 318, 212
local SIG = 3                    -- signifikante Stellen (Einstellung)
local STACK = {}                 -- Bildschirm-Stapel
local CS = {}                    -- Rechner-Zustand pro Thema

-- ---------------------------------------------------------- Helfer
local function log10(x) return math.log(x) / math.log(10) end
local function ubs(s)            -- letztes UTF-8 Zeichen löschen
  local i = #s
  while i > 0 do
    local c = s:byte(i)
    if c < 0x80 or c >= 0xC0 then return s:sub(1, i - 1) end
    i = i - 1
  end
  return ""
end
local function norm(s)
  s = s:lower()
  s = s:gsub("ä", "a"):gsub("ö", "o"):gsub("ü", "u"):gsub("Ä", "a"):gsub("Ö", "o"):gsub("Ü", "u")
  return s
end
local function isnum(x) return type(x) == "number" and x == x and x ~= math.huge and x ~= -math.huge end

function fmtsig(x, n)
  if x ~= x then return "n.def." end
  if x == math.huge then return "∞" elseif x == -math.huge then return "-∞" end
  if x == 0 then return "0" end
  local sg = ""
  if x < 0 then sg = "-"; x = -x end
  local e = math.floor(log10(x) + 1e-12)
  local p = 10 ^ (n - 1)
  local m = math.floor(x / 10 ^ e * p + 0.5) / p
  if m >= 10 then m = m / 10; e = e + 1 end
  if e >= -3 and e <= 5 then
    local dec = n - 1 - e
    if dec < 0 then dec = 0 end
    return sg .. string.format("%." .. dec .. "f", m * 10 ^ e)
  end
  return sg .. string.format("%." .. (n - 1) .. "f", m) .. "E" .. e
end
function fmtin(x)                -- Eingabewerte ohne Präzisionsverlust
  local s = string.format("%.6g", x)
  s = s:gsub("e([%+%-])0*(%d+)", function(sg, d) return "E" .. (sg == "-" and "-" or "") .. d end)
  return s
end

-- ---------------------------------------------------------- Zahlen-Parser
function parseNum(s)
  s = s:gsub("ᴇ", "E"):gsub("−", "-"):gsub("·", "*"):gsub("²", "^2"):gsub("³", "^3"):gsub(",", "."):gsub("π", "p"):gsub("×", "*"):gsub("÷", "/"):gsub("%s", "")
  s = s:gsub("pi", "p")
  if s == "" then return nil end
  local pos = 1
  local expr
  local function pk() return s:sub(pos, pos) end
  local function number()
    local a, b = s:find("^%d*%.?%d*", pos)
    local str = s:sub(a, b)
    if str == "" or str == "." then error("zahl") end
    pos = b + 1
    local a2, b2 = s:find("^[Ee][%+%-]?%d+", pos)
    if a2 then str = str .. s:sub(a2, b2); pos = b2 + 1 end
    return tonumber(str)
  end
  local unary
  local function primary()
    local c = pk()
    if c == "(" then
      pos = pos + 1
      local v = expr()
      if pk() ~= ")" then error("klammer") end
      pos = pos + 1
      return v
    elseif c == "p" then pos = pos + 1; return math.pi
    elseif s:sub(pos, pos + 4) == "sqrt(" then
      pos = pos + 5
      local v = expr()
      if pk() ~= ")" then error("klammer") end
      pos = pos + 1
      return math.sqrt(v)
    end
    return number()
  end
  local function power()
    local b = primary()
    if pk() == "^" then pos = pos + 1; return b ^ unary() end
    return b
  end
  unary = function()
    if pk() == "-" then pos = pos + 1; return -unary() end
    if pk() == "+" then pos = pos + 1; return unary() end
    return power()
  end
  local function term()
    local v = unary()
    while true do
      local c = pk()
      if c == "*" then pos = pos + 1; v = v * unary()
      elseif c == "/" then pos = pos + 1; v = v / unary()
      elseif c == "(" or c == "p" then v = v * unary()
      else break end
    end
    return v
  end
  expr = function()
    local v = term()
    while true do
      local c = pk()
      if c == "+" then pos = pos + 1; v = v + term()
      elseif c == "-" then pos = pos + 1; v = v - term()
      else break end
    end
    return v
  end
  local ok, v = pcall(expr)
  if not ok or pos <= #s or not isnum(v) then return nil end
  return v
end

-- ---------------------------------------------------------- Themen-Index
local VARS = {}
for _, t in ipairs(TOPICS) do
  VARS[t.key] = {}
  for i, v in ipairs(t.vars) do VARS[t.key][v.key] = v; v.idx = i end
end
local function bu(v)             -- Basiseinheit (leer für dimensionslos)
  local u = v.units[1][1]
  if u == "1" then return "" end
  return u
end

-- ---------------------------------------------------------- Formel-Darstellung
local function dispOps(tpl)
  local s = tpl
  s = s:gsub("%*", "·"):gsub("%+", " + "):gsub("%-", " - ")
  s = s:gsub("%^2", "²"):gsub("%^3", "³")
  s = s:gsub("sqrt%(", "√("):gsub("log%(", "ln(")
  s = s:gsub("([A-Za-z]+)", function(w) if w == "pi" then return "π" end end)
  s = s:gsub("%( %- ", "(-")
  return s
end
function disp(tpl, t)
  local s = dispOps(tpl)
  s = s:gsub("{(%w+)}", function(k) return VARS[t.key][k].sym end)
  return s
end
local function subst(tpl, t, K, given)
  local s = tpl:gsub("{(%w+)}(%^?)", function(k, c)
    return "\1" .. k .. (c ~= "" and "!" or "") .. "\2" .. c
  end)
  s = dispOps(s)
  s = s:gsub("\1(%w+)(!?)\2", function(k, pw)
    local v = VARS[t.key][k]
    local x = K[k]
    local num = given[k] and fmtin(x) or fmtsig(x, SIG + 2)
    local u = bu(v)
    local txt = num
    if u ~= "" then txt = num .. " " .. u end
    if x < 0 or (pw == "!" and u ~= "") then txt = "(" .. txt .. ")" end
    return txt
  end)
  return s
end

-- ---------------------------------------------------------- Numerischer Löser
local function numsolve(f, u, K)
  local V = {}
  for k, x in pairs(K) do V[k] = x end
  local target = K[f.main]
  local function r(x)
    V[u] = x
    local ok, y = pcall(f.rhs, V)
    if not ok or not isnum(y) then return nil end
    return (target - y) / (math.abs(target) + 1e-300)
  end
  for _, sgn in ipairs({1, -1}) do
    local px, pr = nil, nil
    for e = -15, 15, 0.125 do
      local x = sgn * 10 ^ e
      local y = r(x)
      if y then
        if y == 0 then return x end
        if pr and ((pr < 0) ~= (y < 0)) then
          local a, b, ra = px, x, pr
          for i = 1, 200 do
            local m = (a + b) / 2
            local rm = r(m)
            if not rm then break end
            if (rm < 0) == (ra < 0) then a, ra = m, rm else b = m end
          end
          local root = (a + b) / 2
          local chk = r(root)
          if chk and math.abs(chk) < 1e-6 then return root end
        end
        px, pr = x, y
      else
        px, pr = nil, nil
      end
    end
  end
  return nil
end

-- ---------------------------------------------------------- Lösungsketten-Engine
function solveChain(t, known, target)
  local K = {}
  for k, x in pairs(known) do K[k] = x end
  K[target] = nil
  local steps = {}
  local changed = true
  while K[target] == nil and changed do
    changed = false
    for _, f in ipairs(t.formulas) do
      local unk, cnt = nil, 0
      for _, k in ipairs(f.vars) do
        if K[k] == nil then cnt = cnt + 1; unk = k end
      end
      if cnt == 1 then
        local val, numeric
        local s = f.sols[unk]
        if s then
          local ok, rv = pcall(s.f, K)
          if ok then val = rv end
        else
          val = numsolve(f, unk, K); numeric = true
        end
        if isnum(val) then
          K[unk] = val
          steps[#steps + 1] = {f = f, var = unk, val = val, numeric = numeric}
          changed = true
          if unk == target then break end
        end
      end
    end
  end
  if K[target] == nil then return nil, K end
  local need, used = {[target] = true}, {}
  for i = #steps, 1, -1 do
    local st = steps[i]
    if need[st.var] then
      used[i] = true
      for _, k in ipairs(st.f.vars) do if k ~= st.var then need[k] = true end end
    end
  end
  local out = {}
  for i = 1, #steps do if used[i] then out[#out + 1] = steps[i] end end
  return out, K
end

-- ---------------------------------------------------------- Nachbemerkungen
local POST = {}
NEGOK = {U = true, phiK = true, phiA = true, dev = true, T1 = true, T2 = true, dT = true, sig = true}
POST.elkorr = function(K, tgt, L)
  if tgt == "U" or (K.U and K.phiK and K.phiA) then
    if K.U > 0 then
      L[#L + 1] = {"n", "U > 0: Metall mit φA (unedler) ist Anode und korrodiert; Bauteil mit φK geschützt. Als Opferanode GEEIGNET."}
    else
      L[#L + 1] = {"w", "U < 0: 'Opfermetall' ist edler als das Bauteil -> UNGEEIGNET (Bauteil würde korrodieren)."}
    end
  end
end
POST.brinell = function(K, tgt, L)
  if K.d and K.D then
    local q = K.d / K.D
    local ok = (q >= 0.24 and q <= 0.6)
    L[#L + 1] = {ok and "n" or "w", "Gültigkeit EN ISO 6506: d/D = " .. fmtsig(q, 3) .. (ok and " (ok, 0.24..0.6)" or " -> AUSSERHALB 0.24..0.6!")}
  end
  if K.F and K.D then
    L[#L + 1] = {"n", "Beanspruchungsgrad 0.102·F/D² = " .. fmtsig(0.102 * K.F / K.D ^ 2, 3)}
  end
end
POST.rockwell = function(K, tgt, L)
  if K.HRB and K.HRB > 100 then L[#L + 1] = {"w", "HRB > 100 -> auf HRC wechseln."} end
  if K.tb then L[#L + 1] = {"n", "Mindestdicke Probe/Schicht: 10·tb = " .. fmtsig(10 * K.tb, SIG) .. " mm (ISO Kugel 15·tb = " .. fmtsig(15 * K.tb, SIG) .. " mm)"} end
end
POST.poisson = function(K, tgt, L)
  if K.d then L[#L + 1] = {"n", "Genau: d = " .. fmtsig(K.d, 6) .. " mm (Durchmesser nimmt um Δd ab)"} end
  if K.dd and tgt ~= "d" then L[#L + 1] = {"n", "Δd = " .. fmtsig(K.dd * 1000, SIG) .. " µm (Abnahme)"} end
end
POST.waerme = function(K, tgt, L)
  if K.sig then L[#L + 1] = {"n", "Hinweis: σθ ist unabhängig von Länge und Querschnitt (l0 kürzt sich)."} end
end

-- ---------------------------------------------------------- Rechner-Zustand
function getCS(t)
  local c = CS[t.key]
  if not c then
    c = {vals = {}, target = nil, sel = 1, top = 1, last = {}}
    for _, v in ipairs(t.vars) do
      c.vals[v.key] = {txt = v.default and fmtin(v.default) or "", u = v.du, pre = nil}
    end
    CS[t.key] = c
  end
  return c
end

-- Ergebnis-Text erzeugen. Rückgabe: Liste {stil, text}
function buildSolution(t, c)
  local L = {}
  local known, given = {}, {}
  local bad = {}
  for _, v in ipairs(t.vars) do
    local f = c.vals[v.key]
    if v.key ~= c.target and f.txt ~= "" then
      local x = parseNum(f.txt)
      if x then known[v.key] = x * v.units[f.u][2]; given[v.key] = true
      else bad[#bad + 1] = v.sym end
    end
  end
  if not c.target then
    L[#L + 1] = {"w", "Kein Feld als GESUCHT markiert."}
    L[#L + 1] = {"n", "Feld mit Pfeiltasten wählen und Enter drücken (es erscheint ?). Dann = drücken."}
    return L
  end
  if #bad > 0 then
    L[#L + 1] = {"w", "Ungültige Eingabe bei: " .. table.concat(bad, ", ")}
  end
  local tv = VARS[t.key][c.target]
  local tu = tv.units[c.vals[c.target].u]
  L[#L + 1] = {"h", "Gegeben:"}
  for _, v in ipairs(t.vars) do
    if known[v.key] then
      local f = c.vals[v.key]
      local u = v.units[f.u]
      local line = v.sym .. " = " .. f.txt .. (u[1] ~= "1" and (" " .. u[1]) or "")
      if f.u ~= 1 then line = line .. "  = " .. fmtin(known[v.key]) .. (bu(v) ~= "" and (" " .. bu(v)) or "") end
      if f.pre then line = line .. "  (" .. f.pre .. ")" end
      L[#L + 1] = {"n", line}
    end
  end
  L[#L + 1] = {"h", "Gesucht: " .. tv.sym .. " (" .. tv.name .. ")" .. (tu[1] ~= "1" and (" in " .. tu[1]) or "")}
  local steps, K = solveChain(t, known, c.target)
  if not steps then
    L[#L + 1] = {"w", "Nicht lösbar - es fehlen Angaben."}
    L[#L + 1] = {"n", "Formeln mit " .. tv.sym .. " und was dafür noch fehlt:"}
    for _, f in ipairs(t.formulas) do
      local has = false
      for _, k in ipairs(f.vars) do if k == c.target then has = true end end
      if has then
        local miss = {}
        for _, k in ipairs(f.vars) do
          if k ~= c.target and K[k] == nil then miss[#miss + 1] = VARS[t.key][k].sym end
        end
        L[#L + 1] = {"f", VARS[t.key][f.main].sym .. " = " .. disp(f.sols[f.main].t, t)}
        L[#L + 1] = {"g", "   fehlt: " .. (#miss > 0 and table.concat(miss, ", ") or "-")}
      end
    end
    return L
  end
  c.last = K
  for i, st in ipairs(steps) do
    local f = st.f
    local ms = VARS[t.key][f.main].sym
    local vs = VARS[t.key][st.var]
    L[#L + 1] = {"h", "Schritt " .. i .. ": " .. f.name}
    L[#L + 1] = {"f", "Formel: " .. ms .. " = " .. disp(f.sols[f.main].t, t)}
    if st.var ~= f.main then
      if st.numeric then
        L[#L + 1] = {"f", "Nach " .. vs.sym .. " aufgelöst: numerisch (keine einfache Umstellung)"}
        L[#L + 1] = {"n", "Eingesetzt: " .. subst("{" .. f.main .. "}", t, K, given) .. " = " .. subst(f.sols[f.main].t, t, K, given)}
      else
        L[#L + 1] = {"f", "Umgestellt: " .. vs.sym .. " = " .. disp(f.sols[st.var].t, t)}
        L[#L + 1] = {"n", "Eingesetzt: " .. vs.sym .. " = " .. subst(f.sols[st.var].t, t, K, given)}
      end
    else
      L[#L + 1] = {"n", "Eingesetzt: " .. vs.sym .. " = " .. subst(f.sols[f.main].t, t, K, given)}
    end
    local u = bu(vs)
    L[#L + 1] = {st.var == c.target and "r" or "n", "=> " .. vs.sym .. " = " .. fmtsig(st.val, st.var == c.target and SIG or SIG + 1) .. (u ~= "" and (" " .. u) or "")}
  end
  local x = K[c.target]
  L[#L + 1] = {"h", "RESULTAT (" .. SIG .. " sig. Stellen):"}
  L[#L + 1] = {"r", tv.sym .. " = " .. fmtsig(x / tu[2], SIG) .. (tu[1] ~= "1" and (" " .. tu[1]) or "")}
  local others = {}
  for i, u in ipairs(tv.units) do
    if u ~= tu and #others < 4 then others[#others + 1] = fmtsig(x / u[2], SIG) .. (u[1] ~= "1" and (" " .. u[1]) or "") end
  end
  if #others > 0 then L[#L + 1] = {"g", "= " .. table.concat(others, " = ")} end
  local KU = {}
  for k, xx in pairs(known) do KU[k] = xx end
  for _, st in ipairs(steps) do KU[st.var] = st.val end
  if POST[t.key] then POST[t.key](KU, c.target, L) end
  if x < 0 and not NEGOK[c.target] then L[#L + 1] = {"w", "Achtung: negatives Resultat - Eingaben/Vorzeichen prüfen."} end
  return L
end

-- ===================================================================
-- Oberfläche
-- ===================================================================
local C_BG = {255, 255, 255}
local C_TITLE = {20, 60, 120}
local C_SEL = {200, 225, 255}
local C_HEAD = {20, 70, 160}
local C_RES = {225, 245, 225}
local C_WARN = {190, 30, 30}
local C_GREY = {110, 110, 110}
local C_TGT = {255, 220, 150}

local function col(gc, c) gc:setColorRGB(c[1], c[2], c[3]) end
local function font(gc, st, sz) gc:setFont("sansserif", st, sz) end

local function push(s) STACK[#STACK + 1] = s; platform.window:invalidate() end
local function pop() if #STACK > 1 then STACK[#STACK] = nil end; platform.window:invalidate() end
local function cur() return STACK[#STACK] end

local function fitText(gc, s, maxw)
  if gc:getStringWidth(s) <= maxw then return s end
  while #s > 0 and gc:getStringWidth(s .. "..") > maxw do s = ubs(s) end
  return s .. ".."
end

local function drawTitle(gc, txt, right)
  col(gc, C_TITLE); gc:fillRect(0, 0, W, 18)
  gc:setColorRGB(255, 255, 255)
  local rw = 0
  if right then
    font(gc, "r", 9)
    rw = gc:getStringWidth(right) + 8
    gc:drawString(right, W - rw + 4, 2, "top")
  end
  font(gc, "b", 10)
  gc:drawString(fitText(gc, txt, W - rw - 8), 4, 1, "top")
end
local function drawFooter(gc, l1, l2)
  local y = H - (l2 and 26 or 14)
  gc:setColorRGB(235, 235, 235); gc:fillRect(0, y, W, H - y)
  gc:setColorRGB(160, 160, 160); gc:drawLine(0, y, W, y)
  gc:setColorRGB(40, 40, 40); font(gc, "r", 7)
  gc:drawString(l1, 3, y + 1, "top")
  if l2 then gc:drawString(l2, 3, y + 13, "top") end
end
-- Wortumbruch
local function wrap(gc, text, maxw)
  local lines, curl = {}, ""
  for word in text:gmatch("%S+") do
    local cand = (curl == "") and word or (curl .. " " .. word)
    if gc:getStringWidth(cand) <= maxw then
      curl = cand
    else
      if curl ~= "" then lines[#lines + 1] = curl end
      while gc:getStringWidth(word) > maxw do
        local cut = word
        while #cut > 1 and gc:getStringWidth(cut) > maxw do cut = ubs(cut) end
        lines[#lines + 1] = cut
        word = word:sub(#cut + 1)
      end
      curl = word
    end
  end
  if curl ~= "" then lines[#lines + 1] = curl end
  if #lines == 0 then lines[1] = "" end
  return lines
end

-- ---------------------------------------------------------- Ziffernwahl in Listen
-- Kurze Listen (<= 9): Ziffer wählt und öffnet sofort.
-- Lange Listen: Ziffern innerhalb von 1.5 s werden zusammengesetzt (1, 1 -> 11),
-- ausgewählt wird nur, Enter bestätigt. Ungültige Nummern werden ignoriert.
local NUM_TIMEOUT = 1500
local function nowms()
  if timer and timer.getMilliSecCounter then return timer.getMilliSecCounter() end
  return os.clock() * 1000
end
local function armRepaint()
  if timer and timer.start then pcall(timer.start, NUM_TIMEOUT / 1000 + 0.1) end
end
function numberKey(s, ch, count)
  if not ch:match("^%d$") or count < 1 then return false end
  local t = nowms()
  local buf = ch
  if s.nbuf and (t - (s.nbufT or 0)) < NUM_TIMEOUT then buf = s.nbuf .. ch end
  local n = tonumber(buf)
  if not n or n < 1 or n > count then          -- ungültig: Ziffer allein neu versuchen
    buf = ch; n = tonumber(ch)
  end
  if n < 1 or n > count then s.nbuf = nil; return true end
  s.sel = n
  if count <= 9 then
    s.nbuf = nil
    s.enter()
  else
    s.nbuf, s.nbufT = buf, t
    armRepaint()
  end
  return true
end
local function nbufActive(s) return s.nbuf and (nowms() - (s.nbufT or 0)) < NUM_TIMEOUT end

-- ---------------------------------------------------------- Liste
local function ListScreen(title, items, onEnter, opts)
  opts = opts or {}
  local s = {sel = 1, top = 1, items = items}
  local RH = 18
  function s.rows() return math.floor((H - 18 - 14) / RH) end
  function s.paint(gc)
    col(gc, C_BG); gc:fillRect(0, 0, W, H)
    local rt = opts.right and opts.right() or nil
    if opts.numbers and nbufActive(s) then rt = "Nr " .. s.nbuf .. "_" end
    drawTitle(gc, title, rt)
    local n = s.rows()
    if s.sel < s.top then s.top = s.sel end
    if s.sel > s.top + n - 1 then s.top = s.sel - n + 1 end
    for i = s.top, math.min(#items, s.top + n - 1) do
      local y = 18 + (i - s.top) * RH
      if i == s.sel then col(gc, C_SEL); gc:fillRect(0, y, W - 6, RH) end
      local it = items[i]
      gc:setColorRGB(0, 0, 0); font(gc, it.b and "b" or "r", 10)
      local txt = it.t
      if opts.numbers then txt = i .. ". " .. txt end
      gc:drawString(fitText(gc, txt, W - 14), 5, y + 1, "top")
    end
    if #items > n then
      gc:setColorRGB(180, 180, 180); gc:fillRect(W - 5, 18, 5, n * RH)
      local hh = math.max(8, n * RH * n / #items)
      local yy = 18 + (n * RH - hh) * (s.top - 1) / math.max(1, #items - n)
      col(gc, C_TITLE); gc:fillRect(W - 5, yy, 5, hh)
    end
    local foot = opts.foot or "Pfeile: wählen   Enter: öffnen   Esc: zurück"
    if opts.numbers then
      foot = (#items <= 9) and ("Ziffer 1-" .. #items .. ": direkt öffnen   " .. foot)
                           or ("Ziffer: Nr. wählen (1,1=11)   " .. foot)
    end
    drawFooter(gc, foot)
  end
  function s.up() s.nbuf = nil; s.sel = s.sel > 1 and s.sel - 1 or #items end
  function s.down() s.nbuf = nil; s.sel = s.sel < #items and s.sel + 1 or 1 end
  function s.left() s.nbuf = nil; s.sel = math.max(1, s.sel - s.rows()) end
  function s.right() s.nbuf = nil; s.sel = math.min(#items, s.sel + s.rows()) end
  function s.enter() s.nbuf = nil; if items[s.sel] then onEnter(items[s.sel], s.sel) end end
  function s.char(ch)
    if opts.numbers and numberKey(s, ch, #items) then return end
    if opts.char then opts.char(ch) end
  end
  return s
end

-- ---------------------------------------------------------- Textansicht (scrollbar)
function TextScreen(title, lines, foot)
  local s = {top = 1, lines = lines, cache = nil, cw = nil}
  local LH = 15
  local function layout(gc)
    if s.cache and s.cw == W then return s.cache end
    local out = {}
    for _, ln in ipairs(s.lines) do
      local st, txt = ln[1], ln[2]
      local ind = 4
      if st == "b" then ind = 12 end
      if st == "f" then font(gc, "b", 10) elseif st == "h" or st == "r" then font(gc, "b", 10) else font(gc, "r", 10) end
      local maxw = W - ind - 10
      local wl = wrap(gc, txt, maxw)
      for i, w in ipairs(wl) do
        out[#out + 1] = {st = st, t = w, x = (i == 1) and ind or ind + 10, first = (i == 1)}
      end
    end
    s.cache, s.cw = out, W
    return out
  end
  function s.rows() return math.floor((H - 18 - 14) / LH) end
  function s.paint(gc)
    col(gc, C_BG); gc:fillRect(0, 0, W, H)
    font(gc, "b", 10)
    LH = math.max(15, gc:getStringHeight("Ågjy") + 2)
    local out = layout(gc)
    local n = s.rows()
    local maxtop = math.max(1, #out - n + 1)
    if s.top > maxtop then s.top = maxtop end
    if s.top < 1 then s.top = 1 end
    for i = s.top, math.min(#out, s.top + n - 1) do
      local ln = out[i]
      local y = 18 + (i - s.top) * LH
      local st = ln.st
      if st == "r" then col(gc, C_RES); gc:fillRect(0, y + 1, W - 6, LH - 1) end
      if st == "h" then col(gc, C_HEAD); font(gc, "b", 10)
      elseif st == "f" then gc:setColorRGB(0, 0, 0); font(gc, "b", 10)
      elseif st == "r" then gc:setColorRGB(0, 100, 0); font(gc, "b", 10)
      elseif st == "w" then col(gc, C_WARN); font(gc, "b", 10)
      elseif st == "g" then col(gc, C_GREY); font(gc, "r", 10)
      else gc:setColorRGB(0, 0, 0); font(gc, "r", 10) end
      if st == "b" and ln.first then gc:drawString("-", 4, y, "top") end
      gc:drawString(ln.t, ln.x, y, "top")
    end
    drawTitle(gc, title, #out > n and (math.min(#out, s.top + n - 1) .. "/" .. #out) or nil)
    if #out > n then
      gc:setColorRGB(180, 180, 180); gc:fillRect(W - 5, 18, 5, n * LH)
      local hh = math.max(8, n * LH * n / #out)
      local yy = 18 + (n * LH - hh) * (s.top - 1) / math.max(1, #out - n)
      col(gc, C_TITLE); gc:fillRect(W - 5, yy, 5, hh)
    end
    drawFooter(gc, foot or "Pfeil auf/ab: Zeile   links/rechts: Seite   Esc: zurück")
  end
  function s.up() s.top = s.top - 1 end
  function s.down() s.top = s.top + 1 end
  function s.left() s.top = s.top - (s.rows() - 1) end
  function s.right() s.top = s.top + (s.rows() - 1) end
  return s
end

local function theoryLines(txt)
  local L = {}
  for line in (txt .. "\n"):gmatch("(.-)\n") do
    if line:sub(1, 2) == "# " then L[#L + 1] = {"h", line:sub(3)}
    elseif line:sub(1, 2) == "- " then L[#L + 1] = {"b", line:sub(3)}
    elseif line ~= "" then L[#L + 1] = {"n", line} end
  end
  return L
end

local function formulaLines(t)
  local L = {}
  for i, f in ipairs(t.formulas) do
    L[#L + 1] = {"h", i .. ") " .. f.name}
    L[#L + 1] = {"f", VARS[t.key][f.main].sym .. " = " .. disp(f.sols[f.main].t, t)}
    for _, k in ipairs(f.vars) do
      if k ~= f.main then
        local v = VARS[t.key][k]
        if f.sols[k] then L[#L + 1] = {"n", "   " .. v.sym .. " = " .. disp(f.sols[k].t, t)}
        else L[#L + 1] = {"g", "   " .. v.sym .. ": nur numerisch (im Rechner automatisch)"} end
      end
    end
  end
  L[#L + 1] = {"h", "Grössen, Einheiten, Werte"}
  for _, v in ipairs(t.vars) do
    local us = {}
    for _, u in ipairs(v.units) do us[#us + 1] = u[1] end
    local line = v.sym .. ": " .. v.name .. "  [" .. table.concat(us, ", ") .. "]"
    if v.default then line = line .. "  Std: " .. fmtin(v.default) end
    L[#L + 1] = {"n", line}
    if #v.presets > 0 then
      local ps = {}
      for _, p in ipairs(v.presets) do ps[#ps + 1] = p[1] .. "=" .. fmtin(p[2]) end
      L[#L + 1] = {"g", "   Tab: " .. table.concat(ps, "; ")}
    end
  end
  return L
end

-- Dropdown (Popup über dem aktuellen Bildschirm)
function PopupScreen(parent, title, items, cursel, onSelect)
  local s = {sel = cursel or 1, top = 1, popup = true}
  local RH = 16
  local function geom()
    local n = math.min(#items, 9)
    local h = 20 + n * RH + 4
    local w = 220
    return (W - w) / 2, math.max(20, (H - h) / 2), w, h, n
  end
  function s.paint(gc)
    parent.paint(gc)
    local x, y, w, h, n = geom()
    gc:setColorRGB(60, 60, 60); gc:fillRect(x + 3, y + 3, w, h)
    gc:setColorRGB(255, 255, 255); gc:fillRect(x, y, w, h)
    col(gc, C_TITLE); gc:fillRect(x, y, w, 18)
    gc:setColorRGB(255, 255, 255); font(gc, "b", 10)
    gc:drawString(fitText(gc, title .. (nbufActive(s) and ("   Nr " .. s.nbuf .. "_") or ""), w - 8), x + 4, y + 1, "top")
    if s.sel < s.top then s.top = s.sel end
    if s.sel > s.top + n - 1 then s.top = s.sel - n + 1 end
    for i = s.top, math.min(#items, s.top + n - 1) do
      local yy = y + 20 + (i - s.top) * RH
      if i == s.sel then col(gc, C_SEL); gc:fillRect(x + 2, yy, w - 4, RH) end
      gc:setColorRGB(0, 0, 0); font(gc, i == s.sel and "b" or "r", 10)
      gc:drawString(fitText(gc, i .. ". " .. items[i], w - 14), x + 6, yy, "top")
    end
    if #items > n then
      gc:setColorRGB(180, 180, 180); gc:fillRect(x + w - 5, y + 20, 4, n * RH)
      local hh = math.max(6, n * RH * n / #items)
      local yy = y + 20 + (n * RH - hh) * (s.top - 1) / math.max(1, #items - n)
      col(gc, C_TITLE); gc:fillRect(x + w - 5, yy, 4, hh)
    end
    gc:setColorRGB(0, 0, 0); gc:drawRect(x, y, w, h)
  end
  function s.up() s.sel = s.sel > 1 and s.sel - 1 or #items end
  function s.down() s.sel = s.sel < #items and s.sel + 1 or 1 end
  function s.left() s.sel = math.max(1, s.sel - 8) end
  function s.right() s.sel = math.min(#items, s.sel + 8) end
  function s.enter() STACK[#STACK] = nil; onSelect(s.sel) end
  function s.tab() s.down() end
  function s.char(ch) numberKey(s, ch, #items) end
  return s
end

local function drawArrowDown(gc, x, y)
  for i = 0, 3 do gc:drawLine(x + i, y + i, x + 6 - i, y + i) end
end

-- ---------------------------------------------------------- Rechner
-- Spalten: 1 = gesucht-Kästchen, 2 = Wert, 3 = Einheit (Dropdown)
function CalcScreen(t)
  local c = getCS(t)
  c.colf = c.colf or 2
  local s = {calc = true, topic = t}
  local RH = 17
  local NV = #t.vars
  local NR = NV + 1                 -- letzte Zeile = BERECHNEN-Knopf
  local XB, XS, XV, WV = 3, 19, 62, 150
  local XU = XV + WV + 4
  function s.rows() return math.floor((H - 18 - 26) / RH) end
  function s.paint(gc)
    col(gc, C_BG); gc:fillRect(0, 0, W, H)
    drawTitle(gc, t.name, "sig " .. SIG)
    local n = s.rows()
    if c.sel < c.top then c.top = c.sel end
    if c.sel > c.top + n - 1 then c.top = c.sel - n + 1 end
    for i = c.top, math.min(NR, c.top + n - 1) do
      local y = 18 + (i - c.top) * RH
      if i == NR then
        -- BERECHNEN-Knopf
        local bw = 160
        local bx = (W - bw) / 2
        if c.sel == NR then gc:setColorRGB(0, 120, 0) else gc:setColorRGB(60, 150, 60) end
        gc:fillRect(bx, y + 1, bw, RH - 2)
        if c.sel == NR then gc:setColorRGB(0, 0, 0); gc:drawRect(bx - 1, y, bw + 2, RH) end
        gc:setColorRGB(255, 255, 255); font(gc, "b", 10)
        local lbl = "BERECHNEN  (=)"
        gc:drawString(lbl, bx + (bw - gc:getStringWidth(lbl)) / 2, y + 1, "top")
      else
        local v = t.vars[i]
        local f = c.vals[v.key]
        local isSel = (i == c.sel)
        local isT = (c.target == v.key)
        if isSel then col(gc, C_SEL); gc:fillRect(0, y, W - 6, RH) end
        -- gesucht-Kästchen
        gc:setColorRGB(255, 255, 255); gc:fillRect(XB, y + 3, 12, 11)
        gc:setColorRGB(90, 90, 90); gc:drawRect(XB, y + 3, 12, 11)
        if isT then
          gc:setColorRGB(200, 90, 0); gc:fillRect(XB + 2, y + 5, 9, 8)
        end
        if isSel and c.colf == 1 then gc:setColorRGB(0, 0, 255); gc:drawRect(XB - 2, y + 1, 16, 15) end
        -- Symbol
        gc:setColorRGB(0, 0, 0); font(gc, "b", 10)
        gc:drawString(fitText(gc, v.sym, XV - XS - 2), XS, y + 1, "top")
        -- Wertfeld
        if isT then col(gc, C_TGT) else gc:setColorRGB(255, 255, 255) end
        gc:fillRect(XV, y + 1, WV, RH - 2)
        gc:setColorRGB(120, 120, 120); gc:drawRect(XV, y + 1, WV, RH - 2)
        if isSel and c.colf == 2 then gc:setColorRGB(0, 0, 255); gc:drawRect(XV - 1, y, WV + 2, RH) end
        if isT then
          gc:setColorRGB(150, 60, 0); font(gc, "b", 10)
          local txt = "? GESUCHT"
          if c.last[v.key] then txt = "? = " .. fmtsig(c.last[v.key] / v.units[f.u][2], SIG) end
          gc:drawString(fitText(gc, txt, WV - 6), XV + 3, y + 1, "top")
        elseif f.txt ~= "" then
          gc:setColorRGB(0, 0, 0); font(gc, "r", 10)
          local txt = f.txt
          local tw = gc:getStringWidth(txt)
          while tw > WV - 10 and #txt > 1 do txt = txt:sub(2); tw = gc:getStringWidth(txt) end
          gc:drawString(txt, XV + 3, y + 1, "top")
          if isSel and c.colf == 2 then gc:fillRect(XV + 4 + tw, y + 3, 1, RH - 6) end
        else
          if c.last[v.key] then
            col(gc, C_GREY); font(gc, "r", 10)
            gc:drawString(fitText(gc, "=" .. fmtsig(c.last[v.key] / v.units[f.u][2], SIG), WV - 6), XV + 3, y + 1, "top")
          end
          if isSel and c.colf == 2 then gc:setColorRGB(0, 0, 0); gc:fillRect(XV + 3, y + 3, 1, RH - 6) end
        end
        -- Einheit (Dropdown)
        local uw = W - 8 - XU
        local u = v.units[f.u][1]
        if u == "1" then u = "-" end
        gc:setColorRGB(245, 245, 255); gc:fillRect(XU, y + 1, uw, RH - 2)
        gc:setColorRGB(120, 120, 160); gc:drawRect(XU, y + 1, uw, RH - 2)
        gc:setColorRGB(0, 0, 120); font(gc, "r", 10)
        gc:drawString(fitText(gc, u, uw - 14), XU + 3, y + 1, "top")
        if #v.units > 1 then gc:setColorRGB(0, 0, 120); drawArrowDown(gc, XU + uw - 10, y + 7) end
        if isSel and c.colf == 3 then gc:setColorRGB(0, 0, 255); gc:drawRect(XU - 1, y, uw + 2, RH) end
      end
    end
    if NR > n then
      gc:setColorRGB(180, 180, 180); gc:fillRect(W - 5, 18, 5, n * RH)
      local hh = math.max(8, n * RH * n / NR)
      local yy = 18 + (n * RH - hh) * (c.top - 1) / math.max(1, NR - n)
      col(gc, C_TITLE); gc:fillRect(W - 5, yy, 5, hh)
    end
    -- Fusszeile je nach Spalte
    local l1, l2
    if c.sel == NR then
      l1 = "Enter: Lösungsweg berechnen"
      l2 = c.target and ("Gesucht: " .. VARS[t.key][c.target].sym) or "Zuerst ein Feld als GESUCHT ankreuzen (Spalte links)!"
    else
      local v = t.vars[c.sel]
      local f = c.vals[v.key]
      l1 = v.sym .. ": " .. v.name .. (f.pre and (" (" .. f.pre .. ")") or "")
      if c.colf == 1 then l2 = "Enter: als GESUCHT an/aus   <>: Spalte   =: rechnen"
      elseif c.colf == 2 then l2 = "Zahl tippen" .. (#v.presets > 0 and "   Enter: Werteliste" or "") .. "   <>: Spalte   =: rechnen"
      else l2 = "Enter: Einheit wählen   <>: Spalte   =: rechnen" end
    end
    drawFooter(gc, fitText(gc, l1, W - 6), l2)
  end
  function s.up() c.sel = c.sel > 1 and c.sel - 1 or NR end
  function s.down() c.sel = c.sel < NR and c.sel + 1 or 1 end
  function s.left() if c.sel <= NV then c.colf = c.colf > 1 and c.colf - 1 or 3 end end
  function s.right() if c.sel <= NV then c.colf = c.colf < 3 and c.colf + 1 or 1 end end
  local function unitPopup()
    local v = t.vars[c.sel]; local f = c.vals[v.key]
    if #v.units < 2 then return end
    local it = {}
    for _, u in ipairs(v.units) do it[#it + 1] = (u[1] == "1" and "- (ohne Einheit)" or u[1]) end
    push(PopupScreen(s, "Einheit für " .. v.sym, it, f.u, function(k) f.u = k end))
  end
  local function presetPopup()
    local v = t.vars[c.sel]; local f = c.vals[v.key]
    if #v.presets == 0 then return end
    local it = {}
    for _, p in ipairs(v.presets) do
      it[#it + 1] = p[1] .. ":  " .. fmtin(p[2]) .. (bu(v) ~= "" and (" " .. bu(v)) or "")
    end
    push(PopupScreen(s, v.sym .. " – Werte", it, f.pi or 1, function(k)
      local p = v.presets[k]
      f.pi = k; f.u = 1; f.txt = fmtin(p[2]); f.pre = p[1]
      if c.target == v.key then c.target = nil end
      c.last = {}
    end))
  end
  local function toggleTarget()
    local v = t.vars[c.sel]
    if c.target == v.key then c.target = nil else c.target = v.key end
    c.last = {}
  end
  function s.enter()
    if c.sel == NR then s.compute(); return end
    if c.colf == 1 then toggleTarget()
    elseif c.colf == 3 then unitPopup()
    else
      if #t.vars[c.sel].presets > 0 then presetPopup() else c.colf = 1; toggleTarget(); c.colf = 2 end
    end
  end
  function s.tab() if c.sel <= NV then presetPopup() end end
  function s.backtab() s.tab() end
  function s.compute()
    c.last = {}
    local L = buildSolution(t, c)
    push(TextScreen("Lösungsweg: " .. t.name, L))
  end
  function s.backspace()
    if c.sel > NV then return end
    local f = c.vals[t.vars[c.sel].key]
    f.txt = ubs(f.txt); f.pre = nil
  end
  function s.clear()
    if c.sel > NV then return end
    local f = c.vals[t.vars[c.sel].key]
    f.txt = ""; f.pre = nil
  end
  function s.clearAll()
    for _, v in ipairs(t.vars) do
      c.vals[v.key] = {txt = v.default and fmtin(v.default) or "", u = v.du, pre = nil}
    end
    c.target = nil; c.last = {}
  end
  function s.char(ch)
    if ch == "=" then s.compute(); return end
    if c.sel > NV then return end
    if ch == "?" then toggleTarget(); return end
    if ch:match("^[%d%.%-%+%*/%^%(%)Ee,]$") or ch == "π" or ch == "ᴇ" or ch == "−" or ch == "×" or ch == "÷" or ch == "·" or ch == "²" or ch == "³" then
      local v = t.vars[c.sel]; local f = c.vals[v.key]
      if c.target == v.key then c.target = nil end
      c.colf = 2
      f.txt = f.txt .. ch; f.pre = nil
      c.last = {}
    end
  end
  return s
end

-- ---------------------------------------------------------- Beispiele
local function loadExample(t, ex)
  local c = getCS(t)
  for _, v in ipairs(t.vars) do
    c.vals[v.key] = {txt = v.default and fmtin(v.default) or "", u = v.du, pre = nil}
  end
  for _, it in ipairs(ex.vals) do
    c.vals[it[1]] = {txt = fmtin(it[2]), u = it[3], pre = nil}
  end
  c.target = ex.target
  if ex.tu and ex.tu > 0 then c.vals[ex.target].u = ex.tu end
  c.last = {}
  for i, v in ipairs(t.vars) do if v.key == ex.target then c.sel = i end end
end

local function TopicScreen(t)
  if #t.formulas == 0 then return TextScreen(t.name, theoryLines(t.theory)) end
  local items = {
    {t = "Rechner (Werte eingeben, Lösungsweg)", a = "calc"},
    {t = "Formeln mit allen Umstellungen", a = "form"},
    {t = "Beispielaufgaben (laden + rechnen)", a = "ex"},
    {t = "Theorie / Merkblatt / MC-Antworten", a = "th"},
  }
  return ListScreen(t.name, items, function(it)
    if it.a == "calc" then push(CalcScreen(t))
    elseif it.a == "form" then push(TextScreen("Formeln: " .. t.name, formulaLines(t)))
    elseif it.a == "th" then push(TextScreen("Theorie: " .. t.name, theoryLines(t.theory)))
    elseif it.a == "ex" then
      local ex = {}
      for _, e in ipairs(t.examples) do ex[#ex + 1] = {t = e.name, e = e} end
      push(ListScreen("Beispiele: " .. t.name, ex, function(it2)
        loadExample(t, it2.e)
        local cs = CalcScreen(t)
        push(cs)
        cs.compute()
      end, {foot = "Enter: Werte laden + Lösungsweg   Esc: zurück", numbers = true}))
    end
  end, {numbers = true})
end

-- ---------------------------------------------------------- Suche
local function SearchScreen(init)
  local s = {q = init or "", sel = 1, top = 1, res = {}}
  local RH = 28
  local function update()
    s.res = {}
    local words = {}
    for w in norm(s.q):gmatch("%S+") do words[#words + 1] = w end
    for _, t in ipairs(TOPICS) do
      for _, f in ipairs(t.formulas) do
        local hay = f.name .. " " .. f.kw .. " " .. t.name
        for _, k in ipairs(f.vars) do local v = VARS[t.key][k]; hay = hay .. " " .. v.sym .. " " .. v.name end
        hay = norm(hay)
        local ok = #words > 0
        for _, w in ipairs(words) do if not hay:find(w, 1, true) then ok = false end end
        if ok then s.res[#s.res + 1] = {t = t, f = f} end
      end
      if #words > 0 then
        local th = norm(t.theory)
        local ok = true
        for _, w in ipairs(words) do if not th:find(w, 1, true) then ok = false end end
        if ok then s.res[#s.res + 1] = {t = t, th = true} end
      end
    end
    if s.sel > #s.res then s.sel = math.max(1, #s.res) end
  end
  update()
  function s.rows() return math.floor((H - 18 - 20 - 14) / RH) end
  function s.paint(gc)
    col(gc, C_BG); gc:fillRect(0, 0, W, H)
    drawTitle(gc, "Suche (Stichwort tippen)", #s.res .. " Treffer")
    gc:setColorRGB(255, 255, 255); gc:fillRect(4, 20, W - 8, 17)
    gc:setColorRGB(0, 0, 0); gc:drawRect(4, 20, W - 8, 17)
    font(gc, "r", 10)
    gc:drawString(s.q, 7, 21, "top")
    gc:fillRect(8 + gc:getStringWidth(s.q), 23, 1, 12)
    local n = s.rows()
    if s.sel < s.top then s.top = s.sel end
    if s.sel > s.top + n - 1 then s.top = s.sel - n + 1 end
    for i = s.top, math.min(#s.res, s.top + n - 1) do
      local r = s.res[i]
      local y = 40 + (i - s.top) * RH
      if i == s.sel then col(gc, C_SEL); gc:fillRect(0, y, W, RH) end
      gc:setColorRGB(0, 0, 0); font(gc, "b", 10)
      local l1 = r.th and ("Theorie: " .. r.t.name) or r.f.name
      gc:drawString(fitText(gc, l1, W - 8), 4, y, "top")
      font(gc, "r", 9); col(gc, C_GREY)
      local l2 = r.th and "Merkblatt öffnen" or (VARS[r.t.key][r.f.main].sym .. " = " .. disp(r.f.sols[r.f.main].t, r.t) .. "   (" .. r.t.name .. ")")
      gc:drawString(fitText(gc, l2, W - 8), 4, y + 13, "top")
    end
    if s.q == "" then
      font(gc, "r", 9); col(gc, C_GREY)
      gc:drawString("z.B. reiss, poisson, brinell, schub, opfer, piezo, 136", 6, 44, "top")
    end
    drawFooter(gc, "Tippen: suchen   Pfeile: wählen   Enter: Rechner/Theorie   Esc")
  end
  function s.char(ch)
    if ch:match("^[%w%.%s]$") or ch:byte(1) >= 128 then s.q = s.q .. ch; update() end
  end
  function s.backspace() s.q = ubs(s.q); update() end
  function s.clear() s.q = ""; update() end
  function s.up() s.sel = math.max(1, s.sel - 1) end
  function s.down() s.sel = math.min(math.max(1, #s.res), s.sel + 1) end
  function s.enter()
    local r = s.res[s.sel]
    if not r then return end
    if r.th then push(TextScreen("Theorie: " .. r.t.name, theoryLines(r.t.theory))); return end
    local c = getCS(r.t)
    c.target = r.f.main; c.last = {}
    for i, v in ipairs(r.t.vars) do if v.key == r.f.main then c.sel = i end end
    push(CalcScreen(r.t))
  end
  return s
end

-- ---------------------------------------------------------- Einstellungen / Hilfe
local function SettingsScreen()
  local s = {}
  function s.paint(gc)
    col(gc, C_BG); gc:fillRect(0, 0, W, H)
    drawTitle(gc, "Einstellungen")
    gc:setColorRGB(0, 0, 0); font(gc, "r", 11)
    gc:drawString("Signifikante Stellen:", 20, 50, "top")
    font(gc, "b", 16)
    gc:drawString("<  " .. SIG .. "  >", 190, 45, "top")
    font(gc, "r", 10); col(gc, C_GREY)
    gc:drawString("Beispiel: " .. fmtsig(4836.92, SIG) .. " m   " .. fmtsig(0.0056897, SIG) .. " mm", 20, 90, "top")
    gc:drawString("Standard: 3. Zwischenwerte mit +1/+2 Stellen.", 20, 110, "top")
    drawFooter(gc, "links/rechts oder Ziffer 1-8: ändern   Esc/Enter: zurück")
  end
  function s.left() SIG = math.max(1, SIG - 1) end
  function s.right() SIG = math.min(8, SIG + 1) end
  function s.char(ch) local n = tonumber(ch); if n and n >= 1 and n <= 8 then SIG = n end end
  function s.enter() pop() end
  return s
end

local HELP = [[# Bedienung
- Hauptmenü: Thema mit Pfeilen wählen und Enter, ODER Nummer tippen: 1 springt zu 1, nochmals 1 (innert 1.5 s) springt zu 11, dann Enter. Buchstaben tippen startet die Suche.
- Kurze Listen (Themenmenü 1-4, Beispiele, Dropdowns): Ziffer tippen öffnet den Eintrag sofort.
- Thema: Rechner, Formeln (alle Umstellungen), Beispielaufgaben, Theorie/Merkblatt.
# Rechner
- Jede Zeile hat 3 Spalten: [Kästchen GESUCHT] [Wert] [Einheit mit Dropdown]. Pfeil links/rechts wechselt die Spalte (blauer Rahmen), Pfeil auf/ab die Zeile.
- Wert: Zahl tippen (auch 2.5E-3, 3*10^-6, Klammern, pi). Enter in der Wert-Spalte öffnet die Werteliste (Werkstoffe, Normkräfte, Potentiale), falls vorhanden. Tab öffnet sie ebenfalls.
- Einheit: Enter öffnet das Dropdown (mm, cm, m ...). Auf/ab wählen, Enter übernehmen, Esc abbrechen.
- GESUCHT: in der linken Spalte Enter drücken (Kästchen wird orange, Feld zeigt ? GESUCHT). Alle anderen Felder mit Wert gelten als gegeben.
- Rechnen: ganz unten den grünen Knopf BERECHNEN wählen und Enter - oder jederzeit die Taste = drücken. Dann erscheint die Seite mit dem Lösungsweg.
- Der Rechner verkettet Formeln automatisch (z.B. d -> A -> σ -> Δl).
- Zurückrechnen: Resultat als Wert eintippen, anderes Feld als gesucht ankreuzen.
- Del: Zeichen löschen, Clear: Feld leeren, Menu: Alles leeren / sig. Stellen.
- Graue Werte mit = sind Ergebnisse der letzten Rechnung.
# Lösungsweg
- Pfeil auf/ab: Zeile, links/rechts: Seite. Esc: zurück zum Rechner (Werte bleiben).
- Zwischenwerte mit mehr Stellen, Resultat mit eingestellten sig. Stellen (Standard 3) und in allen Einheiten.
]]

-- ---------------------------------------------------------- Hauptmenü
local function MainScreen()
  local items = {}
  for i, t in ipairs(TOPICS) do items[#items + 1] = {t = t.name, topic = t} end
  items[#items + 1] = {t = "Suche (Formel / Stichwort)", a = "search", b = true}
  items[#items + 1] = {t = "Einstellungen (sig. Stellen)", a = "set", b = true}
  items[#items + 1] = {t = "Hilfe / Tasten", a = "help", b = true}
  local s
  s = ListScreen("WZT Formelrechner", items, function(it)
    if it.topic then push(TopicScreen(it.topic))
    elseif it.a == "search" then push(SearchScreen())
    elseif it.a == "set" then push(SettingsScreen())
    elseif it.a == "help" then push(TextScreen("Hilfe", theoryLines(HELP))) end
  end, {numbers = true, right = function() return "sig " .. SIG end,
        char = function(ch) if ch:match("^%a$") then push(SearchScreen(ch)) end end,
        foot = "Enter: öffnen   Buchstabe: Suche"})
  return s
end

-- ---------------------------------------------------------- Ereignisse
function on.construction() STACK = {MainScreen()} end
STACK = {MainScreen()}
function on.resize(w, h) W, H = w, h; for _, s in ipairs(STACK) do s.cache = nil end end
function on.paint(gc)
  local s = cur()
  if s and s.paint then s.paint(gc) end
end
local function call(name, ...)
  local s = cur()
  if s and s[name] then s[name](...) end
  platform.window:invalidate()
end
function on.arrowUp() call("up") end
function on.arrowDown() call("down") end
function on.arrowLeft() call("left") end
function on.arrowRight() call("right") end
function on.enterKey() call("enter") end
function on.returnKey() call("enter") end
function on.tabKey() call("tab") end
function on.backtabKey() call("backtab") end
function on.backspaceKey() call("backspace") end
function on.deleteKey() call("backspace") end
function on.clearKey() call("clear") end
function on.escapeKey() pop() end
function on.charIn(ch) call("char", ch) end
function on.timer()
  if timer and timer.stop then timer.stop() end
  platform.window:invalidate()
end
function on.save() return {sig = SIG} end
function on.restore(t) if type(t) == "table" and tonumber(t.sig) then SIG = tonumber(t.sig) end end

-- Menü (Menu-Taste)
if toolpalette then
  toolpalette.register({
    {"Rechner",
      {"Berechnen (=)", function() local s = cur(); if s and s.compute then s.compute() end; platform.window:invalidate() end},
      {"Alle Felder leeren", function() local s = cur(); if s and s.clearAll then s.clearAll() end; platform.window:invalidate() end},
      {"Gesucht setzen (Enter)", function() local s = cur(); if s and s.calc then s.enter() end; platform.window:invalidate() end},
    },
    {"Navigation",
      {"Hauptmenü", function() while #STACK > 1 do STACK[#STACK] = nil end; platform.window:invalidate() end},
      {"Suche", function() push(SearchScreen()) end},
      {"Hilfe", function() push(TextScreen("Hilfe", theoryLines(HELP))) end},
    },
    {"Sig. Stellen",
      {"2", function() SIG = 2; platform.window:invalidate() end},
      {"3 (Standard)", function() SIG = 3; platform.window:invalidate() end},
      {"4", function() SIG = 4; platform.window:invalidate() end},
      {"5", function() SIG = 5; platform.window:invalidate() end},
      {"6", function() SIG = 6; platform.window:invalidate() end},
    },
  })
end
