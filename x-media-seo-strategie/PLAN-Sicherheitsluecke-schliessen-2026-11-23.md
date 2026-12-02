# Plan: Sicherheitslücke kontrolliert schließen

> Stand 23.11.2026, abends. **Stufe 0 ist bis auf 0.2 erledigt, Stufe 1 bis 7 sind offen** und laufen in der CRM-Session (`UEBERGABE-CRM-Session-Sicherheit-2026-11-23.md`). Jede Stufe braucht Dirks ausdrückliches „Ja".
> Grundlage: Datenbankregeln, Rechte, Dateispeicher und Code wurden nur lesend geprüft. Enthält keine Schlüssel und bewusst keine Adresse der offenen Datei.
> **Überarbeitet am 23.11.2026, spät abends, durch die CRM-Session** nach Prüfung gegen den Code (Dirks Freigabe). Neue Reihenfolge: erst den verbrannten Schlüssel vollständig unwirksam machen, dann Anmeldung und Regeln. Die vorherige Fassung liegt als `PLAN-Sicherheitsluecke-schliessen-2026-11-23.vor-CRM-Pruefung.md` daneben. An Datenbank, Code und n8n wurde nichts geändert.
> Aufwände sind Schätzungen. Der Vorfall selbst steht in `RISIKO-CRM-Datenzugriff-2026-11-23.md`.

## Was die Prüfung ergeben hat

