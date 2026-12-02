# Prüfauftrag an die Website-Session: partybands24 `/firmenfeier/` vor dem Deploy

> Von: SEO-Session, 24.11.2026. **Bitte nur prüfen, nichts pushen und nichts deployen.** Dirk startet das Live-Skript erst nach deinem OK.

## Ausgangslage

- **Repo:** `~/Documents/Claude/Projects/x-media/website-partybands24`, Branch `main`.
- **Basis:** `origin/main` = `6301cc2` (Sitemap-Fix von heute, live). Die Änderung ist **uncommitted**, nur 1 Datei.
- **Live-Skript (noch nicht gestartet):** `x-media/partybands24-Firmenfeier-LIVE.command`. Es bricht ab, wenn `origin/main` ≠ `6301cc2`, committet nur die eine Datei und versucht den Push bis zu dreimal, weil GitHub heute einmal mit 500 abgelehnt hat.
- **Konzept:** `x-media/x-media-seo-strategie/KONZEPT-partybands24-Firmenfeier-2026-11-24.md`.
- **Wichtiger Befund aus der GSC:** `/firmenfeier/` ist bisher **nicht indexiert** (0 Impressionen seit April). Dirk beantragt die Indexierung nach dem Deploy.

## Was geändert wurde: `src/app/firmenfeier/page.tsx`

- Die Seite ist jetzt `async` mit `revalidate = 3600` und lädt `getRosterAuszug()` aus `src/lib/bands.ts`, also dieselbe Funktion wie die Startseite. Davon nimmt sie die **ersten 4** (Dirk: „die ersten 4 aus dem CRM"). Im Moment sind das Hofbräu-Regiment, V.I.P.S., Tannenzäpfle und Dirndljäger.
- **Neuer Abschnitt „Bands für Ihre Firmenfeier":** Karten wie auf der Startseite. Für Hofbräu und VIPS gibt es zusätzlich je einen kurzen Firmenfeier-Hinweis (`FIRMEN_HINWEIS`), **in eigenen Worten, keine Kopie** der Bandseiten, damit kein doppelter Inhalt entsteht. Alle Knöpfe führen auf `/anfrage/`, **kein Link auf andere Domains** (Dirk: Interessent soll auf der Seite bleiben).
- **Neuer Abschnitt Preisrahmen:** dieselben Zahlen wie `/preise/` (ab 2.000 €, 3.500–5.000 €, 5.000–10.000 €, zzgl. MwSt.) und ein Link auf `/preise/`.
- **Neue FAQ für Firmen:** 6 Fragen, gleiches Markup wie die Startseiten-FAQ (`<details>`, `Plus`-Icon), dazu FAQPage-JSON-LD. Die Formulierungen sind bewusst unverbindlich (Dirk), es gibt keine festen Set-Längen.
- **Beispiel-Ablauf:** Die Überschrift „Typischer Ablauf" heißt jetzt „Beispiel: So kann Ihr Abend aussehen", und „3 Sets à 45 Min" heißt jetzt „in mehreren Sets".
- Unverändert: Titel, Beschreibung, Canonical, Hero, Anlass-Kacheln, Städte und CTA.

**Nicht geändert:** Formular, `/api/*`, Datenbank, n8n.

## Bereits geprüft (lokal)

- `tsc` und `next build --webpack` ohne Fehler. `/firmenfeier/` antwortet mit 200, Canonical `…/firmenfeier/`, FAQPage-Daten vorhanden, Preise und FAQ im Browser sichtbar.
- **Nicht lokal prüfbar: die Band-Karten.** `website-partybands24/.env.local` enthält noch den **alten, abgeschalteten Supabase-Schlüssel (`eyJ…`)**. Deshalb liefert `getRosterAuszug()` lokal eine leere Liste, und der Abschnitt wird bewusst ausgeblendet. Lokal fehlen dadurch auch auf der Startseite die Bands. Live zeigt die Startseite die Bands, Hostinger hat also den neuen Schlüssel. Die SEO-Session fasst `.env.local` nicht an.

## Bitte prüfen

1. **Konflikte:** Gibt es nach `6301cc2` Änderungen oder Pläne an `firmenfeier/page.tsx` oder `lib/bands.ts`?
2. **Bands beim Build:** Ist sichergestellt, dass der Hostinger-Build die Bands lädt? Die Seite wird wie die Startseite statisch vorgerendert und stündlich erneuert.
3. **`.env.local`:** Soll der lokale Schlüssel auf den neuen Publishable Key umgestellt werden? Das gehört zur CRM-Session bzw. zum Sicherheitsumbau.
4. **Kundenstimmen:** Auf `/referenzen/` stehen 5 anonyme Bewertungen, die wie Platzhalter wirken. Dirk klärt, ob sie echt sind. Ist dir dazu etwas bekannt? Die Firmenfeier-Seite verlinkt bewusst nicht zusätzlich dorthin.
5. **Deploy-Risiko:** Läuft gerade ein anderer Hostinger-Build?

## Erwartete Antwort

**„OK zum Deploy"** oder Befunde mit Datei und Zeile.
