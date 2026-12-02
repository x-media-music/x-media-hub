#!/bin/bash
# partybands24.de – Redesign „Hell“ zurücknehmen (NUR im Notfall).
# Macht den Merge per „git revert“ rückgängig (kein Überschreiben der Historie) und pusht → Hostinger baut den alten Look.
# Log: x-media/_partybands24-redesign-rueckgaengig.log

set -u
X="$HOME/Documents/Claude/Projects/x-media"
LOG="$X/_partybands24-redesign-rueckgaengig.log"
exec > >(tee "$LOG") 2>&1
echo "=== partybands24 Redesign RÜCKGÄNGIG – $(date) ==="

cd "$X/website-partybands24" || exit 1
[ "$(git rev-parse --abbrev-ref HEAD)" = "main" ] || { echo "ABBRUCH: nicht auf main"; read -r -p "Enter"; exit 1; }
git pull --ff-only || { echo "FEHLER: pull"; read -r -p "Enter"; exit 1; }

MERGE=$(git log --merges --grep="Redesign „Hell“ live" --format=%H -1)
[ -n "$MERGE" ] || { echo "ABBRUCH: Redesign-Merge nicht gefunden"; read -r -p "Enter"; exit 1; }
echo "Nehme zurück: $(git log --oneline -1 "$MERGE")"

git revert --no-edit -m 1 "$MERGE" && git push && echo "OK: alter Look wird wiederhergestellt ($(git log --oneline -1))"
echo "=== Fertig – Hostinger baut neu (ca. 2–3 Min.) ==="
read -r -p "Enter zum Schließen"
