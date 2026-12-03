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
| **Memory aid** | **on** | Shows how many live and blank shells are left. The game announces these numbers itself when it loads the shotgun; you would just have to keep count. Below the numbers, one gray outline per shell. A shell you saw with the **burner phone** or the **magnifier** gets its color and moves along as shells are fired. | stays open |
| **Cheat mode** | off | Colors every shell in the row, so you see the exact order all the time. The shell in the chamber is marked yellow. | blocked |
| **Duel mode** | off | The dealer knows every shell too. Cards on the table on both sides. | blocked |
| **Large display** | off | Doubles the size of the display in the top left. | no effect |
| **Graphics** | original | Opens the graphics page: 3D resolution up to 8K, supersampling on top, a beta render limit up to 16x, MSAA, FXAA, TAA, texture filters up to 16x anisotropic, the retro filter and an FPS display. See [Graphics](#graphics). | no effect |

While you play, the top left always shows whether the current run would still count for the leaderboard.
The numbers and the shell row stay on screen the whole match, also between two loads ("0 LIVE 0 BLANK"),
so the display does not pop in and out:

![Display in the top left](docs/hud.png)

*Left: memory aid only. The burner phone showed that shell 3 is live, the rest is unknown (gray).
Right: with cheat mode and duel mode.*

## Graphics

The **Graphics** row opens a page of its own. **Click** a setting to switch to the next value and
**right-click** to go back to the previous one. Every setting starts at the game's original look, and
**[ RESET ]** brings all of it back at any time.

![Graphics page](docs/graphics.png)

*Example values.*

| Setting | Values | What it does |
|---|---|---|
| **3D resolution** | **Original**, 720p, 1080p, 1440p, 2160p (4K), 2880p (5K), 3240p (6K), 4320p (8K), Native | The resolution the 3D scene is rendered at. *Original* is the game's 960×540. *Native* is your screen. Values above your screen also work: the scene is rendered larger and scaled down. As soon as this is not *Original*, texts and menus are drawn sharp at window resolution too. |
| **Supersampling** | **Off**, 125 %, 150 %, 200 % | Multiplies the 3D resolution you picked, renders that and scales it down, for the cleanest edges. Very demanding. Also works with *Original*: 200 % renders 1920×1080 and keeps the pixel look. |
| **Render limit** | **2x**, 4x (beta), 8x (beta), 16x (beta) | How far the 3D resolution may go above your screen, per side. 2x is the engine's own limit. 4x, 8x and 16x are a beta that goes past it, see [Beta render limit](#beta-render-limit). **Turn off MSAA and TAA first**, or the game may freeze. Only has an effect when the 3D resolution is not *Original*. |
| **Upscaling** | **Bilinear**, FSR 1.0 | How the 3D picture is scaled up when it is smaller than the window (for example 720p on a 1440p monitor). FSR 1.0 is sharper. No effect at native resolution or above. |
| **MSAA** | **Off**, 2x, 4x, 8x | Smooths the edges of 3D objects. Costs a lot of performance. |
| **FXAA** | **Off**, On | Smooths edges as a post effect. Barely costs anything, the picture gets a little softer. |
| **TAA** | **Off**, On | Smooths edges and flickering over several frames. Can smear in motion. |
| **Texture filter** | **Original**, Bilinear, Trilinear, Anisotropic 2x, 4x, 8x, 16x | *Original* keeps the game's mix of pixel-sharp and smooth textures. The other values apply one filter to all 3D textures. Anisotropic filtering keeps textures sharp at flat angles, for example the table. Takes effect immediately, no restart. |
| **Retro filter** | **On**, Off | The game's own color reduction. It is on by default, like in the original. Turn it off for smooth color gradients. |
| **FPS display** | **Off**, On | Shows the frame rate and the current 3D resolution in the top right. |

**Bold** = the game's original look and the default.

- The settings are saved and applied again at the next start.
- They only change how the game is drawn on your own screen. They never affect the leaderboard.
- **Performance:** the game is already demanding in some rooms. On weak or integrated graphics, *Native*
  or more can cut the frame rate in half. If it stutters, try 720p or 1080p with FSR 1.0 and FXAA.
- **Engine limit:** the game runs on Godot 4.1, which renders the 3D scene at most at twice your screen
  resolution per side (four times the pixels). If resolution and supersampling together ask for more than
  the render limit allows, the mod uses the maximum and the FPS display adds "(MAX)". With render limit 2x,
  the maximum on a 1440p screen is 5120×2880 (5K), on a 4K screen 7680×4320 (8K). Godot 4.1 has no SMAA;
  for even smoother edges, add MSAA, FXAA or TAA.
- **Other aspect ratios** (16:10, 21:9, ...): the game always shows a 16:9 picture and fills the rest with
  black bars. The resolution values refer to the height of that 16:9 picture, so they work on any screen.
- Settings from v1.1.0 are taken over. The old resolution values 150 % and 200 % become *Native* with
  supersampling 150 % or 200 %.

### Beta render limit

Render limit **4x**, **8x** and **16x** go past the engine's 2x. The window then stops drawing 3D itself.
A hidden picture 2, 4 or 8 times the size of your screen picture renders the scene at up to 2x again, and
a filter averages it back down into the window. The game's own screen effects, like the retro filter,
still lie on top. Clicks work as usual.

- **It is a beta and extremely demanding.** Meant for testing what a strong graphics card can do. An
  integrated Intel GPU managed about 1 FPS at 10240×5760.
- **The highest picture is 15360×8640 (16K):** 4320p with 200 % supersampling. The render limit it needs
  depends on your screen: 4x on a 4K screen, 8x on 1080p and 1440p, 16x on smaller screens such as
  1366×768. If the render limit is lower, the mod renders as much as it allows and the FPS display adds
  "(MAX)". Godot 4.1 also clamps every 3D picture to 16384 pixels per side, on every graphics card.
- **Turn off MSAA and TAA before you go above 2x.** They work in the beta too, but multiply the graphics
  memory. Measured on an integrated Intel GPU: about 26 bytes per pixel without them, plus about 102 for
  8x MSAA and 53 for TAA. At 15360×8640 that is about 3.5 GB without MSAA and about 17 GB with 8x MSAA.
  Other cards differ. When the graphics memory runs out, the game freezes and has to be ended in the
  Task Manager.
- **Crash guard:** if the game does not end cleanly while the beta is on, the next start goes back to
  render limit 2x and shows a short note.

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
- On the graphics page, a click switches to the next value and a right-click to the previous one.
  **[ BACK ]** returns to the main page.
- While the menu is open, the game receives no input.
- Settings are saved to `%APPDATA%\Godot\app_userdata\Buckshot Roulette\buckshot_modmenu.cfg`.

## Fairness and leaderboard

- The game only uploads a score in **"Double or Nothing"** mode, at the end of a run.
- The **memory aid** only shows what you could remember yourself: the numbers the game announces when it
  loads the shotgun, minus the shells that were fired or ejected in front of you. That is why the
  leaderboard stays open with it. If an **inverter** flips the shell in the chamber, the memory aid does
  not give that away. It shows "CHAMBER: INVERTED, UNKNOWN" and the numbers from before.
- It also colors the shells **you** saw with the burner phone or the magnifier, and keeps track of them
  while shells are fired, ejected or inverted. That is the same information the game showed you. Shells
  the dealer looks at stay gray. After the next load, everything is unknown again.
- As soon as **cheat mode or duel mode** was on during a run, even briefly, that run is marked. The mod then
  blocks the score upload for exactly that run. Turning the mode off again does not remove the mark.
  A new run starts clean.
- If the upload cannot be blocked safely (for example after a game update), cheat mode and duel mode have
  no effect in Double or Nothing. So the mod never uploads a cheated score.
- In **multiplayer** the menu and all gameplay features are off. Only the graphics settings you chose
  stay active, because they just change how the game is drawn on your own screen.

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
- The graphics page uses Godot's own render settings (render scale, anti-aliasing, texture filters) and
  shows or hides the game's own color reduction filter. For the beta render limit it adds a hidden
  viewport of its own that shows the same 3D scene. It does not touch the game's settings file.
- For its display it uses the pixel font that comes with the installed game. The font is not included here.

## Compatibility

- Tested with **Buckshot Roulette V2.2.0 (Steam)** on Windows.
- Menu and gameplay features: single-player only. The graphics settings also apply in multiplayer.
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
