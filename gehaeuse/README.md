# Gehäuse

Eng anliegendes Gehäuse für den **PicoBoy Color Plus**, zweiteilig und ohne
Schrauben. Die **Schale** umfasst Front und Wände, der **Deckel** umschließt die
Batterien und rastet innen in die Schale ein. Zwischen den Batterien läuft eine
Mulde vom oberen Rand bis zum Reset-Taster. Gedacht für weißes PLA: Die drei LEDs und die RGB-LED
scheinen durch dünne Stellen in der Front.

![Das Gehäuse von vorn, von hinten und beide Teile von innen](vorschau.png)

**Stand: Fassung 2.** Mehrere Probedrucke sind eingeflossen. Die letzten
Änderungen (Anschlag, damit sich der Deckel nicht nach unten wegschieben lässt,
Resetstift 0,2 mm kürzer) sind noch nicht gedruckt. Alle Maße stammen aus dem
3D-Modell der Platine, die Rückseite ist in 0,1-mm-Schritten abgetastet.

## Dateien

| Datei | Inhalt |
|---|---|
| [`schale.stl`](schale.stl) | Schale, schon in Drucklage (Front auf dem Bett) |
| [`deckel.stl`](deckel.stl) | Deckel, schon in Drucklage (Rückseite auf dem Bett) |
| [`gehaeuse.scad`](gehaeuse.scad) | Quelle für [OpenSCAD](https://openscad.org/), alle Maße als Parameter |
| [`gehaeuse_streifen.3mf`](gehaeuse_streifen.3mf) | Gehäuse mit vier bunten Streifen auf der Front, Projekt für Bambu Studio, siehe unten |
| [`joystickkappe.scad`](joystickkappe.scad) | Joystickkappe in fünf Formen, siehe unten; STL-Dateien in [`joystickkappe/`](joystickkappe/) |

## Was wo ist

| Stelle | Lösung |
|---|---|
| Display, Joystick, Tasten A und B | Öffnungen in der Front, das Displayfenster vorn angefast |
| LEDs rot, gelb, grün und RGB-LED | 0,6 mm dünne Stellen, jede mit eigener Lichtkammer |
| Lautsprecher | kleines Loch (1,6 mm) |
| I²C-Buchse (STEMMA QT/Qwiic) | Ecke vorn rechts offen, Stecker von der Seite |
| USB-C | Öffnung oben, 13 × 7,2 mm |
| Schiebeschalter BAT/USB | Fenster unten in einer flachen Rinne (10 mm breit, 1,0 mm tief, Restwand 0,8 mm), die über die ganze untere Stirnseite läuft, damit der Hebel mit dem Finger erreichbar ist; eine Zunge des Deckels schließt den Schlitz darunter |
| Reset | Vom Taster bis zum unteren Rand ist die Mulde aufgefüllt, bündig mit der Rückseite, nach oben läuft sie gerundet aus. Darin sitzt eine biegsame Zunge (1 mm) mit Stift auf dem RES-Taster. Hinter der Zunge ist der Deckel nach innen offen. |
| Batterien | Deckel abnehmen (Kerbe oben rechts an der Fuge zum Aufhebeln) |

Außenmaße: 40,3 × 66,5 × 19,0 mm.

## Drucken

- Weißes PLA, 0,4-mm-Düse, Schichthöhe 0,2 mm, **keine Stützen**: Im Slicer
  die Stützen ausschalten, sonst setzt er welche unter die Resetzunge und in den
  Schalterschlitz.
- Die STL-Dateien liegen schon richtig: Schale mit der Front nach unten, Deckel
  mit der Rückseite nach unten. Die dünnen Stellen über den LEDs sind die ersten
  Schichten auf dem Bett.
- Wände, Deckelrücken, Muldenwände und Muldenboden sind 1,8 mm dick, die
  Frontplatte 1,0 mm, damit die Tasten A und B gut erreichbar sind. Dünner sind nur die Stellen
  über den LEDs (0,6 mm), die Lichtkammern (0,8 bis 0,9 mm), der Steg zwischen
  den Tasten A und B (0,85 mm breit), die Resetzunge (1 mm, soll federn) und die
  Stirnwand in der Rinne am Schalter (0,8 mm).
- Überhänge sind höchstens 45°. Die Mulde druckt sich im Deckel als Brücke.

## Zusammensetzen

1. Den PBC+ mit der Front voran von hinten in die Schale legen, unten zuerst: Der
   Hebel des Schiebeschalters gleitet in seinen Schlitz.
2. Den Deckel aufdrücken. Seine beiden Schürzen greifen innen an den Längsseiten
   in die Schale, bis die Wülste in den Rillen einrasten. Die kleine Zunge unten
   schließt den Schalterschlitz bis unter den Hebel.
3. BOOT ist nur bei offenem Deckel erreichbar.

Am USB-C-Anschluss passen Kabel mit schlankem Stecker; er muss knapp 4 mm tief ins
Gehäuse reichen.

## Bunt mit Streifen

![Die Front mit vier schrägen Streifen in Türkis, Magenta, Orange und Hellgrün](vorschau_streifen.png)

[`gehaeuse_streifen.3mf`](gehaeuse_streifen.3mf) ist dasselbe Gehäuse für den
Mehrfarbdruck (Projekt für Bambu Studio, Schale und Deckel auf einer Platte): Vier
Streifen laufen schräg über die Front, von den Tasten A und B nach oben links, jeder
3 mm breit mit 1,5 mm Abstand.

- Fünf Farben: Jade-Weiß (Platz 1), Türkis (2), Magenta (3), Kürbis-Orange (4) und
  Hellgrün (5).
- Die Farbe liegt nur in den ersten beiden Schichten der Front (0,45 mm bei 0,2 mm
  Schichthöhe). Alles darüber, die Seiten und der Deckel sind weiß.
- Die Streifen laufen auch über die obere der drei LEDs und über die RGB-LED. Beide
  leuchten dort schwächer und türkis getönt.
- Quelle ist [`gehaeuse_streifen.scad`](gehaeuse_streifen.scad) (Breite, Abstand,
  Winkel und Tiefe als Parameter). Aus den Farbteilen baut
  `werkzeuge/baue_3mf.py` mit dem Plan `werkzeuge/plan_streifen.json` das Projekt.

## Joystickkappe

Fünf Kappen zum Aufstecken auf den Joystick, passend zum Gehäuse:

![Die fünf Joystickkappen](joystickkappe/vorschau.png)

| Datei | Form |
|---|---|
| [`kappe_kissen.stl`](joystickkappe/kappe_kissen.stl) | abgerundetes Quadrat wie die Öffnungen im Gehäuse, flache Daumenmulde |
| [`kappe_rund.stl`](joystickkappe/kappe_rund.stl) | rund, Ø 10 mm, mit Mulde |
| [`kappe_kreuz.stl`](joystickkappe/kappe_kreuz.stl) | Steuerkreuz, kleine Mulde in der Mitte |
| [`kappe_kuppel.stl`](joystickkappe/kappe_kuppel.stl) | rund, oben leicht gewölbt |
| [`kappe_pfeile.stl`](joystickkappe/kappe_pfeile.stl) | wie Kissen, mit vier Richtungspfeilen in der Mulde |
| [`kappe_satz.stl`](joystickkappe/kappe_satz.stl) | alle fünf auf einer Platte |

- Drucken mit der Oberseite nach oben, ohne Stützen. Das Loch wird nur überbrückt.
- Der Stößel ist laut Datenblatt ein Vierkant von 2,54 mm. Die Kappen haben ein
  Loch von **2,51 mm** (Parameter `weite` in `joystickkappe.scad`); 2,50 mm war
  bei einem zweiten Drucker zu eng. Druckt dein Drucker anders, findest du mit der Lochplatte
  ([`lochplatte.stl`](joystickkappe/lochplatte.stl), Quelle `lochplatte.scad`, zehn Löcher von 2,46 bis
  2,55 mm, die Zahl daneben ist der Nachkommaanteil) die richtige Weite.
- Zwischen der runden Senkung und dem Vierkantloch liegen zwei Brückenschichten
  (erst ein Schlitz, dann das Quadrat, beide 0,3 mm weiter als das Loch), damit der
  Eingang des Lochs nicht durchsackt und enger wird als auf der Lochplatte. Gedacht
  für 0,16 mm Schichthöhe (Parameter `schicht`).
- Die Kappe greift nur oben auf dem Vierkant, darunter ist eine Senkung, und sie
  schwebt etwa 1,5 mm über der Front (Parameter `luft`).

### Bunt

[`joystickkappe_farbig.3mf`](joystickkappe_farbig.3mf) ist ein fertiges Bambu-Studio-Projekt
für den Bambu Lab P3C mit allen fünf Kappen in fünf Farben, jede viermal (20 Kappen auf einer Platte). Der Kern ist Jade-Weiß, bunt
sind nur die obersten 0,8 mm und der Außenrand: Die Oberseite zeigt ineinanderliegende
Ringe in der Form der Kappe, vier bei den beiden runden Kappen und drei bei Kissen, Kreuz
und Pfeile, in Kürbis-Orange, Magenta, Türkis und Hellgrün, bei jeder Kappe in anderer
Auswahl und Reihenfolge; der äußere Ring läuft als Rand bis nach unten. Bei der Kappe
„Pfeile“ sind die vier Pfeile hier nicht vertieft, sondern eine eigene Farbe (Magenta),
bündig mit der Oberseite. Die Brücken
über dem Loch liegen im weißen Kern und werden ohne Farbwechsel gedruckt.
Systemprofile „Bambu PLA Basic @BBL P3C“ (Plätze 1–5: Jade-Weiß, Türkis, Magenta,
Kürbis-Orange, Hellgrün), eine Düse je Farbe, keine Spülmengen, keine Stützen. Die
Farbteile kommen aus [`joystickkappe_farbig.scad`](joystickkappe_farbig.scad).

![Die fünf Kappen in Farbe](joystickkappe/vorschau_farbig.png)

### Hülse, flache Kappe und Abdeckscheibe

Drei einfarbige Teile mit ganz glatter Oberseite. Sie werden kopfüber gedruckt, so wie
die Dateien liegen: Die Oberseite liegt auf dem Druckbett und bekommt dessen Struktur,
auf einer strukturierten Platte wird sie rutschfest. Das Vierkantloch (2,51 mm) ist dabei
nach oben offen, es gibt keine Brücken und keine Stützen.

- [`kappe_huelse.stl`](joystickkappe/kappe_huelse.stl) (Quelle `joystickkappe_huelse.scad`):
  schlanker runder Überzug über den Stößel, 6 mm Durchmesser, 5,45 mm lang.
- [`kappe_flach.stl`](joystickkappe/kappe_flach.stl) (Quelle `joystickkappe_flach.scad`):
  runde Scheibe mit 10 mm Durchmesser, nur 3 mm hoch, sitzt oben auf dem Stößel.
- [`platte_joystick.stl`](joystickkappe/platte_joystick.stl) (Quelle `joystickplatte.scad`):
  runde Abdeckscheibe, 17 mm Durchmesser, 0,8 mm dick, mit Loch (4,6 mm). Sie wird vor
  der Kappe über den Stößel gelegt, liegt lose auf der Front und verdeckt die Öffnung der
  Schale in jeder Drehlage. Unter der Hülse bleiben mit Scheibe 0,7 mm Luft zum Kippen.

## Anpassen

`gehaeuse.scad` in OpenSCAD öffnen, die Werte oben in der Datei ändern, mit F6
rendern und als STL exportieren. `teil = "schale"` oder `"deckel"` liefert das Teil
in Drucklage, `"schale_m"` und `"deckel_m"` in Einbaulage.

| Parameter | Wert | Bedeutung |
|---|---|---|
| `wand` | 1,8 mm | Wandstärke |
| `platte` | 1,0 mm | Dicke der Frontplatte |
| `spiel` | 0,15 mm | Luft zwischen Platine und Wand, je Seite |
| `batt_luft` | 0,20 mm | Luft zwischen Batterien und Deckel; bei dicken Batterien erhöhen |
| `fuge` | 0,10 mm | Luft zwischen Deckelschürze und Schalenwand |
| `wulst_r` | 0,45 mm | Rastwulst; größer = fester |
| `duenn` | 0,6 mm | Restdicke über den LEDs |
| `zunge_d` | 1,0 mm | Dicke der Resetzunge; dicker = schwerer zu drücken |
| `reset_abstand` | 1,3 mm | Luft zwischen Stift und RES-Taster |
| `schalter_luft` | 1,0 mm | Luft zwischen der Zunge im Schalterschlitz und dem Hebel |
| `schalter_mulde` | 10 × 1,0 mm | Breite und Tiefe der Rinne am Schalter |

## Lizenz

© Jan Schulz, [CC BY 4.0](../LICENSE). Bitte bei Weitergabe den Namen
nennen und auf dieses Repository verweisen.
