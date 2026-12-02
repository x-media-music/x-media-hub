#!/bin/bash
# xmedia24.com: Galerie (CRM-Bilder 2–9) jetzt auch auf den Detailseiten normaler Bands.
# Weg: Mac -> GitHub (main) -> Hostinger.
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-xmedia24"
LOG="$REPO/_galerie-detailseite-push.log"
EXPECT=1f01bd57eb8f38885ff75c0f4d7d2c2938f69372   # aktueller Live-Stand
CODE="src/app/kuenstler/[slug]/page.tsx"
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
git commit -m "Künstler-Detailseite: Galerie aus dem CRM auch für normale Bands (Bilder 2–9)" \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" \
  -m "Claude-Session: https://claude.ai/code/session_019NqrousBVHD5d8N5hsdzyb" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
echo
echo "NÄCHSTER SCHRITT: Warten, bis Hostinger fertig gebaut hat (ca. 3-6 Min.), dann xmedia24.com/kuenstler/knallerbande neu laden."
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
