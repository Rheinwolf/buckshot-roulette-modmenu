# Accessibility

<!-- languages -->
**English** · [Eesti](translations/et/ACCESSIBILITY.md) · [Русский](translations/ru/ACCESSIBILITY.md) · [Español (Latinoamérica)](translations/es-419/ACCESSIBILITY.md) · [Español (España)](translations/es/ACCESSIBILITY.md) · [Français](translations/fr/ACCESSIBILITY.md) · [Italiano](translations/it/ACCESSIBILITY.md) · [日本語](translations/ja/ACCESSIBILITY.md) · [한국어](translations/ko/ACCESSIBILITY.md) · [Polski](translations/pl/ACCESSIBILITY.md) · [Português](translations/pt/ACCESSIBILITY.md) · [Deutsch](translations/de/ACCESSIBILITY.md) · [Türkçe](translations/tr/ACCESSIBILITY.md) · [Українська](translations/uk/ACCESSIBILITY.md) · [简体中文](translations/zh-Hans/ACCESSIBILITY.md) · [繁體中文](translations/zh-Hant/ACCESSIBILITY.md)
<!-- /languages -->

This mod should be usable by as many players as possible. This page describes what it supports today,
what its known limits are and how to report a barrier.

## What the mod does

- **Text, not only color:** the memory aid shows the numbers as text ("3 LIVE", "2 BLANK"), and the
  leaderboard status is written out ("LEADERBOARD: YES / NO"), not only shown as a color.
- **Shape, not only color:** in the shell row, a shell you have not seen is a hollow gray outline, a shell
  you know is a filled block with a brass base. So known and unknown shells differ by shape too.
- **Colorblind setting:** if the game's own colorblind option is on, the shells use the game's colorblind
  colors (white = live, dark gray = blank).
- **Calm display:** the numbers and the shell row stay on screen for the whole match, also between two
  loads ("0 LIVE 0 BLANK"), instead of appearing and disappearing.
- **Large display:** the "Large display" option doubles the size of the shell display.
- **Movable displays:** on the SCREEN tab of the graphics page, the shell display and the FPS display can
  each be placed in any corner or at the top or bottom center, for example where they are easier to see
  or where they don't cover anything. If both share a spot, the FPS display sits above the shell display
  instead of covering it.
- **Graphics page:** the game's retro filter (its color reduction) can be turned off for smooth color
  gradients, and any 3D resolution other than *Original* also draws texts and menus at window
  resolution, so the pixel font gets sharper edges. Every value can be reached with the left mouse button
  alone, because the values repeat in a circle. Right-click (previous value) is only a shortcut.
- **Brightness and sharpening:** on the SCREEN tab of the graphics page, the 3D scene can be made lighter
  (up to 200 %) or darker (down to 50 %), for example if the game's dark rooms are hard to see or bright
  scenes are uncomfortable. Sharpening makes edges and textures of the 3D scene crisper. Menus and texts
  stay unchanged by both.
- **Tabs without scrolling:** the graphics, cheats and mods pages are split into tabs (for example QUALITY,
  DETAILS, SCREEN), so every setting fits on screen without scrolling. Tabs are switched with a left click, and a star (\*) next
  to a tab name shows that a setting on it was changed, as a sign and not only as a color.
- **A game that fits you:** if the game is too hard, too fast or too stressful, the cheats and mods can
  make it gentler: *shell order* takes away the counting and remembering, *invulnerable*, *refill lives*
  or more lives (mods page) take away the pressure. They only cost that run's leaderboard entry and Steam
  achievements. The other way round, *dealer knows all* makes it harder.
- **Less heat and fan noise:** the FPS limit caps the frame rate, which can make the PC quieter.
- **Safe way back from the graphics beta:** the beta render limit warns on the page itself that MSAA and
  TAA should be off first. If the game still does not end cleanly while the beta is on, the next start
  goes back to the engine's 2x, so the game and the menu stay reachable.
- **16 languages:** the mod follows the game's own language setting automatically.
- **Settings are remembered** between game sessions, so you only set things up once.
- **No accidental input:** while the menu is open, the game receives no input. The only timed action is
  the confirmation click for the first cheat or mod in a clean run (a second click within 4 seconds),
  which protects against turning one on by accident.

## The setup

- **Keyboard:** **Tab** moves between the buttons, **Enter** starts the main action (Install, Update,
  Start the game) and **Esc** closes the window or cancels the remove question. The focused button has a
  visible outline.
- **Screen readers:** every button reports itself as a button with its name, the folder card reads
  "Game folder: ..." and the status card gives its headline and its text. This was checked through the
  Windows accessibility interface (MSAA) that NVDA and Narrator use, not yet with a real screen reader
  session, so feedback is welcome.
- **Not only color:** each status has a headline in words ("Game found. Ready to install.",
  "No write access to the game folder.") next to its colored mark.
- **Scaling:** the window follows the Windows display scaling and draws itself at the screen's own
  resolution, so text stays sharp.
- **16 languages:** the setup opens in the game's language (or the Windows language, if the game hasn't
  been started yet). The language button at the top right switches it with the mouse or the keyboard
  (Tab to it, then Enter and the arrow keys). Long texts wrap, and the window grows to fit them, so nothing
  is cut off in any language.
- If the setup does not work for you, `install.bat` from the zip does the same in a console window.

## Supported environment

- Buckshot Roulette V2.2.0, Steam version, on Windows.
- Mouse and keyboard.

## Known limitations

- **Mouse needed for the menu.** F1 opens and closes the menu, but the options can only be changed with
  a mouse click. There is no keyboard or controller navigation inside the menu yet.
- **F1 cannot be changed** to another key.
- **Small pixel font.** The mod uses the game's pixel font, laid out for the game's 960×540 resolution.
  The menu itself cannot be made bigger, only the shell display (with "Large display"). A
  higher 3D resolution on the graphics page makes the font sharper, but not larger.
- **Colors in the shell row.** Known shells (all of them with *shell order*, otherwise the ones you saw with
  the burner phone or magnifier) are shown as red (live) and blue (blank) blocks, with a yellow mark
  under the shell in the chamber. The row has no text alternative yet; the numbers above it do.
- **No screen reader support.** The game itself does not expose its interface to screen readers, and
  the mod cannot either.

## Report a barrier

If something in the mod is hard or impossible for you to use, please open an issue with the
[**Accessibility barrier**](https://github.com/Rheinwolf/buckshot-roulette-modmenu/issues/new?template=accessibility.yml)
form, or start a thread in
[Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions). Please describe what
you tried to do, what got in the way and, if you like, what would help you.
