#!/bin/bash
# oktoberfestbands24.de – Redesign „Lebkuchenherz“ (Variante A) LIVE.
# Neue Startseite (Lebkuchenherz, Bands aus dem CRM auf Hüttenholz), alle Unterseiten hell,
# dunkle Flächen → Hüttenholz, neue Stadtbilder, Anlass-Bilder, Schriften lokal, 2.500+.
# Vorher wird der jetzige Live-Stand als Git-Tag `live-vor-redesign-lebkuchen` gesichert.
# Zurück: oktoberfestbands24-Redesign-RUECKGAENGIG.command
# Log: x-media/_oktoberfestbands24-redesign-live.log

set -u
X="$HOME/Documents/Claude/Projects/x-media"
DATEIEN="$X/Claude outputs/ok24-redesign-files.tgz"
LOG="$X/_oktoberfestbands24-redesign-live.log"
exec > >(tee "$LOG") 2>&1
echo "=== oktoberfestbands24 Redesign LIVE – $(date) ==="

cd "$X/website-oktoberfestbands24" || { echo "FEHLER: Repo fehlt"; read -r -p "Enter"; exit 1; }
[ -f "$DATEIEN" ] || { echo "FEHLER: $DATEIEN fehlt"; read -r -p "Enter"; exit 1; }
[ "$(git rev-parse --abbrev-ref HEAD)" = "main" ] || { echo "ABBRUCH: nicht auf main"; read -r -p "Enter"; exit 1; }
[ -z "$(git status --porcelain --untracked-files=no)" ] || { echo "ABBRUCH: ungesicherte Änderungen:"; git status --short; read -r -p "Enter"; exit 1; }
git pull --ff-only || { echo "FEHLER: pull"; read -r -p "Enter"; exit 1; }

echo "Live-Stand vorher: $(git log --oneline -1)"
git tag -f live-vor-redesign-lebkuchen && git push -f origin live-vor-redesign-lebkuchen && echo "Sicherung: Tag live-vor-redesign-lebkuchen"

tar xzf "$DATEIEN" -C . && echo "Dateien eingespielt:" && git status --short --untracked-files=all src public | head -60
grep -q '"build": "next build --webpack"' package.json || { echo "ABBRUCH: Build-Fix fehlt"; git checkout -- .; read -r -p "Enter"; exit 1; }

git add -A src public
git commit -m "Redesign „Lebkuchenherz“: helle Seiten, Hüttenholz statt dunkler Flächen, Bands aus dem CRM, neue Stadt- und Anlassbilder, Schriften lokal, 2.500+

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_019Nqrovii2TGPzE4GDfUwcN" && git push && echo "OK: gepusht ($(git log --oneline -1))"

echo "=== Fertig – Hostinger baut oktoberfestbands24.de neu (ca. 2–3 Min.) ==="
read -r -p "Enter zum Schließen"
