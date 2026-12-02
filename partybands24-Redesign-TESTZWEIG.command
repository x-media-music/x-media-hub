#!/bin/bash
# partybands24.de – Redesign „Hell“ auf den Test-Zweig `redesign-hell` hochladen.
# Ändert NICHTS an der Live-Seite: `main` bleibt unberührt, Hostinger baut nur `main`.
# Log: x-media/_partybands24-redesign-push.log

set -u
X="$HOME/Documents/Claude/Projects/x-media"
REPO="$X/website-partybands24"
DATEIEN="$X/Claude outputs/pb24-redesign-files.tgz"
LOG="$X/_partybands24-redesign-push.log"
ZWEIG="redesign-hell"

exec > >(tee "$LOG") 2>&1
echo "=== partybands24 Redesign → Test-Zweig ($ZWEIG) – $(date) ==="

cd "$REPO" || { echo "FEHLER: Repo nicht gefunden"; read -r -p "Enter zum Schließen"; exit 1; }
[ -f "$DATEIEN" ] || { echo "FEHLER: $DATEIEN fehlt"; read -r -p "Enter zum Schließen"; exit 1; }

if [ -n "$(git status --porcelain)" ]; then
  echo "ABBRUCH: Im Repo gibt es ungesicherte Änderungen – bitte Claude Bescheid geben."
  git status --short
  read -r -p "Enter zum Schließen"; exit 1
fi

git checkout main && git pull --ff-only || { echo "FEHLER beim Aktualisieren von main"; read -r -p "Enter"; exit 1; }

if git show-ref --verify --quiet "refs/heads/$ZWEIG"; then
  git checkout "$ZWEIG" && git merge --no-edit main
else
  git checkout -b "$ZWEIG"
fi || { echo "FEHLER beim Wechsel auf $ZWEIG"; git checkout main; read -r -p "Enter"; exit 1; }

tar xzf "$DATEIEN" -C "$REPO" && echo "Dateien eingespielt:" && git status --short

git add -A
git commit -m "Redesign „Hell“: neues Farb-/Schriftsystem, Startseite mit Roster-Auszug aus dem CRM, Bewerbungsseite im neuen Look, Kennzahl 2.500+, Bewerbung speichert Quelle

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_019Nqrovii2TGPzE4GDfUwcN" || echo "(nichts zu committen)"

git push -u origin "$ZWEIG" && echo "OK: Test-Zweig $ZWEIG ist auf GitHub." || echo "FEHLER beim Push"

git checkout main
echo "Zurück auf main (Live-Stand unverändert): $(git log --oneline -1)"
echo "=== Fertig ==="
read -r -p "Enter zum Schließen"
