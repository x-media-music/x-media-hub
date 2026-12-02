# Konzept: VIPS auf Seite 1 für „Partyband Stuttgart" (Maßnahme #7)

> Stand 24.11.2026. **A, B, C und D gebaut, nicht live.** Live-Skript `VIPS-Partyband-Stuttgart-LIVE.command`, Prüfauftrag `PRUEFAUFTRAG-Website-Session-VIPS-Partyband-Stuttgart-2026-11-24.md`.
> Grundlage: Google Search Console vips-partyband.de, 22.07.2025 bis 22.11.2026, Repo `website-vips-partyband` (Stand `2937362`).
> Positionierung laut Dirk: VIPS ist die Partyband für **Bierzelt, Volksfest und Stadtfest**. Firmenfeiern spielt VIPS auch, dafür ist aber Hofbräu die Hauptmarke.

## 1. Befund

### Die Nachfrage ist echt, kein Tracker

| Prüfpunkt | „partyband stuttgart" bei VIPS |
|---|---|
| Impressionen / Klicks in 16 Monaten | 2.160 / 19 |
| Saison | deutlich: Januar 262, April 247, Juli 70, Sommer 90–95 je Monat |
| Tageswerte | schwanken von 0 bis 41, nicht gleichförmig |
| Klicks | verteilt über das Jahr |

Anders als bei den Oktoberfest-Begriffen (siehe Korrektur in `06-KEYWORD-STRATEGIE.md`) suchen hier echte Menschen, mit einer Spitze in der Buchungszeit von Januar bis April.

### Die Position schwankt stark

| Zeitraum | Ø Position |
|---|---|
| Jul–Aug 2025 (noch alte WordPress-Seite) | 2 |
| Dez 2025 – Mai 2026 | 16–18 |
| Jul–Okt 2026 | 5–10, im Oktober 4,6 |
| Nov 2026 | 17,7 |

Fast alle Impressionen (2.000 von 2.160) gehen auf die Startseite. Seit Dezember 2025 hat VIPS genau in der wichtigsten Buchungszeit schlecht gestanden.

