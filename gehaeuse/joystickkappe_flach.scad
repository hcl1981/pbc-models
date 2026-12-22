/* Flache Joystickkappe: runde Scheibe mit ganz glatter Oberseite, einfarbig.
   Sie wird kopfüber gedruckt, so wie die Datei liegt: Die Oberseite liegt auf dem
   Druckbett und bekommt dessen Struktur (rutschfest auf einer strukturierten Platte).
   Das Vierkantloch ist dabei nach oben offen, es gibt keine Brücken und keine Stützen.

   Unter der Scheibe sitzt nur ein kurzer Bund für das Vierkantloch. Die Kappe ist
   3,0 mm hoch statt gut 6 mm wie die anderen und sitzt oben auf dem Stößel.
*/
weite   = 2.51;    // Lochweite wie bei den anderen Kappen (Lochplatte)
d       = 10;      // Durchmesser der Scheibe
rand    = 1.6;     // Dicke der Scheibe
decke   = 0.8;     // Material zwischen Oberseite und Loch
vk_tief = 2.2;     // Tiefe des Vierkantlochs (Vierkant 2,0 hoch)
bund_d  = 5.8;     // Bund um das Loch
fase    = 0.4;     // Fase an der Oberseite (liegt auf dem Bett, hilft auch gegen den Elefantenfuß)
einlauf = 0.25;    // Fase am Eingang des Lochs

$fn = 120;
h = decke + vk_tief;   // Gesamthöhe

difference() {
  union() {
    hull() {                                   // Scheibe, Oberseite bei z = 0
      cylinder(d = d - 2*fase, h = 0.01);
      translate([0, 0, fase]) cylinder(d = d, h = rand - fase - 0.3);
      translate([0, 0, rand - 0.01]) cylinder(d = d - 0.6, h = 0.01);
    }
    cylinder(d = bund_d, h = h);               // Bund
    translate([0, 0, rand - 0.01])             // Kehle zwischen Scheibe und Bund
      cylinder(d1 = bund_d + 1.6, d2 = bund_d, h = 0.8);
  }
  translate([0, 0, decke]) linear_extrude(vk_tief + 0.01) square(weite, center = true);
  hull() {                                     // Einführfase
    translate([0, 0, h - einlauf]) linear_extrude(0.01) square(weite, center = true);
    translate([0, 0, h]) linear_extrude(0.01) square(weite + 2*einlauf, center = true);
  }
}
