#!/bin/bash
# Einmal-Skript: Anfrageformular-Fix (21.09.2026) committen + pushen -> Hostinger Auto-Deploy
set -e
BASE="$HOME/Documents/Claude/Projects/x-media"
FILES=(src/lib/validation.ts "src/app/[locale]/veranstalter/anfrage/AnfrageForm.tsx" messages/de.json messages/en.json)
MSG='fix(anfrage): Formular scheitert nie mehr stumm (maxLength aus Schema, Fehleranzeigen, onInvalid-Netz, Nachricht 5000)

Rueckfall des Fehlerbilds vom 25.08.2026: fuenf Felder mit .max() ohne
Fehleranzeige und ohne maxLength liessen handleSubmit lautlos abbrechen
(Ausloeser 21.09.2026: Nachricht mit 2.420 Zeichen bei Limit 2000).

- anfrageMaxLength wird aus anfrageSchema abgeleitet -> maxLength im Formular
- error-Prop fuer nachricht, groesse_location, spielzeit, strasse, plz_ort
- handleSubmit(onSubmit, onInvalid): Sammelfehler + Scroll/Fokus aufs erste Feld
- Nachricht 2000 -> 5000 (Server-Route prueft mit demselben Schema)
- Honeypot unveraendert: kein maxLength, keine Fehleranzeige

Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01QvJA4FjqXmu1Do3HztNQMN'
for R in website-hofbraeu-regiment website-vips-partyband; do
  echo "================ $R"
  cd "$BASE/$R"
  git pull --ff-only
  git add -- "${FILES[@]}"
  git diff --cached --stat
  git commit -m "$MSG"
  git push origin main
  git log -1 --format='OK gepusht: %h %s'
done
echo; echo "FERTIG - beide Repos gepusht."
