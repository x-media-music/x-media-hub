# Maßnahmenplan

> **24.11.2026, CRM-Session:** Sicherheitsumbau Stufen 0 bis 4 erledigt, SEO-Arbeit kann weitergehen. Formulare bleiben bis Stufe 6 gesperrt. Details: `RUECKMELDUNG-CRM-Session-Sicherheit-2026-11-24.md`.
> Stand 23.11.2026. **Nichts davon ist umgesetzt.** Jede Maßnahme läuft nach Freigabe über das jeweilige Website-Projekt und dessen Regeln.
> Priorität = geschäftlicher Nutzen × Erfolgschance ÷ Aufwand, als Einschätzung. ⚡ = schnell und risikoarm.

## Priorisierte Maßnahmen

| # | Website / URL | Problem | Änderung | Nutzen | Aufwand | Abhängigkeit | Risiko | Erfolgskriterium |
|---|---|---|---|---|---|---|---|---|
| 1 ⚡ | vips-partyband.de, alle Unterseiten | Canonicals zeigen auf die Startseite, die Anfrage-Seite ist deshalb nicht indexiert | Eigene Canonical je Seite | hoch | 1–2 h | keine | gering | `/veranstalter/anfrage` indexiert |
|  | **Stand 24.11.2026** | ✅ **Live seit 24.11.2026**, Commit `2937362`. 32 Seiten mit eigener Canonical und hreflang je Sprache, Admin auf noindex. Live geprüft: 9 Stichproben korrekt. Offen: Anfrage-Seite in der GSC zur Indexierung einreichen, Erfolg ab ca. 08.12. prüfen. | | | | | | | |
| 2 | CRM + alle Anfrageformulare | „Anfrage über" zeigt die Homepage, aber nicht ob Google organisch, Ads oder direkt. Von den zwei Portalen steht keine Anfrage im CRM | Portal-Formulare prüfen, dann Kanal und Einstiegsseite ergänzen | sehr hoch | 0,5–1 Tag | Goldene Regel 13, Consent, Risiko-Dokument | mittel, Formulare sind kritisch | über 90 % neuer Formularanfragen mit Kanal |
| 3 | Google Ads | Conversion-Aktionen fehlerhaft | Beide Aktionen prüfen und reparieren | hoch | 2–4 h | Dirks Freigabe | mittel | Status „Aktiv", Testanfrage wird gezählt |
| 4 ⚡ | partybands24.de `/sitemap.xml` | 23 von 24 URLs leiten weiter, nur 12 Seiten sind indexiert | URLs mit Schrägstrich ausgeben, neu einreichen | mittel | 1 h | keine | gering | über 20 Seiten indexiert |
|  | **Stand 24.11.2026** | ✅ **Live seit 24.11.2026**, Commit `6301cc2`. Live geprüft: 24 von 24 Adressen mit Schrägstrich, alle 200 ohne Weiterleitung. Offen: Sitemap in der GSC neu einreichen, Indexierung ab ca. 08.12. prüfen (Ziel über 20 Seiten). | | | | | | | |
| 5 ⚡ | Hofbräu `/`, `/veranstalter` | Top-Positionen bei Oktoberfest-Suchen ohne Klicks | Ursache prüfen, Titel und Beschreibung testen | hoch | 2–3 h | keine | gering, Markenrankings beobachten | CTR bei „oktoberfestband stuttgart" über 5 % |
|  | **Stand 24.11.2026** | ⛔ **Zurückgestellt.** Die Impressionen ohne Klicks stammen sehr wahrscheinlich von einem automatischen Ranking-Tracker (täglich 1–2, keine Saison, 0 Klicks in 16 Monaten), siehe Korrektur in `06-KEYWORD-STRATEGIE.md`. Kein Titelproblem belegt, keine Änderung an der Website. | | | | | | | |
| 6 ⚡ | oktoberfestbands24.de, Städte Ulm, Nürnberg, Karlsruhe | Position 5–8, kaum Klicks | Titel, Beschreibung und lokalen Inhalt verbessern | mittel | 3–4 h | keine | gering | CTR über 3 % |
|  | **Stand 24.11.2026** | ⛔ **Zurückgestellt**, gleicher Befund wie #5. Lokalen Inhalt nur ausbauen, wenn echte Nachfrage belegt ist. | | | | | | | |
| 7 | vips-partyband.de | „partyband stuttgart" knapp hinter Seite 1 | Startseite und interne Links gezielt stärken | hoch | 0,5 Tage | nach #1 | gering | Position unter 8 |
|  | **Stand 24.11.2026** | ✅ **Paket 1 live seit 24.11.2026**, Commit `d2ad7d2` (erster Push scheiterte an einem GitHub-Serverfehler, zweiter Versuch ok). Textabschnitt und FAQ auf der Startseite, interne Links, echte Referenzen indexierbar. Live geprüft. Paket 2 (llms.txt, Gründungsjahr) live in `2c17fd5`. Paket 3 (Fanclub-Seite stilllegen) übernimmt die CRM-Session. Erfolg ab ca. 08.12. prüfen. Konzept: `KONZEPT-VIPS-Partyband-Stuttgart-2026-11-24.md`. | | | | | | | |
| 8 | partybands24.de `/firmenfeier/` | Viel Nachfrage, Position über 50 | Inhalt mit Referenzen, Ablauf, Preisen ausbauen | hoch | 1 Tag | echte Referenzen von Dirk | gering | Top 20 in 6 Monaten |
|  | **Stand 24.11.2026** | 🔎 **Befund korrigiert:** `/firmenfeier/` ist gar nicht indexiert (0 Impressionen). Die Firmenfeier-Suchen landen auf der Startseite (Position 54). Erst die Indexierung beantragen, dann Inhalt ausbauen. Kundenstimmen auf `/referenzen/` wirken erfunden, das klärt Dirk. Konzept: `KONZEPT-partybands24-Firmenfeier-2026-11-24.md`. | | | | | | | |
| 15 | hofbraeu-regiment.de `/firmenfeier` (neu) | Stärkste Firmenreferenzen, aber kaum Sichtbarkeit für Firmenfeier | Eigene Zielseite, Startseiten-Titel, interne Links | hoch | 3–4 h | keine | gering | Top 20 für „band für firmenfeier stuttgart" in 3 Monaten |
|  | **Stand 24.11.2026** | ✅ **Live seit 24.11.2026**, Commit `7b1a359`. Referenz-Kacheln (8 statt 5) live in `dbbf768`. Live geprüft: Seite 200, Titel, Canonical, Links von 3 Seiten, Sitemap, `/en/firmenfeier` 404. Offen: Indexierung in der GSC beantragen, Fotos und Kundenzitat nachliefern, Erfolg ab ca. 08.12. prüfen. Konzept: `KONZEPT-Hofbraeu-Firmenfeier-2026-11-24.md`. Enthält auch die Korrektur 7 Musiker / keine Bläser. | | | | | | | |
| 9 | oktoberfestbands24.de `/oktoberfestband-buchen/`, `/preise/` | Hauptseite schwach, Preisseite stark | Preisseite ausbauen und stärker verlinken | mittel | 0,5 Tage | keine | gering | mehr Klicks und Anfragen |
| 10 | xmedia24.com `/musikagentur` | 5.596 Impressionen bei Ø Position 38 | Inhalt und interne Links stärken | mittel | 0,5 Tage | keine | gering | Top 10 für „musikagentur" |
| 11 | Hochzeit | Nachfrage, aber keine Zielseite | Erst entscheiden, ob Hochzeiten gewünscht sind | offen | 1 Tag | Dirk | gering | Anfragen aus dieser Seite |
|  | **Stand 24.11.2026** | ⛔ **Entschieden: keine Hochzeits-Seite.** Dirk: Hochzeiten werden derzeit nicht beworben, es gibt dafür kein Produkt. | | | | | | | |
| 12 | Band-Websites EN | Englische Seiten mit deutschen Titeln | Metadaten übersetzen | gering | 2–3 h | keine | gering | keine Duplikate |
| 13 ⚡ | 5 Domains | www/non-www ohne 301 | 301 einrichten | gering | 1–2 h | Hosting prüfen | mittel | nur eine Variante erreichbar |
| 14 | Google Ads | Zwei Keywords ohne Conversion | Kontrollierter Pausentest | mittel | 1 h | nach #2 und #3 | gering | keine sinkenden Anfragen |

