# Buckshot Roulette – Mod Menu

<!-- languages -->
**English** · [Eesti](translations/et/README.md) · [Русский](translations/ru/README.md) · [Español (Latinoamérica)](translations/es-419/README.md) · [Español (España)](translations/es/README.md) · [Français](translations/fr/README.md) · [Italiano](translations/it/README.md) · [日本語](translations/ja/README.md) · [한국어](translations/ko/README.md) · [Polski](translations/pl/README.md) · [Português](translations/pt/README.md) · [Deutsch](translations/de/README.md) · [Türkçe](translations/tr/README.md) · [Українська](translations/uk/README.md) · [简体中文](translations/zh-Hans/README.md) · [繁體中文](translations/zh-Hant/README.md)
<!-- /languages -->

> [!IMPORTANT]
> **Unofficial fan mod by [Rheinwolf](https://github.com/Rheinwolf).** I am **not** the developer of Buckshot Roulette, just a hobby modder.
> Buckshot Roulette is a game by **Mike Klubnika** (publisher: **CRITICAL REFLEX**). This project is not
> affiliated with or endorsed by them.
>
> **This repository contains no game data:** no game files, no extracted scripts, no models, textures or
> sounds. It only consists of the mod script and its installers (plus screenshots of the game in `docs/`).
> You need your own, legally purchased copy of the game.

A small mod menu for Buckshot Roulette (Steam version). Press **F1** to open it. On the game's main menu,
the line with the game's version at the bottom left shows that the mod is loaded, for example
`V2.2.0 (STEAM) - V1.8.0 MOD MENU LOADED (BY RHEINWOLF)`. The first time you open the menu, a short intro
plays:

![Intro](docs/intro.png)

![Mod menu](docs/menu.png)

## What the engine can do

The game's own engine, with the mod's graphics settings turned all the way up and rendered at
**15360×8640 (16K)**. Not a single new texture or model: only what the installed game ships with.

[![The dealer's table, rendered at 15360x8640 and scaled down to 3840x2160](docs/render-table-4k.jpg)](docs/render-table-4k.jpg)

![Left: the game's own 960x540 picture. Right: the same view, rendered at 15360x8640](docs/render-compare.jpg)

![The dealer's face: 192x108 pixels in the original, 3072x1728 pixels with the mod](docs/render-zoom.jpg)

<details>
<summary>More renders</summary>

![The player's view of the table](docs/render-player-view.jpg)

![The player's view: original and mod side by side](docs/render-compare-player-view.jpg)

![The dealer up close](docs/render-dealer.jpg)

![The restroom](docs/render-restroom.jpg)

![The defibrillator and the boombox](docs/render-defibrillator.jpg)

![The club](docs/render-club.jpg)

![A guest of the club](docs/render-smoker.jpg)
</details>

*How these were made:* each picture is one frame of 15360×8640, rendered on a GeForce RTX 3050 (6 GB) at
about 1 frame per second, then scaled down to 4K or 1080p. Settings: anisotropic filtering 16x, shadow
resolution 16384, shadow filter Ultra, FXAA, debanding, retro filter off. The camera sits at the game's own
camera positions. For these pictures the scene ran without the game's scripts, so nothing lies on the table
and the click markers `[ ]` are always visible. The "original" side is the game's own 960×540 picture with
its retro filter, enlarged without smoothing. In the game, the same size is 3D resolution 4320p with 200 %
supersampling and render limit 8x on a 1080p or 1440p screen (see [Beta render limit](#beta-render-limit)).

## Features

| Option | Default | What it does | Leaderboard and achievements |
|---|---|---|---|
| **Memory aid** | **on** | Shows how many live and blank shells are left. The game announces these numbers itself when it loads the shotgun; you would just have to keep count. Below the numbers, one gray outline per shell. A shell you saw with the **burner phone** or the **magnifier** gets its color and moves along as shells are fired. | stay open |
| **Large display** | off | Doubles the size of the shell display. | no effect |
| **Debug log** | off | Writes what the mod does, FPS, stutters and errors into `mods\buckshot_modmenu.log` in the game folder, line by line as it happens. At most 128 MB, kept across sessions, so problems can be tracked down later. See [Debug log](#debug-log). | no effect |
| **Cheats** | off | Opens the cheats page with four tabs: the shell order, invulnerable, refill your lives, the dealer down to 1 life, choose the item you draw, your items per load, flip the chambered shell, double damage and endless handcuffs. See [Cheats](#cheats). | blocked |
| **Mods** | original | Opens the mods page with three tabs: *dealer knows all* (a hardcore game), lives, shells and items per load, the item pool, and a custom item that sends the chambered shell to the back, with F2 or as a real item from the briefcase. See [Mods](#mods). | blocked |
| **Graphics** | original | Opens the graphics page with three tabs: 3D resolution up to 8K, supersampling, a beta render limit up to 16x, MSAA, FXAA, TAA, texture filters, shadow quality, bloom, the retro filter, brightness, sharpening, debanding, VSync, an FPS limit, and where the FPS display and the shell display sit. See [Graphics](#graphics). | no effect |

While you play, the **shell display** (top left unless you move it on the graphics page) always shows
whether the current run would still count for the leaderboard. The numbers and the shell row stay on
screen the whole match, also between two loads ("0 LIVE 0 BLANK"), so the display does not pop in and out:

![Shell display](docs/hud.png)

*Left: memory aid only. The burner phone showed that shell 3 is live, the rest is unknown (gray).
Middle: shell order and dealer knows all together, a duel on equal terms (DUEL). Right: dealer knows all
alone, a hardcore game (HARDCORE), plus more mods (MODS): the custom item *shell to the back* with two uses
left in this load.*

## Cheats

The **Cheats** row opens a page with four tabs: **KNOWLEDGE**, **LIVES**, **ITEMS** and **SHOTGUN**. Everything
is off by default. A star (\*) next to a tab name means that something on that tab is on. **Click** a setting
to switch to the next value and **right-click** to go back. **[ RESET ]** turns all cheats off.

Every cheat costs the run it was used in: **no leaderboard, no Steam achievements**, see
[Fairness and leaderboard](#fairness-and-leaderboard).

![Cheats page, KNOWLEDGE tab](docs/cheats.png)

<details>
<summary>The LIVES, ITEMS and SHOTGUN tabs</summary>

![Cheats page, LIVES tab](docs/cheats-lives.png)

![Cheats page, ITEMS tab](docs/cheats-items.png)

![Cheats page, SHOTGUN tab](docs/cheats-shotgun.png)
</details>

*Example values.*

| Tab | Cheat | Values | What it does |
|---|---|---|---|
| KNOWLEDGE | **Shell order** | **Off**, On | Colors every shell in the shell display, so you see the exact order all the time. The shell in the chamber is marked yellow. You no longer draw the magnifying glass or the burner phone, they would be useless to you: your other items come more often instead. The dealer still gets them. (Called *cheat mode* up to v1.5.1.) |
| LIVES | **Invulnerable** | **Off**, On | Shots and expired medicine cost you no lives. |
| LIVES | **Refill lives** | [ USE ] | Your lives back to full. Only on your turn. |
| LIVES | **Dealer to 1 life** | [ USE ] | The dealer drops to 1 life. Only on your turn. |
| ITEMS | **Choose item** | **Random**, one of the 9 items, *shell to the back* | Every item you draw from the briefcase is this one. It has to be in the item pool of the current game (see [Mods](#mods)), *shell to the back* in the briefcase; otherwise the row says "NOT IN POOL" and you draw at random. |
| ITEMS | **Your items per load** | **Original**, 1 to 8 | How many items you draw per load. The dealer keeps his number. |
| SHOTGUN | **Flip chambered shell** | [ USE ] | Live becomes blank, blank becomes live. Only on your turn. |
| SHOTGUN | **Double damage** | **Off**, On | Your shots at the dealer take twice the lives. |
| SHOTGUN | **Endless handcuffs** | **Off**, On | A cuffed dealer stays cuffed until the next load. |

**[ USE ]** buttons act once and need your turn: if it is not your turn or there is nothing to do (for example
your lives are already full), the button says so instead.

## Mods

The **Mods** row opens a page with three tabs: **RULES**, **ITEM POOL** and **CUSTOM ITEMS**. Mods change the
rules of a game instead of helping you: *dealer knows all* even makes it much harder. Everything starts at
the game's own rules, and **[ RESET ]** brings them back. Like the cheats, a mod costs the run: **no
leaderboard, no Steam achievements**.

![Mods page, RULES tab](docs/mods.png)

<details>
<summary>The ITEM POOL and CUSTOM ITEMS tabs</summary>

![Mods page, ITEM POOL tab](docs/mods-pool.png)

![Mods page, CUSTOM ITEMS tab](docs/mods-custom.png)
</details>

*Example values. With shell order on, the magnifying glass and the burner phone show DEALER ONLY.*

| Tab | Mod | Values | What it does |
|---|---|---|---|
| RULES | **Dealer knows all** | **Off**, On | The dealer knows every shell, all the time. Alone, that is a hardcore game: the shell display shows HARDCORE. Together with the cheat *shell order*, both sides know everything: a duel on equal terms, shown as DUEL. The dealer no longer draws the magnifying glass or the burner phone, his other items come more often instead. (Called *duel mode* up to v1.5.1.) |
| RULES | **Lives** | **Original**, 1 to 6 | The lives of both sides at the start of a round. A change shows from the next round on. |
| RULES | **Shells per load** | **Original**, 2 to 8 | How many shells go into the shotgun per load. Live and blank keep about the game's mix. |
| RULES | **Items per load** | **Original**, 0 to 8 | How many items you and the dealer draw per load, also in the first round. 0 = no items. |
| ITEM POOL | **Hand saw, magnifying glass, beer, cigarette pack, handcuffs, expired medicine, burner phone, adrenaline, inverter** | **Original**, On, Off | Which items can come out of the briefcase. *On* = also in a game mode that leaves the item out (the main game only has the first five). *Off* = never. If the pool would get too small for the game, its own pool is used and the page says so. |
| CUSTOM ITEMS | **Shell to the back** | **Off**, 1 to 3 | A custom item only for you, used up to this many times per load: the chambered shell goes to the back of the shotgun and the next one comes up. Use it on your turn with **F2**, or with **[ USE ]** in the row below. The shell display shows how many uses are left. |
| CUSTOM ITEMS | **In the briefcase** | **Off**, 1 to 3 | *Shell to the back* as a real item: a yellow shell that comes out of the briefcase like the other items, only for you, at most this many on your table at once. Pick it up on your turn to use it. Works on its own: the row above can stay off. |

**Shell to the back** works like an item that isn't in the briefcase. Whatever you and the dealer knew about
the shells moves along with them: a shell you saw with the magnifier is still known at the back, and the
dealer forgets the chambered shell it knew (with *dealer knows all* it learns the new one right away). With
one shell left there is nothing to send back, and right after the inverter, while you don't know the
chambered shell, it waits until you do. F2 is only taken by the mod while the item is on.

**In the briefcase** (since v1.8.0), the same item is a real one: a yellow shotgun shell that you draw along
with your other items. The dealer never gets it and never takes it. Hover over it to read what it does, and
pick it up on your turn: the chambered shell goes to the back, with the game's sound of a shell being
loaded. While it can't do anything (one shell left, or right after the inverter while you don't know the
chambered shell), the game won't let you pick it up, like any item that can't be used at that moment, and
you keep it for later. The cheat *choose item* can pick it too.

![Shell to the back on your side of the table](docs/briefcase-item.jpg)

*The yellow shell on your side of the table, next to an inverter, a beer and a magnifying glass. The game's
retro filter softens its yellow.*

**Magnifying glass and burner phone** only show shells, so they are useless to a side that knows every shell.
With *shell order* on, you no longer draw them; with *dealer knows all* on, the dealer no longer does. Their
rows in the item pool then show who still gets them, in yellow: DEALER ONLY, YOU ONLY, or OFF when both
sides know everything. Set a row to **On** to keep that item for both sides.

## Graphics

The **Graphics** row opens a page of its own with three tabs: **QUALITY**, **DETAILS** and **SCREEN**.
Click a tab to switch to it. A star (\*) next to a tab name means that at least one setting on that tab
differs from the original. **Click** a setting to switch to the next value and **right-click** to go back to
the previous one. Every setting starts at the game's original look, and **[ RESET ]** brings all of it back
at any time.

![Graphics page, QUALITY tab](docs/graphics.png)

<details>
<summary>The DETAILS and SCREEN tabs</summary>

![Graphics page, DETAILS tab](docs/graphics-details.png)

![Graphics page, SCREEN tab](docs/graphics-screen.png)
</details>

*Example values.*

**QUALITY**

| Setting | Values | What it does |
|---|---|---|
| **3D resolution** | **Original**, 720p, 1080p, 1440p, 2160p (4K), 2880p (5K), 3240p (6K), 4320p (8K), Native | The resolution the 3D scene is rendered at. *Original* is the game's 960×540. *Native* is your screen. Values above your screen also work: the scene is rendered larger and scaled down. As soon as this is not *Original*, texts and menus are drawn sharp at window resolution too. |
| **Supersampling** | **Off**, 125 %, 150 %, 200 % | Multiplies the 3D resolution you picked, renders that and scales it down, for the cleanest edges. Very demanding. Also works with *Original*: 200 % renders 1920×1080 and keeps the pixel look. |
| **Render limit** | **2x**, 4x (beta), 8x (beta), 16x (beta) | How far the 3D resolution may go above your screen, per side. 2x is the engine's own limit. 4x, 8x and 16x are a beta that goes past it, see [Render limit: 2x or 4x-16x?](#render-limit-2x-or-4x-16x). **Turn off MSAA and TAA first**, or the game may freeze. Only has an effect when the 3D resolution is not *Original*. |
| **Upscaling** | **Bilinear**, FSR 1.0 | How the 3D picture is scaled up when it is smaller than the window (for example 720p on a 1440p monitor). FSR 1.0 is sharper. No effect at native resolution or above. |
| **MSAA** | **Off**, 2x, 4x, 8x | Smooths the edges of 3D objects. Costs a lot of performance. |
| **FXAA** | **Off**, On | Smooths edges as a post effect. Barely costs anything, the picture gets a little softer. |
| **TAA** | **Off**, On | Smooths edges and flickering over several frames. Can smear in motion. |

**DETAILS**

| Setting | Values | What it does |
|---|---|---|
| **Texture filter** | **Original**, Bilinear, Trilinear, Anisotropic 2x, 4x, 8x, 16x | *Original* keeps the game's mix of pixel-sharp and smooth textures. The other values apply one filter to all 3D textures. Anisotropic filtering keeps textures sharp at flat angles, for example the table. Takes effect immediately, no restart. |
| **Shadow resolution** | 32, 64, 128, 256, 512, 1024, 2048, **4096**, 8192, 16384, 32768, 65536, 131072, 262144 px | The size of the shadow map of the lights. Higher values give sharper shadow edges, but need more graphics memory and cost frame rate. At 2048 the edges get visibly jagged, below that most shadows fade away. The mod checks the largest texture your graphics card allows (16384 or 32768 on today's cards): above it, it uses that limit and adds "(MAX)" to the value. See [Shadow resolution in detail](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Graphics#shadow-resolution-in-detail). |
| **Shadow filter** | Hard, Very low, **Low**, Medium, High, Ultra | How soft the shadow edges are. *Hard* has no softening at all. High and Ultra cost a lot of frame rate. |
| **Bloom** | **Off**, Low, High | A soft glow around bright lights and surfaces. Not part of the original look. |

**SCREEN**

| Setting | Values | What it does |
|---|---|---|
| **Brightness** | 50 %, 70 %, 85 %, **100 %**, 115 %, 130 %, 150 %, 175 %, 200 % | Makes the 3D scene lighter or darker. Menus, texts and the mod's display stay as they are. The game's own fades still work on top. |
| **Sharpening** | **Off**, 25 %, 50 %, 75 %, 100 % | A sharpening filter on the 3D picture, for crisper edges and textures, also after FXAA or TAA. Menus and texts are not sharpened. Costs almost no frame rate. |
| **Retro filter** | **On**, Off | The game's own color reduction. It is on by default, like in the original. Turn it off for smooth color gradients. |
| **Debanding** | **Off**, On | Smooths visible color steps in dark gradients. Best together with retro filter off, because the retro filter adds its own color steps on purpose. |
| **VSync** | **On**, Off, Adaptive, Fast | *On* syncs to your monitor, no tearing. *Off* allows more FPS, but the picture can tear. *Adaptive* only tears when the frame rate drops below the monitor's rate. *Fast* (mailbox) has no tearing and less input delay; not every graphics driver supports it. |
| **FPS limit** | **Off**, 30, 60, 90, 120, 144, 165, 240 | Caps the frame rate. Less heat and fan noise, especially with VSync off. |
| **FPS display** | **Off**, Top right, Bottom right, Bottom center, Bottom left, Top left, Top center | Shows the frame rate and the current 3D resolution at the chosen spot, for example `60 FPS - 1920X1080`. |
| **Shell display** | **Top left**, Top center, Top right, Bottom right, Bottom center, Bottom left | Where the shell display (numbers, shell row and leaderboard line) sits during a match. On the right or in the center, its text lines up with that side. If the FPS display uses the same spot, it sits right above the shell display instead of covering it. |

**Bold** = the game's original look and the default.

- The settings are saved and applied again at the next start. Settings from older versions are kept; new
  settings start at the original. An FPS display that was "on" before v1.5.0 stays in the top right.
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
- **Not offered:** ambient occlusion (SSAO, SSIL), screen-space reflections and a glow without bloom were
  tested on the game's scenes and change nothing visible there. The field of view cannot be changed,
  because the game sets it itself every frame.

### Render limit: 2x or 4x-16x?

The render limit decides how much bigger than your screen the 3D picture may get, **per side**. It only
matters when 3D resolution and supersampling together ask for more than twice your screen.

- **2x** (default) is what the game's engine can do on its own: up to twice the width and twice the height
  of your screen, so four times the pixels. Safe and stable on every PC.
- **4x, 8x and 16x** are a **beta** of the mod: up to 4, 8 or 16 times per side. The mod renders the scene
  into a hidden, much larger picture and scales it down into the window. Edges and fine details get even
  cleaner, but it is **extremely demanding** and meant for strong graphics cards. Turn off MSAA and TAA
  first.

Example on a **1080p screen** (1920×1080):

| Render limit | Largest 3D picture | Needed for |
|---|---|---|
| **2x** | 3840×2160 (4K) | up to 2160p, or 1080p with 200 % supersampling |
| 4x (beta) | 7680×4320 (8K) | 4320p, or 2160p with 200 % supersampling |
| 8x (beta) | 15360×8640 (16K) | 4320p with 200 % supersampling, the highest the mod offers |
| 16x (beta) | same as 8x here | only on screens smaller than 1080p, for example 1366×768 |

If you pick more than the render limit allows, the mod renders as much as it allows and the FPS display
adds "(MAX)". So the render limit is a safety cap: leave it at 2x unless you really want to go higher.

### Beta render limit

Render limit **4x**, **8x** and **16x** go past the engine's 2x. The window then stops drawing 3D itself.
A hidden picture 2, 4 or 8 times the size of your screen picture renders the scene at up to 2x again, and
a filter averages it back down into the window. The game's own screen effects, like the retro filter,
still lie on top. Clicks work as usual.

- **It is a beta and extremely demanding.** Meant for testing what a strong graphics card can do. An
  integrated Intel GPU managed about 1 FPS at 10240×5760, a GeForce RTX 3050 (6 GB) about 1 FPS at
  15360×8640 (see [What the engine can do](#what-the-engine-can-do)).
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

The **setup** speaks the same 16 languages. It opens in the language you play the game in. If you haven't
started the game yet, it uses your Windows language, or English if that isn't one of the 16. The language
button at its top right switches it. `install.bat` and `uninstall.bat` are in English.

Translations were written for this mod and are not official. If something reads wrong in your language,
feel free to open an issue or a pull request.

**The documentation is in all 16 languages, too:** this README, [CONTRIBUTING.md](CONTRIBUTING.md),
[SECURITY.md](SECURITY.md), [ACCESSIBILITY.md](ACCESSIBILITY.md), [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)
and the [wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki). The language bar at the top of each page switches it. The
translations were made with AI help and follow the English text, which stays the main version: if they
ever differ, the English text counts. Corrections are very welcome, see
[CONTRIBUTING.md](CONTRIBUTING.md#translations). Issues, discussions and pull requests may be written in
your own language.

## Installation

> [!IMPORTANT]
> Always use the [latest release](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest).
> All older versions stay on GitHub so the history is complete, but their installers have known security
> problems: see [Known problems in older versions](SECURITY.md#known-problems-in-older-versions).

### Option 1: the setup (easiest)

1. Download **`buckshot-roulette-modmenu-vX.Y.Z-setup.exe`** from the
   [latest release](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest) and run it.
2. The setup finds the game by itself, also in other Steam libraries. If it can't, click **Change...** and
   choose `Buckshot Roulette.exe` in the game folder (in Steam: right-click the game, then
   *Manage > Browse local files*).
3. Click **Install**, then **Start the game** and press **F1**. You can close the setup right away.

The setup opens in your game's language; the button with the globe at the top right switches it.

<p>
  <img src="docs/setup.png" width="49%" alt="The setup found the game and is ready to install">
  <img src="docs/setup-done.png" width="49%" alt="The setup is done: start the game and press F1">
</p>

To **update**, download the newest setup and click **Update to X.Y.Z**. Your settings stay. The same window
also has **Repair** and **Remove mod**. It needs nothing else: Windows 10 and 11 already come with the
.NET Framework 4 it uses.

> [!NOTE]
> The setup is not signed (a code signing certificate costs money every year), so Windows may show
> **"Windows protected your PC"**. Click **More info**, then **Run anyway**. Your browser may also ask
> whether to keep the file. The release notes list the file's SHA256 checksum, so you can check it with
> `Get-FileHash .\buckshot-roulette-modmenu-vX.Y.Z-setup.exe`, and its source code is in
> [`setup/`](setup/Setup.cs). If you'd rather not run an exe, use option 2.

### Option 2: the zip with install.bat

1. Download **`buckshot-roulette-modmenu-vX.Y.Z.zip`** from the
   [latest release](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest) and unzip it.
2. Double-click **`install.bat`**. The installer finds the Steam installation automatically,
   also in other Steam libraries.
3. Start the game. At the bottom left of the main menu, the game's version is now followed by
   `- V1.8.0 MOD MENU LOADED (BY RHEINWOLF)` (with the mod version you installed). Press **F1**.

If the game lives somewhere else, pass the folder that contains `Buckshot Roulette.exe` by hand:

```powershell
.\install.ps1 -GamePath "D:\SteamLibrary\steamapps\common\Buckshot Roulette\Buckshot Roulette_windows"
```

If the installer says "No write access", right-click `install.bat` and choose **Run as administrator**
(Steam is often installed under `C:\Program Files (x86)`). The setup offers a **Run as administrator**
button for this itself.

For safety, both installers refuse to work if the game folder, the `mods` folder or one of the files they
write is a link (a symbolic link, junction or hard link), and they hold the folders open while they work,
so they can never be tricked into writing somewhere else. See [SECURITY.md](SECURITY.md) for details.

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

- On the game's main menu, `- V1.8.0 MOD MENU LOADED (BY RHEINWOLF)` next to the game's version shows that
  the mod is running and which version you have. If it is missing, the game did not load the mod (see the
  [Troubleshooting](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Troubleshooting) page).
  After moving the game to another folder or drive, run the setup again: the game finds the mod through the
  full path written when you installed it.
- **F1** opens and closes the menu. The first time per game session, the intro plays: one click shows the
  whole text, the next one opens the menu.
- **Esc** goes back: from a page to the main page, and from the main page out of the menu. Backspace and the
  Start and B buttons of a controller do the same, like in the game's own menu. While the menu is open,
  holding Esc can't take you out of the game by accident.
- **F2** uses the custom item *shell to the back* on your turn, if it is on (mods page, CUSTOM ITEMS tab).
  Otherwise F2 stays the game's.
- Click an option to toggle it. **Cheats**, **Mods** and **Graphics** open a page of their own.
- On those pages, the tabs switch between the groups of settings. A click switches a setting to the next
  value and a right-click to the previous one. **[ RESET ]** sets the whole page back to the original and
  **[ BACK ]** returns to the main page.
- To turn on the first cheat or mod in the middle of a clean run, you have to click a second time within
  4 seconds, so you don't lock yourself out of the leaderboard and the achievements by accident.
- While the menu is open, the game receives no input.
- Settings are saved to `%APPDATA%\Godot\app_userdata\Buckshot Roulette\buckshot_modmenu.cfg`.
  Settings from older versions are taken over: *cheat mode* becomes the cheat *shell order*, *duel mode*
  the mod *dealer knows all*.

### Debug log

Turn on **Debug log** in the menu when you want to track down a problem. The mod then writes into
`mods\buckshot_modmenu.log` in the game folder, with a time stamp on every line and saved right away, so
nothing is lost if the game crashes or freezes:

- the start and end of every game session (a start without an end means the game crashed or froze),
  your system (Windows version, CPU, graphics card, and the driver version if the log is on when the game
  starts) and all mod settings,
- everything the mod does (options, cheats and mods, graphics changes, leaderboard and achievement
  protection),
- what everyone at the table sees anyway: each new load with its numbers and each shell that is fired or
  ejected. The hidden order only appears while *shell order* or *dealer knows all* is on, when the run no
  longer counts anyway,
- FPS, 3D resolution and graphics memory every 10 seconds, and stutters,
- the error lines of the game's own log from your last game session. Other runs of the game exe in
  between (for example mod tests or tools) are skipped, so their errors never show up as yours.

The log keeps up to 128 MB: when `buckshot_modmenu.log` reaches 64 MB, it becomes
`buckshot_modmenu.old.log` (replacing the older one) and a new file starts. Steam IDs and your Windows
user name are masked: the name becomes `<user>` wherever it is a folder name in a path, also outside
`C:\Users` (for example in a Steam library like `D:\<name>\SteamLibrary`). If the game folder is not
writable, the log goes next to the settings instead.

## Fairness and leaderboard

- The game only uploads a score in **"Double or Nothing"** mode, at the end of a run.
- The **memory aid** only shows what you could remember yourself: the numbers the game announces when it
  loads the shotgun, minus the shells that were fired or ejected in front of you. That is why the
  leaderboard stays open with it. If an **inverter** flips the shell in the chamber, the memory aid does
  not give that away. It shows "CHAMBER: INVERTED, UNKNOWN" and the numbers from before.
- It also colors the shells **you** saw with the burner phone or the magnifier, and keeps track of them
  while shells are fired, ejected or inverted. That is the same information the game showed you. Shells
  the dealer looks at stay gray. After the next load, everything is unknown again.
- As soon as **a cheat or a mod** was on during a run, even briefly, or a cheat button was used, that run is
  marked. The mod then blocks the score upload for exactly that run and keeps the game's **Steam
  achievements** from unlocking until the run is over. Turning it off again does not remove the mark.
  A new run starts clean. The menu and the shell display always say whether the current run still counts.
- *Dealer knows all* makes the game harder, not easier, but it changes the rules, so it counts as a mod
  like all the others.
- If the upload or the achievements cannot be blocked safely (for example after a game update), cheats and
  mods have no effect in that run; the menu then says "CHEATS INACTIVE (NO LEADERBOARD PROTECTION)". So the
  mod never uploads a cheated score and never unlocks an achievement in a run with cheats or mods.
- In **multiplayer** the menu and all gameplay features are off. Only the graphics settings you chose
  stay active, because they just change how the game is drawn on your own screen.

Whether the memory aid counts as fair on a leaderboard is ultimately up to the developer and the community.
The mod only shows information the game announces itself.

## Uninstall

Run the setup and click **Remove mod**, or double-click **`uninstall.bat`** from the zip. Both remove the
`override.cfg` (only if it was written by this mod), restore an `override.cfg` that was backed up during
installation, and delete the mod file, settings and debug log. By hand: delete `override.cfg` and
`mods\buckshot_modmenu.gd` in the game folder.

## How it works

Buckshot Roulette runs on the Godot Engine 4. At startup, Godot reads an `override.cfg` next to the exe,
and through its `[autoload]` section the game loads the mod script as well. This means:

- **No game file is changed:** no patching of the exe, no unpacking of the game archive, no DLL,
  no memory hacking.
- At runtime, the mod reads the state of the running match, just like the game's own scripts do.
- Cheats and mods work through the game's own variables (lives, damage, the item counts its random draw
  looks at, the settings of its rounds), at the moments the game itself reads them. What it changes in the
  game's round settings is given back when you set an option to *Original* or the scene changes.
- The briefcase item is added to the game's item lists while the game runs: a copy of the inverter that
  looks like the game's own shotgun shell. The game draws it like its own items, and the mod does its job
  when you pick it up. Turned off, it is taken out of the lists again.
- To keep the achievements locked, the mod gives the game's achievement manager a stand-in with the same
  two functions that unlocks nothing, for that run only. The score upload is blocked the same way.
- On the main menu it adds its line to the text of the game's version label. Nothing else changes there:
  the version the game compares when you join a multiplayer lobby is a separate value, and multiplayer
  scenes are left alone.
- The graphics page uses Godot's own render settings (render scale, anti-aliasing, texture filters,
  shadow map size and filter, the scene's exposure and glow, debanding, VSync, frame rate cap) and shows
  or hides the game's own color reduction filter. Sharpening is a small screen shader of the mod that lies
  over the 3D picture only. For the beta render limit it adds a hidden viewport of its own that shows the
  same 3D scene. It does not touch the game's settings file, and [ RESET ] restores the original values.
- For its display it uses the pixel font that comes with the installed game. The font is not included here.
- The setup (`setup/Setup.cs`, a small Windows Forms program, with its texts in `setup/Strings.cs`)
  carries the mod file inside and writes exactly the same two things as `install.ps1`: the mod file in
  `mods\` and the `override.cfg`. It finds the game through Steam's own list of libraries and changes
  nothing else on your PC. To open in your language, it only reads the language setting from the game's
  own options file. Neither installer downloads anything.

## Compatibility

- Tested with **Buckshot Roulette V2.2.0 (Steam)** on Windows.
- Menu and gameplay features: single-player only. The graphics settings also apply in multiplayer.
- Game updates can break the mod. If that happens, just remove it (setup or `uninstall.bat`) or wait for
  an update.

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
- **Idea for the custom item *shell to the back*:** [u/StinkySlinky1218](https://www.reddit.com/user/StinkySlinky1218/)
  on Reddit, who suggested custom items, like one that sends the current shell to the back. Thank you!
- **Screenshots:** the pictures in `docs/` show the game's own content, rendered by its own engine with the
  mod's settings.
- **Buckshot Roulette:** a game by **Mike Klubnika**, published by **CRITICAL REFLEX**. The mod runs inside
  the game and uses its pixel font, but none of the game's content is included in this repository.

## License

The code of this mod is licensed under the [MIT License](LICENSE). Buckshot Roulette and all of the game's
content, also as seen in the screenshots, belong to their respective owners.

## Project statistics

How big the mod has grown, counted from the files in this repository.

| | |
|---|---|
| **Mod script** | 6,647 lines in one GDScript file: 2,945 lines of code in 204 functions, 425 lines of comments, 475 blank lines and 2,802 lines of translations |
| **Translations** | 16 languages with 173 texts each, 2,768 in all |
| **Settings in the menu** | 47: 9 cheats, 16 mods, 19 graphics settings and 3 on the main page |
| **Installer** | 634 lines in 3 files (install.ps1 with the file code in C# that the setup shares, and its two .bat files) |
| **Setup** | 2,970 lines of C# in 2 files (16 languages with 66 texts each), plus a build script of 104 lines |
| **Checks** | 10 checks that GitHub runs on every push, the same as [`.github/check.ps1`](.github/check.ps1) on a PC: 799 lines in 5 files |
| **Documentation** | 1,336 lines in 11 files and forms (the README alone has 6,588 words), plus the [wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki); the docs and the wiki also in 15 more languages ([`translations/`](translations): 14,659 lines in 75 files) |
| **Images** | 28 files, 5.0 MB |
| **Repository** | 130 files, 6.8 MB |
| **Download** | 835 KB (the release zip, without the showcase renders) or 457 KB (the setup exe, with the mod inside) |
| **History** | 27 commits and 26 releases since December 3, 2026 |

*As of v1.8.0. Counted by [`.github/project-stats.ps1`](.github/project-stats.ps1).*
