#!/bin/bash
# =====================================================================
#  Sicherheitsumbau CRM, Stufe 2 — Websites auf den neuen öffentlichen Schlüssel
#  (vorbereitet von Claude am 24.11.2026)
#
#  Für xmedia24.com, partybands24.de und oktoberfestbands24.de:
#   1. prüft, dass im Ordner nichts Ungesichertes liegt (sonst Abbruch für diese Seite)
#   2. holt den neuesten Stand von GitHub
#   3. ersetzt NUR in den benannten Dateien den alten öffentlichen Schlüssel
#      durch den neuen (sb_publishable_…, ist öffentlich und darf im Code stehen)
#   4. fragt dich, dann Commit + Push → Hostinger baut die Seite neu
#  Zwischen zwei Seiten wartet das Skript 4 Minuten, damit das Hosting-Paket
#  nicht wieder an seine Prozess-Grenze kommt.
# =====================================================================
set -u
XM="$(cd "$(dirname "$0")" && pwd)"
NEU="sb_publishable_2zvfRFGUHRyH2LPawVOjUw_ivBviY-B"
ALT="$(python3 -c "import re;print(re.search(r'Anon Key:\*\*\s*\`([^\`]+)\`',open('$XM/API-KEYS.md').read()).group(1))")"
[[ "$ALT" == eyJ* ]] || { echo "Alter öffentlicher Schlüssel nicht gefunden."; read -rp "Enter…" _; exit 1; }

seite() { # $1=Ordner  $2..=Dateien
  local ORD="$XM/$1"; shift
  echo; echo "=== $(basename "$ORD") ==="
  cd "$ORD" || { echo "  ✗ Ordner fehlt"; return; }
  find .git -maxdepth 1 -name "*.lock" -mmin +5 -exec mv {} {}.alt-$(date +%s) \; 2>/dev/null
  [ "$(git rev-parse --abbrev-ref HEAD)" = "main" ] || { echo "  ✗ nicht auf main — übersprungen"; return; }
  if [ -n "$(git status --porcelain --untracked-files=no)" ]; then
    echo "  ✗ Es gibt ungesicherte Änderungen — übersprungen:"; git status --short --untracked-files=no | head; return
  fi
  git pull --ff-only -q || { echo "  ✗ git pull fehlgeschlagen — übersprungen"; return; }
  local GEAENDERT=0
  for F in "$@"; do
    [ -f "$F" ] || { echo "  – $F fehlt"; continue; }
    N=$(grep -cF "$ALT" "$F")
    if [ "$N" -gt 0 ]; then
      ALT="$ALT" NEU="$NEU" python3 -c "import os,sys;p=sys.argv[1];s=open(p,encoding='utf-8').read();open(p,'w',encoding='utf-8').write(s.replace(os.environ['ALT'],os.environ['NEU']))" "$F"
      echo "  ✓ $F ($N Stelle/n)"; GEAENDERT=1
    else echo "  – $F: schon umgestellt"; fi
  done
  [ "$GEAENDERT" = 1 ] || { echo "  nichts zu tun"; return; }
  git --no-pager diff --stat
  read -rp "  Commit + Push für $(basename "$ORD")? (j/n) " A
  if [ "$A" != "j" ]; then git checkout -- "$@"; echo "  → zurückgenommen"; return; fi
  git add -- "$@" && git commit -qm "Sicherheitsumbau 24.11.2026: neuer Supabase Publishable Key statt altem anon-Key" && git push -q \
    && echo "  ✓ gepusht — Hostinger baut die Seite jetzt neu" && echo "warte" > /tmp/xm-warte
}

rm -f /tmp/xm-warte
seite website-xmedia24 public/auswahl.html src/app/api/bewerbung/route.ts src/app/api/admin/bewerbungen/route.ts
for S in "website-partybands24" "website-oktoberfestbands24"; do
  if [ -f /tmp/xm-warte ]; then echo; echo "  … warte 4 Minuten, bis die vorige Seite fertig gebaut ist"; sleep 240; rm -f /tmp/xm-warte; fi
  seite "$S" next.config.ts
done
echo; echo "Fertig. Claude schreiben: \"Websites gepusht\"."
read -rp "Enter zum Schließen…" _