1. **Der Generalschlüssel (`service_role`) ist öffentlich abrufbar.** Eine alte CRM-Kopie vom 10.03.2026 liegt in einem öffentlichen Speicherbereich. Der Schlüssel darin ist identisch mit dem aktuellen und gilt bis 2036. Er umgeht alle Datenbankregeln. **Er muss als verbrannt gelten.**
2. **Derselbe Schlüssel steckt im aktuellen CRM-Code**, der im Browser läuft (35 Stellen, für den Dateispeicher). Das CRM-Passwort schützt die Seite, aber keine Datenbankzugriffe.
3. **29 Tabellen sind für jeden voll offen**, darunter E-Mails, Kalender, Rechnungen, Kontakte. `band_auswahl` ist zusätzlich les- und änderbar.
4. **Verträge und Angebote liegen in einem öffentlichen Speicherbereich** (68 Verträge, 73 Angebote). Dort sind sie nicht auflistbar, aber mit bekannter Adresse abrufbar.
5. **Das CRM hat keine eigene Datenbank-Anmeldung.** Würde man die Regeln heute einfach schließen, fiele das gesamte CRM aus.
6. **Die alten Schlüssel laufen laut Supabase Ende 2026 aus.** Die Umstellung wäre also ohnehin bis 31.12.2026 nötig.
7. **Die Verträge und Angebote sind praktisch offen.** „Nicht auflistbar" schützt kaum: Die Dateien heißen `angebote/<Angebotsnummer>.pdf`, `vertraege/Vertrag_<Nummer>….pdf`, `bandvertraege/Bandvertrag_<Nummer>_….pdf` und `preisinfos/<Nummer>.pdf`. Die Nummern sind fortlaufend und damit erratbar. Der Bereich `email-attachments` ist ebenfalls öffentlich.
8. **Mehr Systeme nutzen den Generalschlüssel, als bisher gelistet.** Die Websites Hofbräu-Regiment und VIPS nutzen ihn auf ihrem Server (`SUPABASE_SERVICE_ROLE_KEY` in `src/lib/supabase.ts`), dazu der Business Hub (`scripts/crm_keys.env`) und die Edge Function `creative-proxy`. Details unter „Fundorte des Generalschlüssels".
9. **Alte Schlüssel abschalten reicht nicht.** Der alte `service_role`-Schlüssel ist ein JWT, signiert mit dem Legacy JWT Secret. Wird nur die alte Schlüssel-Funktion abgeschaltet, kann er im `Authorization`-Header zusammen mit einem neuen Publishable Key im `apikey`-Header weiter als `service_role` gelten. Supabase empfiehlt bei einem kompromittierten `service_role`-Schlüssel deshalb ausdrücklich zusätzlich den Umzug auf JWT Signing Keys und den Widerruf des Legacy JWT Secret (Supabase-Doku „Rotate a leaked or compromised API key"). Das steht jetzt in Stufe 4.
10. **Alte und neue Schlüssel hängen zusammen.** Alter öffentlicher Schlüssel und alter Generalschlüssel lassen sich nur gemeinsam abschalten. Der verbrannte Schlüssel lebt also, bis **jedes** System auch beim öffentlichen Schlüssel umgestellt ist.

**Log-Prüfung (Stufe 0.3):** Ab 25.08.2026 ist kein Missbrauch des Generalschlüssels belegt. Für 10.03. bis 25.08.2026 gibt es keine Logs, deshalb bleibt der Schlüssel als kompromittiert zu behandeln.

## Wer an den Tabellen hängt

| System | Zugriff heute | Was es nach dem Umbau braucht |
|---|---|---|
| CRM (Browser) | alle Kerntabellen, öffentlicher Schlüssel + Generalschlüssel | echte Anmeldung |
| Kunden-Auswahlseite | `band_auswahl`, `bands` | Zugriff nur per eigenem Token |
| Formulare xmedia24, partybands24, oktoberfestbands24 | nur Eintragen in `anfragen` | eng begrenztes Eintragen |
| Hofbräu, VIPS (Formulare) | über n8n | keine Änderung am Formular |
| Hofbräu, VIPS (Website-Server) | **Generalschlüssel** in der Hostinger-Umgebung (Reservisten-Club, Galerie-Upload), öffentlicher Schlüssel im Browser | neuer geheimer Schlüssel auf dem Server, Publishable Key im Browser, Website neu bauen |
| xmedia24-Admin | `anfragen` mit öffentlichem Schlüssel auf dem Server | geheimer Schlüssel auf dem Server |
| n8n (9 Workflows an Kerntabellen) | Schlüssel fest in den Workflows | neuer geheimer Schlüssel |
| MCP-Server, Backup, Google-Ads-Export, Brevo-Skripte | Generalschlüssel lokal | neuer geheimer Schlüssel |
| Business Hub | Generalschlüssel in `scripts/crm_keys.env` | neuer geheimer Schlüssel |
| Edge Function `creative-proxy` | `SUPABASE_SERVICE_ROLE_KEY` aus der Funktions-Umgebung | auf `SUPABASE_SECRET_KEYS` umstellen, `verify_jwt` prüfen |
| Kunden-Auswahlseite `auswahl.html`, xmedia24, partybands24, oktoberfestbands24, Creative Studio | alter öffentlicher Schlüssel, teils als `Authorization: Bearer` | Publishable Key nur im `apikey`-Header, Websites neu bauen |
| Datenbank selbst (pg_net, Database Webhooks, pg_cron) | noch nicht geprüft | falls dort ein alter Schlüssel steht: neuer geheimer Schlüssel im `apikey`-Header |

## Stufenplan

### Stufe 0: Sofort, ca. 30 Minuten, kein Ausfall erwartet

| # | Schritt | Rückweg |
|---|---|---|
| 0.1 | Frische Datenbanksicherung ziehen | – |
| 0.2 | Alte CRM-Kopie aus dem öffentlichen Bereich in einen privaten verschieben, **nicht löschen** (Beweis). Im Code gibt es keinen Verweis auf sie | zurückschieben |
| 0.3 | Logs ab 25.08.2026 auswerten und sichern: Abrufe der Kopie, Generalschlüssel von fremden Adressen | nur lesend |
| 0.4 | Öffentliches Ausführen von `rls_auto_enable` entziehen, im Code nirgends genutzt | Recht wieder erteilen |
| 0.5 | **Neu:** Alle Dateien aus dem Speicher sichern (Verträge, Angebote, Preisinfos, Mailanhänge, Exposés). Die Datenbanksicherung enthält keine Dateien | – |
| 0.6 | **Neu:** Anwalt über die neuen Funde informieren: Generalschlüssel seit März öffentlich abrufbar, Verträge über fortlaufende Nummern erratbar, weitere Fundorte des Schlüssels | – |

**Zu 0.2:** Das kann Dirk selbst im Supabase-Dashboard erledigen: Datei herunterladen und als Beweis aufheben, dann aus dem öffentlichen Bereich entfernen. Dafür muss keine Claude-Sitzung den Generalschlüssel benutzen.

Stufe 0 senkt das Risiko, beseitigt es aber nicht. Wer die Datei schon hat, behält den Schlüssel.

## Fundorte des Generalschlüssels (geprüft 23.11.2026, nur lesend)

Gesucht wurde im ganzen Projekte-Ordner nach dem Schlüssel selbst, nicht nach seinem Namen.

**In Git versioniert (also auch auf GitHub):**
- Repo `xmedia-crm`: aktueller Stand enthält den Schlüssel in 8 Dateien: `crm-source.html`, `CRM-REFERENZ-AKTUELL.md` und 6 Dateien in `backups/`.
- Repo `x-media-hub`, alle 5 Website-Repos, `creative-studio`: im aktuellen Stand kein Treffer. Die `.env.local` sind dort nicht versioniert.

**n8n-Exporte (Prüfung auf Dirks Hinweis):**
- Repo `xmedia-n8n-workflows`: ein einziger Commit (`99711e6`, 23.05.2026), versioniert ist nur `exports-sanitized/`. Der Schlüssel steht **weder im aktuellen Stand noch in der Git-Historie** (Suche über alle Zweige).
- **Aber lokal, außerhalb von Git**, liegt er im Klartext in den unbereinigten Exporten: `n8n-workflows/exports/` (8 Dateien), `n8n-workflows/backups/` (5 Dateien vom 22.09.2026) und `_n8n-Sicherung/` (3 Dateien vom 26.08.2026).
- Nebenbefund: In `n8n-workflows/.git/objects/` liegt seit 23.05.2026 eine alte Sperrdatei `maintenance.lock`. Nicht angefasst.

**Nur lokal, nicht in Git:**
- `API-KEYS.md`, `website-hofbraeu-regiment/.env.local`, `business_hub_Dirk_STARTER/scripts/crm_keys.env`
- im Klartext in Doku und Arbeitsdateien: `hofbraeu-regiment 2026/HOSTINGER-Staging-Klickanleitung.md`, `BREVO-Account/workflow_brevo_*.json` (3 Dateien), `docs/historical/…` (n8n-Altexporte), `Claude outputs/_auswahl-entwurf/` (2 Dateien), `_SICHERUNG-CRM-2026-08-25/`

**Nicht lokal prüfbar:** die Hostinger-Umgebung von VIPS (lokal ist der Schlüssel dort nicht eingetragen, der Code verlangt ihn aber), die Umgebung der Edge Functions, n8n live.

Nach Stufe 4 sind alle diese Kopien wertlos. Bis dahin zählen sie als Fundorte. Aufräumen erst danach, mit Dirks Freigabe.

## Umsetzungsstand 24.11.2026 (Go von Dirk für Stufe 1 bis 4)

| Stufe | Stand |
|---|---|
| 0 | ✅ Sicherung DB (7.637 Zeilen) + **alle 837 Speicher-Dateien (927 MB)** in `x-media/_DB-Sicherung/vor-stufe-1/`. Alte CRM-Kopie in privaten Bereich verschoben (`angebote-pdfs/_beweis-sicherheitsvorfall/`), öffentliche Adresse liefert nur noch einen Platzhalter. Selbstregistrierung aus |
| 1 | ✅ 9 neue geheime Schlüssel (Namen mit Unterstrich: `lokale_skripte`, `business_hub`, `mcp_server`, `website_hofbraeu`, `website_vips` (ungenutzt, VIPS hat keinen Server-Schlüssel), `website_xmedia24`, `edge_functions`, `n8n_workflows`, `crm_speicher`). Lokale Dateien per `Sicherheit-1-…command`, 11 n8n-Workflows per `Sicherheit-2-…command`, Hostinger-Env für Hofbräu und xmedia24, `creative-proxy` liest `SUPABASE_SECRET_KEYS` |
| 2 | ✅ Publishable Key in CRM, beiden `auswahl.html`, Hostinger-Env (Hofbräu, VIPS, xmedia24, Tannenzäpfle), Code von xmedia24/partybands24/oktoberfestbands24 (`Sicherheit-3-…command`), Creative Studio (Datei-Upload) |
| 3a | ✅ Generalschlüssel aus dem CRM-Browser entfernt, 27+1 Datei-Zugriffe über `crm/speicher.php` (prüft CRM-Anmeldung, nur erlaubte Bereiche, neuer Schlüssel nur im `apikey`-Header). 📎-Prüfung der Angebotsliste von ~460 Einzelabfragen auf 1 umgebaut. Von Dirk getestet: Angebot erzeugen + senden, Bühnenanweisung hoch/löschen |
| 3b | ✅ Neuer privater Bereich `crm-dokumente` (Angebote, Verträge, Bandverträge, Preisinfos). CRM öffnet per befristetem Link (10 Min.) und gibt n8n befristete Links (1 Std.), n8n unverändert. MCP `versende_angebot` signiert ebenfalls (`befristeterDokLink` in `db.js`). 117 DB-Adressen umgestellt (Sicherung: Tabellen `backup_dok_adressen_20261124_*`). **149 öffentliche Originale gelöscht** (mit Dirks Ja), `email-attachments` privat. Von außen geprüft: alte Adressen liefern 400. Speicher-Regeln für anon bei Bühnenanweisungen und Mail-Anhängen entfernt (Rückweg: `rueckweg-sql/`). Mail-Passwort der Benachrichtigungs-Funktionen liegt als Secret `ANFRAGE_SMTP_PASS` |
| 4 | ✅ JWT Signing Keys waren schon aktiv (aktuell ECC P-256, Legacy HS256 als „Previous"). **Alte API-Schlüssel am 24.11.2026 um 13:32 UTC abgeschaltet** (umkehrbar). ⏳ Widerruf des Legacy-Secrets nach Beobachtung und gesondertem Ja |

**Test von außen nach dem Abschalten (24.11.2026):** alter Generalschlüssel (apikey+Bearer, REST und Storage) → 401; alter öffentlicher Schlüssel → 401; **Publishable Key + alter Generalschlüssel als Bearer → 401** („Legacy API keys are disabled"), auch gegen `/auth/v1/admin`. Neue Schlüssel → 200. Die Gateway-Sperre greift also auch im Authorization-Header. Der Widerruf des Legacy-Secrets bleibt trotzdem geplant, weil Supabase ihn für kompromittierte Schlüssel ausdrücklich empfiehlt (alles, was dem Secret direkt vertraut, z. B. eigene JWT-Prüfungen).

**Nebenbefund Hostinger:** Das Paket „Cloud Startup" (22 Websites) steht dauerhaft an der Grenze von 200 Prozessen. Am 24.11. führte das nach den Neubauten zu 503-Fehlern (Hofbräu, kurz CRM). Behoben mit „Laufende Prozesse stoppen". Upgrade oder Stilllegen ungenutzter Seiten prüfen.

**Kontrollabfrage (Supabase-Logs):** `select log_attributes['request.sb.jwt.apikey.payload.role'], substring(log_attributes['request.headers.user_agent'],1,35), log_attributes['request.cf.asOrganization'], count(*) from logs where source='edge_logs' and timestamp > now() - interval 60 minute and log_attributes['request.sb.jwt.apikey.payload.role'] in ('anon','service_role') group by 1,2,3`

## Ergebnisse der Vorbereitung (23.11.2026, nachts, nur lesend)

**Entlastend:**
- Es gibt **keine Benutzer in Supabase Auth** und keine aktiven Sitzungen. Der Widerruf des Legacy JWT Secret meldet also niemanden ab.
- In der Datenbank sind **pg_net, pg_cron und Database Webhooks nicht im Einsatz**, keine Datenbankfunktion enthält einen Schlüssel. Dort ist nichts umzustellen.
- **Alle 3 Edge Functions** (`creative-proxy`, `anfrage-notify`, `reservist-notify`) laufen mit `verify_jwt` aus. Der Widerruf bricht sie nicht. `creative-proxy` liest `SUPABASE_SERVICE_ROLE_KEY` und muss in Stufe 1 auf `SUPABASE_SECRET_KEYS` umgestellt werden.
- Ein **Publishable Key existiert bereits** (`default`). Stufe 2 kann ihn nutzen.
- **Kunden bekommen Angebote, Verträge und Preisinfos als Anhang**, nicht als Link. n8n lädt die PDF über die mitgeschickte Adresse. Für das Privatschalten muss das CRM nur einen befristeten Link an n8n übergeben, **n8n bleibt unverändert**.

**Neue Lücken:**
- **Speicher-Regeln:** Mit dem öffentlichen Schlüssel kann jeder in `crm-app/buehnenanweisungen/` hochladen, überschreiben und löschen, in `email-attachments` beliebige Dateien ablegen und in `creative-uploads` hochladen und löschen. Die Bereiche `hofbraeu` und `vips` erlauben Schreiben für jeden Angemeldeten. Ist die Selbstregistrierung offen, ist das jeder. Gehört in Stufe 7. Die Regeln für `crm-app` und `email-attachments` können entfallen, sobald Stufe 3 live ist.
- **Zwei Edge Functions** (`anfrage-notify`, `reservist-notify`) enthalten das **Mail-Passwort von anfrage@xmedia24.com im Klartext** im Code. Sie sind ohne Anmeldung von überall aufrufbar und übernehmen Formularfelder ungeprüft ins Mail-HTML. Damit kann jeder Mails im Namen dieser Formulare an anfrage@ und info@ schicken. Vorschlag: Passwort als Funktions-Secret, Herkunft prüfen, Felder maskieren. Danach das Mail-Passwort ändern.

**Vorbereitet, nicht live:** `crm/_vorbereitung-stufe3/` mit `speicher.php`, einer umgebauten CRM-Kopie ohne Generalschlüssel, Patch-Bericht und dem Test von außen (`aussen-test.sh`). Details in der `LIESMICH.md` dort.

## Stufenplan ab Stufe 1

Ziel der Reihenfolge: **Der verbrannte Schlüssel wird so früh wie möglich vollständig unwirksam** (Stufe 4), nicht erst am Ende. Anmeldung und Regeln (Stufen 5 bis 7) folgen danach ohne diesen Druck. Die offenen Tabellen-Regeln bleiben bis Stufe 7 ein Problem, daran ändert die Reihenfolge nichts.

### Stufe 1: Server-Systeme auf neue geheime Schlüssel

1. Neue Schlüssel in Supabase anlegen, je einen pro System. Die alten laufen parallel weiter.
2. Reihenfolge: lokale Skripte (Backup, Google-Ads-Export, Brevo-Skripte), Business Hub, MCP-Server, Websites Hofbräu und VIPS (Hostinger-Umgebung, neu bauen), Edge Function `creative-proxy`, zuletzt n8n.
3. Neuer geheimer Schlüssel immer nur im `apikey`-Header, nie als `Authorization: Bearer`.
4. ~~In der Datenbank nachsehen, ob pg_net, Database Webhooks oder pg_cron einen alten Schlüssel mitschicken.~~ Geprüft am 23.11.: nicht im Einsatz.
5. Nach jedem System dessen Hauptablauf testen.

**Eigene Freigabe nötig für n8n:** Vorher Export sichern, jeden Workflow einzeln umstellen. Zuerst an einem unkritischen Workflow testen, ob der Supabase-Knoten von n8n mit dem neuen Schlüssel arbeitet.

### Stufe 2: Alle Nutzer des öffentlichen Schlüssels auf den Publishable Key

1. CRM (`crm-source.html`, zentrale `headers` und alle weiteren Stellen), `auswahl.html`, xmedia24, partybands24, oktoberfestbands24, Hofbräu, VIPS, Creative Studio.
2. Publishable Key nur im `apikey`-Header. Das CRM und `auswahl.html` schicken den Schlüssel heute zusätzlich als `Bearer`. Das muss raus.
3. Websites neu bauen, weil der Schlüssel beim Bauen fest eingebaut wird.
4. Kundenlinks prüfen: `auswahl.html` mit echtem, altem Token muss weiter funktionieren.

### Stufe 3: Generalschlüssel aus dem CRM-Browser, vertrauliche Dateien privat

1. Die 35 Datei-Zugriffe des CRM laufen über einen kleinen Weg auf dem Server, hinter dem bestehenden PHP-Login und mit einem eigenen neuen geheimen Schlüssel. Danach steht kein Generalschlüssel mehr im Browser.
2. **Nicht** den ganzen Bereich `crm-app` privat schalten. Dort liegen auch Dinge, die öffentlich bleiben müssen: das Mail-Logo `xm-logo-email.png` (steht in verschickten Mails), Exposés, Bühnenanweisungen, Logos.
3. Nur `angebote/`, `vertraege/`, `bandvertraege/`, `preisinfos/` und den Bereich `email-attachments` in private Bereiche verschieben. Das CRM öffnet sie dann über befristete Links.
4. **Vorher prüfen, welche Links auf diese Dateien in verschickten Mails stehen**, damit Kundenlinks nicht brechen. Vorher Sicherung aus 0.5.

### Stufe 4: Verbrannten Schlüssel vollständig unwirksam machen

1. **JWT Signing Keys einführen:** im Dashboard das Legacy JWT Secret in das neue System übernehmen („Migrate JWT secret"), einen neuen Signaturschlüssel anlegen und ihn zum aktiven machen. Ab dann signiert Supabase neue Anmeldungen damit. Alte Schlüssel gelten zu diesem Zeitpunkt noch.
2. **Edge Functions prüfen:** alle Funktionen des Projekts auflisten (nicht nur die lokal bekannte `creative-proxy`) und je Funktion klären:
   - Steht `verify_jwt` an oder aus?
   - Wer ruft sie auf, und mit welchem Schlüssel in welchem Header?
   - Funktionen mit `verify_jwt` an, die heute mit dem alten öffentlichen Schlüssel als `Bearer` aufgerufen werden, brechen nach dem Widerruf. Für sie entscheiden: Aufruf mit Publishable Key im `apikey`-Header und `verify_jwt` aus plus eigene Prüfung in der Funktion, oder Aufruf nur noch mit Benutzer-Anmeldung.
   - Funktionen, die `SUPABASE_SERVICE_ROLE_KEY` aus ihrer Umgebung lesen, auf `SUPABASE_SECRET_KEYS` umstellen (siehe Stufe 1).
3. **Anmeldungen prüfen:** Geprüft am 23.11.: keine Benutzer in Supabase Auth. Kurz vor dem Widerruf noch einmal prüfen.
4. **Alte API-Schlüssel abschalten.** Laut Supabase umkehrbar. Danach einige Zeit Logs auf 401-Fehler prüfen und vergessene Systeme nachziehen.
5. **Legacy JWT Secret widerrufen.** Erst dann gelten der alte Generalschlüssel, der alte öffentliche Schlüssel und alle mit dem alten Secret signierten Token nicht mehr, egal in welchem Header. Vor dem Klick im Dashboard nachlesen, ob der Widerruf rückgängig gemacht werden kann. Davon ausgehen, dass nicht.
6. **Test von außen**, von einem Rechner und Netz, das nicht das CRM ist, nur lesende Abrufe (`GET`, `limit=1`), nie schreibend:

| Test | Erwartung |
|---|---|
| alter Generalschlüssel als `apikey` und als `Bearer` | abgewiesen (401) |
| **neuer Publishable Key als `apikey` + alter Generalschlüssel als `Bearer`** | abgewiesen, **der entscheidende Test** |
| alter öffentlicher Schlüssel in beiden Headern | abgewiesen |
| alter Generalschlüssel gegen den Dateispeicher (`/storage/v1/object/list/crm-app`) | abgewiesen |
| alter Generalschlüssel gegen jede Edge Function | abgewiesen |
| alter Generalschlüssel gegen `/auth/v1/admin/users` | abgewiesen |
| neue Schlüssel: Hauptablauf jedes Systems aus Stufe 1 und 2 | funktioniert |

### Stufe 5: CRM mit echter Anmeldung

1. Offene Selbstregistrierung in Supabase prüfen und abschalten, sonst könnte sich jeder selbst Rechte verschaffen.
2. **Entscheidung durch Dirk:**
   - **Supabase-Anmeldung:** sauber, aber das CRM muss die Anmeldung regelmäßig erneuern, solange es offen ist.
   - **PHP-Weiterleitung:** Das bestehende Login reicht alle Datenbankzugriffe weiter. Einfacher, aber jeder Zugriff läuft über Hostinger.
3. Erst auf einer Testkopie des CRM. **Die Testkopie spricht mit der echten Datenbank.** Testdaten deshalb immer mit dem Präfix `ZZZ-` anlegen und danach löschen.
4. Testliste: Anfrage, Angebot, Vertrag, Rechnung, Mail, Kalender, PDF, Preisinfo, KI-Funktion.

### Stufe 6: Websites

1. Formulare auf ein eng begrenztes Eintragen vorbereiten. Goldene Regel 13 gilt, jede Website mit echter Testanfrage prüfen.
2. xmedia24-Admin auf serverseitigen geheimen Schlüssel umstellen.
3. Dabei klären, warum von partybands24 und oktoberfestbands24 keine Anfrage im CRM ankommt.
4. Öffentliche Seiten bekommen nur die Spalten, die sie anzeigen, etwa bei Terminen.

### Stufe 7: Regeln Tabelle für Tabelle schließen

Reihenfolge nach Risiko: zuerst Tabellen, die nur das CRM nutzt, zuletzt `anfragen`. Pro Tabelle: Regel ändern, Abläufe testen, Logs auf Fehler prüfen. Für jede Tabelle liegt das Zurück-SQL vorher bereit. Dabei `bands` („service role full access" gilt für alle) und `band_auswahl` (Token wird nicht geprüft, verschickte Links müssen weiter gehen) gesondert behandeln.

## Zeitplan

| Bis | Ziel |
|---|---|
| **26.11.** | mögliche Meldefrist. Anwalt kennt die neuen Funde (0.6) |
| neu abzustimmen | Stufen 1 bis 4 haben Vorrang, weil erst Stufe 4 den verbrannten Schlüssel unwirksam macht |
| **31.12.2026** | spätestens: alte Schlüssel aus, Legacy JWT Secret widerrufen. Supabase stellt die alten Schlüssel ohnehin Ende 2026 ein |
| danach | Stufen 5 bis 7 |

## Offene Punkte für Dirk

- Im Supabase-Dashboard bestätigen, dass alte öffentliche und alte Generalschlüssel nur gemeinsam abschaltbar sind.
- Entscheidung für Stufe 5: Supabase-Anmeldung oder PHP-Weiterleitung.
- 02.11., 11:30 UTC: Löschen in `rechnungen` aus einem Anthropic-Netz. Sehr wahrscheinlich eine eigene Claude-Sitzung, etwa aus dem Business Hub. Im Hub-Protokoll fand sich nichts Eindeutiges.
- Schritt 0.2 selbst im Dashboard erledigen.

## Regeln für die Umsetzung

- Vor jeder Stufe frische Sicherung, nach jeder Stufe Test.
- Keine Arbeiten während laufender Kundenvorgänge, bevorzugt abends.
- Kein Deploy, Push oder n8n-Eingriff ohne Dirks „Ja".
- Die SEO-Maßnahmen an Formularen warten bis nach Stufe 6.
- Keine Git-Befehle aus einer Cowork-Sitzung in gemounteten Repos (hängenbleibende Sperrdateien). Alles, was in Git schreibt, läuft über Skripte, die Dirk am Mac startet.
- Testdaten immer mit Präfix `ZZZ-`, danach löschen.
- Tests von außen nur lesend.

### Nachtrag 25.11.2026: Stufe 4 abgeschlossen
- **Vorab-Kontrolle:**
  - Seit dem Abschalten am 24.11. gegen 14:30 kein erfolgreicher Zugriff mehr mit alten Schlüsseln.
  - Ein Website-Server (Node) wurde bis ca. 20 Uhr noch mit dem alten öffentlichen Schlüssel abgewiesen, danach nicht mehr.
  - n8n ohne Fehler seit 24.11. 14:32.
- **DB-Sicherung:**
  - Die automatische Sicherung vom 24.11. 20:30 fehlt. Die Automatik läuft offenbar schon länger nicht täglich (nur einzelne Stände). → eigener Punkt.
  - Am 25.11. von Hand gesichert, Ordner `_DB-Sicherung/2026-11-25` (44 Tabellen, 7.737 Zeilen, 0 Fehler, neuer Schlüssel funktioniert).
- **Widerruf:** 25.11.2026 ca. 9:05 Uhr, mit Freigabe Dirk: „Previous HS256“ (714199c0-…) unter Settings → JWT Keys widerrufen. Liste „Previously used keys“ ist leer.
- **Test von außen danach:**
  - Alle Zugriffe mit alten Schlüsseln geben 401: Tabelle, Kombi Publishable+alter Bearer, alter anon, Speicher, Admin.
  - Neuer Publishable gibt 200.
  - Edge-Function-OPTIONS gibt 200. Das ist nur die Browser-Vorabfrage, kein Zugriff.
- **Danach:** Alle Websites 200. Keine 401/403/500 von Nicht-Test-Aufrufen.
