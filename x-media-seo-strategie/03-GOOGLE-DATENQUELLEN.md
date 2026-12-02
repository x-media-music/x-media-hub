# Google- und Geschäftsdatenquellen

> Stand 23.11.2026. Search Console und Google Ads wurden live im Browser gelesen, ohne Änderungen.

## Google Search Console

Zugriff über das Google-Profil `info@` (zweites Profil im Browser-Bereich, `/u/1/`). Das private Profil hat keinen Zugriff.

| Property | Typ | Daten ab |
|---|---|---|
| partybands24.de | Domain | 06.04.2026 |
| oktoberfestbands24.de | Domain | 06.04.2026 |
| vips-partyband.de | Domain | 22.07.2025 |
| musiker-gesucht.com | Domain | 10.07.2026 |
| tannenzaepfleparty.band | Domain und URL-Präfix | 23.10.2026 |
| https://hofbraeu-regiment.de/ | URL-Präfix | 22.07.2025 |
| https://www.xmedia24.com/ | URL-Präfix | 22.07.2025 |
| https://xmedia24.com/, https://hofbraeu-regiment.com/ | URL-Präfix | nicht ausgewertet |

**Noch nicht archiviert:** Die Rohdaten der 16 Monate wurden nicht gesichert, nur ausgewertet. Google löscht ältere Daten laufend. Eine CSV-Sicherung braucht Dirks Freigabe für den Download.

Für xmedia24 und Hofbräu fehlt eine Domain-Property, die alle Host-Varianten zusammenfasst.

## Google Analytics 4

Auf den geprüften Startseiten und in den Website-Repos wurde keine GA4-Mess-ID gefunden. BeaconIQ übernimmt die Webanalyse. GA4 einzuführen wird derzeit nicht empfohlen.

## Google Ads

Details in `08-GOOGLE-ADS-ANALYSE.md`. Aktiv sind zwei Kampagnen mit zusammen 7 €/Tag. Die letzten 30 Tage kosteten 187,81 €.

## CRM (Live-Abfrage, nur aggregiert)

| Kennzahl | Wert |
|---|---|
| Anfragen gesamt | 632 |
| Anfragen letzte 12 Monate | 129 |
| davon mit Feld „Anfrage über" | 115 (89 %) |
| davon über eine Homepage | 72 (VIPS 33, Regiment 29, xmedia 9, Tannenzäpfle 1) |
| davon von partybands24 oder oktoberfestbands24 | **0, auch im Gesamtbestand** |
| Technisches Feld `quelle` leer | 117 (91 %), wird kaum genutzt |
| Anfragen mit GCLID, gesamt | 1 |
| Anfragen mit UTM-Kampagne, gesamt | 1 |
| Angebote gesamt | 628 |
| Rechnungen gesamt | 92 |

### Saisonalität der Anfragen (letzte 36 Monate, 297 Anfragen)

| Jan | Feb | Mär | Apr | Mai | Jun | Jul | Aug | Sep | Okt | Nov | Dez |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 30 | 25 | 45 | 22 | 21 | 16 | 16 | 25 | 34 | 27 | 19 | 17 |

Januar bis März bringen 100 von 297 Anfragen (34 %). Technische Korrekturen sollten deshalb möglichst vor Januar live sein.

### Grenzen der Umsatzdaten

`gage_netto` ist für Verträge vor 2026 durchgehend 0. Deckungsbeiträge lassen sich daher erst ab 2026 und nur nach Klärung der Feldbedeutung berechnen. Bis dahin werden keine Margen genannt.

Die Felder `quelle`, `gclid`, `utm_campaign` und `utm_term` existieren bereits. Angebote sind über `anfrage_id` mit Anfragen verknüpfbar. Der Weg bis zur Buchung ist also im Datenmodell angelegt, wird aber kaum befüllt.
