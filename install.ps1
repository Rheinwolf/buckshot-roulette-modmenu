<#
.SYNOPSIS
    Installiert (oder entfernt) das inoffizielle Buckshot-Roulette-Mod-Menue.

.DESCRIPTION
    Kopiert mods\buckshot_modmenu.gd in den Spielordner und legt dort eine override.cfg an,
    die Godot beim Spielstart liest und die Mod zusaetzlich laedt. Spieldateien werden
    weder veraendert noch kopiert.

.PARAMETER GamePath
    Ordner, in dem "Buckshot Roulette.exe" liegt. Ohne Angabe wird die Steam-Installation
    automatisch gesucht (Registry + alle Steam-Bibliotheken).

.PARAMETER Uninstall
    Entfernt die Mod wieder (override.cfg, Mod-Datei, Einstellungen) und stellt eine
    vorher gesicherte override.cfg wieder her.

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

function Find-GamePath {
    $steam = $null
    foreach ($key in 'HKCU:\Software\Valve\Steam', 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam', 'HKLM:\SOFTWARE\Valve\Steam') {
        $p = Get-ItemProperty -Path $key -ErrorAction SilentlyContinue
        if ($p -and $p.SteamPath)   { $steam = $p.SteamPath; break }
        if ($p -and $p.InstallPath) { $steam = $p.InstallPath; break }
    }
    if (-not $steam) { return $null }
    $steam = $steam -replace '/', '\'

    # Alle Steam-Bibliotheken einsammeln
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

# Steam speichert seinen Pfad oft kleingeschrieben - hier die echte Schreibweise holen.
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

function Write-Utf8NoBom([string]$Path, [string]$Text) {
    [IO.File]::WriteAllText($Path, $Text, (New-Object Text.UTF8Encoding $false))
}

# ------------------------------------------------------------------ Spielordner finden
if (-not $GamePath) { $GamePath = Find-GamePath }
if (-not $GamePath -or -not (Test-Path -LiteralPath (Join-Path $GamePath $ExeName))) {
    Write-Host ''
    Write-Host 'Spielordner nicht gefunden.' -ForegroundColor Yellow
    Write-Host 'Bitte den Ordner angeben, in dem "Buckshot Roulette.exe" liegt, z. B.:'
    Write-Host '  .\install.ps1 -GamePath "D:\SteamLibrary\steamapps\common\Buckshot Roulette\Buckshot Roulette_windows"'
    exit 1
}
$GamePath = Get-RealPath (Resolve-Path -LiteralPath $GamePath).Path
$modsDir  = Join-Path $GamePath 'mods'
$modDest  = Join-Path $modsDir $ModFile
$override = Join-Path $GamePath 'override.cfg'
$backup   = "$override.bak"
Write-Host "Spielordner: $GamePath"

if (Get-Process -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path -like "$GamePath\*" }) {
    Write-Host 'Hinweis: Das Spiel laeuft gerade. Die Aenderung wirkt erst nach einem Neustart.' -ForegroundColor Yellow
}

try {
    # -------------------------------------------------------------- Deinstallieren
    if ($Uninstall) {
        if (Test-Path -LiteralPath $override) {
            if ((Get-Content -LiteralPath $override -Raw) -match [regex]::Escape($Marker)) {
                Remove-Item -LiteralPath $override
                Write-Host 'override.cfg entfernt.'
            } else {
                Write-Host 'override.cfg stammt nicht von dieser Mod - bleibt unangetastet.' -ForegroundColor Yellow
            }
        }
        if ((Test-Path -LiteralPath $backup) -and -not (Test-Path -LiteralPath $override)) {
            Move-Item -LiteralPath $backup -Destination $override
            Write-Host 'Gesicherte override.cfg wiederhergestellt.'
        }
        if (Test-Path -LiteralPath $modDest) {
            Remove-Item -LiteralPath $modDest
            Write-Host "mods\$ModFile entfernt."
        }
        if ((Test-Path -LiteralPath $modsDir) -and -not (Get-ChildItem -LiteralPath $modsDir -Force)) {
            Remove-Item -LiteralPath $modsDir
        }
        if (Test-Path -LiteralPath $Settings) {
            Remove-Item -LiteralPath $Settings
            Write-Host 'Mod-Einstellungen entfernt.'
        }
        Write-Host ''
        Write-Host 'Fertig - die Mod ist deinstalliert.' -ForegroundColor Green
        exit 0
    }

    # -------------------------------------------------------------- Installieren
    $src = Join-Path $PSScriptRoot "mods\$ModFile"
    if (-not (Test-Path -LiteralPath $src)) { throw "Mod-Datei fehlt: $src" }

    New-Item -ItemType Directory -Force -Path $modsDir | Out-Null
    Copy-Item -LiteralPath $src -Destination $modDest -Force
    Write-Host "mods\$ModFile kopiert."

    if ((Test-Path -LiteralPath $override) -and -not ((Get-Content -LiteralPath $override -Raw) -match [regex]::Escape($Marker))) {
        Copy-Item -LiteralPath $override -Destination $backup -Force
        Write-Host 'Vorhandene override.cfg gesichert als override.cfg.bak (wird beim Deinstallieren wiederhergestellt).' -ForegroundColor Yellow
    }

    # Godot braucht hier einen absoluten Pfad - relative Pfade wuerden im Spielarchiv gesucht.
    $modPath = $modDest -replace '\\', '/'
    $cfg = @"
$Marker
; Inoffizielles Buckshot-Roulette-Mod-Menue (Fan-Mod, nicht vom Entwickler des Spiels).
; Godot liest diese Datei beim Spielstart und laedt die Mod zusaetzlich.
; Deinstallieren: uninstall.bat ausfuehren oder diese Datei und mods\$ModFile loeschen.

[autoload]

BuckshotModMenu="$modPath"
"@
    Write-Utf8NoBom $override (($cfg -replace "`r`n", "`n") + "`n")
    Write-Host 'override.cfg geschrieben.'
    Write-Host ''
    Write-Host 'Fertig! Spiel starten und F1 druecken.' -ForegroundColor Green
}
catch {
    $e = $_.Exception
    while ($e.InnerException -and -not ($e -is [UnauthorizedAccessException])) { $e = $e.InnerException }
    Write-Host ''
    if ($e -is [UnauthorizedAccessException]) {
        Write-Host 'Keine Schreibrechte im Spielordner. Bitte die Datei als Administrator ausfuehren.' -ForegroundColor Red
    } else {
        Write-Host "Fehler: $($_.Exception.Message)" -ForegroundColor Red
    }
    exit 1
}
