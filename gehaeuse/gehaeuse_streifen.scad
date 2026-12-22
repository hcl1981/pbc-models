/* Gehäuse mit vier bunten Streifen schräg über die Front, für den Mehrfarbdruck
   (Bambu Lab P3C, fünf Farben). Die Schale ist Jade-Weiß; die Streifen liegen nur in
   den untersten Schichten der Front (tiefe), Seiten und Deckel bleiben weiß. Die Streifen
   laufen auch über die obere LED und die RGB-LED: Die leuchten dort schwächer und in der
   Farbe des Streifens.
   Aus den Teilen baut werkzeuge/baue_3mf.py die Datei gehaeuse_streifen.3mf
   (Plan: werkzeuge/plan_streifen.json). Alles in Drucklage.

   farbteil = "schale_weiss", "streifen_0" .. "streifen_3", "deckel"
              (0 Türkis, 1 Magenta, 2 Kürbis-Orange, 3 Hellgrün, von oben nach unten)
*/
include <gehaeuse.scad>
teil = "nichts";            // gehaeuse.scad selbst gibt nichts aus
farbteil = "schale_weiss";

breite  = 3.0;              // Breite eines Streifens
abstand = 1.5;              // Abstand zwischen den Streifen
winkel  = 120;              // Richtung der Streifen von vorn gesehen (0 = waagerecht);
                            // 120: von den Tasten unten rechts steil nach oben links
mitte   = [0, 0];           // hier läuft die Mitte des Bandes durch
tiefe   = 0.45;             // drei Schichten bei 0,16 mm, zwei bei 0,2 mm

/* Front, Einbaulage (X, Y) */
module streifen2d(i) translate(mitte) rotate(winkel)
  translate([-60, (1.5 - i) * (breite + abstand) - breite/2]) square([120, breite]);
module einlage() translate([0, 0, z_v - tiefe]) linear_extrude(tiefe + 1) children();
module drucklage_schale() translate([0, 0, z_v]) rotate([0, 180, 0]) children();

if (farbteil == "schale_weiss")
  drucklage_schale() difference() { schale(); einlage() for (i = [0:3]) streifen2d(i); }
else if (farbteil == "deckel") deckel_druck();
else for (i = [0:3]) if (farbteil == str("streifen_", i))
  drucklage_schale() intersection() { schale(); einlage() streifen2d(i); }
