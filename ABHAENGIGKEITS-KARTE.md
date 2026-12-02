# Abhängigkeits-Karte — was hängt am CRM?

**Erstellt:** 19.09.2026 · **Zweck:** Vor jedem Eingriff ins CRM beantworten, wer davon betroffen ist.
**Methode:** Nicht aus der Erinnerung geschrieben, sondern aus dem Code gelesen — jede Zeile unten
ist an diesem Tag gegen die tatsächlichen Dateien und gegen den Live-Server geprüft.

---

## Die eine Regel, die alles erklärt

> **Fast nichts spricht mit dem CRM. Fast alles spricht mit der Datenbank.**

Das CRM ist keine Zentrale, durch die der Verkehr läuft. Es ist eine Bedienoberfläche —
eine einzige HTML-Datei, die im Browser läuft und direkt mit Supabase redet. Alle anderen
Systeme (Websites, n8n, MCP-Server, Business Hub, Brevo-Sync) reden **ebenfalls direkt mit
Supabase**, nicht mit dem CRM.

**Praktische Folge:** Wer die CRM-Adresse verändert, sperrt oder abschaltet, trifft damit
**nicht** die Automationen. Wer dagegen an der Datenbank dreht, trifft alles gleichzeitig.

```
                    ┌──────────────────────────────────┐
                    │  Supabase  vrntqlmrxlbnhetskwjw  │   ← das eigentliche Herz
                    │  Datenbank + Dateispeicher       │
                    └──────────────────────────────────┘
       ▲            ▲            ▲            ▲            ▲
       │            │            │            │            │
  ┌────┴────┐  ┌────┴────┐  ┌────┴─────┐ ┌────┴─────┐ ┌────┴──────────┐
  │   CRM   │  │Websites │  │   n8n    │ │MCP-Server│ │Creative Studio│
  │(Browser)│  │(4 Stück)│  │(13 Work- │ │    ↓     │ │               │
  └─────────┘  └─────────┘  │ flows)   │ │Business  │ └───────────────┘
                            └────┬─────┘ │   Hub    │
                                 │       └──────────┘
                                 ▼
                          ┌─────────────┐
                          │    Brevo    │
                          └─────────────┘
```

---

## Wer ruft die CRM-Adresse tatsächlich auf?

Live-Adresse: `https://ivory-lapwing-435564.hostingersite.com`

Am 19.09.2026 wurde der gesamte Projektordner durchsucht. Es gibt genau **drei** Aufrufer:

| Wer | Was er aufruft | Stand seit 19.09.2026 |
|---|---|---|
| **Dirk im Browser** | `/` und alle Unterseiten | **passwortgeschützt** (Basic Auth) |
| **Endkunden mit Exposé-Link** | `/exposes/expose-*.html` (22 Stück) | **offen** — steht in verschickten Angeboten und Verträgen |
| **Endkunden mit Auswahl-Link** | `/auswahl.html?token=…` | **offen** — steht in verschickten Band-Auswahl-Mails |

Beide Kundenlinks werden vom CRM selbst erzeugt, in `crm-source.html` Zeile 6107–6145:
die Konstante `SITE` setzt die Adresse davor. Sie landen per Mail beim Veranstalter und
sind damit aus unserer Kontrolle — einmal verschickt, gilt der Link für immer.

---

## Wer ruft die CRM-Adresse NICHT auf — geprüft, nicht vermutet

