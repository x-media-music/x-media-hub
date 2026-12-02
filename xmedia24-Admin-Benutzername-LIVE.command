#!/bin/bash
# xmedia24.com Admin-Login: Benutzername-Feld (info@xmedia24.com) für den Passwortmanager (16.11.2026)
# Weg: Mac -> GitHub (main) -> Hostinger.
BASE="$HOME/Documents/Claude/Projects/x-media"
REPO="$BASE/website-xmedia24"
LOG="$REPO/_admin-benutzername-push.log"
EXPECT=d6eb10274d869845   # Live-Stand (Admin-Absicherung), Präfix
FILES="src/app/admin/login/LoginForm.tsx src/app/api/admin/login/route.ts"
{
echo "=== $(date) ==="
cd "$REPO" || { echo "Ordner fehlt"; exit 1; }
[ "$(git branch --show-current)" = "main" ] || { echo "ABBRUCH: nicht auf Branch main."; exit 1; }
for L in $(find .git -name "*.lock" -mmin +10 2>/dev/null); do echo "Alte Sperre entfernt: $L"; rm -f "$L"; done
git fetch origin || { echo "ABBRUCH: GitHub nicht erreichbar"; exit 1; }
REMOTE=$(git rev-parse origin/main)
echo "GitHub main: $REMOTE"
case "$REMOTE" in $EXPECT*) ;; *) echo "ABBRUCH: Auf GitHub gibt es neuere Änderungen. Nichts wurde verändert. Bitte Claude Bescheid geben."; exit 1;; esac
echo "--- Geänderte Dateien:"; git status --short
if git diff -- $FILES | grep '^+' | grep -qiE "sb_secret_|service_role\"|ADMIN_PASSWORD *[:=] *'|eyJ"; then
  echo "ABBRUCH: In den Änderungen steht ein Zugangswert. Nichts hochgeladen."; exit 1
fi
git add $FILES
git commit -m "Admin-Login: Benutzername-Feld (info@xmedia24.com) für Passwortmanager" \
  -m "Login-Formular mit E-Mail/Benutzername + autocomplete=username/current-password, method=post, Fehlermeldung bei Verbindungsfehler. API prüft Benutzername (ADMIN_USERNAME, Standard info@xmedia24.com, Groß-/Kleinschreibung egal) zusätzlich zum Passwort." \
  -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" \
  -m "Claude-Session: https://claude.ai/code/session_019NqrowGoLBqoJWSuT27CWi" || { echo "ABBRUCH: Commit fehlgeschlagen"; exit 1; }
git push origin main && echo "GitHub aktualisiert: $(git log --oneline -1)" || { echo "FEHLER beim Push"; exit 1; }
echo "ERGEBNIS=OK"
echo
echo "NÄCHSTER SCHRITT: Claude Bescheid geben – prüft den Hostinger-Deploy."
} 2>&1 | tee -a "$LOG"
echo; read -p "Fertig. Enter zum Schließen"
