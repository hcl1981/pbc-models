# Displayclip

Aufsteckbarer Schutzrahmen für das Display des **PicoBoy Color Plus**
(1,69-Zoll-TFT, ST7789, 240 × 280 Pixel), zum 3D-Drucken.

Eine schmale Lippe liegt auf dem schwarzen Rand des Displays. Ein umlaufender
Kragen umschließt Glas und Hintergrundbeleuchtung seitlich, und vier kleine
Rastnasen halten den Rahmen fest. Unten bleibt der Kragen für das
Flachbandkabel offen.

![Der Displayclip von oben und von unten](vorschau.png)

## Dateien

| Datei | Inhalt |
|---|---|
| [`displayclip.stl`](displayclip.stl) | druckfertiges Modell |
| [`displayclip.scad`](displayclip.scad) | Quelle für [OpenSCAD](https://openscad.org/), alle Maße als Parameter |

## Anpassen

`displayclip.scad` in OpenSCAD öffnen, die Werte oben in der Datei ändern,
mit F6 rendern und als STL exportieren. Die wichtigsten Parameter:

| Parameter | Wert | Bedeutung |
|---|---|---|
| `lcd_breite`, `lcd_hoehe` | 30,10 × 37,50 mm | Maße der Displayeinheit |
| `seitenspiel` | 0,15 mm | Spiel pro Seite, je nach Drucker anpassen |
| `oeffnung_breite`, `oeffnung_hoehe` | 29,15 × 33,90 mm | Fenster für die sichtbare Fläche |
| `oeffnung_y` | 1,15 mm | Lage des Fensters (positiv = weg vom Flachbandkabel) |
| `nase_eingriff` | 0,55 mm | wie weit die Rastnasen unter das Display greifen |
| `variante` | `"kappe"` | `"kappe"` mit Kragen und Rastnasen, `"auflage"` nur die Frontlippe |

## Hinweise

- Die Maße stammen von einem gemessenen Display. Bei einem anderen Modul
  vorher nachmessen, vor allem die Lage des Fensters.
- Die Rastnasen sind sehr fein. Den Rahmen beim Aufstecken vorsichtig über
  das Display drücken, sonst kann er brechen.

Version R4.5

## Lizenz

© Jan Schulz, [CC BY 4.0](../LICENSE). Bitte bei Weitergabe den Namen
nennen und auf dieses Repository verweisen.
