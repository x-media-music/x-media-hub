#!/bin/bash
# Anfrageformular auf xmedia24.com: Auswahl "Konkrete Anfrage für" kommt jetzt
# automatisch aus dem CRM (alle Bands mit "auf Website", Reihenfolge wie im CRM).
# Neue Bands stehen spätestens 1 Minute nach dem Speichern im CRM im Formular.
# Eintrag "DJ's" entfällt in dieser Auswahl (bleibt bei "Allgemeine Anfrage").
# Es werden NUR diese zwei Dateien geändert:
#   src/app/veranstalter-anfrage/AnfrageForm.tsx, src/app/veranstalter-anfrage/page.tsx
# Sicherung der alten Fassung: x-media/Claude outputs/_sicherung-anfrageform-2026-11-19/
# Weg: Mac -> GitHub (main) -> Hostinger.
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-xmedia24"
LOG="$REPO/_anfrage-bandliste-push.log"
EXPECT=bd238298307b7ebf1412e3d3ec11ec3ad6988e3d   # aktueller Live-Stand (Bilder-CORS)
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
if [ -n "$(git diff --cached --name-only)" ]; then
  echo "ABBRUCH: Es sind bereits andere Dateien vorgemerkt. Nichts wurde verändert. Bitte Claude Bescheid geben."
  exit 1
fi
git add -- src/app/veranstalter-anfrage/AnfrageForm.tsx src/app/veranstalter-anfrage/page.tsx || { echo "ABBRUCH: git add fehlgeschlagen"; exit 1; }
echo "Vorgemerkt:"; git diff --cached --stat
git commit -m "Anfrageformular: Band-Auswahl automatisch aus dem CRM (auf_website, CRM-Reihenfolge)" \
  -m "Neue Bands erscheinen ohne Deploy (Seite aktualisiert sich jede Minute). Notfall-Liste, falls Supabase nicht antwortet. Eintrag DJ's entfernt." \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" \
  -m "Claude-Session: https://claude.ai/code/session_019NqrovGwUqjJc5ufwjU7RY" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
echo
echo "NÄCHSTER SCHRITT: Warten, bis Hostinger fertig gebaut hat (ca. 2-3 Min.)."
echo "Test: https://www.xmedia24.com/veranstalter-anfrage#formular  -> 'Diaz & Jones' muss in der Auswahl stehen."
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
