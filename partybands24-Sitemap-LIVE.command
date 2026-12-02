#!/bin/bash
# partybands24: Sitemap-Adressen mit Schrägstrich ausgeben (SEO-Maßnahme #4, 24.11.2026).
# Vorher leiteten 23 von 24 Adressen per 308 weiter. Nur src/app/sitemap.ts ist geändert.
# Hostinger baut nach dem Push automatisch neu. Andere Websites in der Zeit nicht deployen (Prozess-Limit).
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-partybands24"
LOG="$REPO/_seo-live.log"
EXPECT=8ec747e3782c2e4917cb4f5c7f001db20dda51fd
{
echo "=== SITEMAP $(date) ==="
cd "$REPO" || { echo "Ordner fehlt"; exit 1; }
[ "$(git branch --show-current)" = "main" ] || { echo "ABBRUCH: nicht auf Branch main."; exit 1; }
git fetch origin || { echo "ABBRUCH: GitHub nicht erreichbar"; exit 1; }
[ "$(git rev-parse origin/main)" = "$EXPECT" ] || { echo "ABBRUCH: Auf GitHub gibt es neuere Änderungen. Nichts gepusht."; exit 1; }
git add src/app/sitemap.ts
git commit -m "seo: Sitemap gibt Adressen mit Schraegstrich aus (trailingSlash), keine 308-Weiterleitungen mehr" \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
