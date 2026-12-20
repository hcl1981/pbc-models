# Box

Einfache Box mit Stülpdeckel für den **PicoBoy Color Plus**, ohne Schrauben und
ohne Öffnungen. Innen ist sie 37,5 × 63,5 × 22,5 mm groß, an einer Schmalseite
mit einer kleinen Ausbuchtung (10 × 1,5 mm). Wände, Boden und Deckplatte sind
1,2 mm dick, der Deckel greift 7 mm über die Box.

![Box und Deckel in Drucklage](vorschau.png)

## Dateien

| Datei | Inhalt |
|---|---|
| [`box.stl`](box.stl) | Box, Boden auf dem Bett |
| [`deckel.stl`](deckel.stl) | Deckel, Deckplatte auf dem Bett |
| [`box.scad`](box.scad) | Quelle für [OpenSCAD](https://openscad.org/), alle Maße als Parameter |

Ursprünglich in FreeCAD gezeichnet; `box.scad` gibt dieselben Maße wieder.

## Drucken

PLA, 0,4-mm-Düse, Schichthöhe 0,2 mm, keine Stützen. Die STL-Dateien liegen schon
richtig auf dem Bett.

## Anpassen

`box.scad` in OpenSCAD öffnen, die Werte oben ändern, mit F6 rendern und als STL
exportieren. `teil = "box"` oder `"deckel"` liefert ein Teil, `"zu"` zeigt beide
zusammengesteckt.

| Parameter | Wert | Bedeutung |
|---|---|---|
| `innen_b`, `innen_h` | 37,5 × 63,5 mm | Innenmaß der Box |
| `buchte_b`, `buchte_t` | 10 × 1,5 mm | Ausbuchtung an der unteren Schmalseite |
| `tiefe` | 22,5 mm | Innenhöhe der Box |
| `wand` | 1,2 mm | Wände, Boden, Deckplatte |
| `spiel` | 0,05 mm | Luft zwischen Box und Deckel, je Seite; größer = lockerer |
| `rand` | 7 mm | Höhe des Deckelrands |

## Lizenz

© Jan Schulz, [CC BY 4.0](../LICENSE). Bitte bei Weitergabe den Namen
nennen und auf dieses Repository verweisen.
