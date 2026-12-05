# Checks the texts of the setup window, as they are compiled into the exe (setup/Strings.cs): the 16
# languages of the game in its order, each with every English text, no extra and no empty ones, and the
# same placeholders ({0}, {1}) as English. Run by .github/check.ps1 after the build:
#   powershell -File .github\tests\setup_texts.ps1 -Exe setup\bin\buckshot-roulette-modmenu-vX.Y.Z-setup.exe
param([Parameter(Mandatory)][string]$Exe)
$ErrorActionPreference = 'Stop'
$gameLangs = 'EN', 'EE', 'RU', 'ES LATAM', 'ES', 'FR', 'IT', 'JA', 'KO', 'PL', 'PT', 'DE', 'TR', 'UA', 'ZHS', 'ZHT'

$asm = [Reflection.Assembly]::LoadFrom((Resolve-Path -LiteralPath $Exe).Path)
$type = $asm.GetType('BuckshotModMenuSetup.L', $true)
$flags = [Reflection.BindingFlags]'Public,NonPublic,Static'
$codes = @($type.GetField('Codes', $flags).GetValue($null))
$names = @($type.GetField('Names', $flags).GetValue($null))
$short = @($type.GetField('Short', $flags).GetValue($null))
$table = $type.GetField('T', $flags).GetValue($null)

function Get-Placeholder([string]$s) { (@([regex]::Matches($s, '\{\d+\}') | ForEach-Object { $_.Value } | Sort-Object) -join '') }

$problems = New-Object System.Collections.Generic.List[string]
if (($codes -join '|') -ne ($gameLangs -join '|')) { $problems.Add("the language list is not the game's: $($codes -join ', ')") }
if ($names.Count -ne $codes.Count -or $short.Count -ne $codes.Count) { $problems.Add("Names ($($names.Count)) and Short ($($short.Count)) don't match the $($codes.Count) languages") }
$en = $table['EN']
foreach ($l in $gameLangs) {
	if (-not $table.ContainsKey($l)) { $problems.Add("language $l is missing"); continue }
	$t = $table[$l]
	foreach ($k in $en.Keys) {
		if (-not $t.ContainsKey($k)) { $problems.Add("${l}: text $k is missing") }
		elseif ((Get-Placeholder $t[$k]) -ne (Get-Placeholder $en[$k])) { $problems.Add("${l}: $k has the placeholders '$(Get-Placeholder $t[$k])', English '$(Get-Placeholder $en[$k])'") }
	}
	foreach ($k in $t.Keys) {
		if (-not $en.ContainsKey($k)) { $problems.Add("${l}: text $k is not in English") }
		elseif (-not $t[$k].Trim()) { $problems.Add("${l}: text $k is empty") }
	}
}
foreach ($l in $table.Keys) { if ($l -notin $gameLangs) { $problems.Add("language $l is not one of the game's") } }
$problems
"$($gameLangs.Count) languages with $($en.Count) texts each, $($problems.Count) problems"
if ($problems.Count -or -not $en.Count) { exit 1 }
