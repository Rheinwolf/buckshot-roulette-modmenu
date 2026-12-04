# Security policy

## Supported versions

Only the latest release gets fixes.

| Version | Supported |
|---|---|
| 1.6.x | yes |
| older | no, please update |

## What counts as a security problem

The mod is a GDScript file that the game loads at startup. It runs with the same rights as the game
itself. The installer (`install.ps1`) writes `override.cfg` and the mod file into the game folder.

Please report, for example:

- the installer writing to, deleting or overwriting files outside the game folder or the mod's own
  settings file,
- the mod or the installer running code or loading files from places it shouldn't,
- anything that could expose personal data, such as your Steam name or Steam ID.

Not security problems (please use a normal issue or Discussions instead):

- bugs, crashes or wrong numbers in the mod,
- ways to cheat in the game itself. The mod only works in single-player and blocks the leaderboard and
  the Steam achievements for a run in which a cheat or a mod was on.

## How to report

Please **do not open a public issue** for security problems.

Report it privately through GitHub instead:
[**Report a vulnerability**](https://github.com/Rheinwolf/buckshot-roulette-modmenu/security/advisories/new)
(Security tab, then "Report a vulnerability").

Please include what you found, how to reproduce it and which version you used. This is a hobby project,
so there is no fixed response time, but reports will be looked at as soon as possible.
