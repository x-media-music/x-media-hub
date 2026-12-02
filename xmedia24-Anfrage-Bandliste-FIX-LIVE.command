#!/bin/bash
# Korrektur zu "Anfrage-Bandliste-aus-CRM": Der Hostinger-Build war gescheitert,
# weil /band-finden das Anfrageformular ohne Bandliste eingebunden hat.
# Jetzt bekommen beide Seiten (/veranstalter-anfrage und /band-finden) die Liste aus dem CRM.
# Geänderte Dateien (nur diese drei):
#   src/app/veranstalter-anfrage/page.tsx
#   src/app/veranstalter-anfrage/bandOptionen.ts   (neu)
#   src/app/band-finden/page.tsx
# Geprüft: frische Installation, TypeScript ohne Fehler.
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-xmedia24"
LOG="$REPO/_anfrage-bandliste-push.log"
EXPECT=1b652501c0ea8fbb1e8dcb7b89459a0faef95db3   # Stand nach dem gescheiterten Build
{
echo "=== FIX $(date) ==="
cd "$REPO" || { echo "Ordner fehlt"; exit 1; }
find .git -name "*.lock" -mmin +5 -print -delete 2>/dev/null
[ "$(git branch --show-current)" = "main" ] || { echo "ABBRUCH: nicht auf Branch main."; exit 1; }
git fetch origin || { echo "ABBRUCH: GitHub nicht erreichbar"; exit 1; }
REMOTE=$(git rev-parse origin/main)
echo "GitHub main: $REMOTE"
if [ "$REMOTE" != "$EXPECT" ]; then
  echo "ABBRUCH: Auf GitHub gibt es neuere Änderungen (evtl. Hostinger-'Reparieren'?). Nichts wurde verändert. Bitte Claude Bescheid geben."
  exit 1
fi
if [ -n "$(git diff --cached --name-only)" ]; then
  echo "ABBRUCH: Es sind bereits andere Dateien vorgemerkt. Nichts wurde verändert."
  exit 1
fi
git add -- src/app/veranstalter-anfrage/page.tsx src/app/veranstalter-anfrage/bandOptionen.ts src/app/band-finden/page.tsx || { echo "ABBRUCH: git add fehlgeschlagen"; exit 1; }
echo "Vorgemerkt:"; git diff --cached --stat
git commit -m "Fix Build: /band-finden übergibt die CRM-Bandliste an das Anfrageformular" \
  -m "Gemeinsame Hilfsfunktion bandOptionenAus() mit Notfall-Liste für beide Seiten." \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" \
  -m "Claude-Session: https://claude.ai/code/session_019NqrovGwUqjJc5ufwjU7RY" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
echo
echo "NÄCHSTER SCHRITT: In Hostinger warten, bis der neue Build grün ist (ca. 2-3 Min.)."
echo "Test 1: https://www.xmedia24.com/veranstalter-anfrage#formular  -> 'Diaz & Jones' in der Auswahl, kein 'DJ's'."
echo "Test 2: https://www.xmedia24.com/band-finden  -> Formular unten, gleiche Auswahl."
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
