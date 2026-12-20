# Flöten-Zoo

Ein Lernspiel für Sopran-Blockflöte für Kinder ab etwa 5 Jahren. Jeder Ton ist ein Tier. Die App hört über das Mikrofon zu und zeigt sofort, ob der richtige Ton gespielt wurde.

- **Spiele:** Tier-Ruf, Tier-Memory, Tic-Tac-Toe und Flöten-Battle. In jedem Spiel darf das Kind erst ziehen, wenn es den Ton richtig gespielt hat.
- **Weitere Spiele:** Echo-Spiel (Töne nachspielen), Atem-Tier (Ton lang halten, Rekord je Ton) und Duett mit 4 Kinderliedern und 16 Weihnachtsliedern. Die Melodien sind gemeinfrei (18./19. Jahrhundert oder älter); beim Anhören spielen auf Wunsch zweite Stimme, Klavier (Akkorde) und Cajon mit – jeweils live zuschaltbar.
- **Werkzeuge:** Takt-Tier (Metronom, mit oder ohne Ton) und Mikrofon-Test mit Stimmgerät.
- **Für die Lehrkraft:** Kinderprofile, Punkte, ein Tierweg mit 13 Tönen pro Kind (bis F hoch), die nächsten Schritte, eine Übersicht und eine Hausaufgaben-Notiz.
- **Für zu Hause (mit Online-Datenbank):** Jedes Kind meldet sich mit seinem 8-stelligen Zoo-Code an und sieht nur sein eigenes Profil.

## Dateien

| Datei | Inhalt |
|---|---|
| `index.html` | Die ganze App (Aufbau, Aussehen, Spiele, Tonerkennung) – ab Version 3.0 mit Startseite |
| `klassisch/index.html` | Die alte Ansicht (Version 2.3) zum Vergleichen |
| `config.js` | Zugangsdaten zur Online-Datenbank. Leer = Speichern nur im Browser |
| `fonts/` | Die Schriften Baloo 2 und Nunito, lokal statt von Google (Datenschutz). Lizenz: SIL Open Font License |
| `supabase/schema.sql` | Richtet die Datenbank ein (Tabelle, Zugriffsschutz, Zugang per Zoo-Code) |
| `.nojekyll` | Sorgt dafür, dass GitHub Pages die Dateien unverändert ausliefert |

Es gibt keinen Build-Schritt und keine Abhängigkeiten. Die Dateien werden so, wie sie sind, auf einen Webserver gelegt.

## Lokal ausprobieren

Im Projektordner `python3 -m http.server 8000` starten und `http://localhost:8000` öffnen. Auf `localhost` erlaubt der Browser das Mikrofon auch ohne HTTPS.

## Online stellen

Das Mikrofon funktioniert nur über eine verschlüsselte Adresse (HTTPS). Alle Varianten hier bieten das kostenlos.

- **GitHub Pages:** Im Repository unter *Settings → Pages* bei *Source* „Deploy from a branch“, Branch `main` und Ordner `/ (root)` wählen. Die App läuft dann unter `https://BENUTZERNAME.github.io/floeten-zoo/`. Mit einem kostenlosen GitHub-Konto geht das nur bei einem **öffentlichen** Repository.
- **Privates Repository:** Bei Netlify oder Cloudflare Pages mit GitHub anmelden, das Repository auswählen, kein Build-Befehl, Ausgabeordner `/`. Jede Änderung im Repository wird automatisch übernommen.

Hinweis: Was im Browser läuft, kann jeder, der die App öffnet, grundsätzlich einsehen. Ein privates Repository schützt den Quellcode und den Verlauf, nicht die ausgelieferte Seite. Daten der Kinder stehen nie im Code.

## Online-Datenbank einrichten (Supabase)

1. Auf [supabase.com](https://supabase.com) ein Konto anlegen und ein neues Projekt erstellen. **Region: Frankfurt (eu-central-1)**, damit die Daten in der EU liegen. Die Region lässt sich später nicht ändern.
2. **Datenbank einrichten:** Im Projekt links *SQL Editor* öffnen, den Inhalt von `supabase/schema.sql` einfügen und auf *Run* klicken.
3. **Konto für die Lehrkraft anlegen:** *Authentication → Users → Add user → Create new user*. E-Mail und Passwort eingeben und „Auto Confirm User“ anhaken.
4. **Fremde Anmeldungen abschalten:** *Authentication → Sign In / Providers* (je nach Version auch *Settings*): „Allow new users to sign up“ ausschalten. Dann kann sich niemand sonst ein Konto anlegen.
5. **Zugangsdaten eintragen:** *Project Settings → API Keys* (bzw. *API*): die **Project URL** und den **öffentlichen Schlüssel** („publishable“ oder „anon public“) in `config.js` eintragen. **Niemals den geheimen Schlüssel** („secret“ bzw. „service_role“) eintragen.
6. App öffnen, „Ich bin die Lehrkraft“ wählen und anmelden. Kinder, die schon im Browser gespeichert sind, lassen sich mit einem Klick übernehmen.
7. Jedes Kind hat auf seiner Seite einen **Zoo-Code**. Damit meldet es sich zu Hause über „Ich bin ein Kind“ an. Falls ein Code weitergegeben wurde: „Neuen Code erzeugen“.

**Kostenloser Supabase-Tarif:** Er reicht für eine Flötenklasse locker. Ein Projekt wird aber pausiert, wenn es etwa eine Woche nicht genutzt wurde, zum Beispiel in den Ferien. Im Dashboard lässt es sich wieder starten. Der Pro-Tarif (ca. 25 $/Monat) pausiert nicht. Die aktuellen Bedingungen stehen auf supabase.com/pricing.

### Was wo gespeichert wird

| | Ohne Datenbank (`config.js` leer) | Mit Supabase |
|---|---|---|
| Ort | Im Browser des jeweiligen Geräts | Datenbank in Frankfurt |
| Gespeichert | Vorname, Lieblingstier, Punkte, Tierweg, Notiz, Zoo-Code | dasselbe, zusätzlich die E-Mail der Lehrkraft (Anmeldung) |
| Wer sieht es | Nur dieses Gerät | Die Lehrkraft. Das Kind nur sein eigenes Profil per Code |
| Ton | Wird nie gespeichert oder verschickt. Das Mikrofon wird live im Browser ausgewertet | wie links |

## Datenschutz (Hinweis, keine Rechtsberatung)

Sobald Daten von Kindern online gespeichert werden, ist die Lehrkraft dafür verantwortlich (DSGVO):

- **Datenschutzerklärung** und **Einwilligung der Eltern** einholen
- nur **Vornamen oder Spitznamen** speichern
- mit Supabase den **Auftragsverarbeitungsvertrag (DPA)** abschließen (supabase.com/legal/dpa)
- wenn die App im Rahmen des Unterrichts angeboten wird, vermutlich ein **Impressum**

## Rechte

© Alle Rechte vorbehalten. Die Schriften stehen unter der SIL Open Font License (siehe `fonts/`).
