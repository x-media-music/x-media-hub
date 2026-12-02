#!/bin/bash
# Nur erneuter Push von Paket 1 (Commit d2ad7d2), nachdem GitHub beim ersten Versuch
# "Internal Server Error" gemeldet hat. Committet nichts Neues.
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-vips-partyband"
LOG="$REPO/_partyband-stuttgart.log"
PARENT=2937362cc1375c8aebe9d39c3809a44202fa9061
{
echo "=== PUSH NOCHMAL $(date) ==="
cd "$REPO" || { echo "Ordner fehlt"; exit 1; }
[ "$(git branch --show-current)" = "main" ] || { echo "ABBRUCH: nicht auf Branch main."; exit 1; }
git fetch origin || { echo "ABBRUCH: GitHub nicht erreichbar"; exit 1; }
if [ "$(git rev-parse origin/main)" = "$(git rev-parse HEAD)" ]; then echo "Schon auf GitHub, nichts zu tun."; echo "ERGEBNIS=OK"; exit 0; fi
[ "$(git rev-parse origin/main)" = "$PARENT" ] || { echo "ABBRUCH: Auf GitHub gibt es andere neue Änderungen. Nichts gepusht."; exit 1; }
[ "$(git rev-parse HEAD^)" = "$PARENT" ] && [[ "$(git log -1 --format=%s)" == "seo: Startseite mit Abschnitt"* ]] || { echo "ABBRUCH: lokaler Stand ist nicht der erwartete Commit."; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push – bitte in ein paar Minuten nochmal starten"; exit 1; }
echo "ERGEBNIS=OK"
echo "Hostinger baut jetzt neu (einige Minuten). Danach vips-partyband.de und /referenzen aufrufen."
echo "Bei Fehler 503: hPanel -> Ressourcennutzung -> Laufende Prozesse stoppen."
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
