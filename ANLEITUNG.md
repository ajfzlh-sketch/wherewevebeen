# Weltkarte als eigene Website: Anleitung Schritt für Schritt

**Was du am Ende hast:** eine eigene Website, zum Beispiel unter `https://deinname.github.io/weltkarte`.

- Ansehen kann sie jeder, der den Link hat.
- Zum Eintragen gibt man auf der Seite ein gemeinsames Passwort ein.
- Die Seite selbst liegt kostenlos bei **GitHub**, die Einträge liegen kostenlos bei **Supabase**.

**Dauer:** etwa 20 Minuten.

**Vorbereitung:** Entpacke `weltkarte-website.zip`. Danach hast du einen Ordner `weltkarte-website` mit diesen Dateien:

- `index.html`
- `config.js`
- `countries.json`
- `cities.json`
- `globe.gl.min.js`
- `supabase.js`
- `setup.sql`
- `ANLEITUNG.md`
- den Ordner `towns`

---

## Teil A: Datenbank (Supabase)

**A1. Konto anlegen**
Gehe auf https://supabase.com und klicke auf **Start your project**. Melde dich an. Am einfachsten geht das mit **Continue with GitHub**, falls du schon ein GitHub-Konto hast.

**A2. Projekt anlegen**
1. Klicke auf **New project**.
2. Gib als Name `weltkarte` ein.
3. Denk dir ein **Database Password** aus. Du brauchst es später nicht mehr, notier es dir aber trotzdem.
4. Wähle als Region **Central EU (Frankfurt)**.
5. Klicke auf **Create new project** und warte ein bis zwei Minuten, bis das Projekt fertig ist.

**A3. Tabellen anlegen**
1. Klicke links auf **SQL Editor** (das Symbol mit `>_`).
2. Öffne die Datei `setup.sql` mit einem Texteditor und kopiere den kompletten Inhalt.
3. Füge ihn im SQL Editor ein.
4. Klicke unten rechts auf **Run**.

Danach sollte „Success. No rows returned“ erscheinen.

**A4. Gemeinsames Passwort festlegen**
1. Klicke links auf **Authentication** und dann auf **Users**.
2. Klicke auf **Add user** und dann auf **Create new user**.
3. Bei **Email** gibst du eine beliebige Adresse ein, zum Beispiel deine eigene. Es wird keine Mail verschickt.
4. Bei **Password** gibst du das gemeinsame Passwort ein, das du später weitergibst.
5. Lass **Auto Confirm User** angehakt und klicke auf **Create user**.

**A5. Selbst-Registrierung abschalten (wichtig!)**
1. Gehe unter **Authentication** auf **Sign In / Providers**. In manchen Versionen heißt der Punkt **Settings**.
2. Schalte **Allow new users to sign up** aus.
3. Klicke auf **Save**.

Ohne diesen Schritt könnte sich jemand ein eigenes Konto anlegen und ohne dein Passwort eintragen.

**A6. Zwei Werte kopieren**
1. Klicke links unten auf das Zahnrad **Project Settings** und dann auf **API** (manchmal auch **Data API** oder **API Keys**).
2. Kopiere die **Project URL**. Sie sieht so aus: `https://abcdefgh.supabase.co`
3. Kopiere den **anon public** Key. Das ist der lange Text, der mit `eyJ…` beginnt.

Leg beide Werte kurz in einer Notiz ab.

---

## Teil B: Website (GitHub)

**B1. Konto anlegen**
Gehe auf https://github.com und klicke auf **Sign up**, falls du noch kein Konto hast. Dein Benutzername erscheint später in der Adresse der Website.

**B2. Repository anlegen**
1. Klicke oben rechts auf **+** und dann auf **New repository**.
2. Gib bei **Repository name** `weltkarte` ein.
3. Wähle **Public**. Das ist für die kostenlose Website nötig und unbedenklich, denn dein Passwort steht nirgends in den Dateien.
4. Klicke auf **Create repository**.

