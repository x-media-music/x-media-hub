#!/bin/bash
# Bringt das neue Favicon (oranges X) auf xmedia24.com.
# Weg: Mac -> GitHub (main) -> Hostinger.
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-xmedia24"
LOG="$REPO/_favicon-push.log"
EXPECT=76f40f4e8b3312a27c4012e462439f4332d42252   # aktueller Live-Stand (Redesign + SEO)
{
echo "=== $(date) ==="
cd "$REPO" || { echo "Ordner fehlt"; exit 1; }
[ "$(git branch --show-current)" = "main" ] || { echo "ABBRUCH: nicht auf Branch main."; exit 1; }
git fetch origin || { echo "ABBRUCH: GitHub nicht erreichbar"; exit 1; }
REMOTE=$(git rev-parse origin/main)
echo "GitHub main: $REMOTE"
if [ "$REMOTE" != "$EXPECT" ]; then
  echo "ABBRUCH: Auf GitHub gibt es neuere Änderungen. Nichts wurde verändert. Bitte Claude Bescheid geben."
  exit 1
fi
git add src/app/favicon.ico src/app/icon.svg src/app/apple-icon.png
git commit -m "Favicon: oranges X aus dem x-media-Logo (favicon.ico, icon.svg, apple-icon.png)" \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" \
  -m "Claude-Session: https://claude.ai/code/session_019hFehbbxUXxuV2ZFX5Mn8P" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
echo
echo "NÄCHSTER SCHRITT: hPanel -> Websites -> xmedia24.com -> Einsätze -> 'Erneut bereitstellen' (ca. 2 Min.)"
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
