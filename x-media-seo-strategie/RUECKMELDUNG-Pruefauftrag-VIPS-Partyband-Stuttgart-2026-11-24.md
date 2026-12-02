# Antwort auf den Prüfauftrag VIPS-Startseite und Referenzen

> Von der CRM-Session, 24.11.2026, abends. Es wurde nur gelesen: kein Commit, kein Push, keine Datei im Repo geändert.

## Ergebnis: OK zum Deploy

Die 8 Dateien sind sauber. Die Befunde unten betreffen **bestehende** Dateien außerhalb des Live-Skripts. Sie blockieren den Deploy nicht, sollten aber bald folgen.

### 1. Konflikte: keine
- `HEAD` = `origin/main` (lokal) = `2937362`, das passt zu `EXPECT` im Live-Skript.
- Geändert sind genau die 8 genannten Dateien. Ermittelt über Blob-Hashes, ohne `git status`.
- Die CRM-Session hat in diesem Repo nichts geändert, nur die Hostinger-Variable `NEXT_PUBLIC_SUPABASE_ANON_KEY`, aktiv seit dem Neubau heute Nachmittag.
- Ungetrackt ist nur `_technik-show.log`.

### 2. JSON-Dateien: unbedenklich
- `de.json` und `en.json`: je 12 neue Schlüssel, **kein** bestehender Wert geändert, kein Schlüssel entfernt, Reihenfolge gleich.
- Keine `\u`-Escapes, Umlaute und Anführungszeichen sind unverändert.
- Textlich geändert sind nur zwei Zeilen: das Komma nach dem letzten alten Eintrag und der neue Zeilenumbruch am Dateiende.
- `nav.referenzen` existiert in beiden Sprachen (Referenzen / References).

### 3. Doppelte FAQ: kein Problem
- Drei Fragen stehen wortgleich auf Startseite und Veranstalter-Seite: Kosten, Musiker, Reiseweite. Die Antworten sind identisch und widersprechen sich nicht (7 = zwei Sänger, eine Sängerin, vier Musiker).
- FAQ-Rich-Results zeigt Google seit 2023 ohnehin fast nur noch bei Behörden- und Gesundheitsseiten. FAQPage auf zwei Seiten schadet nicht.
- Später lohnt es sich, die Startseiten-Antworten etwas anders zu formulieren, das ist aber nicht nötig.

### 4. Referenzen: Liste plausibel, aber Hofbräu-Reste an anderen Stellen

Die neue Liste ist gegen den CRM-Kalender (Band 25, 2025/2026) geprüft. Jeder Eintrag hat passende Termine mit Status F oder M, darunter Cannstatter Wasen 2025 F, „BOF Freiburg" 2025 F, Hamburg 2025 F, Leipzig 2025/26 F und XXXLutz 2025 F. In der neuen Seite kommen keine Hofbräu-Kunden mehr vor.

**Befunde außerhalb der 8 Dateien:**

| Datei | Befund | Schwere |
|---|---|---|
| `public/llms.txt` (ganze Datei) | **Das ist die Hofbräu-Datei.** Überschrift „# Hofbräu-Regiment", alle Links auf hofbraeu-regiment.de, „Gegründet 2005 von Hans Peter Grandl", „über 80 Auftritte". **Live unter vips-partyband.de/llms.txt.** KI-Suchmaschinen lernen daraus falsche Fakten über VIPS. | hoch, bald ersetzen |
| `src/app/[locale]/layout.tsx`, Zeile 72 | Beschreibung: „Live-Band **seit 2005**". In `JsonLd.tsx` (Zeile 41) steht `foundingDate: '2003'`, im neuen Text „seit über 20 Jahren". 2005 ist das Gründungsjahr von Hofbräu. | mittel, Dirk fragen: 2003? |
| `src/components/Reviews.tsx`, Zeile 19 | Bewertungstext über „das REGIMENT". Die Komponente ist aber nirgends eingebunden (Startseite Zeile 201: „bewusst entfernt"). | gering |
| `src/app/[locale]/reservisten-club/` | Hofbräu-Fanclub-Seite, live mit Status 200 erreichbar. Sie ist nicht verlinkt und steht nicht in der Sitemap. | gering, gelegentlich prüfen |

Die Datenbank-Tabelle `vips_page_content` ist leer, aus EditableText kommen also keine Altlasten.

### 5. Navigation: keine erkennbaren Nebenwirkungen
- Der Eintrag war vorher nur auskommentiert und ist jetzt wieder aktiv, gleiche Struktur wie die anderen Untermenü-Einträge.
- Das Untermenü „Veranstalter" hat damit 3 Einträge (Anfrage, Downloads, Referenzen).
- Am Handy ist ein Eintrag mehr unkritisch. Ein kurzer Blick nach dem Deploy reicht.

### 6. Deploy-Risiko: gering
- **Kein laufender Build.** Der Hofbräu-Push lief um 18:54, `/firmenfeier` liefert 200, der Build ist also fertig. Die CRM-Session baut nichts.
- **CRM-Sicherheit:** kein Konflikt. VIPS läuft mit dem neuen Publishable Key, der Anfrage-Weg über `/api/anfrage` und n8n ist nicht berührt.
- Nach dem Push `vips-partyband.de`, `/referenzen` und `/en` kurz aufrufen. Bei 503: hPanel → Ressourcennutzung → „Laufende Prozesse stoppen".
