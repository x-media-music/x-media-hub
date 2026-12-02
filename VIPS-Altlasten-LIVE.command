#!/bin/bash
# VIPS-Website, Paket 2: echte VIPS-llms.txt statt der Hofbräu-Datei, Gründungsjahr entfernt
# (Layout-Beschreibung "seit 2005", JSON-LD foundingDate 2003) – Dirk: "seit über 20 Jahren" reicht.
# ERST NACH VIPS-Partyband-Stuttgart-LIVE.command starten. Das Skript prüft das selbst.
# Formulare, API, Datenbank und n8n sind NICHT geändert.
# Hostinger baut nach dem Push automatisch neu. Andere Websites in der Zeit nicht deployen (Prozess-Limit).
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-vips-partyband"
LOG="$REPO/_partyband-stuttgart.log"
PARENT=2937362cc1375c8aebe9d39c3809a44202fa9061
{
echo "=== ALTLASTEN $(date) ==="
cd "$REPO" || { echo "Ordner fehlt"; exit 1; }
[ "$(git branch --show-current)" = "main" ] || { echo "ABBRUCH: nicht auf Branch main."; exit 1; }
git fetch origin || { echo "ABBRUCH: GitHub nicht erreichbar"; exit 1; }
SUBJ="$(git log -1 --format=%s origin/main)"
[ "$(git rev-parse origin/main^)" = "$PARENT" ] && [[ "$SUBJ" == "seo: Startseite mit Abschnitt"* ]] \
  || { echo "ABBRUCH: Erst VIPS-Partyband-Stuttgart-LIVE.command starten (oder GitHub hat andere neue Änderungen). Nichts gepusht."; exit 1; }
git merge --ff-only origin/main >/dev/null 2>&1 || true
git add public/llms.txt 'src/app/[locale]/layout.tsx' src/components/JsonLd.tsx
git commit -m "vips: llms.txt mit echten VIPS-Daten (vorher Hofbraeu-Datei), Gruendungsjahr entfernt" \
  -m "Dirk: kein Gruendungsjahr nennen, 'seit ueber 20 Jahren' reicht. Layout-Twitter-Beschreibung ohne 'seit 2005', JSON-LD ohne foundingDate." \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
echo "Hostinger baut jetzt neu (einige Minuten). Danach vips-partyband.de/llms.txt aufrufen."
echo "Bei Fehler 503: hPanel -> Ressourcennutzung -> Laufende Prozesse stoppen."
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
