# Checkliste für Dirk: Sicherheitsumbau CRM

> Vorbereitet am 23.11.2026, nachts. Bis hierhin wurde **nichts am laufenden System geändert**. Der Plan steht in `PLAN-Sicherheitsluecke-schliessen-2026-11-23.md`, die vorbereiteten Dateien liegen in `crm/_vorbereitung-stufe3/`.
> Ablauf: Du arbeitest einen Block ab und sagst Claude „erledigt". Claude macht den Rest dieser Stufe, testet und meldet sich mit dem nächsten Block.

## Block 0: Zum Start (einmalig)

1. Claude sagen: **„Go für Stufe 1 bis 4"**. Ohne dieses Ja ändert Claude nichts.
2. Im Supabase-Dashboard (Projekt **x-media CRM**) unter **Authentication → Sign In / Providers** nachsehen, ob **„Allow new users to sign up"** eingeschaltet ist. Wenn ja: **ausschalten**. Es gibt heute keinen einzigen Benutzer, also geht dabei nichts kaputt.
3. **Alte CRM-Kopie entfernen (Schritt 0.2):** Claude nennt dir die Datei. Im Dashboard unter **Storage** die Datei herunterladen, in `x-media/_DB-Sicherung/vor-stufe-0/` ablegen (Beweis) und danach im Dashboard löschen.

## Block 1: Neue geheime Schlüssel anlegen (Stufe 1)

Im Dashboard unter **Project Settings → API Keys → Secret keys** für jedes System einen eigenen Schlüssel anlegen („Add new secret key"). Namen genau so:

| Name | Wofür |
|---|---|
| `mcp-server` | CRM-MCP-Server (Business Hub nutzt ihn) |
| `business-hub` | Skripte im Business Hub (`crm_keys.env`) |
| `lokale-skripte` | Backup, Google-Ads-Export, Brevo-Skripte |
| `website-hofbraeu` | Hofbräu-Website auf Hostinger |
| `website-vips` | VIPS-Website auf Hostinger |
| `edge-functions` | Creative Studio (`creative-proxy`) |
| `n8n` | alle n8n-Workflows |
| `crm-speicher` | neue Datei-Weiterleitung des CRM (Stufe 3) |

**Wohin damit:** Claude darf geheime Schlüssel nicht selbst in Eingabefelder tippen. Claude sagt dir für jeden Schlüssel genau, in welche Datei oder welches Feld er gehört, und schreibt dir vorher eine Klick-Anleitung. Die lokalen Dateien (`.env`, `crm_keys.env`) bereitet Claude so vor, dass du nur noch einfügen musst.

**n8n:** Für jeden Workflow einzeln ein Ja von dir. Claude sichert vorher den Export.

## Block 2: Skripte starten

Claude schreibt die Deploy- und Git-Skripte. Du startest sie per Doppelklick am Mac:
- Hofbräu- und VIPS-Website neu bauen (Stufe 1 und 2)
- CRM-Deploy mit `speicher.php` (Stufe 3)

## Block 3: Kurz selbst prüfen

Nach jeder Stufe im CRM einmal: Anfrage öffnen, Angebot-PDF erzeugen, Dokumente einer Anfrage ansehen, eine Mail mit Anhang an dich selbst senden.

## Block 4: Die zwei Entscheidungen

1. **Alte Schlüssel abschalten** (umkehrbar). Danach beobachtet Claude die Logs.
2. **Legacy JWT Secret widerrufen.** Davon ausgehen, dass das nicht umkehrbar ist. Nur mit deinem ausdrücklichen Ja.

## Neu entdeckt in der Nacht, bitte mitentscheiden

- Zwei Edge Functions für die Formular-Benachrichtigungen enthalten das **Mail-Passwort von anfrage@xmedia24.com im Klartext** und sind von überall aufrufbar. Vorschlag: Claude baut sie so um, dass das Passwort als geschütztes Secret liegt. Danach änderst du das Mail-Passwort bei Strato.
- Mit dem öffentlichen Schlüssel kann jeder Bühnenanweisungen hochladen und löschen und Dateien in den Mail-Anhängen ablegen. Das schließt Claude, sobald die Datei-Weiterleitung (Stufe 3) läuft.

## Später (Stufe 5)

Entscheidung Supabase-Anmeldung oder PHP-Weiterleitung. Claudes Empfehlung: Supabase-Anmeldung. Dein Passwort dafür setzt du selbst.
