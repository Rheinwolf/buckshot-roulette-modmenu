# Tests both installers on fake game folders in the temp folder: install.ps1 (also through install.bat and
# uninstall.bat) and the setup exe. First normal use (install, update, remove, repair after the game was
# moved), then the attacks from the
# code scanning alerts #2-#10: links in place of the files the installers write or delete, links above the
# game folder and on the way to the mod settings, a folder swapped while the installer works, and DLLs
# from the download folder.
# The mod settings live in a test AppData: install.ps1 gets it as %APPDATA%, the setup's file code is
# called with it directly. Your own game and settings are never touched.
#   powershell -File .github\tests\installer_test.ps1 -Exe setup\bin\buckshot-roulette-modmenu-vX.Y.Z-setup.exe
param([Parameter(Mandatory)][string]$Exe)
$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$Exe = (Resolve-Path -LiteralPath $Exe).Path
$ps1 = Join-Path $repo 'install.ps1'
$modSrc = Join-Path $repo 'mods\buckshot_modmenu.gd'
# The temp folder by its long name: the installers write the real path of the game folder into
# override.cfg, and on GitHub's runner %TEMP% is a short 8.3 name (an 8.3 name with a tilde).
Add-Type -Namespace BmmTest -Name Native -MemberDefinition '[DllImport("kernel32.dll", CharSet = CharSet.Unicode)] public static extern uint GetLongPathName(string shortPath, System.Text.StringBuilder longPath, uint size);'
$long = New-Object Text.StringBuilder 1024
if (-not [BmmTest.Native]::GetLongPathName([IO.Path]::GetTempPath(), $long, 1024)) { throw 'GetLongPathName failed' }
$work = Join-Path $long.ToString() "bmm-installer-test-$PID"
$appData = Join-Path $work 'appdata'
$settingsSub = 'Godot\app_userdata\Buckshot Roulette'
$foreign = "[autoload]`nOther=`"res://other.gd`"`n"   # an override.cfg of someone else
$fails = 0
$passes = 0
function Test-That($ok, [string]$what) {
	if ($ok) { $script:passes++; "ok    $what" } else { $script:fails++; "FAIL  $what" }
}

