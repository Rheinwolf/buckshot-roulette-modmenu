<!-- translation: README.md ffa1faeddd32051d -->
# <a name="buckshot-roulette--mod-menu"></a>Buckshot Roulette – menu moda

<!-- languages -->
[English](../../README.md) · [Eesti](../et/README.md) · [Русский](../ru/README.md) · [Español (Latinoamérica)](../es-419/README.md) · [Español (España)](../es/README.md) · [Français](../fr/README.md) · [Italiano](../it/README.md) · [日本語](../ja/README.md) · [한국어](../ko/README.md) · **Polski** · [Português](../pt/README.md) · [Deutsch](../de/README.md) · [Türkçe](../tr/README.md) · [Українська](../uk/README.md) · [简体中文](../zh-Hans/README.md) · [繁體中文](../zh-Hant/README.md)
<!-- /languages -->

> [!NOTE]
> Ta strona została przetłumaczona z angielskiego z pomocą AI. Wersją główną jest [wersja angielska](../../README.md); jeśli się różnią, obowiązuje angielska. Poprawki są bardzo mile widziane: [jak pomóc](../../CONTRIBUTING.md#translations).

> [!IMPORTANT]
> **Nieoficjalny mod fana od [Rheinwolf](https://github.com/Rheinwolf).** **Nie** jestem twórcą Buckshot Roulette, tylko hobbystą, który robi mody.
> Buckshot Roulette to gra **Mike'a Klubniki** (wydawca: **CRITICAL REFLEX**). Ten projekt nie jest z nimi
> powiązany ani przez nich zatwierdzony.
>
> **To repozytorium nie zawiera żadnych danych gry:** żadnych plików gry, wypakowanych skryptów, modeli,
> tekstur ani dźwięków. Zawiera tylko skrypt moda i jego instalatory (oraz zrzuty ekranu z gry w `docs/`).
> Potrzebujesz własnej, legalnie kupionej kopii gry.

Małe menu moda dla Buckshot Roulette (wersja Steam). Naciśnij **F1**, aby je otworzyć. W menu głównym gry
linia z wersją gry w lewym dolnym rogu pokazuje, że mod jest załadowany, na przykład
`V2.2.0 (STEAM) - VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)`. Przy pierwszym otwarciu menu odtwarza się krótkie
intro:

![Intro](../../docs/intro.png)

![Menu moda](../../docs/menu.png)

## <a name="what-the-engine-can-do"></a>Co potrafi silnik

Silnik samej gry, z ustawieniami grafiki moda podkręconymi na maksimum i renderowaniem w
**15360×8640 (16K)**. Ani jednej nowej tekstury czy modelu: tylko to, co jest w zainstalowanej grze.

[![Stół krupiera, wyrenderowany w 15360x8640 i zmniejszony do 3840x2160](../../docs/render-table-4k.jpg)](../../docs/render-table-4k.jpg)

![Po lewej: obraz gry w 960x540. Po prawej: ten sam widok wyrenderowany w 15360x8640](../../docs/render-compare.jpg)

![Twarz krupiera: 192x108 pikseli w oryginale, 3072x1728 pikseli z modem](../../docs/render-zoom.jpg)

<details>
<summary>Więcej renderów</summary>

![Widok gracza na stół](../../docs/render-player-view.jpg)

![Widok gracza: oryginał i mod obok siebie](../../docs/render-compare-player-view.jpg)

![Krupier z bliska](../../docs/render-dealer.jpg)

![Toaleta](../../docs/render-restroom.jpg)

![Defibrylator i radiomagnetofon](../../docs/render-defibrillator.jpg)

![Klub](../../docs/render-club.jpg)

![Gość klubu](../../docs/render-smoker.jpg)
</details>

*Jak powstały:* każdy obraz to pojedyncza klatka 15360×8640, wyrenderowana na GeForce RTX 3050 (6 GB) z
prędkością około 1 klatki na sekundę, a potem zmniejszona do 4K lub 1080p. Ustawienia: filtrowanie
anizotropowe 16x, rozdzielczość cieni 16384, filtr cieni Ultra, FXAA, usuwanie pasm, filtr retro
wyłączony. Kamera stoi w pozycjach kamery samej gry. Do tych obrazów scena działała bez skryptów gry, więc
na stole nic nie leży, a znaczniki kliknięć `[ ]` są zawsze widoczne. Strona „oryginał” to obraz gry w
960×540 z jej filtrem retro, powiększony bez wygładzania. W grze ten sam rozmiar odpowiada rozdzielczości
3D 4320p z supersamplingiem 200 % i limitem renderowania 8x na ekranie 1080p lub 1440p (zobacz
[Beta limitu renderowania](#beta-render-limit)).

## <a name="features"></a>Funkcje

| Opcja | Domyślnie | Co robi | Ranking i osiągnięcia |
|---|---|---|---|
| **Podpowiedź** | **wł.** | Pokazuje, ile ostrych i ślepych nabojów zostało. Gra sama ogłasza te liczby, gdy ładuje strzelbę; wystarczyłoby liczyć. Pod liczbami jeden szary kontur na każdy nabój. Nabój, który widziałeś przez **jednorazowy telefon** albo **lupę**, dostaje swój kolor i przesuwa się dalej z każdym strzałem. | zostają otwarte |
| **Duży wskaźnik** | wył. | Podwaja rozmiar wskaźnika nabojów. | bez wpływu |
| **Dziennik debugowania** | wył. | Zapisuje, co robi mod, FPS, przycięcia i błędy do `mods\buckshot_modmenu.log` w folderze gry, linia po linii, na bieżąco. Najwyżej 128 MB, zachowywany między sesjami, żeby problemy dało się wyśledzić także później. Zobacz [Dziennik debugowania](#debug-log). | bez wpływu |
| **Oszustwa** | wył. | Otwiera stronę oszustw z czterema kartami: kolejność nabojów, nieśmiertelność, uzupełnienie żyć, krupier na 1 życie, wybór przedmiotu, który losujesz, twoje przedmioty na ładowanie, odwrócenie naboju w komorze, podwójne obrażenia i wieczne kajdanki. Zobacz [Oszustwa](#cheats). | zablokowane |
| **Mody** | oryginał | Otwiera stronę modów z trzema kartami: *krupier wie wszystko* (gra hardcore), życia, naboje i przedmioty na ładowanie, pula przedmiotów oraz własny przedmiot, który przesyła nabój z komory na koniec, klawiszem F2 albo jako prawdziwy przedmiot z walizki. Zobacz [Mody](#mods). | zablokowane |
| **Grafika** | oryginał | Otwiera stronę grafiki z trzema kartami: rozdzielczość 3D do 8K, supersampling, beta limitu renderowania do 16x, MSAA, FXAA, TAA, filtry tekstur, jakość cieni, poświata, filtr retro, jasność, wyostrzanie, usuwanie pasm, VSync, limit FPS oraz miejsce wyświetlania FPS i wskaźnika nabojów. Zobacz [Grafika](#graphics). | bez wpływu |

Podczas gry **wskaźnik nabojów** (w lewym górnym rogu, chyba że przesuniesz go na stronie grafiki) zawsze
pokazuje, czy bieżąca rozgrywka nadal liczyłaby się do rankingu. Liczby i rząd nabojów zostają na ekranie
przez całą rundę, także między dwoma ładowaniami („OSTRE 0 ŚLEPE 0”), więc wskaźnik nie miga ciągle:

![Wskaźnik nabojów](../../docs/hud.png)

*Po lewej: tylko podpowiedź. Jednorazowy telefon pokazał, że nabój 3 jest ostry, reszta jest nieznana
(szara). Pośrodku: kolejność nabojów i krupier wie wszystko razem, wyrównany pojedynek (POJEDYNEK). Po
prawej: sam krupier wie wszystko, gra hardcore (HARDCORE), plus inne mody (MODY): własny przedmiot *nabój na
koniec*, którego w tym ładowaniu można użyć jeszcze dwa razy.*

## <a name="cheats"></a>Oszustwa

Linia **Oszustwa** otwiera stronę z czterema kartami: **WIEDZA**, **ŻYCIA**, **PRZEDMIOTY** i
**STRZELBA**. Domyślnie wszystko jest wyłączone. Gwiazdka (\*) przy nazwie karty oznacza, że coś jest tam
włączone. **Kliknij** ustawienie, aby przejść do następnej wartości, a **prawym przyciskiem** wróć.
**[ RESETUJ ]** wyłącza wszystkie oszustwa.

Każde oszustwo kosztuje rozgrywkę, w której zostało użyte: **bez rankingu, bez osiągnięć Steam**, zobacz
[Uczciwość i ranking](#fairness-and-leaderboard).

![Strona oszustw, karta WIEDZA](../../docs/cheats.png)

<details>
<summary>Karty ŻYCIA, PRZEDMIOTY i STRZELBA</summary>

![Strona oszustw, karta ŻYCIA](../../docs/cheats-lives.png)

![Strona oszustw, karta PRZEDMIOTY](../../docs/cheats-items.png)

![Strona oszustw, karta STRZELBA](../../docs/cheats-shotgun.png)
</details>

*Przykładowe wartości.*

| Karta | Oszustwo | Wartości | Co robi |
|---|---|---|---|
| WIEDZA | **Kolejność nabojów** | **Wył.**, Wł. | Koloruje każdy nabój we wskaźniku nabojów, więc cały czas widzisz dokładną kolejność. Nabój w komorze jest zaznaczony na żółto. Nie losujesz już lupy ani jednorazowego telefonu, bo nic by ci nie dały: zamiast nich częściej wypadają twoje inne przedmioty. Krupier nadal je dostaje. (Do v1.5.1 nazywało się *tryb oszustwa*.) |
| ŻYCIA | **Nieśmiertelność** | **Wył.**, Wł. | Strzały i przeterminowany lek nie odbierają ci żyć. |
| ŻYCIA | **Uzupełnij życia** | [ UŻYJ ] | Twoje życia wracają do maksimum. Tylko w twojej turze. |
| ŻYCIA | **Krupier na 1 życie** | [ UŻYJ ] | Krupier spada do 1 życia. Tylko w twojej turze. |
| PRZEDMIOTY | **Wybierz przedmiot** | **Losowo**, jeden z 9 przedmiotów, *nabój na koniec* | Każdy przedmiot, który losujesz z walizki, jest tym. Musi być w puli przedmiotów bieżącej rozgrywki (zobacz [Mody](#mods)); w przeciwnym razie linia pokazuje „NIE MA W PULI” i losujesz normalnie. *Nabój na koniec* działa tylko wtedy, gdy wypada z walizki. |
| PRZEDMIOTY | **Twoje przedmioty na ładowanie** | **Oryginał**, 1 do 8 | Ile przedmiotów losujesz na ładowanie. Krupier zachowuje swoją liczbę. |
| STRZELBA | **Odwróć nabój w komorze** | [ UŻYJ ] | Ostry staje się ślepy, ślepy staje się ostry. Tylko w twojej turze. |
| STRZELBA | **Podwójne obrażenia** | **Wył.**, Wł. | Twoje strzały w krupiera odbierają dwa razy więcej żyć. |
| STRZELBA | **Wieczne kajdanki** | **Wył.**, Wł. | Skuty krupier zostaje skuty aż do następnego ładowania. |

Przyciski **[ UŻYJ ]** działają raz i wymagają twojej tury: jeśli nie jest twoja tura albo nie ma nic do
zrobienia (na przykład twoje życia są już pełne), przycisk to pokazuje.

## <a name="mods"></a>Mody

Linia **Mody** otwiera stronę z trzema kartami: **ZASADY**, **PULA PRZEDMIOTÓW** i **WŁASNE PRZEDMIOTY**. Mody
zmieniają zasady rozgrywki, zamiast ci pomagać: *krupier wie wszystko* czyni ją nawet dużo trudniejszą.
Wszystko zaczyna się od zasad samej gry, a **[ RESETUJ ]** je przywraca. Tak jak oszustwa, mod kosztuje
rozgrywkę: **bez rankingu, bez osiągnięć Steam**.

![Strona modów, karta ZASADY](../../docs/mods.png)

<details>
<summary>Karty PULA PRZEDMIOTÓW i WŁASNE PRZEDMIOTY</summary>

![Strona modów, karta PULA PRZEDMIOTÓW](../../docs/mods-pool.png)

![Strona modów, karta WŁASNE PRZEDMIOTY](../../docs/mods-custom.png)
</details>

*Przykładowe wartości. Przy włączonej kolejności nabojów lupa i jednorazowy telefon pokazują TYLKO
KRUPIER.*

| Karta | Mod | Wartości | Co robi |
|---|---|---|---|
| ZASADY | **Krupier wie wszystko** | **Wył.**, Wł. | Krupier zna każdy nabój, zawsze. Sam w sobie to gra hardcore: wskaźnik nabojów pokazuje HARDCORE. Razem z oszustwem *kolejność nabojów* obie strony wiedzą wszystko: wyrównany pojedynek, pokazany jako POJEDYNEK. Krupier nie losuje już lupy ani jednorazowego telefonu, zamiast nich częściej wypadają jego inne przedmioty. (Do v1.5.1 nazywało się *tryb pojedynku*.) |
| ZASADY | **Życia** | **Oryginał**, 1 do 6 | Życia obu stron na początku rundy. Zmiana jest widoczna od następnej rundy. |
| ZASADY | **Naboje na ładowanie** | **Oryginał**, 2 do 8 | Ile nabojów trafia do strzelby na ładowanie. Ostre i ślepe zachowują mniej więcej proporcje gry. |
| ZASADY | **Przedmioty na ładowanie** | **Oryginał**, 0 do 8 | Ile przedmiotów ty i krupier losujecie na ładowanie, także w pierwszej rundzie. 0 = brak przedmiotów. |
| PULA PRZEDMIOTÓW | **Piła, lupa, piwo, paczka papierosów, kajdanki, przeterminowany lek, jednorazowy telefon, adrenalina, inwerter** | **Oryginał**, Wł., Wył. | Które przedmioty mogą wypaść z walizki. *Wł.* = także w trybie gry, który wyklucza ten przedmiot (główna gra ma tylko pierwszych pięć). *Wył.* = nigdy. Jeśli pula stałaby się za mała dla gry, używana jest pula gry, a strona to pokazuje. |
| WŁASNE PRZEDMIOTY | **Nabój na koniec** | **Wył.**, 1 do 3 | Własny przedmiot tylko dla ciebie, do użycia najwyżej tyle razy na ładowanie: nabój w komorze trafia na koniec strzelby, a na jego miejsce wchodzi następny. Użyj go w swojej turze klawiszem **F2** albo przyciskiem **[ UŻYJ ]** w wierszu poniżej. Wskaźnik nabojów pokazuje, ile użyć zostało. |
| WŁASNE PRZEDMIOTY | **W walizce** | **Wył.**, 1 do 3 | *Nabój na koniec* jako prawdziwy przedmiot: żółty nabój, który wypada z walizki jak inne przedmioty, tylko dla ciebie, najwyżej tyle naraz na twoim stole. Podnieś go w swojej turze, aby go użyć. Działa samodzielnie: wiersz powyżej może zostać wyłączony. |

**Nabój na koniec** działa jak przedmiot, którego nie ma w walizce. To, co ty i krupier wiedzieliście o
nabojach, przesuwa się razem z nimi: nabój, który widziałeś przez lupę, jest nadal znany na końcu, a krupier
zapomina nabój w komorze, który znał (przy *krupier wie wszystko* od razu poznaje nowy). Gdy został jeden
nabój, nie ma czego przesyłać na koniec, a tuż po inwerterze, dopóki nie znasz naboju w komorze, przedmiot
czeka, aż go poznasz. Mod zajmuje F2 tylko wtedy, gdy przedmiot jest włączony.

**W walizce** (od v1.8.0) ten sam przedmiot staje się prawdziwy: żółty nabój do strzelby, który losujesz razem
z innymi przedmiotami. Krupier nigdy go nie dostaje i nigdy ci go nie zabiera. Najedź na niego myszą, aby
przeczytać, co robi, i podnieś go w swojej turze: nabój w komorze trafia na koniec, z dźwiękiem gry, z jakim
ładuje się nabój. Dopóki nic nie może zrobić (został jeden nabój albo tuż po inwerterze, dopóki nie znasz
naboju w komorze), gra nie pozwala go podnieść, jak każdego przedmiotu, którego w tej chwili nie da się użyć,
i zostaje ci na później. Oszustwo *wybierz przedmiot* też może go wybrać.

![Nabój na koniec po twojej stronie stołu](../../docs/briefcase-item.jpg)

*Żółty nabój po twojej stronie stołu, obok inwertera, piwa i lupy. Filtr retro gry przygasza jego żółty
kolor.*

**Lupa i jednorazowy telefon** tylko pokazują naboje, więc są bezużyteczne dla strony, która zna każdy
nabój. Przy włączonej *kolejności nabojów* już ich nie losujesz; przy włączonym *krupier wie wszystko* nie
losuje ich krupier. Ich linie w puli przedmiotów pokazują wtedy na żółto, kto je jeszcze dostaje: TYLKO
KRUPIER, TYLKO TY albo WYŁ., gdy obie strony wiedzą wszystko. Ustaw linię na **Wł.**, aby zachować ten
przedmiot dla obu stron.

## <a name="graphics"></a>Grafika

Linia **Grafika** otwiera osobną stronę z trzema kartami: **JAKOŚĆ**, **SZCZEGÓŁY** i **EKRAN**. Kliknij
kartę, aby na nią przejść. Gwiazdka (\*) przy nazwie karty oznacza, że co najmniej jedno ustawienie na tej
karcie różni się od oryginału. **Kliknij** ustawienie, aby przejść do następnej wartości, a **prawym
przyciskiem** wróć do poprzedniej. Każde ustawienie zaczyna od oryginalnego wyglądu gry, a **[ RESETUJ ]**
w każdej chwili wszystko przywraca.

![Strona grafiki, karta JAKOŚĆ](../../docs/graphics.png)

<details>
<summary>Karty SZCZEGÓŁY i EKRAN</summary>

![Strona grafiki, karta SZCZEGÓŁY](../../docs/graphics-details.png)

![Strona grafiki, karta EKRAN](../../docs/graphics-screen.png)
</details>

*Przykładowe wartości.*

**JAKOŚĆ**

| Ustawienie | Wartości | Co robi |
|---|---|---|
| **Rozdzielczość 3D** | **Oryginał**, 720p, 1080p, 1440p, 2160p (4K), 2880p (5K), 3240p (6K), 4320p (8K), Natywna | Rozdzielczość renderowania sceny 3D. *Oryginał* to 960×540 gry. *Natywna* to twój ekran. Działają też wartości powyżej twojego ekranu: scena jest renderowana większa, a potem zmniejszana. Gdy tylko nie jest to *Oryginał*, teksty i menu też są rysowane ostro w rozdzielczości okna. |
| **Supersampling** | **Wył.**, 125 %, 150 %, 200 % | Mnoży wybraną rozdzielczość 3D, renderuje ją i zmniejsza, dla najczystszych krawędzi. Bardzo wymagające. Działa też z *Oryginałem*: 200 % renderuje w 1920×1080 i zachowuje pikselowy wygląd. |
| **Limit renderowania** | **2x**, 4x (beta), 8x (beta), 16x (beta) | Jak bardzo rozdzielczość 3D może przekroczyć twój ekran, na każdą stronę. 2x to własny limit silnika. 4x, 8x i 16x to beta, która idzie dalej, zobacz [Limit renderowania: 2x czy 4x-16x?](#render-limit-2x-or-4x-16x). **Najpierw wyłącz MSAA i TAA**, inaczej gra może się zawiesić. Działa tylko wtedy, gdy rozdzielczość 3D nie jest *Oryginałem*. |
| **Skalowanie** | **Dwuliniowy**, FSR 1.0 | Jak obraz 3D jest powiększany, gdy jest mniejszy od okna (na przykład 720p na ekranie 1440p). FSR 1.0 jest ostrzejszy. Bez wpływu w rozdzielczości natywnej lub wyższej. |
| **MSAA** | **Wył.**, 2x, 4x, 8x | Wygładza krawędzie obiektów 3D. Kosztuje dużo wydajności. |
| **FXAA** | **Wył.**, Wł. | Wygładza krawędzie w postprocessingu. Kosztuje prawie nic, obraz staje się trochę bardziej miękki. |
| **TAA** | **Wył.**, Wł. | Wygładza krawędzie i migotanie na przestrzeni kilku klatek. W ruchu może rozmazywać. |

**SZCZEGÓŁY**

| Ustawienie | Wartości | Co robi |
|---|---|---|
| **Filtr tekstur** | **Oryginał**, Dwuliniowy, Trójliniowy, Anizotropowy 2x, 4x, 8x, 16x | *Oryginał* zachowuje mieszankę gry z teksturami ostrymi co do piksela i wygładzonymi. Pozostałe wartości stosują jeden filtr do wszystkich tekstur 3D. Filtrowanie anizotropowe utrzymuje ostrość tekstur pod płaskim kątem, na przykład stołu. Działa od razu, bez restartu. |
| **Rozdzielczość cieni** | 32, 64, 128, 256, 512, 1024, 2048, **4096**, 8192, 16384, 32768, 65536, 131072, 262144 px | Rozmiar mapy cieni świateł. Wyższe wartości dają ostrzejsze krawędzie cieni, ale potrzebują więcej pamięci graficznej i kosztują klatki na sekundę. Przy 2048 krawędzie stają się wyraźnie poszarpane, poniżej większość cieni znika. Mod sprawdza największą teksturę, na jaką pozwala twoja karta graficzna (16384 lub 32768 na obecnych kartach): powyżej używa tego limitu i dodaje „(MAKS)” do wartości. Zobacz [Rozdzielczość cieni w szczegółach](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Graphics-pl#shadow-resolution-in-detail). |
| **Filtr cieni** | Twardy, Bardzo niski, **Niski**, Średni, Wysoki, Ultra | Jak miękkie są krawędzie cieni. *Twardy* nie ma żadnego zmiękczenia. Wysoki i Ultra kosztują dużo klatek na sekundę. |
| **Poświata** | **Wył.**, Niski, Wysoki | Delikatna poświata wokół świateł i jasnych powierzchni. Nie jest częścią oryginalnego wyglądu. |

**EKRAN**

| Ustawienie | Wartości | Co robi |
|---|---|---|
| **Jasność** | 50 %, 70 %, 85 %, **100 %**, 115 %, 130 %, 150 %, 175 %, 200 % | Rozjaśnia lub przyciemnia scenę 3D. Menu, teksty i wskaźnik moda zostają bez zmian. Przejścia samej gry nadal działają na wierzchu. |
| **Wyostrzanie** | **Wył.**, 25 %, 50 %, 75 %, 100 % | Filtr wyostrzający na obrazie 3D, dla wyraźniejszych krawędzi i tekstur, także po FXAA lub TAA. Menu i teksty nie są wyostrzane. Kosztuje prawie żadnych klatek na sekundę. |
| **Filtr retro** | **Wł.**, Wył. | Własna redukcja kolorów gry. Domyślnie jest włączona, jak w oryginale. Wyłącz ją, aby uzyskać gładkie przejścia kolorów. |
| **Usuwanie pasm** | **Wył.**, Wł. | Wygładza widoczne stopnie kolorów w ciemnych przejściach. Działa najlepiej z wyłączonym filtrem retro, bo filtr retro celowo dodaje własne stopnie kolorów. |
| **VSync** | **Wł.**, Wył., Adaptacyjny, Szybki | *Wł.* synchronizuje się z twoim ekranem, bez rozrywania obrazu. *Wył.* pozwala na więcej FPS, ale obraz może się rozrywać. *Adaptacyjny* rozrywa tylko wtedy, gdy liczba klatek spada poniżej odświeżania ekranu. *Szybki* (mailbox) nie rozrywa i ma mniejsze opóźnienie sterowania; nie każdy sterownik grafiki go obsługuje. |
| **Limit FPS** | **Wył.**, 30, 60, 90, 120, 144, 165, 240 | Ogranicza liczbę klatek. Mniej ciepła i hałasu wentylatorów, zwłaszcza z wyłączonym VSync. |
| **Wyświetlanie FPS** | **Wył.**, Prawy górny róg, Prawy dolny róg, Dół, środek, Lewy dolny róg, Lewy górny róg, Góra, środek | Pokazuje liczbę klatek i bieżącą rozdzielczość 3D w wybranym miejscu, na przykład `60 FPS - 1920X1080`. |
| **Wskaźnik nabojów** | **Lewy górny róg**, Góra, środek, Prawy górny róg, Prawy dolny róg, Dół, środek, Lewy dolny róg | Miejsce, w którym podczas rundy znajduje się wskaźnik nabojów (liczby, rząd nabojów i linia rankingu). Po prawej lub pośrodku jego tekst wyrównuje się do tej strony. Jeśli wyświetlanie FPS używa tego samego miejsca, ustawia się tuż nad wskaźnikiem nabojów, zamiast go zasłaniać. |

**Pogrubienie** = oryginalny wygląd gry i wartość domyślna.

- Ustawienia są zapisywane i stosowane ponownie przy następnym uruchomieniu. Ustawienia ze starszych
  wersji są zachowywane; nowe ustawienia zaczynają od oryginału. Wyświetlanie FPS, które przed v1.5.0 było
  „włączone”, zostaje w prawym górnym rogu.
- Zmieniają tylko to, jak gra jest rysowana na twoim ekranie. Nigdy nie wpływają na ranking.
- **Wydajność:** gra już teraz jest wymagająca w niektórych pomieszczeniach. Ze słabą albo zintegrowaną
  kartą graficzną *Natywna* lub więcej może o połowę obniżyć liczbę klatek. Jeśli się tnie, spróbuj 720p
  lub 1080p z FSR 1.0 i FXAA.
- **Limit silnika:** gra działa na Godot 4.1, który renderuje scenę 3D najwyżej w podwójnej rozdzielczości
  twojego ekranu na każdą stronę (cztery razy więcej pikseli). Jeśli rozdzielczość i supersampling razem
  wymagają więcej, niż pozwala limit renderowania, mod używa maksimum, a wyświetlanie FPS dodaje „(MAKS)”.
  Z limitem renderowania 2x maksimum na ekranie 1440p to 5120×2880 (5K), na ekranie 4K 7680×4320 (8K).
  Godot 4.1 nie ma SMAA; dla jeszcze gładszych krawędzi dodaj MSAA, FXAA lub TAA.
- **Inne proporcje obrazu** (16:10, 21:9, ...): gra zawsze pokazuje obraz 16:9 i resztę wypełnia czarnymi
  pasami. Wartości rozdzielczości odnoszą się do wysokości tego obrazu 16:9, więc działają na każdym
  ekranie.
- Ustawienia z v1.1.0 są przejmowane. Stare wartości rozdzielczości 150 % i 200 % stają się *Natywną* z
  supersamplingiem 150 % lub 200 %.
- **Nie oferujemy:** okluzja otoczenia (SSAO, SSIL), odbicia w przestrzeni ekranu i poświata bez bloomu
  zostały przetestowane na scenach gry i nie zmieniają w nich niczego widocznego. Pola widzenia nie da się
  zmienić, bo gra sama ustawia je w każdej klatce.

### <a name="render-limit-2x-or-4x-16x"></a>Limit renderowania: 2x czy 4x-16x?

Limit renderowania decyduje, o ile obraz 3D może przekroczyć twój ekran, **na każdą stronę**. Ma znaczenie
tylko wtedy, gdy rozdzielczość 3D i supersampling razem wymagają więcej niż dwukrotności twojego ekranu.

- **2x** (domyślnie) to to, co silnik gry potrafi sam: do dwukrotnej szerokości i dwukrotnej wysokości
  twojego ekranu, czyli cztery razy więcej pikseli. Bezpieczne i stabilne na każdym PC.
- **4x, 8x i 16x** to **beta** moda: do 4, 8 lub 16 razy na każdą stronę. Mod renderuje scenę do dużo
  większego, ukrytego obrazu i zmniejsza go do okna. Krawędzie i drobne szczegóły stają się jeszcze
  czystsze, ale jest to **skrajnie wymagające** i przeznaczone dla mocnych kart graficznych. Najpierw
  wyłącz MSAA i TAA.

Przykład na **ekranie 1080p** (1920×1080):

| Limit renderowania | Największy obraz 3D | Potrzebny do |
|---|---|---|
| **2x** | 3840×2160 (4K) | do 2160p albo 1080p z supersamplingiem 200 % |
| 4x (beta) | 7680×4320 (8K) | 4320p albo 2160p z supersamplingiem 200 % |
| 8x (beta) | 15360×8640 (16K) | 4320p z supersamplingiem 200 %, maksimum, jakie oferuje mod |
| 16x (beta) | tutaj tak samo jak 8x | tylko na ekranach mniejszych niż 1080p, na przykład 1366×768 |

Jeśli wybierzesz więcej, niż pozwala limit renderowania, mod renderuje tyle, ile pozwala, a wyświetlanie
FPS dodaje „(MAKS)”. Limit renderowania jest więc bezpiecznym sufitem: zostaw go na 2x, chyba że naprawdę
chcesz wyżej.

### <a name="beta-render-limit"></a>Beta limitu renderowania

Limity renderowania **4x**, **8x** i **16x** wychodzą poza 2x silnika. Okno przestaje wtedy samo rysować
3D. Ukryty obraz 2, 4 lub 8 razy większy niż obraz twojego ekranu znów renderuje scenę do 2x, a filtr
uśrednia ją z powrotem do okna. Efekty ekranowe samej gry, takie jak filtr retro, zostają na wierzchu.
Kliknięcia działają jak zwykle.

- **To beta i jest skrajnie wymagająca.** Pomyślana do sprawdzania, na co stać mocną kartę graficzną.
  Zintegrowany układ Intela osiągnął około 1 FPS w 10240×5760, GeForce RTX 3050 (6 GB) około 1 FPS w
  15360×8640 (zobacz [Co potrafi silnik](#what-the-engine-can-do)).
- **Największy obraz to 15360×8640 (16K):** 4320p z supersamplingiem 200 %. Potrzebny limit renderowania
  zależy od twojego ekranu: 4x na ekranie 4K, 8x przy 1080p i 1440p, 16x na mniejszych ekranach jak
  1366×768. Jeśli limit renderowania jest niższy, mod renderuje tyle, ile pozwala, a wyświetlanie FPS
  dodaje „(MAKS)”. Do tego Godot 4.1 ogranicza każdy obraz 3D do 16384 pikseli na stronę, na każdej
  karcie graficznej.
- **Wyłącz MSAA i TAA, zanim przekroczysz 2x.** Działają też w becie, ale mnożą pamięć graficzną.
  Zmierzone na zintegrowanym układzie Intela: około 26 bajtów na piksel bez nich, plus około 102 dla MSAA
  8x i 53 dla TAA. W 15360×8640 daje to około 3,5 GB bez MSAA i około 17 GB z MSAA 8x. Inne karty się
  różnią. Gdy pamięć graficzna się skończy, gra się zawiesza i trzeba ją zamknąć w Menedżerze zadań.
- **Ochrona przed awarią:** jeśli gra nie zamknie się prawidłowo, gdy beta jest włączona, następne
  uruchomienie wraca do limitu renderowania 2x i pokazuje krótki komunikat.

## <a name="languages"></a>Języki

Mod automatycznie podąża za **ustawieniem języka samej gry**, także gdy zmienisz je w menu opcji gry w
trakcie działania. Nie trzeba niczego ustawiać.

Mówi wszystkimi 16 językami obsługiwanymi przez grę: angielskim, estońskim, rosyjskim, hiszpańskim
(Ameryka Łacińska), hiszpańskim (Hiszpania), francuskim, włoskim, japońskim, koreańskim, polskim,
portugalskim, niemieckim, tureckim, ukraińskim, chińskim uproszczonym i chińskim tradycyjnym. Tam, gdzie
to możliwe, tłumaczenia używają określeń samej gry (na przykład słów na ostre i ślepe naboje, krupiera i
„Double or Nothing”).

**Instalator** mówi tymi samymi 16 językami. Otwiera się w języku, w którym grasz. Jeśli jeszcze nie
uruchomiłeś gry, używa języka Windows albo angielskiego, jeśli nie jest to jeden z 16. Przycisk języka w
prawym górnym rogu go zmienia. `install.bat` i `uninstall.bat` są po angielsku.

Tłumaczenia zostały napisane dla tego moda i nie są oficjalne. Jeśli coś w twoim języku brzmi źle, śmiało
załóż issue albo pull request.

**Dokumentacja też jest we wszystkich 16 językach:** to README, [CONTRIBUTING.md](CONTRIBUTING.md),
[SECURITY.md](SECURITY.md), [ACCESSIBILITY.md](ACCESSIBILITY.md), [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)
i [wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-pl). Pasek języków na górze każdej
strony go zmienia. Tłumaczenia powstały z pomocą AI i podążają za tekstem angielskim, który pozostaje
wersją główną: jeśli kiedyś się różnią, rozstrzyga tekst angielski. Poprawki są bardzo mile widziane,
zobacz [CONTRIBUTING.md](CONTRIBUTING.md#translations). Issues, dyskusje i pull requesty można pisać we
własnym języku.

## <a name="installation"></a>Instalacja

> [!IMPORTANT]
> Zawsze używaj [najnowszego wydania](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest).
> Wszystkie starsze wersje zostają na GitHubie, żeby historia była kompletna, ale ich instalatory mają
> znane problemy z bezpieczeństwem: zobacz [Znane problemy w starszych wersjach](SECURITY.md#known-problems-in-older-versions).

### <a name="option-1-the-setup-easiest"></a>Opcja 1: instalator (najprościej)

1. Pobierz **`buckshot-roulette-modmenu-vX.Y.Z-setup.exe`** z
   [najnowszego wydania](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest) i uruchom
   go.
2. Instalator sam znajduje grę, także w innych bibliotekach Steam. Jeśli mu się nie uda, kliknij
   **Zmień...** i wybierz `Buckshot Roulette.exe` w folderze gry (w Steam: prawy przycisk na grze, potem
   *Zarządzaj > Przeglądaj pliki lokalne*).
3. Kliknij **Zainstaluj**, potem **Uruchom grę** i naciśnij **F1**. Instalator możesz od razu zamknąć.

Instalator otwiera się w języku twojej gry; przycisk z globusem w prawym górnym rogu go zmienia.

<p>
  <img src="../../docs/setup.png" width="49%" alt="Instalator znalazł grę i jest gotowy do instalacji">
  <img src="../../docs/setup-done.png" width="49%" alt="Instalator skończył: uruchom grę i naciśnij F1">
</p>

Aby **zaktualizować**, pobierz najnowszy instalator i kliknij **Aktualizuj do X.Y.Z**. Twoje ustawienia
zostają. To samo okno oferuje też **Napraw** i **Usuń moda**. Nie potrzebuje niczego więcej: Windows 10 i
11 mają już wbudowany .NET Framework 4, którego używa.

> [!NOTE]
> Instalator nie jest podpisany (certyfikat do podpisywania kodu co roku kosztuje), więc Windows może
> pokazać **„System Windows ochronił ten komputer”**. Kliknij **Więcej informacji**, potem **Uruchom mimo
> to**. Twoja przeglądarka też może zapytać, czy zachować plik. Informacje o wydaniu podają sumę SHA256
> pliku, więc możesz ją sprawdzić poleceniem `Get-FileHash .\buckshot-roulette-modmenu-vX.Y.Z-setup.exe`,
> a jego kod źródłowy jest w [`setup/`](../../setup/Setup.cs). Jeśli wolisz nie uruchamiać pliku exe, użyj opcji
> 2.

### <a name="option-2-the-zip-with-installbat"></a>Opcja 2: archiwum zip z install.bat

1. Pobierz **`buckshot-roulette-modmenu-vX.Y.Z.zip`** z
   [najnowszego wydania](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest) i
   rozpakuj je.
2. Kliknij dwukrotnie **`install.bat`**. Instalator automatycznie znajduje instalację Steam, także w
   innych bibliotekach Steam.
3. Uruchom grę. W lewym dolnym rogu menu głównego po wersji gry widać teraz
   `- VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)` (z wersją moda, którą zainstalowałeś). Naciśnij **F1**.

Jeśli gra jest gdzie indziej, podaj ręcznie folder, który zawiera `Buckshot Roulette.exe`:

```powershell
.\install.ps1 -GamePath "D:\SteamLibrary\steamapps\common\Buckshot Roulette\Buckshot Roulette_windows"
```

Jeśli instalator napisze „No write access”, kliknij prawym przyciskiem `install.bat` i wybierz **Uruchom
jako administrator** (Steam często jest zainstalowany w `C:\Program Files (x86)`). Instalator sam oferuje
do tego przycisk **Uruchom jako administrator**.

Dla bezpieczeństwa oba instalatory odmawiają pracy, jeśli folder gry, folder `mods` albo któryś z
zapisywanych plików jest łączem (dowiązaniem symbolicznym, punktem połączenia albo dowiązaniem twardym), a
podczas pracy trzymają foldery otwarte, więc nigdy nie da się ich podstępem zmusić do zapisu gdzie
indziej. Szczegóły są w [SECURITY.md](SECURITY.md).

<details>
<summary>Instalacja ręczna</summary>

1. W folderze gry (tam, gdzie jest `Buckshot Roulette.exe`) utwórz folder `mods` i skopiuj do niego
   `mods/buckshot_modmenu.gd`.
2. Obok pliku exe utwórz plik `override.cfg` (UTF-8 bez BOM). Ścieżka musi być **bezwzględna** i używać
   ukośników `/`:

   ```ini
   [autoload]

   BuckshotModMenu="C:/Program Files (x86)/Steam/steamapps/common/Buckshot Roulette/Buckshot Roulette_windows/mods/buckshot_modmenu.gd"
   ```

Jeśli `override.cfg` już istnieje, dodaj do niego wpis `[autoload]`.
</details>

## <a name="usage"></a>Użycie

- W menu głównym gry `- VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)` obok wersji gry pokazuje, że mod działa i
  jaką masz wersję. Jeśli tego brakuje, gra nie załadowała moda (zobacz stronę
  [Rozwiązywanie problemów](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Troubleshooting-pl)).
  Po przeniesieniu gry do innego folderu lub na inny dysk uruchom ponownie instalator: gra znajduje moda po
  pełnej ścieżce zapisanej podczas instalacji.
- **F1** otwiera i zamyka menu. Za pierwszym razem w sesji gry odtwarza się intro: jedno kliknięcie
  pokazuje cały tekst, następne otwiera menu.
- **Esc** cofa: ze strony na stronę główną, a na stronie głównej zamyka menu. Backspace oraz przyciski Start i
  B na kontrolerze robią to samo, jak w menu samej gry. Gdy menu jest otwarte, przytrzymanie Esc nie wyrzuci
  cię przypadkiem z gry.
- **F2** używa w twojej turze własnego przedmiotu *nabój na koniec*, jeśli jest włączony (strona modów, karta
  WŁASNE PRZEDMIOTY). W przeciwnym razie F2 zostaje dla gry.
- Kliknij opcję, aby ją włączyć lub wyłączyć. **Oszustwa**, **Mody** i **Grafika** otwierają własną
  stronę.
- Na tych stronach karty przełączają między grupami ustawień. Kliknięcie przestawia ustawienie na
  następną wartość, a prawy przycisk na poprzednią. **[ RESETUJ ]** przywraca całą stronę do oryginału, a
  **[ WSTECZ ]** wraca do strony głównej.
- Aby włączyć pierwsze oszustwo lub pierwszy mod w trakcie czystej rozgrywki, musisz kliknąć drugi raz w
  ciągu 4 sekund, żeby przez przypadek nie stracić rankingu i osiągnięć.
- Dopóki menu jest otwarte, gra nie dostaje żadnych poleceń.
- Ustawienia są zapisywane w `%APPDATA%\Godot\app_userdata\Buckshot Roulette\buckshot_modmenu.cfg`.
  Ustawienia ze starszych wersji są przejmowane: *tryb oszustwa* staje się oszustwem *kolejność nabojów*,
  *tryb pojedynku* modem *krupier wie wszystko*.

### <a name="debug-log"></a>Dziennik debugowania

Włącz w menu **Dziennik debugowania**, gdy chcesz wyśledzić problem. Mod zapisuje wtedy do
`mods\buckshot_modmenu.log` w folderze gry, z godziną w każdej linii i natychmiastowym zapisem, więc nic
nie ginie, jeśli gra się wysypie albo zawiesi:

- początek i koniec każdej sesji gry (początek bez końca oznacza, że gra się wysypała albo zawiesiła),
  twój system (wersja Windows, procesor, karta graficzna oraz wersja sterownika, jeśli dziennik jest
  włączony przy starcie gry) i wszystkie ustawienia moda,
- wszystko, co robi mod (opcje, oszustwa i mody, zmiany grafiki, ochrona rankingu i osiągnięć),
- to, co i tak widzą wszyscy przy stole: każde nowe ładowanie z jego liczbami i każdy wystrzelony lub
  wyrzucony nabój. Ukryta kolejność pojawia się tylko wtedy, gdy włączona jest *kolejność nabojów* albo
  *krupier wie wszystko*, kiedy rozgrywka i tak już się nie liczy,
- FPS, rozdzielczość 3D i pamięć graficzną co 10 sekund, a także przycięcia,
- linie błędów z dziennika samej gry z twojej ostatniej sesji gry. Inne uruchomienia pliku exe gry w
  międzyczasie (na przykład testy moda albo narzędzia) są pomijane, więc ich błędy nigdy nie wyglądają
  jak twoje.

Dziennik trzyma do 128 MB: gdy `buckshot_modmenu.log` osiągnie 64 MB, staje się
`buckshot_modmenu.old.log` (zastępując stary) i zaczyna się nowy plik. Identyfikatory Steam i twoja nazwa
użytkownika Windows są maskowane: nazwa staje się `<user>` wszędzie tam, gdzie jest nazwą folderu w
ścieżce, także poza `C:\Users` (na przykład w bibliotece Steam jak `D:\<name>\SteamLibrary`). Jeśli folder
gry nie jest zapisywalny, dziennik trafia obok ustawień.

## <a name="fairness-and-leaderboard"></a>Uczciwość i ranking

- Gra wysyła wynik tylko w trybie **„Double or Nothing”**, na końcu rozgrywki.
- **Podpowiedź** pokazuje tylko to, co mógłbyś zapamiętać sam: liczby, które gra ogłasza przy ładowaniu
  strzelby, minus naboje wystrzelone lub wyrzucone na twoich oczach. Dlatego ranking zostaje z nią
  otwarty. Jeśli **inwerter** odwróci nabój w komorze, podpowiedź tego nie zdradza. Pokazuje „W KOMORZE:
  ODWRÓCONY, NIEZNANY” i liczby sprzed tego.
- Koloruje też naboje, które **ty** widziałeś przez jednorazowy telefon lub lupę, i śledzi je, gdy naboje
  są wystrzeliwane, wyrzucane lub odwracane. To ta sama informacja, którą pokazała ci gra. Naboje, które
  ogląda krupier, zostają szare. Po następnym ładowaniu wszystko znów jest nieznane.
- Gdy tylko **oszustwo lub mod** było aktywne w trakcie rozgrywki, nawet przez chwilę, albo użyto
  przycisku oszustwa, ta rozgrywka zostaje oznaczona. Mod blokuje wtedy wysłanie wyniku dokładnie dla tej
  rozgrywki i nie pozwala odblokować **osiągnięć Steam** gry do końca rozgrywki. Ponowne wyłączenie nie
  usuwa oznaczenia. Nowa rozgrywka zaczyna się czysta. Menu i wskaźnik nabojów zawsze pokazują, czy
  bieżąca rozgrywka jeszcze się liczy.
- *Krupier wie wszystko* czyni grę trudniejszą, a nie łatwiejszą, ale zmienia zasady, więc liczy się jako
  mod jak wszystkie inne.
- Jeśli wysyłania lub osiągnięć nie da się bezpiecznie zablokować (na przykład po aktualizacji gry),
  oszustwa i mody nie działają w tej rozgrywce; menu pokazuje wtedy „OSZUSTWA NIEAKTYWNE (BRAK OCHRONY
  RANKINGU)”. Dzięki temu mod nigdy nie wysyła sfałszowanego wyniku i nigdy nie odblokowuje osiągnięcia w
  rozgrywce z oszustwami lub modami.
- W **trybie wieloosobowym** menu i wszystkie funkcje rozgrywki są wyłączone. Aktywne zostają tylko
  wybrane przez ciebie ustawienia grafiki, bo zmieniają tylko to, jak gra jest rysowana na twoim ekranie.

Czy podpowiedź uznaje się za uczciwą w rankingu, ostatecznie decydują twórca i społeczność. Mod pokazuje
tylko informacje, które gra sama ogłasza.

## <a name="uninstall"></a>Odinstalowanie

Uruchom instalator i kliknij **Usuń moda** albo kliknij dwukrotnie **`uninstall.bat`** z archiwum zip. Oba
usuwają `override.cfg` (tylko jeśli zapisał go ten mod), przywracają `override.cfg` zapisany podczas
instalacji i usuwają plik moda, ustawienia oraz dziennik debugowania. Ręcznie: usuń `override.cfg` i
`mods\buckshot_modmenu.gd` w folderze gry.

## <a name="how-it-works"></a>Jak to działa

Buckshot Roulette działa na silniku Godot 4. Przy starcie Godot czyta `override.cfg` obok pliku exe, a
przez jego sekcję `[autoload]` gra ładuje też skrypt moda. To oznacza:

- **Żaden plik gry nie jest zmieniany:** bez łatania pliku exe, bez rozpakowywania archiwum gry, bez
  bibliotek DLL, bez grzebania w pamięci.
- W trakcie działania mod odczytuje stan bieżącej rundy, dokładnie tak, jak robią to skrypty samej gry.
- Oszustwa i mody działają przez zmienne samej gry (życia, obrażenia, liczby przedmiotów, które sprawdza
  jej losowanie, ustawienia jej rund), w momentach, gdy gra sama je czyta. To, co zmienia w ustawieniach
  rund gry, zostaje przywrócone, gdy ustawisz opcję z powrotem na *Oryginał* albo zmieni się scena.
- Przedmiot z walizki jest dodawany do list przedmiotów gry w trakcie jej działania: kopia inwertera, która
  wygląda jak nabój do strzelby z samej gry. Gra losuje go jak własne przedmioty, a mod robi swoje, gdy go
  podniesiesz. Po wyłączeniu jest znów usuwany z list.
- Aby osiągnięcia pozostały zablokowane, mod daje menedżerowi osiągnięć gry zastępstwo z tymi samymi
  dwiema funkcjami, które niczego nie odblokowuje, tylko dla tej rozgrywki. Wysyłanie wyniku jest
  blokowane w ten sam sposób.
- W menu głównym dopisuje swoją linię do tekstu etykiety wersji gry. Nic innego się tam nie zmienia:
  wersja, którą gra porównuje, gdy dołączasz do poczekalni w trybie wieloosobowym, to osobna wartość, a
  sceny trybu wieloosobowego nie są ruszane.
- Strona grafiki używa własnych ustawień renderowania Godota (skala renderowania, wygładzanie krawędzi,
  filtry tekstur, rozmiar i filtr mapy cieni, ekspozycja i poświata sceny, usuwanie pasm, VSync, limit
  klatek) i pokazuje lub ukrywa filtr redukcji kolorów samej gry. Wyostrzanie to mały shader ekranowy
  moda, nałożony tylko na obraz 3D. Dla bety limitu renderowania dodaje własny ukryty viewport, który
  pokazuje tę samą scenę 3D. Nie rusza pliku ustawień gry, a [ RESETUJ ] przywraca pierwotne wartości.
- Do swojego wskaźnika używa pikselowej czcionki dostarczonej z zainstalowaną grą. Czcionka nie jest tu
  dołączona.
- Instalator (`setup/Setup.cs`, mały program Windows Forms, z tekstami w `setup/Strings.cs`) zawiera plik
  moda i zapisuje dokładnie te same dwie rzeczy co `install.ps1`: plik moda w `mods\` i `override.cfg`.
  Znajduje grę przez własną listę bibliotek Steam i nie zmienia nic więcej na twoim PC. Aby otworzyć się
  w twoim języku, czyta tylko ustawienie języka w pliku opcji samej gry. Żaden z instalatorów niczego nie
  pobiera.

## <a name="compatibility"></a>Zgodność

- Testowane z **Buckshot Roulette V2.2.0 (Steam)** na Windows.
- Menu i funkcje rozgrywki: tylko tryb dla jednego gracza. Ustawienia grafiki działają też w trybie
  wieloosobowym.
- Aktualizacje gry mogą zepsuć moda. Jeśli tak się stanie, po prostu go usuń (instalator albo
  `uninstall.bat`) albo poczekaj na aktualizację.

## <a name="help-and-community"></a>Pomoc i społeczność

- **Pytania i pomoc:** zapytaj w [Discussions → Q&A](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions/categories/q-a).
- **Porady i pomysły:** podziel się nimi w [Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions).
- **FAQ i rozwiązywanie problemów:** zobacz [wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-pl).
- **Błędy i poprawki tłumaczeń:** załóż [issue](https://github.com/Rheinwolf/buckshot-roulette-modmenu/issues/new/choose).
- **Współtworzenie:** zobacz [CONTRIBUTING.md](CONTRIBUTING.md). Przestrzegaj [Kodeksu postępowania](CODE_OF_CONDUCT.md).
- **Problemy z bezpieczeństwem:** zgłaszaj je prywatnie, zobacz [SECURITY.md](SECURITY.md).
- **Dostępność:** zobacz [ACCESSIBILITY.md](ACCESSIBILITY.md).

## <a name="credits"></a>Podziękowania

- **Mod:** stworzony przez [Rheinwolf](https://github.com/Rheinwolf).
- **Pomysł na własny przedmiot *nabój na koniec*:**
  [u/StinkySlinky1218](https://www.reddit.com/user/StinkySlinky1218/) z Reddita, z propozycją własnych
  przedmiotów, na przykład takiego, który przesyła obecny nabój na koniec. Dziękuję!
- **Zrzuty ekranu:** obrazy w `docs/` pokazują zawartość samej gry, wyrenderowaną jej własnym silnikiem z
  ustawieniami moda.
- **Buckshot Roulette:** gra **Mike'a Klubniki**, wydana przez **CRITICAL REFLEX**. Mod działa w grze i
  używa jej pikselowej czcionki, ale w tym repozytorium nie ma żadnej zawartości gry.

## <a name="license"></a>Licencja

Kod tego moda jest objęty [licencją MIT](../../LICENSE). Buckshot Roulette i cała zawartość gry, także ta
widoczna na zrzutach ekranu, należą do ich właścicieli.

## <a name="project-statistics"></a>Statystyki projektu

Rozmiar moda pokazuje tabela w [angielskim README](../../README.md#project-statistics), aktualizowana
automatycznie przy każdej zmianie.
