# WZT-Formelrechner für den TI-Nspire CX II

Ein Lua-Programm für den **TI-Nspire CX / CX II (auch CAS)**, das alle Formeln der Werkstofftechnik (Festigkeit, Härteprüfung, Korrosion, Piezoeffekt, Leiter- und Isolierstoffe) enthält und **den vollständigen Lösungsweg** anzeigt: Gegeben → Gesucht → Formel → Umstellung → Eingesetzt mit Einheiten → Resultat.

- **16 Themen, 97 Formeln, 280 Umstellungen.** Jede Formel lässt sich nach jeder Grösse auflösen.
- **Formelketten werden automatisch gelöst.** Beispiel: gegeben sind *d, F, l0, E*, gesucht ist *Δl*. Der Rechner geht über *A → σ → Δl*.
- **Einheiten per Dropdown** (mm/cm/m, N/kN, N/mm²/Pa/bar, pC/N, µm …), Umrechnung erfolgt automatisch.
- **Wertelisten** für Werkstoff- und Normwerte: E-Modul, Poisson-Zahl, α, Dichte, Spannungsreihe, Brinell-/Vickers-/Rockwell-Prüfkräfte, Piezo-Konstanten.
- **Signifikante Stellen** einstellbar, Standard ist 3.
- **83 Beispielaufgaben** lassen sich direkt laden und rechnen.
- Zu jedem Thema gibt es ein **Merkblatt** mit Theorie und Antworten auf Verständnisfragen.
- **Suche** über alle Formeln und Stichworte.

![Echte TI-Nspire-Software mit geöffnetem WZT.tns](docs/img/00_ti_software_echt.png)
*WZT.tns geöffnet in der TI-Nspire CX CAS Student Software (Lösungsweg «Druck»).*

---

## Inhalt

