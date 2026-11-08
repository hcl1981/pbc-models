/* Minimaler Display-Sicherungsrahmen fuer 1,69 Zoll ST7789 TFT
   PROTOTYP - Masse und FPC-Freigang am realen Modul pruefen.
   x = Breite, y = Hoehe, unten (y=-) = Flexkabel-Seite.
   NICHT als gepruefte Schnappverbindung ansehen: Bauteil kann bei Montage brechen.
   Version R4.5: Der gesamte Kragen endet umlaufend an der Unterkante der Rastnasen. Keine Freischnitte.
   Nase: Hintergriff bei z=-1.60 mm, untere Kante z=-2.10 mm (ab Unterseite Frontlippe).
*/
$fn = 72;

// Auswahl "kappe" (seitlicher Kragen + minimale Frontlippe) oder "auflage" (nur Front)
variante = "kappe";

// Vom Nutzer gemessen: 30,10 x 37,50 x 1,56 mm (Displayeinheit)
lcd_breite = 30.10;
lcd_hoehe  = 37.50;

// Frontoeffnung: etwas groesser als die sichtbare Flaeche 28,97 x 33,63.
// Ihre asymmetrische Position muss am Display gemessen werden!
oeffnung_breite = 29.15;
oeffnung_hoehe = 33.90;
oeffnung_y = 1.15; // positive y = weiter weg vom FPC; PROVISORISCH

eckenradius_aussen = 4.5; // geschaetzt: Nutzer meldet staerker gerundete Ecken
eckenradius_oeffnung = 2.6;

// Frontauflage: liegt nur am ausseren schwarzen Rahmen auf
front_dicke = 0.55;

// Aussenliegender Seitenkragen, der Glas und Backlight seitlich verbinden kann
seitenwand = 0.80; // schlanker Kragen; Innenmasse bleiben gleich
seitenspiel = 0.15; // pro Seite: nach realen Messwerten und Druckprozess anpassen
kragen_tiefe = 2.10; // umlaufend gekuerzt: endet an Unterkante der Rastnasen

// Flexkabel-Freiraum: unten in der Mitte bleibt der Kragen offen
fpc_aussparung = 20.0;

// Vier Rastnasen, je zwei links und rechts; auf 1,56 mm Displaydicke ausgerichtet.
// Die Nasenoberseite liegt 1,60 mm unter der Frontauflage (= 0,04 mm Luft).
rastnasen_aktiv = true;
nase_eingriff = 0.55; // mm nach innen, zusaetzlich zum seitlichen Spiel
nase_laenge = 4.0; // mm in y-Richtung
nase_hoehe = 0.50; // mm: Rastbereich am unteren Ende des Kragens
nase_unterkante_abstand = 0.00; // Nase endet buendig mit gesamtem Kragen
nase_abstand_mitte = 10.0; // y-Positionen +/- 10 mm


module rr(w,h,r) {
  r2 = min(r, min(w,h)/2);
  offset(r=r2) square([w-2*r2, h-2*r2], center=true);
}

// Aussenkontur inklusive Seitenschuerze
out_w = lcd_breite + 2*(seitenspiel + seitenwand);
out_h = lcd_hoehe + 2*(seitenspiel + seitenwand);
in_w  = lcd_breite + 2*seitenspiel;
in_h  = lcd_hoehe  + 2*seitenspiel;

module front() {
  linear_extrude(height=front_dicke)
    difference() {
      rr(out_w, out_h, eckenradius_aussen);
      translate([0,oeffnung_y]) rr(oeffnung_breite, oeffnung_hoehe, eckenradius_oeffnung);
    }
}

module kragen_roh() {
  translate([0,0,-kragen_tiefe])
    linear_extrude(height=kragen_tiefe+0.001)
      difference() {
        rr(out_w,out_h,eckenradius_aussen);
        rr(in_w,in_h,max(0.5,eckenradius_aussen-seitenwand));
        // Freiraum fuer Flex-Leitung
        translate([0,-out_h/2]) square([fpc_aussparung, 2*seitenwand+2.5],center=true);
      }
}

module kragen() {
  // Gleichbleibende Hoehe am gesamten Umfang, auch zwischen Rastnasen.
  kragen_roh();
}

// Nasen mit schraeger Einfuehrflaeche; Position passend zur gemessenen Dicke.
// Die obere horizontale Flaeche bildet den Hintergriff.
// Querschnitt wird in x/z aufgebaut und entlang y extrudiert.
module raste_rechts(y_pos) {
  x0 = in_w/2;
  translate([0, y_pos+nase_laenge/2, 0])
    rotate([90,0,0])
      linear_extrude(height=nase_laenge)
        polygon(points=[
          [x0+0.015, -kragen_tiefe+nase_unterkante_abstand],
          [x0+0.015, -kragen_tiefe+nase_unterkante_abstand+nase_hoehe],
          [x0-nase_eingriff, -kragen_tiefe+nase_unterkante_abstand+nase_hoehe],
          [x0-nase_eingriff*0.25, -kragen_tiefe+nase_unterkante_abstand]
        ]);
}
module raste_links(y_pos) {
  mirror([1,0,0]) raste_rechts(y_pos);
}

front();
if (variante == "kappe") {
  kragen();
  if (rastnasen_aktiv) {
    for (yy = [-nase_abstand_mitte, nase_abstand_mitte]) {
      raste_rechts(yy);
      raste_links(yy);
    }
  }
}