**Mögliche Ursache (Annahme):** Seit dem Umzug auf die neue Website zeigten alle Unterseiten per Canonical auf die Startseite. Das ist seit 24.11. behoben (Maßnahme #1). Ob Google die Seite deshalb jetzt besser bewertet, sehen wir frühestens ab 08.12.

### Weitere Begriffe

| Suchanfrage | Impressionen | Position | Einschätzung |
|---|---:|---:|---|
| partyband | 12.957 | 30,8 | großer Begriff, gehört eher zu partybands24, profitiert aber von einer starken Startseite |
| partyband volksfest | 141 | 16,0 | passt genau zur Positionierung |
| partyband kosten | 240 | 69,1 | Frage nach dem Preis, eine FAQ kann helfen |

### Die Startseite hat kaum Text

Die Startseite besteht vor allem aus Bildern, Video, Terminen und Social Media. Text steht nur im Hero, in einem kurzen Absatz über die Band und im Veranstalter-Block. Es fehlen ein Abschnitt, der ausdrücklich erklärt, warum VIPS **die** Partyband aus Stuttgart ist, Fragen und Antworten, Referenzen und konkrete Feste mit Namen. Titel und H1-Untertitel passen dagegen schon („Partyband aus Stuttgart · bekannt vom Cannstatter Wasen").

### ⚠️ Fund: Die Referenzen-Seite stimmt vermutlich nicht

`/referenzen` steht auf noindex („wird überarbeitet"), ist aber öffentlich erreichbar. Dort stehen Porsche, Daimler, Bosch, Allianz und MAHLE Formula Student, also **dieselbe Liste wie bei Hofbräu**. Wahrscheinlich ist sie beim Bau der Website von Hofbräu übernommen worden. Dirk sagt, VIPS habe deutlich weniger Firmenreferenzen. Das muss geklärt werden, bevor die Seite für Google geöffnet oder verlinkt wird.

## 2. Vorschlag

### A. Neuer Textabschnitt auf der Startseite: „Die Partyband aus Stuttgart"

Etwa 150–250 Wörter nach dem Band-Abschnitt, mit H2 und **nur echten Fakten**:
- seit über 20 Jahren, bekannt vom Cannstatter Wasen, offizielle „Die Neue 107,7"-Partyband (steht schon auf der Seite)
- Besetzung: zwei Sänger, eine Sängerin, vier Musiker (steht schon auf der Seite)
- Schwerpunkt Bierzelt, Volksfest und Stadtfest, dazu Firmenevents und Après-Ski
- Region: Stuttgart, Baden-Württemberg, buchbar deutschlandweit
- **[offen]** 3–6 konkrete Feste oder Zelte mit Namen, z. B. welches Zelt auf dem Wasen und welche Volks- und Stadtfeste regelmäßig gebucht sind
- Knöpfe zur Anfrage und zu den Terminen

### B. Kurze FAQ auf der Startseite (4–5 Fragen) mit FAQPage-Daten

Ausgewählt aus der bestehenden Veranstalter-FAQ und mit Bezug auf Stuttgart:
- Was kostet die VIPS Partyband? (bestehende Antwort, deckt „partyband kosten" ab)
- Wie viele Musiker? (7)
- Wo spielt ihr? (Festzelt, Volksfest, Stadtfest, Halle, Open Air)
- Wie weit reist ihr? (Heimat Stuttgart, deutschlandweit)
- Wie läuft die Buchung ab?

### C. Referenzen richtigstellen (nach Dirks Angaben)

Echte VIPS-Referenzen eintragen und die Seite danach auf index stellen. Auf der Startseite zeigen wir 4–8 davon als Kacheln, wie bei Hofbräu, und verlinken auf `/referenzen`. **Ohne Dirks Liste wird hier nichts gebaut.**

### D. Interne Links

Die Veranstalter-Seite verlinkt im Text mit „Partyband aus Stuttgart" auf die Startseite, dazu kommt im Footer ein kurzer Satz mit demselben Link. Keine künstlichen Links zwischen den eigenen Domains.

### E. Nicht ändern

- **Titel und Beschreibung der Startseite** sind schon gut. Änderungen würden die Messung nach der Canonical-Korrektur verwischen.
- **Hofbräu-Startseite:** Der Titel enthält weiter „Partyband", wie Dirk entschieden hat. Wir beobachten, ob sich Hofbräu und VIPS gegenseitig behindern. Hofbräu steht für „partyband stuttgart" auf 11,9.

## 3. Reihenfolge

1. **Jetzt:** A ohne die offenen Fest-Namen sowie B und D bauen. Das ist risikoarm, ohne Formular und ohne Datenbank. Nach Dirks Freigabe folgen Live-Skript und Prüfung durch die Website-Session wie bei Hofbräu.
2. **Wenn Dirk liefert:** Fest-Namen in A ergänzen, C umsetzen.
3. **Ab 08.12.:** Wirkung von Canonical und Text getrennt beobachten.

Aufwand: A, B und D ca. 2–3 Stunden. C hängt von Dirks Liste ab.

## 4. Messung

| Wann | Was | Ziel (Annahme, keine Garantie) |
|---|---|---|
| ab 08.12. | Position „partyband stuttgart" je Woche | stabil unter 10 |
| Jan–Apr 2027 (Buchungszeit) | Klicks auf „partyband stuttgart" | deutlich über den 3 Klicks pro Monat von 2026 |
| laufend | Anfragen im CRM über VIPS | mehr organische Anfragen |

## 5. Offene Fragen an Dirk

1. **Referenzen:** Ist die Liste auf `vips-partyband.de/referenzen` (Porsche, Daimler, Bosch …) für VIPS richtig oder von Hofbräu übernommen? Welche echten VIPS-Referenzen gibt es?
2. **Konkrete Feste:** Wo spielt VIPS regelmäßig, z. B. welches Zelt auf dem Cannstatter Wasen, welche Volks- und Stadtfeste?
3. **Fakten prüfen:** Stimmen „seit über 20 Jahren" und „offizielle Die Neue 107,7 Partyband" noch?
4. **Schwerpunkt:** Soll der Text Bierzelt, Volksfest und Stadtfest vorne nennen und Firmenevents nur am Rand?

## 6. Dirks Antworten (24.11.2026)

1. Die Referenzen auf `/referenzen` stimmen **nicht**, sie sind von Hofbräu übernommen.
2. VIPS spielt regelmäßig im Hofbräuzelt „Beim Benz" auf dem Cannstatter Wasen, beim Oktoberfest Leipzig, auf Stadtfesten und Open Airs.
3. „Seit über 20 Jahren" und „offizielle Die Neue 107,7 Partyband" stimmen.
4. Schwerpunkt Bierzelt, Volksfest und Stadtfest, Firmenevents nur am Rand: ja.

**Gebaut (Repo `website-vips-partyband`, Basis `2937362`, noch nicht gepusht):**
- **A:** Startseite, neuer Abschnitt „Die Partyband aus Stuttgart" nach dem Veranstalter-Block. Zwei Absätze, Schlagwort-Etiketten (Festzelt & Volksfest, Stadtfest, Open Air, Oktoberfest, Firmenevent) und Knöpfe zu Anfrage und Terminen. Deutsch und Englisch.
- **B:** Startseite, FAQ mit 5 Fragen (Kosten, Besetzung, Wo, Reiseweite, Buchungsablauf) und FAQPage-JSON-LD, Deutsch und Englisch. Die Antworten stammen aus der bestehenden Veranstalter-FAQ, neu ist nur „Wo spielt die VIPS Partyband?".
- **D:** Im Footer ist „die Partyband aus Stuttgart" jetzt ein Link auf die Startseite. Die Veranstalter-Seite hat unter der Einleitung den Link „Mehr über die Partyband aus Stuttgart →".
- **Unverändert:** Titel und Beschreibung der Startseite, Formulare, API, Datenbank, n8n.
- **Lokal geprüft:** `tsc` und Build ohne Fehler. Abschnitt, FAQ und FAQPage-Daten erscheinen auf DE und EN, die Links sind vorhanden, die Darstellung ist im Browser geprüft.

## 7. Referenzen (C): Entwurf aus dem CRM-Kalender

Gelesen aus `kalender` (Band-ID 25), nur vergangene und bestätigte Auftritte. Der Kalender reicht nur bis 2025 zurück. **Bitte von Dirk bestätigen, kürzen oder ergänzen**, erst danach wird gebaut.

| Kategorie | Veranstaltung | Jahre laut Kalender |
|---|---|---|
| Volksfest & Oktoberfest | Cannstatter Volksfest / Wasen (Hofbräuzelt „Beim Benz") | 2025, 2026 |
| | Stuttgarter Frühlingsfest | 2025, 2026 |
| | Oktoberfest Leipzig | 2025, 2026 |
| | Oktoberfest Hamburg | 2025 |
| | Badisches Oktoberfest Freiburg | 2025, 2026 |
| | Oktoberfest Dorsten | 2025, 2026 |
| | Frühlingswiesen Leipzig | 2026 |
| | Oktoberfest Boxberg | 2026 |
| Stadtfest & Open Air | Waldshuter Chilbi | 2025, 2026 |
| | Großes Rheinfest | 2026 |
| | Peter-und-Paul-Fest Bretten | 2025 |
| | Brunnenfest Winterbach | 2025 |
| | Finkwarder Karkmess Hamburg | 2026 |
| | Schützenfest Höxter-Lüchtringen | 2026 |
| Partys & Radio | „Die Neue 107,7"-Partys (u. a. Weinstadt, Grünmettstetten, Lichterfest) | 2025, 2026 |
| | Rutesheimer Partynacht, Partynacht Plüderhausen | 2025, 2026 |
| Sport & Firmen | Motocross-WM Aichwald | 2025, 2026 |
| | XXXLutz (Berlin, Hamburg, Essen, Flensburg, Wentorf) | 2025, 2026 |
| | Rothaus Brauerei (Streetfood) | 2025 |

**Vorschlag:** Die falsche Liste auf `/referenzen` durch diese ersetzen und die Seite danach für Google öffnen. Bis Dirk bestätigt, steht dort weiterhin die Hofbräu-Liste, die Seite ist aber auf noindex. **Frage an Dirk:** Soll die falsche Liste bis dahin sofort entfernt werden?

**Freigabe von Dirk:** „Referenzen passen so". Umgesetzt: `/referenzen` hat die neue Liste in 4 Kategorien, ist indexierbar und steht wieder im Menü und in der Sitemap. Die Startseite verlinkt mit „Wo wir schon gespielt haben" darauf. „Enzberg" ist bewusst nicht dabei, weil es nicht in der freigegebenen Liste stand. Bevor deployt wird, prüft die Website-Session.

## 8. Prüfung und Paket 2 (24.11.2026 abends)

Die Rückmeldung `RUECKMELDUNG-Pruefauftrag-VIPS-Partyband-Stuttgart-2026-11-24.md` lautet „OK zum Deploy" für Paket 1 (`VIPS-Partyband-Stuttgart-LIVE.command`).

Die Befunde außerhalb von Paket 1 sind als **Paket 2** gebaut: `VIPS-Altlasten-LIVE.command`, Prüfauftrag `PRUEFAUFTRAG-Website-Session-VIPS-Altlasten-2026-11-24.md`.
- `public/llms.txt` war die Hofbräu-Datei und ist jetzt durch eine echte VIPS-Fassung ersetzt.
- Das Gründungsjahr ist entfernt (Layout „seit 2005", JSON-LD `foundingDate: 2003`). **Dirk: VIPS wurde 1990 gegründet, das soll aber nicht genannt werden. „Seit über 20 Jahren" reicht.**
- Fanclub `/reservisten-club`: **Dirk sagt, einen VIPS-Fanclub gibt es nicht.** Die Seite enthält ein Formular und wird deshalb an Website- und CRM-Session übergeben, nicht von der SEO-Session stillgelegt.

**Live:** Paket 1 seit 24.11.2026, Commit `d2ad7d2`, live geprüft (Abschnitt, FAQPage, Referenzen indexierbar ohne Hofbräu-Kunden, Sitemap, Anfrage-Seite 200).

**Paket 2 live:** Commit `2c17fd5`, live geprüft (llms.txt ist VIPS, kein foundingDate und kein „seit 2005“). Paket 3 (Fanclub) liegt bei der CRM-Session.
