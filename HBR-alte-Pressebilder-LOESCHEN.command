#!/bin/bash
# Löscht die beiden alten Hofbräu-Regiment-Pressebilder endgültig aus dem Bildspeicher.
# ERST ausführen, wenn Claude bestätigt hat, dass die neue Seite live ist.
BASE="$HOME/Documents/Claude/Projects/x-media"
LOG="$BASE/website-hofbraeu-regiment/_pressebild-2026.log"
URL="https://vrntqlmrxlbnhetskwjw.supabase.co/storage/v1/object"
{
echo "=== LÖSCHEN $(date) ==="
if curl -s https://hofbraeu-regiment.de/downloads | grep -q "pressebild-2024-freigestellt\|pressebild-regiment-2400x800"; then
  echo "ABBRUCH: Live-Seite verweist noch auf die alten Bilder – nichts gelöscht."; exit 1; fi
KEY=$(grep -m1 "^SUPABASE_SERVICE_ROLE_KEY=ey" "$BASE/API-KEYS.md" | cut -d= -f2- | tr -d ' \r')
CODE=$(curl -s -o /tmp/hbr-del.txt -w "%{http_code}" -X DELETE "$URL/hofbraeu" \
  -H "Authorization: Bearer $KEY" -H "apikey: $KEY" -H "Content-Type: application/json" \
  -d '{"prefixes":["downloads/pressebild-2024-freigestellt.png","downloads/pressebild-regiment-2400x800.jpg"]}')
echo "Löschen: HTTP $CODE"; cat /tmp/hbr-del.txt; echo
for f in pressebild-2024-freigestellt.png pressebild-regiment-2400x800.jpg; do
  echo "$f -> $(curl -s -o /dev/null -w "%{http_code}" "$URL/public/hofbraeu/downloads/$f") (400/404 = weg)"; done
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
