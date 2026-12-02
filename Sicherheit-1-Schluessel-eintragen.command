#!/bin/bash
# =====================================================================
#  Sicherheitsumbau CRM, Stufe 1 — neue geheime Schlüssel lokal eintragen
#  (vorbereitet von Claude am 24.11.2026)
#
#  Fragt jeden neuen Schlüssel einzeln ab (Eingabe unsichtbar) und trägt
#  ihn in die passenden lokalen Dateien ein. Vorher werden alle Dateien
#  gesichert. Enter ohne Eingabe = diesen Schlüssel überspringen.
#  Die Schlüssel stehen nachher NUR in diesen Dateien, nicht im Terminal.
# =====================================================================
set -u
cd "$(dirname "$0")" || exit 1
XM="$PWD"; PROJ="$(dirname "$XM")"
SICH="$XM/_DB-Sicherung/vor-stufe-1/dateien-vor-schluesseltausch"
mkdir -p "$SICH"

echo "Sicherheitsumbau CRM — neue Schlüssel eintragen"
echo "Kopiere jeden Schlüssel im Supabase-Dashboard (Project Settings → API Keys → Secret keys) und füge ihn hier ein."
echo

frage() { # $1 = Name im Dashboard, $2 = Variable
  local wert
  while true; do
    read -rsp "Schlüssel \"$1\" einfügen (Enter = überspringen): " wert; echo
    if [ -z "$wert" ]; then echo "  → übersprungen"; break; fi
    wert="$(printf '%s' "$wert" | tr -d '[:space:]')"
    if [[ "$wert" == sb_secret_* ]]; then echo "  ✓ angenommen"; break; fi
    echo "  ✗ Das ist kein geheimer Schlüssel (muss mit sb_secret_ beginnen). Bitte nochmal."
  done
  export "$2"="$wert"
}
frage "lokale_skripte"    K_LOKAL
frage "business_hub"      K_HUB
frage "mcp_server"        K_MCP
frage "website_hofbraeu"  K_HBR
frage "website_xmedia24"  K_XM24
frage "n8n_workflows"     K_N8N
frage "crm_speicher"      K_SPEICHER
echo

