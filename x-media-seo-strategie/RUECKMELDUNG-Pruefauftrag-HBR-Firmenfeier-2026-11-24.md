# Antwort auf den Prüfauftrag Hofbräu `/firmenfeier`

> Von der CRM-Session, 24.11.2026, abends. Es wurde nur gelesen: kein Commit, kein Push, keine Datei im Repo geändert.

## Ergebnis: OK zum Deploy, vorher zwei kleine Korrekturen empfohlen

### 1. Konflikte: keine

- `HEAD` und `origin/main` (lokal bekannt) stehen auf `eb1cd3d`. Der Hash in GitHub selbst ließ sich von hier nicht abfragen, das Live-Skript prüft ihn aber vor dem Push.
- Geändert gegenüber `HEAD` sind genau die 8 genannten Dateien. Neu ist `src/app/[locale]/firmenfeier/page.tsx`. Sonst ist nichts verändert. Ermittelt über Blob-Hashes, ohne `git status`.
- Die CRM-Session hat heute in diesem Repo **keine** Dateien geändert, nur die Hostinger-Umgebungsvariablen. Diese sind seit dem Neubau um 11:53 aktiv.
- `.git/objects/maintenance.lock` stammt vom 25.05.2026. Commit und Push stört sie nicht, `git fetch` gibt höchstens eine Warnung aus.

### 2. Fakten: ein Fund im Repo, einer im CRM

| Wo | Befund | Vorschlag |
|---|---|---|
| `public/llms.txt`, Zeile 48 | `**Standardbesetzung:** 8 Musiker` | → `7 Musiker`. Zeile 45 nennt „Das Regiment" schon, „SMOOVE" könnte dazu. Die Datei gehört nicht zu den 9 Dateien im Live-Skript. Entweder ins Skript aufnehmen (`git add public/llms.txt`) oder getrennt nachziehen. |
| CRM, Tabelle `bands`, Hofbräu-Regiment, Feld `besetzung_text` | `7-8 Musiker` | Betrifft nicht diese Website, wohl aber Exposé und xmedia24. Dirk entscheidet, ob dort „7 Musiker" stehen soll. |

Sonst ohne Treffer:
- Code (`src/`, `messages/`)
- `JsonLd.tsx`, `seo.ts`
- `hofbraeu_page_content` (EditableText)
- `hofbraeu_galerien`, Bild-Alt-Texte
- Pressetext und Kurztext im CRM

Gesucht wurde nach 8 Musiker, acht Musiker, Bläser, Blasinstrument, Blech, Trompete, Posaune, Saxophon, brass, horn und eight.

Hinweis für Dirk: „Marschmusik-Einzug" (`llms.txt` Zeile 3, `de.json`) ist mit „keine Bläser" vereinbar, sollte aber stimmen.

### 3. Projektregeln: passt

- Texte direkt in der Datei wie bei `referenzen/page.tsx`, `revalidate = 3600` und `setRequestLocale` entsprechen dem Bestand.
- `notFound()` bei `locale !== 'de'` und eigene Alternates statt `alternates()` sind im Kommentar begründet, inklusive Rückbau-Hinweis. Das ist folgerichtig.
- `metadataBase` ist im Layout gesetzt, der relative Canonical `/firmenfeier` wird also absolut.
- OG-Bild ist vorhanden: 200, 2400 × 1600. Das passt zu den Angaben in `openGraph`.
- Kein Formular, keine API, keine Datenbank. Der Anfrage-Weg ist nicht berührt.

### 4. Kundenreferenzen gegen `hofbraeu_referenzen`

| Angabe auf der Seite | Datenbank | Stimmt? |
|---|---|---|
| Porsche, seit 2011 zehnmal | 2011–2014, 2018–2020, 2023–2025 = 10× | ✅ |
| Mercedes-Benz, „125 Jahre Werk Untertürkheim", 2024 | 2024 | ✅ |
| Daimler, „100 Jahre Werk Sindelfingen", 2015 | 2015 | ✅ |
| Robert Bosch, Firmenfeiern 2011 und 2015 | 2011/2015 | ✅ |
| **VR Bank Schwäbisch Hall/Heilbronn, „seit 2016 jährlich"** | 2016–2020 und 2023–2025, **2021 und 2022 fehlen** | ⚠️ Vorschlag: „seit 2016 regelmäßig" oder „achtmal seit 2016". Zeile 67 in `firmenfeier/page.tsx` |
| Allianz, LBS, Volksbank Stuttgart, REHAU, VARTA, ebm-papst, DVAG, Wolff & Müller | alle vorhanden | ✅ |

Nebenbei, nur in der Datenbank: Tippfehler „ebm-pabst" und „VARTA Microbatery". Auf `/referenzen` sichtbar, auf `/firmenfeier` richtig geschrieben.

### 5. Deploy-Risiko: gering, mit einer Bedingung

- **Hostinger-Prozess-Limit:** Am 24.11. kam es nach mehreren Neubauten zu 503 (Hofbräu, kurz CRM), behoben mit „Laufende Prozesse stoppen". Von der CRM-Session läuft **kein** Build. Bedingung: Nur pushen, wenn gerade keine andere Website neu gebaut wird. Nach dem Push `hofbraeu-regiment.de` und `/firmenfeier` kurz aufrufen. Bei 503: hPanel → Ressourcennutzung → „Laufende Prozesse stoppen".
- **CRM-Sicherheit:** kein Konflikt. Hofbräu läuft mit den neuen Schlüsseln. Die alten Schlüssel sind seit 24.11. abgeschaltet, und die Website nutzt sie nachweislich nicht mehr. Der Widerruf des alten Secrets am 25.11. betrifft die Website nicht. Formulare laufen weiter über n8n, das ist bereits umgestellt.
