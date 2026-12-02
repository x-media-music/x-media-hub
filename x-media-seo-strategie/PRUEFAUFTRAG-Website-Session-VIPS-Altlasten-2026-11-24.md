# Prüfauftrag 2 an die Website-Session: VIPS-Altlasten (llms.txt, Gründungsjahr)

> Von: SEO-Session, 24.11.2026. Folgt auf deine Rückmeldung zum ersten VIPS-Prüfauftrag („OK zum Deploy", Befunde unter Punkt 4).
> **Bitte nur prüfen, nichts pushen und nichts deployen.**

## Reihenfolge

1. Dirk startet zuerst `x-media/VIPS-Partyband-Stuttgart-LIVE.command` mit den 8 bereits geprüften Dateien.
2. Danach startet er `x-media/VIPS-Altlasten-LIVE.command`, also dieses Paket. Das Skript bricht ab, wenn `origin/main` nicht genau der Commit aus Schritt 1 ist, das heißt Elternteil `2937362` und Betreff beginnt mit „seo: Startseite mit Abschnitt". Es committet nur die 3 Dateien unten.

## Was geändert wurde (3 Dateien, zusätzlich zu den 8 aus Paket 1, uncommitted im selben Arbeitsordner)

| Datei | Änderung |
|---|---|
| `public/llms.txt` | **Komplett neu.** Bisher stand dort die Hofbräu-Datei. Jetzt enthält sie nur VIPS-Fakten, die schon auf der Seite stehen oder von Dirk bestätigt sind. Gründungsjahr, Gründer und Auftrittszahl pro Jahr kommen nicht vor. Links nur auf vips-partyband.de, und nur auf Seiten aus der Sitemap. Social-Links stehen wie in `JsonLd.tsx`. Betreiber ist x-media event GmbH, wie im Footer. |
| `src/app/[locale]/layout.tsx` | Die Twitter-Beschreibung „Party · Power · Music aus Stuttgart. Live-Band seit 2005 für Volksfest, Firmenfeier, Hochzeit, Open-Air." heißt jetzt „Die Partyband aus Stuttgart, seit über 20 Jahren live für Festzelt, Volksfest, Stadtfest und Open Air." |
| `src/components/JsonLd.tsx` | `foundingDate: '2003'` ist entfernt. |

**Entscheidung von Dirk (24.11.):** Das echte Gründungsjahr soll **nicht** genannt werden. „Seit über 20 Jahren" reicht.

**Lokal geprüft:** `tsc` und Build ohne Fehler. `/llms.txt` liefert die neue Datei. Auf der Startseite gibt es kein `foundingDate` und kein „seit 2005" mehr.

## Bitte prüfen

1. Stimmen alle Links in `llms.txt`, also Seiten, die live mit 200 antworten und indexierbar sind? Wird dort etwas behauptet, das nicht auf der Website steht?
2. Gibt es noch weitere Stellen mit Hofbräu-Fakten oder einem Gründungsjahr?
3. Spricht etwas gegen die Reihenfolge der zwei Skripte?

## Bewusst NICHT in diesem Paket: Fanclub-Seite

Laut Dirk gibt es **keinen VIPS-Fanclub**. `/reservisten-club` ist trotzdem live mit Status 200, mit der Hofbräu-Fanclub-Seite und dem Formular `ReservistenForm.tsx`, das an `/api/reservisten` (DOI über Brevo) geht. Die SEO-Session fasst keine Formulare an, das ist bis Stufe 6 gesperrt. **Bitte zusammen mit der CRM-Session entscheiden und umsetzen**, wie Seite, Formular und API stillgelegt werden. Die Texte `home.reservisten*` in `messages/*.json` werden laut Code nicht angezeigt.

## Erwartete Antwort

**„OK zum Deploy"** oder Befunde mit Datei und Zeile.
