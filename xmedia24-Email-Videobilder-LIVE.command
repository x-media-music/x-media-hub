#!/bin/bash
# Bringt die zwei Vorschaubilder des Bandfinder-Films (quer + hoch, mit Play-Knopf)
# für die Band-Auswahl-E-Mail auf xmedia24.com.
# Es werden NUR diese zwei neuen Bilddateien hinzugefügt – sonst ändert sich nichts.
# Weg: Mac -> GitHub (main) -> Hostinger.
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-xmedia24"
LOG="$REPO/_email-videobilder-push.log"
EXPECT=48fdfbba9fe57a333887979a8d419fc06325018d   # aktueller Live-Stand (Sitemap-Fix)
{
echo "=== $(date) ==="
cd "$REPO" || { echo "Ordner fehlt"; exit 1; }
# Liegengebliebene Git-Sperren (älter als 5 Minuten) wegräumen
find .git -name "*.lock" -mmin +5 -print -delete 2>/dev/null
[ "$(git branch --show-current)" = "main" ] || { echo "ABBRUCH: nicht auf Branch main."; exit 1; }
git fetch origin || { echo "ABBRUCH: GitHub nicht erreichbar"; exit 1; }
REMOTE=$(git rev-parse origin/main)
echo "GitHub main: $REMOTE"
if [ "$REMOTE" != "$EXPECT" ]; then
  echo "ABBRUCH: Auf GitHub gibt es neuere Änderungen. Nichts wurde verändert. Bitte Claude Bescheid geben."
  exit 1
fi
for f in public/videos/bandfinder-v08-email-quer.jpg public/videos/bandfinder-v08-email-hoch.jpg; do
  [ -f "$f" ] || { echo "ABBRUCH: $f fehlt."; exit 1; }
done
git add public/videos/bandfinder-v08-email-quer.jpg public/videos/bandfinder-v08-email-hoch.jpg || { echo "ABBRUCH: git add fehlgeschlagen"; exit 1; }
git commit -m "Bandfinder-Film: Vorschaubilder mit Play-Knopf für die Band-Auswahl-E-Mail (quer + hoch)" \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" \
  -m "Claude-Session: https://claude.ai/code/session_019NqrovyX1EWR7uQAHZ2iAa" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
echo
echo "NÄCHSTER SCHRITT: hPanel -> Websites -> xmedia24.com -> Einsätze -> 'Erneut bereitstellen' (ca. 2 Min.),"
echo "falls Hostinger nicht automatisch neu baut."
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
