<!-- translation: SECURITY.md f8e959e0310e7bd4 -->
# <a name="security-policy"></a>Güvenlik politikası

<!-- languages -->
[English](../../SECURITY.md) · [Eesti](../et/SECURITY.md) · [Русский](../ru/SECURITY.md) · [Español (Latinoamérica)](../es-419/SECURITY.md) · [Español (España)](../es/SECURITY.md) · [Français](../fr/SECURITY.md) · [Italiano](../it/SECURITY.md) · [日本語](../ja/SECURITY.md) · [한국어](../ko/SECURITY.md) · [Polski](../pl/SECURITY.md) · [Português](../pt/SECURITY.md) · [Deutsch](../de/SECURITY.md) · **Türkçe** · [Українська](../uk/SECURITY.md) · [简体中文](../zh-Hans/SECURITY.md) · [繁體中文](../zh-Hant/SECURITY.md)
<!-- /languages -->

> [!NOTE]
> Bu sayfa yapay zekâ yardımıyla İngilizceden çevrildi. Esas olan [İngilizce sürümdür](../../SECURITY.md); farklılık olursa İngilizce sürüm geçerlidir. Düzeltmeler her zaman memnuniyetle karşılanır: [nasıl yardım edilir](../../CONTRIBUTING.md#translations).

## <a name="supported-versions"></a>Desteklenen sürümler

Yalnızca en son sürüm düzeltme alır.

| Sürüm | Destekleniyor |
|---|---|
| 1.8.x | evet |
| daha eski | hayır, lütfen güncelle |

## <a name="known-problems-in-older-versions"></a>Eski sürümlerdeki bilinen sorunlar

Geçmiş eksiksiz olsun diye ilk sürümden itibaren her sürüm kendi yayınıyla GitHub'da kalır. Bu sürümlerin
kurulum programlarında bilinen güvenlik sorunları vardır ve sürüm notlarının en üstünde bir uyarı bulunur.
Her zaman [en son yayını](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest) kullan.

| Sorun | Sürümler | Düzeltildiği sürüm |
|---|---|---|
| Kurulum programı bağlantıları denetlemez: oyun klasöründeki bir sembolik bağlantı, bağlantı noktası (junction) veya sabit bağlantı, başka bir yere dosya yazmasına veya oradan dosya silmesine yol açabilir (CWE-59) | 0.9.9 - 1.6.1 | 1.6.2 (kısmen), 1.6.6 |
| Hata ayıklama kaydı (varsayılan olarak kapalı) `C:\Users` dışındaki yollarda Windows kullanıcı adını gösterebilir (CWE-532) | 1.5.0 - 1.6.1 | 1.6.2 |
| Kurulum programları bağlantıları yalnızca yola göre denetler: denetim ile yazma arasında değiştirilen bir bağlantı, bir sabit bağlantı veya oyun klasörünün üstündeki bir bağlantı hâlâ işe yarar (CWE-59, CWE-61, CWE-367) | 1.6.2 - 1.6.5 | 1.6.6 |
| Kurulum programı Windows DLL'lerini başlatıldığı klasörden yükler, bu yüzden yanına konan bir DLL çalıştırılır (CWE-427) | 1.6.2 - 1.6.5 | 1.6.6 |
| Kayıt defterinden ve Steam dosyalarından gelen yollar denetlenmeden kullanılır, bu yüzden değiştirilmiş bir değer örneğin Windows'un bir ağ paylaşımına erişmesine yol açabilir (CWE-22) | 0.9.9 - 1.6.7 | 1.6.8 |

Bunları GitHub'ın kod taraması bildirdi (#2 - #10, #13, #14 ve #17 numaralı uyarılar). Oyunun içindeki
modun kendisi hiçbir zaman etkilenmedi.

## <a name="what-counts-as-a-security-problem"></a>Güvenlik sorunu sayılan nedir

Mod, oyunun başlangıçta yüklediği bir GDScript dosyasıdır. Oyunun kendisiyle aynı izinlerle çalışır.
Kurulum programları oyun klasörüne `override.cfg` ve mod dosyasını yazar: `install.ps1` (zip'ten) ve mod
dosyasını içeren kurulum exe'si (`setup/Setup.cs`). İkisi de dosyalar için aynı kodu çalıştırır:
`install.ps1` içindeki, kurulum programı derlenirken içine gömülen C# bloğu. İkisi de hiçbir şey
indirmez.

Kurulum exe'si imzalı değildir. Her yayın exe'nin ve zip'in SHA256 sağlama toplamını listeler, böylece
indirdiğin dosyanın bu depodan derlenen dosya olduğunu doğrulayabilirsin.

Kurulum programları çoğu zaman yönetici olarak çalışır ve Steam kitaplıkları çoğu zaman bilgisayardaki
her kullanıcı tarafından yazılabilir. Bu yüzden oyun klasörüne yazabilen hiç kimse kurulum programlarını
başka dosyalara yönlendirememelidir:

- Oyun klasörü, `mods` ve ayarlar klasörü bir kez açılır ve kurulum programı çalıştığı sürece açık
  tutulur, böylece bu arada yeniden adlandırılamaz veya bir bağlantıyla değiştirilemezler. Her dosya
  onlara göre açılır, böylece hiçbir yol iki kez çözümlenmez.
- Bağlantılar reddedilir: sembolik bağlantılar, bağlantı noktaları ve sabit bağlantılar, açılan dosyanın
  kendisi üzerinde denetlenir.
- Var olan bir dosyaya hiçbir şey yazılmaz. Yeni içerik yeni bir dosyaya gider ve bu dosya sonra adı
  devralır; böylece son anda değiştirilen bir dosya bile içinden yazılmaz, yerine geçilir.
- `override.cfg`, oyun klasörünün bağlantısız gerçek yolunu alır.
- Modun ayarlarına giden yoldaki bir klasör bir bağlantıysa kaldırma programı ayarlara dokunmaz.
- Kurulum programlarının dışından gelen yollar (kayıt defterindeki Steam klasörü, Steam'in kitaplık
  listesi, Steam bildirimindeki oyun klasörü adı, `--path`) yalnızca düz mutlak yollarsa kullanılır: `..`
  parçaları yok, `\\?\` gibi aygıt yolları yok ve Steam klasörleri yalnızca yerel bir sürücüde. Böylece
  bozulmuş veya değiştirilmiş bir değer kurulum programlarını başka bir yere gönderemez ya da Windows'un
  bir ağ paylaşımına erişmesine yol açamaz.
- Kurulum programı Windows DLL'lerini yalnızca `System32` klasöründen yükler, asla indirildiği
  klasörden yüklemez.

Hata ayıklama kaydı Steam kimliklerini ve bir yolda klasör adı olarak geçtiği her yerde Windows kullanıcı
adını maskeler.

Bu korumalar 1.6.2 ve 1.6.6'da, yol denetimleri ise 1.6.8'de geldi; her seferinde GitHub'ın kod taraması
zayıf noktaları gösterdikten sonra.
Taramanın anlattığı her saldırı, her push'ta iki kurulum programına karşı da çalışan bir testte
([`.github/tests/installer_test.ps1`](../../.github/tests/installer_test.ps1)) yeniden oluşturulmuştur.

Örneğin şunları bildir:

- oyun klasörünün veya modun ayar dosyasının dışındaki dosyaları yazan, silen veya üzerine yazan bir
  kurulum programı (`install.ps1` veya kurulum exe'si),
- olmaması gereken yerlerden kod çalıştıran veya dosya yükleyen mod ya da kurulum programı,
- Steam adın veya Steam kimliğin gibi kişisel verileri açığa çıkarabilecek her şey.

Şunlar güvenlik sorunu değildir (bunlar için normal bir issue veya Discussions kullan):

- moddaki hatalar, çökmeler veya yanlış sayılar,
- oyunun kendisinde hile yapma yolları. Mod yalnızca tek oyunculuda çalışır ve bir hilenin veya modun
  etkin olduğu oyunda skor tablosunu ve Steam başarımlarını engeller.

## <a name="how-to-report"></a>Nasıl bildirilir

Güvenlik sorunları için lütfen **herkese açık bir issue açma**.

Bunun yerine GitHub üzerinden özel olarak bildir:
[**Report a vulnerability**](https://github.com/Rheinwolf/buckshot-roulette-modmenu/security/advisories/new)
(Security sekmesi, ardından „Report a vulnerability”).

Ne bulduğunu, nasıl yeniden oluşturulacağını ve hangi sürümü kullandığını yaz. Bu bir hobi projesi, bu
yüzden sabit bir yanıt süresi yok, ama bildirimler olabildiğince çabuk incelenecek. Türkçe yazabilirsin.
