# Übergabe an die CRM-Session: Sicherheitsumbau

> Stand 23.11.2026, abends. Entstanden in der SEO-Session `x-media-seo-strategie`. Enthält keine Schlüssel und keine Adresse der offenen Datei.
> Die CRM-Session übernimmt **Stufe 1 bis 7** (Plan am 23.11. nachts neu geordnet). Sie prüft diesen Stand zuerst gegen ihr eigenes Wissen, denn die SEO-Session kennt das CRM nur aus Code-Suche und Datenbank.

## Zuerst lesen

1. `PLAN-Sicherheitsluecke-schliessen-2026-11-23.md` (Stufenplan, Zugreifer, Zeitplan)
2. `RISIKO-CRM-Datenzugriff-2026-11-23.md` (Vorfall, Belege, Grenzen)
3. `../ABHAENGIGKEITS-KARTE.md` (wer an CRM und Datenbank hängt)

Rohdaten mit IP-Adressen, nicht ins Git: `../_DB-Sicherung/vor-stufe-0/log-auswertung-2026-11-23.json`

## Kernproblem in vier Sätzen

Die Rolle `anon` hat auf 29 Tabellen vollen Zugriff, ihr Schlüssel ist öffentlich. Der `service_role`-Schlüssel steht in `crm/crm-source.html` (Zeile 499, 35 Verwendungen) und in einer alten CRM-Kopie in einem öffentlichen Bucket, er gilt als kompromittiert. Das CRM-Login ist nur PHP und erzeugt keine Datenbank-Identität, deshalb würde ein Schließen der Regeln das CRM sofort lahmlegen. Die alten Schlüssel laufen laut Supabase Ende 2026 aus.

## Stand Stufe 0

| Schritt | Status |
|---|---|
| 0.1 Datenbanksicherung | ✅ `_DB-Sicherung/vor-stufe-0/2026-11-23/`, 42 Tabellen, 7.632 Zeilen, 0 Fehler. Storage-Dateien sind **nicht** enthalten |
| 0.2 Alte CRM-Kopie aus dem öffentlichen Bucket | ⏳ **offen**, wartet auf Dirks Freigabe zur Nutzung des Service-Schlüssels |
| 0.3 Logs 25.08.–23.11. ausgewertet | ✅ kein Missbrauch belegt, aber nicht ausschließbar |
| 0.4 `rls_auto_enable` | ✅ `EXECUTE` für public, anon, authenticated entzogen. Event-Trigger `ensure_rls` weiter aktiv. Zurück: `grant execute on function public.rls_auto_enable() to public, anon, authenticated;` |

## Ergebnis der Log-Auswertung

- Die alte Kopie wurde in den Logs nur zweimal abgerufen, am 23.11. um 18:52 UTC durch unsere eigene Prüfung.
- `service_role`: rund 91.400 Anfragen, fast alle von n8n und aus Dirks Browser. Kein Zugriff auf `/auth/v1/admin`.
- Für 10.03. bis 25.08.2026 gibt es keine Logs. Der Schlüssel kann in dieser Zeit kopiert worden sein.
- Von Dirk noch zu bestätigen: 02.11., 11:30 UTC, Skript aus einem Anthropic-Netz mit DELETE auf `rechnungen` und `rechnungs_positionen` sowie PATCH auf `einstellungen`. Der Vergleich der Sicherungen zeigt: **Keine Rechnung und keine Position vom 28.10. fehlt am 16.11.** Gelöscht wurde also höchstens etwas, das erst nach dem 28.10. entstand.
- Von Dirk noch zu bestätigen: Skriptzugriffe aus deutschen Netzen am 27., 28. und 30.10. während der Sardinien-Reise.

## Fallstricke für den Umbau

- `service_role` im Browser lässt sich nicht 1:1 ersetzen, neue Secret Keys werden im Browser mit 401 abgewiesen. Erst die Datei-Zugriffe des CRM umbauen.
- Neue Keys gehören in den `apikey`-Header, nicht in `Authorization: Bearer`. Das betrifft n8n, Skripte und MCP-Server.
- Alte Secrets deaktiviert man erst, wenn alle Zugreifer umgestellt sind. Das ist umkehrbar.
- Selbstregistrierung prüfen: Mehrere Regeln erlauben alles für `authenticated`.
- `bands` hat eine Regel „service role full access", die tatsächlich für alle gilt.
- `band_auswahl` wird von Kunden per Token genutzt, die Regel prüft das Token aber nicht. Verschickte Links müssen weiter funktionieren.
- Formulare setzen `status: 'NEU'` und `ampel: 'gruen'`, eine Einfüge-Regel muss das erlauben. Goldene Regel 13 gilt.
- `crm-app` enthält Verträge und Angebote. Vor dem Privatschalten prüfen, welche Links in verschickten Mails stehen.
- `anthropic_proxy` und `vergib_preisinfo_nummer` werden vom CRM als `anon` aufgerufen und sind `SECURITY DEFINER`.
- Der n8n-Stand ist nur aus Exporten bekannt. Eingriffe in Workflows brauchen Dirks eigene Freigabe.
- Goldene Regel 14: Neue Tabellen brauchen GRANTs.

## Rechtlicher Stand

Dirk hat am 23.11.2026 mit dem Anwalt telefoniert. Dessen Aussage laut Dirk: Derzeit ist nichts zu tun. Offen ist, ob der Anwalt den öffentlich abrufbaren Generalschlüssel kannte. Neue Hinweise auf Missbrauch gehen an ihn.

## Abgrenzung zur SEO-Session

Die SEO-Session arbeitet weiter an Canonicals, Sitemaps, Titeln und Inhalten. Sie fasst **keine Formulare, keine Datenbank und kein CRM** an, bis Stufe 6 (Websites) abgeschlossen ist. Die CRM-Session meldet den Abschluss von Stufe 6 in `09-MASSNAHMENPLAN.md` oder über Dirk.
