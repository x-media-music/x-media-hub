#!/bin/bash
# oktoberfestbands24.de – Redesign „Lebkuchenherz“ zurücknehmen (NUR im Notfall).
# Nimmt den Redesign-Commit per „git revert“ zurück und pusht → Hostinger baut den alten Look.
set -u
X="$HOME/Documents/Claude/Projects/x-media"
LOG="$X/_oktoberfestbands24-redesign-rueckgaengig.log"
exec > >(tee "$LOG") 2>&1
echo "=== oktoberfestbands24 Redesign RÜCKGÄNGIG – $(date) ==="
cd "$X/website-oktoberfestbands24" || exit 1
[ "$(git rev-parse --abbrev-ref HEAD)" = "main" ] || { echo "ABBRUCH: nicht auf main"; read -r -p "Enter"; exit 1; }
git pull --ff-only || { echo "FEHLER: pull"; read -r -p "Enter"; exit 1; }
C=$(git log --grep="Redesign „Lebkuchenherz“" --format=%H -1)
[ -n "$C" ] || { echo "ABBRUCH: Redesign-Commit nicht gefunden"; read -r -p "Enter"; exit 1; }
echo "Nehme zurück: $(git log --oneline -1 "$C")"
git revert --no-edit "$C" && git push && echo "OK: alter Look wird wiederhergestellt ($(git log --oneline -1))"
echo "=== Fertig – Hostinger baut neu (ca. 2–3 Min.) ==="
read -r -p "Enter zum Schließen"
