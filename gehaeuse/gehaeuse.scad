/* Gehäuse für den PicoBoy Color Plus, Fassung 2
   Zweiteilig, ohne Schrauben: eine Schale (Front und Wände) und ein Rückdeckel, der die
   Batterien umschließt. Zwischen den Batterien läuft eine Mulde vom oberen Rand bis zum
   Reset-Taster; von dort bis zum unteren Rand ist sie aufgefüllt. Am Reset sitzt eine
   biegsame Zunge mit Stift, unten schließt eine Zunge des Deckels den Schalterschlitz.

   Koordinaten: X nach rechts, Y nach oben (USB-C-Seite), Z nach vorn (Display).
   Z = 0 ist die Rückseite der Platine, Ursprung in der Mitte der Platine.
   Alle Bauteilmaße stammen aus dem 3D-Modell der Platine.

   Gedruckt wird ohne Stützen, 0,4-mm-Düse, Schichthöhe 0,2 mm:
     Schale mit der Front auf dem Bett, Deckel mit der Rückseite auf dem Bett.
   teil = "schale" oder "deckel" liefert das Teil in Drucklage,
   "schale_m" und "deckel_m" in Einbaulage, "beide" nebeneinander in Drucklage.
*/

teil = "beide";

/* [Passung] */
spiel     = 0.15;   // Luft zwischen Platine und Wand, je Seite
batt_luft = 0.20;   // Luft zwischen Batterien/Haltern und Deckel
fuge      = 0.10;   // Luft zwischen Deckelschürze und Schalenwand

/* [Wände] */
wand   = 1.8;       // Wände, Deckelrücken, Muldenwände und -boden
platte = 1.0;       // Frontplatte; A und B sitzen in echt etwa 1,5 mm tiefer als im Platinenmodell
duenn  = 0.6;       // Restdicke über den LEDs (3 Schichten)
luft   = 2.25;      // Abstand Platinenvorderseite - Unterseite Frontplatte (Display 2,1 hoch)
fase   = 0.8;       // Fase an der Vorderkante der Schale
fase_d = 1.0;       // Fase an der Rückkante des Deckels (Stirnseiten)
kammer = 0.9;       // Wandstärke der Lichtkammer um die RGB-LED

/* [Rast] */
schuerze_d = 1.0;   // Dicke der Schürze, die innen in die Schale greift
schuerze_o = -6.0;  // Oberkante der Schürze (die Seitenleisten der Halter reichen bis -5,0)
schuerze_y = 19.5;  // halbe Länge der Schürze; bei |y| 22-27 sitzen die Kontaktfedern
wulst_r    = 0.45;  // Rastwulst auf der Schürze, steht 0,25 mm über

/* [Mulde und Reset] */
mulde_z  = -6.9;    // Decke der Mulde (Außenseite des Muldenbodens)
mulde_o  = 3.1;     // halbe Breite der Mulde oben (am Boden)
mulde_u  = 6.0;     // halbe Breite der Mulde an der Rückseite
reset_y  = [-27.6, -13.5]; // aufgefüllte Fläche um den Reset, bündig mit der Rückseite
rampe    = 9.0;     // Länge des gerundeten Übergangs zur Mulde hin
zunge_b  = 4.2;     // Breite der Resetzunge
zunge_d  = 1.0;     // Dicke der Resetzunge (biegsam)
zunge_y  = [-26.2, -15.0]; // freies und festes Ende
schlitz  = 0.8;     // Schlitz um die Zunge
stift_d  = 2.6;     // Stift unter der Zunge
reset_abstand = 1.3; // Luft zwischen Stift und Taster
schalter_luft = 1.0; // Luft zwischen Schalterzunge und Hebel
schalter_mulde = [10, 1.0];  // Rinne über die untere Stirnseite am Schalter: Breite, Tiefe
anschlag_b = 9.6;    // Breite des Anschlags an der unteren Stirnwand

$fn = 48;

/* Platine */
pcb_b = 36.4;  pcb_h = 62.6;  pcb_r = 3.05;
pcb_vorn  = 1.60;             // Platinenvorderseite mit Lötstopplack
batt_oben = 12.19;            // tiefster Punkt der AAA-Batterien hinten

