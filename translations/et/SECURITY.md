<!-- translation: SECURITY.md f8e959e0310e7bd4 -->
# <a name="security-policy"></a>Turvapoliitika

<!-- languages -->
[English](../../SECURITY.md) · **Eesti** · [Русский](../ru/SECURITY.md) · [Español (Latinoamérica)](../es-419/SECURITY.md) · [Español (España)](../es/SECURITY.md) · [Français](../fr/SECURITY.md) · [Italiano](../it/SECURITY.md) · [日本語](../ja/SECURITY.md) · [한국어](../ko/SECURITY.md) · [Polski](../pl/SECURITY.md) · [Português](../pt/SECURITY.md) · [Deutsch](../de/SECURITY.md) · [Türkçe](../tr/SECURITY.md) · [Українська](../uk/SECURITY.md) · [简体中文](../zh-Hans/SECURITY.md) · [繁體中文](../zh-Hant/SECURITY.md)
<!-- /languages -->

> [!NOTE]
> See leht on tõlgitud inglise keelest tehisintellekti abiga. Põhiversioon on [ingliskeelne tekst](../../SECURITY.md); kui need erinevad, kehtib ingliskeelne. Parandused on väga oodatud: [kuidas aidata](../../CONTRIBUTING.md#translations).

## <a name="supported-versions"></a>Toetatud versioonid

Parandusi saab ainult uusim versioon.

| Versioon | Toetatud |
|---|---|
| 1.8.x | jah |
| vanemad | ei, palun uuenda |

## <a name="known-problems-in-older-versions"></a>Teadaolevad probleemid vanemates versioonides

Iga versioon, alates kõige esimesest, jääb GitHubi koos oma väljalaskega, et ajalugu oleks täielik. Neil
versioonidel on paigaldajates teadaolevaid turvaprobleeme ja nende väljalaskemärkmete alguses on hoiatus.
Kasuta alati [uusimat väljalaset](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest).

| Probleem | Versioonid | Parandatud |
|---|---|---|
| Paigaldaja ei kontrolli linke: mängu kaustas olev sümbolink, ühenduspunkt või kõvalink võib panna selle faile mujale kirjutama või mujalt kustutama (CWE-59) | 0.9.9 kuni 1.6.1 | 1.6.2 (osaliselt), 1.6.6 |
| Silumislogi (vaikimisi väljas) võib näidata Windowsi kasutajanime teedel väljaspool `C:\Users` (CWE-532) | 1.5.0 kuni 1.6.1 | 1.6.2 |
| Paigaldajad kontrollivad linke ainult tee järgi: kontrolli ja kirjutamise vahel vahetatud link, kõvalink või link mängu kaustast kõrgemal töötavad endiselt (CWE-59, CWE-61, CWE-367) | 1.6.2 kuni 1.6.5 | 1.6.6 |
| Paigaldaja laadib Windowsi DLL-e kaustast, kust see käivitati, nii et kõrvale pandud DLL käivitatakse (CWE-427) | 1.6.2 kuni 1.6.5 | 1.6.6 |
| Registrist ja Steami failidest pärit teid kasutatakse kontrollimata, nii et muudetud väärtus võiks näiteks panna Windowsi võrguühiskausta poole pöörduma (CWE-22) | 0.9.9 kuni 1.6.7 | 1.6.8 |

Neist teatas GitHubi koodi skaneerimine (hoiatused #2 kuni #10, #13, #14 ja #17). Mängusisest modi ennast
need kunagi ei puudutanud.

## <a name="what-counts-as-a-security-problem"></a>Mis on turvaprobleem

Mod on GDScripti fail, mille mäng käivitamisel laadib. See töötab samade õigustega nagu mäng ise.
Paigaldajad kirjutavad mängu kausta `override.cfg` ja modi faili: `install.ps1` (zip-failist) ja
paigaldaja exe (`setup/Setup.cs`), mis sisaldab modi faili. Mõlemad käivitavad failide jaoks sama koodi:
C# ploki failis `install.ps1`, mille paigaldaja kompileerimine sisse ehitab. Kumbki ei laadi midagi alla.

Paigaldaja exe ei ole allkirjastatud. Iga väljalase loetleb exe ja zip-faili SHA256 kontrollsumma, nii et
saad kontrollida, kas sinu allalaaditud fail on see, mis on sellest hoidlast ehitatud.

Paigaldajad töötavad sageli administraatorina ja Steami teegid on sageli kirjutatavad igale arvuti
kasutajale. Seepärast ei tohi keegi, kes saab mängu kausta kirjutada, saada paigaldajaid teistele
failidele suunata:

- Mängu kaust, `mods` ja seadete kaust avatakse üks kord ja hoitakse avatuna, kuni paigaldaja töötab, nii
  et neid ei saa vahepeal ümber nimetada ega lingiga asendada. Iga fail avatakse nende suhtes, nii et
  ühtegi teed ei lahendata kaks korda.
- Lingid lükatakse tagasi: sümbollingid, ühenduspunktid ja kõvalingid, kontrollitakse avatud faili enda
  pealt.
- Olemasolevasse faili ei kirjutata midagi. Uus sisu läheb uude faili, mis võtab seejärel nime üle, nii
  et isegi viimasel hetkel vahetatud fail asendatakse, mitte ei kirjutata selle kaudu.
- `override.cfg` saab mängu kausta tegeliku tee, ilma linkideta.
- Kui kaust teel modi seadeteni on link, jätab eemaldaja seaded rahule.
- Paigaldajatest väljastpoolt tulevaid teid (Steami kaust registris, Steami teekide loend, mängu kausta
  nimi Steami manifestis, `--path`) kasutatakse ainult siis, kui need on lihtsad absoluutsed teed: ilma
  `..` osadeta, ilma seadmeteedeta nagu `\\?\` ja Steami kaustad ainult kohalikul kettal. Nii ei saa
  rikutud või muudetud väärtus saata paigaldajaid mujale ega panna Windowsi võrguühiskausta poole
  pöörduma.
- Paigaldaja laadib Windowsi DLL-e ainult kaustast `System32`, mitte kunagi kaustast, kuhu see alla
  laaditi.

Silumislogi maskeerib Steami ID-d ja Windowsi kasutajanime kõikjal, kus see esineb tee kausta nimena.

Need kaitsed tulid versioonides 1.6.2 ja 1.6.6 ning teede kontroll versioonis 1.6.8, iga kord pärast seda,
kui GitHubi koodi skaneerimine nõrgad kohad välja tõi.
Iga skaneerimise kirjeldatud rünnak on taasloodud testis
([`.github/tests/installer_test.ps1`](../../.github/tests/installer_test.ps1)), mis töötab iga pushi korral
mõlema paigaldaja vastu.

Teata näiteks:

- paigaldajast (`install.ps1` või paigaldaja exe), mis kirjutab, kustutab või kirjutab üle faile
  väljaspool mängu kausta või modi seadete faili,
- modist või paigaldajast, mis käivitab koodi või laadib faile kohtadest, kust ei peaks,
- millestki, mis võiks paljastada isikuandmeid, näiteks sinu Steami nime või Steami ID-d.

Turvaprobleemid ei ole (nende jaoks kasuta tavalist issue'd või Discussions):

- vead, krahhid või valed arvud modis,
- viisid mängus endas petta. Mod töötab ainult üksikmängus ja blokeerib edetabeli ning Steami saavutused
  mängus, kus mõni pett või mod oli sees.

## <a name="how-to-report"></a>Kuidas teatada

Palun **ära ava avalikku issue'd** turvaprobleemide kohta.

Teata selle asemel privaatselt GitHubi kaudu:
[**Report a vulnerability**](https://github.com/Rheinwolf/buckshot-roulette-modmenu/security/advisories/new)
(vahekaart Security, siis „Report a vulnerability”).

Kirjuta, mida leidsid, kuidas seda korrata ja millist versiooni kasutasid. See on hobiprojekt, nii et
kindlat vastamisaega pole, kuid teated vaadatakse läbi nii kiiresti kui võimalik. Võid kirjutada eesti
keeles.
