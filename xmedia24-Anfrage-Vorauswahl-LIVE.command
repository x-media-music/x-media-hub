#!/bin/bash
# Anfrageformular auf xmedia24.com: Band-Vorauswahl über den Link
#   www.xmedia24.com/veranstalter-anfrage?band=<Bandname>#formular
# (wird vom "Jetzt anfragen"-Button in den Band-Exposés genutzt).
# Es werden NUR diese zwei Dateien geändert:
#   src/app/veranstalter-anfrage/AnfrageForm.tsx, src/app/veranstalter-anfrage/page.tsx
# Weg: Mac -> GitHub (main) -> Hostinger.
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-xmedia24"
LOG="$REPO/_anfrage-vorauswahl-push.log"
EXPECT=8bff75deff4ad006245b9e4ef8f34e8c2cd197f9   # aktueller Live-Stand (Exposé-Route + Auswahlseite)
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
git add -- src/app/veranstalter-anfrage/AnfrageForm.tsx src/app/veranstalter-anfrage/page.tsx || { echo "ABBRUCH: git add fehlgeschlagen"; exit 1; }
echo "Vorgemerkt:"; git diff --cached --stat
git commit -m "Anfrageformular: Band-Vorauswahl über ?band=… (für die Anfrage-Buttons in den Exposés)" \
  -m "Unbekannte Bands werden als zusätzliche Option ergänzt. Sprungmarke #formular." \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" \
  -m "Claude-Session: https://claude.ai/code/session_019NqrovyX1EWR7uQAHZ2iAa" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
echo
echo "NÄCHSTER SCHRITT: Warten, bis Hostinger fertig gebaut hat (ca. 2-3 Min.)."
echo "Test: https://www.xmedia24.com/veranstalter-anfrage?band=Hofbr%C3%A4u-Regiment#formular"
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
