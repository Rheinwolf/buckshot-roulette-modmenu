<!-- translation: CONTRIBUTING.md e9b9f39391a80402 -->
# <a name="contributing"></a>Mitmachen

<!-- languages -->
[English](../../CONTRIBUTING.md) · [Eesti](../et/CONTRIBUTING.md) · [Русский](../ru/CONTRIBUTING.md) · [Español (Latinoamérica)](../es-419/CONTRIBUTING.md) · [Español (España)](../es/CONTRIBUTING.md) · [Français](../fr/CONTRIBUTING.md) · [Italiano](../it/CONTRIBUTING.md) · [日本語](../ja/CONTRIBUTING.md) · [한국어](../ko/CONTRIBUTING.md) · [Polski](../pl/CONTRIBUTING.md) · [Português](../pt/CONTRIBUTING.md) · **Deutsch** · [Türkçe](../tr/CONTRIBUTING.md) · [Українська](../uk/CONTRIBUTING.md) · [简体中文](../zh-Hans/CONTRIBUTING.md) · [繁體中文](../zh-Hant/CONTRIBUTING.md)
<!-- /languages -->

> [!NOTE]
> Diese Seite wurde mit KI-Hilfe aus dem Englischen übersetzt. Maßgeblich ist die [englische Fassung](../../CONTRIBUTING.md); weicht die Übersetzung ab, gilt das Englische. Verbesserungen sind sehr willkommen: [so hilfst du mit](../../CONTRIBUTING.md#translations).

Danke, dass du bei dieser Mod helfen willst! Sie ist ein kleines Hobbyprojekt, deshalb ist jede
Fehlermeldung, jede Übersetzungskorrektur und jede Idee willkommen.

Bitte halte dich in Issues, Discussions und Pull Requests an den [Verhaltenskodex](CODE_OF_CONDUCT.md).

## <a name="questions-and-help"></a>Fragen und Hilfe

Fragen, Hilfe und Tipps gehören in die [Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions),
nicht in die Issues. Das [Wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-de) hat eine
FAQ und eine Seite zur Fehlerbehebung.

## <a name="reporting-bugs"></a>Fehler melden

Öffne ein Issue mit dem Formular **Bug report** und gib an:

- die Mod-Version (oben rechts im Menü) und die Spielversion,
- die Sprache, auf die das Spiel eingestellt ist,
- was du gemacht hast, was passiert ist und was du erwartet hast,
- die `[ModMenu]`-Zeilen aus dem Spiel-Log, wenn du kannst.

Das Log liegt unter `%APPDATA%\Godot\app_userdata\Buckshot Roulette\logs\godot.log`. Es wird erst
vollständig geschrieben, wenn das Spiel beendet wird, also schließ das Spiel vorher.

> [!WARNING]
> Das Spiel-Log kann deinen **Steam-Namen und deine Steam-ID** enthalten. Füge nur die `[ModMenu]`-Zeilen
> und Fehlerzeilen ein und entferne alles Persönliche, bevor du postest.

Sicherheitsprobleme (zum Beispiel im Installer) sollten **nicht** in einem öffentlichen Issue gemeldet
werden. Siehe [SECURITY.md](SECURITY.md).

## <a name="translations"></a>Übersetzungen

Die Mod folgt der Spracheinstellung des Spiels und spricht alle 16 Sprachen des Spiels. Die
Übersetzungen wurden nicht von Muttersprachlern geprüft, deshalb sind Korrekturen sehr willkommen.

- Kleine Korrektur: Öffne ein Issue mit dem Formular **Translation fix**.
- Größere Änderungen: Öffne einen Pull Request.

Alle Texte stehen in der Tabelle `STRINGS` am Ende von
[`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd). Jede Sprache nutzt den eigenen Sprachcode des
Spiels (`EN`, `EE`, `RU`, `ES LATAM`, `ES`, `FR`, `IT`, `JA`, `KO`, `PL`, `PT`, `DE`, `TR`, `UA`, `ZHS`,
`ZHT`). Wenn du eine Übersetzung bearbeitest:

- Behalte jeden Schlüssel. Englisch (`EN`) ist die Referenz.
- Lass die Platzhalter genau so, wie sie sind (`%d` für Zahlen, `%s` für Text).
- Behalte die Zeilenumbrüche `\n` dort, wo der englische Text sie hat, damit das Menü sein Layout behält.
- Nutze die eigenen Wörter des Spiels, wo es sie gibt (scharfe und leere Patronen, der Dealer, „Double
  or Nothing“, der Inverter). Stell das Spiel auf deine Sprache und schau, wie es diese Dinge nennt.
- Behalte die Großschreibung bei Schriften, die sie haben, so wie das Spiel.

Das Setup hat seine eigene, kürzere Tabelle: [`setup/Strings.cs`](../../setup/Strings.cs), mit denselben
Sprachcodes. Es gelten dieselben Regeln, mit `{0}` und `{1}` als Platzhaltern. Steams Menünamen
(*Verwalten*, *Lokale Dateien durchsuchen*) sollten zu dem passen, was Steam in dieser Sprache anzeigt.
Bau nach einer Änderung das Setup (siehe unten) und schau dir das Fenster in deiner Sprache an: Starte es
mit `--lang <code>`, zum Beispiel `--lang PL`.

### <a name="the-documentation"></a>Die Dokumentation

Die README, diese Datei, [SECURITY.md](SECURITY.md), [ACCESSIBILITY.md](ACCESSIBILITY.md),
[CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) und das Wiki sind in dieselben 15 Sprachen übersetzt. Die
Übersetzungen entstanden mit KI-Hilfe, und Englisch bleibt die Hauptversion. Die Übersetzungen des
Repositorys liegen in [`translations/`](../../translations), ein Ordner pro Sprache (`et`, `ru`, `es-419`,
`es`, `fr`, `it`, `ja`, `ko`, `pl`, `pt`, `de`, `tr`, `uk`, `zh-Hans`, `zh-Hant`), mit denselben
Dateinamen wie auf Englisch. Die Wiki-Seiten einer Sprache enden mit ihrem Code, zum Beispiel `FAQ-de`.

- Korrigiere eine Übersetzung mit einem Pull Request, der nur diese Datei ändert, oder fürs Wiki mit dem
  Formular **Translation fix**.
- Lass die erste Zeile (`<!-- translation: ... -->`), die Sprachleiste und die Links so, wie sie sind.
- Die erste Zeile enthält eine Prüfsumme des englischen Textes, aus dem die Übersetzung entstand. Ändert
  sich der englische Text, schlägt die Prüfung unten fehl, bis auch die Übersetzungen nachgezogen sind,
  sodass sie nicht hinterherhinken können. Wenn du ein englisches Dokument änderst, nenn es in deinem Pull
  Request; übersetzen musst du es nicht selbst.
- Issues, Discussions und Pull Requests dürfen in deiner eigenen Sprache geschrieben sein.

## Code

- Die ganze Mod ist eine GDScript-Datei für die Godot-4.1-Engine des Spiels:
  [`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd).
- Rücke mit Tabs ein, wie im Rest der Datei.
- Code-Kommentare, Log-Zeilen, Commit-Nachrichten und die Doku sind auf **Englisch**.
- Nur Einzelspieler. Funktionen, die im Mehrspieler einen Vorteil verschaffen oder geschummelte
  Punktzahlen hochladen, werden nicht angenommen. Alles, was mehr zeigt als die Merkhilfe oder die Regeln
  ändert (Cheats und Mods), muss für diesen Lauf das Leaderboard und die Steam-Erfolge sperren.

### <a name="testing"></a>Testen

Alle automatischen Prüfungen laufen mit einem Befehl, im Ordner des Repositorys:

```powershell
powershell -ExecutionPolicy Bypass -File .github\check.ps1
```

Das dauert etwa eine Minute und endet mit „All good“ oder nennt die Prüfungen, die fehlgeschlagen sind:

- **Repository:** nur Mod-Dateien der erlaubten Arten (nie Spieldaten), keine Steam-IDs,
  Windows-Benutzerordner oder privaten E-Mail-Adressen in irgendeiner Datei, Skripte in reinem ASCII, die
  richtigen Zeilenenden.
- **Versionen:** `VERSION` in der Mod passt zur README, zum Bug-Formular und zu SECURITY.md.
- **PowerShell-Skripte:** [PSScriptAnalyzer](https://github.com/PowerShell/PSScriptAnalyzer) findet keine
  Warnungen oder Fehler.
- **Mod-Skript:** kompiliert in Godot 4.1.1, der Engine des Spiels, und seine Texte sind in allen 16
  Sprachen vollständig, mit denselben Platzhaltern wie auf Englisch.
- **Setup:** lässt sich bauen, und seine Texte sind in allen 16 Sprachen vollständig.
- **Installer:** [`.github/tests/installer_test.ps1`](../../.github/tests/installer_test.ps1) installiert,
  aktualisiert und entfernt die Mod mit `install.ps1`, den beiden .bat-Dateien und dem Setup in falschen
  Spielordnern im Temp-Ordner und probiert die Link-Angriffe aus [SECURITY.md](SECURITY.md) an beiden
  Installern aus.
- **README:** Die Statistiktabelle stimmt mit `.github\project-stats.ps1 -Markdown` überein.
- **Übersetzungen:** Jede Sprache hat alle fünf übersetzten Dokumente, jedes aus dem aktuellen englischen
  Text entstanden (die Prüfsumme in seiner ersten Zeile), und die Sprachleisten verlinken sie alle. Fett- und Kursivschrift muss in allen Dokumenten auf GitHub richtig erscheinen, auch neben koreanischem, japanischem oder chinesischem Text.

Der erste Lauf lädt Godot 4.1.1 und PSScriptAnalyzer 1.25.0 in diesen festen Versionen herunter (ihre
Prüfsummen werden kontrolliert), nach `%LOCALAPPDATA%\buckshot-modmenu-check`. Dein Spiel und deine
Mod-Einstellungen werden nicht angefasst. `-Step build,installers` führt nur einige Prüfungen aus (die
Namen stehen im Skript).

GitHub führt bei jedem Push und Pull Request dieselben Prüfungen aus
([`.github/workflows/check.yml`](../../.github/workflows/check.yml)); das Ergebnis erscheint neben dem Commit.

Führe danach `install.bat` aus und teste die Änderung im Spiel.

### <a name="the-setup"></a>Das Setup

Der grafische Installer ist [`setup/Setup.cs`](../../setup/Setup.cs) mit seinen Texten in
[`setup/Strings.cs`](../../setup/Strings.cs), ein Windows-Forms-Programm in C# 5, das der Compiler des .NET
Framework 4 auf jedem Windows 10 und 11 bauen kann, sodass kein SDK und kein Download nötig ist:

```powershell
powershell -ExecutionPolicy Bypass -File setup\build.ps1
```

Das schreibt `setup\bin\buckshot-roulette-modmenu-vX.Y.Z-setup.exe` (mit der Mod-Datei darin, die
Version aus `VERSION` in der Mod) und gibt ihre SHA256-Prüfsumme aus. `setup\bin` wird nicht committet.

Die Dateioperationen beider Installer sind ein einziges Stück Code: der C#-Block (`$ModFilesCode`) in
[`install.ps1`](../../install.ps1), den `install.ps1` mit `Add-Type` lädt und `build.ps1` ins Setup
kompiliert. Ändere das Installieren und Entfernen nur dort, halte es bei C# 5 und ASCII und behalte
seine Regeln bei (siehe [SECURITY.md](SECURITY.md)): Ordner offen gehalten, Dateien relativ zu ihnen
geöffnet, Verknüpfungen abgelehnt, nichts in eine bestehende Datei geschrieben. Das Setup kann auch ohne
Fenster laufen (`--install` oder `--uninstall`, optional mit `--path "<game folder>"`), was praktisch
ist, um es an einer Kopie des Spielordners zu testen. `--lang <code>` startet das Fenster in einer der
16 Sprachen statt der erkannten (Spielcode wie `DE` oder `ES LATAM` oder ein Windows-Name wie `pt-BR`).

## <a name="no-game-data"></a>Keine Spieldaten

> [!IMPORTANT]
> Dieses Repository darf nie Spieldaten enthalten: keine Spieldateien, keine extrahierten Skripte oder
> Szenen, keine Modelle, Texturen, Sounds oder Schriften. Pull Requests, die so etwas hinzufügen, werden
> geschlossen. Nur Mod-Code, der Installer und die Doku gehören hierher.

## Pull Requests

1. Forke das Repository und erstelle einen Branch.
2. Nimm deine Änderung vor und teste sie wie oben beschrieben (`.github\check.ps1` und im Spiel).
3. Aktualisiere alles, was die Änderung beschreibt: [README.md](README.md), die anderen Dokumente in
   diesem Repository und die Screenshots in `docs/`. Nur Mitwirkende mit Schreibrechten können das Wiki
   bearbeiten, also nenn in deinem Pull Request die Wiki-Seiten, die Änderungen brauchen.
4. Öffne einen Pull Request und füll die Checkliste aus.

GitHub führt dann die Prüfungen und sein Code-Scanning für den Pull Request aus. Ein Pull Request kommt
als genau ein Commit in `main`, deshalb zählt die Statistiktabelle auf seinem Branch ihn als einen Commit,
egal wie viele er hat. Jeder zusammengeführte Pull Request wird ein Release mit eigener Versionsnummer.
Änderungen des Betreuers gehen denselben Weg, über einen Pull Request.

Mit deinem Beitrag stimmst du zu, dass er unter der [MIT-Lizenz](../../LICENSE) steht.
