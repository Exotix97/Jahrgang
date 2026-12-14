# Jahrgang als echte iPhone-App

Dieser Ordner enthält das Spiel als iPhone-App-Projekt. GitHub baut daraus auf einem Mac in der Cloud eine App-Datei (.ipa), ganz ohne eigenen Mac. Mit Sideloadly auf deinem Windows-PC kommt sie dann aufs iPhone.

## 1. App bauen lassen (einmalig einrichten)
1. Auf github.com ein neues Repository anlegen, z. B. `jahrgang-app`, Sichtbarkeit **Public** (dann ist das Bauen kostenlos).
2. Den Inhalt dieses Ordners hochladen: alle Dateien und Ordner (auch `.github`) per Drag & Drop in „Add file → Upload files“ ziehen, dann „Commit changes“.
3. Oben auf **Actions** tippen. Der Lauf „iPhone-App bauen“ startet von selbst und dauert etwa 5 Minuten.
4. Wenn er grün ist: den Lauf öffnen, unten unter „Artifacts“ **Jahrgang-App** herunterladen und entpacken. Darin liegt `Jahrgang.ipa`.

Ist der Lauf rot, öffne ihn, kopiere die rote Fehlermeldung und schick sie Claude.

## 2. Auf das iPhone bringen (Windows-PC)
1. iTunes und iCloud **von apple.com** installieren (nicht aus dem Microsoft Store).
2. Sideloadly von sideloadly.io installieren und starten.
3. iPhone per Kabel anschließen und am iPhone „Vertrauen“ tippen.
4. `Jahrgang.ipa` in Sideloadly ziehen, deine Apple-ID eintragen, **Start** klicken.
5. Am iPhone: Einstellungen → Allgemein → VPN & Geräteverwaltung → deine Apple-ID → **Vertrauen**.
6. Beim ersten Start fragt iOS nach dem **Entwicklermodus**: Einstellungen → Datenschutz & Sicherheit → Entwicklermodus einschalten, iPhone neu starten.

## Wichtig zu wissen
- Mit einer kostenlosen Apple-ID läuft die App **7 Tage**. Danach in Sideloadly einfach erneut installieren. Der Spielstand bleibt dabei erhalten.
- Neue Spielversion: Claude schickt dir eine neue `Web/index.html`. Lade sie im Repository in den Ordner `Web` hoch (alte ersetzen), warte auf den grünen Lauf und installiere die neue `.ipa` wie oben.
- Die App sichert den Spielstand zusätzlich als Datei: Dateien-App → Auf meinem iPhone → Jahrgang.
