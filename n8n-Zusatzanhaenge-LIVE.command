#!/bin/bash
# =====================================================================
#  n8n „Send Angebot Email“ um Zusatz-Anhänge erweitern
#  (Veranstalter-Airbag-Handout, später AGB) – vorbereitet von Claude am 03.12.2026
#
#  Was passiert:
#    1. Der Workflow wird in n8n gesucht (Webhook „send-angebot-email“).
#    2. Komplette Sicherung als JSON nach _n8n-Sicherung/2026-12-03-vor-zusatzanhaenge/
#    3. Prüfung: Ist der Code noch genau so, wie Claude ihn erwartet?
#       Wenn nicht → ABBRUCH, es wird nichts geändert.
#    4. Frage an dich (j/n), dann werden 3 Code-Bausteine ersetzt:
#       Build Email, Build Simple Email, Format Response
#    5. Prüfung, dass der Workflow danach wieder aktiv ist.
#
#  Ohne Zusatz-Anhänge verschickt der Workflow genau wie vorher.
#  Rückweg: diese Datei mit RUECKWEG=1 starten oder Sicherung in n8n importieren.
# =====================================================================
set -u
cd "${XM_DIR:-$(dirname "$0")}" || exit 1
XM="$PWD" RUECKWEG="${RUECKWEG:-0}" python3 - <<'PY'
import os, re, json, sys, urllib.request
def frage(t):
    print(t, end='', flush=True)
    with open('/dev/tty') as tty: return tty.readline()
XM = os.environ['XM']; RUECKWEG = os.environ['RUECKWEG'] == '1'
md = open(os.path.join(XM, 'API-KEYS.md'), encoding='utf-8').read()
sec = md[md.index('n8n VPS API-Key'):][:700]
api = [x for x in re.findall(r'`([^`]+)`', sec) if x.startswith('eyJ')][0]
B = 'https://n8n.srv1596684.hstgr.cloud/api/v1'
def call(meth, u, data=None):
    r = urllib.request.Request(B + u, method=meth, headers={'X-N8N-API-KEY': api, 'Content-Type': 'application/json'},
                               data=json.dumps(data).encode() if data is not None else None)
    return json.load(urllib.request.urlopen(r, timeout=60))
ERLAUBT = {'executionOrder','saveDataErrorExecution','saveDataSuccessExecution','saveManualExecutions','saveExecutionProgress','executionTimeout','errorWorkflow','timezone','callerPolicy'}
def body_von(w, nodes):
    return {'name': w['name'], 'nodes': nodes, 'connections': w['connections'],
            'settings': {k: v for k, v in (w.get('settings') or {}).items() if k in ERLAUBT}}
SICH = os.path.join(XM, '_n8n-Sicherung/2026-12-03-vor-zusatzanhaenge'); os.makedirs(SICH, exist_ok=True)
AEND = os.path.join(XM, 'n8n-workflows/aenderungen/2026-12-03-zusatzanhaenge')
ALT = json.load(open(os.path.join(AEND, 'ALT-erwarteter-code.json'), encoding='utf-8'))
NEU = json.load(open(os.path.join(AEND, 'NEU-code.json'), encoding='utf-8'))

def aktivieren(w):
    jetzt = call('GET', f"/workflows/{w['id']}")
    if w.get('active') and not jetzt.get('active'):
        call('POST', f"/workflows/{w['id']}/activate"); jetzt = call('GET', f"/workflows/{w['id']}")
    return jetzt

if RUECKWEG:
    f = os.path.join(SICH, 'send-angebot-email.json')
    if not os.path.exists(f): print('Keine Sicherung gefunden:', f); sys.exit(1)
    w = json.load(open(f, encoding='utf-8'))
    if frage(f"Rückweg: \"{w['name']}\" auf den Stand vor der Änderung zurücksetzen? (j/n) ").strip().lower() != 'j': sys.exit(0)
    call('PUT', f"/workflows/{w['id']}", body_von(w, w['nodes']))
    print('  ✓ zurückgesetzt –', 'aktiv' if aktivieren(w).get('active') else 'INAKTIV (bitte in n8n prüfen)')
    sys.exit(0)

wfs, cur = [], None
while True:
    r = call('GET', '/workflows?limit=100' + (f'&cursor={cur}' if cur else '')); wfs += r['data']; cur = r.get('nextCursor')
    if not cur: break
treffer = [w for w in wfs if any(n['type'].endswith('.webhook') and (n.get('parameters') or {}).get('path') == 'send-angebot-email' for n in w['nodes'])]
if len(treffer) != 1: print(f'ABBRUCH: {len(treffer)} Workflows mit Webhook send-angebot-email gefunden (erwartet 1).'); sys.exit(1)
w = call('GET', f"/workflows/{treffer[0]['id']}")
json.dump(w, open(os.path.join(SICH, 'send-angebot-email.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print(f"Gefunden: {w['name']} ({w['id']}) – {'aktiv' if w.get('active') else 'inaktiv'}")
print(f"Sicherung: {SICH}/send-angebot-email.json")
norm = lambda s: re.sub(r'\s+', '', s or '')
code = {n['name']: (n.get('parameters') or {}).get('jsCode') for n in w['nodes']}
abweichend = [k for k in NEU if norm(code.get(k)) != norm(ALT.get(k))]
schon_neu = all(norm(code.get(k)) == norm(NEU[k]) for k in NEU)
if schon_neu: print('Der neue Code ist bereits eingespielt. Nichts zu tun.'); sys.exit(0)
if abweichend:
    print('ABBRUCH: Diese Bausteine weichen vom erwarteten Stand ab:', ', '.join(abweichend))
    print('Es wurde NICHTS geändert. Bitte Claude Bescheid geben („n8n weicht ab“).'); sys.exit(1)
if frage('Code ist wie erwartet. Jetzt die 3 Bausteine ersetzen? (j/n) ').strip().lower() != 'j': print('Abgebrochen, nichts geändert.'); sys.exit(0)
nodes = json.loads(json.dumps(w['nodes']))
for n in nodes:
    if n['name'] in NEU: n['parameters']['jsCode'] = NEU[n['name']]
try:
    call('PUT', f"/workflows/{w['id']}", body_von(w, nodes))
    jetzt = aktivieren(w)
    ok = all(norm({n['name']: (n.get('parameters') or {}).get('jsCode') for n in jetzt['nodes']}.get(k)) == norm(NEU[k]) for k in NEU)
    json.dump(jetzt, open(os.path.join(SICH, 'send-angebot-email.NACH-aenderung.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    print(f"  ✓ eingespielt: {'ja' if ok else 'NEIN – bitte Claude Bescheid geben'} · Workflow {'aktiv' if jetzt.get('active') else 'INAKTIV!'}")
except Exception as e:
    print(f"  ✗ FEHLER: {e}\n  Sicherung liegt in {SICH} – Rückweg: RUECKWEG=1")
print('\nFertig. Claude schreiben: "n8n eingespielt".')
PY
read -rp "Enter zum Schließen…" _
