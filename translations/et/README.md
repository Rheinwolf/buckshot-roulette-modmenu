<!-- translation: README.md ffa1faeddd32051d -->
# <a name="buckshot-roulette--mod-menu"></a>Buckshot Roulette – modimenüü

<!-- languages -->
[English](../../README.md) · **Eesti** · [Русский](../ru/README.md) · [Español (Latinoamérica)](../es-419/README.md) · [Español (España)](../es/README.md) · [Français](../fr/README.md) · [Italiano](../it/README.md) · [日本語](../ja/README.md) · [한국어](../ko/README.md) · [Polski](../pl/README.md) · [Português](../pt/README.md) · [Deutsch](../de/README.md) · [Türkçe](../tr/README.md) · [Українська](../uk/README.md) · [简体中文](../zh-Hans/README.md) · [繁體中文](../zh-Hant/README.md)
<!-- /languages -->

> [!NOTE]
> See leht on tõlgitud inglise keelest tehisintellekti abiga. Põhiversioon on [ingliskeelne tekst](../../README.md); kui need erinevad, kehtib ingliskeelne. Parandused on väga oodatud: [kuidas aidata](../../CONTRIBUTING.md#translations).

> [!IMPORTANT]
> **Mitteametlik fännimod, autor [Rheinwolf](https://github.com/Rheinwolf).** Ma **ei ole** Buckshot Roulette'i arendaja, vaid hobi korras modide tegija.
> Buckshot Roulette on **Mike Klubnika** mäng (väljaandja: **CRITICAL REFLEX**). See projekt ei ole
> nendega seotud ega nende poolt heaks kiidetud.
>
> **See hoidla ei sisalda mänguandmeid:** pole mängufaile, väljavõetud skripte, mudeleid, tekstuure ega
> helisid. Siin on ainult modi skript ja selle paigaldajad (pluss mängu ekraanipildid kaustas `docs/`). Sul
> on vaja oma, seaduslikult ostetud mängu koopiat.

Väike modimenüü Buckshot Roulette'ile (Steami versioon). Vajuta selle avamiseks **F1**. Mängu peamenüüs
näitab vasakus alanurgas olev mängu versiooni rida, et mod on laaditud, näiteks
`V2.2.0 (STEAM) - VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)`. Kui avad menüü esimest korda, mängib lühike
sissejuhatus:

![Sissejuhatus](../../docs/intro.png)

![Modimenüü](../../docs/menu.png)

## <a name="what-the-engine-can-do"></a>Mida mootor suudab

Mängu enda mootor, modi graafikaseaded maksimumini keeratud ja renderdatud resolutsioonis
**15360×8640 (16K)**. Mitte ühtegi uut tekstuuri ega mudelit: ainult see, mis on paigaldatud mängus.

[![Diileri laud, renderdatud 15360x8640 ja vähendatud 3840x2160-ni](../../docs/render-table-4k.jpg)](../../docs/render-table-4k.jpg)

![Vasakul: mängu 960x540 pilt. Paremal: sama vaade, renderdatud 15360x8640](../../docs/render-compare.jpg)

![Diileri nägu: originaalis 192x108 pikslit, modiga 3072x1728 pikslit](../../docs/render-zoom.jpg)

<details>
<summary>Rohkem renderdusi</summary>

![Mängija vaade lauale](../../docs/render-player-view.jpg)

![Mängija vaade: originaal ja mod kõrvuti](../../docs/render-compare-player-view.jpg)

![Diiler lähedalt](../../docs/render-dealer.jpg)

![Tualett](../../docs/render-restroom.jpg)

![Defibrillaator ja makk](../../docs/render-defibrillator.jpg)

![Klubi](../../docs/render-club.jpg)

![Klubi külaline](../../docs/render-smoker.jpg)
</details>

*Kuidas need tehti:* iga pilt on üks 15360×8640 kaader, renderdatud GeForce RTX 3050 (6 GB) peal umbes 1
kaadriga sekundis ja seejärel vähendatud 4K või 1080p peale. Seaded: anisotroopne filtreerimine 16x,
varjude resolutsioon 16384, varjufilter Ultra, FXAA, triibude silumine, retrofilter väljas. Kaamera on
mängu enda kaamera asukohtades. Nende piltide jaoks töötas stseen ilma mängu skriptideta, nii et laual pole
midagi ja klõpsumärgid `[ ]` on alati nähtavad. „Originaali” pool on mängu 960×540 pilt oma retrofiltriga,
suurendatud ilma silumiseta. Mängus vastab sama suurus 1080p või 1440p ekraanil 3D resolutsioonile 4320p
koos 200 % supersamplingu ja 8x renderduse piiriga (vaata [Beeta renderduse piir](#beta-render-limit)).

## <a name="features"></a>Funktsioonid

| Valik | Vaikimisi | Mida teeb | Edetabel ja saavutused |
|---|---|---|---|
| **Meelespea** | **sees** | Näitab, mitu teravat ja tühja padrunit on jäänud. Mäng ise teatab need arvud püssi laadimisel; piisaks lugemisest. Arvude all on iga padruni kohta hall kontuur. Padrun, mida nägid **ühekordse telefoni** või **luubiga**, saab oma värvi ja liigub laskude käigus edasi. | jäävad avatuks |
| **Suur näidik** | väljas | Teeb padrunite näidiku kaks korda suuremaks. | mõju pole |
| **Silumislogi** | väljas | Kirjutab, mida mod teeb, FPS-i, nõksud ja vead mängu kausta faili `mods\buckshot_modmenu.log`, rida-realt, jooksvalt. Kuni 128 MB, säilib sessioonide vahel, et probleeme saaks ka hiljem jälitada. Vaata [Silumislogi](#debug-log). | mõju pole |
| **Petud** | väljas | Avab nelja vahekaardiga petulehe: padrunite järjekord, haavamatu, elude täitmine, diiler 1 elule, tõmmatava eseme valimine, sinu esemed laadimises, rauas oleva padruni pööramine, topeltkahju ja lõputud käerauad. Vaata [Petud](#cheats). | blokeeritud |
| **Modid** | originaal | Avab kolme vahekaardiga modilehe: *diiler teab kõike* (hardcore-mäng), elud, padrunid ja esemed laadimises, esemete kogum ning oma ese, mis saadab rauas oleva padruni taha, klahviga F2 või päris esemena kohvrist. Vaata [Modid](#mods). | blokeeritud |
| **Graafika** | originaal | Avab kolme vahekaardiga graafikalehe: 3D resolutsioon kuni 8K, supersampling, beeta renderduse piir kuni 16x, MSAA, FXAA, TAA, tekstuurifiltrid, varjude kvaliteet, helk, retrofilter, heledus, teravustamine, triibude silumine, VSync, FPS piir ning FPS näidiku ja padrunite näidiku asukoht. Vaata [Graafika](#graphics). | mõju pole |

Mängimise ajal näitab **padrunite näidik** (vasakul üleval, kui sa seda graafikalehel ei liiguta) alati,
kas praegune mäng läheks veel edetabelisse arvesse. Arvud ja padrunite rida jäävad ekraanile kogu vooru
ajaks, ka kahe laadimise vahel („TERAVAID 0 TÜHJE 0”), nii et näidik ei ilmu ega kao pidevalt:

![Padrunite näidik](../../docs/hud.png)

*Vasakul: ainult meelespea. Ühekordne telefon näitas, et padrun 3 on terav, ülejäänud on teadmata (hall).
Keskel: padrunite järjekord ja diiler teab kõike koos, võrdne duell (DUELL). Paremal: ainult diiler teab
kõike, hardcore-mäng (HARDCORE), pluss veel mode (MODID): oma ese *padrun taha*, mida saab selles laadimises
veel kaks korda kasutada.*

## <a name="cheats"></a>Petud

Rida **Petud** avab nelja vahekaardiga lehe: **TEADMINE**, **ELUD**, **ESEMED** ja **HAAVLIPÜSS**.
Vaikimisi on kõik väljas. Tärn (\*) vahekaardi nime kõrval tähendab, et seal on midagi sees. **Klõpsa**
seadet, et minna järgmise väärtuse juurde, ja **paremklõpsa**, et minna tagasi. **[ LÄHTESTA ]** lülitab
kõik petud välja.

Iga pett maksab mängu, milles seda kasutati: **edetabelit pole, Steami saavutusi pole**, vaata
[Ausus ja edetabel](#fairness-and-leaderboard).

![Petuleht, vahekaart TEADMINE](../../docs/cheats.png)

<details>
<summary>Vahekaardid ELUD, ESEMED ja HAAVLIPÜSS</summary>

![Petuleht, vahekaart ELUD](../../docs/cheats-lives.png)

![Petuleht, vahekaart ESEMED](../../docs/cheats-items.png)

![Petuleht, vahekaart HAAVLIPÜSS](../../docs/cheats-shotgun.png)
</details>

*Näidisväärtused.*

| Vahekaart | Pett | Väärtused | Mida teeb |
|---|---|---|---|
| TEADMINE | **Padrunite järjekord** | **Väljas**, Sees | Värvib padrunite näidikus iga padruni, nii et näed täpset järjekorda kogu aeg. Rauas olev padrun on märgitud kollasega. Sa ei tõmba enam luupi ega ühekordset telefoni, sest neist poleks sulle kasu: nende asemel tulevad sagedamini su muud esemed. Diiler saab neid endiselt. (Kuni v1.5.1 oli nimi *petmisrežiim*.) |
| ELUD | **Haavamatu** | **Väljas**, Sees | Lasud ja aegunud ravim ei võta sinult elusid. |
| ELUD | **Täida elud** | [ KASUTA ] | Sinu elud tõusevad maksimumini. Ainult sinu käigul. |
| ELUD | **Diiler 1 elule** | [ KASUTA ] | Diiler langeb 1 elule. Ainult sinu käigul. |
| ESEMED | **Vali ese** | **Juhuslik**, üks 9 esemest, *padrun taha* | Iga ese, mille kohvrist tõmbad, on see. See peab olema praeguse mängu esemete kogumis (vaata [Modid](#mods)); muidu ütleb rida „POLE KOGUMIS” ja tõmbad tavapäraselt. *Padrun taha* töötab ainult siis, kui see tuleb kohvrist. |
| ESEMED | **Sinu esemed laadimises** | **Originaal**, 1 kuni 8 | Mitu eset sa laadimise kohta tõmbad. Diiler jääb oma arvu juurde. |
| HAAVLIPÜSS | **Pööra rauas olev padrun** | [ KASUTA ] | Terav muutub tühjaks, tühi muutub teravaks. Ainult sinu käigul. |
| HAAVLIPÜSS | **Topeltkahju** | **Väljas**, Sees | Sinu lasud diileri pihta võtavad kaks korda rohkem elusid. |
| HAAVLIPÜSS | **Lõputud käerauad** | **Väljas**, Sees | Käeraudades diiler jääb käeraudadesse kuni järgmise laadimiseni. |

**[ KASUTA ]** nupud toimivad üks kord ja nõuavad sinu käiku: kui pole sinu käik või pole midagi teha
(näiteks su elud on juba täis), ütleb nupp seda.

## <a name="mods"></a>Modid

Rida **Modid** avab kolme vahekaardiga lehe: **REEGLID**, **ESEMETE KOGUM** ja **OMA ESEMED**. Modid muudavad
mängu reegleid, selle asemel et sind aidata: *diiler teab kõike* teeb selle isegi palju raskemaks. Kõik algab
mängu enda reeglitest ja **[ LÄHTESTA ]** toob need tagasi. Nagu petud, maksab ka mod mängu: **edetabelit
pole, Steami saavutusi pole**.

![Modileht, vahekaart REEGLID](../../docs/mods.png)

<details>
<summary>Vahekaardid ESEMETE KOGUM ja OMA ESEMED</summary>

![Modileht, vahekaart ESEMETE KOGUM](../../docs/mods-pool.png)

![Modileht, vahekaart OMA ESEMED](../../docs/mods-custom.png)
</details>

*Näidisväärtused. Kui padrunite järjekord on sees, näitavad luup ja ühekordne telefon AINULT DIILER.*

| Vahekaart | Mod | Väärtused | Mida teeb |
|---|---|---|---|
| REEGLID | **Diiler teab kõike** | **Väljas**, Sees | Diiler teab iga padrunit, kogu aeg. Üksi on see hardcore-mäng: padrunite näidik ütleb HARDCORE. Koos petuga *padrunite järjekord* teavad mõlemad pooled kõike: võrdne duell, näidatud kui DUELL. Diiler ei tõmba enam luupi ega ühekordset telefoni, nende asemel tulevad sagedamini tema muud esemed. (Kuni v1.5.1 oli nimi *duellirežiim*.) |
| REEGLID | **Elud** | **Originaal**, 1 kuni 6 | Mõlema poole elud vooru alguses. Muudatus on näha järgmisest voorust alates. |
| REEGLID | **Padruneid laadimises** | **Originaal**, 2 kuni 8 | Mitu padrunit läheb laadimise kohta püssi. Teravad ja tühjad säilitavad umbes mängu segu. |
| REEGLID | **Esemeid laadimises** | **Originaal**, 0 kuni 8 | Mitu eset sina ja diiler laadimise kohta tõmbate, ka esimeses voorus. 0 = esemeid pole. |
| ESEMETE KOGUM | **Saag, luup, õlu, sigaretipakk, käerauad, aegunud ravim, ühekordne telefon, adrenaliin, inverter** | **Originaal**, Sees, Väljas | Millised esemed võivad kohvrist tulla. *Sees* = ka mängurežiimis, mis selle eseme välja jätab (põhimängus on ainult esimesed viis). *Väljas* = mitte kunagi. Kui kogum jääks mängu jaoks liiga väikeseks, kasutatakse mängu enda oma ja leht ütleb seda. |
| OMA ESEMED | **Padrun taha** | **Väljas**, 1 kuni 3 | Oma ese ainult sulle, kasutatav kuni nii mitu korda laadimises: rauas olev padrun läheb püssi lõppu ja järgmine tuleb ette. Kasuta seda oma käigul klahviga **F2** või allpool oleva rea nupuga **[ KASUTA ]**. Padrunite näidik näitab, mitu kasutust on jäänud. |
| OMA ESEMED | **Kohvris** | **Väljas**, 1 kuni 3 | *Padrun taha* päris esemena: kollane padrun, mis tuleb kohvrist nagu teised esemed, ainult sulle, laual korraga kõige rohkem nii palju. Kasutamiseks võta see oma käigul üles. Töötab omaette: ülemine rida võib jääda välja. |

**Padrun taha** töötab nagu ese, mida kohvris pole. Mida sina ja diiler padrunite kohta teadsite, liigub
nendega kaasa: padrun, mida nägid luubiga, on ka taga endiselt teada, ja diiler unustab rauas oleva padruni,
mida ta teadis (*diiler teab kõike* korral saab ta uue kohe teada). Kui alles on üks padrun, pole midagi taha
saata, ja kohe pärast inverterit, kuni sa rauas olevat padrunit ei tea, ootab ese, kuni sa seda tead. Mod
võtab F2 endale ainult siis, kui ese on sees.

**Kohvris** (alates v1.8.0) on sama ese päris ese: kollane haavlipadrun, mille tõmbad koos teiste esemetega.
Diiler ei saa seda kunagi ega võta seda sinult ära. Vii hiir selle kohale, et lugeda, mida see teeb, ja võta
see oma käigul üles: rauas olev padrun läheb taha, koos mängu enda padruni laadimise heliga. Kuni see ei saa
midagi teha (alles on üks padrun või kohe pärast inverterit, kuni sa rauas olevat padrunit ei tea), ei lase
mäng seda üles võtta, nagu iga eset, mida sel hetkel kasutada ei saa, ja see jääb sulle hilisemaks. Pettus
*Vali ese* saab selle samuti valida.

![Padrun taha sinu laua poolel](../../docs/briefcase-item.jpg)

*Kollane padrun sinu laua poolel, inverteri, õlle ja luubi kõrval. Mängu retrofilter summutab selle kollast.*

**Luup ja ühekordne telefon** näitavad ainult padruneid, nii et need on kasutud poolele, kes teab iga
padrunit. Kui *padrunite järjekord* on sees, ei tõmba sa neid enam; kui *diiler teab kõike* on sees, ei
tõmba neid diiler. Nende read esemete kogumis näitavad siis kollasega, kes neid veel saab: AINULT DIILER,
AINULT SINA või VÄLJAS, kui mõlemad pooled teavad kõike. Sea rida väärtusele **Sees**, et hoida see ese
mõlemale poolele.

## <a name="graphics"></a>Graafika

Rida **Graafika** avab oma lehe kolme vahekaardiga: **KVALITEET**, **DETAILID** ja **EKRAAN**. Klõpsa
vahekaarti, et sinna minna. Tärn (\*) vahekaardi nime kõrval tähendab, et vähemalt üks selle vahekaardi
seade erineb originaalist. **Klõpsa** seadet, et minna järgmise väärtuse juurde, ja **paremklõpsa**, et
minna tagasi eelmise juurde. Iga seade algab mängu originaalsest välimusest ja **[ LÄHTESTA ]** toob kõik
igal ajal tagasi.

![Graafikaleht, vahekaart KVALITEET](../../docs/graphics.png)

<details>
<summary>Vahekaardid DETAILID ja EKRAAN</summary>

![Graafikaleht, vahekaart DETAILID](../../docs/graphics-details.png)

![Graafikaleht, vahekaart EKRAAN](../../docs/graphics-screen.png)
</details>

*Näidisväärtused.*

**KVALITEET**

| Seade | Väärtused | Mida teeb |
|---|---|---|
| **3D resolutsioon** | **Originaal**, 720p, 1080p, 1440p, 2160p (4K), 2880p (5K), 3240p (6K), 4320p (8K), Natiivne | 3D stseeni renderduse resolutsioon. *Originaal* on mängu 960×540. *Natiivne* on sinu ekraan. Töötavad ka sinu ekraanist kõrgemad väärtused: stseen renderdatakse suuremana ja seejärel vähendatakse. Niipea kui see pole *Originaal*, joonistatakse ka tekstid ja menüüd teravalt akna resolutsioonis. |
| **Supersampling** | **Väljas**, 125 %, 150 %, 200 % | Korrutab valitud 3D resolutsiooni, renderdab selle ja vähendab, kõige puhtamate servade jaoks. Väga nõudlik. Töötab ka *Originaaliga*: 200 % renderdab resolutsioonis 1920×1080 ja säilitab piksliline välimuse. |
| **Renderduse piir** | **2x**, 4x (beeta), 8x (beeta), 16x (beeta) | Kui palju võib 3D resolutsioon sinu ekraani ületada, külje kohta. 2x on mootori enda piir. 4x, 8x ja 16x on beeta, mis läheb kaugemale, vaata [Renderduse piir: 2x või 4x-16x?](#render-limit-2x-or-4x-16x). **Lülita enne MSAA ja TAA välja**, muidu võib mäng hanguda. Mõjub ainult siis, kui 3D resolutsioon pole *Originaal*. |
| **Skaleerimine** | **Bilineaarne**, FSR 1.0 | Kuidas 3D pilti suurendatakse, kui see on aknast väiksem (näiteks 720p 1440p ekraanil). FSR 1.0 on teravam. Natiivses või kõrgemas resolutsioonis mõju pole. |
| **MSAA** | **Väljas**, 2x, 4x, 8x | Silub 3D objektide servi. Maksab palju jõudlust. |
| **FXAA** | **Väljas**, Sees | Silub servi järeltöötluses. Ei maksa peaaegu midagi, pilt muutub veidi pehmemaks. |
| **TAA** | **Väljas**, Sees | Silub servi ja virvendust mitme kaadri jooksul. Liikumisel võib hägustada. |

**DETAILID**

| Seade | Väärtused | Mida teeb |
|---|---|---|
| **Tekstuurifilter** | **Originaal**, Bilineaarne, Trilineaarne, Anisotroopne 2x, 4x, 8x, 16x | *Originaal* säilitab mängu segu pikslitäpselt teravatest ja silutud tekstuuridest. Teised väärtused rakendavad kõigile 3D tekstuuridele ühte filtrit. Anisotroopne filtreerimine hoiab tekstuurid teravana lamedate nurkade all, näiteks laual. Rakendub kohe, ilma taaskäivituseta. |
| **Varjude resolutsioon** | 32, 64, 128, 256, 512, 1024, 2048, **4096**, 8192, 16384, 32768, 65536, 131072, 262144 px | Valgusallikate varjukaardi suurus. Kõrgemad väärtused annavad teravamad varjuservad, kuid vajavad rohkem graafikamälu ja maksavad kaadreid sekundis. 2048 juures muutuvad servad märgatavalt sakiliseks, allpool kaob enamik varje. Mod kontrollib suurimat tekstuuri, mida su graafikakaart lubab (praegustel kaartidel 16384 või 32768): sellest kõrgemal kasutab see seda piiri ja lisab väärtusele „(MAKS)”. Vaata [Varjude resolutsioon üksikasjalikult](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Graphics-et#shadow-resolution-in-detail). |
| **Varjufilter** | Kõva, Väga madal, **Madal**, Keskmine, Kõrge, Ultra | Kui pehmed on varjude servad. *Kõva* puhul pehmendust pole. Kõrge ja Ultra maksavad palju kaadreid sekundis. |
| **Helk** | **Väljas**, Madal, Kõrge | Pehme kuma valgusallikate ja heledate pindade ümber. Ei kuulu originaalsesse välimusse. |

**EKRAAN**

| Seade | Väärtused | Mida teeb |
|---|---|---|
| **Heledus** | 50 %, 70 %, 85 %, **100 %**, 115 %, 130 %, 150 %, 175 %, 200 % | Teeb 3D stseeni heledamaks või tumedamaks. Menüüd, tekstid ja modi näidik jäävad samaks. Mängu enda üleminekud töötavad endiselt peal. |
| **Teravustamine** | **Väljas**, 25 %, 50 %, 75 %, 100 % | Teravustusfilter 3D pildil, selgemate servade ja tekstuuride jaoks, ka pärast FXAA-d või TAA-d. Menüüsid ja tekste ei teravustata. Ei maksa peaaegu ühtegi kaadrit sekundis. |
| **Retrofilter** | **Sees**, Väljas | Mängu enda värvide vähendamine. See on vaikimisi sees, nagu originaalis. Lülita see välja sujuvate värviüleminekute jaoks. |
| **Triibude silumine** | **Väljas**, Sees | Silub nähtavaid värviastmeid tumedates üleminekutes. Töötab kõige paremini väljalülitatud retrofiltriga, sest retrofilter lisab meelega oma värviastmed. |
| **VSync** | **Sees**, Väljas, Adaptiivne, Kiire | *Sees* sünkroniseerib sinu ekraaniga, ilma rebenemiseta. *Väljas* lubab rohkem FPS-i, aga pilt võib rebeneda. *Adaptiivne* rebeneb ainult siis, kui kaadrisagedus langeb alla ekraani värskendussageduse. *Kiire* (mailbox) ei rebene ja sellel on väiksem sisendi viivitus; kõik graafikadraiverid seda ei toeta. |
| **FPS piir** | **Väljas**, 30, 60, 90, 120, 144, 165, 240 | Piirab kaadrisagedust. Vähem soojust ja ventilaatorimüra, eriti väljalülitatud VSynciga. |
| **FPS näidik** | **Väljas**, Üleval paremal, All paremal, All keskel, All vasakul, Üleval vasakul, Üleval keskel | Näitab kaadrisagedust ja praegust 3D resolutsiooni valitud kohas, näiteks `60 FPS - 1920X1080`. |
| **Padrunite näidik** | **Üleval vasakul**, Üleval keskel, Üleval paremal, All paremal, All keskel, All vasakul | Koht, kus padrunite näidik (arvud, padrunite rida ja edetabeli rida) vooru ajal asub. Paremal või keskel joondub selle tekst sellele poole. Kui FPS näidik kasutab sama kohta, liigub see kohe padrunite näidiku kohale, selle asemel et seda katta. |

**Paks kiri** = mängu originaalne välimus ja vaikeväärtus.

- Seaded salvestatakse ja rakendatakse järgmisel käivitusel uuesti. Vanemate versioonide seaded jäävad
  alles; uued seaded algavad originaalist. FPS näidik, mis oli enne v1.5.0 „sees”, jääb üles paremale.
- Need muudavad ainult seda, kuidas mäng sinu ekraanile joonistatakse. Need ei mõjuta kunagi edetabelit.
- **Jõudlus:** mäng on mõnes ruumis juba praegu nõudlik. Nõrga või integreeritud graafikakaardiga võib
  *Natiivne* või kõrgem kaadrisageduse poole võrra langetada. Kui see hakib, proovi 720p või 1080p koos
  FSR 1.0 ja FXAA-ga.
- **Mootori piir:** mäng töötab Godot 4.1 peal, mis renderdab 3D stseeni kõige rohkem kahekordses ekraani
  resolutsioonis külje kohta (neli korda rohkem piksleid). Kui resolutsioon ja supersampling koos nõuavad
  rohkem, kui renderduse piir lubab, kasutab mod maksimumi ja FPS näidik lisab „(MAKS)”. 2x renderduse
  piiriga on maksimum 1440p ekraanil 5120×2880 (5K), 4K ekraanil 7680×4320 (8K). Godot 4.1-l pole SMAA-d;
  veelgi siledamate servade jaoks lisa MSAA, FXAA või TAA.
- **Muud kuvasuhted** (16:10, 21:9, ...): mäng näitab alati 16:9 pilti ja täidab ülejäänu mustade
  ribadega. Resolutsiooni väärtused viitavad selle 16:9 pildi kõrgusele, nii et need töötavad igal
  ekraanil.
- v1.1.0 seaded võetakse üle. Vanad resolutsiooni väärtused 150 % ja 200 % muutuvad *Natiivseks* koos 150
  % või 200 % supersamplinguga.
- **Ei pakuta:** ümbritsev varjestus (SSAO, SSIL), ekraaniruumi peegeldused ja helk ilma bloomita said
  mängu stseenidel proovitud ega muuda seal midagi nähtavat. Vaatevälja ei saa muuta, sest mäng seab
  selle ise igas kaadris.

### <a name="render-limit-2x-or-4x-16x"></a>Renderduse piir: 2x või 4x-16x?

Renderduse piir otsustab, kui palju võib 3D pilt sinu ekraani ületada, **külje kohta**. See loeb ainult
siis, kui 3D resolutsioon ja supersampling koos nõuavad rohkem kui kahekordset ekraani.

- **2x** (vaikimisi) on see, mida mängu mootor ise suudab: kuni kahekordne laius ja kahekordne kõrgus
  sinu ekraanist, ehk neli korda rohkem piksleid. Ohutu ja stabiilne igas arvutis.
- **4x, 8x ja 16x** on modi **beeta**: kuni 4, 8 või 16 korda külje kohta. Mod renderdab stseeni palju
  suuremasse peidetud pilti ja vähendab selle aknasse. Servad ja peened detailid muutuvad veelgi
  puhtamaks, kuid see on **äärmiselt nõudlik** ja mõeldud võimsatele graafikakaartidele. Lülita enne
  MSAA ja TAA välja.

Näide **1080p ekraanil** (1920×1080):

| Renderduse piir | Suurim 3D pilt | Vajalik |
|---|---|---|
| **2x** | 3840×2160 (4K) | kuni 2160p või 1080p koos 200 % supersamplinguga |
| 4x (beeta) | 7680×4320 (8K) | 4320p või 2160p koos 200 % supersamplinguga |
| 8x (beeta) | 15360×8640 (16K) | 4320p koos 200 % supersamplinguga, maksimum, mida mod pakub |
| 16x (beeta) | siin sama mis 8x | ainult 1080p-st väiksematel ekraanidel, näiteks 1366×768 |

Kui valid rohkem, kui renderduse piir lubab, renderdab mod nii palju, kui see lubab, ja FPS näidik lisab
„(MAKS)”. Renderduse piir on seega ohutuslagi: jäta see 2x peale, kui sa just tõesti kõrgemale minna ei
taha.

### <a name="beta-render-limit"></a>Beeta renderduse piir

Renderduse piirid **4x**, **8x** ja **16x** lähevad mootori 2x-st kaugemale. Aken lõpetab siis 3D ise
joonistamise. Sinu ekraani pildist 2, 4 või 8 korda suurem peidetud pilt renderdab stseeni uuesti kuni
2x, ja filter keskmistab selle tagasi aknasse. Mängu enda ekraaniefektid, nagu retrofilter, jäävad peale.
Klõpsud töötavad nagu tavaliselt.

- **See on beeta ja äärmiselt nõudlik.** Mõeldud selleks, et proovida, milleks võimas graafikakaart
  suuteline on. Integreeritud Inteli GPU jõudis umbes 1 FPS-ini resolutsioonis 10240×5760, GeForce RTX
  3050 (6 GB) umbes 1 FPS-ini resolutsioonis 15360×8640 (vaata [Mida mootor suudab](#what-the-engine-can-do)).
- **Suurim pilt on 15360×8640 (16K):** 4320p koos 200 % supersamplinguga. Vajalik renderduse piir sõltub
  su ekraanist: 4x 4K ekraanil, 8x 1080p ja 1440p puhul, 16x väiksematel ekraanidel nagu 1366×768. Kui
  renderduse piir on madalam, renderdab mod nii palju, kui see lubab, ja FPS näidik lisab „(MAKS)”. Lisaks
  piirab Godot 4.1 iga 3D pildi 16384 pikslini külje kohta, igal graafikakaardil.
- **Lülita MSAA ja TAA välja enne, kui lähed üle 2x.** Need töötavad ka beetas, kuid korrutavad
  graafikamälu. Mõõdetud integreeritud Inteli GPU-l: umbes 26 baiti piksli kohta ilma nendeta, lisaks
  umbes 102 MSAA 8x ja 53 TAA jaoks. Resolutsioonis 15360×8640 teeb see umbes 3,5 GB ilma MSAA-ta ja
  umbes 17 GB MSAA 8x-ga. Teised kaardid erinevad. Kui graafikamälu saab otsa, mäng hangub ja tuleb
  Tegumihalduris sulgeda.
- **Krahhikaitse:** kui mäng beeta sisselülitatuna korralikult ei sulgu, läheb järgmine käivitus tagasi 2x
  renderduse piirile ja näitab lühikest teadet.

## <a name="languages"></a>Keeled

Mod järgib automaatselt **mängu enda keeleseadet**, ka siis, kui muudad seda mängu valikute menüüs mängu
töötamise ajal. Midagi pole vaja seadistada.

See räägib kõiki 16 keelt, mida mäng toetab: inglise, eesti, vene, hispaania (Ladina-Ameerika), hispaania
(Hispaania), prantsuse, itaalia, jaapani, korea, poola, portugali, saksa, türgi, ukraina, lihtsustatud
hiina ja traditsiooniline hiina keel. Võimaluse korral kasutavad tõlked mängu enda termineid (näiteks
sõnu teravate ja tühjade padrunite, diileri ja „Double or Nothing” kohta).

**Paigaldaja** räägib samu 16 keelt. See avaneb keeles, milles sa mängid. Kui sa pole mängu veel
käivitanud, kasutab see Windowsi keelt või inglise keelt, kui see pole üks neist 16-st. Keelenupp üleval
paremal muudab seda. `install.bat` ja `uninstall.bat` on inglise keeles.

Tõlked on kirjutatud selle modi jaoks ega ole ametlikud. Kui midagi sinu keeles kõlab valesti, ava julgelt
issue või pull request.

**Ka dokumentatsioon on kõigis 16 keeles:** see README, [CONTRIBUTING.md](CONTRIBUTING.md),
[SECURITY.md](SECURITY.md), [ACCESSIBILITY.md](ACCESSIBILITY.md), [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)
ja [wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-et). Iga lehe ülaosas olev keeleriba
vahetab keelt. Tõlked tehti tehisaru abiga ja need järgivad ingliskeelset teksti, mis jääb põhiversiooniks:
kui need kunagi erinevad, kehtib ingliskeelne tekst. Parandused on väga teretulnud, vaata
[CONTRIBUTING.md](CONTRIBUTING.md#translations). Issue'sid, arutelusid ja pull request'e võib kirjutada oma
keeles.

## <a name="installation"></a>Paigaldamine

> [!IMPORTANT]
> Kasuta alati [uusimat väljalaset](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest).
> Kõik vanemad versioonid jäävad GitHubi, et ajalugu oleks täielik, kuid nende paigaldajatel on
> teadaolevaid turvaprobleeme: vaata [Teadaolevad probleemid vanemates versioonides](SECURITY.md#known-problems-in-older-versions).

### <a name="option-1-the-setup-easiest"></a>Variant 1: paigaldaja (kõige lihtsam)

1. Laadi **`buckshot-roulette-modmenu-vX.Y.Z-setup.exe`** alla
   [uusimast väljalaskest](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest) ja
   käivita see.
2. Paigaldaja leiab mängu ise, ka teistest Steami teekidest. Kui see ei õnnestu, klõpsa **Muuda...** ja
   vali mängu kaustast `Buckshot Roulette.exe` (Steamis: paremklõps mängul, siis *Manage > Browse local
   files*).
3. Klõpsa **Paigalda**, siis **Käivita mäng** ja vajuta **F1**. Paigaldaja võid kohe sulgeda.

Paigaldaja avaneb sinu mängu keeles; maakera ikooniga nupp üleval paremal muudab keelt.

<p>
  <img src="../../docs/setup.png" width="49%" alt="Paigaldaja leidis mängu ja on valmis paigaldamiseks">
  <img src="../../docs/setup-done.png" width="49%" alt="Paigaldaja on valmis: käivita mäng ja vajuta F1">
</p>

**Uuendamiseks** laadi alla uusim paigaldaja ja klõpsa **Uuenda versioonile X.Y.Z**. Sinu seaded jäävad
alles. Samas aknas on ka **Paranda** ja **Eemalda mod**. Midagi muud pole vaja: Windows 10 ja 11 sisaldavad
juba .NET Framework 4, mida see kasutab.

> [!NOTE]
> Paigaldaja ei ole allkirjastatud (koodiallkirjastamise sertifikaat maksab igal aastal raha), nii et
> Windows võib näidata teadet **„Windows kaitses teie arvutit”**. Klõpsa **Lisateave**, siis **Käivita
> siiski**. Ka sinu brauser võib küsida, kas faili säilitada. Väljalaskemärkmed loetlevad faili SHA256
> kontrollsumma, nii et saad seda kontrollida käsuga
> `Get-FileHash .\buckshot-roulette-modmenu-vX.Y.Z-setup.exe`, ja selle lähtekood on kaustas
> [`setup/`](../../setup/Setup.cs). Kui eelistad exe-faili mitte käivitada, kasuta varianti 2.

### <a name="option-2-the-zip-with-installbat"></a>Variant 2: zip-fail koos install.bat-iga

1. Laadi **`buckshot-roulette-modmenu-vX.Y.Z.zip`** alla
   [uusimast väljalaskest](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest) ja
   paki see lahti.
2. Topeltklõpsa **`install.bat`**. Paigaldaja leiab Steami paigalduse automaatselt, ka teistest Steami
   teekidest.
3. Käivita mäng. Peamenüü vasakus alanurgas on mängu versiooni järel nüüd
   `- VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)` (sinu paigaldatud modi versiooniga). Vajuta **F1**.

Kui mäng on mujal, anna käsitsi kaust, mis sisaldab faili `Buckshot Roulette.exe`:

```powershell
.\install.ps1 -GamePath "D:\SteamLibrary\steamapps\common\Buckshot Roulette\Buckshot Roulette_windows"
```

Kui paigaldaja ütleb „No write access”, paremklõpsa `install.bat` ja vali **Käivita administraatorina**
(Steam on sageli paigaldatud kausta `C:\Program Files (x86)`). Paigaldaja pakub selleks ise nuppu
**Käivita administraatorina**.

Turvalisuse huvides keelduvad mõlemad paigaldajad töötamast, kui mängu kaust, kaust `mods` või mõni neist
failidest, mida nad kirjutavad, on link (sümbollink, ühenduspunkt või kõvalink), ja hoiavad töötamise ajal
kaustad avatuna, nii et neid ei saa kunagi petta mujale kirjutama. Üksikasjad on failis
[SECURITY.md](SECURITY.md).

<details>
<summary>Käsitsi paigaldamine</summary>

1. Loo mängu kaustas (seal, kus on `Buckshot Roulette.exe`) kaust `mods` ja kopeeri sinna
   `mods/buckshot_modmenu.gd`.
2. Loo exe-faili kõrvale fail `override.cfg` (UTF-8 ilma BOM-ita). Tee peab olema **absoluutne** ja
   kasutama kaldkriipse `/`:

   ```ini
   [autoload]

   BuckshotModMenu="C:/Program Files (x86)/Steam/steamapps/common/Buckshot Roulette/Buckshot Roulette_windows/mods/buckshot_modmenu.gd"
   ```

Kui `override.cfg` on juba olemas, lisa sellele kirje `[autoload]`.
</details>

## <a name="usage"></a>Kasutamine

- Mängu peamenüüs näitab `- VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)` mängu versiooni kõrval, et mod töötab
  ja milline versioon sul on. Kui see puudub, ei laadinud mäng modi (vaata lehte
  [Veaotsing](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Troubleshooting-et)).
  Kui oled mängu teise kausta või kettale teisaldanud, käivita paigaldaja uuesti: mäng leiab modi
  paigaldamisel kirjutatud täieliku tee kaudu.
- **F1** avab ja sulgeb menüü. Esimesel korral mängusessioonis mängib sissejuhatus: üks klõps näitab
  kogu teksti, järgmine avab menüü.
- **Esc** viib tagasi: lehelt pealehele ja pealehelt menüüst välja. Tagasilüke ning mängupuldi nupud Start ja
  B teevad sama, nagu mängu enda menüüs. Kui menüü on avatud, ei saa all hoitud Esc sind kogemata mängust
  välja viia.
- **F2** kasutab sinu käigul oma eset *padrun taha*, kui see on sees (modileht, vahekaart OMA ESEMED). Muidu
  jääb F2 mängule.
- Klõpsa valikut, et see sisse või välja lülitada. **Petud**, **Modid** ja **Graafika** avavad oma lehe.
- Neil lehtedel vahetavad vahekaardid seadete rühmade vahel. Klõps viib seade järgmisele väärtusele ja
  paremklõps eelmisele. **[ LÄHTESTA ]** viib kogu lehe originaali juurde tagasi ja **[ TAGASI ]** naaseb
  pealehele.
- Esimese petu või esimese modi sisselülitamiseks keset puhast mängu pead 4 sekundi jooksul teist korda
  klõpsama, et sa ei kaotaks kogemata edetabelit ja saavutusi.
- Kuni menüü on avatud, ei saa mäng mingit sisendit.
- Seaded salvestatakse faili `%APPDATA%\Godot\app_userdata\Buckshot Roulette\buckshot_modmenu.cfg`.
  Vanemate versioonide seaded võetakse üle: *petmisrežiimist* saab pett *padrunite järjekord*,
  *duellirežiimist* mod *diiler teab kõike*.

### <a name="debug-log"></a>Silumislogi

Lülita menüüs sisse **Silumislogi**, kui tahad probleemi jälitada. Mod kirjutab siis mängu kausta faili
`mods\buckshot_modmenu.log`, iga rea juures ajatempel ja kohese salvestusega, nii et midagi ei lähe kaduma,
kui mäng jookseb kokku või hangub:

- iga mängusessiooni algus ja lõpp (algus ilma lõputa tähendab, et mäng jooksis kokku või hangus), sinu
  süsteem (Windowsi versioon, protsessor, graafikakaart ja draiveri versioon, kui logi on mängu
  käivitamisel sees) ja kõik modi seaded,
- kõik, mida mod teeb (valikud, petud ja modid, graafikamuudatused, edetabeli ja saavutuste kaitse),
- see, mida kõik laua ääres niikuinii näevad: iga uus laadimine koos oma arvudega ja iga lastud või välja
  visatud padrun. Peidetud järjekord ilmub ainult siis, kui *padrunite järjekord* või *diiler teab kõike*
  on sees, kui mäng niikuinii enam arvesse ei lähe,
- FPS, 3D resolutsioon ja graafikamälu iga 10 sekundi järel, lisaks nõksud,
- mängu enda logi vead sinu viimasest mängusessioonist. Mängu exe muud käivitused vahepeal (näiteks modi
  testid või tööriistad) jäetakse vahele, nii et nende vead ei paista kunagi sinu omadena.

Logi hoiab kuni 128 MB: kui `buckshot_modmenu.log` jõuab 64 MB-ni, muutub see failiks
`buckshot_modmenu.old.log` (asendades vana) ja algab uus fail. Steami ID-d ja sinu Windowsi kasutajanimi
maskeeritakse: nimest saab `<user>` kõikjal, kus see on tee kausta nimi, ka väljaspool `C:\Users` (näiteks
Steami teegis nagu `D:\<name>\SteamLibrary`). Kui mängu kaust pole kirjutatav, läheb logi seadete kõrvale.

## <a name="fairness-and-leaderboard"></a>Ausus ja edetabel

- Mäng saadab tulemuse ainult režiimis **„Double or Nothing”**, mängu lõpus.
- **Meelespea** näitab ainult seda, mida võiksid ise meeles pidada: arvud, mille mäng püssi laadimisel
  teatab, miinus sinu silme all lastud või välja visatud padrunid. Seepärast jääb edetabel sellega
  avatuks. Kui **inverter** pöörab rauas oleva padruni ümber, ei paljasta meelespea seda. See näitab
  „RAUAS: ÜMBER PÖÖRATUD, TEADMATA” ja varasemaid arve.
- See värvib ka padrunid, mida **sina** nägid ühekordse telefoni või luubiga, ja jälgib neid, kui padruneid
  lastakse, välja visatakse või ümber pööratakse. See on sama teave, mida mäng sulle näitas. Padrunid,
  mida diiler vaatab, jäävad halliks. Pärast järgmist laadimist on kõik jälle teadmata.
- Niipea kui mängu ajal oli sees **mõni pett või mod**, kasvõi korraks, või kasutati petunuppu, märgitakse
  see mäng. Mod blokeerib siis tulemuse saatmise täpselt selle mängu jaoks ja takistab mängu **Steami
  saavutuste** avanemist mängu lõpuni. Uuesti väljalülitamine märget ei eemalda. Uus mäng algab puhtalt.
  Menüü ja padrunite näidik näitavad alati, kas praegune mäng veel loeb.
- *Diiler teab kõike* teeb mängu raskemaks, mitte kergemaks, aga muudab reegleid, nii et see loeb modiks
  nagu kõik teised.
- Kui saatmist või saavutusi ei saa turvaliselt blokeerida (näiteks pärast mängu uuendust), ei toimi petud
  ja modid selles mängus; menüü ütleb siis „PETUD EI TÖÖTA (EDETABELI KAITSE PUUDUB)”. Nii ei saada mod
  kunagi võltsitud tulemust ega ava kunagi saavutust mängus, kus olid petud või modid.
- **Mitmikmängus** on menüü ja kõik mängufunktsioonid väljas. Sisse jäävad ainult sinu valitud
  graafikaseaded, sest need muudavad ainult seda, kuidas mäng sinu ekraanile joonistatakse.

Kas meelespead peetakse edetabelis ausaks, otsustavad lõpuks arendaja ja kogukond. Mod näitab ainult
teavet, mida mäng ise teatab.

## <a name="uninstall"></a>Eemaldamine

Käivita paigaldaja ja klõpsa **Eemalda mod** või topeltklõpsa zip-failist pärit **`uninstall.bat`**.
Mõlemad kustutavad `override.cfg` (ainult siis, kui selle kirjutas see mod), taastavad paigaldamise ajal
varundatud `override.cfg` ning kustutavad modi faili, seaded ja silumislogi. Käsitsi: kustuta mängu
kaustast `override.cfg` ja `mods\buckshot_modmenu.gd`.

## <a name="how-it-works"></a>Kuidas see töötab

Buckshot Roulette töötab Godot 4 mootoril. Käivitamisel loeb Godot exe-faili kõrval olevat faili
`override.cfg` ja selle jaotise `[autoload]` kaudu laadib mäng ka modi skripti. See tähendab:

- **Ühtegi mängufaili ei muudeta:** exe-faili ei paigata, mänguarhiivi lahti ei pakita, DLL-e pole, mälu
  ei näperdata.
- Töötamise ajal loeb mod praeguse vooru olekut täpselt nii, nagu seda teevad mängu enda skriptid.
- Petud ja modid töötavad mängu enda muutujate kaudu (elud, kahju, esemete arvud, mida selle loosimine
  vaatab, selle voorude seaded) neil hetkedel, kui mäng neid ise loeb. See, mida see mängu vooruseadetes
  muudab, antakse tagasi, kui sead valiku tagasi *Originaalile* või stseen vahetub.
- Kohvri ese lisatakse mängu esemete loenditesse mängu ajal: inverteri koopia, mis näeb välja nagu mängu enda
  haavlipadrun. Mäng tõmbab seda nagu oma esemeid ja mod teeb oma töö, kui sa selle üles võtad. Välja
  lülitatuna eemaldatakse see loenditest uuesti.
- Saavutuste blokeerituna hoidmiseks annab mod mängu saavutuste haldurile asendaja samade kahe
  funktsiooniga, mis ei ava midagi, ainult selle mängu jaoks. Tulemuse saatmine blokeeritakse samamoodi.
- Peamenüüs lisab see oma rea mängu versioonisildi tekstile. Seal ei muutu midagi muud: versioon, mida
  mäng võrdleb, kui liitud mitmikmängu ootealaga, on eraldi väärtus ja mitmikmängu stseene ei puudutata.
- Graafikaleht kasutab Godot enda renderdusseadeid (renderduse skaala, servade silumine, tekstuurifiltrid,
  varjukaardi suurus ja filter, stseeni särituse ja helgi, triibude silumine, VSync, kaadrisageduse lagi)
  ning näitab või peidab mängu enda värvide vähendamise filtrit. Teravustamine on modi väike
  ekraanivarjutaja, mis on pandud ainult 3D pildile. Beeta renderduse piiri jaoks lisab see oma peidetud
  viewport'i, mis näitab sama 3D stseeni. See ei puuduta mängu seadete faili ja [ LÄHTESTA ] taastab
  algsed väärtused.
- Oma näidiku jaoks kasutab see paigaldatud mänguga kaasas olevat pikslilist fonti. Fonti siin kaasas ei
  ole.
- Paigaldaja (`setup/Setup.cs`, väike Windows Formsi programm, tekstid failis `setup/Strings.cs`)
  sisaldab modi faili ja kirjutab täpselt samad kaks asja nagu `install.ps1`: modi faili kausta `mods\` ja
  `override.cfg`. See leiab mängu Steami enda teekide loendi kaudu ega muuda sinu arvutis midagi muud.
  Sinu keeles avanemiseks loeb see ainult keeleseadet mängu enda valikute failis. Kumbki paigaldaja ei
  laadi midagi alla.

## <a name="compatibility"></a>Ühilduvus

- Testitud mänguga **Buckshot Roulette V2.2.0 (Steam)** Windowsis.
- Menüü ja mängufunktsioonid: ainult üksikmäng. Graafikaseaded kehtivad ka mitmikmängus.
- Mängu uuendused võivad modi katki teha. Kui see juhtub, eemalda see lihtsalt (paigaldaja või
  `uninstall.bat`) või oota uuendust.

## <a name="help-and-community"></a>Abi ja kogukond

- **Küsimused ja abi:** küsi jaotises [Discussions → Q&A](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions/categories/q-a).
- **Nõuanded ja ideed:** jaga neid jaotises [Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions).
- **KKK ja veaotsing:** vaata [wikit](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-et).
- **Vead ja tõlkeparandused:** ava [issue](https://github.com/Rheinwolf/buckshot-roulette-modmenu/issues/new/choose).
- **Kaastöö:** vaata [CONTRIBUTING.md](CONTRIBUTING.md). Palun järgi [käitumisjuhendit](CODE_OF_CONDUCT.md).
- **Turvaprobleemid:** teata neist privaatselt, vaata [SECURITY.md](SECURITY.md).
- **Ligipääsetavus:** vaata [ACCESSIBILITY.md](ACCESSIBILITY.md).

## <a name="credits"></a>Tänusõnad

- **Mod:** tegi [Rheinwolf](https://github.com/Rheinwolf).
- **Oma eseme *padrun taha* idee:** [u/StinkySlinky1218](https://www.reddit.com/user/StinkySlinky1218/)
  Redditis, kes pakkus välja oma esemed, näiteks sellise, mis saadab praeguse padruni taha. Aitäh!
- **Ekraanipildid:** kausta `docs/` pildid näitavad mängu enda sisu, renderdatud selle enda mootoriga
  modi seadetega.
- **Buckshot Roulette:** **Mike Klubnika** mäng, välja andnud **CRITICAL REFLEX**. Mod töötab mängu sees
  ja kasutab selle pikslilist fonti, kuid selles hoidlas pole mingit mängu sisu.

## <a name="license"></a>Litsents

Selle modi kood on [MIT litsentsi](../../LICENSE) all. Buckshot Roulette ja kogu mängu sisu, ka ekraanipiltidel
nähtav, kuuluvad nende vastavatele omanikele.

## <a name="project-statistics"></a>Projekti statistika

Modi suurust näitab [ingliskeelse README](../../README.md#project-statistics) tabel, mida uuendatakse iga
muudatusega automaatselt.
