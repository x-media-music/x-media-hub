#!/bin/bash
# Beispiel-Pakete auf /preise – partybands24.de und oktoberfestbands24.de – LIVE.
# BASIC ab 2.000 €, PREMIUM 3.500–5.000 € (Klassiker für kleinere Firmenfeiern & Volksfeste),
# TOP-LIVEBAND 5.000–10.000 € (6–9 Musiker, PA-Anlage bis 3.000 Personen).
# partybands24 zusätzlich: Startbild wieder das bisherige statische Bild (src/app/page.tsx).
set -u
X="$HOME/Documents/Claude/Projects/x-media"
LOG="$X/_beispielpakete-live.log"
exec > >(tee "$LOG") 2>&1
echo "=== Beispiel-Pakete LIVE – $(date) ==="
push () {
  local repo="$1" datei="$2" start="${3:-}"
  echo ""; echo "--- $repo ---"
  cd "$X/$repo" || { echo "FEHLER: $repo fehlt"; return 1; }
  [ "$(git rev-parse --abbrev-ref HEAD)" = "main" ] || { echo "ABBRUCH: nicht auf main"; return 1; }
  [ -z "$(git status --porcelain --untracked-files=no)" ] || { echo "ABBRUCH: ungesicherte Änderungen"; git status --short; return 1; }
  git pull --ff-only || { echo "FEHLER: pull"; return 1; }
  cp "$X/Claude outputs/$datei" src/app/preise/page.tsx
  [ -n "$start" ] && cp "$X/Claude outputs/$start" src/app/page.tsx
  git add src/app/preise/page.tsx src/app/page.tsx && git commit -m "Preise: Beispiel-Pakete angepasst (Basic ab 2.000 €, TOP-Liveband 5.000–10.000 € bis 3.000 Personen)

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_019Nqrovii2TGPzE4GDfUwcN" && git push && echo "OK: $repo gepusht ($(git log --oneline -1))"
}
push website-partybands24 pb24-preise-page.tsx pb24-start-page.tsx
push website-oktoberfestbands24 ok24-preise-page.tsx
echo ""; echo "=== Fertig – Hostinger baut beide Seiten neu (ca. 2–3 Min.) ==="
read -r -p "Enter zum Schließen"
