# Contributing

<!-- languages -->
**English** · [Eesti](translations/et/CONTRIBUTING.md) · [Русский](translations/ru/CONTRIBUTING.md) · [Español (Latinoamérica)](translations/es-419/CONTRIBUTING.md) · [Español (España)](translations/es/CONTRIBUTING.md) · [Français](translations/fr/CONTRIBUTING.md) · [Italiano](translations/it/CONTRIBUTING.md) · [日本語](translations/ja/CONTRIBUTING.md) · [한국어](translations/ko/CONTRIBUTING.md) · [Polski](translations/pl/CONTRIBUTING.md) · [Português](translations/pt/CONTRIBUTING.md) · [Deutsch](translations/de/CONTRIBUTING.md) · [Türkçe](translations/tr/CONTRIBUTING.md) · [Українська](translations/uk/CONTRIBUTING.md) · [简体中文](translations/zh-Hans/CONTRIBUTING.md) · [繁體中文](translations/zh-Hant/CONTRIBUTING.md)
<!-- /languages -->

Thanks for wanting to help with this mod! It is a small hobby project, so every bug report,
translation fix and idea is welcome.

Please follow the [Code of Conduct](CODE_OF_CONDUCT.md) in issues, discussions and pull requests.

## Questions and help

Questions, help and tips go to [Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions),
not to issues. The [wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki) has a FAQ and a
troubleshooting page.

## Reporting bugs

Open an issue with the **Bug report** form and include:

- the mod version (shown in the top right of the menu) and the game version,
- the language the game is set to,
- what you did, what happened and what you expected,
- the `[ModMenu]` lines from the game log, if you can.

The log is at `%APPDATA%\Godot\app_userdata\Buckshot Roulette\logs\godot.log`. It is only written
completely when the game is closed, so quit the game first.

> [!WARNING]
> The game log can contain your **Steam name and Steam ID**. Only paste the `[ModMenu]` lines and error
> lines, and remove anything personal before posting.

Security problems (for example in the installer) should **not** be reported in a public issue. See
[SECURITY.md](SECURITY.md).

## Translations

The mod follows the game's language setting and speaks all 16 game languages. The translations were
not checked by native speakers, so fixes are very welcome.

- Small fix: open an issue with the **Translation fix** form.
- Bigger changes: open a pull request.

All texts live in the `STRINGS` table at the end of
[`mods/buckshot_modmenu.gd`](mods/buckshot_modmenu.gd). Each language uses the game's own language
code (`EN`, `EE`, `RU`, `ES LATAM`, `ES`, `FR`, `IT`, `JA`, `KO`, `PL`, `PT`, `DE`, `TR`, `UA`, `ZHS`,
`ZHT`). When you edit a translation:

- Keep every key. English (`EN`) is the reference.
- Keep the placeholders exactly as they are (`%d` for numbers, `%s` for text).
- Keep `\n` line breaks where the English text has them, so the menu keeps its layout.
- Use the game's own words where they exist (live and blank shells, the dealer, "Double or Nothing",
  the inverter). Switch the game to your language and look at how it says these things.
- Keep the upper-case style for scripts that have it, like the game does.

The setup has its own, shorter table: [`setup/Strings.cs`](setup/Strings.cs), with the same language
codes. The same rules apply, with `{0}` and `{1}` as its placeholders. Steam's menu names (*Manage*,
*Browse local files*) should match what Steam shows in that language. After a change, build the setup
(see below) and look at the window in your language: start it with `--lang <code>`, for example
`--lang PL`.

### The documentation

The README, this file, [SECURITY.md](SECURITY.md), [ACCESSIBILITY.md](ACCESSIBILITY.md),
[CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) and the wiki are translated into the same 15 languages. The
translations were made with AI help, and English stays the main version. The repository's
translations are in [`translations/`](translations), one folder per language (`et`, `ru`, `es-419`,
`es`, `fr`, `it`, `ja`, `ko`, `pl`, `pt`, `de`, `tr`, `uk`, `zh-Hans`, `zh-Hant`), with the same file
names as in English. The wiki pages of a language end with its code, for example `FAQ-de`.

- Fix a translation with a pull request that changes only that file, or with the **Translation fix**
  form for the wiki.
- Keep the first line (`<!-- translation: ... -->`), the language bar and the links as they are.
- The first line holds a checksum of the English text the translation was made from. When the English
  text changes, the check below fails until the translations are updated as well, so they can't fall
  behind. If you change an English doc, name it in your pull request; you don't have to translate it
  yourself.
- Issues, discussions and pull requests may be written in your own language.

## Code

