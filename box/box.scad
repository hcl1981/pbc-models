/* Box mit Stülpdeckel für den PicoBoy Color Plus
   Umgesetzt aus den FreeCAD-Dateien pbcp_box_1_2_mm.FCStd und pbcp_deckel_1_2_mm.FCStd
   (gleiche Maße). Alle Umrisse entstehen aus einem Innenumriss: Rechteck mit einer
   Ausbuchtung an der unteren Schmalseite, nach außen um Wand bzw. Spiel versetzt.

   teil = "box"    Box, Boden auf dem Bett
          "deckel" Deckel, Deckplatte auf dem Bett
          "beide"  beide nebeneinander in Drucklage
          "zu"     zusammengesteckt (nur zum Ansehen)
*/
teil = "beide";

innen_b = 37.5;    // Innenbreite der Box
innen_h = 63.5;    // Innenlänge der Box
buchte_b = 10.0;   // Ausbuchtung an der unteren Schmalseite: Breite innen
buchte_t = 1.5;    //   und Tiefe
tiefe   = 22.5;    // Innenhöhe der Box (über dem Boden)
wand    = 1.2;     // Wände, Boden, Deckplatte
spiel   = 0.05;    // Luft zwischen Box und Deckelrand, je Seite
rand    = 7.0;     // Höhe des Deckelrands (innen)

module innen2d()
  union() {
    square([innen_b, innen_h], center = true);
    translate([-buchte_b/2, -innen_h/2 - buchte_t]) square([buchte_b, buchte_t + 0.01]);
  }
module umriss(d) offset(delta = d) innen2d();

module box()
  difference() {
    linear_extrude(wand + tiefe) umriss(wand);
    translate([0, 0, wand]) linear_extrude(tiefe + 1) innen2d();
  }

module deckel()   // Deckplatte unten, Rand nach oben
  difference() {
    linear_extrude(wand + rand) umriss(spiel + 2*wand);
    translate([0, 0, wand]) linear_extrude(rand + 1) umriss(spiel + wand);
  }

if (teil == "box") box();
else if (teil == "deckel") deckel();
else if (teil == "beide") { translate([-25, 0, 0]) box(); translate([25, 0, 0]) deckel(); }
else if (teil == "zu") {
  color("white") box();
  color("teal", 0.6) translate([0, 0, wand + tiefe + wand]) mirror([0, 0, 1]) deckel();
}
