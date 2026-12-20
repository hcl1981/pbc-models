/* Lochplatte zum Testen der Passung auf dem Joystick-Stößel
   Stößel laut Datenblatt: Vierkant 2,54 mm, 2 mm hoch.
   Neben jedem Loch stehen die Nachkommastellen (z. B. 48 = 2,48 mm).
   Druck: flach, so wie die Datei liegt, ohne Stützen.
*/
// Platte 1 (2,45–2,00): alle zu eng, 2,45 fast passend.
// Platte 2: ab 2,46 in 0,01-Schritten.
weiten = [2.46, 2.47, 2.48, 2.49, 2.50, 2.51, 2.52, 2.53, 2.54, 2.55];
dicke  = 2.2;     // Plattendicke, Löcher gehen durch
teilung = 6.0;    // Abstand der Löcher
fase   = 0.3;     // Einführfase unten (gegen den Elefantenfuß der ersten Schicht)

spalten = 5;
breite = spalten * teilung + 2;
hoehe  = 2 * teilung + 10;

module loch(w) {
  translate([-w/2, -w/2, -1]) cube([w, w, dicke + 2]);
  translate([0, 0, -0.01]) linear_extrude(fase, scale = w / (w + 2*fase)) square(w + 2*fase, center = true);
}

function etikett(w) = let(n = round(w * 100) % 100) str(n < 10 ? "0" : "", n);

difference() {
  translate([0, 0, 0]) linear_extrude(dicke) offset(r = 1.5) offset(delta = -1.5)
    square([breite, hoehe]);
  for (i = [0 : len(weiten) - 1]) {
    s = i % spalten;  z = floor(i / spalten);
    x = 1 + teilung/2 + s * teilung;
    y = z == 0 ? hoehe - 7.5 : 7.5;            // obere Reihe Loch unten, Schrift oben; untere umgekehrt
    ty = z == 0 ? hoehe - 2.6 : 2.6;
    translate([x, y, 0]) loch(weiten[i]);
    translate([x, ty, dicke - 0.4]) linear_extrude(1)
      text(etikett(weiten[i]), size = 2.4, font = "DejaVu Sans:style=Bold", halign = "center", valign = "center");
  }
}
