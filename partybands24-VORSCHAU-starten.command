#!/bin/bash
# partybands24.de – Test-Version (Zweig redesign-hell) auf diesem Mac ansehen.
# Ändert nichts an der Live-Seite und nichts am normalen Projektordner:
# Die Vorschau läuft in einer eigenen Kopie: x-media/website-partybands24-vorschau
# Beenden: dieses Terminal-Fenster schließen.

set -u
X="$HOME/Documents/Claude/Projects/x-media"
QUELLE="$X/website-partybands24"
VORSCHAU="$X/website-partybands24-vorschau"
PORT=3456

echo "=== partybands24 – Vorschau wird vorbereitet ==="

command -v npm >/dev/null || { echo "FEHLER: Node.js/npm ist auf diesem Mac nicht installiert – bitte Claude Bescheid geben."; read -r -p "Enter"; exit 1; }

if [ -d "$VORSCHAU/.git" ]; then
  echo "Vorschau-Ordner vorhanden – hole den neuesten Test-Stand …"
  cd "$VORSCHAU" && git fetch origin redesign-hell && git checkout -q redesign-hell && git reset -q --hard origin/redesign-hell
else
  echo "Lege Vorschau-Kopie an (einmalig) …"
  git clone -q --branch redesign-hell "$(git -C "$QUELLE" remote get-url origin)" "$VORSCHAU" || { echo "FEHLER beim Kopieren"; read -r -p "Enter"; exit 1; }
  cd "$VORSCHAU"
fi
echo "Stand: $(git log --oneline -1)"

echo "Installiere Bausteine (beim ersten Mal 1–2 Minuten) …"
npm install --no-audit --no-fund --loglevel=error || { echo "FEHLER bei npm install"; read -r -p "Enter"; exit 1; }

echo "Baue die Seite …"
npm run build >/tmp/pb24-vorschau-build.log 2>&1 || { echo "FEHLER beim Bauen – Details: /tmp/pb24-vorschau-build.log"; tail -20 /tmp/pb24-vorschau-build.log; read -r -p "Enter"; exit 1; }

echo ""
echo ">>> Vorschau läuft: http://localhost:$PORT"
echo ">>> Zum Beenden einfach dieses Fenster schließen."
echo ""
( sleep 4; open "http://localhost:$PORT" ) &
npx next start -p "$PORT"
