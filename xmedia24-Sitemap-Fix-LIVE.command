#!/bin/bash
# Sitemap-Fix für xmedia24.com (16.11.2026):
# Künstlerseiten fehlten in der Sitemap (Abfrage auf nicht vorhandene Spalte created_at).
# Ändert NUR src/app/sitemap.ts. Weg: Mac -> GitHub (main) -> Hostinger.
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-xmedia24"
LOG="$REPO/_sitemap-fix-push.log"
EXPECT=14369cd   # Live-Stand (Bandfinder) – Kurzform reicht für den Vergleich
FILES="src/app/sitemap.ts"
{
echo "=== $(date) ==="
cd "$REPO" || { echo "Ordner fehlt"; exit 1; }
[ "$(git branch --show-current)" = "main" ] || { echo "ABBRUCH: nicht auf Branch main."; exit 1; }
for L in $(find .git -name "*.lock" -mmin +10 2>/dev/null); do echo "Alte Sperre entfernt: $L"; rm -f "$L"; done
git fetch origin || { echo "ABBRUCH: GitHub nicht erreichbar"; exit 1; }
REMOTE=$(git rev-parse --short=7 origin/main); LOCAL=$(git rev-parse --short=7 HEAD)
echo "GitHub main: $REMOTE · lokal: $LOCAL"
if [ "$REMOTE" != "$EXPECT" ] || [ "$LOCAL" != "$EXPECT" ]; then
  echo "ABBRUCH: Stand weicht vom erwarteten ($EXPECT) ab. Nichts wurde verändert. Bitte Claude Bescheid geben."; exit 1
fi
OTHER=$(git status --porcelain --untracked-files=no | grep -v " $FILES\$")
if [ -n "$OTHER" ]; then echo "ABBRUCH: weitere geänderte Dateien im Ordner:"; echo "$OTHER"; exit 1; fi
echo "--- Änderung:"; git diff --stat -- $FILES
git add $FILES
git commit -m "Sitemap: Künstlerseiten wieder enthalten (Abfrage ohne nicht vorhandene Spalte created_at), stündliche Aktualisierung" \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" \
  -m "Claude-Session: https://claude.ai/code/session_019NqrosVAbmRsw6LLB8kKDY" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
echo
echo "NÄCHSTER SCHRITT: ca. 4 Min. warten (Hostinger baut automatisch), dann Claude Bescheid geben."
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
