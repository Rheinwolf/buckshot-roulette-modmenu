# Buckshot Roulette mod menu - all checks with one command. GitHub runs the same steps on every push
# and pull request (.github/workflows/check.yml), so a push turns green exactly when this passes here.
#   powershell -ExecutionPolicy Bypass -File .github\check.ps1
#   powershell -ExecutionPolicy Bypass -File .github\check.ps1 -Step build,installers   (only some steps)
# Ends with exit code 1 as soon as one step fails. Needs Windows (the installers are Windows-only) and git.
# The first run downloads two tools in fixed versions and checks their hashes: Godot 4.1.1 (the engine
# version of the game) and PSScriptAnalyzer. They stay in %LOCALAPPDATA%\buckshot-modmenu-check.
# Nothing here touches your game or your mod settings: the installer tests work in a temp folder with a
# test AppData.
param([string[]]$Step = @())
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'   # Windows PowerShell downloads very slowly with a progress bar

# The installers and the setup are built for Windows PowerShell 5.1 (the one every Windows has)
if ($PSVersionTable.PSEdition -ne 'Desktop') {
	$argz = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', $PSCommandPath)
	if ($Step.Count) { $argz += '-Step'; $argz += ($Step -join ',') }
	& "$env:WINDIR\System32\WindowsPowerShell\v1.0\powershell.exe" @argz
	exit $LASTEXITCODE
}
if ($Step.Count -eq 1 -and $Step[0] -match ',') { $Step = $Step[0] -split ',' }

$root = Split-Path -Parent $PSScriptRoot
$tests = Join-Path $PSScriptRoot 'tests'
$tools = if ($env:BMM_CHECK_TOOLS) { $env:BMM_CHECK_TOOLS } else { Join-Path $env:LOCALAPPDATA 'buckshot-modmenu-check' }
$modFile = Join-Path $root 'mods\buckshot_modmenu.gd'
$version = [regex]::Match([IO.File]::ReadAllText($modFile), 'const VERSION := "([^"]+)"').Groups[1].Value
$setupExe = Join-Path $root "setup\bin\buckshot-roulette-modmenu-v$version-setup.exe"

# Fixed tool versions. Godot: the engine of Buckshot Roulette (4.1.1), so the mod is checked against the
# same GDScript the game runs. Hashes from the official release pages.
$GodotVersion = '4.1.1'
$GodotZipSha512 = 'e35a2a43c1990d920593fe98bb4f6d6e859ab593f5dd5ddd45ebef5ac3c8eaee888f199932f3fe3f737d987db132ea9435dd9623715866f531ed67962350dc17'
$PssaVersion = '1.25.0'
$PssaSha512 = '5/tXMmLmBLqymRSuYpIdJLl8L4i1GbQSd7QD72zhY/FLfRs23HNEmmjlrlqNlQKJGxDCZBMf0YE63ym/ExwWYw=='   # base64, as the PowerShell Gallery lists it

$failed = New-Object System.Collections.Generic.List[string]
$ran = 0
function Step([string]$id, [string]$name, [scriptblock]$run) {
	if ($Step.Count -and $id -notin $Step) { return }
	$script:ran++
	Write-Host ''
	Write-Host "=== $name" -ForegroundColor Cyan
	$watch = [Diagnostics.Stopwatch]::StartNew()
	try {
		& $run
		Write-Host ("    passed ({0:n1} s)" -f $watch.Elapsed.TotalSeconds) -ForegroundColor Green
	}
	catch {
		$script:failed.Add($name)
		Write-Host "    $($_.Exception.Message)" -ForegroundColor Red
		Write-Host "FAILED: $name" -ForegroundColor Red
	}
}

function Invoke-RepoGit { & git.exe -C $root -c core.quotepath=off @args }