| System | Redet stattdessen mit | Beleg |
|---|---|---|
| **MCP-Server (`mcp-crm-server`)** | Supabase direkt + n8n-Webhooks | Kein einziger Treffer für `ivory-lapwing` oder `hostingersite` im gesamten Quellcode |
| **Business Hub** | ausschließlich über den MCP-Server | nutzt dessen 17 Werkzeuge, keine eigene Web-Verbindung zum CRM |
| **n8n (13 Workflows)** | Supabase + Brevo + Mailserver | Adressen in den Workflows: nur `supabase.co`, `api.brevo.com`, `api.anthropic.com` |
| **website-xmedia24** | Supabase | 0 Treffer für die CRM-Adresse |
| **partybands24 / oktoberfestbands24** | Supabase + n8n | 0 Treffer |
| **hofbraeu-regiment.de** | Supabase + n8n + Brevo | 0 Treffer |
| **vips-partyband.de** | n8n (CF7-Formular) | 0 Treffer |
| **Brevo** | wird von n8n befüllt | am 19.09.2026 direkt im Brevo-Konto geprüft: alle **6 Vorlagen** und alle **7 Kampagnen** durchsucht — 0 Treffer für die CRM-Adresse, `/exposes/` oder `auswahl.html` |
| **Creative Studio** | Supabase (eigene Tabellen) | 0 Treffer |
| **Buchhaltungsassistent** | eigenes Supabase-Projekt `hsvpjtpzsnfdpibdkxut` | getrennt vom CRM |
| **Google-Ads-Export** | Supabase + Google | läuft lokal auf dem Mac |

**Das ist die wichtigste Aussage dieser Karte:** Ein Passwort vor der CRM-Adresse kann den
Business Hub, den MCP-Server, die Automationen und die Websites nicht stören, weil keines
dieser Systeme diese Adresse jemals aufruft.

---

## Was am CRM hängt — nach Schadensklasse

### 🔴 Klasse 1 — trifft sofort das Tagesgeschäft

| Baustein | Was kaputtgeht, wenn es ausfällt |
|---|---|
| **Supabase-Datenbank** | Alles gleichzeitig: CRM, Websites, Automationen, Business Hub |
| **`crm-source.html`** | Die komplette Bedienoberfläche — Anfragen, Angebote, Rechnungen, Kalender |
| **n8n auf dem VPS** | Kein Mailversand aus dem CRM, kein Brevo-Sync, keine Formular-Eingänge der Websites |

### 🟠 Klasse 2 — trifft den Kundenkontakt, aber nicht den Betrieb

| Baustein | Was kaputtgeht |
|---|---|
| **`exposes/` (22 Dateien)** | Bereits verschickte Exposé-Links laufen ins Leere — beim Kunden, nicht bei uns |
| **`auswahl.html`** | Bereits verschickte Band-Auswahl-Links funktionieren nicht mehr |
| **`.htaccess`** | Deeplinks brechen, Browser zeigen alte Fassungen aus dem Zwischenspeicher |

### 🟡 Klasse 3 — trifft die Arbeitsweise, nicht den Kunden

| Baustein | Was kaputtgeht |
|---|---|
| **MCP-Server** | Business Hub kann Anfragen, Angebote und Kalender nicht mehr lesen oder schreiben |
| **Brevo-Sync** | Newsletter-Listen laufen aus dem Takt (2 Workflows, 30/60-Minuten-Takt) |

---

## ✅ Erledigt am 19.09.2026: `auswahl.html` war live nicht vorhanden

**Was festgestellt wurde:** `https://ivory-lapwing-435564.hostingersite.com/auswahl.html`
liefert nicht die Auswahl-Seite, sondern die CRM-Oberfläche (1.154.590 Bytes — exakt die
Größe von `index.html`). Die Datei existiert lokal (16.932 B, in Git) und wird vom CRM aktiv
verlinkt, aber auf dem Server liegt sie nicht.

**Warum:** Das Deploy-Paket besteht laut `CRM-Deploy.command` aus genau zwei Dingen —
`index.html` und `exposes/`. `auswahl.html` ist nicht dabei. Da ein Hostinger-Deploy den
Inhalt ersetzt (Goldene Regel 3), ist die Datei bei einem der letzten Deploys verschwunden.

**Was das für Kunden bedeutet:** Wer einen Auswahl-Link aus einer älteren Mail anklickt,
bekommt kein Fehlerbild, sondern **die interne CRM-Oberfläche** — ohne Anmeldung, weil es
bis heute keine gibt. Zuletzt wurden solche Links am **04.05.2026** verschickt (5 Stück laut
Datenbank-Sicherung).

