# Infrastruktur und Zugänge

> Geprüft am 23.11.2026. Enthält keine Zugangsdaten.

## Verbindliche Regeln

- Global: `~/.claude/CLAUDE.md` (OWNER-GATE, Live-Systeme, Secrets, Alfred-Übergabe)
- x-media: `../CLAUDE.md` und `../ABHAENGIGKEITS-KARTE.md`
- Werkzeuge: `../../_dach/WERKZEUGE.md`
- BeaconIQ: `../../klaro-analytics/docs/BETRIEBSHANDBUCH.md`
- Jede Website: eigene Projektregeln, vor jeder Umsetzung lesen

## Zugänge

| System | Status | Geprüft durch | Einschränkung |
|---|---|---|---|
| Website-Repos | vorhanden | lokal gelesen | musiker-gesucht und site-platform ohne erkanntes Git-Repo |
| Öffentliche Websites | vorhanden | HTTP-Abruf | keine |
| Supabase CRM | vorhanden | Lesezugriff getestet | nur lesend nutzen |
| Supabase musiker-gesucht | sichtbar | Projektliste | Inhalte nicht abgefragt |
| BeaconIQ | läuft | Health-Check ok | Datenbank liegt in eigenem Konto, Zugriff nur über Login oder Produktionscontainer |
| Google Search Console | **vorhanden** | live gelesen | Browser-Bereich, Profil `info@` (`/u/1/`) |
| GSC-MCP | **nicht eingerichtet** | Konfiguration | OAuth-Client liegt lokal, Server nicht registriert |
| Google Ads | **vorhanden** | live gelesen | Browser-Bereich, Profil `info@` (`authuser=1`), nur lesend nutzen |
| Google Analytics 4 | **kein Hinweis auf Nutzung** | Startseiten und Repos | Property-Liste nicht geprüft |
| Ahrefs, Similarweb, Supermetrics | nicht verbunden | MCP-Status | bräuchten Anmeldung, aktuell nicht nötig |
| ClearSERP | kein Konto | öffentliche Seiten | siehe `04-CLEARSERP-EVALUATION.md` |

## Technische Risiken

| Risiko | Wirkung | Umgang |
|---|---|---|
| **Offene Datenbankrechte auf CRM-Tabellen** | Kundendaten könnten gelesen, geändert oder gelöscht werden | `RISIKO-CRM-Datenzugriff-2026-11-23.md` |
| „Anfrage über" zeigt die Homepage, aber nicht den Suchkanal | Kein belastbarer SEO- oder Ads-ROI | Kanal und Einstiegsseite ergänzen |
| GSC-Sync war bis Oktober 2026 rund 3 Monate ausgefallen | Lücken in BeaconIQ möglich | Direkt gegen die GSC-API prüfen |
| GSC hält nur 16 Monate | Ältere Vergleichsdaten gehen laufend verloren | Früh lokal archivieren |
| Neu-Verbinden in BeaconIQ löscht alle Property-Zuordnungen | Sync-Ausfall | Nicht neu verbinden, separaten Lesezugriff nutzen |
| Websites wurden am 23.11.2026 stark geändert | Frische Redesigns verfälschen Vorher-Nachher | Stichtag 23.11.2026 als Messpunkt führen |
| Mehrere Repos mit uncommitteten Änderungen | Audit und Live-Stand können abweichen | Audit gegen Live-Seiten, nicht gegen lokale Dateien |
| Formulare hängen an n8n und Supabase | Änderungen können Anfragen verlieren | Goldene Regel 13, Umsetzung nur im Website-Projekt |
