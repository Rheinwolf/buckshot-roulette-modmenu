# Buckshot Roulette – Mod Menu

> [!IMPORTANT]
> **Unofficial fan mod by [Rheinwolf](https://github.com/Rheinwolf).** I am **not** the developer of Buckshot Roulette, just a hobby modder.
> Buckshot Roulette is a game by **Mike Klubnika** (publisher: **CRITICAL REFLEX**). This project is not
> affiliated with or endorsed by them.
>
> **This repository contains no game data:** no game files, no extracted scripts, no models, textures or
> sounds. It only consists of the mod script and an installer. You need your own, legally purchased copy
> of the game.

A small mod menu for Buckshot Roulette (Steam version). Press **F1** to open it. The first time you open it,
a short intro plays:

![Intro](docs/intro.png)

![Mod menu](docs/menu.png)

## Features

| Option | Default | What it does | Leaderboard |
|---|---|---|---|
| **Memory aid** | **on** | Shows how many live and blank shells are left. The game announces these numbers itself when it loads the shotgun; you would just have to keep count. | stays open |
| **Cheat mode** | off | Also shows the exact order of the shells, all the time. The shell in the chamber is marked yellow. | blocked |
| **Duel mode** | off | The dealer knows every shell too. Cards on the table on both sides. | blocked |
| **Large display** | off | Doubles the size of the display in the top left. | no effect |
| **Sharp graphics** | off | *Experimental:* renders the game at your full monitor resolution instead of 960×540. Changes the look. | no effect |

While you play, the top left always shows whether the current run would still count for the leaderboard:

![Display in the top left](docs/hud.png)

*Left: memory aid only. Right: with cheat mode and duel mode.*

## Languages

The mod follows the **game's own language setting** automatically, including when you change it in the game's
settings menu while the game is running. There is nothing to configure.

It speaks all 16 languages the game supports: English, Estonian, Russian, Spanish (Latin America),
Spanish (Spain), French, Italian, Japanese, Korean, Polish, Portuguese, German, Turkish, Ukrainian,
Simplified Chinese and Traditional Chinese. Where possible, the translations use the game's own terms
(for example the words for live and blank shells, the dealer and "Double or Nothing").

Translations were written for this mod and are not official. If something reads wrong in your language,
feel free to open an issue or a pull request.

## Installation

1. Download **`buckshot-roulette-modmenu-vX.Y.Z.zip`** from the
   [latest release](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest) and unzip it.
2. Double-click **`install.bat`**. The installer finds the Steam installation automatically,
   also in other Steam libraries.
3. Start the game and press **F1**.

If the game lives somewhere else, pass the folder that contains `Buckshot Roulette.exe` by hand:

```powershell
.\install.ps1 -GamePath "D:\SteamLibrary\steamapps\common\Buckshot Roulette\Buckshot Roulette_windows"
```

If the installer says "No write access", right-click `install.bat` and choose **Run as administrator**
(Steam is often installed under `C:\Program Files (x86)`).

<details>
<summary>Manual installation</summary>

1. In the game folder (where `Buckshot Roulette.exe` is), create a folder `mods` and copy
   `mods/buckshot_modmenu.gd` into it.
2. Next to the exe, create a file `override.cfg` (UTF-8 without BOM). The path must be **absolute** and
   use forward slashes `/`:

   ```ini
   [autoload]

   BuckshotModMenu="C:/Program Files (x86)/Steam/steamapps/common/Buckshot Roulette/Buckshot Roulette_windows/mods/buckshot_modmenu.gd"
   ```

If an `override.cfg` already exists, add the `[autoload]` entry to it.
</details>

## Usage

- **F1** opens and closes the menu. The first time per game session, the intro plays: one click shows the
  whole text, the next one opens the menu.
- Click an option to toggle it. To turn on cheat mode or duel mode in the middle of a clean run, you have
  to click a second time within 4 seconds, so you don't lock yourself out of the leaderboard by accident.
- While the menu is open, the game receives no input.
- Settings are saved to `%APPDATA%\Godot\app_userdata\Buckshot Roulette\buckshot_modmenu.cfg`.

## Fairness and leaderboard

- The game only uploads a score in **"Double or Nothing"** mode, at the end of a run.
- The **memory aid** only shows what you could remember yourself: the numbers the game announces when it
  loads the shotgun, minus the shells that were fired or ejected in front of you. That is why the
  leaderboard stays open with it. If an **inverter** flips the shell in the chamber, the memory aid does
  not give that away. It shows "CHAMBER: INVERTED, UNKNOWN" and the numbers from before.
- As soon as **cheat mode or duel mode** was on during a run, even briefly, that run is marked. The mod then
  blocks the score upload for exactly that run. Turning the mode off again does not remove the mark.
  A new run starts clean.
- If the upload cannot be blocked safely (for example after a game update), cheat mode and duel mode have
  no effect in Double or Nothing. So the mod never uploads a cheated score.
- In **multiplayer** the mod is completely off.

Whether the memory aid counts as fair on a leaderboard is ultimately up to the developer and the community.
The mod only shows information the game announces itself.

## Uninstall

Double-click **`uninstall.bat`**. It removes the `override.cfg` (only if it was written by this mod),
restores an `override.cfg` that was backed up during installation, and deletes the mod file and settings.
By hand: delete `override.cfg` and `mods\buckshot_modmenu.gd` in the game folder.

## How it works

Buckshot Roulette runs on the Godot Engine 4. At startup, Godot reads an `override.cfg` next to the exe,
and through its `[autoload]` section the game loads the mod script as well. This means:

- **No game file is changed:** no patching of the exe, no unpacking of the game archive, no DLL,
  no memory hacking.
- At runtime, the mod reads the state of the running match, just like the game's own scripts do.
- For its display it uses the pixel font that comes with the installed game. The font is not included here.

## Compatibility

- Tested with **Buckshot Roulette V2.2.0 (Steam)** on Windows.
- Single-player only.
- Game updates can break the mod. If that happens, just run `uninstall.bat` or wait for an update.

## Help and community

- **Questions and help:** ask in [Discussions → Q&A](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions/categories/q-a).
- **Tips and ideas:** share them in [Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions).
- **FAQ and troubleshooting:** see the [wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki).
- **Bugs and translation fixes:** open an [issue](https://github.com/Rheinwolf/buckshot-roulette-modmenu/issues/new/choose).
- **Contributing:** see [CONTRIBUTING.md](CONTRIBUTING.md). Please follow the [Code of Conduct](CODE_OF_CONDUCT.md).
- **Security problems:** report them privately, see [SECURITY.md](SECURITY.md).
- **Accessibility:** see [ACCESSIBILITY.md](ACCESSIBILITY.md).

## Credits

- **Mod:** made by [Rheinwolf](https://github.com/Rheinwolf).
- **Buckshot Roulette:** a game by **Mike Klubnika**, published by **CRITICAL REFLEX**. The mod runs inside
  the game and uses its pixel font, but none of the game's content is included in this repository.

## License

The code of this mod is licensed under the [MIT License](LICENSE). Buckshot Roulette and all of the game's
content belong to their respective owners.
