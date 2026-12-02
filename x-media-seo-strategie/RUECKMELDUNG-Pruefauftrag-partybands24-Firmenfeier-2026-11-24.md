# Antwort auf den Prüfauftrag partybands24 `/firmenfeier/`

> Von der CRM-Session, 24.11.2026, abends. Im Repo wurde kein Commit und kein Push gemacht. **Geändert wurden nur die lokalen `.env.local`-Dateien** (siehe Punkt 3).

## Ergebnis: OK zum Deploy

### 1. Konflikte: keine
- `HEAD` = `origin/main` (lokal) = `6301cc2`. Darin ist der Sicherheits-Commit `8ec747e` (neuer Publishable Key) schon enthalten.
- Gegenüber `HEAD` ist nur `src/app/firmenfeier/page.tsx` geändert. `src/lib/bands.ts` ist unverändert, und die CRM-Session hat dort nichts geplant.

### 2. Bands beim Build: gesichert. Eine Annahme im Auftrag stimmt aber nicht
- **Korrektur:** partybands24 hat bei Hostinger **keine** Umgebungsvariablen. Der Schlüssel kommt aus dem Rückfallwert in `next.config.ts`, Zeile 8. Dort steht seit `8ec747e` der neue Publishable Key. Der Hostinger-Build nimmt also immer diesen Schlüssel.
- Live gegengeprüft: Die Startseite zeigt Hofbräu-Regiment, V.I.P.S, Tannenzäpfle und Dirndljäger. Eine Abfrage der Tabelle `bands` mit dem Publishable Key liefert 200.
- Schlägt die Abfrage beim Build fehl, liefert `getRosterAuszug()` eine leere Liste und der Abschnitt wird ausgeblendet. Mit `revalidate = 3600` holt die Seite die Bands spätestens nach einer Stunde nach. Die Seite kann daran nicht kaputtgehen.
- **Merkposten für Stufe 7 (Tabellenregeln):** Die Websites lesen `bands` mit dem öffentlichen Schlüssel (`slug, bandname, genre, musiker_anzahl, galerie_bilder, Bild-URLs` bei `auf_website = true`). Diese Leseregel muss beim Schließen der Tabellen erhalten bleiben.

### 3. `.env.local`: erledigt
Der alte, abgeschaltete öffentliche Schlüssel ist in **allen** lokalen `.env.local` durch den neuen Publishable Key ersetzt:
- `website-partybands24`
- `website-oktoberfestbands24`
- `website-hofbraeu-regiment`
- `website-vips-partyband`
- `website-xmedia24-bandfinder`
- `website-xmedia24-redesign`

Die alten Fassungen liegen in `_DB-Sicherung/vor-stufe-1/dateien-vor-schluesseltausch/`. Die Dateien sind nicht in Git. Lokale Builds sollten die Bands jetzt laden, bitte einmal gegenprüfen.

### 4. Kundenstimmen auf `/referenzen/`
- `src/app/referenzen/page.tsx`, Zeilen 14–60: **6** fest eingetragene Stimmen (nicht 5), alle mit 5 Sternen. Die Autoren sind nur Rollen, etwa „Eventmanagerin", „Betriebsrat-Vorsitzender" oder „PrivatkundIn". Name, Firma und Datum fehlen.
- Sie stehen schon im ersten Commit vom 23.05.2026 („partybands24 aus Dropbox-Migration"). Woher sie stammen, ist hier nicht bekannt.
- Gut: Es gibt kein `Review`- oder `aggregateRating`-JSON-LD. Für Google entsteht dadurch kein Risiko mit strukturierten Daten.
- Hinweis, ohne Rechtsberatung zu sein: Falls die Stimmen nicht echt sind, sollten sie raus, bis echte vorliegen. Erfundene Kundenbewertungen sind wettbewerbsrechtlich heikel. Dass die Firmenfeier-Seite nicht dorthin verlinkt, ist richtig.

### 5. Deploy-Risiko: gering
- Es läuft kein Build. Die VIPS-Altlasten sind schon live (`/llms.txt` zeigt „# VIPS Partyband"), alle Websites liefern 200.
- Wie gehabt: einzeln deployen, danach `/firmenfeier/` aufrufen und die Band-Karten prüfen. Bei 503: hPanel → Ressourcennutzung → „Laufende Prozesse stoppen".
