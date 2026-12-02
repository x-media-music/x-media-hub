# SEO-Audit, Teil 1: Technik

> Messzeitpunkt: 23.11.2026, nach den Website-Änderungen dieses Tages.
> Geprüft: alle 170 Sitemap-URLs der 7 Domains. Rohdaten: `daten/crawl-2026-11-23.json`.
> **Nicht geprüft:** tatsächliche Indexierung, Core Web Vitals, Mobildarstellung, Inhaltsqualität, Backlinks.

## Befunde nach Priorität

| Prio | Website | Befund | Beleg | Empfehlung | Aufwand |
|---|---|---|---|---|---|
| **P0** | vips-partyband.de | **16 von 18 Seiten nennen eine falsche Canonical-URL.** Fast alle zeigen auf die Startseite. Die Search Console führt 7 URLs als „Alternative Seite", darunter **`/veranstalter/anfrage`**, die damit nicht indexiert ist. `/band` ist trotz falscher Angabe indexiert, weil Google dort eine eigene Canonical wählt. | Live-HTML, Search Console; Ursache vermutlich `canonical: '/'` in `src/app/[locale]/layout.tsx:55` | Je Seite eine eigene Canonical setzen, wie bei Hofbräu | klein |
| erledigt | alle 7 | Testanfragen mit Googlebot-Kennung erhalten 403. **Kein Problem für den echten Googlebot:** Die Search Console meldet für VIPS, partybands24, oktoberfestbands24 und xmedia24 erfolgreiche Crawls zwischen 09.11. und 19.11.2026. Hofbräu, Tannenzäpfle und musiker-gesucht.com wurden nicht einzeln geprüft, liefern aber aktuelle Suchdaten. | URL-Prüfung | Keine Änderung nötig | – |
| P1 | partybands24.de | 23 von 24 Sitemap-URLs leiten per 308 weiter, weil der Schrägstrich am Ende fehlt | Sitemap gegen Live-Antwort | Sitemap-URLs mit Schrägstrich ausgeben | klein |
| P1 | hofbraeu-regiment.de, vips-partyband.de, tannenzaepfleparty.band | Englische Seiten tragen teils deutsche Titel und Beschreibungen (Hofbräu 20 Titelpaare, VIPS 5, Tannenzäpfle 3) | Crawl | Englische Metadaten ergänzen, Rechtsseiten nachrangig | mittel |
| P1 | oktoberfestbands24.de, partybands24.de | Regionen- und Anlassseiten sind dünn, etwa `/vereinsfest/` mit 182 und `/saarland/` mit 197 Wörtern | Crawl | Erst nach GSC-Daten entscheiden: ausbauen, zusammenlegen oder belassen | mittel |
| P2 | xmedia24, partybands24, oktoberfestbands24, musiker-gesucht.com | 74 von 86 Titeln sind länger als 60 Zeichen und werden evtl. gekürzt | Crawl | Nur Seiten mit Impressionen anpassen | klein |
| P2 | 5 Domains | Variante mit bzw. ohne www antwortet mit 200 statt 301 | HTTP-Test | 301 auf die Hauptvariante | klein |
| P2 | partybands24.de, oktoberfestbands24.de | `/kontakt/` wird intern nicht verlinkt | Crawl | Im Footer oder in der Navigation verlinken | klein |
| P2 | hofbraeu-regiment.de | `/veranstalter/technik`, `/veranstalter/show`, `/medien/musik`, `/medien/videos` ohne erkannten internen Link im Seiteninhalt | Crawl | Prüfen, ob die Links nur per JavaScript-Menü erscheinen | klein |
| P3 | xmedia24.com | Defekter Link `/kuenstler/@knallerbande` (404) | Crawl | Link korrigieren | klein |
| P3 | tannenzaepfleparty.band | 14 von 138 Bildern ohne Alt-Text | Crawl | Ergänzen | klein |

## Indexierung laut Search Console

| Domain | Indexiert | Nicht indexiert | davon Weiterleitung | davon 404 |
|---|---:|---:|---:|---:|
| hofbraeu-regiment.de | 39 | 93 | 68 | 6 |
| vips-partyband.de | 13 | 32 | 21 | 1 |
| oktoberfestbands24.de | 27 | 26 | 21 | 4 |
| partybands24.de | 12 | 9 | 6 | 2 |
| xmedia24.com (www) | 17 | 2 | 0 | 0 |

Weiterleitungen sind nach den Migrationen normal. Die stichprobenartig geprüften alten WordPress-Adressen von Hofbräu und VIPS leiten korrekt auf passende neue Seiten weiter, meist mit zwei Sprüngen. Die einzelnen 404-Adressen sind noch nicht geprüft.

## Was bereits gut ist

- Alle 170 URLs sind erreichbar, keine ist auf `noindex` gesetzt.
- Jede Seite hat genau eine H1 und eine Meta-Description.
- Strukturierte Daten sind syntaktisch gültig, wo vorhanden.
- hreflang ist bei den drei zweisprachigen Bandseiten vorhanden.
- Antwortzeiten lagen im Crawl unter 0,6 Sekunden.

## Einordnung

Die Wortzahlen enthalten Navigation und Footer und sind nur ein Hinweis. Eine dünne Seite ist erst dann ein Problem, wenn sie für ein wirtschaftlich relevantes Keyword ranken soll.
