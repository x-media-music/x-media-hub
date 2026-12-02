#!/bin/bash
# partybands24: Firmenfeier-Seite ausgebaut (SEO-Maßnahme #8, 24.11.2026, freigegeben von Dirk):
# 4 Bands live aus dem CRM, Preisrahmen wie /preise/, FAQ für Firmen mit FAQPage-Daten, Ablauf unverbindlicher.
# Nur diese eine Datei. Formulare, API, Datenbank und n8n sind NICHT geändert.
# Hostinger baut nach dem Push automatisch neu. Andere Websites in der Zeit nicht deployen (Prozess-Limit).
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-partybands24"
LOG="$REPO/_firmenfeier.log"
EXPECT=6301cc2b3fa068622cf8a7d8e26c6d93df4da305
{
echo "=== FIRMENFEIER $(date) ==="
cd "$REPO" || { echo "Ordner fehlt"; exit 1; }
[ "$(git branch --show-current)" = "main" ] || { echo "ABBRUCH: nicht auf Branch main."; exit 1; }
git fetch origin || { echo "ABBRUCH: GitHub nicht erreichbar"; exit 1; }
[ "$(git rev-parse origin/main)" = "$EXPECT" ] || { echo "ABBRUCH: Auf GitHub gibt es neuere Änderungen. Nichts gepusht."; exit 1; }
git add src/app/firmenfeier/page.tsx
git commit -m "seo: Firmenfeier-Seite mit Bands aus dem CRM, Preisrahmen und FAQ" \
  -m "4 Bands (erste 4 aus AUSWAHL, live aus CRM), Firmenfeier-Hinweis in eigenen Worten, Preise wie /preise/, 6 FAQ mit FAQPage-JSON-LD, Beispiel-Ablauf ohne feste Set-Laenge." \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
for i in 1 2 3; do git push origin main && { echo "GitHub aktualisiert: $(git log --oneline -1)"; OK=1; break; }; echo "Push-Versuch $i fehlgeschlagen, neuer Versuch in 20 s ..."; sleep 20; done
[ "$OK" = "1" ] || { echo "FEHLER beim Push – Commit liegt lokal, bitte Bescheid geben"; exit 1; }
echo "ERGEBNIS=OK"
echo "Hostinger baut jetzt neu (einige Minuten). Danach partybands24.de/firmenfeier/ aufrufen."
echo "Bei Fehler 503: hPanel -> Ressourcennutzung -> Laufende Prozesse stoppen."
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
