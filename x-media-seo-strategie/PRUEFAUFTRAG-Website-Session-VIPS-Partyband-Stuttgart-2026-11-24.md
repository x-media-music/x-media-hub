# Prüfauftrag an die Website-Session: VIPS-Startseite und Referenzen vor dem Deploy

> Von: SEO-Session, 24.11.2026. An: die Session, die `website-vips-partyband` betreut.
> **Bitte nur prüfen, nichts pushen und nichts deployen.** Dirk startet das Live-Skript selbst, und zwar erst nach deinem OK.

## Ausgangslage

- **Repo:** `~/Documents/Claude/Projects/x-media/website-vips-partyband`, Branch `main`.
- **Basis:** `origin/main` = `2937362` (Canonical-Fix von heute, live). Die Änderungen sind **uncommitted** im Arbeitsordner.
- **Live-Skript (noch nicht gestartet):** `x-media/VIPS-Partyband-Stuttgart-LIVE.command`. Es bricht ab, wenn `origin/main` ≠ `2937362`, committet genau die 8 Dateien unten und pusht. Hostinger baut automatisch.
- **Unberührt:** `_technik-show.log` (ungetrackt, wird nicht mitgenommen).
- **Konzept und Freigabe:** `x-media/x-media-seo-strategie/KONZEPT-VIPS-Partyband-Stuttgart-2026-11-24.md`, Abschnitte 6 und 7.
- **Ziel:** SEO-Maßnahme #7, VIPS auf Seite 1 für „partyband stuttgart". Laut GSC ist die Nachfrage echt (saisonal, Spitzen im Januar und April). Die Position schwankt zwischen 2 und 18.

## Was geändert wurde (8 Dateien)

| Datei | Änderung |
|---|---|
| `src/app/[locale]/page.tsx` | Zwischen Veranstalter-CTA und Instagram-Feed liegen zwei neue Abschnitte. **(4) „Die Partyband aus Stuttgart"**: Eyebrow, H2, zwei Absätze, Schlagwort-Etiketten aus `t.raw('stuttgartTags')`, Knöpfe zu `/veranstalter/anfrage` und `/termine`, Link „Wo wir schon gespielt haben →" auf `/referenzen`. **(4b) FAQ**: Komponente `Faq` mit `t.raw('faqItems')`, dazu `<JsonLd data={faqPageSchema(...)} />`. Neue Imports: `Calendar`, `Faq`/`FaqItem`, `faqPageSchema`. **Titel und Beschreibung sind unverändert.** |
| `messages/de.json` / `messages/en.json` | Unter `home` neu: `stuttgartEyebrow`, `stuttgartTitle`, `stuttgartBody1/2`, `stuttgartTags` (Array), `stuttgartCtaPrimary/Secondary`, `stuttgartReferenzenLink`, `faqTitle`, `faqSubtitle`, `faqItems` (5 Fragen). Unter `veranstalter` neu: `homeLink`. Beide Dateien wurden per Script neu serialisiert, also mit `indent=2` und einem Zeilenumbruch am Ende. Bitte prüfen, ob dadurch Formatierung unbeabsichtigt verändert wurde. Laut Diff sind nur die neuen Schlüssel und das Dateiende betroffen. |
| `src/app/[locale]/veranstalter/page.tsx` | Unter der Hero-Einleitung steht ein Link „Mehr über die Partyband aus Stuttgart →" auf `/`. |
| `src/components/Footer.tsx` | Im Markentext ist „die Partyband aus Stuttgart" jetzt ein `<Link href="/">`. |
| `src/app/[locale]/referenzen/page.tsx` | **Komplett neue Liste.** Laut Dirk stammte die alte Liste (Porsche, Daimler, Bosch, MAHLE …) von Hofbräu. Die neue Liste nimmt echte VIPS-Auftritte 2025/2026 aus dem CRM-Kalender (Band-ID 25), von Dirk freigegeben, in 4 Kategorien. `robots: noindex` ist **entfernt**. Neuer Titel und neue Beschreibung. `location` ist jetzt optional. Die Eyebrow „Auszug aus über 80 Auftritten / Jahr" (eine Hofbräu-Zahl) heißt jetzt „Auszug aus unseren Auftritten 2025 und 2026". Am Ende steht ein Link zur Anfrage. |
| `src/components/Navigation.tsx` | `referenzen` ist im Untermenü „Veranstalter" wieder eingeblendet. |
| `src/app/sitemap.ts` | `/referenzen` ist in `PATHS` aufgenommen, der Kommentar ist angepasst. |

**Nicht geändert:** Formulare und `/api/*`, Supabase-Schreibzugriffe, n8n, `src/lib/seo.ts`, Layout-Metadaten, Hero.

## Fakten, die neu auf der Seite stehen (alle von Dirk bestätigt am 24.11.)

- seit über 20 Jahren; offizielle „Die Neue 107,7"-Partyband
- Cannstatter Wasen, Hofbräuzelt „Beim Benz"; Oktoberfest Leipzig; Stadtfeste und Open Airs
- 7 auf der Bühne: zwei Sänger, eine Sängerin, vier Musiker (wie bisher auf der Seite)
- Schwerpunkt Festzelt, Volksfest und Stadtfest, Firmenevents nur am Rand

## Bereits geprüft (lokal: `rm -rf .next`, `tsc`, `npm run build`, `next start`)

- `tsc` und Build ohne Fehler
- Startseite DE: H2 „Die Partyband aus Stuttgart", FAQ und `FAQPage`-JSON-LD sind vorhanden. EN: „The party band from Stuttgart" und FAQPage sind vorhanden.
- `/referenzen`: 200, `index, follow`, eigene Canonical, keine Treffer mehr für Porsche, Daimler, Bosch oder MAHLE
- Sitemap enthält `/referenzen` und `/en/referenzen`
- Links von Veranstalter-Seite und Footer vorhanden
- Darstellung im Browser auf Desktop geprüft

## Bitte prüfen

1. **Konflikte:** Hast du nach `2937362` in diesem Repo etwas geändert oder geplant, vor allem an `messages/*.json`, Navigation, Footer, Startseite, Sitemap oder Referenzen?
2. **JSON-Dateien:** Haben sich in `messages/*.json` durch das Neu-Serialisieren unbeabsichtigt Zeichen oder Formatierung geändert, etwa Escapes oder Anführungszeichen? Ist die Struktur gleich geblieben?
3. **Doppelte FAQ:** Die Veranstalter-Seite hat bereits eine FAQ mit FAQPage-JSON-LD. Drei Antworten auf der Startseite sind fast gleich. Siehst du darin ein Problem für das Projekt?
4. **Referenzen:** Passen Darstellung und Hinweis-Text? Gibt es Stellen, die noch die alte Hofbräu-Liste oder Hofbräu-Zahlen nennen, etwa `JsonLd.tsx`, `/band`, `llms.txt`, `public/` oder Texte aus der Datenbank wie EditableText?
5. **Navigation:** Bringt die wieder eingeblendete Referenzen-Seite im Menü Nebenwirkungen, zum Beispiel beim Layout auf dem Handy?
6. **Deploy-Risiko:** Läuft gerade ein anderer Hostinger-Build (Prozess-Limit)? Gibt es einen Konflikt mit dem CRM-Sicherheitsumbau?

## Erwartete Antwort

**„OK zum Deploy"** oder eine Liste konkreter Befunde mit Datei und Zeile. Ändert die Website-Session selbst etwas, muss sie die geänderten Dateien nennen. Hat sich `origin/main` geändert, passt die SEO-Session den `EXPECT`-Hash im Live-Skript an.
