# Builds the graphical installer: setup\bin\buckshot-roulette-modmenu-vX.Y.Z-setup.exe
# Needs nothing but Windows: the C# compiler of the .NET Framework 4, which every Windows 10 and 11 has.
# The mod script goes into the exe as it is; the version comes from its VERSION constant.
# Sources: Setup.cs (the window), Strings.cs (its texts in the 16 game languages) and the file
# operations, which are the C# block in ..\install.ps1 (both installers run the same code).
#   powershell -ExecutionPolicy Bypass -File setup\build.ps1
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$here = $PSScriptRoot
$root = Split-Path -Parent $here
$bin = Join-Path $here 'bin'
New-Item -ItemType Directory -Force -Path $bin | Out-Null
$mod = Join-Path $root 'mods\buckshot_modmenu.gd'
$m = [regex]::Match([IO.File]::ReadAllText($mod), 'const VERSION := "([^"]+)"')
if (-not $m.Success) { throw "No VERSION in $mod" }
$version = $m.Groups[1].Value

# File properties of the exe
$info = @"
using System.Reflection;
[assembly: AssemblyTitle("Buckshot Roulette Mod Menu Setup")]
[assembly: AssemblyDescription("Installs the unofficial Buckshot Roulette mod menu (fan mod, not by the game's developer)")]
[assembly: AssemblyCompany("Rheinwolf")]
[assembly: AssemblyProduct("Buckshot Roulette Mod Menu")]
[assembly: AssemblyCopyright("MIT License, github.com/Rheinwolf/buckshot-roulette-modmenu")]
[assembly: AssemblyVersion("$version.0")]
[assembly: AssemblyFileVersion("$version.0")]
[assembly: AssemblyInformationalVersion("$version")]
"@
$infoFile = Join-Path $bin 'AssemblyInfo.cs'
[IO.File]::WriteAllText($infoFile, $info)

# Icon: a blank (blue) and a live (red) shell, like the mod's shell display. An .ico file with one
# PNG per size (Windows Vista and newer read those).
function New-ShellIcon([int]$s) {
	$b = New-Object Drawing.Bitmap $s, $s, ([Drawing.Imaging.PixelFormat]::Format32bppArgb)
	$g = [Drawing.Graphics]::FromImage($b)
	$g.SmoothingMode = 'AntiAlias'
	$g.PixelOffsetMode = 'HighQuality'
	$g.Clear([Drawing.Color]::Transparent)
	$shells = @(@(0.10, [Drawing.Color]::FromArgb(74, 128, 255)), @(0.54, [Drawing.Color]::FromArgb(255, 71, 74)))
	foreach ($sh in $shells) {
		$x = $sh[0] * $s; $w = 0.36 * $s
		$top = 0.06 * $s; $mid = 0.64 * $s; $bottom = 0.94 * $s
		$r = [Math]::Max(1.0, 0.10 * $s)
		$body = New-Object Drawing.Drawing2D.GraphicsPath
		$body.AddArc($x, $top, 2 * $r, 2 * $r, 180, 90)
		$body.AddArc($x + $w - 2 * $r, $top, 2 * $r, 2 * $r, 270, 90)
		$body.AddLine($x + $w, $mid, $x, $mid)
		$body.CloseFigure()
		$dark = [Drawing.Color]::FromArgb([int]($sh[1].R * 0.6), [int]($sh[1].G * 0.6), [int]($sh[1].B * 0.6))
		$rect = New-Object Drawing.RectangleF $x, $top, $w, ($mid - $top)
		$brush = New-Object Drawing.Drawing2D.LinearGradientBrush $rect, $sh[1], $dark, ([Drawing.Drawing2D.LinearGradientMode]::Horizontal)
		$g.FillPath($brush, $body)
		$brassRect = New-Object Drawing.RectangleF ($x - 0.02 * $s), $mid, ($w + 0.04 * $s), ($bottom - $mid)
		$brass = New-Object Drawing.Drawing2D.LinearGradientBrush $brassRect, ([Drawing.Color]::FromArgb(240, 200, 110)), ([Drawing.Color]::FromArgb(150, 110, 40)), ([Drawing.Drawing2D.LinearGradientMode]::Horizontal)
		$g.FillRectangle($brass, $brassRect)
		if ($s -ge 32) {
			$rim = New-Object Drawing.SolidBrush ([Drawing.Color]::FromArgb(120, 90, 30))
			$g.FillRectangle($rim, $brassRect.X, $bottom - 0.07 * $s, $brassRect.Width, 0.03 * $s)
		}
	}
	$g.Dispose()
	$ms = New-Object IO.MemoryStream
	$b.Save($ms, [Drawing.Imaging.ImageFormat]::Png)
	$b.Dispose()
	, $ms.ToArray()
}
$sizes = 16, 24, 32, 48, 64, 128, 256
$pngs = @($sizes | ForEach-Object { , (New-ShellIcon $_) })
$ico = New-Object IO.MemoryStream
$w = New-Object IO.BinaryWriter $ico
$w.Write([uint16]0); $w.Write([uint16]1); $w.Write([uint16]$sizes.Count)
$offset = 6 + 16 * $sizes.Count
for ($i = 0; $i -lt $sizes.Count; $i++) {
	$px = if ($sizes[$i] -ge 256) { 0 } else { $sizes[$i] }
	$w.Write([byte]$px); $w.Write([byte]$px); $w.Write([byte]0); $w.Write([byte]0)
	$w.Write([uint16]1); $w.Write([uint16]32)
	$w.Write([uint32]$pngs[$i].Length); $w.Write([uint32]$offset)
	$offset += $pngs[$i].Length
}
foreach ($p in $pngs) { $w.Write($p) }
$w.Flush()
$icoFile = Join-Path $bin 'setup.ico'
[IO.File]::WriteAllBytes($icoFile, $ico.ToArray())

# The file operations: the C# block in install.ps1, so both installers run the same code
$ps1 = [IO.File]::ReadAllText((Join-Path $root 'install.ps1'))
$block = [regex]::Match($ps1, "(?s)\`$ModFilesCode = @'\r?\n(.*?)\r?\n'@")
if (-not $block.Success) { throw 'No $ModFilesCode block in install.ps1' }
$modFilesCs = Join-Path $bin 'ModFiles.cs'
[IO.File]::WriteAllText($modFilesCs, $block.Groups[1].Value, (New-Object Text.UTF8Encoding $false))

# Compile
$csc = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
if (-not (Test-Path $csc)) { $csc = Join-Path $env:WINDIR 'Microsoft.NET\Framework\v4.0.30319\csc.exe' }
$out = Join-Path $bin "buckshot-roulette-modmenu-v$version-setup.exe"
# Strings.cs holds the texts in 16 languages: read the sources as UTF-8.
& $csc /nologo /target:winexe /optimize+ /platform:anycpu /codepage:65001 "/out:$out" "/win32icon:$icoFile" `
	"/resource:$mod,buckshot_modmenu.gd" /reference:System.Windows.Forms.dll /reference:System.Drawing.dll `
	(Join-Path $here 'Setup.cs') (Join-Path $here 'Strings.cs') $modFilesCs $infoFile
if ($LASTEXITCODE -ne 0) { throw "csc failed ($LASTEXITCODE)" }
$hash = (Get-FileHash $out -Algorithm SHA256).Hash
"{0}: {1:n0} KB, SHA256 {2}" -f (Split-Path $out -Leaf), ((Get-Item $out).Length / 1KB), $hash
