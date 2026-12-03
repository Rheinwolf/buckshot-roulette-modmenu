# Accessibility

This mod should be usable by as many players as possible. This page describes what it supports today,
what its known limits are and how to report a barrier.

## What the mod does

- **Text, not only color:** the memory aid shows the numbers as text ("3 LIVE", "2 BLANK"), and the
  leaderboard status is written out ("LEADERBOARD: YES / NO"), not only shown as a color.
- **Large display:** the "Large display" option doubles the size of the display in the top left.
- **16 languages:** the mod follows the game's own language setting automatically.
- **Settings are remembered** between game sessions, so you only set things up once.
- **No accidental input:** while the menu is open, the game receives no input. The only timed action is
  the confirmation click for cheat mode or duel mode (a second click within 4 seconds), which protects
  against turning them on by accident.

## Supported environment

- Buckshot Roulette V2.2.0, Steam version, on Windows.
- Mouse and keyboard.

## Known limitations

- **Mouse needed for the menu.** F1 opens and closes the menu, but the options can only be changed with
  a mouse click. There is no keyboard or controller navigation inside the menu yet.
- **F1 cannot be changed** to another key.
- **Small pixel font.** The mod uses the game's pixel font at the game's 960×540 resolution. The menu
  itself cannot be scaled, only the display in the top left (with "Large display").
- **Colors in cheat mode.** The shell order in cheat mode is shown as red (live) and blue (blank) blocks,
  with a yellow mark under the shell in the chamber. This part has no text alternative yet.
- **No screen reader support.** The game itself does not expose its interface to screen readers, and
  the mod cannot either.

## Report a barrier

If something in the mod is hard or impossible for you to use, please open an issue with the
[**Accessibility barrier**](https://github.com/Rheinwolf/buckshot-roulette-modmenu/issues/new?template=accessibility.yml)
form, or start a thread in
[Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions). Please describe what
you tried to do, what got in the way and, if you like, what would help you.