**Behoben am 19.09.2026.** Dirk hat entschieden, die Funktion zu behalten. Umgesetzt:

- `CRM-Deploy.command` packt jetzt `index.html`, `auswahl.html`, `exposes/` **und**
  `.htaccess` — mit einem Wächter, der abbricht, wenn `auswahl.html` fehlt, und einer
  Sofort-Kontrolle von vier Adressen nach dem Deploy.
- Deploy gelaufen, alle vier Kontrollen auf OK. `auswahl.html` ist mit 16.932 Bytes
  wieder auf dem Server, `.htaccess` unverändert bei 344 Bytes, 22 Exposés unverändert.
- Im Browser gegengeprüft: Der Kunde sieht wieder die Band-Auswahl, nicht das CRM.

**Warum die Datei überhaupt verschwand — jetzt belegt:** Ein Hostinger-Deploy entfernt
normale Dateien, die nicht im Paket stecken; versteckte Dateien wie `.htaccess` bleiben
liegen. Deshalb hat die `.htaccess` alle Deploys überlebt und `auswahl.html` nicht.
**Regel: Alles, was live bleiben soll, muss ins Deploy-Paket.**

**Die Offenheit des CRM ist seit 19.09.2026 geschlossen.** Die Startseite, `/index.html`
und alle Deeplinks verlangen jetzt ein Passwort (Basic Auth, ein Zugang:
`info@xmedia24.com`). Die beiden Kundenpfade — `auswahl.html` und `exposes/` — bleiben
bewusst offen. Details und die Rückbau-Anleitung: `crm/PLAN-PASSWORTSCHUTZ-2026-04-29.md`.

---

## Sicherungslage — Stand 19.09.2026

| Was | Sicherung | Stand | Zurücksetzen dauert |
|---|---|---|---|
| **CRM-Code** | GitHub `x-media-music/xmedia-crm` | Commit `d91f22e` vom 19.09.2026, deckungsgleich mit `origin/main` | Minuten |
| **CRM-Code (Handsicherungen)** | `crm/backups/` | 6 Stände, März–August 2026 | Minuten |
| **Datenbank** | `x-media/_DB-Sicherung/` | 25.08., 07.09., 19.09. — Automatik läuft wieder, füllt sich auf 7 rollierende Stände | Stunden |
| **Live-Server** | Hostinger-Backup im hPanel | nicht von hier prüfbar — vor jedem Eingriff im Panel nachsehen | 5–15 Min |
| **`.htaccess` (live)** | seit 19.09.2026 in `crm/.htaccess`, byte-genau (344 B) über die Hostinger-API geholt | 19.09.2026 | Minuten |
| **MCP-Server** | eigenes Git + Kopie `mcp-crm-server_SICHERUNG_2026-09-15` | Commit `33ca6e2` vom 19.09.2026 | Minuten |
| **x-media-Klammer** | GitHub `x-media-music/x-media-hub` | Commit `8bac205` vom 19.09.2026 — seit heute in der Automatik | Minuten |
| **Websites (5)** | je eigenes Git-Repo | alle versioniert | Minuten |
| **n8n-Workflows** | Git `xmedia-n8n-workflows` + `_n8n-Sicherung/` | siehe Repo | Minuten |

### Lücken — Stand 19.09.2026, 11:15 Uhr

1. ~~**Die laufende `.htaccess` ist nirgends gesichert.**~~ **ERLEDIGT am 19.09.2026.**
   Über die Hostinger-API (`GET /api/hosting/v1/accounts/{user}/domains/{domain}/files/content`,
   Parameter `path`) byte-genau geholt und als `crm/.htaccess` abgelegt. Inhalt stimmt
   aufs Zeichen mit dem im April abgelesenen Stand überein. Liegt ab jetzt in Git und
   im Deploy-Paket.

   > Nebenbei geklärt: `robots.txt` ist **keine** Datei auf dem Server. Hostinger liefert
   > sie für `*.hostingersite.com`-Vorschauadressen selbst aus. Deshalb nicht ins
   > Deploy-Paket aufnehmen — sonst legt man eine Datei an, die es vorher nicht gab.
