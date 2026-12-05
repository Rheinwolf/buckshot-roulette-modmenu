<!-- translation: CONTRIBUTING.md e9b9f39391a80402 -->
# <a name="contributing"></a>Katkıda bulunma

<!-- languages -->
[English](../../CONTRIBUTING.md) · [Eesti](../et/CONTRIBUTING.md) · [Русский](../ru/CONTRIBUTING.md) · [Español (Latinoamérica)](../es-419/CONTRIBUTING.md) · [Español (España)](../es/CONTRIBUTING.md) · [Français](../fr/CONTRIBUTING.md) · [Italiano](../it/CONTRIBUTING.md) · [日本語](../ja/CONTRIBUTING.md) · [한국어](../ko/CONTRIBUTING.md) · [Polski](../pl/CONTRIBUTING.md) · [Português](../pt/CONTRIBUTING.md) · [Deutsch](../de/CONTRIBUTING.md) · **Türkçe** · [Українська](../uk/CONTRIBUTING.md) · [简体中文](../zh-Hans/CONTRIBUTING.md) · [繁體中文](../zh-Hant/CONTRIBUTING.md)
<!-- /languages -->

> [!NOTE]
> Bu sayfa yapay zekâ yardımıyla İngilizceden çevrildi. Esas olan [İngilizce sürümdür](../../CONTRIBUTING.md); farklılık olursa İngilizce sürüm geçerlidir. Düzeltmeler her zaman memnuniyetle karşılanır: [nasıl yardım edilir](../../CONTRIBUTING.md#translations).

Bu moda yardım etmek istediğin için teşekkürler! Bu küçük bir hobi projesi, bu yüzden her hata bildirimi,
çeviri düzeltmesi ve fikir memnuniyetle karşılanır.

Issue'larda, tartışmalarda ve pull request'lerde lütfen [Davranış Kurallarına](CODE_OF_CONDUCT.md) uy.

## <a name="questions-and-help"></a>Sorular ve yardım

Sorular, yardım ve ipuçları issue'lara değil, [Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions)
bölümüne gider. [Wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-tr)'de bir SSS ve bir
sorun giderme sayfası var.

## <a name="reporting-bugs"></a>Hata bildirme

**Bug report** formuyla bir issue aç ve şunları belirt:

- mod sürümü (menünün sağ üstünde gösterilir) ve oyun sürümü,
- oyunun hangi dile ayarlı olduğu,
- ne yaptığın, ne olduğu ve ne beklediğin,
- yapabiliyorsan oyun kaydındaki `[ModMenu]` satırları.

Kayıt `%APPDATA%\Godot\app_userdata\Buckshot Roulette\logs\godot.log` konumundadır. Tamamı ancak oyun
kapanınca yazılır, bu yüzden önce oyundan çık.

> [!WARNING]
> Oyun kaydı **Steam adını ve Steam kimliğini** içerebilir. Yalnızca `[ModMenu]` satırlarını ve hata
> satırlarını yapıştır, paylaşmadan önce kişisel olan her şeyi çıkar.

Güvenlik sorunları (örneğin kurulum programında) herkese açık bir issue'da **bildirilmemelidir**. Bkz.
[SECURITY.md](SECURITY.md).

## <a name="translations"></a>Çeviriler

Mod oyunun dil ayarını izler ve oyunun 16 dilinin hepsini konuşur. Çeviriler ana dili bu diller olan
kişilerce denetlenmedi, bu yüzden düzeltmeler çok memnuniyetle karşılanır.

- Küçük düzeltme: **Translation fix** formuyla bir issue aç.
- Daha büyük değişiklikler: bir pull request aç.

Tüm metinler [`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd) dosyasının sonundaki `STRINGS`
tablosundadır. Her dil oyunun kendi dil kodunu kullanır (`EN`, `EE`, `RU`, `ES LATAM`, `ES`, `FR`, `IT`,
`JA`, `KO`, `PL`, `PT`, `DE`, `TR`, `UA`, `ZHS`, `ZHT`). Bir çeviriyi değiştirirken:

- Her anahtarı koru. İngilizce (`EN`) referanstır.
- Yer tutucuları tam olarak olduğu gibi bırak (sayılar için `%d`, metin için `%s`).
- Menü düzenini korusun diye, İngilizce metinde nerede `\n` satır sonu varsa orada koru.
- Varsa oyunun kendi sözcüklerini kullan (gerçek ve kurusıkı fişekler, krupiye, „Double or Nothing”,
  çevirici). Oyunu kendi diline ayarla ve bunlara ne dediğine bak.
- Oyunun yaptığı gibi, büyük harfli yazıların büyük harf stilini koru.

Kurulum programının kendi, daha kısa tablosu var: [`setup/Strings.cs`](../../setup/Strings.cs), aynı dil
kodlarıyla. Aynı kurallar geçerlidir; yer tutucular `{0}` ve `{1}`'dir. Steam menü adları (*Yönet*,
*Yerel dosyalara göz at*) Steam'in o dilde gösterdiğiyle aynı olmalıdır. Bir değişiklikten sonra kurulum
programını derle (aşağıya bak) ve pencereye kendi dilinde bak: `--lang <code>` ile başlat, örneğin
`--lang PL`.

### <a name="the-documentation"></a>Belgeler

README, bu dosya, [SECURITY.md](SECURITY.md), [ACCESSIBILITY.md](ACCESSIBILITY.md),
[CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) ve wiki aynı 15 dile çevrilmiştir. Çeviriler yapay zekâ
yardımıyla yapıldı ve İngilizce ana sürüm olarak kalır. Depodaki çeviriler [`translations/`](../../translations)
klasöründedir, her dil için bir klasör (`et`, `ru`, `es-419`, `es`, `fr`, `it`, `ja`, `ko`, `pl`, `pt`,
`de`, `tr`, `uk`, `zh-Hans`, `zh-Hant`), İngilizceyle aynı dosya adlarıyla. Bir dilin wiki sayfaları o
dilin koduyla biter, örneğin `FAQ-tr`.

- Bir çeviriyi yalnızca o dosyayı değiştiren bir pull request ile ya da wiki için **Translation fix**
  formuyla düzelt.
- İlk satırı (`<!-- translation: ... -->`), dil çubuğunu ve bağlantıları olduğu gibi bırak.
- İlk satır, çevirinin yapıldığı İngilizce metnin bir sağlama toplamını içerir. İngilizce metin
  değiştiğinde, çeviriler de güncellenene kadar aşağıdaki denetim başarısız olur, böylece çeviriler geride
  kalamaz. Bir İngilizce belgeyi değiştirirsen bunu pull request'inde belirt; kendin çevirmek zorunda
  değilsin.
- Issue'lar, tartışmalar ve pull request'ler kendi dilinde yazılabilir.

## <a name="code"></a>Kod

- Modun tamamı, oyunun Godot 4.1 motoru için tek bir GDScript dosyasıdır:
  [`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd).
- Dosyanın geri kalanında olduğu gibi sekmeyle girinti yap.
- Kod yorumları, kayıt satırları, commit mesajları ve belgeler **İngilizcedir**.
- Yalnızca tek oyunculu. Çok oyunculuda avantaj sağlayan veya sahte skor gönderen özellikler kabul
  edilmez. Hafıza yardımından fazlasını gösteren veya kuralları değiştiren her şey (hileler ve modlar) o
  oyun için skor tablosunu ve Steam başarımlarını engellemelidir.

### <a name="testing"></a>Testler

Tüm otomatik denetimler, depo klasöründe tek bir komutla çalışır:

```powershell
powershell -ExecutionPolicy Bypass -File .github\check.ps1
```

Yaklaşık bir dakika sürer ve „All good” ile biter ya da başarısız olan denetimleri adlarıyla söyler:

- **Depo:** yalnızca izin verilen türlerde mod dosyaları (asla oyun verisi yok), hiçbir dosyada Steam
  kimliği, Windows kullanıcı klasörü veya özel e-posta adresi yok, düz ASCII betikler, doğru satır
  sonları.
- **Sürümler:** moddaki `VERSION`, README, hata formu ve SECURITY.md ile eşleşir.
- **PowerShell betikleri:** [PSScriptAnalyzer](https://github.com/PowerShell/PSScriptAnalyzer) hiçbir
  uyarı veya hata bulmaz.
- **Mod betiği:** oyunun motoru Godot 4.1.1'de derlenir ve metinleri 16 dilin hepsinde, İngilizceyle aynı
  yer tutucularla eksiksizdir.
- **Kurulum programı:** derlenir ve metinleri 16 dilin hepsinde eksiksizdir.
- **Kurulum programları:** [`.github/tests/installer_test.ps1`](../../.github/tests/installer_test.ps1),
  geçici klasördeki sahte oyun klasörlerinde modu `install.ps1`, iki .bat dosyası ve kurulum programıyla
  kurar, günceller ve kaldırır, ve [SECURITY.md](SECURITY.md) içindeki bağlantı saldırılarını iki kurulum
  programına karşı da dener.
- **README:** istatistik tablosu `.github\project-stats.ps1 -Markdown` ile eşleşir.
- **Çeviriler:** her dilde beş çevrilmiş belgenin hepsi var, her biri güncel İngilizce metinden yapılmış
  (ilk satırındaki sağlama toplamı) ve dil çubukları hepsini birbirine bağlar. Kalın ve italik yazı, Korece, Japonca veya Çince metnin yanında da dahil olmak üzere tüm belgelerde GitHub'da görünmelidir.

İlk çalıştırma Godot 4.1.1 ve PSScriptAnalyzer 1.25.0'ı bu sabit sürümlerde (sağlama toplamları
denetlenerek) `%LOCALAPPDATA%\buckshot-modmenu-check` klasörüne indirir. Oyununa ve mod ayarlarına
dokunulmaz. `-Step build,installers` yalnızca bazı denetimleri çalıştırır (adlar betikte).

GitHub aynı denetimleri her push ve pull request'te çalıştırır
([`.github/workflows/check.yml`](../../.github/workflows/check.yml)); sonuç commit'in yanında görünür.

Sonra `install.bat`'ı çalıştır ve değişikliği oyunda dene.

### <a name="the-setup"></a>Kurulum programı

Grafik kurulum programı, metinleri [`setup/Strings.cs`](../../setup/Strings.cs) içinde olan
[`setup/Setup.cs`](../../setup/Setup.cs) dosyasıdır; her Windows 10 ve 11'deki .NET Framework 4 derleyicisinin
derleyebildiği bir C# 5 Windows Forms programıdır, bu yüzden SDK veya indirme gerekmez:

```powershell
powershell -ExecutionPolicy Bypass -File setup\build.ps1
```

Bu, `setup\bin\buckshot-roulette-modmenu-vX.Y.Z-setup.exe` dosyasını yazar (içinde mod dosyası, sürüm
moddaki `VERSION` değerinden alınır) ve SHA256 sağlama toplamını gösterir. `setup\bin` commit edilmez.

İki kurulum programının dosya işlemleri tek bir kod parçasıdır: [`install.ps1`](../../install.ps1) içindeki C#
bloğu (`$ModFilesCode`); `install.ps1` onu `Add-Type` ile yükler, `build.ps1` ise kurulum programına
derler. Kurmayı ve kaldırmayı yalnızca orada değiştir, C# 5 ve ASCII'de kal ve kurallarına uy (bkz.
[SECURITY.md](SECURITY.md)): klasörler açık tutulur, dosyalar onlara göre açılır, bağlantılar reddedilir,
var olan bir dosyaya hiçbir şey yazılmaz. Kurulum programı pencere olmadan da çalışabilir (`--install`
veya `--uninstall`, isteğe bağlı olarak `--path "<game folder>"` ile); bu, onu oyun klasörünün bir
kopyasında denemek için kullanışlıdır. `--lang <code>`, pencereyi algılanan dil yerine 16 dilden birinde
açar (`DE` veya `ES LATAM` gibi bir oyun kodu ya da `pt-BR` gibi bir Windows adı).

