#!/bin/bash
# partybands24.de – Phase 2 LIVE: alle Unterseiten im hellen Look + neue Stadtbilder (9 Städte).
# Vorher wird der jetzige Live-Stand als Git-Tag `live-vor-phase2` gesichert.
# Log: x-media/_partybands24-phase2-live.log

set -u
X="$HOME/Documents/Claude/Projects/x-media"
DATEIEN="$X/Claude outputs/pb24-phase2-files.tgz"
LOG="$X/_partybands24-phase2-live.log"
exec > >(tee "$LOG") 2>&1
echo "=== partybands24 Phase 2 LIVE – $(date) ==="

cd "$X/website-partybands24" || { echo "FEHLER: Repo fehlt"; read -r -p "Enter"; exit 1; }
[ -f "$DATEIEN" ] || { echo "FEHLER: $DATEIEN fehlt"; read -r -p "Enter"; exit 1; }
[ "$(git rev-parse --abbrev-ref HEAD)" = "main" ] || { echo "ABBRUCH: nicht auf main"; read -r -p "Enter"; exit 1; }
[ -z "$(git status --porcelain --untracked-files=no)" ] || { echo "ABBRUCH: ungesicherte Änderungen:"; git status --short; read -r -p "Enter"; exit 1; }
git pull --ff-only || { echo "FEHLER: pull"; read -r -p "Enter"; exit 1; }

echo "Live-Stand vorher: $(git log --oneline -1)"
git tag -f live-vor-phase2 && git push -f origin live-vor-phase2 && echo "Sicherung: Tag live-vor-phase2"

tar xzf "$DATEIEN" -C . && echo "Dateien eingespielt:" && git status --short
grep -q '"build": "next build --webpack"' package.json || { echo "ABBRUCH: Build-Fix fehlt"; git checkout -- .; read -r -p "Enter"; exit 1; }

git add -A src public/images/staedte
git commit -m "Phase 2: Unterseiten im hellen Look (PageHero), neue Stadtbilder mit korrekten Wahrzeichen, Kontrast Orange-Text

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_019Nqrovii2TGPzE4GDfUwcN" && git push && echo "OK: gepusht ($(git log --oneline -1))"

echo "=== Fertig – Hostinger baut partybands24.de neu (ca. 2–3 Min.) ==="
read -r -p "Enter zum Schließen"
