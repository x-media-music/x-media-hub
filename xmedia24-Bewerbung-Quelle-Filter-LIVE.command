#!/bin/bash
# xmedia24.com Admin → Bewerbungen: Quelle-Filter zeigt immer alle Quellen (auch mit 0), Hinweis „vor 23.11.2026“ – LIVE.
# Committet NUR src/app/admin/bewerbungen/page.tsx. Andere offene Änderungen im Repo (z. B. band-finden/Video) bleiben unangetastet.
# Log: x-media/_bewerbung-quelle-filter-push.log

set -u
X="$HOME/Documents/Claude/Projects/x-media"
DATEI="src/app/admin/bewerbungen/page.tsx"
LOG="$X/_bewerbung-quelle-filter-push.log"
exec > >(tee "$LOG") 2>&1
echo "=== xmedia24 Bewerbung-Quelle-Filter LIVE – $(date) ==="

cd "$X/website-xmedia24" || { echo "FEHLER: Repo fehlt"; read -r -p "Enter"; exit 1; }
[ "$(git rev-parse --abbrev-ref HEAD)" = "main" ] || { echo "ABBRUCH: nicht auf main"; read -r -p "Enter"; exit 1; }
git diff --quiet -- "$DATEI" && { echo "ABBRUCH: keine Änderung in $DATEI"; read -r -p "Enter"; exit 1; }

echo "Andere offene Änderungen (werden NICHT mitgenommen):"
git diff --name-only | grep -v "^$DATEI$" || echo "  keine"

git pull --ff-only || { echo "FEHLER: pull"; read -r -p "Enter"; exit 1; }
git commit -m "Admin Bewerbungen: Quelle-Filter immer mit allen Quellen, Hinweis bei alten Bewerbungen

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_019Nqrovii2TGPzE4GDfUwcN" -- "$DATEI" && git push && echo "OK: gepusht ($(git log --oneline -1))"

echo "=== Fertig – Hostinger baut xmedia24.com neu (ca. 2–3 Min.) ==="
read -r -p "Enter zum Schließen"
