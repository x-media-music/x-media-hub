#!/bin/bash
# VIPS-Website: eigene Canonical je Seite und Sprache (SEO-Maßnahme #1, 24.11.2026).
# Vorher zeigten alle Unterseiten per Canonical auf die Startseite.
# Zusätzlich: Admin-Bereich auf noindex. Formulare und API sind NICHT geändert.
# Hostinger baut nach dem Push automatisch neu. Andere Websites in der Zeit nicht deployen (Prozess-Limit).
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-vips-partyband"
LOG="$REPO/_technik-show.log"
EXPECT=bd90747585425c1ed32ecacfdd61a0ccffc3bd17
{
echo "=== CANONICAL $(date) ==="
cd "$REPO" || { echo "Ordner fehlt"; exit 1; }
[ "$(git branch --show-current)" = "main" ] || { echo "ABBRUCH: nicht auf Branch main."; exit 1; }
git fetch origin || { echo "ABBRUCH: GitHub nicht erreichbar"; exit 1; }
[ "$(git rev-parse origin/main)" = "$EXPECT" ] || { echo "ABBRUCH: Auf GitHub gibt es neuere Änderungen. Nichts gepusht."; exit 1; }
git add src/lib/seo.ts 'src/app/[locale]'
git commit -m "seo: eigene Canonical und hreflang je Seite und Sprache, Admin noindex" \
  -m "Bisher setzte das Layout canonical '/' fuer alle Seiten, Google hielt die Unterseiten fuer Duplikate der Startseite (u. a. /veranstalter/anfrage nicht indexiert)." \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
