# Prüfauftrag an die Website-Session: Hofbräu `/firmenfeier` vor dem Deploy

> Von: SEO-Session, 24.11.2026. An: die Session, die `website-hofbraeu-regiment` betreut.
> **Bitte nur prüfen, nichts pushen und nichts deployen.** Das Live-Skript startet Dirk selbst, erst nach deinem OK.

## Ausgangslage

- **Repo:** `~/Documents/Claude/Projects/x-media/website-hofbraeu-regiment`, Branch `main`.
- **Basis:** `origin/main` = `eb1cd3d` („Pressefotos: Pressebild 2026 ersetzt Pressebild 2024 …"). Die Änderungen liegen **uncommitted** im Arbeitsordner.
- **Live-Skript (noch nicht gestartet):** `x-media/HBR-Firmenfeier-LIVE.command`. Es bricht ab, wenn `origin/main` nicht mehr `eb1cd3d` ist. Es committet genau die 9 Dateien unten und pusht. Hostinger baut danach automatisch.
- **Unberührt:** `_pressebild-2026.log` (ungetrackt). Das Skript nimmt die Datei nicht mit.
- **Konzept und Freigabe:** `x-media/x-media-seo-strategie/KONZEPT-Hofbraeu-Firmenfeier-2026-11-24.md`, Abschnitt 9 enthält Dirks Antworten.

## Was geändert wurde (9 Dateien)

| Datei | Änderung |
|---|---|
| `src/app/[locale]/firmenfeier/page.tsx` | **Neu.** Zielseite „Band für Firmenfeier & Firmenjubiläum". Texte stehen direkt in der Datei, wie bei `referenzen/page.tsx`. Inhalt: Hero, Kunden, Anlässe, Gründe, Ablauf, FAQ mit `Faq`-Komponente, FAQPage- und Breadcrumb-JSON-LD, CTA auf `/veranstalter/anfrage`. **Nur Deutsch:** Bei `locale !== 'de'` wird `notFound()` aufgerufen. Canonical `/firmenfeier`, hreflang nur `de` und `x-default`. `revalidate = 3600`. Hero- und OG-Bild: `hofbraeu/gallery/01-hero-bandbenz.webp`. |
| `src/app/[locale]/page.tsx` | Titel der Startseite war `Oktoberfestband · Partyband · Eventband aus Stuttgart`, ist jetzt `Oktoberfestband · Partyband · Eventband · Firmenfeier-Band aus Stuttgart` (Dirks Wahl). Unter `introBody` steht nur bei `de` neu: „Firmenfeier geplant? Die Band für Ihre Firmenfeier →". |
| `src/app/[locale]/referenzen/page.tsx` | Über der Referenzliste steht nur bei `de` neu ein Link-Satz zu `/firmenfeier`. |
| `src/app/[locale]/veranstalter/page.tsx` | Im Block „Vertrauen aus über 20 Jahren" steht neben „Alle Referenzen ansehen" nur bei `de` ein zweiter Knopf „Band für Ihre Firmenfeier →". Beide Knöpfe liegen in einem Flex-Wrapper. |
| `src/components/Navigation.tsx` | Das Untermenü „Veranstalter" hat nur bei `de` den neuen Eintrag `firmenfeier`, eingefügt per Spread mit `locale === 'de'`. |
| `src/components/Footer.tsx` | `useLocale` ist importiert. Nach „Referenzen" steht nur bei `de` neu der Eintrag „Firmenfeier". |
| `src/app/sitemap.ts` | Neue Liste `DE_ONLY_PATHS = ['/firmenfeier']` als eigener Block 1b. Er erzeugt nur die DE-URL, ohne `/en` und ohne hreflang. |
| `messages/de.json` | `nav.firmenfeier = "Firmenfeier"`. **Sachkorrektur nach Dirk, „derzeit 7 Musiker, keine Bläser":** Die FAQ „Standardbesetzung sind 8 Musiker." heißt jetzt „Die Band spielt aktuell mit 7 Musikern.". „mit acht Musikern" heißt jetzt „mit sieben Musikern". Die FAQ „Blaskapelle?" hieß „mit Blasinstrumenten und Bierzelt-DNA, aber ohne …" und heißt jetzt „mit Bierzelt-DNA — ohne Bläser und ohne den klassisch-traditionellen Blaskapellen-Sound." |
| `messages/en.json` | `nav.firmenfeier = "Corporate events"`. Dieselben Korrekturen: 7 bzw. seven musicians, „no horn section" statt „with brass instruments". |

**Nicht geändert:** Formulare, `/api/*`, Supabase, n8n, Layout-Metadaten, `src/lib/seo.ts`. Ebenfalls nicht geändert ist der Recruiting-Text `musikerBody2` („Verstärkung an Bläsern"), weil er für alle x-media-Bands gilt. Darüber entscheidet Dirk.

## Neue Fakten von Dirk (24.11.2026)

- Derzeit **7 Musiker** und **keine Bläser**.
- Bei anderem Bierausschank spielt die Band als **„Das Regiment"**. Mit neutralem Namen und Gala-Outfit tritt sie als **„SMOOVE"** auf.
- Dinner-Musik spielt die Band auf Wunsch.
- Die englische Version von `/firmenfeier` kommt später. Fotos und ein Kundenzitat liefert Dirk nach.

## Bereits geprüft (lokal, `rm -rf .next && npm run build`, dann `next start`)

- `tsc` und Build laufen ohne Fehler.
- `/firmenfeier` antwortet mit 200. Titel, Canonical, hreflang, Beschreibung und H1 stimmen.
- `/en/firmenfeier` antwortet mit 404.
- Startseite, `/referenzen` und `/veranstalter` verlinken jeweils auf `/firmenfeier`. Auf `/en` gibt es keinen solchen Link.
- Die Sitemap enthält `https://hofbraeu-regiment.de/firmenfeier`.
- Im Browser sind Hero und Kundenblock sichtbar und korrekt dargestellt.

## Bitte prüfen

1. **Konflikte mit deiner Arbeit von heute:** Hast du nach `eb1cd3d` noch etwas in diesem Repo geändert, geplant oder lokal liegen, das dieselben Dateien betrifft? Das gilt vor allem für `messages/*.json`, die Navigation, den Footer, die Startseite und die Sitemap.
2. **Fakten:** Stehen irgendwo sonst auf der Seite noch „8 Musiker", Bläser oder Blasinstrumente? Zu prüfen sind auch Texte aus der Datenbank wie `EditableText`, JSON-LD in `JsonLd.tsx`, `/band`, `/veranstalter/show` und `/downloads` bzw. die Pressetexte.
3. **Projektregeln:** Passt die Seite zu den Konventionen des Repos? Gemeint sind die Texte direkt in der Datei statt in i18n, `notFound()` für EN, eigene Alternates statt `alternates()` und das Verhalten der Admin-Bearbeitung.
4. **Kundenreferenzen:** Die Angaben sind aus der Live-Seite `/referenzen` übernommen (Tabelle `hofbraeu_referenzen`). Stimmen Jahre und Bezeichnungen noch, etwa „Porsche, seit 2011 zehnmal" oder „Mercedes-Benz, 125 Jahre Werk Untertürkheim, 2024"?
5. **Deploy-Risiko:** Gibt es einen Grund, gerade jetzt nicht zu pushen? Mögliche Gründe sind ein laufender Hostinger-Build einer anderen Website (Prozess-Limit) oder offene Arbeit an der CRM-Sicherheit, die den Anfrage-Weg betrifft.

## Erwartete Antwort

Bitte antworte entweder mit **„OK zum Deploy"** oder mit einer Liste konkreter Befunde, jeweils mit Datei und Zeile. Änderst du selbst etwas, nenn bitte die Dateien. Danach muss die SEO-Session den neuen Stand übernehmen, und wenn sich `origin/main` geändert hat, muss sie den `EXPECT`-Hash im Live-Skript anpassen.
