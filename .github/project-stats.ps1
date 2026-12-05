# Project statistics of the mod repository: files, size, lines of code, translations, history.
#   Summary:             powershell -File .github\project-stats.ps1 [-Since <commit or tag>]
#   README section:      powershell -File .github\project-stats.ps1 -Markdown
# Counts the files git knows (tracked plus new, not ignored). Not part of the release zip.
param([string]$Since = '', [switch]$Markdown)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$en = [Globalization.CultureInfo]::GetCultureInfo('en-US')
function N($x) { ([double]$x).ToString('N0', $en) }
function MB($b) { ([double]$b / 1MB).ToString('N1', $en) }
function KB($b) { ([double]$b / 1KB).ToString('N0', $en) }
# Not called "Git": PowerShell would find the function itself instead of git.exe.
function Invoke-RepoGit { & git.exe -C $root -c core.quotepath=off @args }
function Get-FileLine($f) { @([IO.File]::ReadAllLines((Join-Path $root $f))) }
function Get-Size($list) { [double](($list | ForEach-Object { (Get-Item -LiteralPath (Join-Path $root $_)).Length } | Measure-Object -Sum).Sum) }

$files = @(Invoke-RepoGit ls-files -co --exclude-standard | Sort-Object -Unique |
	Where-Object { $_ -and (Test-Path -LiteralPath (Join-Path $root $_)) })
$size = Get-Size $files

# The mod script: code, comments and blank lines before the translation table, then the table.
$modFile = 'mods/buckshot_modmenu.gd'
$mod = Get-FileLine $modFile
$src = [IO.File]::ReadAllText((Join-Path $root $modFile))
$strStart = [array]::FindIndex($mod, [Predicate[string]] { param($l) $l -match '^const STRINGS := \{' })
$codePart = $mod[0..($strStart - 1)]
$table = $mod[$strStart..($mod.Count - 1)]
$blank = @($codePart | Where-Object { $_.Trim() -eq '' }).Count
$comment = @($codePart | Where-Object { $_.Trim().StartsWith('#') }).Count
$code = $codePart.Count - $blank - $comment
$funcs = @($codePart | Where-Object { $_ -match '^func ' }).Count
$langs = @($table | Where-Object { $_ -match '^\t"[^"]+": \{' }).Count
$texts = @($table | Where-Object { $_ -match '^\t\t"[^"]+": ' }).Count
$keys = if ($langs) { [int]($texts / $langs) } else { 0 }

# Settings in the menu, read from the mod's own tables
function Get-DictKey($name) {
	if ($src -match "(?s)\nconst $name := \{(.*?)\n\}") {
		@([regex]::Matches($Matches[1], '(?m)^\t"([a-z0-9_]+)":') | ForEach-Object { $_.Groups[1].Value })
	} else { @() }
}
function Get-ListItem($name) {
	if ($src -match "(?s)\nconst $name := \[(.*?)\]") {
		@([regex]::Matches($Matches[1], '"([a-z0-9_]+)"') | ForEach-Object { $_.Groups[1].Value })
	} else { @() }
}
$gfx = (Get-DictKey 'GFX_CHOICES').Count
$cm = Get-DictKey 'CM_CHOICES'
$modIds = Get-ListItem 'MOD_IDS'
# buttons (refill, flip, send the shell to the back) count where their page is: MOD_IDS are on the mods page
$cmAll = @($cm) + @(Get-ListItem 'CM_ACTIONS')
$mods = @($cmAll | Where-Object { $_ -in $modIds }).Count
$cheats = @($cmAll | Where-Object { $_ -notin $modIds }).Count
$main = [regex]::Matches($src, 'cfg\.set_value\("mod", ').Count
$version = if ($src -match 'const VERSION := "([^"]+)"') { $Matches[1] } else { '?' }