# Deletes a test folder: links first (only the link goes, never what it points to), then the rest
function Remove-Tree([string]$path) {
	if (-not (Test-Path -LiteralPath $path)) { return }
	Get-ChildItem -LiteralPath $path -Recurse -Force -Attributes ReparsePoint -ErrorAction SilentlyContinue |
		Sort-Object { $_.FullName.Length } -Descending | ForEach-Object {
			if ($_.PSIsContainer) { cmd /c rmdir "`"$($_.FullName)`"" 2>&1 | Out-Null } else { cmd /c del /f /q "`"$($_.FullName)`"" 2>&1 | Out-Null }
		}
	cmd /c rmdir /s /q "`"$path`"" 2>&1 | Out-Null
}
function New-Game([string]$path, [string]$override = '') {
	New-Item -ItemType Directory -Force -Path $path | Out-Null
	[IO.File]::WriteAllText("$path\Buckshot Roulette.exe", '')
	if ($override) { [IO.File]::WriteAllText("$path\override.cfg", $override) }
	$path
}
# A file outside the game folder that an attacker wants the installer to overwrite or copy
function New-Victim([string]$name, [string]$text) {
	New-Item -ItemType Directory -Force -Path "$work\protected" | Out-Null
	[IO.File]::WriteAllText("$work\protected\$name", $text)
	"$work\protected\$name"
}
function Read-Text([string]$path) { if (Test-Path -LiteralPath $path) { [IO.File]::ReadAllText($path) } else { $null } }
function New-Junction([string]$link, [string]$target) { cmd /c mklink /J "`"$link`"" "`"$target`"" 2>&1 | Out-Null; Test-Path -LiteralPath $link }
function New-HardLink([string]$link, [string]$target) { cmd /c mklink /H "`"$link`"" "`"$target`"" 2>&1 | Out-Null; Test-Path -LiteralPath $link }
# Symbolic links need admin rights or developer mode: GitHub's runner has them, most PCs don't.
function New-SymLink([string]$link, [string]$target) {
	try { New-Item -ItemType SymbolicLink -Path $link -Target $target -ErrorAction Stop | Out-Null; $true } catch { $false }
}

function Invoke-Ps1([string]$game, [switch]$Uninstall, [string]$AppData = $appData) {
	$before = $env:APPDATA
	$env:APPDATA = $AppData
	try {
		$argz = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', $ps1, '-GamePath', $game)
		if ($Uninstall) { $argz += '-Uninstall' }
		$out = & powershell.exe @argz 2>&1 | Out-String
		@{ Code = $LASTEXITCODE; Out = $out }
	}
	finally { $env:APPDATA = $before }
}
# install.bat / uninstall.bat as a double-click runs them; their "pause" reads an empty input and goes on
function Invoke-Bat([string]$bat, [string]$game) {
	$before = $env:APPDATA
	$env:APPDATA = $appData
	try {
		$in = Join-Path $work 'empty-input.txt'
		$out = Join-Path $work 'bat-output.txt'
		[IO.File]::WriteAllText($in, '')
		Start-Process cmd.exe -ArgumentList "/d /c `"`"$repo\$bat`" -GamePath `"$game`"`"" -RedirectStandardInput $in -RedirectStandardOutput $out -NoNewWindow -Wait
		Read-Text $out
	}
	finally { $env:APPDATA = $before }
}
function Invoke-Setup([string]$argz) { (Start-Process -FilePath $Exe -ArgumentList $argz -Wait -PassThru -WindowStyle Hidden).ExitCode }

# The setup's own file code (the C# block of install.ps1, compiled into the exe), for what its window
# would do with the real AppData
$asm = [Reflection.Assembly]::LoadFrom($Exe)
$modFiles = $asm.GetType('BuckshotModMenu.ModFiles', $true)
function Invoke-SetupUninstall([string]$game, [string]$AppData = $appData) {
	$log = New-Object 'System.Collections.Generic.List[string]'
	$argz = New-Object object[] 3
	$argz[0] = $game; $argz[1] = $AppData; $argz[2] = $log.psobject.BaseObject
	$err = $null
	try { [void]$modFiles.GetMethod('Uninstall').Invoke($null, $argz) }
	catch { $err = if ($_.Exception.InnerException) { $_.Exception.InnerException.Message } else { $_.Exception.Message } }
	@{ Ok = -not $err; Log = ($log -join "`n"); Error = $err }
}

function Test-Override([string]$game, [string]$who) {
	$cfg = Read-Text "$game\override.cfg"
	$bytes = [IO.File]::ReadAllBytes("$game\override.cfg")
	Test-That ($cfg.StartsWith('; buckshot-roulette-modmenu')) "${who}: override.cfg starts with the marker"
	Test-That (-not $cfg.Contains("`r") -and $bytes[0] -ne 0xEF) "${who}: override.cfg has LF line ends and no BOM"
	$line = "BuckshotModMenu=`"$($game -replace '\\', '/')/mods/buckshot_modmenu.gd`""
	Test-That ($cfg.IndexOf($line, [StringComparison]::OrdinalIgnoreCase) -ge 0) "${who}: override.cfg loads the mod by its absolute path"
	Test-That ((Get-FileHash "$game\mods\buckshot_modmenu.gd").Hash -eq (Get-FileHash $modSrc).Hash) "${who}: mods\buckshot_modmenu.gd is the repository's file"
}

try {
	Remove-Tree $work
	New-Item -ItemType Directory -Force -Path $appData | Out-Null
	$settings = Join-Path $appData $settingsSub

	'--- install.ps1: install, update, remove'
	$game = New-Game "$work\Steam\steamapps\common\Buckshot Roulette\Buckshot Roulette_windows" $foreign
	$r = Invoke-Ps1 $game
	Test-That ($r.Code -eq 0) "install: exit code 0 (got $($r.Code))"
	Test-Override $game 'install.ps1'
	Test-That ((Read-Text "$game\override.cfg.bak") -eq $foreign) 'the own override.cfg is kept as override.cfg.bak'
	$r = Invoke-Ps1 $game
	Test-That ($r.Code -eq 0 -and (Read-Text "$game\override.cfg.bak") -eq $foreign) 'update: exit code 0, the backup is still the own override.cfg'
	New-Item -ItemType Directory -Force -Path $settings | Out-Null
	foreach ($f in 'buckshot_modmenu.cfg', 'buckshot_modmenu.log', 'buckshot_roulette_options_1.shell') { [IO.File]::WriteAllText("$settings\$f", 'x') }
	foreach ($f in 'buckshot_modmenu.log', 'buckshot_modmenu.old.log', 'other_mod.gd') { [IO.File]::WriteAllText("$game\mods\$f", 'x') }
	$r = Invoke-Ps1 $game -Uninstall
	Test-That ($r.Code -eq 0) "remove: exit code 0 (got $($r.Code))"
	Test-That ((Read-Text "$game\override.cfg") -eq $foreign -and -not (Test-Path "$game\override.cfg.bak")) 'the own override.cfg is back, no backup left'
	Test-That (-not (Test-Path "$game\mods\buckshot_modmenu.gd") -and -not (Test-Path "$game\mods\buckshot_modmenu.log") -and -not (Test-Path "$game\mods\buckshot_modmenu.old.log")) 'the mod and its debug logs are gone'
	Test-That (Test-Path "$game\mods\other_mod.gd") 'other files in mods\ stay'
	Test-That (-not (Test-Path "$settings\buckshot_modmenu.cfg") -and -not (Test-Path "$settings\buckshot_modmenu.log")) 'the mod settings are gone'
	Test-That (Test-Path "$settings\buckshot_roulette_options_1.shell") 'the game''s own settings stay'
	Remove-Item "$game\mods\other_mod.gd"
	$r = Invoke-Ps1 $game -Uninstall
	Test-That ($r.Code -eq 0 -and -not (Test-Path "$game\mods")) 'remove again: exit code 0, the empty mods folder is gone'
	$empty = New-Item -ItemType Directory -Force -Path "$work\empty folder"
	$r = Invoke-Ps1 $empty.FullName
	Test-That ($r.Code -eq 1 -and $r.Out -match 'Game folder not found' -and -not (Test-Path "$empty\override.cfg")) 'a folder without the game: exit code 1, nothing written'

	'--- install.bat and uninstall.bat'
	$game = New-Game "$work\bat game\Buckshot Roulette_windows"
	$out = Invoke-Bat 'install.bat' $game
	Test-That ((Test-Path "$game\mods\buckshot_modmenu.gd") -and $out -match 'Wrote override\.cfg') 'install.bat installs'
	$out = Invoke-Bat 'uninstall.bat' $game
	Test-That (-not (Test-Path "$game\mods") -and -not (Test-Path "$game\override.cfg")) 'uninstall.bat removes'

	'--- setup exe: install, update, remove'
	$top = "$work\Steam2\steamapps\common\Buckshot Roulette"
	$game = New-Game "$top\Buckshot Roulette_windows" $foreign
	$code = Invoke-Setup "--install --path `"$top`""
	Test-That ($code -eq 0) "install from the folder above the game: exit code 0 (got $code)"
	Test-Override $game 'setup'
	Test-That ((Read-Text "$game\override.cfg.bak") -eq $foreign) 'the own override.cfg is kept as override.cfg.bak'
	$game2 = New-Game "$work\Steam3\Buckshot Roulette_windows"
	$r = Invoke-Ps1 $game2
	$a = (Read-Text "$game\override.cfg") -replace [regex]::Escape(($game -replace '\\', '/')), 'X'
	$b = (Read-Text "$game2\override.cfg") -replace [regex]::Escape(($game2 -replace '\\', '/')), 'X'
	Test-That ($a -eq $b) 'the setup writes the same override.cfg as install.ps1'
	$code = Invoke-Setup "--install --path `"$game`""
	Test-That ($code -eq 0 -and (Read-Text "$game\override.cfg.bak") -eq $foreign) 'update: exit code 0, the backup is still the own override.cfg'
	New-Item -ItemType Directory -Force -Path $settings | Out-Null
	[IO.File]::WriteAllText("$settings\buckshot_modmenu.cfg", 'x')
	$u = Invoke-SetupUninstall $game
	Test-That ($u.Ok) "remove: no error$(if ($u.Error) { " (got: $($u.Error))" })"
	Test-That ((Read-Text "$game\override.cfg") -eq $foreign -and -not (Test-Path "$game\mods") -and -not (Test-Path "$settings\buckshot_modmenu.cfg")) 'the own override.cfg is back, the mod and its settings are gone'
	if ($env:GITHUB_ACTIONS -eq 'true') {
		# On GitHub's runner the real AppData belongs to nobody, so the command line can remove for real
		$code = Invoke-Setup "--install --path `"$game`""
		$code2 = Invoke-Setup "--uninstall --path `"$game`""
		Test-That ($code -eq 0 -and $code2 -eq 0 -and (Read-Text "$game\override.cfg") -eq $foreign -and -not (Test-Path "$game\mods")) "--uninstall from the command line (exit codes $code, $code2)"
	}
	$code = Invoke-Setup "--install --path `"$empty`""
	Test-That ($code -eq 1 -and -not (Test-Path "$empty\override.cfg")) "a folder without the game: exit code 1 (got $code), nothing written"

	'--- setup exe: the game was moved (override.cfg still names the old folder)'
	$stale = $asm.GetType('BuckshotModMenuSetup.Mod', $true).GetMethod('OverrideStale')
	$moved = New-Game "$work\moved\Buckshot Roulette_windows"
	[void](Invoke-Ps1 $moved)
	Test-That (-not $stale.Invoke($null, @($moved))) 'installed: override.cfg names the mod file in this folder'
	$old = (Read-Text "$moved\override.cfg") -replace [regex]::Escape(($moved -replace '\\', '/')), (("$work\old place\Buckshot Roulette_windows") -replace '\\', '/')
	[IO.File]::WriteAllText("$moved\override.cfg", $old)
	Test-That ($stale.Invoke($null, @($moved))) 'moved: the setup sees that override.cfg names the old folder (and offers Repair)'
	$code = Invoke-Setup "--install --path `"$moved`""
	Test-That ($code -eq 0 -and -not $stale.Invoke($null, @($moved))) "repair: exit code 0 (got $code), override.cfg names this folder again"
	Test-Override $moved 'repair after a move'

	'--- links in place of the files the installers write (alerts #2, #3, #10)'
	$cases = @(
		@{ Name = 'override.cfg.bak is a hard link'; File = 'override.cfg.bak'; Override = $foreign },
		@{ Name = 'override.cfg is a hard link'; File = 'override.cfg' },
		@{ Name = 'mods\buckshot_modmenu.gd is a hard link'; File = 'mods\buckshot_modmenu.gd' }
	)
	$n = 0
	foreach ($case in $cases) {
		foreach ($who in 'install.ps1', 'setup') {
			$n++
			$game = New-Game "$work\links\g$n" $case.Override
			New-Item -ItemType Directory -Force -Path "$game\mods" | Out-Null
			$victim = New-Victim "victim$n.txt" "secret`n[autoload]`n"
			if (-not (New-HardLink "$game\$($case.File)" $victim)) { Test-That $false "could not make a hard link for: $($case.Name)"; continue }
			if ($who -eq 'install.ps1') { $r = Invoke-Ps1 $game; $code = $r.Code; $said = $r.Out -match 'hard link' } else { $code = Invoke-Setup "--install --path `"$game`""; $said = $true }
			$copied = (Read-Text "$game\override.cfg.bak") -like 'secret*' -and $case.File -ne 'override.cfg.bak'
			Test-That ($code -eq 1 -and $said) "$($case.Name): $who refuses (exit code $code)"
			Test-That ((Read-Text $victim) -eq "secret`n[autoload]`n" -and -not $copied) "$($case.Name): $who leaves the protected file alone"
		}
	}
	foreach ($who in 'install.ps1', 'setup') {
		$n++
		$game = New-Game "$work\links\g$n"
		New-Item -ItemType Directory -Force -Path "$work\protected\dir$n" | Out-Null
		New-Junction "$game\mods" "$work\protected\dir$n" | Out-Null
		if ($who -eq 'install.ps1') { $code = (Invoke-Ps1 $game).Code } else { $code = Invoke-Setup "--install --path `"$game`"" }
		Test-That ($code -eq 1 -and -not (Test-Path "$work\protected\dir$n\buckshot_modmenu.gd")) "mods is a junction: $who refuses and writes nothing there (exit code $code)"
	}
	foreach ($who in 'install.ps1', 'setup') {
		$n++
		$game = New-Game "$work\links\g$n"
		$victim = New-Victim "victim$n.txt" 'do not touch'
		if (-not (New-SymLink "$game\override.cfg" $victim)) { "skip  override.cfg as a symbolic link: no right to make symbolic links here (GitHub's runner tests it)"; break }
		if ($who -eq 'install.ps1') { $code = (Invoke-Ps1 $game).Code } else { $code = Invoke-Setup "--install --path `"$game`"" }
		Test-That ($code -eq 1 -and (Read-Text $victim) -eq 'do not touch') "override.cfg is a symbolic link: $who refuses, the protected file stays (exit code $code)"
	}

	'--- a junction above the game folder (alerts #8, #9)'
	New-Game "$work\real\game" | Out-Null
	New-Junction "$work\via" "$work\real" | Out-Null
	$code = Invoke-Setup "--install --path `"$work\via\game`""
	$cfgSetup = Read-Text "$work\real\game\override.cfg"
	Test-That ($code -eq 0 -and $cfgSetup -match '/real/game/mods/buckshot_modmenu\.gd"' -and $cfgSetup -notmatch '/via/') "the setup installs and writes the real path (exit code $code)"
	Remove-Item "$work\real\game\override.cfg"
	$r = Invoke-Ps1 "$work\via\game"
	Test-That ($r.Code -eq 0 -and (Read-Text "$work\real\game\override.cfg") -eq $cfgSetup) "install.ps1 writes the same (exit code $($r.Code))"
	$r = Invoke-Ps1 "$work\via\game" -Uninstall
	Test-That ($r.Code -eq 0 -and -not (Test-Path "$work\real\game\override.cfg") -and -not (Test-Path "$work\real\game\mods")) "removing through the junction works (exit code $($r.Code))"

	'--- a junction on the way to the mod settings (alerts #4, #7)'
	foreach ($level in 'Buckshot Roulette', 'Godot') {
		foreach ($who in 'install.ps1', 'setup') {
			$n++
			$game = New-Game "$work\settings\g$n"
			$app = "$work\settings\app$n"
			$other = "$work\settings\other$n"
			if ($level -eq 'Godot') {
				New-Item -ItemType Directory -Force -Path "$other\app_userdata\Buckshot Roulette", $app | Out-Null
				New-Junction "$app\Godot" $other | Out-Null
				$otherFiles = "$other\app_userdata\Buckshot Roulette"
			}
			else {
				New-Item -ItemType Directory -Force -Path $other, "$app\Godot\app_userdata" | Out-Null
				New-Junction "$app\Godot\app_userdata\Buckshot Roulette" $other | Out-Null
				$otherFiles = $other
			}
			[IO.File]::WriteAllText("$otherFiles\buckshot_modmenu.cfg", 'someone else')
			[IO.File]::WriteAllText("$otherFiles\buckshot_modmenu.log", 'someone else')
			$r = Invoke-Ps1 $game -AppData $app
			if ($who -eq 'install.ps1') { $r = Invoke-Ps1 $game -Uninstall -AppData $app; $said = $r.Code -eq 0 -and $r.Out -match 'Left the mod settings in place' }
			else { $u = Invoke-SetupUninstall $game $app; $said = $u.Ok -and $u.Log -match 'Left the mod settings in place' }
			Test-That ((Test-Path "$otherFiles\buckshot_modmenu.cfg") -and (Test-Path "$otherFiles\buckshot_modmenu.log")) "junction at '$level': $who leaves the other settings alone"
			Test-That $said "junction at '$level': $who says so"
			Test-That (-not (Test-Path "$game\override.cfg")) "junction at '$level': $who still removes the mod from the game"
		}
	}

	'--- the folders are held while the installer works (alerts #3, #6)'
	$game = New-Game "$work\held\game"
	$open = $modFiles.GetMethod('OpenFolder', [Reflection.BindingFlags]'NonPublic,Static')
	$handle = $open.Invoke($null, @([string]$game, $false))
	$moved = $true
	try { [IO.Directory]::Move($game, "$work\held\moved") } catch { $moved = $false }
	Test-That (-not $moved) 'the game folder can''t be renamed or swapped while the installer holds it'
	$handle.Dispose()
	try { [IO.Directory]::Move($game, "$work\held\moved"); $moved = $true } catch { $moved = $false }
	Test-That $moved 'once the installer lets go, it can (the test itself works)'

	'--- paths from the registry, Steam''s library list and the command line are checked (alerts #13, #14, #17)'
	# install.ps1's own checks, taken out of the script without running it
	$ast = [Management.Automation.Language.Parser]::ParseFile($ps1, [ref]$null, [ref]$null)
	$defs = $ast.FindAll({ param($node) $node -is [Management.Automation.Language.FunctionDefinitionAst] -and $node.Name -in 'Test-PlainPath', 'Test-PlainName' }, $false)
	foreach ($def in $defs) { . ([scriptblock]::Create($def.Extent.Text)) }
	$mod = $asm.GetType('BuckshotModMenuSetup.Mod', $true)
	$plainPath = $mod.GetMethod('IsPlainPath')
	$plainName = $mod.GetMethod('IsPlainName')
	$paths = @(
		@('C:\Program Files (x86)\Steam', $true), @('D:\', $true), @('d:\SteamLibrary', $true),
		@('C:\Steam\..\Windows', $false), @('C:\Steam\.\x', $false), @('\\?\C:\Steam', $false), @('\\.\C:\Steam', $false),
		@('\\server\share\Steam', $false), @('Steam\relative', $false), @('C:Steam', $false), @('C:\Steam:stream', $false),
		@('C:\Steam.', $false), @('C:\Steam ', $false), @('C:\St*am', $false), @('C:/Steam', $false), @('', $false)
	)
	$wrong = @($paths | Where-Object { $plainPath.Invoke($null, @([string]$_[0], $false)) -ne $_[1] -or (Test-PlainPath $_[0]) -ne $_[1] } | ForEach-Object { "'$($_[0])'" })
	Test-That ($wrong.Count -eq 0) "both installers take only plain local paths from Steam ($($paths.Count) cases$(if ($wrong.Count) { ", wrong: $($wrong -join ', ')" }))"
	Test-That ($plainPath.Invoke($null, @('\\server\share\AppData', $true)) -and -not $plainPath.Invoke($null, @('\\?\UNC\server\share', $true))) 'AppData and a picked folder may be on a network share, a device path still not'
	$names = @(@('Buckshot Roulette', $true), @('.', $false), @('..', $false), @('..\..\Windows', $false), @('a/b', $false), @('x:', $false), @(' x', $false), @('x.', $false))
	$wrong = @($names | Where-Object { $plainName.Invoke($null, @([string]$_[0])) -ne $_[1] -or [bool](Test-PlainName $_[0]) -ne $_[1] } | ForEach-Object { "'$($_[0])'" })
	Test-That ($wrong.Count -eq 0) "both installers take the game's folder name from Steam only as a plain name ($($names.Count) cases$(if ($wrong.Count) { ", wrong: $($wrong -join ', ')" }))"
	$game = New-Game "$work\paths\game"
	$code = Invoke-Setup "--install --path `"\\?\$game`""
	Test-That ($code -eq 1 -and -not (Test-Path "$game\override.cfg")) "a device path (\\?\...) on the command line: the setup refuses (exit code $code)"

	'--- DLLs only from System32 (alert #5)'
	$attr = $asm.GetCustomAttributes([Runtime.InteropServices.DefaultDllImportSearchPathsAttribute], $false) | Select-Object -First 1
	Test-That ($attr -and $attr.Paths -eq [Runtime.InteropServices.DllImportSearchPath]::System32) 'the setup imports Windows DLLs only from System32'
	$program = $asm.GetType('BuckshotModMenuSetup.Program', $true)
	Test-That ($program.GetMethod('SetDefaultDllDirectories', [Reflection.BindingFlags]'NonPublic,Static')) 'the setup limits all DLL loading to System32 at start (SetDefaultDllDirectories)'
}
finally {
	Remove-Tree $work
}
"$passes passed, $fails failed"
if ($fails) { exit 1 }
