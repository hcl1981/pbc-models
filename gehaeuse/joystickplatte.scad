/* Abdeckplatte für den Joystick: runde Scheibe mit Loch. Sie wird über den Stößel
   gelegt, bevor die Kappe aufgesteckt wird, liegt lose auf der Front und verdeckt die
   Öffnung der Schale (10,6 x 11,1 mm). Die Kappe hält sie fest.

   Das Loch ist weiter als der runde Sockel des Stößels (Ø 3,8), damit der Joystick frei
   kippen kann. Die Scheibe kann sich drehen und um das Lochspiel wandern; sie überdeckt
   die Öffnung auch dann noch ringsum (Ecken der Öffnung liegen 7,3 mm von der Mitte).
   Gedruckt wird flach, wie die Datei liegt, Sichtseite auf dem Bett.
*/
d      = 17;       // Durchmesser
dicke  = 0.8;      // Dicke
loch_d = 4.6;      // Loch (Sockel des Stößels Ø 3,8, Vierkant über Eck 3,6)
fase   = 0.3;      // Fase an der Sichtseite (auf dem Bett)

$fn = 144;
module umriss(a = 0) circle(d = d + 2*a);

difference() {
  hull() {
    linear_extrude(0.01) umriss(-fase);
    translate([0, 0, fase]) linear_extrude(dicke - fase) umriss();
  }
  translate([0, 0, -1]) cylinder(d = loch_d, h = dicke + 2);
  translate([0, 0, -0.01]) cylinder(d1 = loch_d + 2*fase, d2 = loch_d, h = fase);
}
