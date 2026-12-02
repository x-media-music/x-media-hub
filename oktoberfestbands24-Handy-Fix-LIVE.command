#!/bin/bash
# oktoberfestbands24.de – Handy-Darstellung reparieren (LIVE).
# Logo-Kopfzeile passt auf iPhone-Breite, Überschriften auf dem Handy kleiner,
# kein seitliches Überlaufen mehr (dadurch wieder mittig, kein leerer Streifen rechts).
# Desktop-Ansicht bleibt unverändert.
# Log: x-media/_oktoberfestbands24-handy-fix.log

set -u
X="$HOME/Documents/Claude/Projects/x-media"
DATEIEN="$X/Claude outputs/ok24-mobil-fix.tgz"
LOG="$X/_oktoberfestbands24-handy-fix.log"
exec > >(tee "$LOG") 2>&1
echo "=== oktoberfestbands24 Handy-Fix LIVE – $(date) ==="

cd "$X/website-oktoberfestbands24" || { echo "FEHLER: Repo fehlt"; read -r -p "Enter"; exit 1; }
[ -f "$DATEIEN" ] || { echo "FEHLER: $DATEIEN fehlt"; read -r -p "Enter"; exit 1; }
[ "$(git rev-parse --abbrev-ref HEAD)" = "main" ] || { echo "ABBRUCH: nicht auf main"; read -r -p "Enter"; exit 1; }
[ -z "$(git status --porcelain --untracked-files=no)" ] || { echo "ABBRUCH: ungesicherte Änderungen:"; git status --short; read -r -p "Enter"; exit 1; }
git pull --ff-only || { echo "FEHLER: pull"; read -r -p "Enter"; exit 1; }
echo "Live-Stand vorher: $(git log --oneline -1)"
git tag -f live-vor-handy-fix && git push -f origin live-vor-handy-fix && echo "Sicherung: Tag live-vor-handy-fix"

FILES="src/app/globals.css src/components/Navigation.tsx src/components/PageHero.tsx src/app/page.tsx src/app/datenschutz/page.tsx src/app/kontakt/page.tsx"
tar xzf "$DATEIEN" -C . && git status --short $FILES
git add $FILES
git commit -m "Handy-Ansicht: Kopfzeile passt auf iPhone-Breite, Überschriften mobil kleiner, kein seitliches Überlaufen

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_019Nqrovii2TGPzE4GDfUwcN" && git push && echo "OK: gepusht ($(git log --oneline -1))"

echo "=== Fertig – Hostinger baut oktoberfestbands24.de neu (ca. 2–3 Min.) ==="
read -r -p "Enter zum Schließen"
