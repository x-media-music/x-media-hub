# Antwort auf den Prüfauftrag „erfundene Kundenstimmen entfernen"

> Von der CRM-Session, 24.11.2026, abends. Es wurde nur gelesen: kein Commit, kein Push, keine Datei geändert.

## Ergebnis: die 3 Dateien je Repo sind OK. **Aber es fehlt eine erfundene Stimme auf allen Stadtseiten.**

### 1. Konflikte
- **partybands24:** `HEAD` = `origin/main` (lokal) = `9c7fd86`, das passt zu `EXPECT`. Geändert sind genau `src/app/anfrage/page.tsx`, `src/app/page.tsx` und `src/app/referenzen/page.tsx`.
- **oktoberfestbands24:** `HEAD` = `origin/main` (lokal) = `748eb43`, das passt zu `EXPECT`. Geändert sind genau dieselben 3 Dateien. Der 404-Auftrag (`UEBERGABE-404-firmenfeier.md`) ist **noch nicht umgesetzt**, `[bundesland]/[stadt]/page.tsx` ist unverändert. Siehe Befund unten, er betrifft genau diese Datei.

### 2. Weitere erfundene Stimmen: **ein Fund, in beiden Repos, live auf jeder Stadtseite**

| Datei | Zeilen | Inhalt |
|---|---|---|
| `website-partybands24/src/app/[bundesland]/[stadt]/page.tsx` | ca. 259–274 (Block `{/* Referenz */}`) | 5 Sterne und „Top-Beratung und eine großartige Band. Unsere Firmenfeier war ein voller Erfolg!" mit Zeile „— Veranstalter, {city.stadt}" |
| `website-oktoberfestbands24/src/app/[bundesland]/[stadt]/page.tsx` | ca. 256–271 (gleicher Block) | gleich |

Der Block ist live, zum Beispiel auf `partybands24.de/bayern/muenchen/` und `oktoberfestbands24.de/baden-wuerttemberg/stuttgart/`. Weil der Ort eingesetzt wird, sieht es so aus, als stamme in **jeder Stadt** ein eigener Veranstalter-Kommentar. Das ist besonders heikel.

**Empfehlung:**
- Den ganzen `<div className="border-t …">`-Block mit dem Kommentar `{/* Referenz */}` in beiden Stadt-Vorlagen entfernen und in die beiden Pakete aufnehmen. Dafür die Datei im Live-Skript bei `git add` ergänzen.
- `Star` wird danach in dieser Datei nicht mehr gebraucht, den Import also entfernen. `tsc` meldet unbenutzte Importe nicht als Fehler, ein Linter vielleicht.
- **oktoberfestbands24:** Dieselbe Datei ist Ziel des 404-Auftrags. Am besten beides in **einem** Commit erledigen, oder den 404-Fix erst danach auf den neuen Stand setzen. Sonst bricht ein `EXPECT` ab.

Sonst keine Treffer:
- Kein `Review`-, `aggregateRating`- oder `ratingValue`-JSON-LD.
- Keine `llms.txt` in beiden Repos.
- Die übrigen `Star`-Verwendungen in `firmenfeier`, `fuer-bands` und `oktoberfestband-buchen` sind nur Symbole, keine Bewertungen.
- `ueber-uns` erwähnt „Bewertungssystem" nur im Vergleich mit anderen Portalen, unbedenklich.
- Die Stadttexte im Code sind ohne Zitate.

### 3. Kennzahlen (zur Info für Dirk)
- **„98 % zufriedene Kunden"** steht in beiden Repos zweimal: `src/app/page.tsx` (partybands24 Zeile 115, oktoberfestbands24 Zeile 136) und `src/app/referenzen/page.tsx` Zeile 35. Eine Quelle ist nicht bekannt. Vorschlag: ersetzen, etwa durch „Angebot in 24–48 h", oder belegen.
- **„50+ geprüfte Bands":** Im CRM stehen derzeit **42** Bands, davon 13 mit `auf_website`. Bitte mit Dirk abgleichen.
- **„2.500+ Events" und „20+ Jahre"** sind aus dem CRM nicht prüfbar, die Termine dort reichen nur bis Februar 2025 zurück. Ältere Daten liegen in Ninox.

### 4. Neue Texte auf den Startseiten: belegt
- partybands24: Porsche, Mercedes-Benz und Bosch stimmen mit `hofbraeu_referenzen` überein, Cannstatter Volksfest und Oktoberfest Leipzig mit dem VIPS-Kalender.
- oktoberfestbands24: Cannstatter Volksfest, Stuttgarter Frühlingsfest und Oktoberfest Leipzig stimmen mit dem VIPS- und Hofbräu-Kalender überein.

### 5. Deploy-Risiko: gering
- Es läuft kein Build. Die partybands24-Firmenfeier-Seite ist schon live mit dem neuen Inhalt, beide Portale liefern 200.
- Die zwei Skripte **nacheinander** starten. Zwischendurch den ersten Build abwarten, also die Seite aufrufen. Bei 503: hPanel → Ressourcennutzung → „Laufende Prozesse stoppen".

## Nachtrag: Entscheidung Dirk (24.11.2026, 20:41)
- **„98 % zufriedene Kunden“: bleibt stehen.** Nicht ändern.
- **„50+ geprüfte Bands“: stimmt** (weitere Kontakte außerhalb des CRM). Nicht ändern.
- **„2.500+ Events“ und „20+ Jahre“: stimmen.** Nicht ändern.
- Damit bleibt nur der Befund aus Punkt 2 offen: die erfundene Stimme auf den Stadtseiten (`[bundesland]/[stadt]/page.tsx`) entfernen. Bei oktoberfestbands24 zusammen mit dem 404-Auftrag umsetzen.
