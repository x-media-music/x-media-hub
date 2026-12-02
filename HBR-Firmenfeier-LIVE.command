#!/bin/bash
# Hofbräu-Regiment: neue Seite /firmenfeier (SEO, 24.11.2026, freigegeben von Dirk).
# Dazu: Startseiten-Titel mit "Firmenfeier-Band", Links von Startseite, Referenzen,
# Veranstalter, Menü und Footer (nur Deutsch), Sitemap-Eintrag.
# Korrektur auf der bestehenden Seite: 7 statt 8 Musiker, keine Bläser (FAQ DE/EN).
# Formulare, API, Datenbank und n8n sind NICHT geändert.
# Hostinger baut nach dem Push automatisch neu. Andere Websites in der Zeit nicht deployen (Prozess-Limit).
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-hofbraeu-regiment"
LOG="$REPO/_firmenfeier.log"
EXPECT=eb1cd3db481dc56b526b8353533ccaf99b4c00fe
{
echo "=== FIRMENFEIER $(date) ==="
cd "$REPO" || { echo "Ordner fehlt"; exit 1; }
[ "$(git branch --show-current)" = "main" ] || { echo "ABBRUCH: nicht auf Branch main."; exit 1; }
git fetch origin || { echo "ABBRUCH: GitHub nicht erreichbar"; exit 1; }
[ "$(git rev-parse origin/main)" = "$EXPECT" ] || { echo "ABBRUCH: Auf GitHub gibt es neuere Änderungen. Nichts gepusht."; exit 1; }
git add messages/de.json messages/en.json src/app/sitemap.ts src/components/Footer.tsx src/components/Navigation.tsx \
  'src/app/[locale]/page.tsx' 'src/app/[locale]/referenzen/page.tsx' 'src/app/[locale]/veranstalter/page.tsx' \
  'src/app/[locale]/firmenfeier/page.tsx' public/llms.txt
git commit -m "seo: neue Seite /firmenfeier (Band fuer Firmenfeier & Firmenjubilaeum)" \
  -m "Zielseite fuer Firmenfeier-Suchen mit Firmenreferenzen, Anlaessen, Ablauf und FAQ. Vorerst nur Deutsch (/en/firmenfeier = 404, kein hreflang en). Startseiten-Titel ergaenzt, interne Links, Sitemap. FAQ und llms.txt korrigiert: 7 Musiker, keine Blaeser." \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
echo "Hostinger baut jetzt neu (einige Minuten). Danach hofbraeu-regiment.de und /firmenfeier aufrufen."
echo "Bei Fehler 503: hPanel -> Ressourcennutzung -> Laufende Prozesse stoppen."
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
