#!/bin/bash
# Bandfinder-Erklärfilm: neues Vorschaubild „Der große Band-Check“ + Play-Button verschoben (23.11.2026).
# Nur nach ausdrücklichem „Ja“ von Dirk starten. Weg: Mac -> GitHub (main) -> Hostinger.
# Staged NUR die 7 eigenen Dateien einzeln (kein git add .).
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-xmedia24"
LOG="$REPO/_bandcheck-vorschaubild-push.log"
EXPECT=cccd842
FILES="src/lib/bandfinderVideo.ts src/app/band-finden/page.tsx src/components/ResponsiveVideo.tsx src/app/globals.css public/videos/bandfinder-v08-poster-bandcheck-16x9.webp public/videos/bandfinder-v08-poster-bandcheck-9x16.webp public/videos/bandfinder-v08-poster-bandcheck-16x9.jpg"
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
for F in $FILES; do [ -f "$F" ] || { echo "ABBRUCH: Datei fehlt: $F"; exit 1; }; done
if [ -n "$(git diff --cached --name-only)" ]; then echo "ABBRUCH: Es ist bereits etwas vorgemerkt (staged):"; git diff --cached --name-only; exit 1; fi
git tag -f live-vor-bandcheck-vorschaubild "$EXPECT" && echo "Sicherungspunkt: Tag live-vor-bandcheck-vorschaubild"
for F in $FILES; do git add -- "$F"; done
echo "--- Vorgemerkt:"; git diff --cached --stat
git commit -m "Bandfinder-Film: Vorschaubild 'Der große Band-Check' (neue Dateinamen), Play-Button auf freie Bildfläche, keine Abdunklung; OG/Twitter-Bild + VideoObject/Sitemap auf neues Bild" \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" \
  -m "Claude-Session: https://claude.ai/code/session_019Nqrot6BmEQ54YFUm79ew6" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
echo
echo "NÄCHSTER SCHRITT: ca. 4 Min. warten (Hostinger baut automatisch), dann Claude Bescheid geben."
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
