#!/bin/bash
# partybands24.de – Redesign „Hell“ LIVE schalten (Zweig redesign-hell → main).
# Vorher wird der jetzige Live-Stand als Git-Tag `live-vor-redesign-hell` gesichert.
# Zurück: partybands24-Redesign-RUECKGAENGIG.command (wird bei Bedarf von Claude erstellt) bzw. Tag zurückspielen.
# Log: x-media/_partybands24-redesign-live.log

set -u
X="$HOME/Documents/Claude/Projects/x-media"
LOG="$X/_partybands24-redesign-live.log"
exec > >(tee "$LOG") 2>&1
echo "=== partybands24 Redesign LIVE – $(date) ==="

cd "$X/website-partybands24" || { echo "FEHLER: Repo fehlt"; read -r -p "Enter"; exit 1; }
[ "$(git rev-parse --abbrev-ref HEAD)" = "main" ] || { echo "ABBRUCH: nicht auf main"; read -r -p "Enter"; exit 1; }
[ -z "$(git status --porcelain --untracked-files=no)" ] || { echo "ABBRUCH: ungesicherte Änderungen:"; git status --short; read -r -p "Enter"; exit 1; }

git pull --ff-only && git fetch origin redesign-hell || { echo "FEHLER: pull/fetch"; read -r -p "Enter"; exit 1; }

echo "Live-Stand vorher: $(git log --oneline -1)"
git tag -f live-vor-redesign-hell && git push -f origin live-vor-redesign-hell && echo "Sicherung: Tag live-vor-redesign-hell"

if ! git merge --no-ff --no-edit -m "Redesign „Hell“ live (Merge redesign-hell)

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_019Nqrovii2TGPzE4GDfUwcN" origin/redesign-hell; then
  echo "ABBRUCH: Zusammenführen nicht konfliktfrei – nichts wurde hochgeladen."
  git merge --abort
  read -r -p "Enter"; exit 1
fi

grep -q '"build": "next build --webpack"' package.json || { echo "ABBRUCH: Build-Fix fehlt nach dem Merge"; git reset -q --hard live-vor-redesign-hell; read -r -p "Enter"; exit 1; }

git push && echo "OK: Redesign gepusht ($(git log --oneline -1))"
echo "=== Fertig – Hostinger baut partybands24.de neu (ca. 2–3 Min.) ==="
read -r -p "Enter zum Schließen"
