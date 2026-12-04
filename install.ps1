<#
.SYNOPSIS
    Installs (or removes) the unofficial Buckshot Roulette mod menu.

.DESCRIPTION
    Copies mods\buckshot_modmenu.gd into the game folder and writes an override.cfg there,
    which Godot reads at startup to load the mod as well. No game files are changed or copied.
    The graphical setup (setup\Setup.cs) does the same; keep the two in step.

.PARAMETER GamePath
    Folder that contains "Buckshot Roulette.exe". If omitted, the Steam installation is
    found automatically (registry + all Steam libraries).

.PARAMETER Uninstall
    Removes the mod again (override.cfg, mod file, settings, debug log) and restores an
    override.cfg that was backed up during installation.

.EXAMPLE
    .\install.ps1
.EXAMPLE
    .\install.ps1 -GamePath "D:\SteamLibrary\steamapps\common\Buckshot Roulette\Buckshot Roulette_windows"
.EXAMPLE
    .\install.ps1 -Uninstall
#>
param(
    [string]$GamePath,
    [switch]$Uninstall
)

$ErrorActionPreference = 'Stop'
$AppId    = 2835570
$ExeName  = 'Buckshot Roulette.exe'
$ModFile  = 'buckshot_modmenu.gd'
$Marker   = '; buckshot-roulette-modmenu'
$Settings = Join-Path $env:APPDATA 'Godot\app_userdata\Buckshot Roulette\buckshot_modmenu.cfg'
# Debug log: in mods\ next to the mod, or next to the settings if mods\ is not writable.
$LogFiles = 'buckshot_modmenu.log', 'buckshot_modmenu.old.log'

