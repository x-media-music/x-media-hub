#!/bin/bash
# VIPS-Website: Hostinger-Build auf webpack umstellen (Turbopack stürzt dort ab – gleicher Fix wie beim Regiment, Commit 65fdd23).
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-vips-partyband"
LOG="$REPO/_technik-show.log"
EXPECT=c74e4a81789af325d93de46248be8e8a591110f7
{
echo "=== BUILD-FIX $(date) ==="
cd "$REPO" || { echo "Ordner fehlt"; exit 1; }
[ "$(git branch --show-current)" = "main" ] || { echo "ABBRUCH: nicht auf Branch main."; exit 1; }
git fetch origin || { echo "ABBRUCH: GitHub nicht erreichbar"; exit 1; }
[ "$(git rev-parse origin/main)" = "$EXPECT" ] || { echo "ABBRUCH: Auf GitHub gibt es neuere Änderungen. Nichts gepusht."; exit 1; }
git add package.json
git commit -m "build: Produktions-Build auf webpack umstellen (Turbopack stuerzt auf Hostinger ab, wie bei HBR 65fdd23)" \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" \
  -m "Claude-Session: https://claude.ai/code/session_019NqrouAwnmfS1AdwYmjYHr" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
