#!/bin/bash
# =====================================================================
#  Sicherheitsumbau CRM — n8n auf neue Schlüssel umstellen
#  (vorbereitet von Claude am 24.11.2026)
#
#  Für JEDEN betroffenen Workflow einzeln:
#    1. komplette Sicherung als JSON in _n8n-Sicherung/vor-schluesseltausch-2026-11-24/
#    2. Frage an dich: umstellen? (j/n)
#    3. alter Generalschlüssel → neuer n8n-Schlüssel
#       alter öffentlicher Schlüssel → neuer Publishable Key
#    4. Workflow zurückschreiben, Aktiv-Zustand prüfen
#  Rückweg: Sicherung in n8n importieren oder Skript mit RUECKWEG=1 starten.
# =====================================================================
set -u
cd "${XM_DIR:-$(dirname "$0")}" || exit 1
XM="$PWD" TROCKEN="${TROCKEN:-0}" RUECKWEG="${RUECKWEG:-0}" python3 - <<'PY'
import os, re, json, sys, urllib.request
def frage(t):
    print(t, end='', flush=True)
    with open('/dev/tty') as tty: return tty.readline()
XM = os.environ['XM']; TROCKEN = os.environ['TROCKEN'] == '1'; RUECKWEG = os.environ['RUECKWEG'] == '1'
PUB_NEU = 'sb_publishable_2zvfRFGUHRyH2LPawVOjUw_ivBviY-B'   # öffentlich, darf im Skript stehen
md = open(os.path.join(XM, 'API-KEYS.md'), encoding='utf-8').read()
anon_alt = re.search(r'Anon Key:\*\*\s*`([^`]+)`', md).group(1)
alt_p = os.path.join(XM, '_DB-Sicherung/vor-stufe-1/alter-generalschluessel.txt')
sr_alt = open(alt_p).read().strip() if os.path.exists(alt_p) else re.search(r'Service Role Key:\*\*\s*`([^`]+)`', md).group(1)
if not sr_alt.startswith('eyJ'): sys.exit('Alter Generalschlüssel nicht gefunden.')
neu_p = os.path.join(XM, '_n8n-Sicherung/.n8n-neuer-schluessel')
sr_neu = open(neu_p).read().strip() if os.path.exists(neu_p) else ''
if not RUECKWEG and not sr_neu.startswith('sb_secret_'): sys.exit('Neuer n8n-Schlüssel fehlt. Erst Sicherheit-1-Schluessel-eintragen.command ausführen.')
sec = md[md.index('n8n VPS API-Key'):][:700]
api = [x for x in re.findall(r'`([^`]+)`', sec) if x.startswith('eyJ')][0]
B = 'https://n8n.srv1596684.hstgr.cloud/api/v1'
def call(meth, u, data=None):
    r = urllib.request.Request(B + u, method=meth, headers={'X-N8N-API-KEY': api, 'Content-Type': 'application/json'},
                               data=json.dumps(data).encode() if data is not None else None)
    return json.load(urllib.request.urlopen(r, timeout=60))
SICH = os.path.join(XM, '_n8n-Sicherung/vor-schluesseltausch-2026-11-24'); os.makedirs(SICH, exist_ok=True)
ERLAUBT = {'executionOrder','saveDataErrorExecution','saveDataSuccessExecution','saveManualExecutions','saveExecutionProgress','executionTimeout','errorWorkflow','timezone','callerPolicy'}

if RUECKWEG:
    for f in sorted(os.listdir(SICH)):
        if not f.endswith('.json'): continue
        w = json.load(open(os.path.join(SICH, f)))
        if frage(f"Rückweg für \"{w['name']}\" ({w['id']})? (j/n) ").strip().lower() != 'j': continue
        body = {'name': w['name'], 'nodes': w['nodes'], 'connections': w['connections'], 'settings': {k: v for k, v in (w.get('settings') or {}).items() if k in ERLAUBT}}
        call('PUT', f"/workflows/{w['id']}", body)
        if w.get('active'): 
            try: call('POST', f"/workflows/{w['id']}/activate")
            except Exception: pass
        print('  ✓ zurückgesetzt')
    sys.exit(0)

wfs, cur = [], None
while True:
    r = call('GET', '/workflows?limit=100' + (f'&cursor={cur}' if cur else '')); wfs += r['data']; cur = r.get('nextCursor')
    if not cur: break
betroffen = [w for w in wfs if sr_alt in json.dumps(w) or anon_alt in json.dumps(w)]
print(f"{len(betroffen)} Workflows enthalten alte Schlüssel." + ("  [TROCKENLAUF: es wird nichts geändert]" if TROCKEN else ''))
for w in betroffen:
    s = json.dumps(w); a = s.count(sr_alt); b = s.count(anon_alt)
    print(f"\n• {w['name']} ({w['id']}) — {'aktiv' if w.get('active') else 'inaktiv'} — Generalschlüssel {a}x, öffentlicher Schlüssel {b}x")
    if TROCKEN: continue
    json.dump(w, open(os.path.join(SICH, f"{w['id']}.json"), 'w'), ensure_ascii=False, indent=1)
    if frage('  Umstellen? (j/n) ').strip().lower() != 'j': print('  → übersprungen'); continue
    nodes = json.loads(json.dumps(w['nodes']).replace(sr_alt, sr_neu).replace(anon_alt, PUB_NEU))
    body = {'name': w['name'], 'nodes': nodes, 'connections': w['connections'],
            'settings': {k: v for k, v in (w.get('settings') or {}).items() if k in ERLAUBT}}
    try:
        call('PUT', f"/workflows/{w['id']}", body)
        jetzt = call('GET', f"/workflows/{w['id']}")
        if w.get('active') and not jetzt.get('active'): call('POST', f"/workflows/{w['id']}/activate"); jetzt = call('GET', f"/workflows/{w['id']}")
        rest = json.dumps(jetzt).count(sr_alt) + json.dumps(jetzt).count(anon_alt)
        print(f"  ✓ umgestellt, {'aktiv' if jetzt.get('active') else 'INAKTIV'}, alte Schlüssel übrig: {rest}")
    except Exception as e:
        print(f"  ✗ FEHLER: {e} — Sicherung liegt in {SICH}")
print('\nFertig. Claude schreiben: "n8n umgestellt".')
PY
read -rp "Enter zum Schließen…" _
