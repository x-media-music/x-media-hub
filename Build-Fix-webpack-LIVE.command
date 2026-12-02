#!/bin/bash
# Build-Fix für partybands24.de + oktoberfestbands24.de – LIVE.
# Hostinger stürzt beim Bauen mit Turbopack ab (interner PostCSS-Absturz, kein Code-Fehler).
# Lösung: wie bei xmedia24.com mit webpack bauen ("next build --webpack").
# Committet NUR package.json. Log: x-media/_build-fix-webpack-push.log

set -u
X="$HOME/Documents/Claude/Projects/x-media"
LOG="$X/_build-fix-webpack-push.log"
exec > >(tee "$LOG") 2>&1
echo "=== Build-Fix webpack LIVE – $(date) ==="

for repo in website-partybands24 website-oktoberfestbands24; do
  echo ""
  echo "--- $repo ---"
  cd "$X/$repo" || { echo "FEHLER: $repo fehlt"; continue; }
  [ "$(git rev-parse --abbrev-ref HEAD)" = "main" ] || { echo "ABBRUCH: nicht auf main"; continue; }
  [ "$(git diff --name-only)" = "package.json" ] || { echo "ABBRUCH: unerwartete Änderungen: $(git diff --name-only | tr '\n' ' ')"; continue; }
  git pull --ff-only || { echo "FEHLER: pull"; continue; }
  git add package.json && git commit -m "Build: webpack statt Turbopack (Hostinger-Build stürzte im PostCSS-Worker ab)

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_019Nqrovii2TGPzE4GDfUwcN" && git push && echo "OK: $repo gepusht ($(git log --oneline -1))"
done

echo ""
echo "=== Fertig – jetzt in hPanel bei beiden Seiten prüfen, ob ein neuer Einsatz startet ==="
read -r -p "Enter zum Schließen"
