#!/bin/bash
# Hofbräu /firmenfeier: Referenz-Kacheln von 5 auf 8 (Allianz, LBS, REHAU dazu), stärkere Gestaltung.
# Nur diese eine Datei. Formulare, API, Datenbank und n8n sind NICHT geändert.
# Hostinger baut nach dem Push automatisch neu. Andere Websites in der Zeit nicht deployen (Prozess-Limit).
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-hofbraeu-regiment"
LOG="$REPO/_firmenfeier.log"
EXPECT=7b1a3593a5a90771414c2451c9718cd7ada869cf
{
echo "=== KACHELN $(date) ==="
cd "$REPO" || { echo "Ordner fehlt"; exit 1; }
[ "$(git branch --show-current)" = "main" ] || { echo "ABBRUCH: nicht auf Branch main."; exit 1; }
git fetch origin || { echo "ABBRUCH: GitHub nicht erreichbar"; exit 1; }
[ "$(git rev-parse origin/main)" = "$EXPECT" ] || { echo "ABBRUCH: Auf GitHub gibt es neuere Änderungen. Nichts gepusht."; exit 1; }
git add 'src/app/[locale]/firmenfeier/page.tsx'
git commit -m "firmenfeier: 8 Referenz-Kacheln mit Anlass und Jahren, staerkere Gestaltung" \
  -m "Allianz, LBS und REHAU als Kacheln ergaenzt (Daten aus hofbraeu_referenzen). Keine Logos (Markenrechte)." \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
echo "Hostinger baut jetzt neu (einige Minuten). Danach hofbraeu-regiment.de/firmenfeier aufrufen."
echo "Bei Fehler 503: hPanel -> Ressourcennutzung -> Laufende Prozesse stoppen."
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
