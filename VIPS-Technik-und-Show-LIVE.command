#!/bin/bash
# VIPS-Website: Technik-Seite auf VIPS-Logos/-Fotos umstellen (bleibt vorerst ausgeblendet)
# und die Seite /veranstalter/show (gibt es nicht) löschen.
# Weg: Mac -> GitHub (main) -> Hostinger.
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-vips-partyband"
LOG="$REPO/_technik-show.log"
EXPECT=1be3a182944bed4151cabb4709fa95f7dd5e53c9
{
echo "=== $(date) ==="
cd "$REPO" || { echo "Ordner fehlt"; exit 1; }
[ "$(git branch --show-current)" = "main" ] || { echo "ABBRUCH: nicht auf Branch main."; exit 1; }
git fetch origin || { echo "ABBRUCH: GitHub nicht erreichbar"; exit 1; }
[ "$(git rev-parse origin/main)" = "$EXPECT" ] || { echo "ABBRUCH: Auf GitHub gibt es neuere Änderungen. Nichts gepusht. Bitte Claude Bescheid geben."; exit 1; }
git rm -r -q "src/app/[locale]/veranstalter/show" || { echo "ABBRUCH: Show-Seite konnte nicht entfernt werden"; exit 1; }
git add "src/app/[locale]/veranstalter/technik/page.tsx" src/components/Navigation.tsx src/app/sitemap.ts messages/de.json messages/en.json
git commit -m "Technik-Seite: VIPS-Logos und -Pressefotos statt Regiment-Dateien; Seite /veranstalter/show entfernt" \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" \
  -m "Claude-Session: https://claude.ai/code/session_019NqrouAwnmfS1AdwYmjYHr" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