for f in "$XM/API-KEYS.md" "$PROJ/business_hub_Dirk_STARTER/scripts/crm_keys.env" \
         "$XM/mcp-crm-server/.env" "$XM/website-hofbraeu-regiment/.env.local"; do
  [ -f "$f" ] && cp -p "$f" "$SICH/$(echo "${f#$PROJ/}" | tr '/' '_').$(date +%Y%m%d-%H%M%S)"
done
echo "Sicherungskopien liegen in: _DB-Sicherung/vor-stufe-1/dateien-vor-schluesseltausch/"

XM="$XM" PROJ="$PROJ" python3 - <<'PY'
import os, re
XM, PROJ = os.environ['XM'], os.environ['PROJ']
k = lambda n: os.environ.get(n, '')
ergebnis = []
keys_md = os.path.join(XM, 'API-KEYS.md')
md = open(keys_md, encoding='utf-8').read()
m = re.search(r'(Service Role Key:\*\*\s*`)([^`]+)(`)', md)
alt = m.group(2) if m else ''
# alten Generalschlüssel für den Test von außen (Stufe 4) aufbewahren
alt_datei = os.path.join(XM, '_DB-Sicherung', 'vor-stufe-1', 'alter-generalschluessel.txt')
if alt.startswith('eyJ') and not os.path.exists(alt_datei):
    open(alt_datei, 'w').write(alt + '\n'); os.chmod(alt_datei, 0o600)
    ergebnis.append('alter Generalschlüssel für den Test aufbewahrt (_DB-Sicherung/vor-stufe-1/)')

def env_setzen(pfad, var, wert, label):
    if not wert: ergebnis.append(f'– {label}: übersprungen'); return
    if not os.path.exists(pfad): ergebnis.append(f'✗ {label}: Datei fehlt ({pfad})'); return
    s = open(pfad, encoding='utf-8').read()
    neu, n = re.subn(rf'^{var}=.*$', f'{var}={wert}', s, flags=re.M)
    if n == 0: ergebnis.append(f'✗ {label}: {var} nicht gefunden'); return
    open(pfad, 'w', encoding='utf-8').write(neu); ergebnis.append(f'✓ {label}')

# API-KEYS.md
if k('K_LOKAL') and m:
    md = md[:m.start(2)] + k('K_LOKAL') + md[m.end(2):]; ergebnis.append('✓ API-KEYS.md: Service Role Key (lokale Skripte)')
def abschnitt_setzen(md, titel, wert, label):
    if not wert: return md
    i = md.find(titel)
    if i < 0: ergebnis.append(f'✗ API-KEYS.md: Abschnitt "{titel}" fehlt'); return md
    j = md.find('\n## ', i + 1); j = len(md) if j < 0 else j
    teil, n = re.subn(r'SUPABASE_SERVICE_ROLE_KEY=\S+', 'SUPABASE_SERVICE_ROLE_KEY=' + wert, md[i:j], count=1)
    ergebnis.append(f'✓ API-KEYS.md: {label}' if n else f'✗ API-KEYS.md: {label} nicht gefunden')
    return md[:i] + teil + md[j:]
md = abschnitt_setzen(md, '## Hofbräu-Regiment Website', k('K_HBR'), 'Hofbräu-Website')
md = abschnitt_setzen(md, '## xmedia24.com Website', k('K_XM24'), 'xmedia24-Website')
if '24.11.2026: neue geheime Schlüssel' not in md:
    md = md.replace('## Supabase (Primary Database + Storage)', '## Supabase (Primary Database + Storage)\n\n> 24.11.2026: neue geheime Schlüssel (sb_secret_…) je System. Der alte Generalschlüssel (eyJ…, service_role) gilt als verbrannt.', 1)
open(keys_md, 'w', encoding='utf-8').write(md)
rest = md.count(alt) if alt else 0
if rest: ergebnis.append(f'Hinweis: alter Generalschlüssel steht noch {rest}x in API-KEYS.md')

env_setzen(os.path.join(PROJ, 'business_hub_Dirk_STARTER/scripts/crm_keys.env'), 'SUPABASE_SERVICE_ROLE_KEY', k('K_HUB'), 'Business Hub (crm_keys.env)')
env_setzen(os.path.join(XM, 'mcp-crm-server/.env'), 'SUPABASE_SERVICE_ROLE_KEY', k('K_MCP'), 'MCP-Server (.env)')
env_setzen(os.path.join(XM, 'website-hofbraeu-regiment/.env.local'), 'SUPABASE_SERVICE_ROLE_KEY', k('K_HBR'), 'Hofbräu-Website lokal (.env.local)')

if k('K_N8N'):
    p = os.path.join(XM, '_n8n-Sicherung', '.n8n-neuer-schluessel'); open(p, 'w').write(k('K_N8N') + '\n'); os.chmod(p, 0o600)
    ergebnis.append('✓ n8n-Schlüssel bereitgelegt (für Skript Sicherheit-2)')
if k('K_SPEICHER'):
    p = os.path.join(XM, 'crm', 'sb-schluessel.php'); open(p, 'w').write("<?php return '" + k('K_SPEICHER') + "';\n"); os.chmod(p, 0o600)
    ergebnis.append('✓ crm/sb-schluessel.php angelegt (für die Datei-Weiterleitung)')
print('\n'.join(ergebnis))
PY
unset K_LOKAL K_HUB K_MCP K_HBR K_XM24 K_N8N K_SPEICHER
echo
echo "Fertig. Bitte Claude-Desktop-App einmal komplett beenden und neu starten (lädt den MCP-Server mit neuem Schlüssel)."
echo "Dann Claude schreiben: \"Schlüssel eingetragen\"."
read -rp "Enter zum Schließen…" _
