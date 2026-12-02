# Plan: Sicherheitslücke kontrolliert schließen

> Stand 23.11.2026, abends. **Stufe 0 ist bis auf 0.2 erledigt, Stufe 1 bis 5 sind offen** und laufen in der CRM-Session (`UEBERGABE-CRM-Session-Sicherheit-2026-11-23.md`). Jede Stufe braucht Dirks ausdrückliches „Ja".
> Grundlage: Datenbankregeln, Rechte, Dateispeicher und Code wurden nur lesend geprüft. Enthält keine Schlüssel und bewusst keine Adresse der offenen Datei.
> Aufwände sind Schätzungen. Der Vorfall selbst steht in `RISIKO-CRM-Datenzugriff-2026-11-23.md`.

## Was die Prüfung ergeben hat

1. **Der Generalschlüssel (`service_role`) ist öffentlich abrufbar.** Eine alte CRM-Kopie vom 10.03.2026 liegt in einem öffentlichen Speicherbereich. Der Schlüssel darin ist identisch mit dem aktuellen und gilt bis 2036. Er umgeht alle Datenbankregeln. **Er muss als verbrannt gelten.**
2. **Derselbe Schlüssel steckt im aktuellen CRM-Code**, der im Browser läuft (35 Stellen, für den Dateispeicher). Das CRM-Passwort schützt die Seite, aber keine Datenbankzugriffe.
3. **29 Tabellen sind für jeden voll offen**, darunter E-Mails, Kalender, Rechnungen, Kontakte. `band_auswahl` ist zusätzlich les- und änderbar.
4. **Verträge und Angebote liegen in einem öffentlichen Speicherbereich** (68 Verträge, 73 Angebote). Dort sind sie nicht auflistbar, aber mit bekannter Adresse abrufbar.
5. **Das CRM hat keine eigene Datenbank-Anmeldung.** Würde man die Regeln heute einfach schließen, fiele das gesamte CRM aus.
6. **Die alten Schlüssel laufen laut Supabase Ende 2026 aus.** Die Umstellung wäre also ohnehin bis 31.12.2026 nötig.

**Log-Prüfung (Stufe 0.3):** Ab 25.08.2026 ist kein Missbrauch des Generalschlüssels belegt. Für 10.03. bis 25.08.2026 gibt es keine Logs, deshalb bleibt der Schlüssel als kompromittiert zu behandeln.

## Wer an den Tabellen hängt

| System | Zugriff heute | Was es nach dem Umbau braucht |
|---|---|---|
| CRM (Browser) | alle Kerntabellen, öffentlicher Schlüssel + Generalschlüssel | echte Anmeldung |
| Kunden-Auswahlseite | `band_auswahl`, `bands` | Zugriff nur per eigenem Token |
| Formulare xmedia24, partybands24, oktoberfestbands24 | nur Eintragen in `anfragen` | eng begrenztes Eintragen |
| Hofbräu, VIPS | über n8n | keine Änderung am Formular |
| xmedia24-Admin | `anfragen` mit öffentlichem Schlüssel auf dem Server | geheimer Schlüssel auf dem Server |
| n8n (9 Workflows an Kerntabellen) | Schlüssel fest in den Workflows | neuer geheimer Schlüssel |
| MCP-Server, Backup, Google-Ads-Export, Brevo-Skripte | Generalschlüssel lokal | neuer geheimer Schlüssel |

## Stufenplan

### Stufe 0: Sofort, ca. 30 Minuten, kein Ausfall erwartet

| # | Schritt | Rückweg |
|---|---|---|
| 0.1 | Frische Datenbanksicherung ziehen | – |
| 0.2 | Alte CRM-Kopie aus dem öffentlichen Bereich in einen privaten verschieben, **nicht löschen** (Beweis). Im Code gibt es keinen Verweis auf sie | zurückschieben |
| 0.3 | Logs ab 25.08.2026 auswerten und sichern: Abrufe der Kopie, Generalschlüssel von fremden Adressen | nur lesend |
| 0.4 | Öffentliches Ausführen von `rls_auto_enable` entziehen, im Code nirgends genutzt | Recht wieder erteilen |

Stufe 0 senkt das Risiko, beseitigt es aber nicht. Wer die Datei schon hat, behält den Schlüssel.

### Stufe 1: Generalschlüssel ablösen, ca. 1 Tag

1. Neue Schlüssel in Supabase anlegen, je einen pro System. Die alten laufen parallel weiter.
2. Reihenfolge: lokale Skripte, MCP-Server, Edge Functions, zuletzt n8n.
3. Nach jedem System dessen Hauptablauf testen.

**Eigene Freigabe nötig:** Das ändert bestehende n8n-Workflows. Vorher Export sichern, jeden Workflow einzeln umstellen.

### Stufe 2: CRM mit echter Anmeldung, ca. 2 bis 3 Tage

1. Offene Selbstregistrierung in Supabase prüfen und abschalten, sonst könnte sich jeder selbst Rechte verschaffen.
2. Anmeldung für Dirk einrichten, erst auf einer Testkopie des CRM.
3. Generalschlüssel aus dem CRM-Code entfernen, Datei-Uploads über die Anmeldung führen.
4. Testliste: Anfrage, Angebot, Vertrag, Rechnung, Mail, Kalender, PDF, Preisinfo, KI-Funktion.

### Stufe 3: Websites, ca. 1 Tag

1. Formulare auf ein eng begrenztes Eintragen vorbereiten. Goldene Regel 13 gilt, jede Website mit echter Testanfrage prüfen.
2. xmedia24-Admin auf serverseitigen geheimen Schlüssel umstellen.
3. Dabei klären, warum von partybands24 und oktoberfestbands24 keine Anfrage im CRM ankommt.
4. Öffentliche Seiten bekommen nur die Spalten, die sie anzeigen, etwa bei Terminen.

### Stufe 4: Regeln Tabelle für Tabelle schließen, ca. 1 Tag

Reihenfolge nach Risiko: zuerst Tabellen, die nur das CRM nutzt, zuletzt `anfragen`. Pro Tabelle: Regel ändern, Abläufe testen, Logs auf Fehler prüfen. Für jede Tabelle liegt das Zurück-SQL vorher bereit.

### Stufe 5: Dateien und alte Schlüssel, ca. 1 Tag

1. Verträge, Angebote und Mailanhänge auf private Bereiche mit befristeten Links umstellen. **Vorher prüfen, welche Links in verschickten Mails stehen**, damit Kundenlinks nicht brechen.
2. Alte Schlüssel deaktivieren. Das ist laut Supabase umkehrbar.
3. Kontrolle von außen: Der alte Schlüssel wird abgewiesen, offene Tabellen liefern nichts mehr.

## Zeitplan

| Bis | Ziel |
|---|---|
| **23./24.11.** | Stufe 0, Rechtsberatung informieren |
| **26.11.** | mögliche Meldefrist, Ergebnis aus 0.3 liegt der Beratung vor |
| **28.11.** | Stufe 1 |
| **05.12.** | Stufe 2 |
| **12.12.** | Stufen 3 und 4 |
| **19.12.** | Stufe 5, spätestens vor dem Auslaufen der alten Schlüssel Ende 2026 |

## Regeln für die Umsetzung

- Vor jeder Stufe frische Sicherung, nach jeder Stufe Test.
- Keine Arbeiten während laufender Kundenvorgänge, bevorzugt abends.
- Kein Deploy, Push oder n8n-Eingriff ohne Dirks „Ja".
- Die SEO-Maßnahmen an Formularen warten bis nach Stufe 3.
