#!/bin/bash
# partybands24.de – LIVE: (1) Build-Fix Schriften lokal statt Google (Hostinger-Build scheiterte am Google-Fonts-Abruf)
#                        (2) Startseite: Anlass-Kacheln mit Bildern, Oktoberfeste statt Hochzeiten.
# Damit geht auch die bisher hängende Phase 2 (Unterseiten + Stadtbilder) live.
# Vorher wird der jetzige Live-Stand als Git-Tag `live-vor-kacheln` gesichert.
# Log: x-media/_partybands24-kacheln-live.log

set -u
X="$HOME/Documents/Claude/Projects/x-media"
DATEIEN="$X/Claude outputs/pb24-kacheln-files.tgz"
LOG="$X/_partybands24-kacheln-live.log"
exec > >(tee "$LOG") 2>&1
echo "=== partybands24 Anlass-Kacheln LIVE – $(date) ==="

cd "$X/website-partybands24" || { echo "FEHLER: Repo fehlt"; read -r -p "Enter"; exit 1; }
[ -f "$DATEIEN" ] || { echo "FEHLER: $DATEIEN fehlt"; read -r -p "Enter"; exit 1; }
[ "$(git rev-parse --abbrev-ref HEAD)" = "main" ] || { echo "ABBRUCH: nicht auf main"; read -r -p "Enter"; exit 1; }
[ -z "$(git status --porcelain --untracked-files=no)" ] || { echo "ABBRUCH: ungesicherte Änderungen:"; git status --short; read -r -p "Enter"; exit 1; }
git pull --ff-only || { echo "FEHLER: pull"; read -r -p "Enter"; exit 1; }

echo "Live-Stand vorher: $(git log --oneline -1)"
git tag -f live-vor-kacheln && git push -f origin live-vor-kacheln && echo "Sicherung: Tag live-vor-kacheln"

tar xzf "$DATEIEN" -C . && echo "Dateien eingespielt:" && git status --short
grep -q '"build": "next build --webpack"' package.json || { echo "ABBRUCH: Build-Fix fehlt"; git checkout -- .; read -r -p "Enter"; exit 1; }

git add -A src public/images/anlass src/app/fonts
git commit -m "Schriften lokal statt Google Fonts (Build-Fix), Anlass-Kacheln mit Bildern, Oktoberfeste statt Hochzeiten

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_019Nqrovii2TGPzE4GDfUwcN" && git push && echo "OK: gepusht ($(git log --oneline -1))"

echo "=== Fertig – Hostinger baut partybands24.de neu (ca. 2–3 Min.) ==="
read -r -p "Enter zum Schließen"
