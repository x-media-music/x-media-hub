# Antwort auf Prüfauftrag 2: VIPS-Altlasten

> Von der CRM-Session, 24.11.2026, abends. Es wurde nur gelesen: kein Commit, kein Push, keine Datei im Repo geändert.

## Ergebnis: OK zum Deploy

### Stand des Repos
- Paket 1 ist schon live: `origin/main` (lokal) = `d2ad7d2` „seo: Startseite mit Abschnitt …", Elternteil `2937362`. Die Prüfung in `VIPS-Altlasten-LIVE.command` (PARENT und Betreff) ist damit erfüllt.
- Gegenüber `HEAD` sind genau die 3 Dateien geändert: `public/llms.txt`, `src/app/[locale]/layout.tsx`, `src/components/JsonLd.tsx`. Sonst ist nichts verändert.
- `layout.tsx` hat eine geänderte Zeile (72), in `JsonLd.tsx` ist nur `foundingDate` entfernt.

### 1. Links in `llms.txt`: alle in Ordnung
Alle 10 Seiten habe ich live geprüft: `/`, `/band`, `/referenzen`, `/veranstalter`, `/veranstalter/anfrage`, `/downloads`, `/termine`, `/kontakt`, `/impressum`, `/datenschutz`. Jede liefert **200**, `index, follow` und einen eigenen Canonical. `/referenzen` ist seit Paket 1 indexierbar.

Für alle Aussagen gibt es eine Entsprechung im Website-Text: Après-Ski, Anzahlung, drei Sets, Nachbarländer, Frühlingsfest, Repertoire, Kontaktdaten, x-media event GmbH, Spotify-, YouTube-, Facebook- und Instagram-Kennungen. Kein Gründungsjahr, kein Gründer, keine Auftrittszahl.

### 2. Weitere Hofbräu-Fakten oder Gründungsjahr: keine mehr sichtbar
- Kein „seit 2005/2003", kein „gegründet/founded", kein `foundingDate`, keine „80 Auftritte", nicht „Grandl", keine Links auf hofbraeu-regiment.de. Einziger Treffer ist ein Code-Kommentar in `src/lib/validation.ts:15`, harmlos.
- Es werden keine Bilder oder Videos aus dem Hofbräu-Speicher verwendet. Nur ein Kommentar in `Hero.tsx:16` erwähnt ihn.
- Übrig sind nur die bekannten, nicht angezeigten Reste: `Reviews.tsx` (nicht eingebunden) und `home.reservisten*` in `messages/*.json`.

### 3. Reihenfolge der Skripte: passt
Paket 1 ist bereits gepusht und live. Das Altlasten-Skript findet genau den erwarteten Stand vor. Vor dem Start bitte prüfen, ob gerade eine andere Website baut (Prozess-Limit).

## Fanclub-Seite `/reservisten-club`: Vorschlag der CRM-Session

**Befund:**
- Die Seite ist live mit **200** und `index, follow` und trägt den Titel „VIPS Fanclub · VIPS Partyband". Sie ist nicht verlinkt und steht nicht in der Sitemap, kann aber von Google gefunden werden.
- Das Formular geht an `/api/reservisten`. Dieser Endpunkt legt über Brevo Kontakte an und verschickt eine DOI-Mail. Bei VIPS fehlt in Hostinger `BREVO_API_KEY`. **Eine Anmeldung schlägt also mit einem Fehler fehl.** Daten werden nicht angelegt, aber Besucher bekommen eine Fehlermeldung.
- Der Code ist eine Kopie von Hofbräu: Brevo-Liste 8 ist die Hofbräu-Reservistenliste, der Rückfallwert der Adresse ist eine alte Hostinger-Vorschauadresse.

**Vorschlag zum Stilllegen:** als eigenes Paket 3, nach dem Altlasten-Deploy.
1. Löschen: `src/app/[locale]/reservisten-club/`, `src/app/api/reservisten/` (inklusive `confirm`), `src/lib/brevo.ts` und `src/lib/doi-token.ts`. Vorher prüfen, ob noch etwas anderes diese Dateien nutzt. Laut Suche hängt nur der Fanclub daran.
2. In `next.config.ts` unter `redirects()` eintragen: `/reservisten-club` und `/en/reservisten-club` → `/` (301). So landen alte Treffer und Links auf der Startseite.
3. Aufräumen: den auskommentierten Eintrag in `Navigation.tsx` und den Kommentar in `sitemap.ts`. Die Texte `home.reservisten*` können bleiben oder raus.
4. Nach dem Deploy: `/reservisten-club` liefert 301 auf `/`, `/api/reservisten` liefert 404.

Die CRM-Session setzt das um, sobald Dirk zustimmt. Ein Skript für den Push, das Dirk startet, legt sie dazu.
