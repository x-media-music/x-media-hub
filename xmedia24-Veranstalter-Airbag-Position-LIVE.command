#!/bin/bash
# xmedia24.com: Veranstalter-Airbag – Position auf den Künstlerseiten korrigiert (03.12.2026)
#  - neue Seite /veranstalter-airbag (Bands und Handout live aus dem CRM)
#  - Hinweis auf Startseite, /leistungen und den Bandseiten der freigeschalteten Bands
#  - kleines Badge auf den Bandkarten, Link im Footer, Eintrag in der Sitemap
# Gesteuert im CRM: Band → „Veranstalter-Airbag auf Websites bewerben“.
# Weg: Mac -> GitHub (main) -> Hostinger. Rückweg: git revert des Commits.
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-xmedia24"
LOG="$REPO/_veranstalter-airbag-position-push.log"
EXPECT=b1bb922ef35d667fdf169226920cfe98ee0331b0   # Stand nach dem ersten Airbag-Push
CODE="src/app/kuenstler/[slug]/page.tsx"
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
git add -- $CODE || { echo "ABBRUCH: git add fehlgeschlagen"; exit 1; }
echo "Vorgemerkt:"; git diff --cached --stat
git commit -m "Veranstalter-Airbag auf Künstlerseiten: Badge im Hero, Erklärung ganz unten über dem Footer" \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" \
  -m "Claude-Session: https://claude.ai/code/session_019NqrovU3U3peRiVmN3pWCy" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
echo
echo "NÄCHSTER SCHRITT: Warten, bis Hostinger fertig gebaut hat (ca. 2-3 Min.), dann xmedia24.com/kuenstler/hofbraeu-regiment neu laden."
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
