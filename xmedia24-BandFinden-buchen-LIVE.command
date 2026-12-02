#!/bin/bash
# /band-finden: "finden" -> "buchen" in title, h1, og:title, twitter:title, meta description (21.11.2026, Freigabe Dirk).
# Ändert NUR src/app/band-finden/page.tsx. URL, Menü und Fließtext bleiben. Weg: Mac -> GitHub (main) -> Hostinger.
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-xmedia24"
LOG="$REPO/_bandfinden-buchen-push.log"
EXPECT=78971ca
FILES="src/app/band-finden/page.tsx"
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
git tag -f live-vor-bandfinden-buchen "$EXPECT" && echo "Sicherungspunkt: Tag live-vor-bandfinden-buchen"
echo "--- Änderung:"; git diff --stat -- $FILES
git add $FILES
git commit -m "/band-finden: 'buchen' statt 'finden' in Titel, H1, og/twitter:title und Meta-Description (Google-Ads-Relevanz); URL, Menü und Fließtext unverändert" \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" \
  -m "Claude-Session: https://claude.ai/code/session_019Nqrot6BmEQ54YFUm79ew6" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
echo
echo "NÄCHSTER SCHRITT: ca. 4 Min. warten (Hostinger baut automatisch), dann Claude Bescheid geben."
echo "Rückweg falls nötig: git revert HEAD && git push (Claude macht das)."
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
