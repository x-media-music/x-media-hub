#!/bin/bash
# xmedia24.com: Künstlerbilder kommen ab jetzt NUR noch aus dem CRM.
# - Kartenbild = erstes Bild der CRM-Galerie (wie bei Exposé/Auswahl/Preisinfo)
# - Die 7 fest im Website-Code abgelegten Kartenbilder werden entfernt
#   (sie liegen jetzt im CRM unter band-images/galerie/<band>/titelbild.webp)
# Sicherung der alten Bilder: x-media/Claude outputs/kuenstlerbilder-alt-2026-11-20/
# Weg: Mac -> GitHub (main) -> Hostinger.
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-xmedia24"
LOG="$REPO/_kuenstlerbilder-push.log"
EXPECT=877cda4b58a87513a5805d814f55c76d71c03b3d   # aktueller Live-Stand
CODE="src/lib/bands.ts src/lib/hausbands.ts src/types/database.ts src/app/kuenstler/[slug]/page.tsx"
ALT="public/kuenstler/alarm---partyband.webp public/kuenstler/107-7-partyband.webp public/kuenstler/jenny-and-the-gang.webp public/kuenstler/freibier.webp public/kuenstler/filderspatzen.webp public/kuenstler/noexit---fun-party-action.webp public/kuenstler/audioproof.webp"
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
git rm -q -f -- $ALT || { echo "ABBRUCH: Entfernen der alten Bilder fehlgeschlagen"; git reset -q; exit 1; }
echo "Vorgemerkt:"; git diff --cached --stat
git commit -m "Künstlerbilder nur noch aus dem CRM (erstes Galeriebild), fest abgelegte Kartenbilder entfernt" \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" \
  -m "Claude-Session: https://claude.ai/code/session_019NqrousBVHD5d8N5hsdzyb" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
echo
echo "NÄCHSTER SCHRITT: Warten, bis Hostinger fertig gebaut hat (ca. 2-3 Min.), dann xmedia24.com/kuenstler neu laden."
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