## Zeitplan

**Bis Weihnachten (erste 30 Tage):** #1, #4, #5, #6, Konzept für #2, Prüfung von #3. Ziel ist, vor der Anfragespitze von Januar bis März sauber aufgestellt zu sein.

**Bis Ende Februar 2027 (90 Tage):** #2 und #3 live, #7 bis #10 umgesetzt, Entscheidung zu Hochzeit, erster Monatsbericht.

**Bis Mai 2027 (6 Monate):** Erste Bewertung nach Quelle und Buchung, #14 als Test, Backlink-Analyse und gezielter Aufbau echter Referenzen.

**Bis November 2027 (12 Monate):** Vergleich über eine komplette Saison, Entscheidung über Ads-Szenario und über den Sinn der einzelnen Domains.

## Bewusst nicht empfohlen

- Massenhaft neue Stadtseiten
- Künstliche Verlinkung zwischen den eigenen Domains
- Ein Abo für ein SEO-Tool
- Kürzung der Ads, bevor die Messung funktioniert

## Sitemap-Stand aller Domains (geprüft 24.11.2026)

Alle 7 Sitemap-Dateien sind sauber, jede Adresse antwortet direkt mit 200, nichts leitet weiter.

| Domain | URLs | In der GSC eingereicht | Zuletzt von Google gelesen | Handlungsbedarf |
|---|---:|---|---|---|
| vips-partyband.de | 20 | `/sitemap.xml` **am 24.11.2026 erstmals eingereicht** (vorher nur die alte WordPress-`sitemap_index.xml` von 2020) | 24.11.2026, erfolgreich, 20 Seiten | ✅ erledigt. Alter Eintrag kann bei Gelegenheit raus |
| oktoberfestbands24.de | 28 | 24.11.2026 neu eingereicht | 24.11.2026, erfolgreich, 28 Seiten | ✅ erledigt (vorher 5 Monate nicht gelesen) |
| partybands24.de | 24 | 24.11.2026 (heute neu) | 22.06.2026 | erledigt, Google liest in den nächsten Tagen |
| hofbraeu-regiment.de | 51 | 06.07.2026 | 21.11.2026 | ok. Alte `sitemap_index.xml` (404) kann raus |
| www.xmedia24.com | 24 | 16.11.2026 | 16.11.2026 | ok |
| musiker-gesucht.com | 10 | 11.07.2026 | 22.11.2026 | ok |
| tannenzaepfleparty.band | 16 | 16.10.2026 | 24.11.2026 | ok |

