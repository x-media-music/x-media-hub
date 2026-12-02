#!/bin/bash
# Sichert den Admin-Bereich von xmedia24.com ab (28.10.2026):
#  - Bewerbungsliste nur noch mit Login
#  - Admin-Zugangsdaten raus aus dem Code (kommen aus Hostinger-Umgebungsvariablen)
#  - Formular speichert ohne Leserecht (Vorbereitung Datenbank-Schritt 2)
# Weg: Mac -> GitHub (main) -> Hostinger.
# VORHER: die 3 Umgebungsvariablen in hPanel eintragen (siehe API-KEYS.md, Abschnitt xmedia24.com).
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-xmedia24"
LOG="$REPO/_admin-absicherung-push.log"
EXPECT=39609de6052283fdd17602405e08cb2707cc4319   # aktueller Live-Stand (Favicon)
FILES="next.config.ts src/app/api/bewerbung/route.ts src/app/api/admin/bewerbungen/route.ts src/app/api/admin/anfragen/route.ts src/app/api/admin/bands/route.ts src/app/api/admin/login/route.ts"
{
echo "=== $(date) ==="
cd "$REPO" || { echo "Ordner fehlt"; exit 1; }
[ "$(git branch --show-current)" = "main" ] || { echo "ABBRUCH: nicht auf Branch main."; exit 1; }
# Liegengebliebene Git-Sperren (älter als 10 Min.) wegräumen und protokollieren
for L in $(find .git -name "*.lock" -mmin +10 2>/dev/null); do echo "Alte Sperre entfernt: $L"; rm -f "$L"; done
git fetch origin || { echo "ABBRUCH: GitHub nicht erreichbar"; exit 1; }
REMOTE=$(git rev-parse origin/main)
echo "GitHub main: $REMOTE"
if [ "$REMOTE" != "$EXPECT" ]; then
  echo "ABBRUCH: Auf GitHub gibt es neuere Änderungen. Nichts wurde verändert. Bitte Claude Bescheid geben."
  exit 1
fi
echo "--- Geänderte Dateien:"; git status --short
# Geheimnis-Bremse: in den neuen Zeilen darf kein Passwort/Schlüssel stehen
if git diff -- $FILES | grep '^+' | grep -qiE "xmedia2026admin|admin-secret-2026|sb_secret_|service_role\"|ADMIN_PASSWORD *[:=] *'"; then
  echo "ABBRUCH: In den Änderungen steht ein Zugangswert. Nichts hochgeladen."; exit 1
fi
git add $FILES
git commit -m "Admin-Absicherung: Bewerbungsliste nur mit Login, Admin-Zugang aus dem Code entfernt" \
  -m "GET /api/admin/bewerbungen prüft jetzt den Login; Ersatz-Token entfernt; ADMIN_PASSWORD/ADMIN_SECRET_TOKEN nur noch aus Hostinger-Env; anfragen/bands/login lehnen ab, wenn die Env-Variablen fehlen; Admin-Route nutzt serverseitig SUPABASE_SERVICE_ROLE_KEY (Fallback anon); Formular-Insert mit return=minimal." \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" \
  -m "Claude-Session: https://claude.ai/code/session_019NqrosAhMQkZbZwq59aa4G" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
echo
echo "NÄCHSTER SCHRITT: hPanel -> Websites -> xmedia24.com -> Einsätze prüfen. Falls kein neuer Eintrag: 'Erneut bereitstellen' (ca. 2 Min.)"
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
