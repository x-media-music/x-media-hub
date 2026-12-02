#!/bin/bash
# Bringt zwei neue Adressen auf xmedia24.com:
#   www.xmedia24.com/expose/<band>   -> Band-Exposés als echte Webseite (statt Quelltext)
#   www.xmedia24.com/auswahl?token=… -> Band-Auswahl-Seite für Veranstalter
# Es werden NUR diese drei Dateien geändert bzw. hinzugefügt:
#   src/app/expose/[slug]/route.ts (neu), public/auswahl.html (neu), next.config.ts (eine Zeile)
# Weg: Mac -> GitHub (main) -> Hostinger.
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-xmedia24"
LOG="$REPO/_expose-auswahl-push.log"
EXPECT=75b09a6ffee2633552950795ceb2a4d00e7a3e19   # aktueller Live-Stand (Film-Vorschaubilder)
{
echo "=== $(date) ==="
cd "$REPO" || { echo "Ordner fehlt"; exit 1; }
find .git -name "*.lock" -mmin +5 -print -delete 2>/dev/null
[ "$(git branch --show-current)" = "main" ] || { echo "ABBRUCH: nicht auf Branch main."; exit 1; }
git fetch origin || { echo "ABBRUCH: GitHub nicht erreichbar"; exit 1; }
REMOTE=$(git rev-parse origin/main)
echo "GitHub main: $REMOTE"
if [ "$REMOTE" != "$EXPECT" ]; then
  echo "ABBRUCH: Auf GitHub gibt es neuere Änderungen. Nichts wurde verändert. Bitte Claude Bescheid geben."
  exit 1
fi
for f in "src/app/expose/[slug]/route.ts" public/auswahl.html next.config.ts; do
  [ -f "$f" ] || { echo "ABBRUCH: $f fehlt."; exit 1; }
done
git add -- "src/app/expose/[slug]/route.ts" public/auswahl.html next.config.ts || { echo "ABBRUCH: git add fehlgeschlagen"; exit 1; }
echo "Vorgemerkt:"; git diff --cached --stat
git commit -m "Exposés unter /expose/<band> als Webseite ausliefern, Band-Auswahl unter /auswahl" \
  -m "Supabase liefert HTML nur als Text aus; die Route holt das Exposé und gibt es als text/html aus (Fallback: statische Exposés der CRM-Domain). Auswahlseite neu im Redesign-Look." \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" \
  -m "Claude-Session: https://claude.ai/code/session_019NqrovyX1EWR7uQAHZ2iAa" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
echo
echo "NÄCHSTER SCHRITT: Warten, bis Hostinger fertig gebaut hat (ca. 2-3 Min.),"
echo "falls nötig: hPanel -> Websites -> xmedia24.com -> Einsätze -> 'Erneut bereitstellen'."
echo "Test: https://www.xmedia24.com/expose/hofbraeu-regiment"
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
