<!-- translation: ACCESSIBILITY.md 56eb904186100bcd -->
# <a name="accessibility"></a>Barrierefreiheit

<!-- languages -->
[English](../../ACCESSIBILITY.md) · [Eesti](../et/ACCESSIBILITY.md) · [Русский](../ru/ACCESSIBILITY.md) · [Español (Latinoamérica)](../es-419/ACCESSIBILITY.md) · [Español (España)](../es/ACCESSIBILITY.md) · [Français](../fr/ACCESSIBILITY.md) · [Italiano](../it/ACCESSIBILITY.md) · [日本語](../ja/ACCESSIBILITY.md) · [한국어](../ko/ACCESSIBILITY.md) · [Polski](../pl/ACCESSIBILITY.md) · [Português](../pt/ACCESSIBILITY.md) · **Deutsch** · [Türkçe](../tr/ACCESSIBILITY.md) · [Українська](../uk/ACCESSIBILITY.md) · [简体中文](../zh-Hans/ACCESSIBILITY.md) · [繁體中文](../zh-Hant/ACCESSIBILITY.md)
<!-- /languages -->

> [!NOTE]
> Diese Seite wurde mit KI-Hilfe aus dem Englischen übersetzt. Maßgeblich ist die [englische Fassung](../../ACCESSIBILITY.md); weicht die Übersetzung ab, gilt das Englische. Verbesserungen sind sehr willkommen: [so hilfst du mit](../../CONTRIBUTING.md#translations).

Diese Mod soll von möglichst vielen Spielerinnen und Spielern genutzt werden können. Diese Seite
beschreibt, was sie heute unterstützt, wo ihre bekannten Grenzen liegen und wie du eine Barriere meldest.

## <a name="what-the-mod-does"></a>Was die Mod macht

- **Text, nicht nur Farbe:** Die Merkhilfe zeigt die Zahlen als Text („3 SCHARF“, „2 LEER“), und der
  Leaderboard-Status wird ausgeschrieben („LEADERBOARD: JA / NEIN“), nicht nur als Farbe gezeigt.
- **Form, nicht nur Farbe:** In der Patronenreihe ist eine Patrone, die du nicht gesehen hast, ein hohler
  grauer Umriss, eine bekannte Patrone ein gefüllter Block mit Messingboden. Bekannte und unbekannte
  Patronen unterscheiden sich also auch in der Form.
- **Farbenblind-Einstellung:** Ist die Farbenblind-Option des Spiels an, nutzen die Patronen die
  Farbenblind-Farben des Spiels (weiß = scharf, dunkelgrau = leer).
- **Ruhige Anzeige:** Die Zahlen und die Patronenreihe bleiben das ganze Match über auf dem Bildschirm,
  auch zwischen zwei Ladungen („0 SCHARF 0 LEER“), statt aufzutauchen und wieder zu verschwinden.
- **Große Anzeige:** Die Option „Große Anzeige“ verdoppelt die Größe der Patronenanzeige.
- **Verschiebbare Anzeigen:** Im Reiter BILD der Grafikseite lassen sich die Patronenanzeige und die
  FPS-Anzeige jeweils in jede Ecke oder oben bzw. unten in die Mitte setzen, zum Beispiel dorthin, wo sie
  besser zu sehen sind oder nichts verdecken. Teilen sich beide einen Platz, sitzt die FPS-Anzeige über
  der Patronenanzeige, statt sie zu verdecken.
- **Grafikseite:** Der Retro-Filter des Spiels (seine Farbreduzierung) lässt sich für weiche
  Farbverläufe abschalten, und jede 3D-Auflösung außer *Original* zeichnet auch Texte und Menüs in
  Fensterauflösung, sodass die Pixelschrift schärfere Kanten bekommt. Jeder Wert ist allein mit der linken
  Maustaste erreichbar, weil die Werte im Kreis durchlaufen. Rechtsklick (vorheriger Wert) ist nur eine
  Abkürzung.
- **Helligkeit und Schärfen:** Im Reiter BILD der Grafikseite lässt sich die 3D-Szene heller (bis 200 %)
  oder dunkler (bis 50 %) machen, zum Beispiel wenn die dunklen Räume des Spiels schwer zu erkennen oder
  helle Szenen unangenehm sind. Schärfen macht Kanten und Texturen der 3D-Szene knackiger. Menüs und
  Texte bleiben von beidem unverändert.
- **Reiter ohne Scrollen:** Die Grafik-, Cheat- und Mod-Seiten sind in Reiter aufgeteilt (zum Beispiel
  QUALITÄT, DETAILS, BILD), sodass jede Einstellung ohne Scrollen auf den Bildschirm passt. Reiter
  wechselst du mit einem Linksklick, und ein Stern (\*) neben einem Reiternamen zeigt, dass dort eine
  Einstellung geändert wurde, als Zeichen und nicht nur als Farbe.
- **Ein Spiel, das zu dir passt:** Ist das Spiel zu schwer, zu schnell oder zu stressig, können die
  Cheats und Mods es sanfter machen: *Patronen-Reihenfolge* nimmt das Zählen und Merken ab,
  *Unverwundbar*, *Leben auffüllen* oder mehr Leben (Mod-Seite) nehmen den Druck. Sie kosten nur den
  Leaderboard-Eintrag und die Steam-Erfolge dieses Laufs. Umgekehrt macht *Dealer weiß alles* das Spiel
  schwerer.
- **Weniger Hitze und Lüfterlärm:** Das FPS-Limit begrenzt die Bildrate, was den PC leiser machen kann.
- **Sicherer Rückweg aus der Grafik-Beta:** Das Beta-Render-Limit warnt direkt auf der Seite, dass MSAA
  und TAA vorher aus sein sollten. Endet das Spiel trotzdem nicht sauber, während die Beta an ist, geht der
  nächste Start auf die 2x der Engine zurück, sodass Spiel und Menü erreichbar bleiben.
- **16 Sprachen:** Die Mod folgt automatisch der Spracheinstellung des Spiels.
- **Einstellungen werden gespeichert**, auch über Spielsitzungen hinweg, sodass du alles nur einmal
  einrichtest.
- **Keine versehentlichen Eingaben:** Solange das Menü offen ist, bekommt das Spiel keine Eingaben. Die
  einzige zeitgebundene Aktion ist der Bestätigungsklick für den ersten Cheat oder Mod in einem sauberen
  Lauf (ein zweiter Klick innerhalb von 4 Sekunden), der davor schützt, einen davon aus Versehen
  einzuschalten.

## <a name="the-setup"></a>Das Setup

- **Tastatur:** **Tab** wechselt zwischen den Knöpfen, **Enter** startet die Hauptaktion (Installieren,
  Aktualisieren, Spiel starten), und **Esc** schließt das Fenster oder bricht die Entfernen-Frage ab. Der
  ausgewählte Knopf hat einen sichtbaren Rahmen.
- **Screenreader:** Jeder Knopf meldet sich als Knopf mit seinem Namen, die Ordnerkarte liest
  „Spielordner: ...“ vor, und die Statuskarte nennt ihre Überschrift und ihren Text. Das wurde über die
  Windows-Schnittstelle für Barrierefreiheit (MSAA) geprüft, die NVDA und die Sprachausgabe nutzen, aber
  noch nicht in einer echten Sitzung mit einem Screenreader, daher ist Rückmeldung willkommen.
- **Nicht nur Farbe:** Jeder Status hat neben seiner farbigen Markierung eine Überschrift in Worten
  („Spiel gefunden. Bereit zur Installation.“, „Kein Schreibzugriff auf den Spielordner.“).
- **Skalierung:** Das Fenster folgt der Anzeigeskalierung von Windows und zeichnet sich in der eigenen
  Auflösung des Bildschirms, sodass Text scharf bleibt.
- **16 Sprachen:** Das Setup öffnet sich in der Sprache des Spiels (oder in der Windows-Sprache, wenn das
  Spiel noch nicht gestartet wurde). Der Sprachknopf oben rechts wechselt sie mit der Maus oder der
  Tastatur (mit Tab hinspringen, dann Enter und die Pfeiltasten). Lange Texte werden umbrochen, und das
  Fenster wächst mit, sodass in keiner Sprache etwas abgeschnitten wird.
- Wenn das Setup bei dir nicht funktioniert, macht `install.bat` aus dem Zip dasselbe in einem
  Konsolenfenster.

## <a name="supported-environment"></a>Unterstützte Umgebung

- Buckshot Roulette V2.2.0, Steam-Version, unter Windows.
- Maus und Tastatur.

## <a name="known-limitations"></a>Bekannte Einschränkungen

- **Für das Menü wird eine Maus gebraucht.** F1 öffnet und schließt das Menü, aber die Optionen lassen
  sich nur per Mausklick ändern. Eine Tastatur- oder Controller-Steuerung innerhalb des Menüs gibt es
  noch nicht.
- **F1 lässt sich nicht** auf eine andere Taste legen.
- **Kleine Pixelschrift.** Die Mod nutzt die Pixelschrift des Spiels, ausgelegt für dessen Auflösung
  von 960×540. Das Menü selbst lässt sich nicht vergrößern, nur die Patronenanzeige (mit „Große
  Anzeige“). Eine höhere 3D-Auflösung auf der Grafikseite macht die Schrift schärfer, aber nicht größer.
- **Farben in der Patronenreihe.** Bekannte Patronen (mit *Patronen-Reihenfolge* alle, sonst die, die du
  mit dem Wegwerfhandy oder der Lupe gesehen hast) erscheinen als rote (scharf) und blaue (leer) Blöcke,
  mit einer gelben Markierung unter der Patrone im Lauf. Für die Reihe gibt es noch keine
  Textalternative; die Zahlen darüber sind eine.
- **Keine Screenreader-Unterstützung.** Das Spiel selbst gibt seine Oberfläche nicht an Screenreader
  weiter, und die Mod kann das auch nicht.

## <a name="report-a-barrier"></a>Eine Barriere melden

Wenn dir etwas in der Mod schwerfällt oder gar nicht nutzbar ist, öffne bitte ein Issue mit dem Formular
[**Accessibility barrier**](https://github.com/Rheinwolf/buckshot-roulette-modmenu/issues/new?template=accessibility.yml)
oder starte einen Beitrag in den
[Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions). Beschreib bitte, was
du tun wolltest, was dir im Weg war und, wenn du magst, was dir helfen würde. Du darfst gern auf Deutsch
schreiben.