function Get-Download([string]$url, [string]$file) {
	[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
	Write-Host "    downloading $url"
	Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $file
}
function Get-Sha512([string]$file) {
	$sha = [Security.Cryptography.SHA512]::Create()
	$stream = [IO.File]::OpenRead($file)
	try { $sha.ComputeHash($stream) } finally { $stream.Dispose(); $sha.Dispose() }
}

# Godot 4.1.1, the console build (it waits and passes on the exit code). The file _sc_ next to it keeps
# its settings in its own folder instead of AppData.
function Get-Godot {
	$dir = Join-Path $tools "godot-$GodotVersion"
	$exe = Join-Path $dir "Godot_v$GodotVersion-stable_win64_console.exe"
	if (Test-Path -LiteralPath $exe) { return $exe }
	New-Item -ItemType Directory -Force -Path $tools | Out-Null
	$zip = Join-Path $tools "godot-$GodotVersion.zip"
	Get-Download "https://github.com/godotengine/godot/releases/download/$GodotVersion-stable/Godot_v$GodotVersion-stable_win64.exe.zip" $zip
	$hash = -join ((Get-Sha512 $zip) | ForEach-Object { $_.ToString('x2') })
	if ($hash -ne $GodotZipSha512) { Remove-Item -LiteralPath $zip; throw "Godot download has the wrong SHA512: $hash" }
	Expand-Archive -LiteralPath $zip -DestinationPath $dir -Force
	Remove-Item -LiteralPath $zip
	New-Item -ItemType File -Force -Path (Join-Path $dir '_sc_') | Out-Null
	$exe
}

function Get-Pssa {
	$dir = Join-Path $tools "PSScriptAnalyzer-$PssaVersion"
	$psd1 = Join-Path $dir 'PSScriptAnalyzer.psd1'
	if (-not (Test-Path -LiteralPath $psd1)) {
		New-Item -ItemType Directory -Force -Path $tools | Out-Null
		$zip = Join-Path $tools "PSScriptAnalyzer-$PssaVersion.zip"
		Get-Download "https://www.powershellgallery.com/api/v2/package/PSScriptAnalyzer/$PssaVersion" $zip
		$hash = [Convert]::ToBase64String((Get-Sha512 $zip))
		if ($hash -ne $PssaSha512) { Remove-Item -LiteralPath $zip; throw "PSScriptAnalyzer download has the wrong SHA512: $hash" }
		Expand-Archive -LiteralPath $zip -DestinationPath $dir -Force
		Remove-Item -LiteralPath $zip
	}
	$psd1
}

# Runs Godot on a small empty project in the temp folder (the mod needs no game files to compile).
function Invoke-Godot([string[]]$GodotArgs) {
	$godot = Get-Godot
	$proj = Join-Path ([IO.Path]::GetTempPath()) 'bmm-check-godot'
	New-Item -ItemType Directory -Force -Path $proj | Out-Null
	[IO.File]::WriteAllText((Join-Path $proj 'project.godot'), "config_version=5`n`n[application]`n`nconfig/name=`"bmm-check`"`n")
	$out = & $godot --headless --path $proj @GodotArgs 2>&1 | ForEach-Object { "$_" }
	$code = $LASTEXITCODE
	$out | Where-Object { $_.Trim() -and $_ -notmatch '^Godot Engine v' } | ForEach-Object { Write-Host "    $_" }
	if ($code -ne 0) { throw "Godot ended with exit code $code" }
}

function Initialize-SetupExe {
	if (-not (Test-Path -LiteralPath $setupExe)) { & (Join-Path $root 'setup\build.ps1') | ForEach-Object { Write-Host "    $_" } }
}

Write-Host "Checks for the mod menu v$version in $root"

Step 'repo' 'Repository: only mod files, nothing private' {
	$files = @(Invoke-RepoGit ls-files -co --exclude-standard | Sort-Object -Unique | Where-Object { $_ -and (Test-Path -LiteralPath (Join-Path $root $_)) })
	# What may be in here at all: the mod, its installers, the setup source, docs and pictures, GitHub
	# files. Never game data (.pck, scenes, textures, sounds, fonts) and nothing built (exe, dll).
	$allowed = '^(mods/buckshot_modmenu\.gd|install\.ps1|install\.bat|uninstall\.bat|LICENSE|[A-Z_]+\.md|translations/[A-Za-z0-9-]+/[A-Z_]+\.md|\.gitattributes|\.gitignore|setup/[A-Za-z]+\.(cs|ps1)|docs/[a-z0-9-]+\.(png|jpg)|\.github/[A-Za-z0-9_/.-]+\.(yml|md|ps1|gd))$'
	$bad = @($files | Where-Object { $_ -cnotmatch $allowed })
	if ($bad.Count) { throw "Files that don't belong in the repository: $($bad -join ', ')" }
	Write-Host "    $($files.Count) files, all of an allowed kind"
	$problems = @()
	foreach ($f in $files | Where-Object { $_ -notmatch '\.(png|jpg)$' }) {
		$bytes = [IO.File]::ReadAllBytes((Join-Path $root $f))
		$text = [Text.Encoding]::UTF8.GetString($bytes)
		# Steam IDs (the game prints them into its log), Windows user folders, e-mail addresses that are
		# not GitHub's noreply addresses
		if ($text -match '7656\d{13}') { $problems += "${f}: contains a Steam ID" }
		if ($text -match '[A-Za-z]:[\\/]+Users[\\/]+(?!Public[\\/]|<|%|\$|\{)[^\\/\s"'']+[\\/]') { $problems += "${f}: contains a path in a Windows user folder ($($Matches[0]))" }
		foreach ($m in [regex]::Matches($text, '[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}')) {
			if ($m.Value -notmatch '@(users\.)?noreply\.github\.com$|^noreply@anthropic\.com$') { $problems += "${f}: contains the e-mail address $($m.Value)" }
		}
		# Windows PowerShell reads scripts without a BOM as ANSI: keep them (and the .bat files) ASCII
		if ($f -match '\.(ps1|bat)$' -and @($bytes | Where-Object { $_ -gt 127 }).Count) { $problems += "${f}: not plain ASCII" }
		if ($f -match '\.bat$' -and $text -match '(?<!\r)\n') { $problems += "${f}: needs CRLF line ends (cmd.exe)" }
		if ($f -match '\.gd$' -and $text.Contains("`r")) { $problems += "${f}: needs LF line ends" }
	}
	if ($problems.Count) { throw ($problems -join "`n    ") }
	Write-Host '    no Steam IDs, user folders or private e-mail addresses; scripts ASCII, line ends right'
}

Step 'versions' 'Version number the same everywhere' {
	if ($version -notmatch '^\d+\.\d+\.\d+$') { throw "VERSION in the mod is not X.Y.Z: '$version'" }
	$problems = @()
	$readme = [IO.File]::ReadAllText((Join-Path $root 'README.md'))
	$shown = @([regex]::Matches($readme, 'V(\d+\.\d+\.\d+) MOD MENU LOADED') | ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique)
	if ($shown.Count -ne 1 -or $shown[0] -ne $version) { $problems += "README shows 'V... MOD MENU LOADED' with $($shown -join ', ') instead of $version" }
	$bug = [IO.File]::ReadAllText((Join-Path $root '.github\ISSUE_TEMPLATE\bug_report.yml'))
	if (-not $bug.Contains("V$version MOD MENU LOADED") -or -not $bug.Contains("placeholder: v$version")) { $problems += "bug_report.yml doesn't show v$version" }
	$minor = ($version -split '\.')[0..1] -join '.'
	if (-not ([IO.File]::ReadAllText((Join-Path $root 'SECURITY.md'))).Contains("| $minor.x | yes |")) { $problems += "SECURITY.md doesn't list $minor.x as supported" }
	if ($problems.Count) { throw ($problems -join "`n    ") }
	Write-Host "    v$version in the mod, README, bug form and SECURITY.md"
}

Step 'pssa' "PowerShell scripts: PSScriptAnalyzer $PssaVersion" {
	Import-Module (Get-Pssa) -Force
	# Two rules don't fit scripts like these: Write-Host is wanted (they talk to people in a console
	# window, in color), and -WhatIf support is for cmdlets others call, not for a script's own helpers.
	$exclude = @('PSAvoidUsingWriteHost', 'PSUseShouldProcessForStateChangingFunctions')
	$scripts = @(Invoke-RepoGit ls-files -co --exclude-standard '*.ps1' | Sort-Object -Unique | Where-Object { $_ })
	$found = @()
	foreach ($f in $scripts) {
		$found += @(Invoke-ScriptAnalyzer -Path (Join-Path $root $f) -Severity Warning, Error -ExcludeRule $exclude |
			ForEach-Object { "${f}:$($_.Line): $($_.Message) [$($_.RuleName)]" })
	}
	if ($found.Count) { throw "$($found.Count) findings:`n    $($found -join "`n    ")" }
	Write-Host "    $($scripts.Count) scripts, no warnings or errors"
}

Step 'gdscript' "Mod script: compiles in Godot $GodotVersion" {
	Invoke-Godot @('--check-only', '--script', $modFile)
	Write-Host '    mods/buckshot_modmenu.gd has no errors'
}

Step 'modtexts' 'Mod texts: 16 languages complete' {
	Invoke-Godot @('--script', (Join-Path $tests 'mod_texts.gd'), '--', $modFile)
}

Step 'build' 'Setup: build the exe (C#)' {
	if (Test-Path -LiteralPath $setupExe) { Remove-Item -LiteralPath $setupExe }
	Initialize-SetupExe
}

Step 'setuptexts' 'Setup texts: 16 languages complete' {
	Initialize-SetupExe
	& powershell.exe -NoProfile -ExecutionPolicy Bypass -File (Join-Path $tests 'setup_texts.ps1') -Exe $setupExe | ForEach-Object { Write-Host "    $_" }
	if ($LASTEXITCODE -ne 0) { throw "setup_texts.ps1 ended with exit code $LASTEXITCODE" }
}

Step 'installers' 'Installers: install, update, remove, refuse links' {
	Initialize-SetupExe
	& powershell.exe -NoProfile -ExecutionPolicy Bypass -File (Join-Path $tests 'installer_test.ps1') -Exe $setupExe | ForEach-Object { Write-Host "    $_" }
	if ($LASTEXITCODE -ne 0) { throw "installer_test.ps1 ended with exit code $LASTEXITCODE" }
}

Step 'stats' 'README: project statistics up to date' {
	Initialize-SetupExe   # the table names the size of the exe
	$want = @(& (Join-Path $PSScriptRoot 'project-stats.ps1') -Markdown | Where-Object { $_ })
	$readme = @([IO.File]::ReadAllLines((Join-Path $root 'README.md')))
	$start = [array]::IndexOf($readme, '| | |')
	$end = [array]::FindIndex($readme, [Predicate[string]] { param($l) $l -like '`*As of v*' })
	if ($start -lt 0 -or $end -lt $start) { throw 'No statistics table in README.md' }
	$have = @($readme[$start..$end] | Where-Object { $_ })
	$diff = @(Compare-Object $want $have | ForEach-Object { if ($_.SideIndicator -eq '<=') { "should be: $($_.InputObject)" } else { "README has: $($_.InputObject)" } })
	if ($diff.Count) { throw "The table is out of date. Run .github\project-stats.ps1 -Markdown and put its output into README.md:`n    $($diff -join "`n    ")" }
	Write-Host '    the table matches .github\project-stats.ps1 -Markdown'
}

# The docs in the 15 other game languages: translations/<code>/<doc>.md. English is the main version. The first
# line of a translation names the checksum of the English text it was made from, so a change in English fails
# here until every translation follows it. Not counted: the language bar, the statistics at the end of the
# README and version numbers (the translations show them as X.Y.Z).
function Get-DocSourceHash([string]$path) {
	$t = [IO.File]::ReadAllText($path).Replace("`r`n", "`n")
	$t = [regex]::Replace($t, '(?s)<!-- languages -->.*?<!-- /languages -->\n?', '')
	$i = $t.IndexOf("`n## Project statistics")
	if ($i -ge 0) { $t = $t.Substring(0, $i) }
	$t = [regex]::Replace($t, '\d+\.\d+\.\d+', 'X.Y.Z')
	$sha = [Security.Cryptography.SHA256]::Create()
	try { (-join ($sha.ComputeHash([Text.Encoding]::UTF8.GetBytes($t)) | ForEach-Object { $_.ToString('x2') })).Substring(0, 16) }
	finally { $sha.Dispose() }
}

# Bold and italic text next to Korean, Japanese or Chinese: GitHub only opens * or ** that is not followed by
# punctuation (unless a space or punctuation comes before it) and only closes it after a letter (unless a space
# or punctuation comes after it). `**[ RESET ]**` with a Korean particle right after it stays raw text with
# the stars showing; `**[ RESET ]` + particle + `**` works. Returns the line
# numbers of paragraphs where a * or ** can neither open nor close or stays unpaired.
function Test-Punctuation([string]$c) {
	if ('!"#$%&''()*+,-./:;<=>?@[\]^_`{|}~'.Contains($c)) { return $true }
	$cat = [Globalization.CharUnicodeInfo]::GetUnicodeCategory([char]$c)
	return [string]$cat -in 'ConnectorPunctuation', 'DashPunctuation', 'OpenPunctuation', 'ClosePunctuation', 'InitialQuotePunctuation', 'FinalQuotePunctuation', 'OtherPunctuation'
}

function Get-BrokenBoldLine([string]$path) {
	$units = @(); $cur = $null; $start = 0; $fence = $false; $no = 0
	foreach ($line in [IO.File]::ReadAllLines($path)) {
		$no++
		$body = if ($line.TrimStart().StartsWith('>')) { $line.TrimStart().TrimStart('>').Trim() } else { $line }
		if ($body.TrimStart().StartsWith('```')) {
			$fence = -not $fence
			if ($null -ne $cur) { $units += , @($start, $cur); $cur = $null }
			continue
		}
		if ($fence -or $line.StartsWith('<!--')) { continue }
		if (-not $body.Trim()) { if ($null -ne $cur) { $units += , @($start, $cur); $cur = $null }; continue }
		if ($null -eq $cur -or $body -match '^\s*(\||#|- |\* |\d+\. |<|---)' -or $cur.TrimStart().StartsWith('|')) {
			if ($null -ne $cur) { $units += , @($start, $cur) }
			$cur = $body; $start = $no
		}
		else { $cur += ' ' + $body.Trim() }
	}
	if ($null -ne $cur) { $units += , @($start, $cur) }
	foreach ($u in $units) {
		$s = [regex]::Replace($u[1], '(`+)(.+?)\1', { param($m) $m.Groups[1].Value + ('x' * $m.Groups[2].Length) + $m.Groups[1].Value })
		$s = [regex]::Replace($s.Replace('\*', 'xx'), 'https?://[^\s)]+', { param($m) 'x' * $m.Length })
		$open = @{ 1 = 0; 2 = 0 }; $bad = $false
		foreach ($m in [regex]::Matches($s, '\*+')) {
			$a = $m.Index; $b = $a + $m.Length
			$prev = if ($a -gt 0) { [string]$s[$a - 1] } else { ' ' }
			$next = if ($b -lt $s.Length) { [string]$s[$b] } else { ' ' }
			if ($a -eq 0 -and $m.Length -eq 1 -and $next -eq ' ') { continue }   # a "* " list item
			$kinds = @(if ($m.Length -ge 3) { 1; 2 } else { $m.Length })
			$left = -not [string]::IsNullOrWhiteSpace($next) -and (-not (Test-Punctuation $next) -or [string]::IsNullOrWhiteSpace($prev) -or (Test-Punctuation $prev))
			$right = -not [string]::IsNullOrWhiteSpace($prev) -and (-not (Test-Punctuation $prev) -or [string]::IsNullOrWhiteSpace($next) -or (Test-Punctuation $next))
			if ($right -and @($kinds | Where-Object { $open[$_] -gt 0 }).Count) { foreach ($k in $kinds) { if ($open[$k] -gt 0) { $open[$k]-- } } }
			elseif ($left) { foreach ($k in $kinds) { $open[$k]++ } }
			else { $bad = $true; break }
		}
		if ($bad -or $open[1] -or $open[2]) { $u[0] }
	}
}

Step 'translations' 'Translations: docs in 16 languages, up to date' {
	$langs = @('et', 'ru', 'es-419', 'es', 'fr', 'it', 'ja', 'ko', 'pl', 'pt', 'de', 'tr', 'uk', 'zh-Hans', 'zh-Hant')
	$docs = @('README.md', 'CONTRIBUTING.md', 'SECURITY.md', 'ACCESSIBILITY.md', 'CODE_OF_CONDUCT.md')
	$problems = @()
	$present = @(Invoke-RepoGit ls-files -co --exclude-standard 'translations/' | Sort-Object -Unique | Where-Object { $_ -and (Test-Path -LiteralPath (Join-Path $root $_)) })
	foreach ($f in $present) {
		$parts = $f -split '/'
		if ($parts.Count -ne 3 -or $parts[1] -cnotin $langs -or $parts[2] -cnotin $docs) { $problems += "${f}: not one of the translated docs" }
	}
	foreach ($doc in $docs) {
		$english = Join-Path $root $doc
		$hash = Get-DocSourceHash $english
		$text = [IO.File]::ReadAllText($english)
		foreach ($code in $langs) {
			if (-not $text.Contains("](translations/$code/$doc)")) { $problems += "${doc}: the language bar doesn't link translations/$code/$doc" }
			$rel = "translations/$code/$doc"
			$file = Join-Path $root $rel
			if (-not (Test-Path -LiteralPath $file)) { $problems += "${rel}: missing"; continue }
			$tr = [IO.File]::ReadAllText($file)
			$first = ($tr -split "`n", 2)[0].TrimEnd("`r")
			$m = [regex]::Match($first, '^<!-- translation: (\S+) ([0-9a-f]{16}) -->$')
			if (-not $m.Success -or $m.Groups[1].Value -cne $doc) { $problems += "${rel}: the first line must be '<!-- translation: $doc <checksum> -->'"; continue }
			if ($m.Groups[2].Value -ne $hash) { $problems += "${rel}: made from an older English text ($($m.Groups[2].Value), now $hash), translate the changes" }
			if (-not $tr.Contains('](../../' + $doc + ')')) { $problems += "${rel}: the language bar doesn't link the English $doc" }
			foreach ($other in $langs | Where-Object { $_ -cne $code }) {
				if (-not $tr.Contains("](../$other/$doc)")) { $problems += "${rel}: the language bar doesn't link ../$other/$doc" }
			}
		}
	}
	foreach ($rel in @($docs) + @($present)) {
		$file = Join-Path $root $rel
		if (-not (Test-Path -LiteralPath $file)) { continue }
		foreach ($n in Get-BrokenBoldLine $file) { $problems += "${rel}:${n}: bold or italic text that GitHub won't show (a * or ** between punctuation and a letter; move the letter inside or add a space)" }
	}
	if ($problems.Count) { throw "$($problems.Count) problems:`n    $($problems -join "`n    ")" }
	Write-Host "    $($docs.Count) docs in $($langs.Count + 1) languages, every translation made from the current English text, all bold and italic text shows"
}

Write-Host ''
if ($ran -eq 0) { Write-Host "No step called $($Step -join ', ')." -ForegroundColor Red; exit 1 }
if ($failed.Count) {
	Write-Host "NOT OK: $($failed -join '; ')" -ForegroundColor Red
	exit 1
}
Write-Host "All good: $ran of $ran checks passed." -ForegroundColor Green
