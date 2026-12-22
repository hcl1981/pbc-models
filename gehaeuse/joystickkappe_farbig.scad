/* Farbteile der fünf Joystickkappen für den Mehrfarbdruck (Bambu Lab P3C)
   Der Kern ist weiß. Bunt sind nur die obersten 0,8 mm (oben_t) und der Außenrand:
   Die Oberseite ist in ineinanderliegende Ringe in der Form der Kappe geteilt: vier bei
   den runden Kappen (Umriss auf 25, 50 und 75 % verkleinert), drei bei Kissen, Kreuz und
   Pfeile (Umriss auf ein und zwei Drittel verkleinert). Der äußere Ring geht als Rand über die
   ganze Höhe. Die Brücken über Vierkantloch und Senkung liegen im weißen Kern; die Brückenschicht
   über dem Loch bleibt weiß (weiss_bis).
   Aus den Teilen baut werkzeuge/baue_3mf.py die Datei joystickkappe_farbig.3mf.

   form = "kissen" | "rund" | "kreuz" | "kuppel" | "pfeile"
   teil = 0, 1, 2   Ringe der Oberseite (0 = innen; 2 gibt es nur bei rund und kuppel)
          3         Außenrand mit äußerem Ring
          4         weißer Kern
          5         nur pfeile: die vier Pfeile, bündig mit der Oberseite (nicht versenkt)
*/
use <joystickkappe.scad>

form = "kissen";
teil = 0;
function stufen(n) = (n == "rund" || n == "kuppel") ? [0.25, 0.5, 0.75] : [1/3, 2/3];
oben_t = 0.8;      // Dicke der bunten Oberseite (5 Schichten à 0,16 mm oder 4 à 0,2 mm)
weiss_bis = 4.85;  // darunter bleibt alles weiß: Decke des Vierkantlochs (4,65) + 1 Schicht
$fn = 96;

module umriss(n) {
  if (n == "kissen" || n == "pfeile") rr(9.6, 2.4);
  else if (n == "rund") circle(d = 10);
  else if (n == "kreuz") kreuz_2d();
  else if (n == "kuppel") circle(d = 9.6);
}

// Die bunte Pfeilkappe ist ein Kissen ohne Vertiefungen: die Pfeile sind nur eine Farbe
module koerper(n) { if (n == "pfeile") kissen(); else form(n); }
module pfeil_saeulen() for (a = [0, 90, 180, 270]) rotate(a)
  translate([0, 2.2, -1]) linear_extrude(20) polygon([[-1.0, 0], [1.0, 0], [0, 1.1]]);
module pfeil_teil(n) intersection() { oben(n); pfeil_saeulen(); }

module saeule(n, s) translate([0, 0, -1]) linear_extrude(20) scale(s) umriss(n);

// alles, was höchstens oben_t unter der Oberseite liegt (Löcher zählen als voll,
// damit die Decke über dem Loch nicht als Oberseite gilt)
module oben(n) intersection() {
  difference() { koerper(n); translate([0, 0, -oben_t]) union() { koerper(n); loecher(); } }
  translate([-20, -20, weiss_bis]) cube([40, 40, 20]);
}

module farbteil(n, k) {
  if (n == "pfeile" && k == 5) pfeil_teil(n);
  else if (n == "pfeile") difference() { ringteil(n, k); pfeil_teil(n); }
  else ringteil(n, k);
}

module ringteil(n, k) {
  st = stufen(n);
  aussen = st[len(st) - 1];
  if (k == 0) intersection() { oben(n); saeule(n, st[0]); }
  else if (k < len(st)) intersection() { oben(n); difference() { saeule(n, st[k]); saeule(n, st[k - 1]); } }
  else if (k == 3) difference() { koerper(n); saeule(n, aussen); }
  else if (k == 4) difference() { intersection() { koerper(n); saeule(n, aussen); } oben(n); }
}

farbteil(form, teil);
