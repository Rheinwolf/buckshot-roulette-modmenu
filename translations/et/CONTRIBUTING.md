<!-- translation: CONTRIBUTING.md e9b9f39391a80402 -->
# <a name="contributing"></a>Kaastöö

<!-- languages -->
[English](../../CONTRIBUTING.md) · **Eesti** · [Русский](../ru/CONTRIBUTING.md) · [Español (Latinoamérica)](../es-419/CONTRIBUTING.md) · [Español (España)](../es/CONTRIBUTING.md) · [Français](../fr/CONTRIBUTING.md) · [Italiano](../it/CONTRIBUTING.md) · [日本語](../ja/CONTRIBUTING.md) · [한국어](../ko/CONTRIBUTING.md) · [Polski](../pl/CONTRIBUTING.md) · [Português](../pt/CONTRIBUTING.md) · [Deutsch](../de/CONTRIBUTING.md) · [Türkçe](../tr/CONTRIBUTING.md) · [Українська](../uk/CONTRIBUTING.md) · [简体中文](../zh-Hans/CONTRIBUTING.md) · [繁體中文](../zh-Hant/CONTRIBUTING.md)
<!-- /languages -->

> [!NOTE]
> See leht on tõlgitud inglise keelest tehisintellekti abiga. Põhiversioon on [ingliskeelne tekst](../../CONTRIBUTING.md); kui need erinevad, kehtib ingliskeelne. Parandused on väga oodatud: [kuidas aidata](../../CONTRIBUTING.md#translations).

Aitäh, et tahad seda modi aidata! See on väike hobiprojekt, nii et iga veateade, tõlkeparandus ja idee on
teretulnud.

Palun järgi [käitumisjuhendit](CODE_OF_CONDUCT.md) issue'des, aruteludes ja pull request'ides.

## <a name="questions-and-help"></a>Küsimused ja abi

Küsimused, abi ja nõuanded kuuluvad jaotisesse [Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions),
mitte issue'desse. [Wikis](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-et) on KKK ja
veaotsingu leht.

## <a name="reporting-bugs"></a>Vigadest teatamine

Ava issue vormiga **Bug report** ja lisa:

- modi versioon (näidatakse menüü paremas ülanurgas) ja mängu versioon,
- keel, millele mäng on seatud,
- mida sa tegid, mis juhtus ja mida ootasid,
- võimaluse korral mängu logist `[ModMenu]` read.

Logi asub kohas `%APPDATA%\Godot\app_userdata\Buckshot Roulette\logs\godot.log`. See kirjutatakse täies
mahus alles mängu sulgemisel, nii et sulge enne mäng.

> [!WARNING]
> Mängu logi võib sisaldada sinu **Steami nime ja Steami ID-d**. Kleebi ainult `[ModMenu]` read ja
> vearead ning eemalda enne postitamist kõik isiklik.

Turvaprobleemidest (näiteks paigaldajas) **ei tohi** teatada avalikus issue's. Vaata
[SECURITY.md](SECURITY.md).

## <a name="translations"></a>Tõlked

Mod järgib mängu keeleseadet ja räägib kõiki mängu 16 keelt. Tõlkeid pole emakeelekõnelejad üle vaadanud,
nii et parandused on väga teretulnud.

- Väike parandus: ava issue vormiga **Translation fix**.
- Suuremad muudatused: ava pull request.

Kõik tekstid on tabelis `STRINGS` faili [`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd) lõpus. Iga
keel kasutab mängu enda keelekoodi (`EN`, `EE`, `RU`, `ES LATAM`, `ES`, `FR`, `IT`, `JA`, `KO`, `PL`,
`PT`, `DE`, `TR`, `UA`, `ZHS`, `ZHT`). Kui muudad tõlget:

- Hoia alles iga võti. Inglise keel (`EN`) on võrdlusalus.
- Jäta kohatäited täpselt nii, nagu need on (`%d` arvude jaoks, `%s` teksti jaoks).
- Hoia reavahetused `\n` seal, kus need on ingliskeelses tekstis, et menüü säilitaks oma paigutuse.
- Kasuta mängu enda sõnu, kus need olemas on (teravad ja tühjad padrunid, diiler, „Double or Nothing”,
  inverter). Sea mäng oma keelele ja vaata, kuidas see neid asju nimetab.
- Hoia suurtähtstiili kirjades, millel see on, nagu mäng seda teeb.

Paigaldajal on oma, lühem tabel: [`setup/Strings.cs`](../../setup/Strings.cs), samade keelekoodidega. Kehtivad
samad reeglid, kohatäideteks on `{0}` ja `{1}`. Steami menüünimed (*Manage*, *Browse local files*) peavad
vastama sellele, mida Steam selles keeles näitab. Pärast muudatust ehita paigaldaja (vaata allpool) ja
vaata akent oma keeles: käivita see valikuga `--lang <code>`, näiteks `--lang PL`.

### <a name="the-documentation"></a>Dokumentatsioon

README, see fail, [SECURITY.md](SECURITY.md), [ACCESSIBILITY.md](ACCESSIBILITY.md),
[CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) ja wiki on tõlgitud samasse 15 keelde. Tõlked tehti tehisaru
abiga ja inglise keel jääb põhiversiooniks. Hoidla tõlked on kaustas [`translations/`](../../translations), üks
kaust keele kohta (`et`, `ru`, `es-419`, `es`, `fr`, `it`, `ja`, `ko`, `pl`, `pt`, `de`, `tr`, `uk`,
`zh-Hans`, `zh-Hant`), samade failinimedega nagu inglise keeles. Ühe keele wiki lehed lõpevad selle
koodiga, näiteks `FAQ-et`.

- Paranda tõlget pull request'iga, mis muudab ainult seda faili, või wiki puhul vormiga
  **Translation fix**.
- Jäta esimene rida (`<!-- translation: ... -->`), keeleriba ja lingid nii, nagu need on.
- Esimene rida sisaldab selle ingliskeelse teksti kontrollsummat, millest tõlge tehti. Kui ingliskeelne
  tekst muutub, ei läbi allpool olev kontroll enne, kui ka tõlked on uuendatud, nii et need ei saa maha
  jääda. Kui muudad ingliskeelset dokumenti, maini seda oma pull request'is; sa ei pea seda ise tõlkima.
- Issue'sid, arutelusid ja pull request'e võib kirjutada oma keeles.

## <a name="code"></a>Kood

- Kogu mod on üks GDScripti fail mängu Godot 4.1 mootori jaoks:
  [`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd).
- Tee taandeid tabeldusmärkidega, nagu ülejäänud failis.
- Koodikommentaarid, logiread, commit'i sõnumid ja dokumentatsioon on **inglise** keeles.
- Ainult üksikmäng. Funktsioone, mis annavad mitmikmängus eelise või saadavad võltsitud tulemusi, vastu ei
  võeta. Kõik, mis näitab rohkem kui meelespea või muudab reegleid (petud ja modid), peab selle mängu
  jaoks blokeerima edetabeli ja Steami saavutused.

### <a name="testing"></a>Testid

Kõik automaatsed kontrollid käivituvad hoidla kaustas ühe käsuga:

```powershell
powershell -ExecutionPolicy Bypass -File .github\check.ps1
```

See võtab umbes minuti ja lõpeb sõnadega „All good” või nimetab kontrollid, mis ei läbinud:

- **Hoidla:** ainult lubatud tüüpi modi failid (mitte kunagi mänguandmeid), üheski failis pole Steami
  ID-sid, Windowsi kasutajakaustu ega privaatseid e-posti aadresse, skriptid puhtas ASCII-s, õiged
  reavahetused.
- **Versioonid:** modi `VERSION` vastab README-le, veavormile ja SECURITY.md-le.
- **PowerShelli skriptid:** [PSScriptAnalyzer](https://github.com/PowerShell/PSScriptAnalyzer) ei leia
  hoiatusi ega vigu.
- **Modi skript:** kompileerub Godot 4.1.1-s, mängu mootoris, ja selle tekstid on kõigis 16 keeles
  täielikud, samade kohatäidetega nagu inglise keeles.
- **Paigaldaja:** ehitub ja selle tekstid on kõigis 16 keeles täielikud.
- **Paigaldajad:** [`.github/tests/installer_test.ps1`](../../.github/tests/installer_test.ps1) paigaldab,
  uuendab ja eemaldab modi `install.ps1`, mõlema .bat-faili ja paigaldajaga ajutises kaustas olevatel
  võltsitud mängukaustadel ning proovib [SECURITY.md](SECURITY.md) linkide rünnakuid mõlema paigaldaja
  vastu.
- **README:** statistikatabel vastab väljundile `.github\project-stats.ps1 -Markdown`.
- **Tõlked:** igal keelel on kõik viis tõlgitud dokumenti, igaüks tehtud praegusest ingliskeelsest
  tekstist (kontrollsumma selle esimesel real), ja keeleribad seovad need kõik. Paks ja kaldkiri peavad GitHubis kõigis dokumentides õigesti näha olema, ka korea, jaapani või hiina teksti kõrval.

Esimene käivitus laadib Godot 4.1.1 ja PSScriptAnalyzer 1.25.0 alla nendes kindlates versioonides (nende
kontrollsummasid kontrollitakse) kausta `%LOCALAPPDATA%\buckshot-modmenu-check`. Sinu mängu ja modi
seadeid ei puudutata. `-Step build,installers` käivitab ainult osa kontrollidest (nimed on skriptis).

GitHub käivitab samad kontrollid iga pushi ja pull request'i korral
([`.github/workflows/check.yml`](../../.github/workflows/check.yml)); tulemus näidatakse commit'i kõrval.

Seejärel käivita `install.bat` ja proovi muudatust mängus.

### <a name="the-setup"></a>Paigaldaja

Graafiline paigaldaja on [`setup/Setup.cs`](../../setup/Setup.cs), tekstid on failis
[`setup/Strings.cs`](../../setup/Strings.cs); see on C# 5 Windows Formsi programm, mida iga Windows 10 ja 11
.NET Framework 4 kompilaator suudab ehitada, nii et SDK-d ega allalaadimist pole vaja:

```powershell
powershell -ExecutionPolicy Bypass -File setup\build.ps1
```

See kirjutab `setup\bin\buckshot-roulette-modmenu-vX.Y.Z-setup.exe` (modi fail sees, versioon võetakse
modi `VERSION` väärtusest) ja näitab selle SHA256 kontrollsummat. `setup\bin` ei lähe commit'i.

Mõlema paigaldaja failitoimingud on üks kooditükk: C# plokk (`$ModFilesCode`) failis
[`install.ps1`](../../install.ps1), mille `install.ps1` laadib käsuga `Add-Type` ja `build.ps1` kompileerib
paigaldajasse. Muuda paigaldamist ja eemaldamist ainult seal, jää C# 5 ja ASCII juurde ning järgi selle
reegleid (vaata [SECURITY.md](SECURITY.md)): kaustad hoitakse avatuna, failid avatakse nende suhtes,
lingid lükatakse tagasi, olemasolevasse faili ei kirjutata midagi. Paigaldaja võib töötada ka ilma
aknata (`--install` või `--uninstall`, soovi korral koos `--path "<game folder>"`), mis on mugav selle
proovimiseks mängu kausta koopial. `--lang <code>` avab akna tuvastatud keele asemel ühes 16 keelest
(mängu kood nagu `DE` või `ES LATAM` või Windowsi nimi nagu `pt-BR`).

## <a name="no-game-data"></a>Mänguandmeid pole

> [!IMPORTANT]
> See hoidla ei tohi kunagi sisaldada mänguandmeid: mängufaile, väljavõetud skripte ega stseene,
> mudeleid, tekstuure, helisid ega fonte. Pull request'id, mis lisavad midagi sellist, suletakse. Siia
> kuuluvad ainult modi kood, paigaldaja ja dokumentatsioon.

## <a name="pull-requests"></a>Pull request'id

1. Tee hoidlast fork ja loo haru.
2. Tee oma muudatus ja testi seda, nagu ülal kirjeldatud (`.github\check.ps1` ja mängus).
3. Uuenda kõike, mis muudatust kirjeldab: [README.md](README.md), selle hoidla teisi dokumente ja
   ekraanipilte kaustas `docs/`. Wikit saavad muuta ainult kaastöötajad, nii et kirjuta oma pull
   request'is, millised wiki lehed vajavad muudatusi.
4. Ava pull request ja täida kontrollnimekiri.

GitHub käivitab seejärel pull request'il kontrollid ja oma koodi skaneerimise. Pull request läheb harusse
`main` täpselt ühe commit'ina, nii et selle haru statistikatabel loeb seda üheks commit'iks, olenemata
sellest, mitu neid on. Igast ühendatud pull request'ist saab oma versiooninumbriga väljalase. Hooldaja
muudatused käivad sama teed, pull request'i kaudu.

Kaastööga nõustud, et sinu panus on [MIT litsentsi](../../LICENSE) all.
