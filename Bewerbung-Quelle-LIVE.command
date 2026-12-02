#!/bin/bash
# Bewerbungen: Herkunft („Quelle“) speichern und im Admin anzeigen – LIVE.
# Die Datenbank-Spalte `bewerbungen.quelle` existiert bereits (angelegt 23.11.2026).
#  - xmedia24.com:           Formular schreibt quelle='xmedia24.com', Admin zeigt Quelle + Filter
#  - oktoberfestbands24.de:  Formular schreibt quelle='oktoberfestbands24.de'
#  - partybands24.de:        Formular schreibt quelle='partybands24.de' (sonst nichts – Redesign bleibt auf dem Test-Zweig)
# Committet nur genau diese Dateien. Log: x-media/_bewerbung-quelle-push.log

set -u
X="$HOME/Documents/Claude/Projects/x-media"
LOG="$X/_bewerbung-quelle-push.log"
exec > >(tee "$LOG") 2>&1
echo "=== Bewerbung-Quelle LIVE – $(date) ==="

MSG_TRAILER="

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_019Nqrovii2TGPzE4GDfUwcN"

push_repo () {
  local repo="$1"; shift
  local msg="$1"; shift
  echo ""
  echo "--- $repo ---"
  cd "$X/$repo" || { echo "FEHLER: $repo fehlt"; return 1; }
  local branch; branch=$(git rev-parse --abbrev-ref HEAD)
  if [ "$branch" != "main" ]; then echo "ABBRUCH: $repo ist nicht auf main ($branch)"; return 1; fi
  local geaendert; geaendert=$(git diff --name-only | sort | tr '\n' ' ')
  local erwartet; erwartet=$(printf '%s\n' "$@" | sort | tr '\n' ' ')
  if [ "$geaendert" != "$erwartet" ]; then
    echo "ABBRUCH: unerwartete Änderungen in $repo"; echo "  geändert: $geaendert"; echo "  erwartet: $erwartet"; return 1
  fi
  git pull --ff-only || { echo "FEHLER: pull"; return 1; }
  git add -- "$@" && git commit -m "$msg$MSG_TRAILER" && git push && echo "OK: $repo gepusht ($(git log --oneline -1))"
}

push_repo website-xmedia24 "Bewerbungen: Quelle speichern (xmedia24.com) und im Admin anzeigen/filtern" \
  src/app/api/bewerbung/route.ts src/app/admin/bewerbungen/page.tsx
push_repo website-oktoberfestbands24 "Bewerbung speichert Quelle (oktoberfestbands24.de)" \
  src/app/fuer-bands/BewerbungForm.tsx
push_repo website-partybands24 "Bewerbung speichert Quelle (partybands24.de)" \
  src/app/fuer-bands/BewerbungForm.tsx

echo ""
echo "=== Fertig – Hostinger baut die Seiten jetzt neu (ca. 2 Min.) ==="
read -r -p "Enter zum Schließen"
