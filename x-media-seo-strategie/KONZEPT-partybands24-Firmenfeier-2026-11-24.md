# Konzept: partybands24 `/firmenfeier/` (Maßnahme #8)

> Stand 24.11.2026. **A–D gebaut, nicht live.** Live-Skript `partybands24-Firmenfeier-LIVE.command`, Prüfauftrag `PRUEFAUFTRAG-Website-Session-partybands24-Firmenfeier-2026-11-24.md`.
> Grundlage: Google Search Console partybands24.de (06.04.–22.11.2026), Indexierungsbericht, Repo `website-partybands24` (Stand `6301cc2`), Live-Seite.

## 1. Befund

### Die Seite ist gar nicht bei Google

| Prüfpunkt | Ergebnis |
|---|---|
| Impressionen von `/firmenfeier/` seit April | **0**. Die Seite taucht in keiner Suche auf |
| Indexierungsbericht | 12 Seiten indexiert. `/firmenfeier/` steht weder unter den indexierten noch unter den ausgeschlossenen Seiten |
| Interne Links | Die Startseite verlinkt viermal korrekt auf `/firmenfeier/` |
| Sitemap | enthielt bis heute nur weiterleitende Adressen, seit 24.11. repariert (Maßnahme #4) |

Die Annahme im Maßnahmenplan („Position über 50") war deshalb falsch. Nicht die Firmenfeier-Seite steht schlecht, sondern es steht nur die **Startseite** schlecht. Für Firmenfeier-Suchen kommt sie auf 2.254 Impressionen bei Position 54,5. Insgesamt hat partybands24 seit April 2.760 Firmenfeier-Impressionen und 0 Klicks.

Auch sonst ist die Domain noch schwach: Nur 12 Seiten sind indexiert, im Schnitt steht sie auf Position 48, in 7 Monaten gab es 25 Klicks. Google crawlt eine junge Domain mit wenig Vertrauen langsam.

### Die Seite hat wenig eigenen Inhalt

Die Seite enthält vier Anlass-Kacheln, allgemeine Gründe für Live-Musik, einen Beispiel-Ablauf und eine Städteliste. Es fehlen **konkrete Bands**, **Preise** (die es auf `/preise/` schon gibt), **Referenzen**, **FAQ** und ein Grund, warum man gerade hier bucht. Damit unterscheidet sie sich kaum von hunderten ähnlicher Agenturseiten.

### ⚠️ Fund: Kundenstimmen auf `/referenzen/`

Auf `partybands24.de/referenzen/` stehen 5 Bewertungen mit 5 Sternen, alle anonym, etwa „Eventmanagerin, DAX-Unternehmen, Stuttgart" oder „Geschäftsführer, Mittelständiges Unternehmen, München". Sie lesen sich wie Platzhalter. **Sind sie nicht echt, müssen sie weg.** Erfundene Kundenbewertungen sind nach dem UWG unzulässig und abmahnfähig. Das ist meine Einschätzung, keine Rechtsberatung. Bis Dirk das klärt, verlinke ich nicht zusätzlich auf diese Seite.

## 2. Rolle gegenüber Hofbräu

| Seite | Absicht |
|---|---|
| hofbraeu-regiment.de/firmenfeier | „Diese eine Band", mit Konzern-Referenzen |
| partybands24.de/firmenfeier/ | „Bands vergleichen und auswählen", mit Preisspannen und mehreren Bands aus dem x-media-Programm |

Die Hofbräu-Kachel auf partybands24 darf auf die Hofbräu-Firmenfeier-Seite verlinken. Das ist eine echte Empfehlung für den Leser und keine künstliche Linkkette.

## 3. Vorschlag

### Schritt 0, sofort und ohne Code: Indexierung beantragen

Dirk beantragt in der GSC für `https://partybands24.de/firmenfeier/` die Indexierung und reicht die Sitemap neu ein (steht schon auf seiner Liste). Das ist der größte Hebel, denn eine Seite, die Google nicht kennt, kann nicht ranken.

### A. Bands für Firmenfeiern (neuer Abschnitt)

3–4 Bands aus dem bestehenden Roster als Karten. Die Daten kommen live aus dem CRM über die vorhandene Funktion in `src/lib/bands.ts`. Jede Karte zeigt Bild, Name, Besetzung und Musikrichtung, dazu einen Satz, wofür die Band bei Firmenfeiern steht, und einen Knopf „Für Firmenfeier anfragen".
- **[offen]** Welche Bands und in welcher Reihenfolge? Vorschlag: Hofbräu-Regiment (Konzern-Referenzen, Link auf `/firmenfeier` der Bandseite), VIPS, dazu 1–2 weitere aus der Auswahl.

### B. Preisrahmen für Firmenfeiern

Übernommen aus `/preise/`, damit die Zahlen einheitlich bleiben: kleine Besetzung ab 2.000 €, 4–5 Musiker 3.500–5.000 €, Top-Liveband 5.000–10.000 €, DJ-Zusatz ab 1.200 €. Dazu ein Link auf `/preise/`. Damit beantwortet die Seite die wichtigste Frage, nämlich was das kostet.

### C. FAQ für Firmen mit FAQPage-Daten (5–6 Fragen)

Was kostet eine Band für eine Firmenfeier? Wie lange spielt die Band? Gibt es ruhige Musik zum Essen und danach Party? Was müssen wir stellen? Wie weit im Voraus buchen? Wie läuft die Buchung ab? Die Antworten stammen nur aus Angaben, die schon auf den Seiten stehen.

### D. Kleinere Korrekturen

- Der Beispiel-Ablauf nennt „3 Sets à 45 Min". Die x-media-Bands spielen laut ihren Seiten 3 Sets à 75 Minuten. **[offen]** Ist 45 Minuten für die Agentur allgemein richtig?
- Titel und Beschreibung bleiben, sie passen. Ergänzt wird höchstens „Liveband" („liveband für firmenfeier", 200 Impressionen).

### Nicht ändern

Anfrageformular, Datenbank, n8n. Die Seite verlinkt nur auf `/anfrage/`.

## 4. Reihenfolge

1. **Schritt 0:** Dirk beantragt die Indexierung, sofort.
2. **Kundenstimmen klären:** Dirk sagt, ob sie echt sind. Wenn nicht, entfernen wir sie als eigenes kleines Paket.
3. **A–D bauen**, danach Prüfauftrag an die Website-Session und Live-Skript, wie bei Hofbräu und VIPS.

Aufwand: A–D etwa 3–4 Stunden.

## 5. Messung

| Wann | Was | Ziel (Annahme) |
|---|---|---|
| nach 1–2 Wochen | `/firmenfeier/` indexiert | ja |
| nach 6–8 Wochen | Impressionen auf `/firmenfeier/` selbst statt auf der Startseite | erste Hunderte |
| nach 6 Monaten | Position „band für firmenfeier" | Top 20 (Maßnahmenplan) |

## 6. Offene Fragen an Dirk

1. **Kundenstimmen auf `/referenzen/`:** echt oder Platzhalter?
2. **Bands auf der Firmenfeier-Seite:** welche 3–4 und in welcher Reihenfolge?
3. **Darf die Hofbräu-Karte auf `hofbraeu-regiment.de/firmenfeier` verlinken?**
4. **Set-Länge:** Stimmt „3 Sets à 45 Minuten" für die Agentur allgemein, oder lieber „3 Sets à 60–75 Minuten"?

## 7. Dirks Antworten und Umsetzung (24.11.2026)

1. **Bands:** die ersten 4 aus dem CRM, also die ersten 4 Einträge der Startseiten-Auswahl: Hofbräu-Regiment, V.I.P.S., Tannenzäpfle, Dirndljäger.
2. **Kein Link auf andere Domains.** Dirk will, dass der Interessent auf partybands24 bleibt. Deshalb gibt es auch **keine 1:1-Kopie** der Hofbräu-Seite, das wäre doppelter Inhalt. Stattdessen bekommen die Karten einen kurzen Firmenfeier-Hinweis in eigenen Worten, und der Knopf führt zu `/anfrage/`. Eigene Band-Profilseiten auf partybands24 sind als Idee für später notiert.
3. **Set-Länge:** unverbindlich formuliert („in mehreren Sets", „Länge stimmen wir individuell ab").

**Offen:** Kundenstimmen auf `/referenzen/` (echt oder Platzhalter?). Nicht beantwortet, bleibt Dirks Entscheidung.

**Fund:** `website-partybands24/.env.local` enthält noch den alten, abgeschalteten Supabase-Schlüssel. Lokal lädt die Seite deshalb keine Bands. Die Website ist nicht betroffen, sie nutzt in Hostinger den neuen Schlüssel. Das gehört zur CRM-Session.

**Prüfung:** `RUECKMELDUNG-Pruefauftrag-partybands24-Firmenfeier-2026-11-24.md`, Ergebnis „OK zum Deploy". Die CRM-Session hat den lokalen Schlüssel in allen `.env.local` getauscht. Danach erneut gebaut: Die 4 Band-Karten erscheinen lokal korrekt, auch die Firmenfeier-Hinweise. Kundenstimmen: Es sind 6 (nicht 5), sie stammen aus der Dropbox-Migration vom 23.05.2026, Herkunft unbekannt. Entscheidung bei Dirk.

**Live:** Commit `9c7fd86`, live geprüft: 4 Band-Karten, Preise, FAQPage, Startseite und Anfrage antworten mit 200. Die Sitemap enthält `/firmenfeier/`, **Google hat sie aber zuletzt am 22.06.2026 gelesen**. Neu einreichen ist der nächste Schritt.

**Sitemap neu eingereicht:** 24.11.2026 in der Search Console, mit Dirks Freigabe („Ja, einreichen"). Status: eingereicht am 24.11.2026, zuletzt gelesen noch 22.06.2026. Google liest die Sitemap meist innerhalb weniger Tage. Indexierung von `/firmenfeier/` über die URL-Prüfung beantragt Dirk selbst.