1. [Installation](#installation)
2. [Bedienung Schritt für Schritt](#bedienung-schritt-für-schritt)
3. [Tastenübersicht](#tastenübersicht)
4. [Themen und Formeln](#themen-und-formeln)
5. [Projektaufbau](#projektaufbau)
6. [Selbst bauen](#selbst-bauen)
7. [Technische Details](#technische-details)
8. [Bekannte Einschränkungen](#bekannte-einschränkungen)

---

## Installation

Die fertige Datei liegt unter **[`dist/WZT.tns`](dist/WZT.tns)**.

| Weg | Vorgehen |
|---|---|
| **TI-Nspire Student/Teacher Software** (Windows/Mac) | `WZT.tns` per Doppelklick öffnen, oder in der Software *Datei → Öffnen*. Zum Übertragen auf den Rechner: Rechner per USB anschliessen, Datei im *Inhalts-Explorer* auf den Rechner ziehen. |
| **TI Connect™ CE / Nspire Computer Link** | Rechner anschliessen, `WZT.tns` in den Ordner *Meine Dokumente* ziehen. |
| **Linux (libnspire)** | `nsp send WZT.tns /WZT.tns` |

Auf dem Rechner: **Home → Meine Dokumente → WZT** öffnen. Getestet mit OS **5.30** und **6.20** (CX II CAS) sowie mit der TI-Nspire CX CAS Student Software. Nötig ist mindestens OS 3.0.2, weil die Lua-API 2.0 verwendet wird.

---

## Bedienung Schritt für Schritt

> Die roten Nummern in den Bildern gehören zu den Erklärungen unter dem jeweiligen Bild.

### 1. Hauptmenü

![Hauptmenü](docs/img/01_hauptmenue.png)

| Nr | Element | Erklärung |
|---|---|---|
| 1 | Titelleiste | Programmname, rechts die eingestellten signifikanten Stellen |
| 2 | Themenliste | 16 Themen plus *Suche*, *Einstellungen*, *Hilfe*. Mit ↑↓ wählen und **Enter**, oder **Nummer tippen**: `1` springt zu 1, nochmals `1` (innert 1,5 s) springt zu 11, dann **Enter**. Rechts in der Titelleiste erscheint dabei «Nr 11_» |
| 3 | Bildlaufleiste | zeigt, wo man in der Liste ist (die Liste ist länger als der Bildschirm) |
| 4 | Fusszeile | Tastenhinweise. Tippt man einen **Buchstaben**, startet direkt die Suche |

**Nummernwahl:**
- Ungültige Nummern werden ignoriert, z. B. `0` oder `1`,`9` (19 gibt es nicht; daraus wird 9).
- Nach 1,5 s Pause beginnt die Eingabe neu.
- Die Pfeiltasten löschen eine angefangene Nummer.

### 2. Themenmenü

![Themenmenü](docs/img/02_themenmenue.png)

| Nr | Menüpunkt | Inhalt |
|---|---|---|
| 1 | **Rechner** | Werte eingeben und Lösungsweg berechnen (siehe unten). In kurzen Listen öffnet die **Ziffer** den Eintrag sofort: `1` = Rechner, `2` = Formeln, `3` = Beispiele, `4` = Theorie |
| 2 | **Formeln** | alle Formeln des Themas, jede nach jeder Grösse umgestellt, dazu Einheiten und Wertelisten |
| 3 | **Beispielaufgaben** | fertige Aufgaben: Mit Enter werden die Werte geladen und der Lösungsweg angezeigt |
| 4 | **Theorie / Merkblatt** | Definitionen, Merkzahlen, Vor- und Nachteile, Antworten auf typische Verständnisfragen |

### 3. Der Rechner: drei Spalten pro Zeile

![Rechner – Spalten](docs/img/03_rechner_spalten.png)

| Nr | Element | Erklärung |
|---|---|---|
| 1 | **Kästchen «gesucht»** | Hier die gesuchte Grösse ankreuzen: Spalte mit ◄ wählen, dann **Enter** drücken |
| 2 | Symbol | Formelzeichen der Grösse (σ, E, ε, F, A …) |
| 3 | **Wertfeld** | Zahl eintippen. Möglich sind auch `2.5E-3`, `3*10^-6`, Klammern und π |
| 4 | **Einheit ▼** | Dropdown für die Einheit (Enter öffnet es) |
| 5 | Fusszeile | Name der Grösse und was die Tasten in der aktuellen Spalte bewirken |
| 6 | sig | eingestellte signifikante Stellen |

Der **blaue Rahmen** zeigt die aktive Spalte. Mit ◄► wechselt man die Spalte, mit ↑↓ die Zeile.

### 4. Werteliste (Werkstoff- und Normwerte)

![Werteliste](docs/img/04_werteliste.png)

| Nr | Erklärung |
|---|---|
| 1 | Im Wertfeld **Enter** (oder **Tab**) drücken: Es öffnet sich die Werteliste dieser Grösse, hier der E-Modul |
| 2 | Mit ↑↓ wählen und mit **Enter** übernehmen. Der Wert wird in der Grundeinheit eingetragen, mit **Esc** bricht man ab |

### 5. Werte eingeben und Gesuchtes ankreuzen

![Eingabe und Gesucht](docs/img/05_eingabe_gesucht.png)

| Nr | Erklärung |
|---|---|
| 1 | Angekreuztes Kästchen (orange): Diese Grösse ist **gesucht** |
| 2 | Das Feld zeigt **? GESUCHT** |
| 3 | Eingetippte Werte gelten als **gegeben** |
| 4 | aktives Feld mit Cursor |

### 6. Einheit per Dropdown wählen

![Einheiten-Dropdown](docs/img/06_einheit_dropdown.png)

| Nr | Erklärung |
|---|---|
| 1 | Dropdown mit allen Einheiten der Grösse (nummeriert). Mit ↑↓ wählen und **Enter**, oder **Ziffer** tippen (wählt und übernimmt sofort). **Esc** bricht ab |
| 2 | Einheitenfeld der aktiven Zeile (blauer Rahmen) |

### 7. Berechnen

![BERECHNEN-Knopf](docs/img/07_berechnen_knopf.png)

| Nr | Erklärung |
|---|---|
| 1 | Ganz unten in der Liste liegt der grüne Knopf **BERECHNEN**. Dort **Enter** drücken, oder jederzeit die Taste **=** |
| 2 | Die Fusszeile zeigt, was gesucht ist, oder erinnert daran, zuerst eine Grösse anzukreuzen |

### 8. Lösungsweg

![Lösungsweg Anfang](docs/img/08_loesungsweg_anfang.png)

| Nr | Erklärung |
|---|---|
| 1 | **Gegeben:** alle eingegebenen Werte, bei anderen Einheiten mit Umrechnung (z. B. `l0 = 1.488 m = 1488 mm`) |
| 2 | **Gesucht:** Grösse und Einheit |
| 3 | **Schritt n:** Name der verwendeten Formel (mehrere Schritte werden automatisch verkettet) |
| 4 | **Formel:** Grundform |
| 5 | **Eingesetzt:** Zahlen mit Einheiten |
| 6 | **Zwischenergebnis** (mit zusätzlichen Stellen) |
| 7 | Zeilenzähler. Mit ↑↓ blättert man zeilenweise, mit ◄► seitenweise |

![Lösungsweg Resultat](docs/img/09_loesungsweg_resultat.png)

| Nr | Erklärung |
|---|---|
| 1 | **RESULTAT** mit den eingestellten signifikanten Stellen, in der gewählten Einheit |
| 2 | dasselbe Resultat in allen anderen Einheiten |

Ist die gesuchte Grösse nach einer Formel aufgelöst (z. B. bei Rückwärtsaufgaben), erscheint zusätzlich die Zeile **«Umgestellt: …»**. Je nach Thema folgen automatische Hinweise:
- Brinell: Gültigkeit 0,24·D ≤ d ≤ 0,6·D und Beanspruchungsgrad
- Rockwell: Mindestdicke 10·tb
- Korrosion: ob ein Metall als Opferanode geeignet ist
- Wärmespannung: ist unabhängig von der Länge

### 9. Zurück zur Eingabe

![Zurück im Rechner](docs/img/10_zurueck_rechner.png)

| Nr | Erklärung |
|---|---|
| 1 | Mit **Esc** kommt man zurück zur Eingabe. Das gesuchte Feld zeigt jetzt das Resultat (`? = 4.31`) |
| 2 | Berechnete Zwischenwerte erscheinen grau (`=3.14`) |

**Zurückrechnen:** Ein Resultat eintippen und eine andere Grösse ankreuzen, dann **BERECHNEN**.

### 10. Formeln, Beispiele, Theorie

![Formeln](docs/img/11_formeln.png)

| Nr | Erklärung |
|---|---|
| 1 | Formelname |
| 2 | Grundform |
| 3 | alle Umstellungen (bei Formeln ohne einfache Umstellung steht «numerisch»; der Rechner löst sie dann selbst) |

![Beispielaufgaben](docs/img/12_beispiele.png)

| Nr | Erklärung |
|---|---|
| 1 | Liste der Beispielaufgaben. Mit **Enter** oder der **Nummer** werden die Werte geladen und der Lösungsweg erscheint sofort (Bild unten) |

![Beispiel gelöst](docs/img/13_beispiel_loesung.png)

![Theorie](docs/img/14_theorie.png)

| Nr | Erklärung |
|---|---|
| 1 | Überschrift (blau) |
| 2 | Stichpunkte. Lange Zeilen werden umgebrochen, nichts wird abgeschnitten |

### 11. Suche

![Suche](docs/img/15_suche.png)

| Nr | Erklärung |
|---|---|
| 1 | Suchbegriff eintippen (Gross-/Kleinschreibung und Umlaute egal, mehrere Wörter möglich) |
| 2 | Treffer: Formel mit Thema oder Merkblatt. Mit **Enter** öffnet sich der Rechner mit dieser Formel als «gesucht» bzw. das Merkblatt |

### 12. Einstellungen

![Einstellungen](docs/img/16_einstellungen.png)

| Nr | Erklärung |
|---|---|
| 1 | Signifikante Stellen 1–8 (◄► oder Ziffer), Standard 3. Die Einstellung wird im Dokument gespeichert |

### 13. Wenn Angaben fehlen

![Fehlende Angaben](docs/img/17_fehlende_angaben.png)

| Nr | Erklärung |
|---|---|
| 1 | Meldung, dass mit den Angaben nicht gerechnet werden kann |
| 2 | Alle Formeln mit der gesuchten Grösse und welche Werte dafür noch fehlen |

---

## Tastenübersicht

| Taste | Hauptmenü / Listen | Rechner | Lösungsweg / Texte |
|---|---|---|---|
| ↑ ↓ | wählen | Zeile | Zeile scrollen |
| 0–9 | Nummer wählen: kurze Listen öffnen sofort, lange Listen 1,1 → 11 und Enter | Zahl eintippen | – |
| ◄ ► | seitenweise | Spalte wechseln (gesucht · Wert · Einheit) | seitenweise |
| Enter | öffnen | Spalte gesucht: an/aus · Wert: Werteliste · Einheit: Dropdown · Knopf: berechnen | – |
| = | – | berechnen | – |
| Tab | – | Werteliste | – |
| del / clear | – | Zeichen löschen / Feld leeren | – |
| menu | Hauptmenü, Suche, Hilfe, sig. Stellen | zusätzlich: Berechnen, alle Felder leeren | – |
| esc | eine Ebene zurück: Lösungsweg → Eingabe → Themenmenü → Hauptmenü | | |
| home / on | Programm verlassen (diese Taste behandelt das Betriebssystem) | | |

---

## Themen und Formeln

| Nr | Thema | Beispiele für Formeln |
|---:|---|---|
| 1 | Zug & Spannungs-Dehnungs-Diagramm | σ = F/S0 · S0 = π·d0²/4 · ε = ΔL/L0 · σzul = 0,6·Re |
| 2 | Hooke | σ = E·ε · Δl = σ·l0/E |
| 3 | Feder | F = D·s · D = (F2 − F1)/(x2 − x1) |
| 4 | Reisslänge | Lr = Rm/(ρ·g) · σz = ρ·l·g |
| 5 | Druck | p = F/A |
| 6 | Abscherung | τs = F/A |
| 7 | Querdehnung & Poisson | εq = Δd/d0 · µ = εq/ε |
| 8 | Wärmedehnung & -spannung | Δl = l0·α·Δθ · σθ = α·Δθ·E |
| 9 | Brinell | HBW = 0,102·2F/(π·D·(D − √(D² − d²))) · Rm = 3,53·HB · 0,102·F/D² |
| 10 | Vickers | HV = 0,1891·F/d² · d = (d1 + d2)/2 |
| 11 | Rockwell | HRC = 100 − tb/0,002 · HRB = 130 − tb/0,002 · HR N/T = 100 − tb/0,001 |
| 12 | Elektrochemische Korrosion & Schutz | U = φK − φA · I = j·A · m = M·I·t/(z·F) |
| 13 | Chemische Korrosion | n = m/M · 4 Me + 3 O2 |
| 14 | Piezoeffekt | Q = d·F · U = Q/C · Δl = n·d33·U · FBlock = k·Δl0 |
| 15 | Leiter-, Lot- & Isolierstoffe | R = ρ·l/A · Ed = U/d · C = ε0·εr·A/d · ρ = m/V (Merkblatt: Kontaktwerkstoffe, Lote, RoHS, Reflow-Löten) |
| 16 | Härteprüfung Vergleich & Mohs | nur Merkblatt |

Die **vollständige Liste** mit allen Umstellungen, Einheiten und Wertelisten steht in **[`docs/FORMELN.md`](docs/FORMELN.md)**. Eine druckbare Kurzanleitung gibt es als [`docs/WZT_tns_Anleitung.pdf`](docs/WZT_tns_Anleitung.pdf).

---

## Projektaufbau

```
├── README.md                 diese Anleitung
├── dist/
│   ├── WZT.tns               fertiges Programm für den TI-Nspire
│   └── WZT.lua               Lua-Quelltext (Daten + Programm in einer Datei)
├── src/
│   └── core.lua              Programmkern: Zahlen-Parser, Formatierung, Lösungsketten-Engine, numerischer Löser, Oberfläche
└── docs/
    ├── FORMELN.md            vollständige Formelübersicht
    ├── WZT_tns_Anleitung.pdf druckbare Kurzanleitung
    └── img/                  Screenshots
```

---

## Selbst bauen

Die `.tns` lässt sich aus dem Lua-Quelltext mit [Luna](https://github.com/ndless-nspire/Luna) neu erzeugen:

```bash
luna dist/WZT.lua dist/WZT.tns
```

Alle Umstellungen wurden numerisch gegen die jeweilige Grundformel geprüft (280 Umstellungen, 0 Fehler), und alle 83 Beispielaufgaben liefern die Musterlösung.

---

## Technische Details

- **Lösungsketten-Engine:** Bekannt sind die eingegebenen Werte. Das Programm wendet so lange Formeln an, bei denen genau eine Grösse unbekannt ist, bis die gesuchte Grösse gefunden ist. Danach entfernt es alle Schritte, die für das Resultat nicht nötig sind. So entstehen mehrstufige Lösungswege wie *d → A → σ → Δl* automatisch.
- **Numerischer Löser:** Für Grössen ohne geschlossene Umstellung (z. B. Kugeldurchmesser D in der Brinell-Formel) sucht er Vorzeichenwechsel auf einer logarithmischen Skala von 10⁻¹⁵ bis 10¹⁵ und halbiert das Intervall danach (Bisektion).
- **Einheiten:** Jede Grösse hat eine Grundeinheit, mit der intern gerechnet wird (Festigkeit: N, mm, N/mm²; Reisslänge, Druck, Piezo: SI-Einheiten). Eingaben in anderen Einheiten werden umgerechnet und im Lösungsweg angezeigt.
- **Zahlenformat:** signifikante Stellen nach Einstellung. Bei sehr grossen oder kleinen Werten wird die E-Schreibweise verwendet (`1.20E-12`).
- **Eingabe:** eigener Ausdrucksparser (keine Abhängigkeit von `math.eval`). Er versteht die Sonderzeichen der Nspire-Tastatur (`ᴇ`, `−`, `π`, `·`, `²`).
- **Darstellung:** 318 × 212 Pixel. Text wird nach Wörtern umgebrochen, der Zeilenabstand richtet sich nach der tatsächlichen Schrifthöhe, Listen haben Bildlaufleisten.
- **Speichern:** Die signifikanten Stellen werden über `on.save`/`on.restore` im Dokument gespeichert.

---

## Bekannte Einschränkungen

- Die **Home/on-Taste** verarbeitet das Betriebssystem. Sie verlässt das Programm, ein Lua-Programm kann sie nicht abfangen.
- Die Screenshots in diesem README stammen aus einem Simulator und verwenden eine Ersatzschrift. Auf dem Rechner sieht die Schrift leicht anders aus, das Layout passt sich automatisch an (siehe erstes Bild aus der echten TI-Software).
- Rundteile, Messunsicherheiten und Umrechnungen zwischen Härteskalen sind nicht enthalten, weil es dafür nur Näherungstabellen gibt.

---

Erstellt von **Nils Achermann**