2. ~~**Die automatischen Sicherungen stehen.**~~ **ERLEDIGT am 19.09.2026.**
   Ursache war eine hängengebliebene Sperrdatei (`index.lock`) vom 07.09.2026 in
   `crm/.git/` und `x-media/.git/`, zusammen mit einem nicht laufenden Hintergrunddienst.

   **Woher die Sperre kam — reproduziert:** Führt eine Cowork-Sitzung in diesen Ordnern
   einen Git-Befehl aus, legt Git das Schild an, darf es danach aber nicht selbst
   entfernen (die Sitzung hat auf gemounteten Ordnern kein Löschrecht). Schon ein reines
   `git status` genügt. **Regel daraus: aus Cowork heraus keine Git-Befehle in diesen
   Ordnern** — lesen ja, aber über `cat`, `grep` und Co., nicht über `git`.

   **Behoben durch:** `CRM-Schritt-3-Backup-Einrichten.command` einmal ausgeführt.
   Ergebnis: Zeitpläne neu gesetzt (5×/Tag + beim Anmelden, Datenbank 20:30), Sperren
   entfernt, CRM `d91f22e` und MCP-Server `33ca6e2` nach GitHub übertragen, Datenbank
   vom 19.09. gesichert (39 Tabellen, 6.490 Zeilen).

   **Stolperfalle entschärft:** Es gab zwei Einrichtungs-Skripte, die denselben
   Dienstnamen (`com.xmedia.crm-git-backup`) überschreiben. Das veraltete
   `Install-CRM-Daily-Backup.command` (nur 20:00, ohne MCP-Server, ohne Datenbank) liegt
   seit 19.09.2026 in `_ALT-nicht-benutzen/` mit einer Begründung daneben. **Richtig ist
   immer `CRM-Schritt-3-Backup-Einrichten.command`.**

3. ~~**Die x-media-Klammer ist in keiner Automatik.**~~ **ERLEDIGT am 19.09.2026.**
   Neu: `backup-klammer-git.command`, eingehängt in `backup-alle.command`. Der Ordner
   läuft jetzt im selben Rhythmus mit. Erster Stand: `8bac205`, 21 Dateien.

   Das Skript hat als einziges eine **Geheimnis-Bremse**: Vor dem Übertragen prüft es
   Dateinamen und Dateitext auf Zugangsdaten und bricht ab, statt sie hochzuladen — weil
   in diesem Ordner `API-KEYS.md`, Datenbank-Auszüge und n8n-Sicherungen liegen.

   > Hinweis für später: Das Suchmuster im Skript ist absichtlich aus zwei Hälften
   > zusammengesetzt. Steht es am Stück im Text, findet sich das Skript beim Sichern
   > selbst und schlägt Fehlalarm (passiert am 19.09.2026). Nicht „aufräumen".

## Vor jedem CRM-Eingriff: die vier Fragen

1. **Ändere ich die Datenbank oder nur die Oberfläche?** Datenbank trifft alles, Oberfläche nur das CRM.
2. **Ändere ich etwas, das ein Kunde per Link erreicht?** `exposes/`, `auswahl.html` — dann ist der Kunde betroffen, nicht nur wir.
3. **Kommt alles, was live bleiben soll, im Deploy-Paket mit?** Das Paket ersetzt den Serverinhalt.
4. **Gibt es einen frischen Sicherungsstand, auf den ich zurück kann?** Wenn nein: erst sichern.

---

*Diese Karte ist Ebene 1 im Sinne von `_dach/AUFRAEUM-PLAN.md` — sie verhindert Schaden und
gehört deshalb zu dem, was vor einer Änderung gelesen wird. Sie wird fortgeschrieben, wenn
sich Systeme ändern.*