**B3. Dateien hochladen**
1. Klicke auf der neuen, noch leeren Seite auf den Link **uploading an existing file**.
2. Öffne den Ordner `weltkarte-website` und markiere **alles darin**, also alle Dateien und den Ordner `towns`. Markiere nicht den Ordner `weltkarte-website` selbst.
3. Ziehe die Auswahl ins Browserfenster.
4. Warte, bis alle Dateien in der Liste stehen, und klicke unten auf **Commit changes**.

Danach sollte in der Dateiliste auch der Ordner `towns` zu sehen sein. Fehlt er, weil dein Browser keine Ordner annimmt:

1. Klicke auf **Add file → Upload files**.
2. Ziehe den Ordner `towns` noch einmal einzeln hinein.
3. Klicke auf **Commit changes**.

**B4. Werte in `config.js` eintragen**
1. Klicke in der Dateiliste auf `config.js`.
2. Klicke oben rechts auf den Stift (**Edit this file**).
3. Ersetze diese drei Platzhalter:
   - `YOUR_SUPABASE_URL` durch deine Project URL aus A6
   - `YOUR_SUPABASE_ANON_KEY` durch deinen anon Key aus A6
   - `YOUR_SHARED_USER_EMAIL` durch die E-Mail-Adresse aus A4

   Die einfachen Anführungszeichen `'…'` bleiben dabei stehen.
4. Klicke oben rechts auf **Commit changes…** und dann noch einmal auf **Commit changes**.

**B5. GitHub Pages einschalten**
1. Klicke oben im Repository auf **Settings**.
2. Klicke links auf **Pages**.
3. Wähle unter **Build and deployment → Branch** `main` und daneben `/ (root)`.
4. Klicke auf **Save**.
5. Warte ein bis zwei Minuten und lade die Seite neu.

Oben erscheint dann: „Your site is live at `https://DEINNAME.github.io/weltkarte/`“. Das ist deine Website.

---

## Teil C: Testen und alte Einträge übernehmen

**C1. Testen**
1. Öffne deine Website. Der Globus sollte erscheinen.
2. Unten im Menü sollte stehen: „You're viewing the map. Unlock editing to add places.“
3. Gib im Menü das gemeinsame Passwort ein und klicke auf **Unlock**.

**C2. Alte Einträge übernehmen**
1. Öffne die Claude-Version der Karte.
2. Klicke ganz unten im Menü auf **Export all data (JSON)** und speichere die Datei `weltkarte-data.json`.
3. Öffne deine neue Website. Sie muss entsperrt sein.
4. Klicke ganz unten im Menü auf **Import data from the Claude map (JSON)**.
5. Wähle die Datei aus.

Jetzt sollten alle Reisenden und Orte da sein.

**C3. Weitergeben**
Schick der Person den Link und das Passwort. Sie entsperrt die Seite einmal und bleibt auf ihrem Gerät entsperrt.

---

## Später

**Passwort ändern**
1. Öffne in Supabase **Authentication → Users**.
2. Klicke beim Benutzer auf die drei Punkte und dann auf **Change password**.

An der Website musst du dafür nichts ändern.

**Updates**
Sag Claude, was sich ändern soll. Du bekommst die geänderten Dateien.

1. Klicke im Repository auf **Add file → Upload files**.
2. Ziehe die neuen Dateien hinein und klicke auf **Commit changes**.

Lade dabei **nie** die Datei `config.js` aus dem Paket hoch, denn deine ausgefüllte Version liegt schon auf GitHub.

Wenn du GitHub mit Claude verbindest, kann Claude Updates auch direkt einspielen. Deine Einträge bleiben bei jedem Update erhalten, weil sie in Supabase liegen.

**Wenn etwas nicht klappt**
Mach einen Screenshot und schick ihn Claude. Hilfreich ist auch die Browser-Konsole: Taste F12, dann der Reiter **Console**.
