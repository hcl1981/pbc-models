/* Joystickkappe passend zum Gehäuse (Fassung 2), fünf Formen
   Alle Kappen haben eine flache Unterseite und werden so gedruckt, wie die Datei liegt
   (Oberseite nach oben, ohne Stützen). Das Vierkantloch und die Senkung darunter
   werden nur überbrückt.

   Stößel laut Datenblatt: Vierkant 2,54 mm, 2 mm hoch. Auf der Lochplatte passt
   2,50 mm nur bei manchem Drucker, daher 2,51 mm (joystickkappe/lochplatte.scad).
   Unter dem Vierkantloch liegt eine runde Senkung (Ø 4,4), damit Schaft und Sockel
   des Schalters frei bleiben. Die Kappe greift nur oben auf dem Vierkant.

   form = "kissen" | "rund" | "kreuz" | "kuppel" | "pfeile" | "satz"
*/
form  = "satz";
weite = 2.51;          // Lochweite (Lochplatte: 2,50 passt knapp, je nach Drucker zu eng)

$fn = 96;

/* Höhen, gemessen von der Unterseite der Kappe */
stoessel_ueber_front = 5.95;   // Oberkante Stößel über der Frontfläche (Platinenmodell)
luft   = 1.5;                  // Abstand Kappe – Front, Platz zum Kippen
vk_tief = 2.4;                 // Tiefe des Vierkantlochs (Vierkant 2,0 hoch)
senk_d  = 4.4;                 // Senkung unter dem Vierkantloch
decke   = 1.0;                 // Material über dem Loch

loch_oben = stoessel_ueber_front - luft + 0.2;   // 0,2 mm Luft über dem Stößel
loch_unten = loch_oben - vk_tief;
h_mitte = loch_oben + decke;                     // Höhe der Oberseite in der Mitte

module rr(w, r) offset(r = r) square(w - 2*r, center = true);

/* Prisma mit Fase oben und kleiner Fase unten (gegen den Elefantenfuß) */
module prisma(h, f, fu = 0.3) {
  hull() {
    linear_extrude(0.01) offset(delta = -fu) children();
    translate([0, 0, fu]) linear_extrude(h - fu - max(f, 0.01)) children();
    translate([0, 0, h - 0.01]) linear_extrude(0.01) offset(delta = -f) children();
  }
}

/* wie prisma, auch für nicht konvexe Umrisse: Fase f oben und unten */
module prisma_konkav(h, f) minkowski() {
  translate([0, 0, f]) linear_extrude(h - 2*f) offset(delta = -f) children();
  hull() {   // Doppelkegel
    cylinder(r1 = f, r2 = 0, h = f, $fn = 24);
    translate([0, 0, -f]) cylinder(r1 = 0, r2 = f, h = f, $fn = 24);
  }
}

/* flache Kugelmulde: Tiefe t, Durchmesser d, tiefster Punkt bei z */
module mulde(z, d, t) {
  rk = (d*d/4 + t*t) / (2*t);
  translate([0, 0, z + rk]) sphere(r = rk, $fn = 180);
}

/* Der Übergang von der runden Senkung zum Vierkantloch hing bisher frei in der Luft: Die
   erste Schicht des Vierkants wurde ohne Auflage gedruckt, sackte durch und machte den
   Eingang enger als das Loch der Lochplatte. Jetzt wird er in zwei Schichten überbrückt:
   erst zwei gerade Brücken quer über die Senkung (ein Schlitz), dann die beiden anderen
   Seiten darauf. Beide Schichten sind etwas weiter (einlauf), als Einführhilfe. */
schicht = 0.16;        // Schichthöhe beim Druck (passt auch, wenn die erste Schicht 0,2 hat)
einlauf = 0.3;         // um so viel sind die beiden Brückenschichten weiter als das Loch
module loecher() {
  we = weite + einlauf;
  translate([0, 0, loch_unten + 2*schicht]) linear_extrude(vk_tief - 2*schicht) square(weite, center = true);
  translate([0, 0, loch_unten + schicht - 0.01]) linear_extrude(schicht + 0.02) square(we, center = true);
  translate([0, 0, loch_unten - 0.01]) linear_extrude(schicht + 0.01)
    intersection() { square([we, senk_d + 1], center = true); circle(d = senk_d); }
  translate([0, 0, -0.01]) cylinder(d = senk_d, h = loch_unten + 0.02);
}

/* 1 Kissen: abgerundetes Quadrat wie die Öffnungen der Schale, Daumenmulde */
module kissen() difference() {
  t = 0.5;
  prisma(h_mitte + t, 0.6) rr(9.6, 2.4);
  mulde(h_mitte, 7.6, t);
  loecher();
}

/* 2 Rund: Zylinder mit Fase und Mulde */
module rund() difference() {
  t = 0.6;
  prisma(h_mitte + t, 0.6) circle(d = 10);
  mulde(h_mitte, 8.2, t);
  loecher();
}

/* 3 Kreuz: Steuerkreuz, Arme 4,8 breit, kleine Mulde in der Mitte */
module kreuz_2d() offset(r = 0.8) offset(delta = -0.8) offset(r = -0.6) offset(delta = 0.6)
  union() { square([10.6, 4.8], center = true); square([4.8, 10.6], center = true); }
module kreuz() difference() {
  prisma_konkav(h_mitte + 0.4, 0.5) kreuz_2d();
  mulde(h_mitte, 3.4, 0.4);
  loecher();
}

/* 4 Kuppel: rund, flach gewölbte Oberseite */
module kuppel() {
  d = 9.6; w = 1.0;                          // Wölbung
  rk = (d*d/4 + w*w) / (2*w);
  difference() {
    intersection() {
      prisma(h_mitte + w + 0.5, 0) circle(d = d);
      translate([0, 0, h_mitte + 0.5 + w - rk]) sphere(r = rk, $fn = 180);
    }
    loecher();
  }
}

/* 5 Pfeile: wie Kissen, dazu vier Richtungspfeile, 0,35 mm tief in der Mulde */
module pfeile() difference() {
  kissen();
  intersection() {
    for (a = [0, 90, 180, 270]) rotate(a)
      translate([0, 2.2, h_mitte - 1]) linear_extrude(3)
        polygon([[-1.0, 0], [1.0, 0], [0, 1.1]]);
    mulde(h_mitte - 0.35, 7.6, 0.5);
  }
}

module form(n) {
  if (n == "kissen") kissen();
  else if (n == "rund") rund();
  else if (n == "kreuz") kreuz();
  else if (n == "kuppel") kuppel();
  else if (n == "pfeile") pfeile();
}

formen = ["kissen", "rund", "kreuz", "kuppel", "pfeile"];
if (form == "satz") for (i = [0 : 4]) translate([i * 14, 0, 0]) form(formen[i]);
else form(form);