Hinweis: Hostinger antwortet auf **gefälschte** Googlebot-Aufrufe (falsche IP) bei allen Domains mit 403. Der echte Googlebot kommt durch, wie die erfolgreichen Abrufe zeigen. Kein Handlungsbedarf.

## Ideen für nach dem 08.12.2026

- **partybands24: weitere Anlass-Seiten** (z. B. Stadtfest, Vereinsfest, Geburtstag/Jubiläum). oktoberfestbands24 hat 4 Anlass-Seiten mehr als partybands24. **Keine Hochzeit** (Entscheidung Dirk 24.11.2026). Erst angehen, wenn Google nach der neuen Sitemap mehr Seiten von partybands24 aufnimmt.

## Kundenstimmen (24.11.2026)

Die erfundenen Kundenstimmen auf partybands24 und oktoberfestbands24 sind entfernt (Referenzen, Startseite, Anfrage-Seite). Gebaut, Prüfauftrag `PRUEFAUFTRAG-Website-Session-Kundenstimmen-2026-11-24.md`, zwei Live-Skripte. **Offen:** Kennzahl „98 % zufriedene Kunden" ohne Quelle (Dirk). Echte Stimmen sammeln: siehe Vorschlag unten.

**Vorschlag echte Stimmen:** 3–5 Veranstalter (z. B. VR Bank, Porsche-Ansprechpartner, Fest-Organisatoren aus dem Kalender) um ein kurzes Zitat mit Namen/Firma und Freigabe bitten, zusammen mit der Hofbräu-Zitat-Anfrage. Die 4 Google-Bewertungen auf hofbraeu-regiment.de sind echt, aber Fan-Stimmen zur Band. Auf den Portalen nur mit klarer Kennzeichnung („Google-Bewertung zum Hofbräu-Regiment") verwendbar, nicht als Agentur-Kundenstimmen.

**Nachtrag 24.11.2026 abends:** Laut Prüf-Rückmeldung stand auf **jeder Stadtseite** beider Portale noch eine erfundene Stimme („Top-Beratung …", „— Veranstalter, {Stadt}"). Sie ist jetzt aus beiden Stadt-Vorlagen entfernt, und beide Live-Skripte nehmen `[bundesland]/[stadt]/page.tsx` mit. Neu gebaut, im HTML aller Seiten ist keine Stimme mehr. **Kennzahlen bleiben** (Dirk: 98 %, 50+, 2.500+ und 20+ stimmen).
Der 404-Auftrag (`website-oktoberfestbands24/UEBERGABE-404-firmenfeier.md`) ist im Code bereits erledigt (Commit `8cd62cb`). Die Stadtseiten verlinken nicht mehr auf `/firmenfeier/weihnachtsfeier` usw. Offen ist nur noch in der GSC „Fehler validieren" beim Grund 404.

**Live 24.11.2026:** partybands24 `27088ae`, oktoberfestbands24 `8792138`. Live geprüft: Start-, Referenzen-, Anfrage- und Stadtseiten (München, Stuttgart) antworten mit 200, keine Kundenstimme mehr.
