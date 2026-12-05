<!-- translation: ACCESSIBILITY.md 56eb904186100bcd -->
# <a name="accessibility"></a>Erişilebilirlik

<!-- languages -->
[English](../../ACCESSIBILITY.md) · [Eesti](../et/ACCESSIBILITY.md) · [Русский](../ru/ACCESSIBILITY.md) · [Español (Latinoamérica)](../es-419/ACCESSIBILITY.md) · [Español (España)](../es/ACCESSIBILITY.md) · [Français](../fr/ACCESSIBILITY.md) · [Italiano](../it/ACCESSIBILITY.md) · [日本語](../ja/ACCESSIBILITY.md) · [한국어](../ko/ACCESSIBILITY.md) · [Polski](../pl/ACCESSIBILITY.md) · [Português](../pt/ACCESSIBILITY.md) · [Deutsch](../de/ACCESSIBILITY.md) · **Türkçe** · [Українська](../uk/ACCESSIBILITY.md) · [简体中文](../zh-Hans/ACCESSIBILITY.md) · [繁體中文](../zh-Hant/ACCESSIBILITY.md)
<!-- /languages -->

> [!NOTE]
> Bu sayfa yapay zekâ yardımıyla İngilizceden çevrildi. Esas olan [İngilizce sürümdür](../../ACCESSIBILITY.md); farklılık olursa İngilizce sürüm geçerlidir. Düzeltmeler her zaman memnuniyetle karşılanır: [nasıl yardım edilir](../../CONTRIBUTING.md#translations).

Bu mod mümkün olduğunca çok oyuncu tarafından kullanılabilmeli. Bu sayfa bugün neleri desteklediğini,
bilinen sınırlarını ve bir engeli nasıl bildirebileceğini anlatır.

## <a name="what-the-mod-does"></a>Mod ne yapar

- **Sadece renk değil, metin:** hafıza yardımı sayıları metin olarak gösterir („GERÇEK 3”, „KURUSIKI
  2”) ve skor tablosu durumu sadece renkle değil, yazıyla belirtilir („SKOR TABLOSU: EVET / HAYIR”).
- **Sadece renk değil, şekil:** fişek sırasında görmediğin bir fişek içi boş gri bir çerçevedir, bildiğin
  bir fişek ise pirinç dipli dolu bir bloktur. Böylece bilinen ve bilinmeyen fişekler şekilleriyle de
  ayırt edilir.
- **Renk körlüğü modu:** oyunun kendi renk körlüğü seçeneği açıksa fişekler oyunun renk körlüğü
  renklerini kullanır (beyaz = gerçek, koyu gri = kurusıkı).
- **Sakin gösterge:** sayılar ve fişek sırası tüm tur boyunca, iki dolum arasında bile („GERÇEK 0
  KURUSIKI 0”) ekranda kalır; belirip kaybolmaz.
- **Büyük gösterge:** „Büyük gösterge” seçeneği fişek göstergesinin boyutunu iki katına çıkarır.
- **Taşınabilir göstergeler:** grafik sayfasının EKRAN sekmesinde fişek göstergesi ve FPS göstergesi
  her biri herhangi bir köşeye ya da üstte veya altta ortaya konabilir; örneğin daha kolay görülecekleri
  ya da hiçbir şeyi örtmeyecekleri bir yere. Aynı yeri paylaşırlarsa FPS göstergesi fişek göstergesini
  örtmek yerine onun üstüne geçer.
- **Grafik sayfası:** oyunun retro filtresi (renk azaltması) yumuşak renk geçişleri için kapatılabilir ve
  *Orijinal* dışındaki her 3D çözünürlük metinleri ve menüleri de pencere çözünürlüğünde çizer, böylece
  piksel yazı tipinin kenarları daha keskin olur. Değerler döngü hâlinde dolaştığı için her değere sadece
  sol fare tuşuyla ulaşılabilir. Sağ tık (önceki değer) yalnızca bir kısayoldur.
- **Parlaklık ve keskinleştirme:** grafik sayfasının EKRAN sekmesinde 3D sahne aydınlatılabilir (%200'e
  kadar) veya karartılabilir (%50'ye kadar); örneğin oyunun karanlık odaları zor görülüyorsa veya parlak
  sahneler rahatsız ediyorsa. Keskinleştirme 3D sahnenin kenarlarını ve dokularını daha net yapar.
  İkisi de menüleri ve metinleri değiştirmez.
- **Kaydırmasız sekmeler:** grafik, hile ve mod sayfaları sekmelere ayrılmıştır (örneğin KALİTE,
  AYRINTILAR, EKRAN), böylece her ayar kaydırmadan ekrana sığar. Sekmeler sol tıkla değişir ve bir
  sekmenin adının yanındaki yıldız (\*) orada bir ayarın değiştiğini sadece renkle değil, bir işaretle
  gösterir.
- **Sana göre bir oyun:** oyun çok zor, çok hızlı veya çok stresliyse hileler ve modlar onu
  kolaylaştırabilir: *fişek sırası* saymayı ve hatırlamayı ortadan kaldırır, *ölümsüzlük*, *canları
  doldur* veya daha fazla can (mod sayfası) baskıyı kaldırır. Bunlar sadece o oyunun skor tablosu
  kaydına ve Steam başarımlarına mal olur. Tersine, *krupiye her şeyi bilir* oyunu zorlaştırır.
- **Daha az ısı ve fan gürültüsü:** FPS sınırı kare hızını sınırlar, bu da bilgisayarı daha sessiz
  yapabilir.
- **Grafik betasından güvenli dönüş:** beta işleme sınırı, önce MSAA ve TAA'nın kapatılması gerektiği
  konusunda sayfanın kendisinde uyarır. Beta açıkken oyun yine de düzgün kapanmazsa bir sonraki başlatma
  motorun 2x değerine döner, böylece oyun ve menü erişilebilir kalır.
- **16 dil:** mod, oyunun dil ayarını otomatik olarak izler.
- **Ayarlar hatırlanır**, oyun oturumları arasında; böylece her şeyi yalnızca bir kez ayarlarsın.
- **Yanlışlıkla girdi yok:** menü açıkken oyun hiçbir girdi almaz. Süreli tek eylem, temiz bir oyunda ilk
  hileyi veya ilk modu onaylama tıklamasıdır (4 saniye içinde ikinci bir tık); bu, onları yanlışlıkla
  açmayı önler.

## <a name="the-setup"></a>Kurulum programı

- **Klavye:** **Tab** düğmeler arasında gezer, **Enter** ana eylemi başlatır (Kur, Güncelle, Oyunu
  başlat) ve **Esc** pencereyi kapatır veya kaldırma sorusunu iptal eder. Seçili düğmenin görünür bir
  çerçevesi vardır.
- **Ekran okuyucular:** her düğme kendini adıyla birlikte düğme olarak tanıtır, klasör kartı „Oyun
  klasörü: ...” diye okunur ve durum kartı başlığını ve metnini söyler. Bu, NVDA ve Ekran Okuyucu'nun
  kullandığı Windows erişilebilirlik arayüzü (MSAA) üzerinden denetlendi, ancak henüz gerçek bir ekran
  okuyucu oturumunda denenmedi; bu yüzden geri bildirimler memnuniyetle karşılanır.
- **Sadece renk değil:** her durumun renkli işaretinin yanında sözcüklerle bir başlığı vardır („Oyun
  bulundu. Kuruluma hazır.”, „Oyun klasörüne yazma izni yok.”).
- **Ölçekleme:** pencere Windows ekran ölçeklemesini izler ve ekranın kendi çözünürlüğünde çizilir,
  böylece metin keskin kalır.
- **16 dil:** kurulum programı oyunun dilinde açılır (oyun henüz başlatılmadıysa Windows'un dilinde). Sağ
  üstteki dil düğmesi dili fareyle veya klavyeyle değiştirir (Tab ile ona git, sonra Enter ve ok
  tuşları). Uzun metinler alt satıra geçer ve pencere onları sığdırmak için büyür, böylece hiçbir dilde
  hiçbir şey kesilmez.
- Kurulum programı sende çalışmazsa zip içindeki `install.bat` aynı işi bir konsol penceresinde yapar.

## <a name="supported-environment"></a>Desteklenen ortam

- Buckshot Roulette V2.2.0, Steam sürümü, Windows'ta.
- Fare ve klavye.

## <a name="known-limitations"></a>Bilinen sınırlar

- **Menü için fare gerekir.** F1 menüyü açıp kapatır ama seçenekler yalnızca fare tıklamasıyla değişir.
  Menü içinde henüz klavye veya oyun kumandasıyla gezinme yok.
- **F1 başka bir tuşla değiştirilemez.**
- **Küçük piksel yazı tipi.** Mod, oyunun 960×540 çözünürlüğü için tasarlanmış piksel yazı tipini
  kullanır. Menünün kendisi büyütülemez, yalnızca fişek göstergesi büyütülebilir („Büyük gösterge” ile).
  Grafik sayfasında daha yüksek bir 3D çözünürlük yazı tipini daha keskin yapar ama daha büyük yapmaz.
- **Fişek sırasındaki renkler.** Bilinen fişekler (*fişek sırası* ile hepsi, aksi hâlde tek kullanımlık
  telefon veya büyüteçle gördüklerin) kırmızı (gerçek) ve mavi (kurusıkı) bloklar olarak görünür; namludaki
  fişeğin altında sarı bir işaret bulunur. Sıranın henüz metin karşılığı yok; üstündeki sayılar bu işi
  görür.
- **Ekran okuyucu desteği yok.** Oyunun kendisi arayüzünü ekran okuyuculara açmaz, bu yüzden mod da bunu
  yapamaz.

## <a name="report-a-barrier"></a>Bir engeli bildir

Moddaki bir şeyi kullanmak senin için zor veya imkânsızsa
[**Accessibility barrier**](https://github.com/Rheinwolf/buckshot-roulette-modmenu/issues/new?template=accessibility.yml)
formuyla bir issue aç ya da
[Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions) bölümünde bir konu
başlat. Ne yapmaya çalıştığını, seni neyin engellediğini ve istersen neyin yardımcı olacağını anlat.
Türkçe yazabilirsin.