- The whole mod is one GDScript file for the game's Godot 4.1 engine:
  [`mods/buckshot_modmenu.gd`](mods/buckshot_modmenu.gd).
- Use tabs for indentation, like the rest of the file.
- Code comments, log lines, commit messages and docs are in **English**.
- Single-player only. Features that give an advantage in multiplayer or upload cheated scores
  will not be accepted. Anything that shows more than the memory aid or changes the rules (cheats and
  mods) must block the leaderboard and the Steam achievements for that run.

### Testing

All automatic checks run with one command, in the repository folder:

```powershell
powershell -ExecutionPolicy Bypass -File .github\check.ps1
```

It takes about a minute and ends with "All good" or names the checks that failed:

- **Repository:** only mod files of the allowed kinds (never game data), no Steam IDs, Windows user
  folders or private e-mail addresses in any file, scripts in plain ASCII, the right line ends.
- **Versions:** `VERSION` in the mod matches the README, the bug form and SECURITY.md.
- **PowerShell scripts:** [PSScriptAnalyzer](https://github.com/PowerShell/PSScriptAnalyzer) finds no
  warnings or errors.
- **Mod script:** compiles in Godot 4.1.1, the game's engine, and its texts are complete in all 16
  languages, with the same placeholders as English.
- **Setup:** builds, and its texts are complete in all 16 languages.
- **Installers:** [`.github/tests/installer_test.ps1`](.github/tests/installer_test.ps1) installs,
  updates and removes the mod with `install.ps1`, the two .bat files and the setup on fake game folders
  in the temp folder, and tries the link attacks from [SECURITY.md](SECURITY.md) on both installers.
- **README:** the statistics table matches `.github\project-stats.ps1 -Markdown`.
- **Translations:** every language has all five translated docs, each made from the current English
  text (the checksum in its first line), and the language bars link all of them. Bold and italic text
  must show on GitHub in every doc, also next to Korean, Japanese or Chinese text.

The first run downloads Godot 4.1.1 and PSScriptAnalyzer 1.25.0 in these fixed versions (their hashes
are checked) into `%LOCALAPPDATA%\buckshot-modmenu-check`. Your game and your mod settings are not
touched. `-Step build,installers` runs only some checks (the names are in the script).

GitHub runs the same checks on every push and pull request
([`.github/workflows/check.yml`](.github/workflows/check.yml)); the result shows next to the commit.

Then run `install.bat` and test the change in the game.

### The setup

The graphical installer is [`setup/Setup.cs`](setup/Setup.cs) with its texts in
[`setup/Strings.cs`](setup/Strings.cs), a Windows Forms program in C# 5 that the .NET Framework 4
compiler of every Windows 10 and 11 can build, so no SDK or download is needed:

```powershell
powershell -ExecutionPolicy Bypass -File setup\build.ps1
```

This writes `setup\bin\buckshot-roulette-modmenu-vX.Y.Z-setup.exe` (with the mod file inside, the
version taken from `VERSION` in the mod) and prints its SHA256 checksum. `setup\bin` is not committed.

The file operations of both installers are one piece of code: the C# block (`$ModFilesCode`) in
[`install.ps1`](install.ps1), which `install.ps1` loads with `Add-Type` and `build.ps1` compiles into
the setup. Change installing and removing only there, keep it C# 5 and ASCII, and keep its rules (see
[SECURITY.md](SECURITY.md)): folders held open, files opened relative to them, links refused, nothing
written into an existing file. The setup can also run without a window (`--install` or `--uninstall`, optionally
with `--path "<game folder>"`), which is handy for testing it against a copy of the game folder.
`--lang <code>` starts the window in one of the 16 languages instead of the detected one (game code
like `DE` or `ES LATAM`, or a Windows name like `pt-BR`).

## No game data

> [!IMPORTANT]
> This repository must never contain game data: no game files, no extracted scripts or scenes, no models,
> textures, sounds or fonts. Pull requests that add any of this will be closed. Only mod code, the
> installer and docs belong here.

## Pull requests

1. Fork the repository and create a branch.
2. Make your change and test it as described above (`.github\check.ps1` and in the game).
3. Update everything that describes the change: [README.md](README.md), the other docs in this repo
   and the screenshots in `docs/`. Only collaborators can edit the wiki, so name the wiki pages that
   need changes in your pull request.
4. Open a pull request and fill in the checklist.

GitHub then runs the checks and its code scanning on the pull request. A pull request goes into `main`
as exactly one commit, so the statistics table on its branch counts it as one commit, however many it
has. Every merged pull request becomes a release with its own version number. Changes by the maintainer
go the same way, through a pull request.

By contributing, you agree that your contribution is licensed under the [MIT License](LICENSE).
