#!/bin/bash
# xmedia24.com: Auch die Hausbands holen ihre Bilder jetzt aus der CRM-Galerie
# (erstes Galeriebild = großes Bild + Karte, weitere = Galerie). Musikagentur-Seite
# zeigt nur noch Hausbands, die im CRM auf der Website freigegeben sind.
# Weg: Mac -> GitHub (main) -> Hostinger.
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-xmedia24"
LOG="$REPO/_hausbands-bilder-push.log"
EXPECT=8df0417d74a0edc7c355e7294cd5de053761a224   # aktueller Live-Stand
CODE="src/lib/bands.ts src/lib/hausbands.ts src/app/kuenstler/[slug]/page.tsx src/app/musikagentur/page.tsx"
{
echo "=== $(date) ==="
cd "$REPO" || { echo "Ordner fehlt"; exit 1; }
find .git -name "*.lock" -mmin +5 -print -delete 2>/dev/null
rm -f .git/stale-index-lock-claude-2026-11-20
[ "$(git branch --show-current)" = "main" ] || { echo "ABBRUCH: nicht auf Branch main."; exit 1; }
git fetch origin || { echo "ABBRUCH: GitHub nicht erreichbar"; exit 1; }
REMOTE=$(git rev-parse origin/main)
echo "GitHub main: $REMOTE"
if [ "$REMOTE" != "$EXPECT" ]; then
  echo "ABBRUCH: Auf GitHub gibt es neuere Änderungen. Nichts wurde verändert. Bitte Claude Bescheid geben."
  exit 1
fi
git add -- $CODE || { echo "ABBRUCH: git add fehlgeschlagen"; exit 1; }
echo "Vorgemerkt:"; git diff --cached --stat
git commit -m "Hausbands: Bilder aus der CRM-Galerie (Hero, Karte, Galerie); Musikagentur-Seite nur CRM-freigegebene Hausbands" \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" \
  -m "Claude-Session: https://claude.ai/code/session_019NqrousBVHD5d8N5hsdzyb" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
echo
echo "NÄCHSTER SCHRITT: Warten, bis Hostinger fertig gebaut hat (ca. 2-3 Min.), dann xmedia24.com/kuenstler/tannenzaepfle-partyband neu laden."
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