/* Bauteile (X, Y) */
display   = [0, 8.15];  display_fenster = [29.4, 34.0]; display_r = 5.2;
joystick  = [-9.5, -22.81]; joystick_loch = [10.6, 11.1];
taste_a   = [3.85, -23.23]; taste_b = [11.2, -23.23]; taste_loch = 6.5;
lautspr   = [7.54, -13.33]; lautspr_d = 1.6;
leds      = [[-16.65, 18.51], [-16.65, 8.02], [-16.65, -2.50]];   // rot, gelb, grün
rgb       = [1.13, -13.29];
stemma_y  = [-16.8, -9.9];  stemma_x = 12.9;   // Buchse vorn rechts, Stecker von rechts
usb_z     = -1.19;  usb_loch = [13.0, 7.2];    // USB-C oben, Mitte in Z
schalter_b = 4.4;  schalter_z = 0.5;           // Hebel unten
reset     = [0, -23.9];  reset_z = -1.68;      // RES-Taster hinten (unterer der beiden)

/* Querschnitt (X, Z) der Rückseite rechts: tiefster Punkt von Batterie, Haltern und
   Kontaktfedern, über die ganze Länge und beide Seiten in 0,1-mm-Schritten abgetastet */
huelle = [[5.2, 0], [5.2, -6.1], [5.5, -6.77], [6.0, -7.95], [6.5, -9.12], [7.0, -10.3], [7.5, -11.26],
          [9.0, -11.47], [10.0, -11.93], [11.0, -12.15], [11.5, -12.18], [12.0, -12.17], [13.0, -11.99],
          [14.0, -11.58], [14.5, -11.28], [15.8, -11.26], [17.9, -6.3], [18.0, -6.2], [18.0, 0]];
batt_mitte = [11.6, -7.08]; batt_r = 5.1;

/* abgeleitete Maße */
in_b = pcb_b + 2*spiel;  in_h = pcb_h + 2*spiel;  in_r = pcb_r + spiel;
au_b = in_b + 2*wand;    au_h = in_h + 2*wand;    au_r = in_r + wand;
z_pu   = pcb_vorn + luft;                    // Unterseite Frontplatte
z_v    = z_pu + platte;                      // Vorderseite
z_h    = -9.5;                               // Fuge Schale/Deckel
z_tief = -(batt_oben + batt_luft + wand);    // Rückseite
boden_i = mulde_z + wand;                    // Innenseite des Muldenbodens
z_rast = z_h + (schuerze_o - z_h) / 2;       // Höhe von Wulst und Rille

// Schulter des Deckels: senkrecht, dann Rundung, dann Fase (unter 45°) zur Rückseite
sch_x = 16.5;  sch_z = -10.5;  sch_r = 2.4;

function mulde_w(z) = mulde_o + (mulde_u - mulde_o) * (mulde_z - z) / (mulde_z - z_tief);

module rr(w, h, r) {
  r2 = min(r, min(w, h)/2 - 0.01);
  offset(r = r2) square([w - 2*r2, h - 2*r2], center = true);
}

module y_strang(l) rotate([90, 0, 0]) linear_extrude(l, center = true) children();
module x_strang(l) rotate([90, 0, 90]) linear_extrude(l, center = true) children();

/* ------------------------------------------------------------------ Schale */

// Durchbruch durch die Frontplatte, die letzten f mm vorn unter 45° aufgeweitet
module fase_loch(w, h, r, f) {
  translate([0, 0, z_pu - 0.5]) linear_extrude(platte + 1) rr(w, h, r);
  hull() {
    translate([0, 0, z_v - f]) linear_extrude(0.01) rr(w, h, r);
    translate([0, 0, z_v]) linear_extrude(0.5) rr(w + 2*f, h + 2*f, r + f);
  }
}

module schale() difference() { schale_roh(); schalter_rinne(); }

/* Rinne über die ganze untere Stirnseite (Schale und Deckel), damit der Hebel des
   Schiebeschalters (ca. 0,7 mm versenkt) mit dem Finger erreichbar ist */
