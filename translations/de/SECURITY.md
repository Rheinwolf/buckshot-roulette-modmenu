<!-- translation: SECURITY.md f8e959e0310e7bd4 -->
# <a name="security-policy"></a>Sicherheitsrichtlinie

<!-- languages -->
[English](../../SECURITY.md) · [Eesti](../et/SECURITY.md) · [Русский](../ru/SECURITY.md) · [Español (Latinoamérica)](../es-419/SECURITY.md) · [Español (España)](../es/SECURITY.md) · [Français](../fr/SECURITY.md) · [Italiano](../it/SECURITY.md) · [日本語](../ja/SECURITY.md) · [한국어](../ko/SECURITY.md) · [Polski](../pl/SECURITY.md) · [Português](../pt/SECURITY.md) · **Deutsch** · [Türkçe](../tr/SECURITY.md) · [Українська](../uk/SECURITY.md) · [简体中文](../zh-Hans/SECURITY.md) · [繁體中文](../zh-Hant/SECURITY.md)
<!-- /languages -->

> [!NOTE]
> Diese Seite wurde mit KI-Hilfe aus dem Englischen übersetzt. Maßgeblich ist die [englische Fassung](../../SECURITY.md); weicht die Übersetzung ab, gilt das Englische. Verbesserungen sind sehr willkommen: [so hilfst du mit](../../CONTRIBUTING.md#translations).

## <a name="supported-versions"></a>Unterstützte Versionen

Nur die neueste Version bekommt Korrekturen.

| Version | Unterstützt |
|---|---|
| 1.8.x | ja |
| ältere | nein, bitte aktualisieren |

## <a name="known-problems-in-older-versions"></a>Bekannte Probleme in älteren Versionen

Jede Version seit der allerersten bleibt mit ihrem Release auf GitHub, damit die Geschichte vollständig ist.
Diese Versionen haben bekannte Sicherheitsprobleme in ihren Installern, und ihre Release-Notes tragen oben
eine Warnung. Bitte nutze immer das [neueste Release](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest).

| Problem | Versionen | Behoben in |
|---|---|---|
| Der Installer prüft nicht auf Verknüpfungen: Ein symbolischer Link, eine Junction oder ein Hardlink im Spielordner kann ihn dazu bringen, Dateien woanders zu schreiben oder zu löschen (CWE-59) | 0.9.9 bis 1.6.1 | 1.6.2 (teilweise), 1.6.6 |
| Das Debug-Log (standardmäßig aus) kann den Windows-Benutzernamen in Pfaden außerhalb von `C:\Users` zeigen (CWE-532) | 1.5.0 bis 1.6.1 | 1.6.2 |
| Die Installer prüfen Verknüpfungen nur anhand ihres Pfads: Ein zwischen Prüfung und Schreiben ausgetauschter Link, ein Hardlink oder ein Link oberhalb des Spielordners funktioniert weiterhin (CWE-59, CWE-61, CWE-367) | 1.6.2 bis 1.6.5 | 1.6.6 |
| Das Setup lädt Windows-DLLs aus dem Ordner, aus dem es gestartet wurde, sodass eine daneben abgelegte DLL ausgeführt wird (CWE-427) | 1.6.2 bis 1.6.5 | 1.6.6 |
| Pfade aus der Registry und aus Steams Dateien werden ohne Prüfung benutzt, sodass ein untergeschobener Wert Windows zum Beispiel dazu bringen könnte, sich an einer Netzwerkfreigabe anzumelden (CWE-22) | 0.9.9 bis 1.6.7 | 1.6.8 |

GitHubs Code-Scanning hat sie aufgezeigt (Meldungen #2 bis #10, #13, #14 und #17). Die Mod selbst, im Spiel,
war nie betroffen.

## <a name="what-counts-as-a-security-problem"></a>Was als Sicherheitsproblem zählt

Die Mod ist eine GDScript-Datei, die das Spiel beim Start lädt. Sie läuft mit denselben Rechten wie das
Spiel selbst. Die Installer schreiben `override.cfg` und die Mod-Datei in den Spielordner: `install.ps1`
(aus dem Zip) und die Setup-Exe (`setup/Setup.cs`), die die Mod-Datei in sich trägt. Beide nutzen
denselben Dateicode: den C#-Block in `install.ps1`, den der Build des Setups mit einbaut. Keiner von
beiden lädt etwas herunter.

Die Setup-Exe ist nicht code-signiert. Jedes Release nennt die SHA256-Prüfsumme der Exe und des Zips,
sodass du prüfen kannst, dass dein Download der ist, der aus diesem Repository gebaut wurde.

Installer laufen oft als Administrator, und Steam-Bibliotheken sind oft für jeden Benutzer am PC
beschreibbar. Deshalb darf niemand, der in den Spielordner schreiben kann, die Installer auf andere
Dateien umlenken können:

- Der Spielordner, `mods` und der Einstellungsordner werden einmal geöffnet und offen gehalten, solange
  der Installer arbeitet, sodass sie in der Zwischenzeit nicht umbenannt oder gegen einen Link getauscht
  werden können. Jede Datei wird relativ zu ihnen geöffnet, sodass kein Pfad zweimal aufgelöst wird.
- Verknüpfungen werden abgelehnt: symbolische Links, Junctions und Hardlinks, geprüft an der geöffneten
  Datei selbst.
- Nichts wird in eine bestehende Datei geschrieben. Neuer Inhalt kommt in eine neue Datei, die dann den
  Namen übernimmt, sodass selbst eine im letzten Moment untergeschobene Datei ersetzt und nie
  durchgeschrieben wird.
- `override.cfg` bekommt den echten Pfad des Spielordners, ohne Verknüpfung darin.
- Ist ein Ordner auf dem Weg zu den Einstellungen der Mod eine Verknüpfung, lässt der Deinstaller die
  Einstellungen in Ruhe.
- Pfade von außerhalb der Installer (Steams Ordner in der Registry, Steams Bibliotheksliste, der
  Ordnername des Spiels in Steams Manifest, `--path`) werden nur benutzt, wenn sie einfache absolute
  Pfade sind: keine `..`-Teile, keine Gerätepfade wie `\\?\`, und Steam-Ordner nur auf einem lokalen
  Laufwerk. So kann ein kaputter oder untergeschobener Wert die Installer nirgendwo anders hinschicken
  oder Windows dazu bringen, sich an einer Netzwerkfreigabe anzumelden.
- Das Setup lädt Windows-DLLs nur aus `System32`, nie aus dem Ordner, in den es heruntergeladen wurde.

Das Debug-Log maskiert Steam-IDs und den Windows-Benutzernamen überall dort, wo er als Ordnername in
einem Pfad steht.

Diese Schutzmaßnahmen kamen in 1.6.2 und 1.6.6 und die Pfadprüfungen in 1.6.8, jedes Mal nachdem GitHubs
Code-Scanning die Schwachstellen aufgezeigt hatte.
Jeder Angriff, den der Scan beschrieben hat, ist in einem Test nachgebaut
([`.github/tests/installer_test.ps1`](../../.github/tests/installer_test.ps1)), der bei jedem Push gegen beide
Installer läuft.

Bitte melde zum Beispiel:

- einen Installer (`install.ps1` oder die Setup-Exe), der Dateien außerhalb des Spielordners oder der
  eigenen Einstellungsdatei der Mod schreibt, löscht oder überschreibt,
- die Mod oder den Installer, wenn sie Code ausführen oder Dateien von Orten laden, wo sie das nicht
  sollten,
- alles, was persönliche Daten preisgeben könnte, etwa deinen Steam-Namen oder deine Steam-ID.

Keine Sicherheitsprobleme (dafür bitte ein normales Issue oder die Discussions nutzen):

- Fehler, Abstürze oder falsche Zahlen in der Mod,
- Wege, im Spiel selbst zu schummeln. Die Mod funktioniert nur im Einzelspieler und sperrt das
  Leaderboard und die Steam-Erfolge für einen Lauf, in dem ein Cheat oder ein Mod an war.

## <a name="how-to-report"></a>So meldest du ein Problem

Bitte **öffne kein öffentliches Issue** für Sicherheitsprobleme.

Melde es stattdessen privat über GitHub:
[**Report a vulnerability**](https://github.com/Rheinwolf/buckshot-roulette-modmenu/security/advisories/new)
(Reiter „Security“, dann „Report a vulnerability“).

Schreib bitte dazu, was du gefunden hast, wie man es nachstellt und welche Version du benutzt hast. Das ist
ein Hobbyprojekt, deshalb gibt es keine feste Antwortzeit, aber Meldungen werden so schnell wie möglich
angeschaut. Du darfst gern auf Deutsch schreiben.