function Find-GamePath {
    $steam = $null
    foreach ($key in 'HKCU:\Software\Valve\Steam', 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam', 'HKLM:\SOFTWARE\Valve\Steam') {
        $p = Get-ItemProperty -Path $key -ErrorAction SilentlyContinue
        if ($p -and $p.SteamPath)   { $steam = $p.SteamPath; break }
        if ($p -and $p.InstallPath) { $steam = $p.InstallPath; break }
    }
    if (-not $steam) { return $null }
    $steam = $steam -replace '/', '\'

    # Collect all Steam libraries
    $libs = @($steam)
    $vdf = Join-Path $steam 'steamapps\libraryfolders.vdf'
    if (Test-Path $vdf) {
        foreach ($m in [regex]::Matches((Get-Content $vdf -Raw), '"path"\s+"([^"]+)"')) {
            $libs += ($m.Groups[1].Value -replace '\\\\', '\')
        }
    }

    foreach ($lib in ($libs | Select-Object -Unique)) {
        $manifest = Join-Path $lib "steamapps\appmanifest_$AppId.acf"
        if (-not (Test-Path $manifest)) { continue }
        $installDir = 'Buckshot Roulette'
        $m = [regex]::Match((Get-Content $manifest -Raw), '"installdir"\s+"([^"]+)"')
        if ($m.Success) { $installDir = $m.Groups[1].Value }
        $base = Join-Path $lib "steamapps\common\$installDir"
        foreach ($cand in @($base, (Join-Path $base 'Buckshot Roulette_windows'))) {
            if (Test-Path -LiteralPath (Join-Path $cand $ExeName)) { return $cand }
        }
        if (Test-Path -LiteralPath $base) {
            $hit = Get-ChildItem -LiteralPath $base -Filter $ExeName -Recurse -Depth 2 -ErrorAction SilentlyContinue | Select-Object -First 1
            if ($hit) { return $hit.DirectoryName }
        }
    }
    return $null
}

# Steam often stores its path in lower case - get the real spelling here.
function Get-RealPath([string]$Path) {
    $item = Get-Item -LiteralPath $Path
    $parts = @()
    while ($item.Parent) {
        $real = Get-ChildItem -LiteralPath $item.Parent.FullName -Force -ErrorAction SilentlyContinue |
            Where-Object { $_.Name -eq $item.Name } | Select-Object -First 1
        $parts = @($(if ($real) { $real.Name } else { $item.Name })) + $parts
        $item = $item.Parent
    }
    return $item.FullName.ToUpper() + ($parts -join '\')
}

# Run as administrator, the installer must not write through a link someone put into the game
# folder: it refuses symbolic links and junctions at every path it touches.
function Assert-NoLink([string[]]$Paths) {
    foreach ($p in $Paths) {
        $isLink = $false
        try { $isLink = ([IO.File]::GetAttributes($p) -band [IO.FileAttributes]::ReparsePoint) -ne 0 } catch { }
        if ($isLink) {
            throw "$p is a link (symbolic link or junction). For safety, the installer does not touch links. Please remove it and try again."
        }
    }
}

function Write-Utf8NoBom([string]$Path, [string]$Text) {
    [IO.File]::WriteAllText($Path, $Text, (New-Object Text.UTF8Encoding $false))
}

# ------------------------------------------------------------------ find the game folder
if (-not $GamePath) { $GamePath = Find-GamePath }
if (-not $GamePath -or -not (Test-Path -LiteralPath (Join-Path $GamePath $ExeName))) {
    Write-Host ''
    Write-Host 'Game folder not found.' -ForegroundColor Yellow
    Write-Host 'Please pass the folder that contains "Buckshot Roulette.exe", for example:'
    Write-Host '  .\install.ps1 -GamePath "D:\SteamLibrary\steamapps\common\Buckshot Roulette\Buckshot Roulette_windows"'
    exit 1
}
$GamePath = Get-RealPath (Resolve-Path -LiteralPath $GamePath).Path
$modsDir  = Join-Path $GamePath 'mods'
$modDest  = Join-Path $modsDir $ModFile
$override = Join-Path $GamePath 'override.cfg'
$backup   = "$override.bak"
Write-Host "Game folder: $GamePath"

if (Get-Process -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path -like "$GamePath\*" }) {
    Write-Host 'Note: the game is running right now. The change takes effect after a restart.' -ForegroundColor Yellow
}

try {
    $logPaths = foreach ($log in $LogFiles) { foreach ($dir in $modsDir, (Split-Path -Parent $Settings)) { Join-Path $dir $log } }
    Assert-NoLink (@($GamePath, $modsDir, $modDest, $override, $backup) + $logPaths)

    # -------------------------------------------------------------- uninstall
    if ($Uninstall) {
        if (Test-Path -LiteralPath $override) {
            if ((Get-Content -LiteralPath $override -Raw) -match [regex]::Escape($Marker)) {
                Remove-Item -LiteralPath $override
                Write-Host 'Removed override.cfg.'
            } else {
                Write-Host 'override.cfg was not written by this mod - leaving it untouched.' -ForegroundColor Yellow
            }
        }
        if ((Test-Path -LiteralPath $backup) -and -not (Test-Path -LiteralPath $override)) {
            Move-Item -LiteralPath $backup -Destination $override
            Write-Host 'Restored the backed-up override.cfg.'
        }
        if (Test-Path -LiteralPath $modDest) {
            Remove-Item -LiteralPath $modDest
            Write-Host "Removed mods\$ModFile."
        }
        # The debug log (only there if it was turned on in the menu).
        foreach ($log in $LogFiles) {
            foreach ($dir in $modsDir, (Split-Path -Parent $Settings)) {
                $logPath = Join-Path $dir $log
                if (Test-Path -LiteralPath $logPath) {
                    Remove-Item -LiteralPath $logPath
                    Write-Host "Removed $logPath."
                }
            }
        }
        if ((Test-Path -LiteralPath $modsDir) -and -not (Get-ChildItem -LiteralPath $modsDir -Force)) {
            Remove-Item -LiteralPath $modsDir
        }
        if (Test-Path -LiteralPath $Settings) {
            Remove-Item -LiteralPath $Settings
            Write-Host 'Removed the mod settings.'
        }
        Write-Host ''
        Write-Host 'Done - the mod is uninstalled.' -ForegroundColor Green
        exit 0
    }

    # -------------------------------------------------------------- install
    $src = Join-Path $PSScriptRoot "mods\$ModFile"
    if (-not (Test-Path -LiteralPath $src)) { throw "Mod file missing: $src" }

    New-Item -ItemType Directory -Force -Path $modsDir | Out-Null
    Copy-Item -LiteralPath $src -Destination $modDest -Force
    Write-Host "Copied mods\$ModFile."

    if ((Test-Path -LiteralPath $override) -and -not ((Get-Content -LiteralPath $override -Raw) -match [regex]::Escape($Marker))) {
        Copy-Item -LiteralPath $override -Destination $backup -Force
        Write-Host 'Backed up the existing override.cfg as override.cfg.bak (restored on uninstall).' -ForegroundColor Yellow
    }

    # Godot needs an absolute path here - relative paths would be looked up inside the game archive.
    $modPath = $modDest -replace '\\', '/'
    $cfg = @"
$Marker
; Unofficial Buckshot Roulette mod menu (fan mod, not by the game's developer).
; Godot reads this file at startup and loads the mod as well.
; To remove it: run the setup (Remove mod) or uninstall.bat, or delete this file and mods\$ModFile.

[autoload]

BuckshotModMenu="$modPath"
"@
    Write-Utf8NoBom $override (($cfg -replace "`r`n", "`n") + "`n")
    Write-Host 'Wrote override.cfg.'
    Write-Host ''
    Write-Host 'Done! Start the game and press F1.' -ForegroundColor Green
}
catch {
    $e = $_.Exception
    while ($e.InnerException -and -not ($e -is [UnauthorizedAccessException])) { $e = $e.InnerException }
    Write-Host ''
    if ($e -is [UnauthorizedAccessException]) {
        Write-Host 'No write access to the game folder. Please run the installer as administrator.' -ForegroundColor Red
    } else {
        Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
    }
    exit 1
}
