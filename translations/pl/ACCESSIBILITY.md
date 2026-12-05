<!-- translation: ACCESSIBILITY.md 56eb904186100bcd -->
# <a name="accessibility"></a>Dostępność

<!-- languages -->
[English](../../ACCESSIBILITY.md) · [Eesti](../et/ACCESSIBILITY.md) · [Русский](../ru/ACCESSIBILITY.md) · [Español (Latinoamérica)](../es-419/ACCESSIBILITY.md) · [Español (España)](../es/ACCESSIBILITY.md) · [Français](../fr/ACCESSIBILITY.md) · [Italiano](../it/ACCESSIBILITY.md) · [日本語](../ja/ACCESSIBILITY.md) · [한국어](../ko/ACCESSIBILITY.md) · **Polski** · [Português](../pt/ACCESSIBILITY.md) · [Deutsch](../de/ACCESSIBILITY.md) · [Türkçe](../tr/ACCESSIBILITY.md) · [Українська](../uk/ACCESSIBILITY.md) · [简体中文](../zh-Hans/ACCESSIBILITY.md) · [繁體中文](../zh-Hant/ACCESSIBILITY.md)
<!-- /languages -->

> [!NOTE]
> Ta strona została przetłumaczona z angielskiego z pomocą AI. Wersją główną jest [wersja angielska](../../ACCESSIBILITY.md); jeśli się różnią, obowiązuje angielska. Poprawki są bardzo mile widziane: [jak pomóc](../../CONTRIBUTING.md#translations).

Z tego moda powinno móc korzystać jak najwięcej graczy. Ta strona opisuje, co obsługuje dziś, jakie ma
znane ograniczenia i jak zgłosić barierę.

## <a name="what-the-mod-does"></a>Co robi mod

- **Tekst, nie tylko kolor:** podpowiedź pokazuje liczby jako tekst („OSTRE 3”, „ŚLEPE 2”), a stan
  rankingu jest wypisany słowami („RANKING: TAK / NIE”), nie tylko zaznaczony kolorem.
- **Kształt, nie tylko kolor:** w rzędzie nabojów nabój, którego nie widziałeś, to pusty szary kontur, a
  nabój, który znasz, to pełny blok z mosiężnym denkiem. Dzięki temu znane i nieznane naboje różnią się
  też kształtem.
- **Tryb dla daltonistów:** jeśli w samej grze włączona jest opcja dla daltonistów, naboje używają kolorów
  gry dla daltonistów (biały = ostry, ciemnoszary = ślepy).
- **Spokojny wskaźnik:** liczby i rząd nabojów zostają na ekranie przez całą rundę, także między dwoma
  ładowaniami („OSTRE 0 ŚLEPE 0”), zamiast się pojawiać i znikać.
- **Duży wskaźnik:** opcja „Duży wskaźnik” podwaja rozmiar wskaźnika nabojów.
- **Przesuwane wskaźniki:** na karcie EKRAN strony grafiki wskaźnik nabojów i wyświetlanie FPS można
  ustawić osobno w dowolnym rogu albo na środku u góry lub na dole, na przykład tam, gdzie łatwiej je
  zobaczyć albo gdzie niczego nie zasłaniają. Jeśli dzielą to samo miejsce, wyświetlanie FPS ustawia się
  nad wskaźnikiem nabojów, zamiast go zasłaniać.
- **Strona grafiki:** filtr retro gry (jej redukcję kolorów) można wyłączyć, by uzyskać gładkie przejścia
  kolorów, a każda rozdzielczość 3D inna niż *Oryginał* rysuje też teksty i menu w rozdzielczości okna,
  więc pikselowa czcionka ma ostrzejsze krawędzie. Każdą wartość da się osiągnąć samym lewym przyciskiem
  myszy, bo wartości zapętlają się w kółko. Prawy przycisk (poprzednia wartość) to tylko skrót.
- **Jasność i wyostrzanie:** na karcie EKRAN strony grafiki scenę 3D można rozjaśnić (do 200 %) albo
  przyciemnić (do 50 %), na przykład gdy ciemne pomieszczenia gry są słabo widoczne albo jasne sceny
  męczą wzrok. Wyostrzanie sprawia, że krawędzie i tekstury sceny 3D są wyraźniejsze. Żadne z nich nie
  zmienia menu ani tekstów.
- **Karty bez przewijania:** strony grafiki, oszustw i modów są podzielone na karty (na przykład JAKOŚĆ,
  SZCZEGÓŁY, EKRAN), więc każde ustawienie mieści się na ekranie bez przewijania. Karty zmienia się lewym
  kliknięciem, a gwiazdka (\*) przy nazwie karty pokazuje, że coś tam zmieniono, jako znak, a nie tylko
  kolor.
- **Gra dopasowana do ciebie:** jeśli gra jest za trudna, za szybka albo zbyt stresująca, oszustwa i mody
  mogą ją ułatwić: *kolejność nabojów* zdejmuje z ciebie liczenie i zapamiętywanie, *nieśmiertelność*,
  *uzupełnij życia* albo więcej żyć (strona modów) zdejmują presję. Kosztują tylko wpis do rankingu i
  osiągnięcia Steam w tej rozgrywce. Za to *krupier wie wszystko* czyni grę trudniejszą.
- **Mniej ciepła i hałasu wentylatorów:** limit FPS ogranicza liczbę klatek, co może sprawić, że PC będzie
  cichszy.
- **Bezpieczny powrót z bety grafiki:** beta limitu renderowania ostrzega na samej stronie, że najpierw
  warto wyłączyć MSAA i TAA. Jeśli gra mimo to nie zamknie się prawidłowo, gdy beta jest włączona,
  następne uruchomienie wraca do 2x silnika, więc gra i menu pozostają dostępne.
- **16 języków:** mod automatycznie podąża za ustawieniem języka gry.
- **Ustawienia są zapamiętywane** między sesjami gry, więc ustawiasz wszystko tylko raz.
- **Bez przypadkowych akcji:** dopóki menu jest otwarte, gra nie dostaje żadnych poleceń. Jedyną akcją z
  limitem czasu jest kliknięcie potwierdzające pierwsze oszustwo lub pierwszy mod w czystej rozgrywce
  (drugie kliknięcie w ciągu 4 sekund), które chroni przed włączeniem ich przez przypadek.

## <a name="the-setup"></a>Instalator

- **Klawiatura:** **Tab** przechodzi między przyciskami, **Enter** uruchamia główną akcję (Zainstaluj,
  Aktualizuj, Uruchom grę), a **Esc** zamyka okno albo anuluje pytanie o usunięcie. Wybrany przycisk ma
  widoczną ramkę.
- **Czytniki ekranu:** każdy przycisk przedstawia się jako przycisk ze swoją nazwą, karta folderu brzmi
  „Folder gry: ...”, a karta stanu podaje swój tytuł i tekst. Sprawdzono to przez interfejs dostępności
  Windows (MSAA), którego używają NVDA i Narrator, ale jeszcze nie w prawdziwej sesji z czytnikiem
  ekranu, więc uwagi są mile widziane.
- **Nie tylko kolor:** każdy stan ma obok kolorowego znaku tytuł słowami („Gra znaleziona. Gotowe do
  instalacji.”, „Brak prawa zapisu w folderze gry.”).
- **Skalowanie:** okno podąża za skalowaniem ekranu Windows i rysuje się w natywnej rozdzielczości ekranu,
  więc tekst pozostaje ostry.
- **16 języków:** instalator otwiera się w języku gry (albo w języku Windows, jeśli gra nie była jeszcze
  uruchomiona). Przycisk języka w prawym górnym rogu zmienia go myszą lub klawiaturą (dojdź do niego
  klawiszem Tab, potem Enter i strzałki). Długie teksty się zawijają, a okno rośnie, by je zmieścić, więc
  w żadnym języku nic nie jest ucinane.
- Jeśli instalator u ciebie nie działa, `install.bat` z archiwum zip robi to samo w oknie konsoli.

## <a name="supported-environment"></a>Obsługiwane środowisko

- Buckshot Roulette V2.2.0, wersja Steam, na Windows.
- Mysz i klawiatura.

## <a name="known-limitations"></a>Znane ograniczenia

- **Menu wymaga myszy.** F1 otwiera i zamyka menu, ale opcje zmienia się tylko kliknięciem myszy. Nie ma
  jeszcze nawigacji klawiaturą ani kontrolerem w menu.
- **Klawisza F1 nie można zmienić** na inny.
- **Mała pikselowa czcionka.** Mod używa pikselowej czcionki gry, zaprojektowanej dla jej rozdzielczości
  960×540. Samego menu nie da się powiększyć, tylko wskaźnik nabojów (opcją „Duży wskaźnik”). Wyższa
  rozdzielczość 3D na stronie grafiki czyni czcionkę ostrzejszą, ale nie większą.
- **Kolory w rzędzie nabojów.** Znane naboje (wszystkie z *kolejnością nabojów*, w przeciwnym razie te,
  które widziałeś przez jednorazowy telefon lub lupę) wyglądają jak czerwone (ostry) i niebieskie (ślepy)
  bloki, z żółtym znakiem pod nabojem w komorze. Rząd nie ma jeszcze tekstowej alternatywy; są nią liczby
  nad nim.
- **Brak obsługi czytników ekranu.** Sama gra nie udostępnia swojego interfejsu czytnikom ekranu, więc mod
  też nie może tego zrobić.

## <a name="report-a-barrier"></a>Zgłoś barierę

Jeśli coś w modzie jest dla ciebie trudne lub niemożliwe w użyciu, załóż issue formularzem
[**Accessibility barrier**](https://github.com/Rheinwolf/buckshot-roulette-modmenu/issues/new?template=accessibility.yml)
albo rozpocznij wątek w
[Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions). Opisz, co próbowałeś
zrobić, co ci przeszkodziło i, jeśli chcesz, co by ci pomogło. Możesz pisać po polsku.
