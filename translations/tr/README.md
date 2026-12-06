<!-- translation: README.md ffa1faeddd32051d -->
# <a name="buckshot-roulette--mod-menu"></a>Buckshot Roulette – mod menüsü

<!-- languages -->
[English](../../README.md) · [Eesti](../et/README.md) · [Русский](../ru/README.md) · [Español (Latinoamérica)](../es-419/README.md) · [Español (España)](../es/README.md) · [Français](../fr/README.md) · [Italiano](../it/README.md) · [日本語](../ja/README.md) · [한국어](../ko/README.md) · [Polski](../pl/README.md) · [Português](../pt/README.md) · [Deutsch](../de/README.md) · **Türkçe** · [Українська](../uk/README.md) · [简体中文](../zh-Hans/README.md) · [繁體中文](../zh-Hant/README.md)
<!-- /languages -->

> [!NOTE]
> Bu sayfa yapay zekâ yardımıyla İngilizceden çevrildi. Esas olan [İngilizce sürümdür](../../README.md); farklılık olursa İngilizce sürüm geçerlidir. Düzeltmeler her zaman memnuniyetle karşılanır: [nasıl yardım edilir](../../CONTRIBUTING.md#translations).

> [!IMPORTANT]
> **[Rheinwolf](https://github.com/Rheinwolf) tarafından yapılmış, resmî olmayan bir hayran modu.** Buckshot Roulette'in geliştiricisi **değilim**, sadece hobi olarak mod yapıyorum.
> Buckshot Roulette, **Mike Klubnika**'nın bir oyunudur (yayıncı: **CRITICAL REFLEX**). Bu projenin
> onlarla bir bağı yoktur ve onlar tarafından onaylanmamıştır.
>
> **Bu depo hiçbir oyun verisi içermez:** oyun dosyası, çıkarılmış betik, model, doku veya ses yok.
> Yalnızca mod betiğini ve kurulum programlarını içerir (artı `docs/` içindeki oyun ekran görüntüleri).
> Oyunun yasal olarak satın alınmış kendi kopyana ihtiyacın var.

Buckshot Roulette (Steam sürümü) için küçük bir mod menüsü. Açmak için **F1**'e bas. Oyunun ana menüsünde
sol alttaki oyun sürümü satırı modun yüklendiğini gösterir, örneğin
`V2.2.0 (STEAM) - VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)`. Menüyü ilk açtığında kısa bir giriş oynar:

![Giriş](../../docs/intro.png)

![Mod menüsü](../../docs/menu.png)

## <a name="what-the-engine-can-do"></a>Motorun yapabildikleri

Oyunun kendi motoru, modun grafik ayarları sonuna kadar açık ve **15360×8640 (16K)** çözünürlükte
işlenmiş. Tek bir yeni doku veya model yok: yalnızca kurulu oyunda olanlar.

[![Krupiyenin masası, 15360x8640'ta işlenip 3840x2160'a küçültülmüş](../../docs/render-table-4k.jpg)](../../docs/render-table-4k.jpg)

![Solda: oyunun 960x540 görüntüsü. Sağda: aynı görünüm, 15360x8640'ta işlenmiş](../../docs/render-compare.jpg)

![Krupiyenin yüzü: orijinalde 192x108 piksel, modla 3072x1728 piksel](../../docs/render-zoom.jpg)

<details>
<summary>Daha fazla görüntü</summary>

![Oyuncunun masaya bakışı](../../docs/render-player-view.jpg)

![Oyuncunun bakışı: orijinal ve mod yan yana](../../docs/render-compare-player-view.jpg)

![Krupiye yakından](../../docs/render-dealer.jpg)

![Tuvalet](../../docs/render-restroom.jpg)

![Defibrilatör ve teyp](../../docs/render-defibrillator.jpg)

![Kulüp](../../docs/render-club.jpg)

![Kulüpte bir misafir](../../docs/render-smoker.jpg)
</details>

*Nasıl yapıldılar:* her görüntü, GeForce RTX 3050 (6 GB) üzerinde saniyede yaklaşık 1 karede işlenmiş
tek bir 15360×8640 karedir; sonra 4K veya 1080p'ye küçültülmüştür. Ayarlar: 16x anizotropik filtreleme,
gölge çözünürlüğü 16384, gölge filtresi Ultra, FXAA, bant giderme, retro filtre kapalı. Kamera, oyunun
kendi kamera konumlarında durur. Bu görüntüler için sahne oyunun betikleri olmadan çalıştı, bu yüzden
masada hiçbir şey yok ve `[ ]` tıklama işaretleri hep görünür. „Orijinal” taraf, oyunun retro filtreli
960×540 görüntüsünün yumuşatmadan büyütülmüş hâlidir. Oyunda bu boyut, 1080p veya 1440p bir ekranda %200
süper örnekleme ve 8x işleme sınırıyla 4320p 3D çözünürlüğe karşılık gelir (bkz.
[Beta işleme sınırı](#beta-render-limit)).

## <a name="features"></a>Özellikler

| Seçenek | Varsayılan | Ne yapar | Skor tablosu ve başarımlar |
|---|---|---|---|
| **Hafıza yardımı** | **açık** | Kaç gerçek ve kurusıkı fişek kaldığını gösterir. Oyun bu sayıları tüfeği doldururken kendisi duyurur; saymak yeterli olurdu. Sayıların altında her fişek için gri bir çerçeve. **Tek kullanımlık telefon** veya **büyüteçle** gördüğün bir fişek rengini alır ve atışlarla birlikte ilerler. | açık kalır |
| **Büyük gösterge** | kapalı | Fişek göstergesinin boyutunu iki katına çıkarır. | etkisi yok |
| **Hata ayıklama kaydı** | kapalı | Modun ne yaptığını, FPS'i, takılmaları ve hataları oyun klasöründeki `mods\buckshot_modmenu.log` dosyasına olurken satır satır yazar. En fazla 128 MB, oturumlar arasında saklanır, böylece sorunlar sonradan da izlenebilir. Bkz. [Hata ayıklama kaydı](#debug-log). | etkisi yok |
| **Hileler** | kapalı | Dört sekmeli hile sayfasını açar: fişek sırası, ölümsüzlük, canları doldurma, krupiyeyi 1 cana indirme, çektiğin eşyayı seçme, dolum başına eşyaların, namludaki fişeği çevirme, çift hasar ve sonsuz kelepçe. Bkz. [Hileler](#cheats). | engellenir |
| **Modlar** | orijinal | Üç sekmeli mod sayfasını açar: *krupiye her şeyi bilir* (hardcore bir oyun), canlar, dolum başına fişek ve eşya, eşya havuzu ve namludaki fişeği arkaya gönderen özel bir eşya (F2 ile ya da çantadan çıkan gerçek bir eşya olarak). Bkz. [Modlar](#mods). | engellenir |
| **Grafik** | orijinal | Üç sekmeli grafik sayfasını açar: 8K'ya kadar 3D çözünürlük, süper örnekleme, 16x'e kadar beta işleme sınırı, MSAA, FXAA, TAA, doku filtreleri, gölge kalitesi, parıltı, retro filtre, parlaklık, keskinleştirme, bant giderme, VSync, FPS sınırı, ve FPS göstergesiyle fişek göstergesinin konumu. Bkz. [Grafik](#graphics). | etkisi yok |

Oynarken **fişek göstergesi** (sol üstte, grafik sayfasında taşımadıysan) mevcut oyunun hâlâ skor
tablosuna sayılıp sayılmayacağını her zaman gösterir. Sayılar ve fişek sırası tüm tur boyunca, iki dolum
arasında bile („GERÇEK 0 KURUSIKI 0”) ekranda kalır, böylece gösterge sürekli belirip kaybolmaz:

![Fişek göstergesi](../../docs/hud.png)

*Solda: yalnızca hafıza yardımı. Tek kullanımlık telefon 3. fişeğin gerçek olduğunu gösterdi, gerisi
bilinmiyor (gri). Ortada: fişek sırası ve krupiye her şeyi bilir birlikte, eşit şartlarda bir düello
(DÜELLO). Sağda: yalnızca krupiye her şeyi bilir, hardcore bir oyun (HARDCORE), artı başka modlar (MODLAR): bu
dolumda iki kullanımı kalan özel eşya *fişek arkaya*.*

## <a name="cheats"></a>Hileler

**Hileler** satırı dört sekmeli bir sayfa açar: **BİLGİ**, **CANLAR**, **EŞYALAR** ve **TÜFEK**.
Varsayılan olarak her şey kapalıdır. Bir sekmenin adının yanındaki yıldız (\*) orada bir şeyin açık
olduğu anlamına gelir. Bir ayara **tıklayarak** sonraki değere geç, **sağ tıkla** geri dön.
**[ SIFIRLA ]** tüm hileleri kapatır.

Her hile kullanıldığı oyuna mal olur: **skor tablosu yok, Steam başarımı yok**, bkz.
[Adillik ve skor tablosu](#fairness-and-leaderboard).

![Hile sayfası, BİLGİ sekmesi](../../docs/cheats.png)

<details>
<summary>CANLAR, EŞYALAR ve TÜFEK sekmeleri</summary>

![Hile sayfası, CANLAR sekmesi](../../docs/cheats-lives.png)

![Hile sayfası, EŞYALAR sekmesi](../../docs/cheats-items.png)

![Hile sayfası, TÜFEK sekmesi](../../docs/cheats-shotgun.png)
</details>

*Örnek değerler.*

| Sekme | Hile | Değerler | Ne yapar |
|---|---|---|---|
| BİLGİ | **Fişek sırası** | **Kapalı**, Açık | Fişek göstergesindeki her fişeği renklendirir, böylece tam sırayı her zaman görürsün. Namludaki fişek sarıyla işaretlenir. Büyüteci ve tek kullanımlık telefonu artık çekmezsin, sana bir faydaları olmazdı: onların yerine diğer eşyaların daha sık çıkar. Krupiye onları yine alır. (v1.5.1'e kadar adı *hile modu* idi.) |
| CANLAR | **Ölümsüzlük** | **Kapalı**, Açık | Atışlar ve süresi geçmiş ilaç sana can kaybettirmez. |
| CANLAR | **Canları doldur** | [ KULLAN ] | Canların en yükseğe döner. Yalnızca senin sıranda. |
| CANLAR | **Krupiye 1 cana** | [ KULLAN ] | Krupiye 1 cana düşer. Yalnızca senin sıranda. |
| EŞYALAR | **Eşya seç** | **Rastgele**, 9 eşyadan biri, *fişek arkaya* | Çantadan çektiğin her eşya bu olur. Mevcut oyunun eşya havuzunda olmalıdır (bkz. [Modlar](#mods)); yoksa satır „HAVUZDA YOK” der ve normal şekilde çekersin. *Fişek arkaya* yalnızca çantadan çıktığı sürece seçilebilir. |
| EŞYALAR | **Dolum başına eşyaların** | **Orijinal**, 1 - 8 | Dolum başına kaç eşya çektiğin. Krupiye kendi sayısını korur. |
| TÜFEK | **Namludaki fişeği çevir** | [ KULLAN ] | Gerçek kurusıkı olur, kurusıkı gerçek olur. Yalnızca senin sıranda. |
| TÜFEK | **Çift hasar** | **Kapalı**, Açık | Krupiyeye yaptığın atışlar iki kat can götürür. |
| TÜFEK | **Sonsuz kelepçe** | **Kapalı**, Açık | Kelepçeli krupiye bir sonraki doluma kadar kelepçeli kalır. |

**[ KULLAN ]** düğmeleri bir kez etki eder ve senin sıran olmasını gerektirir: sıra sende değilse veya
yapılacak bir şey yoksa (örneğin canların zaten dolu), düğme bunu söyler.

## <a name="mods"></a>Modlar

**Modlar** satırı üç sekmeli bir sayfa açar: **KURALLAR**, **EŞYA HAVUZU** ve **ÖZEL EŞYALAR**. Modlar sana
yardım etmek yerine bir oyunun kurallarını değiştirir: *krupiye her şeyi bilir* onu çok daha zor bile yapar.
Her şey oyunun kendi kurallarıyla başlar ve **[ SIFIRLA ]** onları geri getirir. Hileler gibi bir mod da oyuna
mal olur: **skor tablosu yok, Steam başarımı yok**.

![Mod sayfası, KURALLAR sekmesi](../../docs/mods.png)

<details>
<summary>EŞYA HAVUZU ve ÖZEL EŞYALAR sekmeleri</summary>

![Mod sayfası, EŞYA HAVUZU sekmesi](../../docs/mods-pool.png)

![Mod sayfası, ÖZEL EŞYALAR sekmesi](../../docs/mods-custom.png)
</details>

*Örnek değerler. Fişek sırası açıkken büyüteç ve tek kullanımlık telefon SADECE KRUPİYE gösterir.*

| Sekme | Mod | Değerler | Ne yapar |
|---|---|---|---|
| KURALLAR | **Krupiye her şeyi bilir** | **Kapalı**, Açık | Krupiye her fişeği her zaman bilir. Tek başına hardcore bir oyundur: fişek göstergesi HARDCORE der. *Fişek sırası* hilesiyle birlikte iki taraf da her şeyi bilir: eşit şartlarda bir düello, DÜELLO olarak gösterilir. Krupiye artık büyüteci ve tek kullanımlık telefonu çekmez, onların yerine diğer eşyaları daha sık çıkar. (v1.5.1'e kadar adı *düello modu* idi.) |
| KURALLAR | **Canlar** | **Orijinal**, 1 - 6 | Bir turun başında iki tarafın canları. Değişiklik bir sonraki turdan itibaren görünür. |
| KURALLAR | **Dolum başına fişek** | **Orijinal**, 2 - 8 | Dolum başına tüfeğe kaç fişek girdiği. Gerçek ve kurusıkı fişekler oyunun karışımını aşağı yukarı korur. |
| KURALLAR | **Dolum başına eşya** | **Orijinal**, 0 - 8 | Senin ve krupiyenin dolum başına kaç eşya çektiği, ilk turda da. 0 = eşya yok. |
| EŞYA HAVUZU | **Testere, büyüteç, bira, sigara paketi, kelepçe, süresi geçmiş ilaç, tek kullanımlık telefon, adrenalin, çevirici** | **Orijinal**, Açık, Kapalı | Çantadan hangi eşyaların çıkabileceği. *Açık* = o eşyayı dışarıda bırakan bir oyun modunda da (ana oyunda yalnızca ilk beşi var). *Kapalı* = asla. Havuz oyun için fazla küçük kalırsa oyunun kendi havuzu kullanılır ve sayfa bunu söyler. |
| ÖZEL EŞYALAR | **Fişek arkaya** | **Kapalı**, 1 - 3 | Yalnızca sana ait özel bir eşya, dolum başına en fazla bu kadar kullanılır: namludaki fişek tüfeğin en arkasına gider ve sıradaki öne gelir. Sıra sendeyken **F2** ile ya da alttaki satırdaki **[ KULLAN ]** ile kullan. Fişek göstergesi kaç kullanım kaldığını gösterir. |
| ÖZEL EŞYALAR | **Çantada** | **Kapalı**, 1 - 3 | *Fişek arkaya* gerçek bir eşya olarak: diğer eşyalar gibi çantadan çıkan sarı bir fişek, yalnızca sana, masanda aynı anda en fazla bu kadar. Kullanmak için sıra sendeyken onu al. Kendi başına çalışır: üstteki satır kapalı kalabilir. |

**Fişek arkaya** çantada olmayan bir eşya gibi çalışır. Senin ve krupiyenin fişekler hakkında bildikleri
onlarla birlikte taşınır: büyüteçle gördüğün bir fişek arkada da bilinir, krupiye ise bildiği namludaki fişeği
unutur (*krupiye her şeyi bilir* açıksa yenisini hemen öğrenir). Tek fişek kaldığında arkaya gönderilecek bir
şey yoktur; çeviriciden hemen sonra, namludaki fişeği bilmediğin sürece, eşya sen onu öğrenene kadar bekler.
Mod F2'yi yalnızca eşya açıkken kullanır.

**Çantada** (v1.8.0'dan beri) aynı eşya gerçek olur: diğer eşyalarınla birlikte çektiğin sarı bir pompalı
tüfek fişeği. Krupiye ona hiç sahip olmaz ve onu senden alamaz. Ne yaptığını okumak için fareyle üzerine gel
ve sıra sendeyken onu al: namludaki fişek arkaya gider, oyunun fişek doldurma sesiyle. Hiçbir şey yapamadığı
sürece (tek fişek kaldığında ya da çeviriciden hemen sonra namludaki fişeği bilmediğin sürece), o an
kullanılamayan her eşya gibi oyun onu almana izin vermez ve sonraya kalır. *Eşya seç* hilesi de onu seçebilir.

![Masanın senin tarafında fişek arkaya](../../docs/briefcase-item.jpg)

*Masanın senin tarafındaki sarı fişek; yanında bir çevirici, bir bira ve bir büyüteç. Oyunun retro filtresi
sarısını yumuşatır.*

**Büyüteç ve tek kullanımlık telefon** yalnızca fişek gösterir, bu yüzden her fişeği bilen bir taraf için
işe yaramazlar. *Fişek sırası* açıkken onları artık sen çekmezsin; *krupiye her şeyi bilir* açıkken
krupiye çekmez. Eşya havuzundaki satırları o zaman onları kimin hâlâ aldığını sarıyla gösterir: SADECE
KRUPİYE, SADECE SEN, ya da iki taraf da her şeyi bildiğinde KAPALI. O eşyayı iki taraf için de tutmak
istiyorsan satırı **Açık** yap.

## <a name="graphics"></a>Grafik

**Grafik** satırı üç sekmeli kendi sayfasını açar: **KALİTE**, **AYRINTILAR** ve **EKRAN**. Geçmek için
bir sekmeye tıkla. Bir sekmenin adının yanındaki yıldız (\*), o sekmedeki en az bir ayarın orijinalden
farklı olduğu anlamına gelir. Bir ayara **tıklayarak** sonraki değere geç, **sağ tıkla** öncekine dön. Her
ayar oyunun orijinal görünümünden başlar ve **[ SIFIRLA ]** her şeyi istediğin an geri getirir.

![Grafik sayfası, KALİTE sekmesi](../../docs/graphics.png)

<details>
<summary>AYRINTILAR ve EKRAN sekmeleri</summary>

![Grafik sayfası, AYRINTILAR sekmesi](../../docs/graphics-details.png)

![Grafik sayfası, EKRAN sekmesi](../../docs/graphics-screen.png)
</details>

*Örnek değerler.*

**KALİTE**

| Ayar | Değerler | Ne yapar |
|---|---|---|
| **3D çözünürlük** | **Orijinal**, 720p, 1080p, 1440p, 2160p (4K), 2880p (5K), 3240p (6K), 4320p (8K), Yerel | 3D sahnenin işleme çözünürlüğü. *Orijinal*, oyunun 960×540'ıdır. *Yerel* senin ekranındır. Ekranının üstündeki değerler de çalışır: sahne daha büyük işlenir ve sonra küçültülür. *Orijinal* olmadığı anda metinler ve menüler de pencere çözünürlüğünde keskin çizilir. |
| **Süper örnekleme** | **Kapalı**, %125, %150, %200 | Seçilen 3D çözünürlüğü katlar, işler ve küçültür; en temiz kenarlar için. Çok zorlayıcı. *Orijinal* ile de çalışır: %200, 1920×1080'de işler ve piksel görünümünü korur. |
| **İşleme sınırı** | **2x**, 4x (beta), 8x (beta), 16x (beta) | 3D çözünürlüğün ekranını kenar başına ne kadar aşabileceği. 2x motorun kendi sınırıdır. 4x, 8x ve 16x bunun ötesine geçen bir betadır, bkz. [İşleme sınırı: 2x mi, 4x-16x mi?](#render-limit-2x-or-4x-16x). **Önce MSAA ve TAA'yı kapat**, yoksa oyun donabilir. Yalnızca 3D çözünürlük *Orijinal* değilse etkilidir. |
| **Ölçekleme** | **Bilineer**, FSR 1.0 | 3D görüntü pencereden küçük olduğunda nasıl büyütüldüğü (örneğin 1440p ekranda 720p). FSR 1.0 daha keskindir. Yerel çözünürlükte veya üstünde etkisi yok. |
| **MSAA** | **Kapalı**, 2x, 4x, 8x | 3D nesnelerin kenarlarını yumuşatır. Çok performans harcar. |
| **FXAA** | **Kapalı**, Açık | Kenarları son işlemle yumuşatır. Neredeyse hiçbir şeye mal olmaz, görüntü biraz yumuşar. |
| **TAA** | **Kapalı**, Açık | Kenarları ve titremeyi birkaç kare boyunca yumuşatır. Hareket hâlinde bulanıklaşabilir. |

**AYRINTILAR**

| Ayar | Değerler | Ne yapar |
|---|---|---|
| **Doku filtresi** | **Orijinal**, Bilineer, Trilineer, Anizotropik 2x, 4x, 8x, 16x | *Orijinal*, oyunun piksel keskinliğindeki ve yumuşatılmış dokularından oluşan karışımını korur. Diğer değerler tüm 3D dokulara tek bir filtre uygular. Anizotropik filtreleme dokuları dik açılarda, örneğin masada, keskin tutar. Yeniden başlatma olmadan hemen uygulanır. |
| **Gölge çözünürlüğü** | 32, 64, 128, 256, 512, 1024, 2048, **4096**, 8192, 16384, 32768, 65536, 131072, 262144 px | Işıkların gölge haritasının boyutu. Daha yüksek değerler daha keskin gölge kenarları verir ama daha çok grafik belleği ister ve saniyedeki kareleri azaltır. 2048'de kenarlar belirgin şekilde tırtıklı olur, altında gölgelerin çoğu kaybolur. Mod, ekran kartının izin verdiği en büyük dokuyu denetler (güncel kartlarda 16384 veya 32768): bunun üstünde o sınırı kullanır ve değere „(MAKS)” ekler. Bkz. [Gölge çözünürlüğü ayrıntılı](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Graphics-tr#shadow-resolution-in-detail). |
| **Gölge filtresi** | Sert, Çok düşük, **Düşük**, Orta, Yüksek, Ultra | Gölge kenarlarının ne kadar yumuşak olduğu. *Sert*'te hiç yumuşatma yoktur. Yüksek ve Ultra saniyede çok kare götürür. |
| **Parıltı** | **Kapalı**, Düşük, Yüksek | Işıkların ve parlak yüzeylerin çevresinde hafif bir parıltı. Orijinal görünümün parçası değildir. |

**EKRAN**

| Ayar | Değerler | Ne yapar |
|---|---|---|
| **Parlaklık** | %50, %70, %85, **%100**, %115, %130, %150, %175, %200 | 3D sahneyi aydınlatır veya karartır. Menüler, metinler ve modun göstergesi olduğu gibi kalır. Oyunun kendi geçişleri üstünde çalışmaya devam eder. |
| **Keskinleştirme** | **Kapalı**, %25, %50, %75, %100 | 3D görüntü üzerinde, FXAA veya TAA'dan sonra da daha net kenarlar ve dokular için bir keskinleştirme filtresi. Menüler ve metinler keskinleştirilmez. Neredeyse hiç kare götürmez. |
| **Retro filtre** | **Açık**, Kapalı | Oyunun kendi renk azaltması. Orijinaldeki gibi varsayılan olarak açıktır. Yumuşak renk geçişleri için kapat. |
| **Bant giderme** | **Kapalı**, Açık | Koyu geçişlerdeki görünür renk basamaklarını yumuşatır. Retro filtre kapalıyken en iyi çalışır, çünkü retro filtre bilerek kendi renk basamaklarını ekler. |
| **VSync** | **Açık**, Kapalı, Uyarlamalı, Hızlı | *Açık* ekranınla senkronize olur, yırtılma olmaz. *Kapalı* daha fazla FPS'e izin verir ama görüntü yırtılabilir. *Uyarlamalı* yalnızca kare hızı ekranın yenileme hızının altına düştüğünde yırtılır. *Hızlı* (mailbox) yırtılmaz ve daha az girdi gecikmesi vardır; her ekran kartı sürücüsü desteklemez. |
| **FPS sınırı** | **Kapalı**, 30, 60, 90, 120, 144, 165, 240 | Kare hızını sınırlar. Özellikle VSync kapalıyken daha az ısı ve fan gürültüsü. |
| **FPS göstergesi** | **Kapalı**, Sağ üst, Sağ alt, Alt orta, Sol alt, Sol üst, Üst orta | Kare hızını ve geçerli 3D çözünürlüğü seçilen yerde gösterir, örneğin `60 FPS - 1920X1080`. |
| **Fişek göstergesi** | **Sol üst**, Üst orta, Sağ üst, Sağ alt, Alt orta, Sol alt | Fişek göstergesinin (sayılar, fişek sırası ve skor tablosu satırı) tur sırasında durduğu yer. Sağda veya ortadayken metni o tarafa hizalanır. FPS göstergesi aynı yeri kullanıyorsa fişek göstergesini örtmek yerine hemen onun üstüne geçer. |

**Kalın** = oyunun orijinal görünümü ve varsayılan değer.

- Ayarlar kaydedilir ve bir sonraki başlatmada yeniden uygulanır. Eski sürümlerin ayarları korunur; yeni
  ayarlar orijinalden başlar. v1.5.0'dan önce „açık” olan bir FPS göstergesi sağ üstte kalır.
- Yalnızca oyunun kendi ekranında nasıl çizildiğini değiştirirler. Skor tablosunu asla etkilemezler.
- **Performans:** oyun bazı odalarda zaten zorlayıcıdır. Zayıf veya tümleşik bir ekran kartıyla *Yerel*
  veya üstü kare hızını yarıya indirebilir. Takılırsa FSR 1.0 ve FXAA ile 720p veya 1080p dene.
- **Motor sınırı:** oyun Godot 4.1 üzerinde çalışır; o da 3D sahneyi en fazla ekran çözünürlüğünün kenar
  başına iki katında işler (piksellerin dört katı). Çözünürlük ve süper örnekleme birlikte işleme
  sınırının izin verdiğinden fazlasını isterse mod en yüksek değeri kullanır ve FPS göstergesi „(MAKS)”
  ekler. 2x işleme sınırıyla en yüksek değer 1440p ekranda 5120×2880 (5K), 4K ekranda 7680×4320 (8K)
  olur. Godot 4.1'de SMAA yoktur; daha da yumuşak kenarlar için MSAA, FXAA veya TAA ekle.
- **Diğer en boy oranları** (16:10, 21:9, ...): oyun her zaman 16:9 bir görüntü gösterir ve gerisini siyah
  çubuklarla doldurur. Çözünürlük değerleri bu 16:9 görüntünün yüksekliğini ifade eder, bu yüzden her
  ekranda çalışırlar.
- v1.1.0'ın ayarları devralınır. Eski %150 ve %200 çözünürlük değerleri %150 veya %200 süper örneklemeli
  *Yerel* olur.
- **Sunulmayanlar:** ortam kapatması (SSAO, SSIL), ekran alanı yansımaları ve parıltısız ışıma oyunun
  sahnelerinde denendi ve orada görünür hiçbir şeyi değiştirmiyor. Görüş alanı değiştirilemez, çünkü oyun
  onu her karede kendisi ayarlar.

### <a name="render-limit-2x-or-4x-16x"></a>İşleme sınırı: 2x mi, 4x-16x mi?

İşleme sınırı, 3D görüntünün ekranını **kenar başına** ne kadar aşabileceğine karar verir. Yalnızca 3D
çözünürlük ve süper örnekleme birlikte ekranının iki katından fazlasını istediğinde önemlidir.

- **2x** (varsayılan), oyunun motorunun kendi başına yapabildiğidir: ekranının genişliğinin ve
  yüksekliğinin iki katına kadar, yani piksellerin dört katı. Her bilgisayarda güvenli ve kararlı.
- **4x, 8x ve 16x** modun bir **betasıdır**: kenar başına 4, 8 veya 16 kata kadar. Mod sahneyi çok daha
  büyük, gizli bir görüntüye işler ve pencereye küçültür. Kenarlar ve ince ayrıntılar daha da temiz olur,
  ama bu **son derece zorlayıcıdır** ve güçlü ekran kartları içindir. Önce MSAA ve TAA'yı kapat.

**1080p bir ekranda** (1920×1080) örnek:

| İşleme sınırı | En büyük 3D görüntü | Gerektiği durum |
|---|---|---|
| **2x** | 3840×2160 (4K) | 2160p'ye kadar ya da %200 süper örneklemeli 1080p |
| 4x (beta) | 7680×4320 (8K) | 4320p ya da %200 süper örneklemeli 2160p |
| 8x (beta) | 15360×8640 (16K) | %200 süper örneklemeli 4320p, modun sunduğu en yüksek değer |
| 16x (beta) | burada 8x ile aynı | yalnızca 1080p'den küçük ekranlarda, örneğin 1366×768 |

İşleme sınırının izin verdiğinden fazlasını seçersen mod izin verdiği kadarını işler ve FPS göstergesi
„(MAKS)” ekler. Yani işleme sınırı bir güvenlik tavanıdır: gerçekten daha yükseğe çıkmak istemiyorsan
2x'te bırak.

### <a name="beta-render-limit"></a>Beta işleme sınırı

**4x**, **8x** ve **16x** işleme sınırları motorun 2x değerinin ötesine geçer. Pencere o zaman 3D'yi
kendisi çizmeyi bırakır. Ekran görüntünden 2, 4 veya 8 kat büyük gizli bir görüntü sahneyi yeniden 2x'e
kadar işler ve bir filtre onun ortalamasını alıp pencereye geri sığdırır. Oyunun retro filtre gibi kendi
ekran efektleri üstte kalır. Tıklamalar her zamanki gibi çalışır.

- **Bu bir betadır ve son derece zorlayıcıdır.** Güçlü bir ekran kartının neler yapabildiğini denemek
  için düşünülmüştür. Tümleşik bir Intel GPU 10240×5760'ta yaklaşık 1 FPS'e, bir GeForce RTX 3050 (6 GB)
  15360×8640'ta yaklaşık 1 FPS'e ulaştı (bkz. [Motorun yapabildikleri](#what-the-engine-can-do)).
- **En büyük görüntü 15360×8640'tır (16K):** %200 süper örneklemeli 4320p. Gereken işleme sınırı ekranına
  bağlıdır: 4K ekranda 4x, 1080p ve 1440p'de 8x, 1366×768 gibi daha küçük ekranlarda 16x. İşleme sınırı
  daha düşükse mod izin verdiği kadarını işler ve FPS göstergesi „(MAKS)” ekler. Ayrıca Godot 4.1 her 3D
  görüntüyü, her ekran kartında, kenar başına 16384 piksele sınırlar.
- **2x'i aşmadan önce MSAA ve TAA'yı kapat.** Betada da çalışırlar ama grafik belleğini katlarlar. Tümleşik
  bir Intel GPU'da ölçülen: onlar olmadan piksel başına yaklaşık 26 bayt, artı 8x MSAA için yaklaşık 102
  ve TAA için 53. 15360×8640'ta bu, MSAA olmadan yaklaşık 3,5 GB, 8x MSAA ile yaklaşık 17 GB eder. Başka
  kartlar farklıdır. Grafik belleği bittiğinde oyun donar ve Görev Yöneticisi'nden kapatılması gerekir.
- **Çökme koruması:** beta açıkken oyun düzgün kapanmazsa bir sonraki başlatma 2x işleme sınırına döner ve
  kısa bir mesaj gösterir.

## <a name="languages"></a>Diller

Mod **oyunun kendi dil ayarını** otomatik olarak izler; oyun çalışırken oyunun seçenekler menüsünde onu
değiştirdiğinde de. Ayarlanacak bir şey yok.

Oyunun desteklediği 16 dilin hepsini konuşur: İngilizce, Estonca, Rusça, İspanyolca (Latin Amerika),
İspanyolca (İspanya), Fransızca, İtalyanca, Japonca, Korece, Lehçe, Portekizce, Almanca, Türkçe,
Ukraynaca, Basitleştirilmiş Çince ve Geleneksel Çince. Mümkün olan yerlerde çeviriler oyunun kendi
terimlerini kullanır (örneğin gerçek ve kurusıkı fişekler, krupiye ve „Double or Nothing” için kullanılan
sözcükler).

**Kurulum programı** aynı 16 dili konuşur. Oynadığın dilde açılır. Oyunu henüz başlatmadıysan Windows'un
dilini, o 16 dilden biri değilse İngilizceyi kullanır. Sağ üstteki dil düğmesi onu değiştirir.
`install.bat` ve `uninstall.bat` İngilizcedir.

Çeviriler bu mod için yazıldı ve resmî değildir. Kendi dilinde bir şey yanlış geliyorsa çekinmeden bir
issue veya pull request aç.

**Belgeler de 16 dilin hepsinde:** bu README, [CONTRIBUTING.md](CONTRIBUTING.md),
[SECURITY.md](SECURITY.md), [ACCESSIBILITY.md](ACCESSIBILITY.md), [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)
ve [wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-tr). Her sayfanın en üstündeki dil
çubuğu dili değiştirir. Çeviriler yapay zekâ yardımıyla yapıldı ve ana sürüm olarak kalan İngilizce metni
izler: bir gün farklı olurlarsa İngilizce metin geçerlidir. Düzeltmeler çok memnuniyetle karşılanır, bkz.
[CONTRIBUTING.md](CONTRIBUTING.md#translations). Issue'lar, tartışmalar ve pull request'ler kendi dilinde
yazılabilir.

## <a name="installation"></a>Kurulum

> [!IMPORTANT]
> Her zaman [en son yayını](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest) kullan.
> Geçmiş eksiksiz olsun diye tüm eski sürümler GitHub'da kalır, ama kurulum programlarında bilinen güvenlik
> sorunları vardır: bkz. [Eski sürümlerdeki bilinen sorunlar](SECURITY.md#known-problems-in-older-versions).

### <a name="option-1-the-setup-easiest"></a>Seçenek 1: kurulum programı (en kolayı)

1. **`buckshot-roulette-modmenu-vX.Y.Z-setup.exe`** dosyasını
   [en son yayından](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest) indir ve
   çalıştır.
2. Kurulum programı oyunu, başka Steam kitaplıklarında bile, kendisi bulur. Bulamazsa **Değiştir...**'e
   tıkla ve oyun klasöründeki `Buckshot Roulette.exe` dosyasını seç (Steam'de: oyuna sağ tıkla, sonra
   *Yönet > Yerel dosyalara göz at*).
3. **Kur**'a, ardından **Oyunu başlat**'a tıkla ve **F1**'e bas. Kurulum programını hemen kapatabilirsin.

Kurulum programı oyununun dilinde açılır; sağ üstteki küre simgeli düğme dili değiştirir.

<p>
  <img src="../../docs/setup.png" width="49%" alt="Kurulum programı oyunu buldu ve kuruluma hazır">
  <img src="../../docs/setup-done.png" width="49%" alt="Kurulum programı bitti: oyunu başlat ve F1'e bas">
</p>

**Güncellemek** için en yeni kurulum programını indir ve **X.Y.Z sürümüne güncelle**'ye tıkla. Ayarların
korunur. Aynı pencere **Onar** ve **Modu kaldır** seçeneklerini de sunar. Başka hiçbir şeye ihtiyaç
duymaz: Windows 10 ve 11, kullandığı .NET Framework 4'ü zaten içerir.

> [!NOTE]
> Kurulum programı imzalı değildir (kod imzalama sertifikası her yıl para tutar), bu yüzden Windows
> **„Windows bilgisayarınızı korudu”** gösterebilir. **Ek bilgi**'ye, sonra **Yine de çalıştır**'a tıkla.
> Tarayıcın da dosyayı tutup tutmayacağını sorabilir. Sürüm notları dosyanın SHA256 sağlama toplamını
> listeler, böylece onu `Get-FileHash .\buckshot-roulette-modmenu-vX.Y.Z-setup.exe` ile denetleyebilirsin;
> kaynak kodu [`setup/`](../../setup/Setup.cs) içindedir. Bir exe çalıştırmak istemiyorsan seçenek 2'yi kullan.

### <a name="option-2-the-zip-with-installbat"></a>Seçenek 2: install.bat içeren zip

1. **`buckshot-roulette-modmenu-vX.Y.Z.zip`** dosyasını
   [en son yayından](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest) indir ve
   aç.
2. **`install.bat`**'a çift tıkla. Kurulum programı Steam kurulumunu, başka Steam kitaplıklarında bile,
   otomatik olarak bulur.
3. Oyunu başlat. Ana menünün sol altında oyun sürümünün ardından artık
   `- VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)` yazar (kurduğun mod sürümüyle). **F1**'e bas.

Oyun başka bir yerdeyse `Buckshot Roulette.exe` dosyasını içeren klasörü elle belirt:

```powershell
.\install.ps1 -GamePath "D:\SteamLibrary\steamapps\common\Buckshot Roulette\Buckshot Roulette_windows"
```

Kurulum programı „No write access” derse `install.bat`'a sağ tıkla ve **Yönetici olarak çalıştır**'ı seç
(Steam çoğu zaman `C:\Program Files (x86)` içine kuruludur). Kurulum programı bunun için kendisi de bir
**Yönetici olarak çalıştır** düğmesi sunar.

Güvenlik için iki kurulum programı da oyun klasörü, `mods` klasörü veya yazdıkları dosyalardan biri bir
bağlantıysa (sembolik bağlantı, bağlantı noktası veya sabit bağlantı) çalışmayı reddeder ve çalışırken
klasörleri açık tutar, böylece asla kandırılıp başka bir yere yazdırılamazlar. Ayrıntılar
[SECURITY.md](SECURITY.md) içindedir.

<details>
<summary>Elle kurulum</summary>

1. Oyun klasöründe (`Buckshot Roulette.exe`'nin bulunduğu yer) bir `mods` klasörü oluştur ve içine
   `mods/buckshot_modmenu.gd` dosyasını kopyala.
2. Exe'nin yanında bir `override.cfg` dosyası oluştur (BOM'suz UTF-8). Yol **mutlak** olmalı ve `/` eğik
   çizgilerini kullanmalı:

   ```ini
   [autoload]

   BuckshotModMenu="C:/Program Files (x86)/Steam/steamapps/common/Buckshot Roulette/Buckshot Roulette_windows/mods/buckshot_modmenu.gd"
   ```

Zaten bir `override.cfg` varsa `[autoload]` girdisini ona ekle.
</details>

## <a name="usage"></a>Kullanım

- Oyunun ana menüsünde oyun sürümünün yanındaki `- VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)` modun
  çalıştığını ve hangi sürüme sahip olduğunu gösterir. Yoksa oyun modu yüklememiştir (bkz.
  [Sorun giderme](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Troubleshooting-tr) sayfası).
  Oyunu başka bir klasöre veya sürücüye taşıdıysan kurulum programını yeniden çalıştır: oyun modu, kurulumda
  yazılan tam yol üzerinden bulur.
- **F1** menüyü açar ve kapatır. Her oyun oturumunda ilk seferinde giriş oynar: bir tık tüm metni
  gösterir, sonraki menüyü açar.
- **Esc** geri gider: bir sayfadan ana sayfaya, ana sayfadan da menünün dışına. Backspace ve bir oyun
  kumandasının Start ve B tuşları da oyunun kendi menüsündeki gibi aynısını yapar. Menü açıkken Esc'yi basılı
  tutmak seni yanlışlıkla oyundan çıkaramaz.
- **F2**, açıksa sıra sendeyken özel eşya *fişek arkaya*'yı kullanır (mod sayfası, ÖZEL EŞYALAR sekmesi). Aksi
  halde F2 oyunda kalır.
- Bir seçeneği açıp kapatmak için ona tıkla. **Hileler**, **Modlar** ve **Grafik** kendi sayfalarını
  açar.
- O sayfalarda sekmeler ayar grupları arasında geçiş yapar. Bir tık ayarı sonraki değere, sağ tık önceki
  değere geçirir. **[ SIFIRLA ]** tüm sayfayı orijinale döndürür ve **[ GERİ ]** ana sayfaya döner.
- Temiz bir oyunun ortasında ilk hileyi veya ilk modu açmak için 4 saniye içinde ikinci kez tıklaman
  gerekir; böylece skor tablosunu ve başarımları yanlışlıkla kaybetmezsin.
- Menü açıkken oyun hiçbir girdi almaz.
- Ayarlar `%APPDATA%\Godot\app_userdata\Buckshot Roulette\buckshot_modmenu.cfg` dosyasına kaydedilir.
  Eski sürümlerin ayarları devralınır: *hile modu* *fişek sırası* hilesi, *düello modu* *krupiye her şeyi
  bilir* modu olur.

### <a name="debug-log"></a>Hata ayıklama kaydı

Bir sorunun peşine düşmek istediğinde menüde **Hata ayıklama kaydı**'nı aç. Mod o zaman oyun klasöründeki
`mods\buckshot_modmenu.log` dosyasına, her satırda bir zaman damgası ve anında kaydetmeyle yazar, böylece
oyun çökse veya donsa bile hiçbir şey kaybolmaz:

- her oyun oturumunun başı ve sonu (sonu olmayan bir başlangıç oyunun çöktüğü veya donduğu anlamına
  gelir), sistemin (Windows sürümü, işlemci, ekran kartı ve kayıt oyun başlarken açıksa sürücü sürümü) ve
  modun tüm ayarları,
- modun yaptığı her şey (seçenekler, hileler ve modlar, grafik değişiklikleri, skor tablosu ve başarım
  koruması),
- masadaki herkesin zaten gördükleri: sayılarıyla her yeni dolum ve atılan ya da çıkarılan her fişek.
  Gizli sıra yalnızca *fişek sırası* veya *krupiye her şeyi bilir* açıkken, yani oyun zaten sayılmadığında
  görünür,
- her 10 saniyede FPS, 3D çözünürlük ve grafik belleği, ayrıca takılmalar,
- son oyun oturumundan, oyunun kendi kaydındaki hata satırları. Bu arada oyun exe'sinin başka
  başlatmaları (örneğin mod testleri veya araçlar) atlanır, böylece onların hataları asla seninkiler gibi
  görünmez.

Kayıt 128 MB'a kadar tutar: `buckshot_modmenu.log` 64 MB'a ulaştığında `buckshot_modmenu.old.log` olur
(eskisinin yerine geçer) ve yeni bir dosya başlar. Steam kimlikleri ve Windows kullanıcı adın maskelenir:
ad, bir yolda klasör adı olduğu her yerde, `C:\Users` dışında da (örneğin `D:\<name>\SteamLibrary` gibi
bir Steam kitaplığında) `<user>` olur. Oyun klasörü yazılabilir değilse kayıt ayarların yanına gider.

## <a name="fairness-and-leaderboard"></a>Adillik ve skor tablosu

- Oyun yalnızca **„Double or Nothing”** modunda, bir oyunun sonunda skor gönderir.
- **Hafıza yardımı** yalnızca kendin de hatırlayabileceğin şeyi gösterir: oyunun tüfeği doldururken
  duyurduğu sayılar, eksi gözünün önünde atılan veya çıkarılan fişekler. Bu yüzden skor tablosu onunla
  açık kalır. Bir **çevirici** namludaki fişeği çevirirse hafıza yardımı bunu açığa vurmaz. „NAMLUDA: TERS
  ÇEVRİLDİ, BİLİNMİYOR” ve önceki sayıları gösterir.
- Ayrıca **senin** tek kullanımlık telefon veya büyüteçle gördüğün fişekleri renklendirir ve fişekler
  atılırken, çıkarılırken veya çevrilirken onları izler. Bu, oyunun sana gösterdiği bilginin aynısıdır.
  Krupiyenin baktığı fişekler gri kalır. Bir sonraki dolumdan sonra her şey yeniden bilinmez olur.
- Bir oyun sırasında **bir hile veya mod**, kısa süreliğine bile olsa etkin olduğu ya da bir hile düğmesi
  kullanıldığı anda o oyun işaretlenir. Mod o zaman tam olarak o oyun için skor gönderimini engeller ve
  oyunun **Steam başarımlarının** oyun bitene kadar açılmasını önler. Yeniden kapatmak işareti kaldırmaz.
  Yeni bir oyun temiz başlar. Menü ve fişek göstergesi mevcut oyunun hâlâ sayılıp sayılmadığını her
  zaman gösterir.
- *Krupiye her şeyi bilir* oyunu kolaylaştırmaz, zorlaştırır; ama kuralları değiştirdiği için diğer her
  mod gibi mod sayılır.
- Gönderim veya başarımlar güvenli şekilde engellenemiyorsa (örneğin bir oyun güncellemesinden sonra),
  hileler ve modlar o oyunda etkisizdir; menü o zaman „HİLELER ETKİSİZ (SKOR KORUMASI YOK)” der. Böylece
  mod hileli bir skoru asla göndermez ve hileli veya modlu bir oyunda asla başarım açmaz.
- **Çok oyunculuda** menü ve tüm oynanış özellikleri kapalıdır. Yalnızca seçtiğin grafik ayarları etkin
  kalır, çünkü onlar yalnızca oyunun kendi ekranında nasıl çizildiğini değiştirir.

Hafıza yardımının bir skor tablosunda adil sayılıp sayılmadığına sonuçta geliştirici ve topluluk karar
verir. Mod yalnızca oyunun kendisinin duyurduğu bilgileri gösterir.

## <a name="uninstall"></a>Kaldırma

Kurulum programını çalıştır ve **Modu kaldır**'a tıkla ya da zip içindeki **`uninstall.bat`**'a çift
tıkla. İkisi de `override.cfg` dosyasını siler (yalnızca bu mod yazdıysa), kurulum sırasında yedeklenen bir
`override.cfg` dosyasını geri getirir ve mod dosyasını, ayarları ve hata ayıklama kaydını siler. Elle: oyun
klasöründeki `override.cfg` ve `mods\buckshot_modmenu.gd` dosyalarını sil.

## <a name="how-it-works"></a>Nasıl çalışır

Buckshot Roulette, Godot 4 motorunda çalışır. Godot başlarken exe'nin yanındaki bir `override.cfg`
dosyasını okur ve onun `[autoload]` bölümü sayesinde oyun mod betiğini de yükler. Bu şu anlama gelir:

- **Hiçbir oyun dosyası değiştirilmez:** exe yamalanmaz, oyun arşivi açılmaz, DLL yok, bellek kurcalaması
  yok.
- Çalışırken mod, tıpkı oyunun kendi betiklerinin yaptığı gibi mevcut turun durumunu okur.
- Hileler ve modlar oyunun kendi değişkenleri üzerinden çalışır (canlar, hasar, oyunun kurasında baktığı
  eşya sayıları, turlarının ayarları), oyunun onları kendisi okuduğu anlarda. Oyunun tur ayarlarında
  değiştirdikleri, bir seçeneği yeniden *Orijinal* yaptığında veya sahne değiştiğinde geri verilir.
- Çanta eşyası, oyun çalışırken oyunun eşya listelerine eklenir: oyunun kendi pompalı tüfek fişeği gibi
  görünen bir çevirici kopyası. Oyun onu kendi eşyaları gibi çeker, sen onu aldığında da mod işini yapar.
  Kapatılınca listelerden yeniden çıkarılır.
- Başarımları engelli tutmak için mod, oyunun başarım yöneticisine aynı iki fonksiyona sahip ama hiçbir
  şey açmayan bir yedek verir; yalnızca o oyun için. Skor gönderimi de aynı şekilde engellenir.
- Ana menüde kendi satırını oyunun sürüm etiketinin metnine ekler. Orada başka hiçbir şey değişmez: çok
  oyunculu bir lobiye katılırken oyunun karşılaştırdığı sürüm ayrı bir değerdir ve çok oyunculu sahnelere
  dokunulmaz.
- Grafik sayfası Godot'nun kendi işleme ayarlarını kullanır (işleme ölçeği, kenar yumuşatma, doku
  filtreleri, gölge haritası boyutu ve filtresi, sahnenin pozlaması ve parıltısı, bant giderme, VSync,
  kare hızı sınırı) ve oyunun kendi renk azaltma filtresini gösterir veya gizler. Keskinleştirme, modun
  yalnızca 3D görüntünün üstüne koyduğu küçük bir ekran gölgelendiricisidir. Beta işleme sınırı için aynı
  3D sahneyi gösteren kendi gizli viewport'unu ekler. Oyunun ayar dosyasına dokunmaz ve [ SIFIRLA ]
  özgün değerleri geri getirir.
- Göstergesi için kurulu oyunla gelen piksel yazı tipini kullanır. Yazı tipi burada yer almaz.
- Kurulum programı (`setup/Setup.cs`, metinleri `setup/Strings.cs` içinde olan küçük bir Windows Forms
  programı) mod dosyasını içerir ve `install.ps1` ile tam olarak aynı iki şeyi yazar: `mods\` içindeki mod
  dosyası ve `override.cfg`. Oyunu Steam'in kendi kitaplık listesi üzerinden bulur ve bilgisayarında başka
  hiçbir şeyi değiştirmez. Senin dilinde açılmak için yalnızca oyunun kendi seçenekler dosyasındaki dil
  ayarını okur. İki kurulum programı da hiçbir şey indirmez.

## <a name="compatibility"></a>Uyumluluk

- Windows'ta **Buckshot Roulette V2.2.0 (Steam)** ile denendi.
- Menü ve oynanış özellikleri: yalnızca tek oyunculu. Grafik ayarları çok oyunculuda da geçerlidir.
- Oyun güncellemeleri modu bozabilir. Böyle olursa modu kaldır (kurulum programı veya `uninstall.bat`) ya
  da bir güncelleme bekle.

## <a name="help-and-community"></a>Yardım ve topluluk

- **Sorular ve yardım:** [Discussions → Q&A](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions/categories/q-a) bölümünde sor.
- **İpuçları ve fikirler:** [Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions) bölümünde paylaş.
- **SSS ve sorun giderme:** [wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-tr)'ye bak.
- **Hatalar ve çeviri düzeltmeleri:** bir [issue](https://github.com/Rheinwolf/buckshot-roulette-modmenu/issues/new/choose) aç.
- **Katkıda bulunma:** bkz. [CONTRIBUTING.md](CONTRIBUTING.md). Lütfen [Davranış Kurallarına](CODE_OF_CONDUCT.md) uy.
- **Güvenlik sorunları:** özel olarak bildir, bkz. [SECURITY.md](SECURITY.md).
- **Erişilebilirlik:** bkz. [ACCESSIBILITY.md](ACCESSIBILITY.md).

## <a name="credits"></a>Emeği geçenler

- **Mod:** [Rheinwolf](https://github.com/Rheinwolf) tarafından yapıldı.
- **Özel eşya *fişek arkaya* fikri:** Reddit'ten
  [u/StinkySlinky1218](https://www.reddit.com/user/StinkySlinky1218/); özel eşyalar önerdi, örneğin o anki
  fişeği arkaya gönderen bir eşya. Teşekkürler!
- **Ekran görüntüleri:** `docs/` içindeki görüntüler oyunun kendi içeriğini, kendi motoruyla modun
  ayarlarıyla işlenmiş olarak gösterir.
- **Buckshot Roulette:** **Mike Klubnika**'nın bir oyunu, yayıncı **CRITICAL REFLEX**. Mod oyunun içinde
  çalışır ve onun piksel yazı tipini kullanır, ama bu depoda hiçbir oyun içeriği yer almaz.

## <a name="license"></a>Lisans

Bu modun kodu [MIT lisansı](../../LICENSE) altındadır. Buckshot Roulette ve ekran görüntülerinde görünenler de
dâhil tüm oyun içeriği ilgili sahiplerine aittir.

## <a name="project-statistics"></a>Proje istatistikleri

Modun boyutunu, her değişiklikte otomatik güncellenen [İngilizce README](../../README.md#project-statistics)
içindeki tablo gösterir.