$installer = @('install.ps1', 'install.bat', 'uninstall.bat' | Where-Object { $_ -in $files })
$instLines = ($installer | ForEach-Object { (Get-FileLine $_).Count } | Measure-Object -Sum).Sum
# The graphical setup: its C# sources (Strings.cs holds its texts), its build script and, once built,
# the exe (setup/bin, not in git)
$setupCs = @($files | Where-Object { $_ -match '^setup/[^/]+\.cs$' })
$setupLines = ($setupCs | ForEach-Object { (Get-FileLine $_).Count } | Measure-Object -Sum).Sum
$setupLangs = 0; $setupKeys = 0
if ('setup/Strings.cs' -in $files) {
	$strings = Get-FileLine 'setup/Strings.cs'
	$setupLangs = @($strings | Where-Object { $_ -match '^\t\t\t\{ "[^"]+", new Dictionary' }).Count
	$setupTexts = @($strings | Where-Object { $_ -match '^\t\t\t\t\{ "[a-z0-9_]+", ' }).Count
	if ($setupLangs) { $setupKeys = [int]($setupTexts / $setupLangs) }
}
$buildLines = if ('setup/build.ps1' -in $files) { (Get-FileLine 'setup/build.ps1').Count } else { 0 }
$setupExe = Join-Path $root "setup/bin/buckshot-roulette-modmenu-v$version-setup.exe"
$exeSize = if (Test-Path -LiteralPath $setupExe) { (Get-Item -LiteralPath $setupExe).Length } else { 0 }
$docs = @($files | Where-Object { $_ -match '\.(md|yml)$' -and $_ -notmatch '^(\.github/workflows|translations)/' })
$docLines = ($docs | ForEach-Object { (Get-FileLine $_).Count } | Measure-Object -Sum).Sum
# The translated docs: translations/<language>/<doc>.md (the wiki has its own translated pages)
$trDocs = @($files | Where-Object { $_ -match '^translations/[^/]+/[^/]+\.md$' })
$trLangs = @($trDocs | ForEach-Object { ($_ -split '/')[1] } | Sort-Object -Unique).Count
$trLines = ($trDocs | ForEach-Object { (Get-FileLine $_).Count } | Measure-Object -Sum).Sum
# The automatic checks: .github/check.ps1 with its steps, its tests and the GitHub workflow that runs them
$checkFiles = @($files | Where-Object { $_ -eq '.github/check.ps1' -or $_ -match '^\.github/(tests|workflows)/' })
$checkLines = ($checkFiles | ForEach-Object { (Get-FileLine $_).Count } | Measure-Object -Sum).Sum
$checkSteps = if ('.github/check.ps1' -in $files) { @(Get-FileLine '.github/check.ps1' | Where-Object { $_ -match "^Step '" }).Count } else { 0 }
$readmeWords = @([IO.File]::ReadAllText((Join-Path $root 'README.md')) -split '\s+' | Where-Object { $_ }).Count
$imgs = @($files | Where-Object { $_ -match '\.(png|jpg)$' })
$imgSize = Get-Size $imgs

# The commits on main. A pull request becomes exactly one commit there, so on its branch, and in
# GitHub's check of the pull request, the count is the commits of main plus that one, however many commits
# the branch has. On main, uncommitted changes count as the next commit, so a README updated right before
# its commit is exact.
$base = $null
if ($env:GITHUB_BASE_REF) { $base = "origin/$env:GITHUB_BASE_REF" }
elseif ((Invoke-RepoGit rev-parse --abbrev-ref HEAD) -ne 'main') {
	$base = if (Invoke-RepoGit rev-parse --verify --quiet origin/main) { 'origin/main' } else { 'main' }
}
if ($base) {
	$commits = [int](Invoke-RepoGit rev-list --count (Invoke-RepoGit merge-base HEAD $base)) + 1
}
else {
	$pending = @(Invoke-RepoGit status --porcelain | Where-Object { $_ }).Count -gt 0
	$commits = [int](Invoke-RepoGit rev-list --count HEAD) + [int]$pending
}
$tags = @(Invoke-RepoGit tag --list 'v*')
# The release being prepared counts once its version is set, so the README is exact at release time.
$releases = $tags.Count + [int]("v$version" -notin $tags)
$first = [datetime]::ParseExact((Invoke-RepoGit log --reverse --format=%ad --date=short | Select-Object -First 1), 'yyyy-MM-dd', $en)
# The release zip as git builds it from the working tree, new files included: a copy of the index takes
# everything (the real index stays as it is), and export-ignore leaves out what the zip doesn't need.
$index = Join-Path ([IO.Path]::GetTempPath()) "bmm-stats-$PID.index"
$zip = Join-Path ([IO.Path]::GetTempPath()) "bmm-stats-$PID.zip"
Copy-Item -LiteralPath (Join-Path $root '.git\index') $index
$env:GIT_INDEX_FILE = $index
try {
	Invoke-RepoGit -c core.safecrlf=false add -A
	$tree = Invoke-RepoGit write-tree
}
finally {
	Remove-Item Env:\GIT_INDEX_FILE
	Remove-Item -LiteralPath $index -ErrorAction SilentlyContinue
}
Invoke-RepoGit archive --format=zip "--prefix=buckshot-roulette-modmenu-v$version/" -o $zip $tree
$zipSize = (Get-Item -LiteralPath $zip).Length
Remove-Item -LiteralPath $zip

