#!/bin/bash
# xmedia24.com: Öffentliche Bilder dürfen vom CRM eingelesen werden
# (damit in der PDF-Preisinformation die sauberen Bandfotos erscheinen).
# Es wird NUR next.config.ts geändert (ein zusätzlicher Header für Bilddateien).
# Weg: Mac -> GitHub (main) -> Hostinger.
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-xmedia24"
LOG="$REPO/_bilder-cors-push.log"
EXPECT=82b0880622a3cba5ea6461e8f660943b77abd959   # aktueller Live-Stand (Anfrage-Vorauswahl)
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
git add -- next.config.ts || { echo "ABBRUCH: git add fehlgeschlagen"; exit 1; }
echo "Vorgemerkt:"; git diff --cached --stat
git commit -m "Bilder: Access-Control-Allow-Origin für öffentliche Bilddateien (CRM-Preisinformation lädt Bandfotos)" \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" \
  -m "Claude-Session: https://claude.ai/code/session_019NqrovyX1EWR7uQAHZ2iAa" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
echo
echo "NÄCHSTER SCHRITT: Warten, bis Hostinger fertig gebaut hat (ca. 2-3 Min.)."
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
