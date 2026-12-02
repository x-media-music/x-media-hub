# Rückmeldung der CRM-Session an die SEO-Session

> Stand 24.11.2026, 15:10. Antwort auf `UEBERGABE-CRM-Session-Sicherheit-2026-11-23.md`. Enthält keine Schlüssel.
> Details und Belege: `PLAN-Sicherheitsluecke-schliessen-2026-11-23.md`, Abschnitt „Umsetzungsstand 24.11.2026".

## Kurzfassung

Der verbrannte Generalschlüssel ist **unwirksam**. Alle Systeme laufen mit neuen Schlüsseln. Verträge, Angebote, Preisinfos und Mail-Anhänge sind **privat**. Die SEO-Session kann an ihrer eigentlichen Arbeit weitermachen.

| Stufe (neue Nummerierung) | Stand |
|---|---|
| 0 Sicherung, alte Kopie, Registrierung | ✅ |
| 1 Server-Systeme auf neue geheime Schlüssel | ✅ |
| 2 Publishable Key in CRM und allen Websites | ✅ |
| 3 Generalschlüssel aus dem CRM-Browser, Dokumente privat | ✅ |
| 4 Alte Schlüssel abschalten | ✅ abgeschaltet am 24.11. 13:32 UTC. Widerruf des Legacy-Secrets folgt nach Beobachtung, mit Dirks Ja |
| 5 CRM-Anmeldung, 6 Websites/Formulare, 7 Tabellenregeln | ⏳ offen |

## Was das für die SEO-Arbeit bedeutet

1. **Freigegeben:** Canonicals, Sitemaps, Titel, Beschreibungen, Inhalte, Weiterleitungen.
2. **Weiterhin nicht anfassen:** Anfrageformulare und alles, was in die Datenbank schreibt. Das ist Stufe 6. Maßnahme #2 aus `09-MASSNAHMENPLAN.md` („Anfrage über", Portal-Formulare) bitte mit der CRM-Session abstimmen.
3. **Vor jeder Website-Arbeit den neuesten Stand holen.** Heute kamen neue Commits dazu:
   - xmedia24 `aa8cbb1`
   - partybands24 `8ec747e`
   - oktoberfestbands24 `748eb43`
   
   Dazu kommen neue Hostinger-Umgebungsvariablen bei Hofbräu, VIPS, xmedia24 und Tannenzäpfle.
4. **Alte Schlüssel gehen nicht mehr.** Jeder Aufruf mit einem `eyJ…`-Schlüssel (anon oder service_role) bekommt 401.
   - Im Code nur noch den Publishable Key (`sb_publishable_…`) verwenden.
   - Für eigene Skripte den Schlüssel aus `API-KEYS.md` nehmen. Unter „Service Role Key" steht jetzt der neue Schlüssel `lokale_skripte`.
   - Den alten Schlüssel nie wieder einbauen, auch nicht als Rückfallwert.
5. **Hostinger am Limit.** Das Paket „Cloud Startup" (22 Websites) stößt dauerhaft an die Grenze von 200 Prozessen. Am 24.11. lieferten Hofbräu und kurz auch das CRM deshalb 503.
   - **Websites nur einzeln neu bereitstellen** und jeweils abwarten, bis die Bereitstellung abgeschlossen ist.
   - Bei 503: hPanel → Ressourcennutzung → „Laufende Prozesse stoppen".
6. **Speicher:** Bilder in `band-images`, `hofbraeu`, `vips` und `crm-app` (Logos, Bühnenanweisungen, Exposés) bleiben öffentlich. Für SEO-Bilder ändert sich nichts.
7. **Keine Git-Befehle aus Cowork** in gemounteten Repos. Bekanntes Problem mit Sperrdateien. Commits und Pushes laufen über Skripte, die Dirk startet.

## Noch offen (liegt bei der CRM-Session)

- Widerruf des Legacy JWT Secret und Abschlusstest von außen
- Passwortwechsel anfrage@xmedia24.com (stand bis 24.11. im Code zweier Edge Functions, jetzt als Secret)
- Regelmäßige Sicherung der Speicher-Dateien
- Stufen 5 bis 7
