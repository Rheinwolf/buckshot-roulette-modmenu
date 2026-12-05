<!-- translation: ACCESSIBILITY.md 56eb904186100bcd -->
# <a name="accessibility"></a>Ligipääsetavus

<!-- languages -->
[English](../../ACCESSIBILITY.md) · **Eesti** · [Русский](../ru/ACCESSIBILITY.md) · [Español (Latinoamérica)](../es-419/ACCESSIBILITY.md) · [Español (España)](../es/ACCESSIBILITY.md) · [Français](../fr/ACCESSIBILITY.md) · [Italiano](../it/ACCESSIBILITY.md) · [日本語](../ja/ACCESSIBILITY.md) · [한국어](../ko/ACCESSIBILITY.md) · [Polski](../pl/ACCESSIBILITY.md) · [Português](../pt/ACCESSIBILITY.md) · [Deutsch](../de/ACCESSIBILITY.md) · [Türkçe](../tr/ACCESSIBILITY.md) · [Українська](../uk/ACCESSIBILITY.md) · [简体中文](../zh-Hans/ACCESSIBILITY.md) · [繁體中文](../zh-Hant/ACCESSIBILITY.md)
<!-- /languages -->

> [!NOTE]
> See leht on tõlgitud inglise keelest tehisintellekti abiga. Põhiversioon on [ingliskeelne tekst](../../ACCESSIBILITY.md); kui need erinevad, kehtib ingliskeelne. Parandused on väga oodatud: [kuidas aidata](../../CONTRIBUTING.md#translations).

Seda modi peaks saama kasutada võimalikult palju mängijaid. See leht kirjeldab, mida see täna toetab,
millised on selle teadaolevad piirangud ja kuidas takistusest teatada.

## <a name="what-the-mod-does"></a>Mida mod teeb

- **Tekst, mitte ainult värv:** meelespea näitab arve tekstina („TERAVAID 3”, „TÜHJE 2”) ja edetabeli
  olek on kirjas sõnadega („EDETABEL: JAH / EI”), mitte ainult värviga märgitud.
- **Kuju, mitte ainult värv:** padrunite reas on padrun, mida sa pole näinud, tühi hall kontuur, ja
  padrun, mida sa tead, on täis plokk messingist põhjaga. Nii erinevad teadaolevad ja tundmatud padrunid
  ka kuju poolest.
- **Värvipimeduse režiim:** kui mängu enda värvipimeduse valik on sees, kasutavad padrunid mängu
  värvipimeduse värve (valge = terav, tumehall = tühi).
- **Rahulik näidik:** arvud ja padrunite rida jäävad ekraanile kogu vooru ajaks, ka kahe laadimise vahel
  („TERAVAID 0 TÜHJE 0”), selle asemel et ilmuda ja kaduda.
- **Suur näidik:** valik „Suur näidik” teeb padrunite näidiku kaks korda suuremaks.
- **Liigutatavad näidikud:** graafikalehe vahekaardil EKRAAN saab padrunite näidiku ja FPS näidiku
  kumbagi panna ükskõik millisesse nurka või üles või alla keskele, näiteks sinna, kus neid on lihtsam
  näha või kus need midagi ei kata. Kui nad jagavad sama kohta, liigub FPS näidik padrunite näidiku
  kohale, selle asemel et seda katta.
- **Graafikaleht:** mängu retrofiltri (selle värvide vähendamise) saab sujuvate värviüleminekute jaoks
  välja lülitada, ja iga 3D resolutsioon peale *Originaal* joonistab ka tekstid ja menüüd akna
  resolutsioonis, nii et piksliliku fondi servad on teravamad. Iga väärtuseni jõuab ainult vasaku
  hiirenupuga, sest väärtused käivad ringiratast. Paremklõps (eelmine väärtus) on vaid otsetee.
- **Heledus ja teravustamine:** graafikalehe vahekaardil EKRAAN saab 3D stseeni heledamaks (kuni 200 %)
  või tumedamaks (kuni 50 %) teha, näiteks kui mängu pimedaid ruume on raske näha või heledad stseenid
  on ebamugavad. Teravustamine teeb 3D stseeni servad ja tekstuurid selgemaks. Kumbki ei muuda menüüsid
  ega tekste.
- **Kerimata vahekaardid:** graafika-, petu- ja modilehed on jaotatud vahekaartideks (näiteks
  KVALITEET, DETAILID, EKRAAN), nii et iga seade mahub ekraanile ilma kerimata. Vahekaarte vahetatakse
  vasakklõpsuga ja tärn (\*) vahekaardi nime kõrval näitab, et seal on mõnda seadet muudetud, märgina ja
  mitte ainult värvina.
- **Sulle sobiv mäng:** kui mäng on liiga raske, kiire või stressirohke, saavad petud ja modid seda
  leevendada: *padrunite järjekord* võtab ära lugemise ja meelespidamise, *haavamatu*, *täida elud* või
  rohkem elusid (modileht) võtavad surve maha. Need maksavad ainult selle mängu edetabelikoha ja Steami
  saavutused. Vastupidi, *diiler teab kõike* teeb mängu raskemaks.
- **Vähem soojust ja ventilaatorimüra:** FPS piir piirab kaadrisagedust, mis võib arvuti vaiksemaks
  teha.
- **Turvaline tagasitulek graafika betast:** beeta renderduse piir hoiatab lehel endal, et MSAA ja TAA
  tuleks enne välja lülitada. Kui mäng beta sisselülitatuna siiski korralikult ei sulgu, läheb järgmine
  käivitus tagasi mootori 2x peale, nii et mäng ja menüü jäävad kättesaadavaks.
- **16 keelt:** mod järgib automaatselt mängu keeleseadet.
- **Seaded jäetakse meelde** mängusessioonide vahel, nii et sead kõik paika ainult üks kord.
- **Juhuslikke sisestusi pole:** kuni menüü on avatud, ei saa mäng mingit sisendit. Ainus ajastatud
  toiming on puhtas mängus esimese petu või esimese modi kinnitusklõps (teine klõps 4 sekundi jooksul),
  mis takistab neid kogemata sisse lülitamast.

## <a name="the-setup"></a>Paigaldaja

- **Klaviatuur:** **Tab** liigub nuppude vahel, **Enter** käivitab põhitoimingu (Paigalda, Uuenda,
  Käivita mäng) ja **Esc** sulgeb akna või tühistab eemaldamise küsimuse. Valitud nupul on nähtav raam.
- **Ekraanilugejad:** iga nupp tutvustab end nupuna koos oma nimega, kausta kaart loetakse kui „Mängu
  kaust: ...” ja oleku kaart ütleb oma pealkirja ja teksti. Seda kontrolliti Windowsi
  ligipääsetavusliidese (MSAA) kaudu, mida kasutavad NVDA ja Jutustaja, kuid mitte veel päris
  ekraanilugeja sessioonis, nii et tagasiside on teretulnud.
- **Mitte ainult värv:** igal olekul on värvilise märgi kõrval pealkiri sõnadega („Mäng leitud. Valmis
  paigaldamiseks.”, „Mängu kausta ei saa kirjutada.”).
- **Skaleerimine:** aken järgib Windowsi ekraani skaleerimist ja joonistatakse ekraani enda
  resolutsioonis, nii et tekst jääb teravaks.
- **16 keelt:** paigaldaja avaneb mängu keeles (või Windowsi keeles, kui mängu pole veel käivitatud).
  Keelenupp üleval paremal muudab keelt hiire või klaviatuuriga (mine sinna Tabiga, siis Enter ja
  nooleklahvid). Pikad tekstid murduvad ja aken kasvab, et need ära mahutada, nii et üheski keeles ei
  lõigata midagi ära.
- Kui paigaldaja sul ei tööta, teeb zip-failist pärit `install.bat` sama asja konsooliaknas.

## <a name="supported-environment"></a>Toetatud keskkond

- Buckshot Roulette V2.2.0, Steami versioon, Windowsis.
- Hiir ja klaviatuur.

## <a name="known-limitations"></a>Teadaolevad piirangud

- **Menüü jaoks on vaja hiirt.** F1 avab ja sulgeb menüü, kuid valikuid saab muuta ainult hiireklõpsuga.
  Menüüs pole veel klaviatuuri ega mängupuldiga liikumist.
- **F1 klahvi ei saa muuta** teise klahvi vastu.
- **Väike piksliline font.** Mod kasutab mängu pikslilist fonti, mis on loodud mängu resolutsioonile
  960×540. Menüüd ennast ei saa suuremaks teha, ainult padrunite näidikut (valikuga „Suur näidik”).
  Kõrgem 3D resolutsioon graafikalehel teeb fondi teravamaks, aga mitte suuremaks.
- **Värvid padrunite reas.** Teadaolevad padrunid (*padrunite järjekorraga* kõik, muidu need, mida nägid
  ühekordse telefoni või luubiga) paistavad punaste (terav) ja siniste (tühi) plokkidena, rauas oleva
  padruni all on kollane märk. Real pole veel tekstilist alternatiivi; selle kohal olevad arvud on seda.
- **Ekraanilugejate tuge pole.** Mäng ise ei ava oma kasutajaliidest ekraanilugejatele, nii et mod ei saa
  seda ka teha.

## <a name="report-a-barrier"></a>Teata takistusest

Kui midagi modis on sinu jaoks raske või võimatu kasutada, ava issue vormiga
[**Accessibility barrier**](https://github.com/Rheinwolf/buckshot-roulette-modmenu/issues/new?template=accessibility.yml)
või alusta arutelu jaotises
[Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions). Kirjelda, mida sa
proovisid teha, mis sind takistas ja soovi korral, mis aitaks. Võid kirjutada eesti keeles.
