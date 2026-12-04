# Security policy

## Supported versions

Only the latest release gets fixes.

| Version | Supported |
|---|---|
| 1.6.x | yes |
| older | no, please update |

## What counts as a security problem

The mod is a GDScript file that the game loads at startup. It runs with the same rights as the game
itself. The installers write `override.cfg` and the mod file into the game folder: `install.ps1` (from
the zip) and the setup exe (`setup/Setup.cs`), which carries the mod file inside and writes exactly the
same files. Neither downloads anything.

The setup exe is not code-signed. Every release lists the SHA256 checksum of the exe and of the zip, so
you can check that your download is the one built from this repository.

Both installers refuse to work if the game folder, the `mods` folder or one of the files they write or
delete is a link (symbolic link or junction), so a link can't redirect them to files outside the game
folder. The debug log masks Steam IDs and the Windows user name wherever it appears as a folder name in a
path. Both protections were added in 1.6.2 after GitHub's code scanning pointed them out.

Please report, for example:

- an installer (`install.ps1` or the setup exe) writing to, deleting or overwriting files outside the
  game folder or the mod's own settings file,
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
