#!/bin/bash
# VIPS-Website: Startseite mit Abschnitt "Die Partyband aus Stuttgart" + FAQ (FAQPage-Daten),
# interne Links von Veranstalter-Seite und Footer, Referenzen neu mit echten VIPS-Auftritten
# (vorher Hofbräu-Liste), Referenzen wieder in Menü und Sitemap (SEO-Maßnahme #7, 24.11.2026, freigegeben von Dirk).
# Formulare, API, Datenbank und n8n sind NICHT geändert. Titel der Startseite bleibt unverändert.
# Hostinger baut nach dem Push automatisch neu. Andere Websites in der Zeit nicht deployen (Prozess-Limit).
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-vips-partyband"
LOG="$REPO/_partyband-stuttgart.log"
EXPECT=2937362cc1375c8aebe9d39c3809a44202fa9061
{
echo "=== PARTYBAND STUTTGART $(date) ==="
cd "$REPO" || { echo "Ordner fehlt"; exit 1; }
[ "$(git branch --show-current)" = "main" ] || { echo "ABBRUCH: nicht auf Branch main."; exit 1; }
git fetch origin || { echo "ABBRUCH: GitHub nicht erreichbar"; exit 1; }
[ "$(git rev-parse origin/main)" = "$EXPECT" ] || { echo "ABBRUCH: Auf GitHub gibt es neuere Änderungen. Nichts gepusht."; exit 1; }
git add messages/de.json messages/en.json src/components/Footer.tsx \
  'src/app/[locale]/page.tsx' 'src/app/[locale]/veranstalter/page.tsx' \
  'src/app/[locale]/referenzen/page.tsx' src/components/Navigation.tsx src/app/sitemap.ts
git commit -m "seo: Startseite mit Abschnitt 'Die Partyband aus Stuttgart' und FAQ, interne Links" \
  -m "Mehr Text zur Suchabsicht 'partyband stuttgart' (Festzelt, Volksfest, Stadtfest, Wasen/Hofbraeuzelt Beim Benz, Oktoberfest Leipzig), FAQ mit FAQPage-JSON-LD, Links von Veranstalter-Seite und Footer auf die Startseite. Referenzen neu aus CRM-Kalender (vorher Hofbraeu-Liste), indexierbar, in Menue und Sitemap." \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
echo "Hostinger baut jetzt neu (einige Minuten). Danach vips-partyband.de aufrufen."
echo "Bei Fehler 503: hPanel -> Ressourcennutzung -> Laufende Prozesse stoppen."
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
