# Domain-Inventar

> Messzeitpunkt: 23.11.2026, öffentliche HTTP-Abrufe und lokale Repos.
> Keywords sind noch Arbeitshypothesen und werden in der Analyse mit GSC-Daten geprüft.

## Aktive SEO-Domains

| Domain | Zweck und Zielgruppe | Technik | Repo | URLs in Sitemap | Messung auf Startseite | Vermutete Kernbegriffe |
|---|---|---|---|---|---|---|
| www.xmedia24.com | Agentur, individuelle Vermittlung; Firmen, Städte, Vereine | Next.js 16 | `x-media/website-xmedia24` | 24 | BeaconIQ, Google Ads Tag | Musikagentur Stuttgart, Band buchen |
| partybands24.de | Allgemeine Partyband-Suche | Next.js 16 | `x-media/website-partybands24` | 24 | BeaconIQ | Partyband buchen, Partyband + Stadt |
| oktoberfestbands24.de | Oktoberfest und Bierzelt | Next.js 16 | `x-media/website-oktoberfestbands24` | 28 | BeaconIQ | Oktoberfestband buchen, Bierzeltband |
| hofbraeu-regiment.de | Bandmarke, Buchung | Next.js 16 | `x-media/website-hofbraeu-regiment` | 50 | BeaconIQ, Google Ads Tag | Hofbräu Regiment, Oktoberfestband Stuttgart |
| vips-partyband.de | Bandmarke, Buchung | Next.js 16 | `x-media/website-vips-partyband` | 18 | BeaconIQ | VIPS Partyband, Partyband Stuttgart |
| tannenzaepfleparty.band | Bandmarke, Buchung | Next.js 16 | `Tannenzaepfle-Partyband/website-tannenzaepfle` | 16 | BeaconIQ | Tannenzäpfle Partyband |
| www.musiker-gesucht.com | Recruiting von Musikern, kein Buchungskanal | Next.js 16, eigenes Supabase | `musiker-gesucht` | 10 | BeaconIQ, Google Ads Tag | Sänger gesucht, Gitarrist gesucht |

Hosting und Deployment laufen laut Projektdoku über Hostinger. Die Details je Website werden vor einer Umsetzung im jeweiligen Projekt geprüft.

## Weiterleitungen und Nebendomains

| Domain | Befund | Einordnung |
|---|---|---|
| hofbraeu-regiment.com | leitet auf .de weiter | korrekt |
| www.tannenzaepfleparty.band | 301 auf Hauptdomain | korrekt |
| musiker-gesucht.com ohne www | leitet auf www weiter | korrekt |
| xmedia24.com ohne www | **200 statt 301** | Canonical zeigt korrekt auf www |
| www.partybands24.de | **200 statt 301** | Canonical zeigt korrekt auf Hauptdomain |
| www.oktoberfestbands24.de | **200 statt 301** | Canonical zeigt korrekt auf Hauptdomain |
| www.hofbraeu-regiment.de | **200 statt 301** | Canonical zeigt korrekt auf Hauptdomain |
| www.vips-partyband.de | **200 statt 301** | Canonical zeigt korrekt auf Hauptdomain |

## Nicht als eigenes SEO-Projekt führen

| Domain | Befund |
|---|---|
| **musiker-gesucht.de** | Fremde Werbe-/Verkaufsseite, nennt einen externen Domain-Verkaufskontakt. Keine Verbindung zu x-media gefunden. |
| tannenzaepfle.de | Leitet auf rothaus.de weiter, gehört zur Brauerei. |
| tannenzaepfle-partyband.de | Löst nicht auf. |

## Noch zu klären

- dirconi.com und dirconi-partner.com sind in BeaconIQ angelegt. Gehören sie in dieses Projekt?
- Weitere lokale Projekte (`Emily website`, `setlistmaker`) wurden nicht als x-media-Vermarktungsseiten bewertet.
- Tannenzäpfle sendet an BeaconIQ, steht aber nicht in der Site-Liste des Betriebshandbuchs vom 27.09.2026.

## Erste Einschätzung der Domain-Rollen

Die im Auftrag vorgeschlagene Rollenverteilung ist plausibel, mit einer Änderung: Die Musiker-Rolle liegt bei **musiker-gesucht.com**. Die Überschneidung bei „Oktoberfestband" zwischen oktoberfestbands24.de und hofbraeu-regiment.de sowie bei „Partyband Stuttgart" zwischen partybands24.de und vips-partyband.de wird mit GSC-Daten geprüft.
