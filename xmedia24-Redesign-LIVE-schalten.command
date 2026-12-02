#!/bin/bash
# Schaltet das Redesign 2026 von xmedia24.com live.
# Weg: Mac -> GitHub (main) -> Hostinger baut automatisch.
BASE="$HOME/Documents/Claude/Projects/x-media"
LOG="$BASE/website-xmedia24-redesign/_deploy.log"
EXPECT=056a60c090448c48d6db31f5795b570705e4822b   # Live-Stand vor dem Redesign
{
echo "=== $(date) ==="
cd "$BASE/website-xmedia24-redesign" || { echo "Ordner fehlt"; exit 1; }
git fetch origin || { echo "ABBRUCH: GitHub nicht erreichbar"; exit 1; }
REMOTE=$(git rev-parse origin/main)
echo "GitHub main: $REMOTE"
if [ "$REMOTE" != "$EXPECT" ]; then
  echo "ABBRUCH: Auf GitHub gibt es neuere Änderungen an der Live-Seite. Nichts wurde verändert. Bitte Claude Bescheid geben."
  exit 1
fi
if [ -n "$(git status --porcelain)" ]; then echo "ABBRUCH: Testversion hat ungespeicherte Änderungen."; exit 1; fi
echo "Branch: $(git branch --show-current)  |  Stand: $(git log --oneline -1)"
} 2>&1 | tee -a "$LOG"
[ "${PIPESTATUS[0]}" = "0" ] || { read -p "Enter zum Schließen"; exit 1; }

echo
read -p "Wirklich LIVE schalten? Zum Bestätigen  ja  eintippen und Enter: " A
[ "$A" = "ja" ] || { echo "Abgebrochen, nichts verändert."; read -p "Enter zum Schließen"; exit 0; }

{
cd "$BASE/website-xmedia24-redesign"
git tag -f live-vor-redesign-2026 $EXPECT && git push -f origin live-vor-redesign-2026 && echo "Sicherung (Tag) gesetzt."
git push origin redesign-2026 && echo "Branch redesign-2026 gesichert."
git push origin redesign-2026:main && echo "LIVE: main aktualisiert -> Hostinger baut jetzt (ca. 1-3 Minuten)." || { echo "FEHLER beim Push auf main"; exit 1; }
cd "$BASE/website-xmedia24" && git pull --ff-only origin main && echo "Original-Ordner website-xmedia24 auf neuen Stand gebracht."
echo "ERGEBNIS=OK"
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
