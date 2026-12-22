/* Joystickkappe als Hülse: schlanker runder Überzug über den Stößel, Oberseite ganz
   glatt, einfarbig. Sie wird kopfüber gedruckt, so wie die Datei liegt: Die Oberseite
   liegt auf dem Druckbett und bekommt dessen Struktur (rutschfest auf einer
   strukturierten Platte). Das Loch ist dabei nach oben offen und wird nach oben nur
   weiter, es gibt keine Brücken und keine Stützen.

   Innen: oben das Vierkantloch für den Stößel (2,54 mm, 2 mm hoch), darunter eine runde
   Bohrung für dessen Sockel (Ø 3,8). Die Hülse reicht bis knapp über die Front.
*/
weite   = 2.51;    // Lochweite wie bei den anderen Kappen (Lochplatte)
d       = 6.0;     // Außendurchmesser
decke   = 0.8;     // Material zwischen Oberseite und Loch
vk_tief = 2.2;     // Tiefe des Vierkantlochs
senk_d  = 4.4;     // Bohrung um den Sockel des Stößels
stoessel_ueber_front = 5.95;   // Oberkante Stößel über der Front (Platinenmodell)
luft    = 1.5;     // Abstand Hülse – Front, Platz zum Kippen (mit Abdeckplatte 0,8 weniger)
fase    = 0.4;     // Fase an der Oberseite (liegt auf dem Bett)

$fn = 120;
h = stoessel_ueber_front + 0.2 + decke - luft;   // Länge der Hülse

difference() {
  hull() {                                   // Oberseite bei z = 0
    cylinder(d = d - 2*fase, h = 0.01);
    translate([0, 0, fase]) cylinder(d = d, h = h - fase - 0.2);
    translate([0, 0, h - 0.01]) cylinder(d = d - 0.4, h = 0.01);
  }
  translate([0, 0, decke]) linear_extrude(h) square(weite, center = true);
  translate([0, 0, decke + vk_tief]) cylinder(d = senk_d, h = h);
  // kurzer Kegel als Übergang vom Vierkant zur Bohrung, hilft beim Aufstecken
  translate([0, 0, decke + vk_tief - 0.4]) cylinder(d1 = weite, d2 = senk_d, h = 0.41);
}
echo(laenge = h);
