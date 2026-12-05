# Security policy

<!-- languages -->
**English** · [Eesti](translations/et/SECURITY.md) · [Русский](translations/ru/SECURITY.md) · [Español (Latinoamérica)](translations/es-419/SECURITY.md) · [Español (España)](translations/es/SECURITY.md) · [Français](translations/fr/SECURITY.md) · [Italiano](translations/it/SECURITY.md) · [日本語](translations/ja/SECURITY.md) · [한국어](translations/ko/SECURITY.md) · [Polski](translations/pl/SECURITY.md) · [Português](translations/pt/SECURITY.md) · [Deutsch](translations/de/SECURITY.md) · [Türkçe](translations/tr/SECURITY.md) · [Українська](translations/uk/SECURITY.md) · [简体中文](translations/zh-Hans/SECURITY.md) · [繁體中文](translations/zh-Hant/SECURITY.md)
<!-- /languages -->

## Supported versions

Only the latest release gets fixes.

| Version | Supported |
|---|---|
| 1.7.x | yes |
| older | no, please update |

## Known problems in older versions

Every version since the very first one stays on GitHub with its release, so the history is complete. These
versions have known security problems in their installers, and their release notes carry a warning at the top.
Please always use the [latest release](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest).

| Problem | Versions | Fixed in |
|---|---|---|
| The installer doesn't check for links: a symbolic link, junction or hard link in the game folder can make it write or delete files somewhere else (CWE-59) | 0.9.9 to 1.6.1 | 1.6.2 (partly), 1.6.6 |
| The debug log (off by default) can show the Windows user name in paths outside `C:\Users` (CWE-532) | 1.5.0 to 1.6.1 | 1.6.2 |
| The installers check links only by their path: a link swapped in between the check and the write, a hard link, or a link above the game folder still works (CWE-59, CWE-61, CWE-367) | 1.6.2 to 1.6.5 | 1.6.6 |
| The setup loads Windows DLLs from the folder it was started from, so a planted DLL next to it runs (CWE-427) | 1.6.2 to 1.6.5 | 1.6.6 |
| Paths from the registry and from Steam's files are used without checks, so a planted value could, for example, make Windows log in to a network share (CWE-22) | 0.9.9 to 1.6.7 | 1.6.8 |

GitHub's code scanning pointed them out (alerts #2 to #10, #13, #14 and #17). The mod itself, inside the game,
was never affected.

## What counts as a security problem

The mod is a GDScript file that the game loads at startup. It runs with the same rights as the game
itself. The installers write `override.cfg` and the mod file into the game folder: `install.ps1` (from
the zip) and the setup exe (`setup/Setup.cs`), which carries the mod file inside. Both run the same file
code: the C# block in `install.ps1`, which the setup's build compiles in. Neither downloads anything.

The setup exe is not code-signed. Every release lists the SHA256 checksum of the exe and of the zip, so
you can check that your download is the one built from this repository.

Installers often run as administrator, and Steam libraries are often writable by every user on the PC.
So nobody who can write to the game folder must be able to redirect the installers to other files:

- The game folder, `mods` and the settings folder are opened once and held open while the installer
  works, so they can't be renamed or swapped for a link in the meantime. Every file is opened relative
  to them, so no path is looked up twice.
- Links are refused: symbolic links, junctions and hard links, checked on the opened file itself.
- Nothing is written into an existing file. New content goes into a new file that then takes the name,
  so even a file swapped in at the last moment is replaced, never written through.
- `override.cfg` gets the game folder's real path, without any link in it.
- If a folder on the way to the mod's settings is a link, the uninstaller leaves the settings alone.
- Paths from outside the installers (Steam's folder in the registry, Steam's library list, the game's
  folder name in Steam's manifest, `--path`) are only used when they are plain absolute paths: no `..`
  parts, no device paths like `\\?\`, and Steam folders only on a local drive. So a broken or planted
  value can't send the installers anywhere else, or make Windows log in to a network share.
- The setup loads Windows DLLs only from `System32`, never from the folder it was downloaded to.

The debug log masks Steam IDs and the Windows user name wherever it appears as a folder name in a path.

These protections came in 1.6.2 and 1.6.6, and the path checks in 1.6.8, each time after GitHub's
code scanning pointed out the weak spots.
Every attack the scan described is rebuilt in a test
([`.github/tests/installer_test.ps1`](.github/tests/installer_test.ps1)) that runs against both
installers on every push.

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
