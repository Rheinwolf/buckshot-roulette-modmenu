# Buckshot Roulette – Mod-Menü

> [!IMPORTANT]
> **Inoffizielle Fan-Mod.** Ich bin **nicht** der Entwickler von Buckshot Roulette, sondern nur Hobby-Modder.
> Buckshot Roulette ist ein Spiel von **Mike Klubnika** (Publisher: **CRITICAL REFLEX**). Dieses Projekt steht in
> keiner Verbindung zu ihnen.
>
> **Dieses Repository enthält keine Spieldaten:** keine Spieldateien, keine extrahierten Skripte, keine Modelle,
> Texturen oder Sounds. Es besteht nur aus dem Mod-Skript und einem Installer. Du brauchst deine eigene,
> legal gekaufte Kopie des Spiels.

Ein kleines Mod-Menü für Buckshot Roulette (Steam-Version). Mit **F1** öffnest du es, und beim ersten Öffnen kommt
ein kurzes Intro:

![Intro](docs/intro.png)

![Mod-Menü](docs/menu.png)

## Funktionen

| Option | Standard | Was sie macht | Leaderboard |
|---|---|---|---|
| **Merkhilfe** | **an** | Zeigt, wie viele scharfe und leere Patronen noch übrig sind. Das sagt dir das Spiel beim Laden selbst an, du müsstest nur mitzählen. | bleibt offen |
| **Cheat-Modus** | aus | Zeigt zusätzlich dauerhaft die genaue Reihenfolge der Patronen. Gelb markiert ist die Patrone im Lauf. | gesperrt |
| **Duell-Modus** | aus | Auch der Dealer kennt jede Patrone. Offene Karten auf beiden Seiten. | gesperrt |
| **Große Anzeige** | aus | Verdoppelt die Anzeige oben links. | egal |
| **Scharfe Grafik** | aus | *Experimentell:* rendert das Spiel in voller Monitor-Auflösung statt 960×540. Ändert den Look. | egal |

Oben links siehst du während des Spiels immer, ob dieser Lauf noch fürs Leaderboard zählen würde:

![Anzeige oben links](docs/hud.png)

*Links nur die Merkhilfe, rechts mit Cheat- und Duell-Modus.*

## Installation

1. Oben auf **Code → Download ZIP** klicken und das ZIP entpacken.
2. **`install.bat`** doppelklicken. Der Installer findet die Steam-Installation automatisch,
   auch in anderen Steam-Bibliotheken.
3. Spiel starten und **F1** drücken.

Wenn das Spiel woanders liegt, gibst du den Ordner mit der `Buckshot Roulette.exe` von Hand an:

```powershell
.\install.ps1 -GamePath "D:\SteamLibrary\steamapps\common\Buckshot Roulette\Buckshot Roulette_windows"
```

Meldet der Installer „Keine Schreibrechte“, die `install.bat` per Rechtsklick **als Administrator** ausführen
(Steam liegt oft unter `C:\Program Files (x86)`).

<details>
<summary>Manuelle Installation</summary>

1. Im Spielordner (dort, wo `Buckshot Roulette.exe` liegt) einen Ordner `mods` anlegen und
   `mods/buckshot_modmenu.gd` hineinkopieren.
2. Daneben eine Datei `override.cfg` anlegen (UTF-8 ohne BOM). Der Pfad muss **absolut** sein und
   Schrägstriche `/` verwenden:

   ```ini
   [autoload]

   BuckshotModMenu="C:/Program Files (x86)/Steam/steamapps/common/Buckshot Roulette/Buckshot Roulette_windows/mods/buckshot_modmenu.gd"
   ```

Gibt es schon eine `override.cfg`, den `[autoload]`-Eintrag dort ergänzen.
</details>

## Bedienung

- **F1** öffnet und schließt das Menü. Beim ersten Öffnen pro Spielstart kommt das Intro: ein Klick zeigt den
  ganzen Text, der nächste öffnet das Menü.
- Optionen schaltest du per Klick um. Willst du Cheat- oder Duell-Modus mitten in einem sauberen Lauf
  einschalten, musst du innerhalb von 4 Sekunden ein zweites Mal klicken. So sperrst du dir das Leaderboard
  nicht aus Versehen.
- Solange das Menü offen ist, bekommt das Spiel keine Eingaben.
- Die Einstellungen landen in `%APPDATA%\Godot\app_userdata\Buckshot Roulette\buckshot_modmenu.cfg`.

## Fairness und Leaderboard

- Das Spiel lädt **nur im Modus „Double or Nothing“** einen Score hoch, und zwar am Ende eines Laufs.
- Die **Merkhilfe** zeigt nur, was du dir auch selbst merken könntest: die Zahl, die das Spiel beim Laden ansagt,
  minus die Patronen, die vor deinen Augen verschossen oder ausgeworfen wurden. Deshalb bleibt das
  Leaderboard damit offen. Dreht ein **Inverter** die Patrone im Lauf um, verrät die Merkhilfe das nicht.
  Sie zeigt dann „IM LAUF: UMGEDREHT, UNBEKANNT“ und die Zahlen von vorher.
- Sobald **Cheat- oder Duell-Modus** in einem Lauf auch nur kurz an war, ist dieser Lauf markiert. Die Mod
  blockiert dann den Score-Upload für genau diesen Lauf. Wieder ausschalten hebt die Markierung nicht auf.
  Ein neuer Lauf startet sauber.
- Lässt sich der Upload nicht sicher blockieren (etwa nach einem Spiel-Update), bleiben Cheat- und Duell-Modus
  im Double or Nothing wirkungslos. Die Mod lädt also nie einen geschummelten Score hoch.
- Im **Multiplayer** ist die Mod komplett aus.

Ob die Merkhilfe auf einer Bestenliste als fair gilt, entscheiden am Ende der Entwickler und die Community.
Die Mod zeigt dabei nur Informationen, die das Spiel selbst ansagt.

## Deinstallieren

**`uninstall.bat`** doppelklicken. Das entfernt die `override.cfg` (nur wenn sie von dieser Mod stammt),
stellt eine vorher gesicherte `override.cfg` wieder her und löscht Mod-Datei und Einstellungen.
Von Hand: `override.cfg` und `mods\buckshot_modmenu.gd` im Spielordner löschen.

## So funktioniert's

Buckshot Roulette läuft auf der Godot Engine 4. Godot liest beim Start eine `override.cfg` neben der exe,
und über deren `[autoload]`-Abschnitt lädt das Spiel das Mod-Skript zusätzlich. Dabei gilt:

- **Keine Spieldatei wird verändert:** kein Patchen der exe, kein Entpacken des Spielarchivs, keine DLL,
  kein Speicher-Hack.
- Die Mod liest zur Laufzeit den Zustand der laufenden Partie, so wie die Skripte des Spiels selbst.
- Für die Anzeige nutzt sie die Pixel-Schrift, die das installierte Spiel mitbringt. Die Schrift wird nicht mitgeliefert.

## Kompatibilität

- Getestet mit **Buckshot Roulette V2.2.0 (Steam)** unter Windows.
- Nur Einzelspieler.
- Spiel-Updates können die Mod kaputt machen. Dann einfach `uninstall.bat` ausführen oder auf ein Update warten.

## Lizenz

Der Code dieser Mod steht unter der [MIT-Lizenz](LICENSE). Buckshot Roulette und alle Inhalte des Spiels
gehören ihren Urhebern.
