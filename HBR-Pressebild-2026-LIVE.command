#!/bin/bash
# Hofbräu-Regiment: Pressebild 2026 ersetzt Pressebild 2024, JPG 2400x800 fliegt raus.
# Schritt 1: neues Bild in den Bildspeicher (Supabase, Ordner hofbraeu/downloads) laden
# Schritt 2: Code-Änderung (Downloads + Veranstalter/Technik) committen und pushen -> Hostinger
# Die alten Bilddateien bleiben vorerst im Speicher, bis die neue Seite live ist (eigenes Skript).
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-hofbraeu-regiment"
LOG="$REPO/_pressebild-2026.log"
SRC="$HOME/Downloads/Pressebild 2026_transparent.png"
EXPECT=65fdd2300bfacd9f7df0117747d21a68be12b172
URL="https://vrntqlmrxlbnhetskwjw.supabase.co/storage/v1/object"
{
echo "=== $(date) ==="
[ -f "$SRC" ] || { echo "ABBRUCH: $SRC fehlt"; exit 1; }
KEY=$(grep -m1 "^SUPABASE_SERVICE_ROLE_KEY=ey" "$BASE/API-KEYS.md" | cut -d= -f2- | tr -d ' \r')
[ -n "$KEY" ] || { echo "ABBRUCH: Schlüssel nicht gefunden"; exit 1; }
CODE=$(curl -s -o /tmp/hbr-up.txt -w "%{http_code}" -X POST "$URL/hofbraeu/downloads/pressebild-2026-freigestellt.png" \
  -H "Authorization: Bearer $KEY" -H "apikey: $KEY" -H "Content-Type: image/png" -H "x-upsert: true" \
  --data-binary @"$SRC")
echo "Upload: HTTP $CODE"; cat /tmp/hbr-up.txt; echo
[ "$CODE" = "200" ] || { echo "ABBRUCH: Upload fehlgeschlagen – nichts gepusht."; exit 1; }
L=$(curl -s "$URL/public/hofbraeu/downloads/pressebild-2026-freigestellt.png" | shasum | cut -c1-40)
O=$(shasum "$SRC" | cut -c1-40)
[ "$L" = "$O" ] && echo "Bild online geprüft: identisch" || { echo "ABBRUCH: Bild online nicht identisch – nichts gepusht."; exit 1; }

cd "$REPO" || { echo "Ordner fehlt"; exit 1; }
[ "$(git branch --show-current)" = "main" ] || { echo "ABBRUCH: nicht auf Branch main."; exit 1; }
git fetch origin || { echo "ABBRUCH: GitHub nicht erreichbar"; exit 1; }
[ "$(git rev-parse origin/main)" = "$EXPECT" ] || { echo "ABBRUCH: Auf GitHub gibt es neuere Änderungen. Nichts gepusht. Bitte Claude Bescheid geben."; exit 1; }
git add "src/app/[locale]/downloads/page.tsx" "src/app/[locale]/veranstalter/technik/page.tsx"
git commit -m "Pressefotos: Pressebild 2026 ersetzt Pressebild 2024, JPG 2400x800 entfernt" \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" \
  -m "Claude-Session: https://claude.ai/code/session_019NqrouAwnmfS1AdwYmjYHr" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