module schalter_rinne() {
  w = schalter_mulde[0];  t = schalter_mulde[1];
  R = (w*w/4 + t*t) / (2*t);
  translate([0, -au_h/2 + t - R, z_tief - 1]) cylinder(r = R, h = z_v - z_tief + 2, $fn = 360);
}

module schale_roh() {
  union() {
    difference() {
      hull() {
        translate([0, 0, z_h]) linear_extrude(z_v - fase - z_h) rr(au_b, au_h, au_r);
        translate([0, 0, z_v - 0.01]) linear_extrude(0.01) rr(au_b - 2*fase, au_h - 2*fase, au_r - fase);
      }
      // Innenraum hinter der Platinenvorderseite
      translate([0, 0, z_h - 1]) linear_extrude(pcb_vorn - z_h + 1) rr(in_b, in_h, in_r);
      // Zone zwischen Platine und Frontplatte; die Platine liegt 0,6 mm breit auf
      translate([0, 0, pcb_vorn - 0.01]) linear_extrude(luft + 0.01) {
        rr(pcb_b - 1.2, pcb_h - 1.2, pcb_r - 0.6);
        translate([0, in_h/2 - 2]) square([18, 4], center = true);   // Flexkabel des Displays
      }
      // Durchbrüche in der Frontplatte
      translate([0, 0, z_pu - 0.5]) linear_extrude(platte + 1) {
        translate(lautspr) circle(d = lautspr_d);
      }
      // Joystick und Tasten A und B
      translate([0, 0, z_pu - 0.5]) linear_extrude(platte + 1) {
        translate(joystick) rr(joystick_loch[0], joystick_loch[1], 1.0);
        for (t = [taste_a, taste_b]) translate(t) rr(taste_loch, taste_loch, 0.6);
      }
      // Displayfenster mit Fase vorn
      translate(display) fase_loch(display_fenster[0], display_fenster[1], display_r, 0.5);
      // I²C-Buchse: Ecke vorn rechts offen
      translate([stemma_x, stemma_y[0], pcb_vorn]) cube([au_b, stemma_y[1] - stemma_y[0], 10]);
      // dünne Stellen über den drei LEDs und der RGB-LED (von innen)
      for (l = leds) translate([l[0], l[1], z_pu - 0.5]) linear_extrude(platte - duenn + 0.5) rr(1.2, 2.0, 0.4);
      translate([rgb[0], rgb[1], z_pu - 0.5]) cylinder(d = 2.6, h = platte - duenn + 0.5);
      // USB-C oben
      translate([0, in_h/2 - 1, usb_z]) rotate([-90, 0, 0]) linear_extrude(wand + 2) rr(usb_loch[0], usb_loch[1], 2.0);
      // Mulde: Ausschnitt in der oberen Stirnwand zwischen Fuge und Muldendecke (unten ist sie aufgefüllt)
      translate([0, au_h/2, 0]) y_strang(2*wand + 1)
        polygon([[-mulde_w(z_h - 1), z_h - 1], [mulde_w(z_h - 1), z_h - 1], [mulde_o, mulde_z], [-mulde_o, mulde_z]]);
      // Schiebeschalter unten: Schlitz zur Fuge hin offen, die Zunge des Deckels schließt ihn
      translate([-schalter_b/2, -au_h/2 - 1, z_h - 1]) cube([schalter_b, wand + 2, schalter_z - z_h + 1]);
      // Rastrillen innen an den Längsseiten
      for (s = [-1, 1]) translate([s * in_b/2, 0, z_rast]) rotate([90, 0, 0])
        cylinder(r = wulst_r + 0.05, h = 2*schuerze_y + 1, center = true, $fn = 24);
    }
    // Lichtkammern: halten das Licht der LEDs unter ihrer dünnen Stelle.
    // Rechts das Display, unten je ein Widerstand: die Maße passen genau dazwischen.
    translate([0, 0, pcb_vorn + 0.15]) linear_extrude(z_pu - pcb_vorn - 0.14) {
      for (l = leds) translate(l) difference() {
        translate([-1.7, -1.8]) square([3.2, 3.7]);
        translate([-0.6, -1.0]) square([1.2, 2.0]);
      }
      translate(rgb) difference() { square(2.8 + 2*kammer, center = true); square(2.8, center = true); }
    }
  }
}

