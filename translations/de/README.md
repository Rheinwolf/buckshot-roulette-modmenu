<!-- translation: README.md ffa1faeddd32051d -->
# <a name="buckshot-roulette--mod-menu"></a>Buckshot Roulette – Mod-Menü

<!-- languages -->
[English](../../README.md) · [Eesti](../et/README.md) · [Русский](../ru/README.md) · [Español (Latinoamérica)](../es-419/README.md) · [Español (España)](../es/README.md) · [Français](../fr/README.md) · [Italiano](../it/README.md) · [日本語](../ja/README.md) · [한국어](../ko/README.md) · [Polski](../pl/README.md) · [Português](../pt/README.md) · **Deutsch** · [Türkçe](../tr/README.md) · [Українська](../uk/README.md) · [简体中文](../zh-Hans/README.md) · [繁體中文](../zh-Hant/README.md)
<!-- /languages -->

> [!NOTE]
> Diese Seite wurde mit KI-Hilfe aus dem Englischen übersetzt. Maßgeblich ist die [englische Fassung](../../README.md); weicht die Übersetzung ab, gilt das Englische. Verbesserungen sind sehr willkommen: [so hilfst du mit](../../CONTRIBUTING.md#translations).

> [!IMPORTANT]
> **Inoffizielle Fan-Mod von [Rheinwolf](https://github.com/Rheinwolf).** Ich bin **nicht** der Entwickler von Buckshot Roulette, nur ein Hobby-Modder.
> Buckshot Roulette ist ein Spiel von **Mike Klubnika** (Publisher: **CRITICAL REFLEX**). Dieses Projekt ist
> nicht mit ihnen verbunden und wird nicht von ihnen unterstützt.
>
> **Dieses Repository enthält keine Spieldaten:** keine Spieldateien, keine extrahierten Skripte, keine
> Modelle, Texturen oder Sounds. Es besteht nur aus dem Mod-Skript und seinen Installern (plus Screenshots
> des Spiels in `docs/`). Du brauchst deine eigene, legal gekaufte Kopie des Spiels.

Ein kleines Mod-Menü für Buckshot Roulette (Steam-Version). Drück **F1**, um es zu öffnen. Im Hauptmenü
des Spiels zeigt die Zeile mit der Spielversion unten links, dass die Mod geladen ist, zum Beispiel
`V2.2.0 (STEAM) - VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)`. Wenn du das Menü zum ersten Mal öffnest, läuft
ein kurzes Intro:

![Intro](../../docs/intro.png)

![Mod-Menü](../../docs/menu.png)

## <a name="what-the-engine-can-do"></a>Was die Engine kann

Die eigene Engine des Spiels, mit den Grafikeinstellungen der Mod ganz nach oben gedreht und in
**15360×8640 (16K)** gerendert. Keine einzige neue Textur und kein neues Modell: nur das, was das
installierte Spiel mitbringt.

[![Der Tisch des Dealers, gerendert in 15360x8640 und auf 3840x2160 verkleinert](../../docs/render-table-4k.jpg)](../../docs/render-table-4k.jpg)

![Links: das eigene 960x540-Bild des Spiels. Rechts: dieselbe Ansicht, gerendert in 15360x8640](../../docs/render-compare.jpg)

![Das Gesicht des Dealers: 192x108 Pixel im Original, 3072x1728 Pixel mit der Mod](../../docs/render-zoom.jpg)

<details>
<summary>Mehr Renderbilder</summary>

![Der Blick des Spielers auf den Tisch](../../docs/render-player-view.jpg)

![Der Blick des Spielers: Original und Mod nebeneinander](../../docs/render-compare-player-view.jpg)

![Der Dealer aus der Nähe](../../docs/render-dealer.jpg)

![Die Toilette](../../docs/render-restroom.jpg)

![Der Defibrillator und der Ghettoblaster](../../docs/render-defibrillator.jpg)

![Der Club](../../docs/render-club.jpg)

![Ein Gast des Clubs](../../docs/render-smoker.jpg)
</details>

*So entstanden die Bilder:* Jedes Bild ist ein einzelnes Frame in 15360×8640, gerendert auf einer GeForce
RTX 3050 (6 GB) mit etwa 1 Bild pro Sekunde und danach auf 4K oder 1080p verkleinert. Einstellungen:
anisotrope Filterung 16x, Schatten-Auflösung 16384, Schattenfilter Ultra, FXAA, Debanding, Retro-Filter
aus. Die Kamera steht an den eigenen Kamerapositionen des Spiels. Für diese Bilder lief die Szene ohne die
Skripte des Spiels, deshalb liegt nichts auf dem Tisch und die Klickmarken `[ ]` sind immer sichtbar. Die
„Original“-Seite ist das eigene 960×540-Bild des Spiels mit seinem Retro-Filter, ohne Glättung vergrößert.
Im Spiel entspricht diese Größe 3D-Auflösung 4320p mit 200 % Supersampling und Render-Limit 8x auf einem
1080p- oder 1440p-Bildschirm (siehe [Beta-Render-Limit](#beta-render-limit)).

## <a name="features"></a>Funktionen

| Option | Standard | Was sie macht | Leaderboard und Erfolge |
|---|---|---|---|
| **Merkhilfe** | **an** | Zeigt, wie viele scharfe und leere Patronen noch übrig sind. Das Spiel sagt diese Zahlen selbst an, wenn es die Schrotflinte lädt; du müsstest nur mitzählen. Unter den Zahlen ein grauer Umriss pro Patrone. Eine Patrone, die du mit dem **Wegwerfhandy** oder der **Lupe** gesehen hast, bekommt ihre Farbe und wandert mit, wenn Patronen abgefeuert werden. | bleiben offen |
| **Große Anzeige** | aus | Verdoppelt die Größe der Patronenanzeige. | keine Auswirkung |
| **Debug-Log** | aus | Schreibt, was die Mod macht, FPS, Ruckler und Fehler in `mods\buckshot_modmenu.log` im Spielordner, Zeile für Zeile, während es passiert. Höchstens 128 MB, über Sitzungen hinweg aufbewahrt, damit sich Probleme später aufspüren lassen. Siehe [Debug-Log](#debug-log). | keine Auswirkung |
| **Cheats** | aus | Öffnet die Cheat-Seite mit vier Reitern: die Patronen-Reihenfolge, unverwundbar, deine Leben auffüllen, den Dealer auf 1 Leben, das gezogene Item wählen, deine Items pro Ladung, die Patrone im Lauf umdrehen, doppelter Schaden und endlose Handschellen. Siehe [Cheats](#cheats). | gesperrt |
| **Mods** | original | Öffnet die Mod-Seite mit drei Reitern: *Dealer weiß alles* (ein Hardcore-Spiel), Leben, Patronen und Items pro Ladung, der Item-Pool und ein eigenes Item, das die Patrone im Lauf nach hinten schickt, mit F2 oder als echtes Item aus dem Koffer. Siehe [Mods](#mods). | gesperrt |
| **Grafik** | original | Öffnet die Grafikseite mit drei Reitern: 3D-Auflösung bis 8K, Supersampling, ein Beta-Render-Limit bis 16x, MSAA, FXAA, TAA, Texturfilter, Schattenqualität, Bloom, der Retro-Filter, Helligkeit, Schärfen, Debanding, VSync, ein FPS-Limit und wo die FPS-Anzeige und die Patronenanzeige sitzen. Siehe [Grafik](#graphics). | keine Auswirkung |

Während du spielst, zeigt die **Patronenanzeige** (oben links, außer du verschiebst sie auf der
Grafikseite) immer, ob der aktuelle Lauf noch fürs Leaderboard zählen würde. Die Zahlen und die
Patronenreihe bleiben das ganze Match über auf dem Bildschirm, auch zwischen zwei Ladungen („0 SCHARF
0 LEER“), sodass die Anzeige nicht auftaucht und verschwindet:

![Patronenanzeige](../../docs/hud.png)

*Links: nur die Merkhilfe. Das Wegwerfhandy hat gezeigt, dass Patrone 3 scharf ist, der Rest ist unbekannt
(grau). Mitte: Patronen-Reihenfolge und Dealer weiß alles zusammen, ein Duell auf Augenhöhe (DUELL).
Rechts: Dealer weiß alles allein, ein Hardcore-Spiel (HARDCORE), plus weitere Mods (MODS): das eigene Item
*Patrone nach hinten*, in dieser Ladung noch zweimal nutzbar.*

## Cheats

Die Zeile **Cheats** öffnet eine Seite mit vier Reitern: **WISSEN**, **LEBEN**, **ITEMS** und
**SCHROTFLINTE**. Alles ist standardmäßig aus. Ein Stern (\*) neben einem Reiternamen bedeutet, dass auf
diesem Reiter etwas an ist. **Klick** auf eine Einstellung, um zum nächsten Wert zu wechseln, und
**Rechtsklick**, um zurückzugehen. **[ ZURÜCKSETZEN ]** schaltet alle Cheats aus.

Jeder Cheat kostet den Lauf, in dem er benutzt wurde: **kein Leaderboard, keine Steam-Erfolge**, siehe
[Fairness und Leaderboard](#fairness-and-leaderboard).

![Cheat-Seite, Reiter WISSEN](../../docs/cheats.png)

<details>
<summary>Die Reiter LEBEN, ITEMS und SCHROTFLINTE</summary>

![Cheat-Seite, Reiter LEBEN](../../docs/cheats-lives.png)

![Cheat-Seite, Reiter ITEMS](../../docs/cheats-items.png)

![Cheat-Seite, Reiter SCHROTFLINTE](../../docs/cheats-shotgun.png)
</details>

*Beispielwerte.*

| Reiter | Cheat | Werte | Was er macht |
|---|---|---|---|
| WISSEN | **Patronen-Reihenfolge** | **Aus**, An | Färbt jede Patrone in der Patronenanzeige ein, sodass du die genaue Reihenfolge die ganze Zeit siehst. Die Patrone im Lauf ist gelb markiert. Du ziehst die Lupe und das Wegwerfhandy nicht mehr, sie wären für dich nutzlos: Deine anderen Items kommen stattdessen öfter. Der Dealer bekommt sie weiterhin. (Hieß bis v1.5.1 *Cheat-Modus*.) |
| LEBEN | **Unverwundbar** | **Aus**, An | Schüsse und abgelaufene Medizin kosten dich keine Leben. |
| LEBEN | **Leben auffüllen** | [ NUTZEN ] | Deine Leben wieder voll. Nur in deinem Zug. |
| LEBEN | **Dealer auf 1 Leben** | [ NUTZEN ] | Der Dealer fällt auf 1 Leben. Nur in deinem Zug. |
| ITEMS | **Item wählen** | **Zufällig**, eins der 9 Items, *Patrone nach hinten* | Jedes Item, das du aus dem Koffer ziehst, ist dieses. Es muss im Item-Pool des aktuellen Spiels sein (siehe [Mods](#mods)); sonst steht in der Zeile „NICHT IM POOL“ und du ziehst zufällig. *Patrone nach hinten* geht nur, solange es aus dem Koffer kommt. |
| ITEMS | **Deine Items pro Ladung** | **Original**, 1 bis 8 | Wie viele Items du pro Ladung ziehst. Der Dealer behält seine Anzahl. |
| SCHROTFLINTE | **Patrone im Lauf umdrehen** | [ NUTZEN ] | Scharf wird leer, leer wird scharf. Nur in deinem Zug. |
| SCHROTFLINTE | **Doppelter Schaden** | **Aus**, An | Deine Schüsse auf den Dealer nehmen doppelt so viele Leben. |
| SCHROTFLINTE | **Endlose Handschellen** | **Aus**, An | Ein gefesselter Dealer bleibt bis zur nächsten Ladung gefesselt. |

Knöpfe mit **[ NUTZEN ]** wirken einmal und brauchen deinen Zug: Bist du nicht am Zug oder gibt es nichts zu
tun (zum Beispiel sind deine Leben schon voll), sagt der Knopf das stattdessen.

## Mods

Die Zeile **Mods** öffnet eine Seite mit drei Reitern: **REGELN**, **ITEM-POOL** und **EIGENE ITEMS**. Mods
ändern die Regeln eines Spiels, statt dir zu helfen: *Dealer weiß alles* macht es sogar deutlich schwerer.
Alles beginnt mit den eigenen Regeln des Spiels, und **[ ZURÜCKSETZEN ]** holt sie zurück. Wie die Cheats
kostet ein Mod den Lauf: **kein Leaderboard, keine Steam-Erfolge**.

![Mod-Seite, Reiter REGELN](../../docs/mods.png)

<details>
<summary>Die Reiter ITEM-POOL und EIGENE ITEMS</summary>

![Mod-Seite, Reiter ITEM-POOL](../../docs/mods-pool.png)

![Mod-Seite, Reiter EIGENE ITEMS](../../docs/mods-custom.png)
</details>

*Beispielwerte. Mit eingeschalteter Patronen-Reihenfolge zeigen die Lupe und das Wegwerfhandy NUR DEALER.*

| Reiter | Mod | Werte | Was er macht |
|---|---|---|---|
| REGELN | **Dealer weiß alles** | **Aus**, An | Der Dealer kennt jede Patrone, die ganze Zeit. Allein ist das ein Hardcore-Spiel: Die Patronenanzeige zeigt HARDCORE. Zusammen mit dem Cheat *Patronen-Reihenfolge* wissen beide Seiten alles: ein Duell auf Augenhöhe, angezeigt als DUELL. Der Dealer zieht die Lupe und das Wegwerfhandy nicht mehr, seine anderen Items kommen stattdessen öfter. (Hieß bis v1.5.1 *Duell-Modus*.) |
| REGELN | **Leben** | **Original**, 1 bis 6 | Die Leben beider Seiten zu Beginn einer Runde. Eine Änderung zeigt sich ab der nächsten Runde. |
| REGELN | **Patronen pro Ladung** | **Original**, 2 bis 8 | Wie viele Patronen pro Ladung in die Schrotflinte kommen. Scharf und leer behalten ungefähr die Mischung des Spiels. |
| REGELN | **Items pro Ladung** | **Original**, 0 bis 8 | Wie viele Items du und der Dealer pro Ladung zieht, auch in der ersten Runde. 0 = keine Items. |
| ITEM-POOL | **Handsäge, Lupe, Bier, Zigarettenschachtel, Handschellen, abgelaufene Medizin, Wegwerfhandy, Adrenalin, Inverter** | **Original**, An, Aus | Welche Items aus dem Koffer kommen können. *An* = auch in einem Spielmodus, der das Item weglässt (das Hauptspiel hat nur die ersten fünf). *Aus* = nie. Würde der Pool für das Spiel zu klein, wird sein eigener Pool benutzt, und die Seite sagt das. |
| EIGENE ITEMS | **Patrone nach hinten** | **Aus**, 1 bis 3 | Ein eigenes Item nur für dich, bis zu so oft pro Ladung nutzbar: Die Patrone im Lauf wandert ans Ende der Schrotflinte, und die nächste rückt nach. Nutz es in deinem Zug mit **F2** oder mit **[ NUTZEN ]** in der Zeile darunter. Die Patronenanzeige zeigt, wie viele Einsätze noch übrig sind. |
| EIGENE ITEMS | **Im Koffer** | **Aus**, 1 bis 3 | *Patrone nach hinten* als echtes Item: eine gelbe Patrone, die wie die anderen Items aus dem Koffer kommt, nur für dich, höchstens so viele gleichzeitig auf deinem Tisch. Heb sie in deinem Zug auf, um sie zu nutzen. Funktioniert für sich: Die Zeile darüber kann aus bleiben. |

**Patrone nach hinten** funktioniert wie ein Item, das nicht im Koffer liegt. Was du und der Dealer über die
Patronen wusstet, wandert mit ihnen: Eine Patrone, die du mit der Lupe gesehen hast, bleibt auch hinten
bekannt, und der Dealer vergisst die Patrone im Lauf, die er kannte (mit *Dealer weiß alles* kennt er die neue
sofort). Bei nur noch einer Patrone gibt es nichts nach hinten zu schicken, und direkt nach dem Inverter,
solange du die Patrone im Lauf nicht kennst, wartet es, bis du sie kennst. F2 belegt die Mod nur, solange das
Item an ist.

**Im Koffer** (seit v1.8.0) ist dasselbe Item ein echtes: eine gelbe Schrotpatrone, die du zusammen mit deinen
anderen Items ziehst. Der Dealer bekommt sie nie und nimmt sie dir nie weg. Fahr mit der Maus darüber, um zu
lesen, was sie tut, und heb sie in deinem Zug auf: Die Patrone im Lauf wandert nach hinten, mit dem Geräusch
des Spiels, wenn eine Patrone geladen wird. Solange sie nichts bewirken kann (nur noch eine Patrone, oder
direkt nach dem Inverter, solange du die Patrone im Lauf nicht kennst), lässt dich das Spiel sie nicht
aufheben, wie jedes Item, das gerade nicht nutzbar ist, und du behältst sie für später. Der Cheat *Item
wählen* kann sie auch wählen.

![Patrone nach hinten auf deiner Seite des Tisches](../../docs/briefcase-item.jpg)

*Die gelbe Patrone auf deiner Seite des Tisches, neben einem Inverter, einem Bier und einer Lupe. Der
Retro-Filter des Spiels dämpft ihr Gelb.*

**Lupe und Wegwerfhandy** zeigen nur Patronen, deshalb sind sie für eine Seite, die jede Patrone kennt,
nutzlos. Mit *Patronen-Reihenfolge* ziehst du sie nicht mehr; mit *Dealer weiß alles* zieht der Dealer sie
nicht mehr. Ihre Zeilen im Item-Pool zeigen dann in Gelb, wer sie noch bekommt: NUR DEALER, NUR DU oder
AUS, wenn beide Seiten alles wissen. Stell eine Zeile auf **An**, um das Item für beide Seiten zu behalten.

## <a name="graphics"></a>Grafik

Die Zeile **Grafik** öffnet eine eigene Seite mit drei Reitern: **QUALITÄT**, **DETAILS** und **BILD**.
Klick auf einen Reiter, um zu ihm zu wechseln. Ein Stern (\*) neben einem Reiternamen bedeutet, dass
mindestens eine Einstellung auf diesem Reiter vom Original abweicht. **Klick** auf eine Einstellung, um zum
nächsten Wert zu wechseln, und **Rechtsklick**, um zum vorherigen zurückzugehen. Jede Einstellung beginnt
beim Original-Look des Spiels, und **[ ZURÜCKSETZEN ]** holt alles jederzeit zurück.

![Grafikseite, Reiter QUALITÄT](../../docs/graphics.png)

<details>
<summary>Die Reiter DETAILS und BILD</summary>

![Grafikseite, Reiter DETAILS](../../docs/graphics-details.png)

![Grafikseite, Reiter BILD](../../docs/graphics-screen.png)
</details>

*Beispielwerte.*

**QUALITÄT**

| Einstellung | Werte | Was sie macht |
|---|---|---|
| **3D-Auflösung** | **Original**, 720p, 1080p, 1440p, 2160p (4K), 2880p (5K), 3240p (6K), 4320p (8K), Nativ | Die Auflösung, in der die 3D-Szene gerendert wird. *Original* ist das 960×540 des Spiels. *Nativ* ist dein Bildschirm. Werte über deinem Bildschirm funktionieren auch: Die Szene wird größer gerendert und verkleinert. Sobald das nicht *Original* ist, werden auch Texte und Menüs scharf in Fensterauflösung gezeichnet. |
| **Supersampling** | **Aus**, 125 %, 150 %, 200 % | Vervielfacht die gewählte 3D-Auflösung, rendert das und verkleinert es, für die saubersten Kanten. Sehr anspruchsvoll. Funktioniert auch mit *Original*: 200 % rendert 1920×1080 und behält den Pixel-Look. |
| **Render-Limit** | **2x**, 4x (Beta), 8x (Beta), 16x (Beta) | Wie weit die 3D-Auflösung über deinen Bildschirm gehen darf, pro Seite. 2x ist das eigene Limit der Engine. 4x, 8x und 16x sind eine Beta, die darüber hinausgeht, siehe [Render-Limit: 2x oder 4x-16x?](#render-limit-2x-or-4x-16x). **Schalte vorher MSAA und TAA aus**, sonst kann das Spiel einfrieren. Wirkt nur, wenn die 3D-Auflösung nicht *Original* ist. |
| **Hochskalieren** | **Bilinear**, FSR 1.0 | Wie das 3D-Bild hochskaliert wird, wenn es kleiner als das Fenster ist (zum Beispiel 720p auf einem 1440p-Monitor). FSR 1.0 ist schärfer. Keine Wirkung bei nativer Auflösung oder darüber. |
| **MSAA** | **Aus**, 2x, 4x, 8x | Glättet die Kanten von 3D-Objekten. Kostet viel Leistung. |
| **FXAA** | **Aus**, An | Glättet Kanten als Nachbearbeitung. Kostet kaum etwas, das Bild wird etwas weicher. |
| **TAA** | **Aus**, An | Glättet Kanten und Flimmern über mehrere Bilder. Kann in Bewegung verschmieren. |

**DETAILS**

| Einstellung | Werte | Was sie macht |
|---|---|---|
| **Texturfilter** | **Original**, Bilinear, Trilinear, Anisotrop 2x, 4x, 8x, 16x | *Original* behält die Mischung des Spiels aus pixelscharfen und weichen Texturen. Die anderen Werte legen einen Filter auf alle 3D-Texturen. Anisotrope Filterung hält Texturen auch unter flachen Winkeln scharf, zum Beispiel den Tisch. Wirkt sofort, ohne Neustart. |
| **Schatten-Auflösung** | 32, 64, 128, 256, 512, 1024, 2048, **4096**, 8192, 16384, 32768, 65536, 131072, 262144 px | Die Größe der Schattenkarte der Lichter. Höhere Werte ergeben schärfere Schattenkanten, brauchen aber mehr Grafikspeicher und kosten Bildrate. Bei 2048 werden die Kanten sichtbar zackig, darunter verblassen die meisten Schatten. Die Mod prüft die größte Textur, die deine Grafikkarte erlaubt (16384 oder 32768 bei heutigen Karten): Darüber nutzt sie dieses Limit und hängt „(MAX)“ an den Wert. Siehe [Schatten-Auflösung im Detail](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Graphics-de#shadow-resolution-in-detail). |
| **Schattenfilter** | Hart, Sehr niedrig, **Niedrig**, Mittel, Hoch, Ultra | Wie weich die Schattenkanten sind. *Hart* hat überhaupt keine Weichzeichnung. Hoch und Ultra kosten viel Bildrate. |
| **Bloom** | **Aus**, Niedrig, Hoch | Ein weiches Leuchten um helle Lichter und Flächen. Nicht Teil des Original-Looks. |

**BILD**

| Einstellung | Werte | Was sie macht |
|---|---|---|
| **Helligkeit** | 50 %, 70 %, 85 %, **100 %**, 115 %, 130 %, 150 %, 175 %, 200 % | Macht die 3D-Szene heller oder dunkler. Menüs, Texte und die Anzeige der Mod bleiben, wie sie sind. Die eigenen Überblendungen des Spiels wirken weiterhin obendrauf. |
| **Schärfen** | **Aus**, 25 %, 50 %, 75 %, 100 % | Ein Schärfefilter auf dem 3D-Bild, für knackigere Kanten und Texturen, auch nach FXAA oder TAA. Menüs und Texte werden nicht geschärft. Kostet fast keine Bildrate. |
| **Retro-Filter** | **An**, Aus | Die eigene Farbreduzierung des Spiels. Sie ist standardmäßig an, wie im Original. Schalte sie für weiche Farbverläufe aus. |
| **Debanding** | **Aus**, An | Glättet sichtbare Farbstufen in dunklen Verläufen. Am besten zusammen mit ausgeschaltetem Retro-Filter, weil der Retro-Filter absichtlich eigene Farbstufen hinzufügt. |
| **VSync** | **An**, Aus, Adaptiv, Schnell | *An* synchronisiert mit deinem Monitor, kein Tearing. *Aus* erlaubt mehr FPS, aber das Bild kann reißen. *Adaptiv* reißt nur, wenn die Bildrate unter die des Monitors fällt. *Schnell* (Mailbox) hat kein Tearing und weniger Eingabeverzögerung; nicht jeder Grafiktreiber unterstützt es. |
| **FPS-Limit** | **Aus**, 30, 60, 90, 120, 144, 165, 240 | Begrenzt die Bildrate. Weniger Hitze und Lüfterlärm, besonders mit ausgeschaltetem VSync. |
| **FPS-Anzeige** | **Aus**, Oben rechts, Unten rechts, Unten Mitte, Unten links, Oben links, Oben Mitte | Zeigt die Bildrate und die aktuelle 3D-Auflösung an der gewählten Stelle, zum Beispiel `60 FPS - 1920X1080`. |
| **Patronenanzeige** | **Oben links**, Oben Mitte, Oben rechts, Unten rechts, Unten Mitte, Unten links | Wo die Patronenanzeige (Zahlen, Patronenreihe und Leaderboard-Zeile) während eines Matches sitzt. Rechts oder in der Mitte richtet sich ihr Text nach dieser Seite aus. Nutzt die FPS-Anzeige dieselbe Stelle, sitzt sie direkt über der Patronenanzeige, statt sie zu verdecken. |

**Fett** = der Original-Look des Spiels und der Standard.

- Die Einstellungen werden gespeichert und beim nächsten Start wieder angewendet. Einstellungen aus
  älteren Versionen bleiben erhalten; neue Einstellungen beginnen beim Original. Eine FPS-Anzeige, die vor
  v1.5.0 „an“ war, bleibt oben rechts.
- Sie ändern nur, wie das Spiel auf deinem eigenen Bildschirm gezeichnet wird. Das Leaderboard
  beeinflussen sie nie.
- **Leistung:** Das Spiel ist in manchen Räumen schon anspruchsvoll. Auf schwacher oder integrierter Grafik
  kann *Nativ* oder mehr die Bildrate halbieren. Wenn es ruckelt, probier 720p oder 1080p mit FSR 1.0 und
  FXAA.
- **Engine-Limit:** Das Spiel läuft auf Godot 4.1, das die 3D-Szene höchstens in doppelter
  Bildschirmauflösung pro Seite rendert (viermal so viele Pixel). Verlangen Auflösung und Supersampling
  zusammen mehr, als das Render-Limit erlaubt, nutzt die Mod das Maximum und die FPS-Anzeige hängt
  „(MAX)“ an. Mit Render-Limit 2x ist das Maximum auf einem 1440p-Bildschirm 5120×2880 (5K), auf einem
  4K-Bildschirm 7680×4320 (8K). Godot 4.1 hat kein SMAA; für noch glattere Kanten nimm MSAA, FXAA oder TAA
  dazu.
- **Andere Seitenverhältnisse** (16:10, 21:9, ...): Das Spiel zeigt immer ein 16:9-Bild und füllt den Rest
  mit schwarzen Balken. Die Auflösungswerte beziehen sich auf die Höhe dieses 16:9-Bildes, deshalb
  funktionieren sie auf jedem Bildschirm.
- Einstellungen aus v1.1.0 werden übernommen. Die alten Auflösungswerte 150 % und 200 % werden zu *Nativ*
  mit Supersampling 150 % oder 200 %.
- **Nicht angeboten:** Umgebungsverdeckung (SSAO, SSIL), Bildschirmraum-Reflexionen und ein Leuchten ohne
  Bloom wurden an den Szenen des Spiels getestet und ändern dort nichts Sichtbares. Das Sichtfeld lässt
  sich nicht ändern, weil das Spiel es in jedem Bild selbst setzt.

### <a name="render-limit-2x-or-4x-16x"></a>Render-Limit: 2x oder 4x-16x?

Das Render-Limit entscheidet, wie viel größer als dein Bildschirm das 3D-Bild werden darf, **pro Seite**.
Es spielt nur eine Rolle, wenn 3D-Auflösung und Supersampling zusammen mehr als das Doppelte deines
Bildschirms verlangen.

- **2x** (Standard) ist das, was die Engine des Spiels von sich aus kann: bis zur doppelten Breite und
  doppelten Höhe deines Bildschirms, also viermal so viele Pixel. Sicher und stabil auf jedem PC.
- **4x, 8x und 16x** sind eine **Beta** der Mod: bis zum 4-, 8- oder 16-Fachen pro Seite. Die Mod rendert die
  Szene in ein verstecktes, viel größeres Bild und verkleinert es ins Fenster. Kanten und feine Details
  werden noch sauberer, aber es ist **extrem anspruchsvoll** und für starke Grafikkarten gedacht. Schalte
  vorher MSAA und TAA aus.

Beispiel auf einem **1080p-Bildschirm** (1920×1080):

| Render-Limit | Größtes 3D-Bild | Nötig für |
|---|---|---|
| **2x** | 3840×2160 (4K) | bis 2160p oder 1080p mit 200 % Supersampling |
| 4x (Beta) | 7680×4320 (8K) | 4320p oder 2160p mit 200 % Supersampling |
| 8x (Beta) | 15360×8640 (16K) | 4320p mit 200 % Supersampling, das Höchste, was die Mod anbietet |
| 16x (Beta) | hier dasselbe wie 8x | nur auf Bildschirmen kleiner als 1080p, zum Beispiel 1366×768 |

Wählst du mehr, als das Render-Limit erlaubt, rendert die Mod so viel, wie es erlaubt, und die FPS-Anzeige
hängt „(MAX)“ an. Das Render-Limit ist also eine Sicherheitsgrenze: Lass es auf 2x, außer du willst
wirklich höher.

### Beta-Render-Limit

Render-Limit **4x**, **8x** und **16x** gehen über die 2x der Engine hinaus. Das Fenster zeichnet dann
selbst kein 3D mehr. Ein verstecktes Bild in 2-, 4- oder 8-facher Größe deines Bildschirmbilds rendert die
Szene wieder mit bis zu 2x, und ein Filter rechnet es ins Fenster herunter. Die eigenen Bildschirmeffekte
des Spiels, wie der Retro-Filter, liegen weiterhin obendrauf. Klicks funktionieren wie gewohnt.

- **Es ist eine Beta und extrem anspruchsvoll.** Gedacht, um zu testen, was eine starke Grafikkarte
  schafft. Eine integrierte Intel-GPU schaffte etwa 1 FPS bei 10240×5760, eine GeForce RTX 3050 (6 GB) etwa
  1 FPS bei 15360×8640 (siehe [Was die Engine kann](#what-the-engine-can-do)).
- **Das größte Bild ist 15360×8640 (16K):** 4320p mit 200 % Supersampling. Welches Render-Limit es braucht,
  hängt von deinem Bildschirm ab: 4x auf einem 4K-Bildschirm, 8x auf 1080p und 1440p, 16x auf kleineren
  Bildschirmen wie 1366×768. Ist das Render-Limit niedriger, rendert die Mod so viel, wie es erlaubt, und
  die FPS-Anzeige hängt „(MAX)“ an. Godot 4.1 begrenzt außerdem jedes 3D-Bild auf 16384 Pixel pro Seite,
  auf jeder Grafikkarte.
- **Schalte MSAA und TAA aus, bevor du über 2x gehst.** Sie funktionieren auch in der Beta, vervielfachen
  aber den Grafikspeicher. Gemessen auf einer integrierten Intel-GPU: etwa 26 Byte pro Pixel ohne sie,
  plus etwa 102 für 8x MSAA und 53 für TAA. Bei 15360×8640 sind das etwa 3,5 GB ohne MSAA und etwa 17 GB
  mit 8x MSAA. Andere Karten weichen ab. Geht der Grafikspeicher aus, friert das Spiel ein und muss im
  Task-Manager beendet werden.
- **Absturzschutz:** Endet das Spiel nicht sauber, während die Beta an ist, geht der nächste Start auf
  Render-Limit 2x zurück und zeigt einen kurzen Hinweis.

## <a name="languages"></a>Sprachen

Die Mod folgt automatisch der **eigenen Spracheinstellung des Spiels**, auch wenn du sie im
Einstellungsmenü des Spiels änderst, während es läuft. Es gibt nichts einzustellen.

Sie spricht alle 16 Sprachen, die das Spiel unterstützt: Englisch, Estnisch, Russisch, Spanisch
(Lateinamerika), Spanisch (Spanien), Französisch, Italienisch, Japanisch, Koreanisch, Polnisch,
Portugiesisch, Deutsch, Türkisch, Ukrainisch, vereinfachtes Chinesisch und traditionelles Chinesisch. Wo
möglich, nutzen die Übersetzungen die eigenen Begriffe des Spiels (zum Beispiel die Wörter für scharfe und
leere Patronen, den Dealer und „Double or Nothing“).

Das **Setup** spricht dieselben 16 Sprachen. Es öffnet sich in der Sprache, in der du das Spiel spielst.
Hast du das Spiel noch nicht gestartet, nutzt es deine Windows-Sprache oder Englisch, wenn diese keine der
16 ist. Der Sprachknopf oben rechts wechselt sie. `install.bat` und `uninstall.bat` sind auf Englisch.

Die Übersetzungen wurden für diese Mod geschrieben und sind nicht offiziell. Wenn sich etwas in deiner
Sprache falsch liest, öffne gern ein Issue oder einen Pull Request.

**Auch die Dokumentation gibt es in allen 16 Sprachen:** diese README, [CONTRIBUTING.md](CONTRIBUTING.md),
[SECURITY.md](SECURITY.md), [ACCESSIBILITY.md](ACCESSIBILITY.md), [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)
und das [Wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-de). Die Sprachleiste oben auf
jeder Seite wechselt sie. Die Übersetzungen entstanden mit KI-Hilfe und folgen dem englischen Text, der die
Hauptversion bleibt: Weichen sie einmal ab, gilt der englische Text. Korrekturen sind sehr willkommen, siehe
[CONTRIBUTING.md](CONTRIBUTING.md#translations). Issues, Discussions und Pull Requests dürfen in deiner
eigenen Sprache geschrieben sein.

## Installation

> [!IMPORTANT]
> Nutze immer das [neueste Release](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest).
> Alle älteren Versionen bleiben auf GitHub, damit die Geschichte vollständig ist, aber ihre Installer haben
> bekannte Sicherheitsprobleme: siehe [Bekannte Probleme in älteren Versionen](SECURITY.md#known-problems-in-older-versions).

### <a name="option-1-the-setup-easiest"></a>Weg 1: das Setup (am einfachsten)

1. Lade **`buckshot-roulette-modmenu-vX.Y.Z-setup.exe`** aus dem
   [neuesten Release](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest) herunter und
   starte es.
2. Das Setup findet das Spiel von selbst, auch in anderen Steam-Bibliotheken. Wenn nicht, klick auf
   **Ändern...** und wähle `Buckshot Roulette.exe` im Spielordner (in Steam: Rechtsklick auf das Spiel, dann
   *Verwalten > Lokale Dateien durchsuchen*).
3. Klick auf **Installieren**, dann auf **Spiel starten** und drück **F1**. Du kannst das Setup sofort
   schließen.

Das Setup öffnet sich in der Sprache deines Spiels; der Knopf mit der Weltkugel oben rechts wechselt sie.

<p>
  <img src="../../docs/setup.png" width="49%" alt="Das Setup hat das Spiel gefunden und ist bereit zur Installation">
  <img src="../../docs/setup-done.png" width="49%" alt="Das Setup ist fertig: Spiel starten und F1 drücken">
</p>

Zum **Aktualisieren** lade das neueste Setup herunter und klick auf **Auf X.Y.Z aktualisieren**. Deine
Einstellungen bleiben. Dasselbe Fenster hat auch **Reparieren** und **Mod entfernen**. Es braucht sonst
nichts: Windows 10 und 11 bringen das .NET Framework 4, das es nutzt, schon mit.

> [!NOTE]
> Das Setup ist nicht signiert (ein Zertifikat zur Codesignierung kostet jedes Jahr Geld), deshalb zeigt
> Windows eventuell **„Der Computer wurde durch Windows geschützt“**. Klick auf **Weitere Informationen**,
> dann auf **Trotzdem ausführen**. Auch dein Browser fragt vielleicht, ob du die Datei behalten willst. Die
> Release-Notes nennen die SHA256-Prüfsumme der Datei, sodass du sie mit
> `Get-FileHash .\buckshot-roulette-modmenu-vX.Y.Z-setup.exe` prüfen kannst, und ihr Quellcode liegt in
> [`setup/`](../../setup/Setup.cs). Wenn du lieber keine Exe ausführen willst, nimm Weg 2.

### <a name="option-2-the-zip-with-installbat"></a>Weg 2: das Zip mit install.bat

1. Lade **`buckshot-roulette-modmenu-vX.Y.Z.zip`** aus dem
   [neuesten Release](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest) herunter und
   entpacke es.
2. Doppelklick auf **`install.bat`**. Der Installer findet die Steam-Installation automatisch, auch in
   anderen Steam-Bibliotheken.
3. Starte das Spiel. Unten links im Hauptmenü folgt auf die Spielversion jetzt
   `- VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)` (mit der Mod-Version, die du installiert hast). Drück **F1**.

Liegt das Spiel woanders, gib den Ordner, der `Buckshot Roulette.exe` enthält, von Hand an:

```powershell
.\install.ps1 -GamePath "D:\SteamLibrary\steamapps\common\Buckshot Roulette\Buckshot Roulette_windows"
```

Sagt der Installer „No write access“, mach einen Rechtsklick auf `install.bat` und wähle **Als
Administrator ausführen** (Steam ist oft unter `C:\Program Files (x86)` installiert). Das Setup bietet dafür
selbst einen Knopf **Als Administrator ausführen** an.

Zur Sicherheit verweigern beide Installer die Arbeit, wenn der Spielordner, der Ordner `mods` oder eine der
Dateien, die sie schreiben, eine Verknüpfung ist (ein symbolischer Link, eine Junction oder ein Hardlink),
und sie halten die Ordner offen, während sie arbeiten, sodass sie nie dazu gebracht werden können,
woanders hinzuschreiben. Einzelheiten stehen in [SECURITY.md](SECURITY.md).

<details>
<summary>Manuelle Installation</summary>

1. Leg im Spielordner (wo `Buckshot Roulette.exe` liegt) einen Ordner `mods` an und kopiere
   `mods/buckshot_modmenu.gd` hinein.
2. Leg neben der Exe eine Datei `override.cfg` an (UTF-8 ohne BOM). Der Pfad muss **absolut** sein und
   Schrägstriche `/` benutzen:

   ```ini
   [autoload]

   BuckshotModMenu="C:/Program Files (x86)/Steam/steamapps/common/Buckshot Roulette/Buckshot Roulette_windows/mods/buckshot_modmenu.gd"
   ```

Gibt es schon eine `override.cfg`, füge den Eintrag `[autoload]` dort hinzu.
</details>

## <a name="usage"></a>Benutzung

- Im Hauptmenü des Spiels zeigt `- VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)` neben der Spielversion, dass die
  Mod läuft und welche Version du hast. Fehlt die Zeile, hat das Spiel die Mod nicht geladen (siehe die Seite
  [Fehlerbehebung](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Troubleshooting-de)).
  Nachdem du das Spiel in einen anderen Ordner oder auf ein anderes Laufwerk verschoben hast, starte das Setup
  noch einmal: Das Spiel findet die Mod über den vollen Pfad, der bei der Installation eingetragen wurde.
- **F1** öffnet und schließt das Menü. Beim ersten Mal pro Spielsitzung läuft das Intro: Ein Klick zeigt
  den ganzen Text, der nächste öffnet das Menü.
- **Esc** geht zurück: von einer Seite zur Hauptseite und von der Hauptseite aus dem Menü. Die Rücktaste und
  die Tasten Start und B eines Controllers machen dasselbe, wie im Menü des Spiels selbst. Solange das Menü
  offen ist, kann dich gehaltenes Esc nicht aus Versehen aus dem Spiel werfen.
- **F2** nutzt in deinem Zug das eigene Item *Patrone nach hinten*, wenn es an ist (Mod-Seite, Reiter EIGENE
  ITEMS). Sonst bleibt F2 beim Spiel.
- Klick auf eine Option, um sie umzuschalten. **Cheats**, **Mods** und **Grafik** öffnen eine eigene Seite.
- Auf diesen Seiten wechseln die Reiter zwischen den Gruppen von Einstellungen. Ein Klick schaltet eine
  Einstellung zum nächsten Wert, ein Rechtsklick zum vorherigen. **[ ZURÜCKSETZEN ]** setzt die ganze Seite
  aufs Original zurück, und **[ ZURÜCK ]** führt zur Hauptseite.
- Um den ersten Cheat oder Mod mitten in einem sauberen Lauf einzuschalten, musst du innerhalb von 4
  Sekunden ein zweites Mal klicken, damit du dich nicht aus Versehen vom Leaderboard und den Erfolgen
  aussperrst.
- Solange das Menü offen ist, bekommt das Spiel keine Eingaben.
- Die Einstellungen werden in `%APPDATA%\Godot\app_userdata\Buckshot Roulette\buckshot_modmenu.cfg`
  gespeichert. Einstellungen aus älteren Versionen werden übernommen: Der *Cheat-Modus* wird zum Cheat
  *Patronen-Reihenfolge*, der *Duell-Modus* zum Mod *Dealer weiß alles*.

### Debug-Log

Schalte **Debug-Log** im Menü ein, wenn du einem Problem auf die Spur kommen willst. Die Mod schreibt dann
in `mods\buckshot_modmenu.log` im Spielordner, mit einem Zeitstempel in jeder Zeile und sofort gespeichert,
sodass nichts verloren geht, wenn das Spiel abstürzt oder einfriert:

- Beginn und Ende jeder Spielsitzung (ein Beginn ohne Ende bedeutet, dass das Spiel abgestürzt oder
  eingefroren ist), dein System (Windows-Version, CPU, Grafikkarte und die Treiberversion, wenn das Log beim
  Spielstart an ist) und alle Mod-Einstellungen,
- alles, was die Mod tut (Optionen, Cheats und Mods, Grafikänderungen, Schutz von Leaderboard und Erfolgen),
- was alle am Tisch sowieso sehen: jede neue Ladung mit ihren Zahlen und jede Patrone, die abgefeuert oder
  ausgeworfen wird. Die versteckte Reihenfolge erscheint nur, solange *Patronen-Reihenfolge* oder *Dealer
  weiß alles* an ist, wenn der Lauf ohnehin nicht mehr zählt,
- FPS, 3D-Auflösung und Grafikspeicher alle 10 Sekunden sowie Ruckler,
- die Fehlerzeilen aus dem eigenen Log des Spiels von deiner letzten Spielsitzung. Andere Starts der
  Spiel-Exe dazwischen (zum Beispiel Mod-Tests oder Werkzeuge) werden übersprungen, sodass ihre Fehler nie
  als deine auftauchen.

Das Log behält bis zu 128 MB: Erreicht `buckshot_modmenu.log` 64 MB, wird es zu
`buckshot_modmenu.old.log` (und ersetzt das ältere), und eine neue Datei beginnt. Steam-IDs und dein
Windows-Benutzername werden maskiert: Der Name wird überall dort zu `<user>`, wo er ein Ordnername in einem
Pfad ist, auch außerhalb von `C:\Users` (zum Beispiel in einer Steam-Bibliothek wie
`D:\<name>\SteamLibrary`). Ist der Spielordner nicht beschreibbar, landet das Log stattdessen neben den
Einstellungen.

## <a name="fairness-and-leaderboard"></a>Fairness und Leaderboard

- Das Spiel lädt eine Punktzahl nur im Modus **„Double or Nothing“** hoch, am Ende eines Laufs.
- Die **Merkhilfe** zeigt nur, was du dir selbst merken könntest: die Zahlen, die das Spiel beim Laden der
  Schrotflinte ansagt, minus die Patronen, die vor deinen Augen abgefeuert oder ausgeworfen wurden. Deshalb
  bleibt das Leaderboard mit ihr offen. Dreht ein **Inverter** die Patrone im Lauf um, verrät die Merkhilfe
  das nicht. Sie zeigt „IM LAUF: UMGEDREHT, UNBEKANNT“ und die Zahlen von vorher.
- Sie färbt auch die Patronen ein, die **du** mit dem Wegwerfhandy oder der Lupe gesehen hast, und verfolgt
  sie, während Patronen abgefeuert, ausgeworfen oder umgedreht werden. Das ist dieselbe Information, die dir
  das Spiel gezeigt hat. Patronen, die sich der Dealer ansieht, bleiben grau. Nach der nächsten Ladung ist
  wieder alles unbekannt.
- Sobald während eines Laufs **ein Cheat oder ein Mod** an war, auch nur kurz, oder ein Cheat-Knopf benutzt
  wurde, ist dieser Lauf markiert. Die Mod sperrt dann das Hochladen der Punktzahl für genau diesen Lauf und
  verhindert, dass die **Steam-Erfolge** des Spiels freigeschaltet werden, bis der Lauf vorbei ist. Wieder
  ausschalten entfernt die Markierung nicht. Ein neuer Lauf beginnt sauber. Das Menü und die
  Patronenanzeige sagen immer, ob der aktuelle Lauf noch zählt.
- *Dealer weiß alles* macht das Spiel schwerer, nicht leichter, ändert aber die Regeln und zählt deshalb wie
  alle anderen als Mod.
- Lassen sich das Hochladen oder die Erfolge nicht sicher sperren (zum Beispiel nach einem Spielupdate),
  wirken Cheats und Mods in diesem Lauf nicht; das Menü sagt dann „CHEATS WIRKUNGSLOS (LEADERBOARD-SCHUTZ
  FEHLT)“. Die Mod lädt also nie eine geschummelte Punktzahl hoch und schaltet nie einen Erfolg in einem
  Lauf mit Cheats oder Mods frei.
- Im **Mehrspieler** sind das Menü und alle Spielfunktionen aus. Nur die Grafikeinstellungen, die du gewählt
  hast, bleiben aktiv, weil sie nur ändern, wie das Spiel auf deinem eigenen Bildschirm gezeichnet wird.

Ob die Merkhilfe auf einem Leaderboard als fair gilt, entscheiden letztlich der Entwickler und die
Community. Die Mod zeigt nur Informationen, die das Spiel selbst ansagt.

## <a name="uninstall"></a>Deinstallation

Starte das Setup und klick auf **Mod entfernen**, oder doppelklick auf **`uninstall.bat`** aus dem Zip.
Beide entfernen die `override.cfg` (nur wenn sie von dieser Mod geschrieben wurde), stellen eine
`override.cfg` wieder her, die bei der Installation gesichert wurde, und löschen die Mod-Datei, die
Einstellungen und das Debug-Log. Von Hand: `override.cfg` und `mods\buckshot_modmenu.gd` im Spielordner
löschen.

## <a name="how-it-works"></a>So funktioniert es

Buckshot Roulette läuft auf der Godot Engine 4. Beim Start liest Godot eine `override.cfg` neben der Exe,
und über deren Abschnitt `[autoload]` lädt das Spiel auch das Mod-Skript. Das bedeutet:

- **Keine Spieldatei wird verändert:** kein Patchen der Exe, kein Entpacken des Spielarchivs, keine DLL,
  kein Speicher-Hacking.
- Zur Laufzeit liest die Mod den Zustand des laufenden Matches, genau wie die eigenen Skripte des Spiels.
- Cheats und Mods wirken über die eigenen Variablen des Spiels (Leben, Schaden, die Item-Zahlen, auf die
  seine Zufallsziehung schaut, die Einstellungen seiner Runden), in den Momenten, in denen das Spiel sie
  selbst liest. Was sie an den Rundeneinstellungen des Spiels ändert, wird zurückgegeben, wenn du eine
  Option auf *Original* stellst oder die Szene wechselt.
- Das Koffer-Item kommt zur Laufzeit in die Item-Listen des Spiels: eine Kopie des Inverters, die wie die
  eigene Schrotpatrone des Spiels aussieht. Das Spiel zieht sie wie seine eigenen Items, und die Mod erledigt
  ihre Aufgabe, wenn du sie aufhebst. Ausgeschaltet wird sie wieder aus den Listen genommen.
- Um die Erfolge gesperrt zu halten, gibt die Mod dem Erfolgsmanager des Spiels einen Ersatz mit denselben
  zwei Funktionen, der nichts freischaltet, nur für diesen Lauf. Das Hochladen der Punktzahl wird auf
  dieselbe Weise gesperrt.
- Im Hauptmenü hängt sie ihre Zeile an den Text der Versionsanzeige des Spiels. Sonst ändert sich dort
  nichts: Die Version, die das Spiel beim Betreten einer Mehrspieler-Lobby vergleicht, ist ein eigener Wert,
  und Mehrspieler-Szenen bleiben unberührt.
- Die Grafikseite nutzt Godots eigene Render-Einstellungen (Render-Skalierung, Kantenglättung,
  Texturfilter, Größe und Filter der Schattenkarte, Belichtung und Leuchten der Szene, Debanding, VSync,
  Bildratenbegrenzung) und blendet den eigenen Farbreduzierungsfilter des Spiels ein oder aus. Schärfen ist
  ein kleiner Bildschirm-Shader der Mod, der nur über dem 3D-Bild liegt. Für das Beta-Render-Limit fügt sie
  einen eigenen versteckten Viewport hinzu, der dieselbe 3D-Szene zeigt. Die Einstellungsdatei des Spiels
  fasst sie nicht an, und [ ZURÜCKSETZEN ] stellt die Originalwerte wieder her.
- Für ihre Anzeige nutzt sie die Pixelschrift, die mit dem installierten Spiel kommt. Die Schrift ist hier
  nicht enthalten.
- Das Setup (`setup/Setup.cs`, ein kleines Windows-Forms-Programm, mit seinen Texten in
  `setup/Strings.cs`) trägt die Mod-Datei in sich und schreibt genau dieselben zwei Dinge wie
  `install.ps1`: die Mod-Datei in `mods\` und die `override.cfg`. Es findet das Spiel über Steams eigene
  Liste der Bibliotheken und ändert sonst nichts an deinem PC. Um sich in deiner Sprache zu öffnen, liest
  es nur die Spracheinstellung aus der eigenen Optionsdatei des Spiels. Keiner der beiden Installer lädt
  etwas herunter.

## <a name="compatibility"></a>Kompatibilität

- Getestet mit **Buckshot Roulette V2.2.0 (Steam)** unter Windows.
- Menü und Spielfunktionen: nur im Einzelspieler. Die Grafikeinstellungen gelten auch im Mehrspieler.
- Spielupdates können die Mod kaputt machen. Passiert das, entferne sie einfach (Setup oder
  `uninstall.bat`) oder warte auf ein Update.

## <a name="help-and-community"></a>Hilfe und Community

- **Fragen und Hilfe:** frag in [Discussions → Q&A](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions/categories/q-a).
- **Tipps und Ideen:** teile sie in den [Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions).
- **FAQ und Fehlerbehebung:** siehe das [Wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-de).
- **Fehler und Übersetzungskorrekturen:** öffne ein [Issue](https://github.com/Rheinwolf/buckshot-roulette-modmenu/issues/new/choose).
- **Mitmachen:** siehe [CONTRIBUTING.md](CONTRIBUTING.md). Bitte halte dich an den [Verhaltenskodex](CODE_OF_CONDUCT.md).
- **Sicherheitsprobleme:** melde sie privat, siehe [SECURITY.md](SECURITY.md).
- **Barrierefreiheit:** siehe [ACCESSIBILITY.md](ACCESSIBILITY.md).

## <a name="credits"></a>Danksagung

- **Mod:** gemacht von [Rheinwolf](https://github.com/Rheinwolf).
- **Idee für das eigene Item *Patrone nach hinten*:**
  [u/StinkySlinky1218](https://www.reddit.com/user/StinkySlinky1218/) auf Reddit, mit dem Vorschlag eigener
  Items, etwa eines, das die aktuelle Patrone nach hinten schickt. Danke!
- **Screenshots:** Die Bilder in `docs/` zeigen die eigenen Inhalte des Spiels, gerendert von seiner
  eigenen Engine mit den Einstellungen der Mod.
- **Buckshot Roulette:** ein Spiel von **Mike Klubnika**, veröffentlicht von **CRITICAL REFLEX**. Die Mod
  läuft im Spiel und nutzt seine Pixelschrift, aber keiner der Inhalte des Spiels ist in diesem Repository
  enthalten.

## <a name="license"></a>Lizenz

Der Code dieser Mod steht unter der [MIT-Lizenz](../../LICENSE). Buckshot Roulette und alle Inhalte des Spiels,
auch die in den Screenshots, gehören ihren jeweiligen Eigentümern.

## <a name="project-statistics"></a>Projektstatistik

Wie groß die Mod geworden ist, zählt die Tabelle in der [englischen README](../../README.md#project-statistics),
die bei jeder Änderung automatisch aktualisiert wird.
