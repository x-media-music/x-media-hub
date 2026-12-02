#!/bin/bash
# NOTFALL: Stellt die Live-Seite auf den Stand vor dem Redesign zurück
# (per Gegen-Commit, ohne etwas zu löschen). Hostinger baut danach neu.
BASE="$HOME/Documents/Claude/Projects/x-media"
LOG="$BASE/website-xmedia24/_redesign-rollback.log"
read -p "Live-Seite wirklich auf den alten Stand zurücksetzen? Zum Bestätigen  ja  eintippen: " A
[ "$A" = "ja" ] || { echo "Abgebrochen."; read -p "Enter"; exit 0; }
{
echo "=== $(date) ==="
cd "$BASE/website-xmedia24" || exit 1
git fetch origin --tags && git checkout main && git pull --ff-only origin main || exit 1
git -c user.name="Dirk Wöhrle" -c user.email="info@xmedia24.com" revert --no-edit live-vor-redesign-2026..HEAD || exit 1
git push origin main && echo "ERGEBNIS=OK – alte Seite wird von Hostinger neu gebaut."
} 2>&1 | tee -a "$LOG"
read -p "Enter zum Schließen"