## <a name="no-game-data"></a>Oyun verisi yok

> [!IMPORTANT]
> Bu depo asla oyun verisi içermemelidir: oyun dosyası, çıkarılmış betik veya sahne, model, doku, ses
> veya yazı tipi yok. Bunlardan herhangi birini ekleyen pull request'ler kapatılır. Burada yalnızca mod
> kodu, kurulum programı ve belgeler yer alır.

## <a name="pull-requests"></a>Pull request'ler

1. Depoyu fork'la ve bir dal oluştur.
2. Değişikliğini yap ve yukarıda anlatıldığı gibi dene (`.github\check.ps1` ve oyunda).
3. Değişikliği anlatan her şeyi güncelle: [README.md](README.md), bu depodaki diğer belgeler ve `docs/`
   içindeki ekran görüntüleri. Wiki'yi yalnızca ortak çalışanlar düzenleyebilir, bu yüzden hangi wiki
   sayfalarının değişmesi gerektiğini pull request'inde belirt.
4. Bir pull request aç ve kontrol listesini doldur.

GitHub ardından pull request üzerinde denetimleri ve kod taramasını çalıştırır. Bir pull request `main`'e
tam olarak bir commit olarak girer, böylece dalının istatistik tablosu onu kaç commit içerirse içersin tek
commit olarak sayar. Birleştirilen her pull request kendi sürüm numarasıyla bir yayın olur. Bakımcının
değişiklikleri de aynı yoldan, bir pull request ile gider.

Katkıda bulunarak katkının [MIT lisansı](../../LICENSE) altında olmasını kabul edersin.
