#!/bin/bash
# oktoberfestbands24: erfundene Kundenstimmen entfernt (Dirk 24.11.2026: "Die Kundenstimmen sind NICHT echt. Also bitte löschen!").
# Referenzen-Seite (Stimmen-Raster, Titel/Beschreibung/Hero ohne "Kundenstimmen"), Startseite (Zitat -> Auszug echter Auftritte),
# Anfrage-Seite (Zitat in der Seitenleiste entfernt; das Formular selbst ist NICHT geändert),
# Stadtseiten (Vorlage: "— Veranstalter, {Stadt}" mit 5 Sternen entfernt).
# Datenbank, API und n8n sind NICHT geändert.
# Hostinger baut nach dem Push automatisch neu. Andere Websites in der Zeit nicht deployen (Prozess-Limit).
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-oktoberfestbands24"
LOG="$REPO/_kundenstimmen.log"
EXPECT=748eb43b814fefb4cad462c323dab5df993131de
{
echo "=== KUNDENSTIMMEN $(date) ==="
cd "$REPO" || { echo "Ordner fehlt"; exit 1; }
[ "$(git branch --show-current)" = "main" ] || { echo "ABBRUCH: nicht auf Branch main."; exit 1; }
git fetch origin || { echo "ABBRUCH: GitHub nicht erreichbar"; exit 1; }
[ "$(git rev-parse origin/main)" = "$EXPECT" ] || { echo "ABBRUCH: Auf GitHub gibt es neuere Änderungen. Nichts gepusht."; exit 1; }
git add src/app/referenzen/page.tsx src/app/page.tsx src/app/anfrage/page.tsx 'src/app/[bundesland]/[stadt]/page.tsx'
git commit -m "Kundenstimmen entfernt (nicht echt), Startseite zeigt Auszug echter Auftritte" \
  -m "Auf Anweisung von Dirk: erfundene Testimonials auf Referenzen-, Start-, Anfrage- und allen Stadtseiten entfernt. Formular unveraendert." \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
for i in 1 2 3; do git push origin main && { echo "GitHub aktualisiert: $(git log --oneline -1)"; OK=1; break; }; echo "Push-Versuch $i fehlgeschlagen, neuer Versuch in 20 s ..."; sleep 20; done
[ "$OK" = "1" ] || { echo "FEHLER beim Push – Commit liegt lokal, bitte Bescheid geben"; exit 1; }
echo "ERGEBNIS=OK"
echo "Hostinger baut jetzt neu (einige Minuten). Danach Start-, Referenzen- und Anfrage-Seite aufrufen."
echo "Bei Fehler 503: hPanel -> Ressourcennutzung -> Laufende Prozesse stoppen."
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
