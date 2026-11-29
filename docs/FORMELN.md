# Formelübersicht WZT-Rechner

Automatisch erzeugt aus `src/data.py` (`python gen_formeln.py`). Jede Umstellung wird beim Build numerisch gegen die Grundformel geprüft.

| Nr | Thema | Formeln | Umstellungen | Beispiele |
|---:|---|---:|---:|---:|
| 1 | [Zug & Spannungs-Dehnungs-Diagr.](#t1) | 9 | 25 | 7 |
| 2 | [Hooke: σ = E·ε (Stab/Draht)](#t2) | 6 | 18 | 4 |
| 3 | [Feder: F = D·s](#t3) | 4 | 14 | 4 |
| 4 | [Reisslänge](#t4) | 5 | 17 | 4 |
| 5 | [Druck p = F/A](#t5) | 3 | 8 | 2 |
| 6 | [Abscherung τ = F/A](#t6) | 3 | 8 | 4 |
| 7 | [Querdehnung & Poisson-Zahl](#t7) | 8 | 23 | 7 |
| 8 | [Wärmedehnung & Wärmespannung](#t8) | 8 | 25 | 3 |
| 9 | [Brinell HBW](#t9) | 9 | 24 | 6 |
| 10 | [Vickers HV](#t10) | 11 | 26 | 7 |
| 11 | [Rockwell HRC/HRB/Super](#t11) | 7 | 15 | 11 |
| 12 | [El.-chem. Korrosion & Schutz](#t12) | 5 | 18 | 9 |
| 13 | [Chemische Korrosion (Stöchiom.)](#t13) | 4 | 11 | 2 |
| 14 | [Piezoeffekt](#t14) | 11 | 33 | 10 |
| 15 | [Leiter-, Lot- & Isolierstoffe](#t15) | 4 | 15 | 3 |
| 16 | [Härteprüfung Vergleich & Mohs](#t16) | 0 | 0 | 0 |

<a id="t1"></a>
## 1. Zug & Spannungs-Dehnungs-Diagr.

| Formel | Grundform | Umgestellt |
|---|---|---|
| Zugspannung | **σ = F/S0** | F = σ·S0<br>S0 = F/σ |
| Querschnitt rund | **S0 = π·d0²/4** | d0 = √(4·S0/π) |
| Querschnitt Rechteck | **S0 = b·h** | b = S0/h<br>h = S0/b |
| Dehnung | **ε = ΔL/L0** | ΔL = ε·L0<br>L0 = ΔL/ε |
| Längenänderung | **ΔL = L - L0** | L = L0 + ΔL<br>L0 = L - ΔL |
| Zulässige Spannung | **σzul = 0.6·Re** | Re = σzul/0.6 |
| Zulässige Kraft | **Fzul = σzul·S0** | σzul = Fzul/S0<br>S0 = Fzul/σzul |
| Streckgrenze aus Kraft | **Re = Fe/S0** | Fe = Re·S0<br>S0 = Fe/Re |
| Zugfestigkeit aus Höchstkraft | **Rm = Fm/S0** | Fm = Rm·S0<br>S0 = Fm/Rm |

<details><summary>Grössen, Einheiten, Werte-Listen</summary>

| Symbol | Bedeutung | Einheiten (Dropdown) | Werteliste |
|---|---|---|---|
| F | Zugkraft | N, kN, MN |  |
| S0 | Ausgangsquerschnitt | mm², cm², m² |  |
| d0 | Ausgangsdurchmesser | mm, cm, m, µm |  |
| b | Breite (Rechteck) | mm, cm, m, µm |  |
| h | Höhe/Dicke (Rechteck) | mm, cm, m, µm |  |
| σ | Zugspannung | N/mm², MPa, kN/mm², Pa, GPa |  |
| ε | Dehnung | 1, % |  |
| ΔL | Längenänderung | mm, cm, m, µm |  |
| L0 | Anfangsmesslänge | mm, cm, m, µm |  |
| L | Länge unter Last / nachher | mm, cm, m, µm |  |
| Re | Streckgrenze | N/mm², MPa, kN/mm², Pa, GPa |  |
| Fe | Kraft an der Streckgrenze | N, kN, MN |  |
| Rm | Zugfestigkeit | N/mm², MPa, kN/mm², Pa, GPa |  |
| Fm | Höchstkraft (Bruch) | N, kN, MN |  |
| σzul | zulässige Spannung (ruhend) | N/mm², MPa, kN/mm², Pa, GPa |  |
| Fzul | zulässige Kraft | N, kN, MN |  |

</details>

**Beispielaufgaben im Programm:** Aufg.4: S0 bei d0=10 mm · Aufg.5: σ bei F=12500 N, S0=50 · Aufg.6: σzul bei Re=240 · Beispiel: σ bei 3000 N, A=1 cm² · Rückw.: F für σ=250, d0=10 · Rückw.: d0 für F=20kN, σzul=144 · σz bei d=8 mm, F=8 kN

<a id="t2"></a>
## 2. Hooke: σ = E·ε (Stab/Draht)

| Formel | Grundform | Umgestellt |
|---|---|---|
| Hookesches Gesetz | **σ = E·ε** | E = σ/ε<br>ε = σ/E |
| Spannung | **σ = F/A** | F = σ·A<br>A = F/σ |
| Querschnitt rund | **A = π·d²/4** | d = √(4·A/π) |
| Dehnung | **ε = Δl/l0** | Δl = ε·l0<br>l0 = Δl/ε |
| Längenänderung direkt | **Δl = σ·l0/E** | σ = Δl·E/l0<br>l0 = Δl·E/σ<br>E = σ·l0/Δl |
| Neue Länge | **l = l0 + Δl** | l0 = l - Δl<br>Δl = l - l0 |

<details><summary>Grössen, Einheiten, Werte-Listen</summary>

| Symbol | Bedeutung | Einheiten (Dropdown) | Werteliste |
|---|---|---|---|
| σ | Spannung | N/mm², MPa, kN/mm², Pa, GPa |  |
| E | Elastizitätsmodul | N/mm², MPa, kN/mm², Pa, GPa | Stahl = 210000; Grauguss GG = 120000; Kupfer = 130000; Alu ca. = 70000 |
| ε | Dehnung | 1, % |  |
| F | Kraft | N, kN, MN |  |
| A | Querschnitt | mm², cm², m² |  |
| d | Durchmesser | mm, cm, m, µm |  |
| Δl | Längenänderung | mm, cm, m, µm |  |
| l0 | Ausgangslänge | mm, cm, m, µm |  |
| l | neue Länge | mm, cm, m, µm |  |

</details>

**Beispielaufgaben im Programm:** Aufgabe: Stahldraht σ · Aufgabe: Stahldraht Δl · Rückw.: F für Δl=4.31 mm · Rückw.: E aus Messung

<a id="t3"></a>
## 3. Feder: F = D·s

| Formel | Grundform | Umgestellt |
|---|---|---|
| Hooke Feder | **F = D·s** | D = F/s<br>s = F/D |
| Längenänderung | **s = x - x0** | x = x0 + s<br>x0 = x - s |
| Gewichtskraft | **F = m·g** | m = F/g<br>g = F/m |
| D aus 2 Messpunkten | **D = (F2 - F1)/(x2 - x1)** | F2 = F1 + D·(x2 - x1)<br>F1 = F2 - D·(x2 - x1)<br>x2 = x1 + (F2 - F1)/D<br>x1 = x2 - (F2 - F1)/D |

<details><summary>Grössen, Einheiten, Werte-Listen</summary>

| Symbol | Bedeutung | Einheiten (Dropdown) | Werteliste |
|---|---|---|---|
| F | Kraft (Gewichtskraft) | N, kN, MN |  |
| D | Federkonstante | N/m, N/cm, N/mm |  |
| s | Verlängerung s=Δx | m, cm, mm, km, µm |  |
| x | Länge belastet | m, cm, mm, km, µm |  |
| x0 | Länge unbelastet | m, cm, mm, km, µm |  |
| m | Masse | kg, g |  |
| g | Erdbeschleunigung | m/s² | Standard 9.81 |
| F1 | Kraft Messpunkt 1 | N, kN, MN |  |
| F2 | Kraft Messpunkt 2 | N, kN, MN |  |
| x1 | Länge Messpunkt 1 | m, cm, mm, km, µm |  |
| x2 | Länge Messpunkt 2 | m, cm, mm, km, µm |  |

</details>

**Beispielaufgaben im Programm:** a) D: x0=15cm, F=0.6N, x=25cm · b) F bei s=7.5cm, D=0.06N/cm · c) Marke für F=0.4N · Masse 200 g, D=20 N/m -> s

<a id="t4"></a>
## 4. Reisslänge

| Formel | Grundform | Umgestellt |
|---|---|---|
| Reisslänge | **Lr = Rm/(ρ·g)** | Rm = Lr·ρ·g<br>ρ = Rm/(Lr·g)<br>g = Rm/(Lr·ρ) |
| Spannung durch Eigengewicht | **σz = ρ·l·g** | ρ = σz/(l·g)<br>l = σz/(ρ·g)<br>g = σz/(ρ·l) |
| Gewichtskraft | **G = m·g** | m = G/g<br>g = G/m |
| Masse | **m = ρ·V** | ρ = m/V<br>V = m/ρ |
| Volumen | **V = A·l** | A = V/l<br>l = V/A |

<details><summary>Grössen, Einheiten, Werte-Listen</summary>

| Symbol | Bedeutung | Einheiten (Dropdown) | Werteliste |
|---|---|---|---|
| Rm | Zugfestigkeit (σz=Rm) | Pa, N/mm², MPa, kPa, bar, GPa |  |
| ρ | Dichte | kg/m³, g/cm³, kg/dm³ | Messing = 8430; Stahl = 7850; Kupfer = 8960; Alu = 2700 |
| g | Erdbeschleunigung | m/s² | Standard 9.81 |
| Lr | Reisslänge | m, cm, mm, km, µm |  |
| σz | Spannung im Seil (Eigengewicht) | Pa, N/mm², MPa, kPa, bar, GPa |  |
| l | Seillänge | m, cm, mm, km, µm |  |
| A | Querschnitt | m², cm², mm², dm² |  |
| G | Gewichtskraft Seil | N, kN, MN |  |
| m | Masse Seil | kg, g, t |  |
| V | Volumen | m³, dm³, cm³ |  |

</details>

**Beispielaufgaben im Programm:** Aufgabe: Messingdraht Lr · Rückw.: Rm aus Lr=4.84 km · Messing Rm=580, ρ=8.55 -> Lr · Spannung in 1 km Stahlseil

<a id="t5"></a>
## 5. Druck p = F/A

| Formel | Grundform | Umgestellt |
|---|---|---|
| Druck | **p = F/A** | F = p·A<br>A = F/p |
| Fläche rund | **A = π·d²/4** | d = √(4·A/π) |
| Fläche Rechteck | **A = a·b** | a = A/b<br>b = A/a |

<details><summary>Grössen, Einheiten, Werte-Listen</summary>

| Symbol | Bedeutung | Einheiten (Dropdown) | Werteliste |
|---|---|---|---|
| p | Druck (σd) | Pa, N/mm², MPa, kPa, bar, GPa |  |
| F | Kraft | N, kN, MN |  |
| A | gedrückte Fläche | m², cm², mm², dm² |  |
| d | Durchmesser | m, cm, mm, km, µm |  |
| a | Seite a | m, cm, mm, km, µm |  |
| b | Seite b | m, cm, mm, km, µm |  |

</details>

**Beispielaufgaben im Programm:** Beispiel: A=200 cm², F=4 kN -> p · Rückw.: F bei 2 bar auf 200 cm²

<a id="t6"></a>
## 6. Abscherung τ = F/A

| Formel | Grundform | Umgestellt |
|---|---|---|
| Schubspannung | **τs = F/A** | F = τs·A<br>A = F/τs |
| Querschnitt rund (Bolzen) | **A = π·d²/4** | d = √(4·A/π) |
| Querschnitt Rechteck (Flachstahl) | **A = b·h** | b = A/h<br>h = A/b |

<details><summary>Grössen, Einheiten, Werte-Listen</summary>

| Symbol | Bedeutung | Einheiten (Dropdown) | Werteliste |
|---|---|---|---|
| τs | Schubspannung | N/mm², MPa, kN/mm², Pa, GPa |  |
| F | Querkraft | N, kN, MN |  |
| A | Abscherquerschnitt | mm², cm², m² |  |
| d | Bolzen-/Nietdurchmesser | mm, cm, m, µm |  |
| b | Breite | mm, cm, m, µm |  |
| h | Dicke | mm, cm, m, µm |  |

</details>

**Beispielaufgaben im Programm:** Bolzen Ø12, 8000 N · Frage1: Flachstahl 20x10, 15 kN · Beispiel: Flachstahl 25x12, 25 kN · Rückw.: d für 8 kN, τ=70.7

<a id="t7"></a>
## 7. Querdehnung & Poisson-Zahl

| Formel | Grundform | Umgestellt |
|---|---|---|
| Längsdehnung | **ε = Δl/l0** | Δl = ε·l0<br>l0 = Δl/ε |
| Querdehnung | **εq = Δd/d0** | Δd = εq·d0<br>d0 = Δd/εq |
| Poisson-Zahl | **µ = εq/ε** | εq = µ·ε<br>ε = εq/µ |
| Neuer Durchmesser | **d = d0 - Δd** | d0 = d + Δd<br>Δd = d0 - d |
| Neue Länge | **l = l0 + Δl** | l0 = l - Δl<br>Δl = l - l0 |
| Spannung | **σ = F/A** | F = σ·A<br>A = F/σ |
| Querschnitt rund | **A = π·d0²/4** | d0 = √(4·A/π) |
| Hooke | **σ = E·ε** | E = σ/ε<br>ε = σ/E |

<details><summary>Grössen, Einheiten, Werte-Listen</summary>

| Symbol | Bedeutung | Einheiten (Dropdown) | Werteliste |
|---|---|---|---|
| ε | Längsdehnung | 1, % |  |
| Δl | Längenänderung | mm, cm, m, µm |  |
| l0 | Ausgangslänge | mm, cm, m, µm |  |
| l | neue Länge | mm, cm, m, µm |  |
| εq | Querdehnung | 1, % |  |
| Δd | Durchmesser-/Dickenänderung | mm, cm, m, µm |  |
| d0 | ursprünglicher Durchmesser | mm, cm, m, µm |  |
| d | neuer Durchmesser | mm, cm, m, µm |  |
| µ | Poisson-Zahl | 1 | Stahl = 0.3; Grauguss GG = 0.25; Gummi = 0.5 |
| F | Zugkraft | N, kN, MN |  |
| A | Querschnitt | mm², cm², m² |  |
| σ | Spannung | N/mm², MPa, kN/mm², Pa, GPa |  |
| E | E-Modul | N/mm², MPa, kN/mm², Pa, GPa | Stahl = 210000; Grauguss GG = 120000; Kupfer = 130000; Alu ca. = 70000 |

</details>

**Beispielaufgaben im Programm:** Aufgabe: Alu-Stab Δd · Aufgabe: Alu-Stab neues d · Frage3: Stahl d0=20, ε=0.5% -> εq · Alu d=8, l=450, µ=0.33, +4 mm: Δd · Alu d=8, l=450, µ=0.33, +4 mm: d · Frage3: neuer Durchmesser · Rückw.: µ aus Messung

<a id="t8"></a>
## 8. Wärmedehnung & Wärmespannung

| Formel | Grundform | Umgestellt |
|---|---|---|
| Wärmespannung | **σθ = α·Δθ·E** | α = σθ/(Δθ·E)<br>Δθ = σθ/(α·E)<br>E = σθ/(α·Δθ) |
| Längenänderung | **Δl = l0·α·Δθ** | l0 = Δl/(α·Δθ)<br>α = Δl/(l0·Δθ)<br>Δθ = Δl/(l0·α) |
| Temperaturdifferenz | **Δθ = θ2 - θ1** | θ2 = θ1 + Δθ<br>θ1 = θ2 - Δθ |
| Dehnung | **ε = α·Δθ** | α = ε/Δθ<br>Δθ = ε/α |
| Hooke (allg.) | **σθ = E·ε** | E = σθ/ε<br>ε = σθ/E |
| Neue Länge | **l = l0 + Δl** | l0 = l - Δl<br>Δl = l - l0 |
| Kraft | **F = σθ·A** | σθ = F/A<br>A = F/σθ |
| Querschnitt rund | **A = π·d²/4** | d = √(4·A/π) |

<details><summary>Grössen, Einheiten, Werte-Listen</summary>

| Symbol | Bedeutung | Einheiten (Dropdown) | Werteliste |
|---|---|---|---|
| Δl | Längenänderung | mm, cm, m, µm |  |
| l0 | Ursprungslänge | mm, cm, m, µm |  |
| l | Länge nachher | mm, cm, m, µm |  |
| α | Längenausdehnungskoeff. | 1/K, 10^-6/K | Stahl = 1.2e-05; Alu ca. = 2.3e-05; Kupfer ca. = 1.65e-05 |
| Δθ | Temperaturdifferenz | K |  |
| θ1 | Temperatur vorher | °C |  |
| θ2 | Temperatur nachher | °C |  |
| σθ | Wärmespannung | N/mm², MPa, kN/mm², Pa, GPa |  |
| E | E-Modul | N/mm², MPa, kN/mm², Pa, GPa | Stahl = 210000; Grauguss GG = 120000; Kupfer = 130000; Alu ca. = 70000 |
| ε | (verhinderte) Dehnung | 1, % |  |
| F | Kraft auf Einspannung | N, kN, MN |  |
| A | Querschnitt | mm², cm², m² |  |
| d | Durchmesser | mm, cm, m, µm |  |

</details>

**Beispielaufgaben im Programm:** Frage5: Stahl, +50 K -> σϑ · Δl: 1 m Stahl um 50 K · Rückw.: Δϑ für σϑ=126

<a id="t9"></a>
## 9. Brinell HBW

| Formel | Grundform | Umgestellt |
|---|---|---|
| Brinellhärte | **HBW = 0.102·2·F/(π·D·(D - √(D² - d²)))** | F = HBW·π·D·(D - √(D² - d²))/(0.102·2)<br>D: numerisch<br>d = √(D² - (D - 0.102·2·F/(π·D·HBW))²) |
| Mittlerer Eindruckdurchmesser | **d = (d1 + d2)/2** | d1 = 2·d - d2<br>d2 = 2·d - d1 |
| Prüfkraft aus Kennzahl | **F = Fkp·9.80665** | Fkp = F/9.80665 |
| Beanspruchungsgrad | **BG = 0.102·F/D²** | F = BG·D²/0.102<br>D = √(0.102·F/BG) |
| Zugfestigkeit aus Härte | **Rm = k·HBW** | k = Rm/HBW<br>HBW = Rm/k |
| Gültigkeit min (EN ISO 6506) | **dmin = 0.24·D** | D = dmin/0.24 |
| Gültigkeit max (EN ISO 6506) | **dmax = 0.6·D** | D = dmax/0.6 |
| Kalottentiefe | **h = (D - √(D² - d²))/2** | D = (h² + d²/4)/h<br>d = √(D² - (D - 2·h)²) |
| Kalottenoberfläche | **A = π·D·h** | D = A/(π·h)<br>h = A/(π·D) |

<details><summary>Grössen, Einheiten, Werte-Listen</summary>

| Symbol | Bedeutung | Einheiten (Dropdown) | Werteliste |
|---|---|---|---|
| HBW | Brinellhärte | HBW |  |
| F | Prüfkraft | N, kN, MN | HBW10/3000 = 29420; HBW10/1500 = 14710; HBW10/1000 = 9807; HBW10/500 = 4903; HBW10/250 = 2452; HBW10/100 = 980.7; HBW5/750 = 7355; HBW5/250 = 2452; HBW5/125 = 1226; HBW5/62.5 = 612.9; HBW5/25 = 245.2; HBW2.5/187.5 = 1839; HBW2.5/62.5 = 612.9; HBW2.5/31.25 = 306.5; HBW2.5/15.625 = 153.2; HBW2.5/6.25 = 61.29; HBW1/30 = 294.2; HBW1/10 = 98.07; HBW1/5 = 49.03; HBW1/2.5 = 24.52; HBW1/1 = 9.807 |
| D | Kugeldurchmesser | mm, cm, m, µm | 10 mm = 10; 5 mm = 5; 2.5 mm = 2.5; 1 mm = 1 |
| d | Eindruckdurchmesser (Mittel) | mm, cm, m, µm |  |
| d1 | Eindruck Messung 1 | mm, cm, m, µm |  |
| d2 | Eindruck Messung 2 | mm, cm, m, µm |  |
| Fkp | Prüfkraft-Kennzahl (kp) | kp |  |
| BG | Beanspruchungsgrad 0.102F/D² | 1 | 30 = 30; 15 = 15; 10 = 10; 5 = 5; 2.5 = 2.5; 1 = 1 |
| Rm | Zugfestigkeit (Stahl) | N/mm², MPa, kN/mm², Pa, GPa |  |
| k | Faktor Rm/HB | N/mm² | C-,Cr-,CrMn-Stahl = 3.53; NiCr-Stahl = 3.33 |
| dmin | min. Eindruck 0.24·D | mm, cm, m, µm |  |
| dmax | max. Eindruck 0.6·D | mm, cm, m, µm |  |
| h | Kalottentiefe | mm, cm, m, µm |  |
| A | Kalottenoberfläche | mm², cm², m² |  |

</details>

**Beispielaufgaben im Programm:** Frage1: D=10, F=29420, d=4 · Frage3: Rm bei 225 HBW (3.53) · 305 HBW 2,5/187,5: F · Beanspruchungsgrad 10/3000 · Rückw.: d bei 229 HBW 10/3000 · Gültigkeitsbereich D=10

<a id="t10"></a>
## 10. Vickers HV

| Formel | Grundform | Umgestellt |
|---|---|---|
| Vickershärte (F in N) | **HV = 0.1891·F/d²** | F = HV·d²/0.1891<br>d = √(0.1891·F/HV) |
| Mittelwert Diagonalen | **d = (d1 + d2)/2** | d1 = 2·d - d2<br>d2 = 2·d - d1 |
| Prüfkraft aus Kennzahl | **F = Fkgf·9.80665** | Fkgf = F/9.80665 |
| Eindruckoberfläche | **A = d²/1.8544** | d = √(1.8544·A) |
| Mindestdicke | **smin = 1.5·d** | d = smin/1.5 |
| Abstand Eindrücke Stahl/Cu | **aE = 3·d** | d = aE/3 |
| Abstand Rand Stahl/Cu | **aR = 2.5·d** | d = aR/2.5 |
| Abstand Eindrücke Leichtmetall | **aEL = 6·d** | d = aEL/6 |
| Abstand Rand Leichtmetall | **aRL = 3·d** | d = aRL/3 |
| Messfehler Diagonale | **HVa = HVw/f²** | HVw = HVa·f²<br>f = √(HVw/HVa) |
| Abweichung in % | **Abw = (HVa - HVw)/HVw·100** | HVa = HVw·(1 + Abw/100)<br>HVw = HVa/(1 + Abw/100) |

<details><summary>Grössen, Einheiten, Werte-Listen</summary>

| Symbol | Bedeutung | Einheiten (Dropdown) | Werteliste |
|---|---|---|---|
| HV | Vickershärte | HV |  |
| F | Prüfkraft | N, kN, MN | HV0.1 = 0.9807; HV0.2 = 1.961; HV0.5 = 4.903; HV1 = 9.807; HV2 = 19.61; HV3 = 29.42; HV5 = 49.03; HV10 = 98.07; HV20 = 196.1; HV30 = 294.2; HV50 = 490.3; HV100 = 980.7 |
| d | mittlere Diagonale | mm, cm, m, µm |  |
| d1 | Diagonale 1 | mm, cm, m, µm |  |
| d2 | Diagonale 2 | mm, cm, m, µm |  |
| Fkgf | Prüfkraft-Kennzahl (kgf) | kgf |  |
| A | Eindruckoberfläche | mm², cm², m² |  |
| smin | Mindest-Probendicke (d<=2/3 s) | mm, cm, m, µm |  |
| aE | Abstand Eindrücke (Stahl/Cu) 3d | mm, cm, m, µm |  |
| aR | Abstand Rand (Stahl/Cu) 2.5d | mm, cm, m, µm |  |
| aEL | Abstand Eindrücke Leichtmet. 6d | mm, cm, m, µm |  |
| aRL | Abstand Rand Leichtmet. 3d | mm, cm, m, µm |  |
| HVw | wahrer Härtewert | HV |  |
| HVa | abgelesener Härtewert | HV |  |
| f | Faktor d zu gross (1.10=+10%) | 1 |  |
| Abw | Abweichung | % |  |

</details>

**Beispielaufgaben im Programm:** Beispiel: 98.07 N, 0.248/0.252 · Frage4: 49.03 N, 0.198/0.202 · Frage5: 300 HV, d +10% -> HVa · Frage5: Abweichung % · 440 HV 30/20: Prüfkraft · 210 HV 50/30: Prüfkraft · Rückw.: d bei 232 HV5

<a id="t11"></a>
## 11. Rockwell HRC/HRB/Super

| Formel | Grundform | Umgestellt |
|---|---|---|
| Rockwell Diamant (C,A,D) | **HRC = 100 - tb/0.002** | tb = (100 - HRC)·0.002 |
| Rockwell Kugel (B,E..K) | **HRB = 130 - tb/0.002** | tb = (130 - HRB)·0.002 |
| Super-Rockwell (N,T) | **HRN = 100 - tb/0.001** | tb = (100 - HRN)·0.001 |
| Mindestdicke 10·tb | **smin = 10·tb** | tb = smin/10 |
| Mindestdicke ISO Kugel | **smISO = 15·tb** | tb = smISO/15 |
| Gesamtkraft | **F = F0 + F1** | F0 = F - F1<br>F1 = F - F0 |
| kp in N (g=9.81) | **F = Fkp·9.81** | Fkp = F/9.81 |

<details><summary>Grössen, Einheiten, Werte-Listen</summary>

| Symbol | Bedeutung | Einheiten (Dropdown) | Werteliste |
|---|---|---|---|
| tb | bleibende Eindringtiefe | mm, cm, m, µm |  |
| HRC | Diamant (HRC/HRA/HRD) | HRC |  |
| HRB | Kugel (HRB/E/F/G/H/K) | HRB |  |
| HRN | Super-Rockwell (N/T) | HR N/T |  |
| smin | Mindestdicke 10·tb | mm, cm, m, µm |  |
| smISO | Mindestdicke ISO Kugel 15·tb | mm, cm, m, µm |  |
| F | Prüfgesamtkraft | N, kN, MN | HRC 1471 = 1471; HRA 588.4 = 588.4; HRB 980.7 = 980.7; 15N/T 147.1 = 147.1; 30N/T 294.2 = 294.2; 45N/T 441.3 = 441.3 |
| F0 | Prüfvorkraft | N, kN, MN | Normal 98.07 = 98.07; Super 29.42 = 29.42 |
| F1 | Prüfzusatzkraft | N, kN, MN |  |
| Fkp | Kraft in kp | kp |  |

</details>

**Beispielaufgaben im Programm:** Frage1a: Diamant, tb=0.076 · Frage1b: Kugel, tb=0.110 · Frage2a: tb bei 60 HRB · Frage2b: Mindestdicke 60 HRB · Frage3c: HR30N, tb=0.036 · Frage3b: F1 bei 30kp/3kp · Beispiel: Diamant tb=0.082 · Beispiel: Kugel tb=0.082 · Beispiel: Super tb=0.082 · Klinge 58 HRC: tb · Zahnrad 60 HRC: Mindestdicke

<a id="t12"></a>
## 12. El.-chem. Korrosion & Schutz

| Formel | Grundform | Umgestellt |
|---|---|---|
| Zellspannung | **U = φK - φA** | φK = U + φA<br>φA = φK - U |
| Schutzstrom | **I = j·A** | j = I/A<br>A = I/j |
| Mantelfläche Zylinder | **A = π·d·h** | d = A/(π·h)<br>h = A/(π·d) |
| Faraday (Anodenabtrag) | **m = M·I·t/(z·F)** | M = m·z·F/(I·t)<br>I = m·z·F/(M·t)<br>t = m·z·F/(M·I)<br>z = M·I·t/(m·F)<br>F = M·I·t/(m·z) |
| Lebensdauer Zinkschicht | **tz = s/v** | s = tz·v<br>v = s/tz |

<details><summary>Grössen, Einheiten, Werte-Listen</summary>

| Symbol | Bedeutung | Einheiten (Dropdown) | Werteliste |
|---|---|---|---|
| U | Zellspannung (>0: läuft/geeignet) | V, mV |  |
| φK | Potential edel/Kathode/Bauteil | V | Mg = -2.34; Al = -1.67; Zn = -0.76; Cr = -0.71; Fe/Stahl = -0.44; Cd = -0.4; Ni = -0.25; Sn = -0.14; Pb = -0.12; H2 = 0; Cu = 0.34; Ag = 0.8; Au = 1.42 |
| φA | Potential unedel/Anode/Opfer | V | Mg = -2.34; Al = -1.67; Zn = -0.76; Cr = -0.71; Fe/Stahl = -0.44; Cd = -0.4; Ni = -0.25; Sn = -0.14; Pb = -0.12; H2 = 0; Cu = 0.34; Ag = 0.8; Au = 1.42 |
| I | Schutzstrom | A, mA |  |
| j | Schutzstromdichte | A/m², mA/m² |  |
| A | Fläche | m², cm², mm², dm² |  |
| d | Tankdurchmesser | m, cm, mm, km, µm |  |
| h | Tankhöhe | m, cm, mm, km, µm |  |
| m | Anodenmasse | g, kg |  |
| M | Molare Masse | g/mol | Zn = 65.4; Mg = 24.3; Al = 27 |
| t | Zeit | s, h, d, a |  |
| z | Ladungszahl | 1 | Zn 2 = 2; Mg 2 = 2; Al 3 = 3 |
| F | Faraday-Konstante | C/mol | Standard 96485 |
| s | Schichtdicke Zink | µm, mm |  |
| v | Abtrag pro Jahr | µm/a |  |
| tz | Lebensdauer Zinkschicht | a |  |

</details>

**Beispielaufgaben im Programm:** Frage2: Fe-Schraube in Cu · Opferanode Mg für Stahl · Kupfer als 'Anode' (falsch) · Boiler: Zink · Boiler: Blei · Brückenpfeiler 60 m², 20 mA/m² · Öltank d=4, h=6, 150 mA/m² · Zinkschicht 85 µm, 1.5 µm/a · Zinkanode 2.5 kg, 50 mA -> t

<a id="t13"></a>
## 13. Chemische Korrosion (Stöchiom.)

| Formel | Grundform | Umgestellt |
|---|---|---|
| Stoffmenge Metall | **n(Me) = m(Me)/M(Me)** | m(Me) = n(Me)·M(Me)<br>M(Me) = m(Me)/n(Me) |
| Verhältnis 4 Me : 3 O2 | **n(O2) = 0.75·n(Me)** | n(Me) = n(O2)/0.75 |
| Masse O2 | **m(O2) = n(O2)·M(O2)** | n(O2) = m(O2)/M(O2)<br>M(O2) = m(O2)/n(O2) |
| Massenerhaltung | **m(Oxid) = m(Me) + m(O2)** | m(Me) = m(Oxid) - m(O2)<br>m(O2) = m(Oxid) - m(Me) |

<details><summary>Grössen, Einheiten, Werte-Listen</summary>

| Symbol | Bedeutung | Einheiten (Dropdown) | Werteliste |
|---|---|---|---|
| m(Me) | Masse Metall | g, kg |  |
| M(Me) | Molare Masse Metall | g/mol | Al = 27; Fe = 55.85 |
| n(Me) | Stoffmenge Metall | mol |  |
| n(O2) | Stoffmenge O2 (= 3/4·n(Me)) | mol |  |
| M(O2) | Molare Masse O2 | g/mol | Standard 32 |
| m(O2) | Masse Sauerstoff | g, kg |  |
| m(Oxid) | Masse Oxid | g, kg |  |

</details>

**Beispielaufgaben im Programm:** 108 g Al -> m(O2) · 108 g Al -> m(Al2O3)

<a id="t14"></a>
## 14. Piezoeffekt

| Formel | Grundform | Umgestellt |
|---|---|---|
| Direkter Effekt (Ladung) | **Q = d·F** | d = Q/F<br>F = Q/d |
| Spannung am Sensor | **U = Q/C** | Q = U·C<br>C = Q/U |
| Inverser Effekt / Stapel | **Δl = n·d·U** | n = Δl/(d·U)<br>d = Δl/(n·U)<br>U = Δl/(n·d) |
| Feldstärke | **E = U/h** | U = E·h<br>h = U/E |
| Blockierkraft | **FBlock = k·Δl0** | k = FBlock/Δl0<br>Δl0 = FBlock/k |
| Arbeit im Arbeitspunkt | **W = Fa·sa** | Fa = W/sa<br>sa = W/Fa |
| Stapelhöhe | **hst = n·hs** | n = hst/hs<br>hs = hst/n |
| Relative Dehnung | **εrel = Δl/hst** | Δl = εrel·hst<br>hst = Δl/εrel |
| Beschleunigungssensor F=m·a | **F = m·a** | m = F/a<br>a = F/m |
| Betriebsgrenze PZT | **Tmax = 0.5·TC** | TC = Tmax/0.5 |
| Frequenzteiler Uhr | **fout = f/2^nT** | f = fout·2^nT<br>nT = ln(f/fout)/ln(2) |

<details><summary>Grössen, Einheiten, Werte-Listen</summary>

| Symbol | Bedeutung | Einheiten (Dropdown) | Werteliste |
|---|---|---|---|
| Q | Ladung | C, pC, nC, µC |  |
| d | Ladungskonstante d11/d33 | C/N, pC/N, pm/V | Quarz d11 = 2.3e-12; LiNbO3 = 6e-12; PVDF = 3.3e-11; BaTiO3 = 1.91e-10; PIC181 hart = 2.65e-10; PZT-4 hart = 2.89e-10; PIC255 weich = 4e-10; PZT-5H = 5.93e-10; PIC153 = 6e-10; Kistler 9001C = 4.1e-12 |
| F | Kraft | N, kN, MN |  |
| C | Kapazität | F, pF, nF, µF |  |
| U | Spannung | V, mV, kV |  |
| Δl | Hub / Längenänderung | m, µm, nm, pm, mm |  |
| n | Anzahl Schichten (1 = Einzel) | 1 | Standard 1 |
| E | el. Feldstärke | V/m, V/mm, kV/mm |  |
| h | Dicke Element | m, mm, µm |  |
| FBlock | Blockierkraft | N, kN, MN |  |
| k | Steifigkeit | N/m, N/µm |  |
| Δl0 | Leerlaufhub | m, µm |  |
| W | Arbeit | J, mJ |  |
| Fa | Kraft im Arbeitspunkt | N, kN, MN |  |
| sa | Weg im Arbeitspunkt | m, µm |  |
| hst | Stapelhöhe | m, mm |  |
| hs | Schichtdicke | m, mm, µm |  |
| εrel | relative Dehnung | 1, % |  |
| m | seismische Masse | kg, g |  |
| a | Beschleunigung | m/s² |  |
| TC | Curie-Temperatur | °C |  |
| Tmax | max. Betriebstemperatur | °C |  |
| f | Quarzfrequenz | Hz, kHz | Standard 32768 |
| nT | Anzahl Teilerstufen | 1 |  |
| fout | Ausgangsfrequenz | Hz |  |

</details>

**Beispielaufgaben im Programm:** Quarz: d=2.3pC/N, F=100N -> Q · ... U bei C=10 pF · ... U bei C=20 pF (Kabel) · Einzelelement 600pm/V, 100V · Stapel 200 Schichten, 100 V · Blockierkraft 100 N/µm, 8 µm · Arbeit 400 N über 4 µm · Stapelhöhe 200 x 0.1 mm · Nanopos.: 400 pm/V, 1 mV · Uhr: Teilerstufen 32768->1Hz

<a id="t15"></a>
## 15. Leiter-, Lot- & Isolierstoffe

| Formel | Grundform | Umgestellt |
|---|---|---|
| Leiterwiderstand | **R = ρ·l/A** | ρ = R·A/l<br>l = R·A/ρ<br>A = ρ·l/R |
| Durchschlagfestigkeit | **Ed = U/d** | U = Ed·d<br>d = U/Ed |
| Kapazität Plattenkondensator | **C = ε0·εr·Ap/dp** | ε0 = C·dp/(εr·Ap)<br>εr = C·dp/(ε0·Ap)<br>Ap = C·dp/(ε0·εr)<br>dp = ε0·εr·Ap/C |
| Dichte | **ρm = m/V** | m = ρm·V<br>V = m/ρm |

<details><summary>Grössen, Einheiten, Werte-Listen</summary>

| Symbol | Bedeutung | Einheiten (Dropdown) | Werteliste |
|---|---|---|---|
| R | Widerstand | Ω, kΩ, MΩ, mΩ |  |
| ρ | spez. Widerstand | Ω·mm²/m, Ω·m, µΩ·m | Kupfer = 0.0178; Aluminium = 0.0278; Silber = 0.016; Gold = 0.022 |
| l | Leiterlänge | m, km, cm, mm |  |
| A | Querschnitt | mm², cm², m² |  |
| Ed | Durchschlagfestigkeit | kV/mm, V/mm, kV/cm | Papier ca. = 10; Gummi ca. = 25; Luft ca. = 3 |
| U | Spannung | kV, V |  |
| d | Dicke Isolierung / Abstand | mm, µm, cm |  |
| C | Kapazität | F, pF, nF, µF |  |
| ε0 | el. Feldkonstante | F/m | Standard 8.854e-12 |
| εr | Permittivitätszahl | 1 | Luft = 1; Papier ca. = 2.5; Glimmer ca. = 6; PVC ca. = 3.5 |
| Ap | Plattenfläche | m², cm², mm² |  |
| dp | Plattenabstand | m, mm, µm |  |
| m | Masse | g, kg |  |
| V | Volumen | cm³, dm³, m³ |  |
| ρm | Dichte | g/cm³, kg/dm³, kg/m³ |  |

</details>

**Beispielaufgaben im Programm:** Cu-Leitung 100 m, 1.5 mm² · Isolierung: U=75 V, Ed=15 kV/mm -> d · Plattenkondensator 1 cm², 0.1 mm, εr=2.5

<a id="t16"></a>
## 16. Härteprüfung Vergleich & Mohs

Nur Theorie/Merkblatt (keine Rechenformeln).