/* ------------------------------------------------------------------ Deckel */

module tunnel2d() {   // Raum für Batterie, Halter und Kontakte, eine Seite
  offset(r = batt_luft) hull() { polygon(huelle); translate(batt_mitte) circle(r = batt_r + 0.05, $fn = 96); }
}
module tunnel() for (s = [0, 1]) mirror([s, 0, 0]) y_strang(in_h) tunnel2d();

module profil2d() {   // Querschnitt des Deckels unterhalb der Fuge, beide Hälften
  W = au_b/2;
  d = [sch_x - W, z_tief - sch_z];
  phi = acos((sch_z - z_tief) / norm(d));
  t = sch_r * tan(phi/2);
  c = [W - sch_r, sch_z + t];
  bogen = [for (i = [0:16]) let(a = -phi * i/16) c + sch_r * [cos(a), sin(a)]];
  halb = concat([[0, z_h], [W, z_h]], bogen, [[sch_x, z_tief], [0, z_tief]]);
  for (s = [0, 1]) mirror([s, 0]) polygon(halb);
}

module rinne2d() polygon([[-mulde_w(z_tief - 1), z_tief - 1], [mulde_w(z_tief - 1), z_tief - 1],
                          [mulde_o, mulde_z], [-mulde_o, mulde_z]]);
module rinne() y_strang(au_h + 2) rinne2d();   // die Mulde, nach hinten breiter, über die ganze Länge

module deckel_umriss() hull() {
  translate([0, 0, z_tief]) linear_extrude(0.01) rr(au_b - 2*fase_d, au_h - 2*fase_d, au_r - fase_d);
  translate([0, 0, z_tief + fase_d]) linear_extrude(z_h - z_tief - fase_d) rr(au_b, au_h, au_r);
}
module deckel_koerper() intersection() { y_strang(au_h + 2) profil2d(); deckel_umriss(); }

// Kosinusverlauf: von der Rückseite (bei y1) zur Muldendecke (bei y1 + l), an beiden Enden tangential
module rampe(y1, l) {
  n = 24;  e = l > 0 ? -0.5 : 0.5;
  kurve = [for (i = [0:n]) let(t = i/n) [y1 + l*t, z_tief + (mulde_z - z_tief) * (1 - cos(180*t)) / 2]];
  intersection() {
    rinne();
    x_strang(2*mulde_u + 4) polygon(concat([[y1 + e, z_tief - 1], [y1, z_tief - 1]], kurve,
                                           [[y1 + l, mulde_z + 0.3], [y1 + e, mulde_z + 0.3]]));
  }
}

module reset_flaeche() {
  // nur bis zur Rückseite, nicht darüber hinaus
  intersection() {
    union() {
      intersection() {
        rinne();
        union() {
          // bündig mit der Rückseite vom Reset bis zum unteren Rand
          translate([-mulde_u - 2, -au_h/2 - 1, z_tief]) cube([2*mulde_u + 4, reset_y[1] + au_h/2 + 1, wand]);
          // unten volle Stirnwand bis zur Fuge, darauf steht die Schalterzunge
          translate([-mulde_u - 2, -au_h/2 - 1, z_tief]) cube([2*mulde_u + 4, wand + 1, z_h - z_tief]);
        }
      }
      rampe(reset_y[1], rampe);                                // zur Mulde hin
    }
    union() {   // hinten mit Fase, über der Fuge bis zum Muldenboden
      deckel_umriss();
      translate([0, 0, z_h - 0.01]) linear_extrude(mulde_z - z_h + 1) rr(au_b, au_h, au_r);
    }
  }
}

module deckel() difference() { deckel_roh(); schalter_rinne(); }

