# Sicherheitsvorfall: Offene CRM-Datenbank und fremder Zugriff

> Festgestellt am 23.11.2026 (Montag) bei der SEO-Analyse. **An der Datenbank wurde nichts geändert. Die Lücke ist weiterhin offen.**
> Grundlage: Datenbankregeln, Supabase-Logs vom 25.08.2026 15:05 UTC bis 23.11.2026 16:00 UTC, lokale Sicherungen. Der Zugriff von außen wurde nicht selbst ausprobiert.
> Diese Zusammenfassung ist keine Rechtsberatung.

## Kurzfassung

1. Die öffentliche Rolle `anon` darf `anfragen`, `angebote`, `veranstalter`, `rechnungen`, `kontakte`, `kontaktverlauf_crm` und `email_versand` lesen, ändern und löschen. Der Schlüssel dafür ist in den Websites öffentlich sichtbar.
2. **Am 23.09.2026 um 16:30 UTC (18:30 Uhr deutscher Zeit) hat ein automatisiertes Skript diese Lücke genutzt und Daten abgerufen.**

3. **Nachtrag 23.11.2026, abends:** Der Generalschlüssel (`service_role`) ist über eine alte CRM-Kopie vom 10.03.2026 in einem öffentlichen Speicherbereich abrufbar und identisch mit dem aktuellen Schlüssel. Damit wären **alle** Daten und Dateien lesbar, änderbar und löschbar. Ob das jemand genutzt hat, ist noch nicht geprüft. Auch 68 Verträge und 73 Angebote liegen in einem öffentlichen Bereich. Vorgehen: `PLAN-Sicherheitsluecke-schliessen-2026-11-23.md`.

4. **Stand nach Stufe 0.3:** In den Logs ab 25.08.2026 ist kein Missbrauch des Generalschlüssels belegt, die Kopie wurde dort nur durch unsere eigene Prüfung abgerufen. Für 10.03. bis 25.08.2026 fehlen Logs. Dirk hat am 23.11.2026 mit dem Anwalt gesprochen, laut Dirk ist derzeit nichts zu tun.

## Der belegte Zugriff

| Merkmal | Wert |
|---|---|
| Herkunft laut Log | Indien, Netz Asianet, eine IP-Adresse |
| Programm | `Python-urllib/3.12`, mit gefälschtem Website-Referer |
| Ablauf | 402 Anfragen in 43 Sekunden, 132 geratene Tabellennamen |
| Erfolgreich abgerufen | je 20 Zeilen aus `veranstalter` und `locations`, mit allen Spalten (`select=*`) |
| Weitere Antworten mit Status 200 | `/graphql/v1`, `/storage/v1/bucket`; Inhalt nicht nachvollziehbar |

### Betroffene Datensätze (rekonstruiert)

Abgerufen wurden die jeweils 20 neuesten Zeilen. Die Gesamtzahlen im Log (1.058 und 587) stimmen mit dem heutigen Bestand zu diesem Zeitpunkt überein.

| Tabelle | IDs | Name | E-Mail | Telefon | Straße |
|---|---|---:|---:|---:|---:|
| veranstalter | 1082–1101 | 20 | 20 | 17 | 16 |
| locations | 20 Zeilen zwischen 1116 und 1136 | – | 2 | 3 | – |

Bei `locations` haben 1 Zeile einen Ansprechpartner, 2 eine E-Mail und 3 eine Telefonnummer.

## Was die Logs nicht zeigen

- Für die anderen Kundentabellen wurde **kein** Abruf durch diesen Akteur gefunden. Rechnungen und Anfragen sind in diesem Vorfall nicht als abgerufen belegt.
- Weitere Scanner (Niederlande, USA) erhielten nur 401 oder 404.
- Vor dem 25.08.2026 ist nichts sichtbar. Die Lücke kann länger bestanden haben.
- Absender, Programm und Referer lassen sich fälschen. Ein Zugriff, der wie das CRM aussieht, wäre nicht unterscheidbar. **Weitere Zugriffe sind damit nicht ausgeschlossen.**

## Von Dirk bestätigt (23.11.2026)

Diese Beobachtungen werden nicht als fremde Zugriffe gewertet. Grundlage ist Dirks Aussage, technisch lassen sie sich nicht einzeln beweisen.

| Beobachtung | Dirks Antwort |
|---|---|
| 19.09.: 246 CRM-Abrufe über das Netz „Sander Catering GmbH" | Ja, Dirk war dort und hat das CRM genutzt |
| 30.10.: Skriptzugriffe aus dem Vodafone-Netz, 22 Änderungen an Anfragen, 2 an Angeboten | Ja, eigene Claude- oder Skript-Sitzung |
| 17.–30.10.: CRM-Zugriffe nur mit deutschem Standort, obwohl Sardinien geplant war | Ja, iCloud Private Relay oder VPN im Einsatz |
| Anfragen 575, 600, 639, 648, 665, 711 sind gelöscht und nicht in der Testdaten-Sicherung | Ja, von Dirk selbst gelöscht |

Der Zugriff vom 23.09.2026 bleibt davon unberührt. Damit gibt es derzeit **keinen Hinweis auf fremde Änderungen oder Löschungen**, ausgeschlossen sind sie wegen der genannten Log-Grenzen aber nicht.

## Sofortplan

1. **Heute:** Datenschutzrechtliche Bewertung anstoßen. Falls eine Meldepflicht besteht, gilt nach Art. 33 DSGVO grundsätzlich eine Frist von 72 Stunden ab Kenntnis, gerechnet ab 23.11.2026 also bis 26.11.2026. Zuständig wäre voraussichtlich der Landesbeauftragte für Datenschutz Baden-Württemberg.
2. **Sofort danach:** Lücke mit einem geprüften Ablauf schließen, ohne CRM und Formulare zu unterbrechen.
3. Formulare auf serverseitige Endpunkte umstellen, CRM mit echter Anmeldung absichern.
4. Offene Regeln tabellenweise schließen, danach jeden Ablauf testen.
5. Schlüssel nach dem Umbau austauschen.
6. Logs sichern, bevor sie aus der Aufbewahrung fallen. Der Vorfall vom 23.09. ist nur begrenzt lange abrufbar.
