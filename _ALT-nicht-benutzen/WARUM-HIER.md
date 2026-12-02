# Abgelegte Skripte — bitte nicht ausführen

Abgelegt am 19.09.2026.

## Install-CRM-Daily-Backup.command

Ein älterer Einrichter für die automatische Sicherung. Er schreibt denselben
Hintergrunddienst (`com.xmedia.crm-git-backup`) wie das aktuelle Skript — aber
mit einem schlechteren Inhalt:

| | veraltet (diese Datei) | aktuell (`CRM-Schritt-3-Backup-Einrichten.command`) |
|---|---|---|
| Zeitplan | nur 20:00 Uhr | 9, 12, 15, 18, 20 Uhr + beim Anmelden |
| Sichert | nur den CRM-Ordner | CRM + MCP-Server + x-media-Klammer |
| Datenbank | nein | ja, täglich 20:30 |

Ein versehentlicher Doppelklick hätte also die gute Einstellung überschrieben
und die Sicherung stillschweigend verschlechtert. Deshalb liegt die Datei hier.

**Richtig ist immer:** `CRM-Schritt-3-Backup-Einrichten.command` im Ordner darüber.

Gelöscht wurde nichts — die Datei ist vollständig erhalten und steht auch in der
Git-Historie (Commit `8bac205`).