module deckel_roh() {
  union() {
    difference() {
      union() {
        difference() {
          union() {
            deckel_koerper();
            // Muldenwände und Muldenboden reichen über die Fuge in die Schale
            translate([0, 0, z_h - 0.01]) linear_extrude(boden_i - z_h + 0.01)
              square([2*mulde_u + 1, in_h - 0.3], center = true);
          }
          rinne();
          tunnel();
        }
        reset_flaeche();
      }
      // Resetzunge: U-förmiger Schlitz, festes Ende oben
      translate([0, 0, z_tief - 1]) linear_extrude(wand + 1.1) difference() {
        translate([-zunge_b/2 - schlitz, zunge_y[0] - schlitz]) square([zunge_b + 2*schlitz, zunge_y[1] - zunge_y[0] + schlitz]);
        translate([-zunge_b/2, zunge_y[0]]) square([zunge_b, zunge_y[1] - zunge_y[0] + 1]);
      }
      // Zunge von innen auf zunge_d verdünnen
      translate([-zunge_b/2 - schlitz, zunge_y[0] - schlitz, z_tief + zunge_d]) cube([zunge_b + 2*schlitz, zunge_y[1] - zunge_y[0] + schlitz, wand]);
      // Über der aufgefüllten Fläche keine Muldenwände und kein Muldenboden: die zweite Lage
      // sieht man nicht, und ohne sie bleibt kein Hohlraum, den der Slicer mit Stützen füllt
      translate([-12, -in_h/2 - 0.01, z_tief + wand]) cube([24, reset_y[1] + in_h/2 + 0.01, boden_i - z_tief - wand + 0.2]);
      // Loch im Muldenboden für den Stift
      translate([reset[0], reset[1], mulde_z - 1]) cylinder(d = stift_d + 1.2, h = wand + 2);
      // Kerbe zum Aufhebeln oben rechts an der Fuge
      translate([8, in_h/2 - 0.5, z_h - 0.8]) cube([6, wand + 1, 0.81]);
    }
    // Stift unter der Zunge bis kurz vor den RES-Taster
    translate([reset[0], reset[1], z_tief + zunge_d - 0.01])
      cylinder(d = stift_d, h = (reset_z - reset_abstand) - (z_tief + zunge_d) + 0.01);
    // Anschlag unten: liegt innen an der unteren Stirnwand der Schale, damit sich der Deckel
    // nicht nach unten wegschieben lässt (nach oben hält die Muldenrippe an der oberen Stirnwand)
    translate([-anschlag_b/2, -(in_h - 0.3)/2, z_tief + wand - 0.01]) cube([anschlag_b, wand, boden_i - z_tief - wand + 0.01]);
    // Zunge, die den Schalterschlitz bis kurz unter den Hebel füllt; steht auf der unteren Stirnwand
    translate([-schalter_b/2 + fuge, -au_h/2, z_h - 0.01]) cube([schalter_b - 2*fuge, wand + 0.25, (-1.27 - schalter_luft) - z_h + 0.01]);   // Hebel reicht bis Z -1,27
    // Schürzen, die innen in die Schale greifen, mit Rastwulst und Einführfase
    for (s = [0, 1]) mirror([s, 0, 0]) {
      xi = in_b/2 - fuge - schuerze_d;  xo = in_b/2 - fuge;
      y_strang(2*schuerze_y) polygon([[xi, z_h - 0.01], [xo, z_h - 0.01], [xo, schuerze_o - 0.5], [xo - 0.5, schuerze_o], [xi, schuerze_o]]);
      translate([xo - 0.1, 0, z_rast]) rotate([90, 0, 0]) cylinder(r = wulst_r, h = 2*schuerze_y - 5, center = true, $fn = 24);
    }
  }
}

/* ------------------------------------------------------------------ Ausgabe */

module schale_druck() translate([0, 0, z_v]) rotate([0, 180, 0]) schale();
module deckel_druck() translate([0, 0, -z_tief]) deckel();

if (teil == "schale") schale_druck();
else if (teil == "deckel") deckel_druck();
else if (teil == "schale_m") schale();
else if (teil == "deckel_m") deckel();
else if (teil == "beide") {
  translate([-au_b/2 - 3, 0, 0]) schale_druck();
  translate([au_b/2 + 3, 0, 0]) deckel_druck();
}
