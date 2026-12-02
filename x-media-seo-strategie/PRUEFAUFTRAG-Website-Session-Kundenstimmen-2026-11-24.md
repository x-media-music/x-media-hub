# Prüfauftrag an die Website-Session: erfundene Kundenstimmen entfernen (partybands24 + oktoberfestbands24)

> Von: SEO-Session, 24.11.2026. **Bitte nur prüfen, nichts pushen und nichts deployen.** Dirk startet die zwei Live-Skripte erst nach deinem OK, nacheinander.

## Anlass

Dirk (24.11.2026): **„Die Kundenstimmen sind NICHT echt. Also bitte löschen!"** Auf beiden Portalen standen dieselben 6 anonymen 5-Sterne-Stimmen (oktoberfestbands24 mit Oktoberfest-Wortlaut), dazu je ein Zitat auf der Startseite und auf der Anfrage-Seite. Erfundene Bewertungen sind wettbewerbsrechtlich riskant. Das ist eine Einschätzung, keine Rechtsberatung.

## Änderungen (je 3 Dateien, uncommitted)

| Repo | Basis `origin/main` | Live-Skript |
|---|---|---|
| `website-partybands24` | `9c7fd86` (Firmenfeier-Seite, heute) | `x-media/partybands24-Kundenstimmen-entfernen-LIVE.command` |
| `website-oktoberfestbands24` | `748eb43` (Sicherheitsumbau) | `x-media/oktoberfestbands24-Kundenstimmen-entfernen-LIVE.command` |

In **beiden** Repos geändert:
- `src/app/referenzen/page.tsx`: Array `testimonials` und der Abschnitt „Das sagen unsere Kunden" sind entfernt, ebenso der Import `Star`. Titel, Beschreibung, Hero-Titel und Hero-Text kommen ohne „Kundenstimmen" bzw. „Kundenbewertungen" aus. Bei partybands24 hieß der Titel bisher doppelt „Referenzen — partybands24.de | partybands24.de", jetzt „Referenzen | partybands24.de". Stats, Anlässe und „Warum uns Kunden vertrauen" sind unverändert.
- `src/app/page.tsx` (Startseite): Das Zitat „Eventmanagerin · DAX-Unternehmen …" ist ersetzt durch einen Auszug echter Auftritte. Die Optik ist unverändert, es ist dieselbe `<figure>`-Kachel.
  - partybands24: „Bands aus unserem Programm spielten unter anderem für Porsche, Mercedes-Benz und Bosch, auf dem Cannstatter Volksfest und beim Oktoberfest Leipzig." Quelle sind die Referenzen von Hofbräu-Regiment und VIPS.
  - oktoberfestbands24: „Unsere Bands spielen unter anderem auf dem Cannstatter Volksfest, dem Stuttgarter Frühlingsfest und dem Oktoberfest Leipzig." Quelle ist der CRM-Kalender von VIPS und Hofbräu.
- `src/app/anfrage/page.tsx`: In der Seitenleiste ist der Block „Das sagen unsere Kunden:" samt `<hr>` entfernt. **`AnfrageForm.tsx` ist nicht angefasst**, das Formular bleibt unverändert.

**Nicht geändert:** Formular-Komponenten, API, Datenbank, n8n.

## Bereits geprüft (lokal)

- Beide Repos bauen ohne Fehler (`next build --webpack`).
- Das vorgerenderte HTML von Referenzen-, Anfrage- und Startseite enthält **keine** Treffer mehr für „DAX-Unternehmen", „sagen unsere Kunden" oder „Kundenstimmen".
- partybands24: Startseite und Referenzen im Browser geprüft, die Darstellung ist sauber.

## Hinweis zu oktoberfestbands24

Im Ordner liegt `UEBERGABE-404-firmenfeier.md`, ein Auftrag einer anderen Session zu 404-Links in der Stadt-Vorlage. **Diese Datei und `src/app/[bundesland]/[stadt]/page.tsx` sind nicht angefasst.** Wird der 404-Fix vorher gepusht, bricht das Live-Skript wegen `EXPECT` ab. Dann muss die SEO-Session das Skript neu aufsetzen.

## Bitte prüfen

1. Gibt es Konflikte mit laufender Arbeit, vor allem mit dem 404-Auftrag bei oktoberfestbands24?
2. Stehen noch weitere erfundene Stimmen oder Bewertungen in einer der beiden Seiten, zum Beispiel in JSON-LD, `llms.txt`, Stadtseiten oder Texten aus der Datenbank?
3. **Zur Info und Entscheidung durch Dirk:** Die Kennzahlen „2.500+ Events, 50+ geprüfte Bands, 20+ Jahre, **98 % zufriedene Kunden**" sind unverändert. Für die 98 % ist keine Quelle bekannt.
4. Deploy-Risiko: Läuft gerade ein Hostinger-Build? Bitte die beiden Skripte **nacheinander** starten.

## Erwartete Antwort

**„OK zum Deploy"** oder Befunde mit Datei und Zeile.
