#!/bin/bash
# „ab 3.000 €“ → „ab 2.000 €“ (kleinste Besetzung) überall auf partybands24.de und oktoberfestbands24.de – LIVE.
# partybands24 zusätzlich: versehentlich mitgesicherte macOS-Doppel-Dateien („… 2.tsx“) aus dem Repo entfernen.
# Log: x-media/_preise-ab-2000-live.log
set -u
X="$HOME/Documents/Claude/Projects/x-media"
LOG="$X/_preise-ab-2000-live.log"
exec > >(tee "$LOG") 2>&1
echo "=== Preise ab 2.000 € LIVE – $(date) ==="
push () {
  local repo="$1" paket="$2"
  echo ""; echo "--- $repo ---"
  cd "$X/$repo" || { echo "FEHLER: $repo fehlt"; return 1; }
  [ "$(git rev-parse --abbrev-ref HEAD)" = "main" ] || { echo "ABBRUCH: nicht auf main"; return 1; }
  [ -z "$(git status --porcelain --untracked-files=no)" ] || { echo "ABBRUCH: ungesicherte Änderungen"; git status --short; return 1; }
  git pull --ff-only || { echo "FEHLER: pull"; return 1; }
  tar xzf "$X/Claude outputs/$paket" -C . || { echo "FEHLER: Entpacken"; return 1; }
  DOPPELT=$(git ls-files | grep -E ' 2\.(tsx|ts)$')
  if [ -n "$DOPPELT" ]; then
    echo "Entferne Doppel-Dateien:"; echo "$DOPPELT"
    echo "$DOPPELT" | while IFS= read -r f; do git rm -q -- "$f"; done
  fi
  tar tzf "$X/Claude outputs/$paket" | grep -v "/$" | while IFS= read -r f; do git add -- "$f"; done
  git status --short --untracked-files=no && git commit -m "Preise: kleinste Besetzung ab 2.000 € (überall angeglichen)

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_019Nqrovii2TGPzE4GDfUwcN" && git push && echo "OK: $repo gepusht ($(git log --oneline -1))"
}
push website-partybands24 pb24-preis2000.tgz
push website-oktoberfestbands24 ok24-preis2000.tgz
echo ""; echo "=== Fertig – Hostinger baut beide Seiten neu (ca. 2–3 Min.) ==="
read -r -p "Enter zum Schließen"