if ($Markdown) {
	'| | |'
	'|---|---|'
	"| **Mod script** | $(N $mod.Count) lines in one GDScript file: $(N $code) lines of code in $(N $funcs) functions, $(N $comment) lines of comments, $(N $blank) blank lines and $(N $table.Count) lines of translations |"
	"| **Translations** | $(N $langs) languages with $(N $keys) texts each, $(N $texts) in all |"
	"| **Settings in the menu** | $(N ($cheats + $mods + $gfx + $main)): $(N $cheats) cheats, $(N $mods) mods, $(N $gfx) graphics settings and $(N $main) on the main page |"
	"| **Installer** | $(N $instLines) lines in $(N $installer.Count) files (install.ps1 with the file code in C# that the setup shares, and its two .bat files) |"
	if ($setupLines) { "| **Setup** | $(N $setupLines) lines of C# in $(if ($setupCs.Count -eq 1) { 'one file' } else { "$(N $setupCs.Count) files" })$(if ($setupLangs) { " ($(N $setupLangs) languages with $(N $setupKeys) texts each)" }), plus a build script of $(N $buildLines) lines |" }
	if ($checkSteps) { "| **Checks** | $(N $checkSteps) checks that GitHub runs on every push, the same as [``.github/check.ps1``](.github/check.ps1) on a PC: $(N $checkLines) lines in $(N $checkFiles.Count) files |" }
	"| **Documentation** | $(N $docLines) lines in $(N $docs.Count) files and forms (the README alone has $(N $readmeWords) words), plus the [wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki)$(if ($trLangs) { "; the docs and the wiki also in $(N $trLangs) more languages ([``translations/``](translations): $(N $trLines) lines in $(N $trDocs.Count) files)" }) |"
	"| **Images** | $(N $imgs.Count) files, $(MB $imgSize) MB |"
	"| **Repository** | $(N $files.Count) files, $(MB $size) MB |"
	"| **Download** | $(KB $zipSize) KB (the release zip, without the showcase renders)$(if ($exeSize) { " or $(KB $exeSize) KB (the setup exe, with the mod inside)" }) |"
	"| **History** | $(N $commits) commits and $(N $releases) releases since $($first.ToString('MMMM d, yyyy', $en)) |"
	''
	"*As of v$version. Counted by [``.github/project-stats.ps1``](.github/project-stats.ps1).*"
} else {
	"Project v${version}: $(N $files.Count) files, $(MB $size) MB (release zip $(KB $zipSize) KB$(if ($exeSize) { ", setup exe $(KB $exeSize) KB" }))"
	"  Mod script: $(N $mod.Count) lines = $(N $code) code ($(N $funcs) functions), $(N $comment) comments, $(N $blank) blank, $(N $table.Count) translations"
	"  Translations: $(N $langs) languages x $(N $keys) texts = $(N $texts)"
	"  Settings: $(N $cheats) cheats, $(N $mods) mods, $(N $gfx) graphics, $(N $main) on the main page"
	"  Installer: $(N $instLines) lines; setup: $(N $setupLines) lines C# in $(N $setupCs.Count) files ($(N $setupLangs) languages x $(N $setupKeys) texts), build script $(N $buildLines) lines; checks: $(N $checkSteps) steps, $(N $checkLines) lines in $(N $checkFiles.Count) files; docs and forms: $(N $docs.Count) files, $(N $docLines) lines (README $(N $readmeWords) words); translated docs: $(N $trLangs) languages, $(N $trDocs.Count) files, $(N $trLines) lines"
	"  Images: $(N $imgs.Count) files, $(MB $imgSize) MB"
	"  History: $(N $commits) commits, $(N $releases) releases since $($first.ToString('yyyy-MM-dd', $en))"
	if ($Since) {
		# Committed changes since $Since plus what is not committed yet
		$changed = @(Invoke-RepoGit diff --name-status -M $Since | Where-Object { $_ })
		$untracked = @(Invoke-RepoGit ls-files -o --exclude-standard | Where-Object { $_ })
		$added = @(@($changed | Where-Object { $_ -like 'A*' } | ForEach-Object { ($_ -split "`t")[1] }) + $untracked)
		$removed = @($changed | Where-Object { $_ -like 'D*' }).Count
		$shortstat = (Invoke-RepoGit diff --shortstat $Since) -replace '^\s+', ''
		"  Since ${Since}: $(N $added.Count) new, $(N $removed) removed, $(N ($changed.Count - $added.Count + $untracked.Count - $removed)) changed ($shortstat)"
		$added | Group-Object { $d = Split-Path $_ -Parent; if ($d) { $d -replace '[\\]', '/' } else { '.' } } | ForEach-Object {
			$names = @($_.Group | ForEach-Object { Split-Path $_ -Leaf })
			$list = if ($names.Count -gt 8) { "$($names.Count) files" } else { $names -join ', ' }
			"    + $($_.Name)/: $list"
		}
	}
}
