<!-- translation: CONTRIBUTING.md e9b9f39391a80402 -->
# <a name="contributing"></a>Współtworzenie

<!-- languages -->
[English](../../CONTRIBUTING.md) · [Eesti](../et/CONTRIBUTING.md) · [Русский](../ru/CONTRIBUTING.md) · [Español (Latinoamérica)](../es-419/CONTRIBUTING.md) · [Español (España)](../es/CONTRIBUTING.md) · [Français](../fr/CONTRIBUTING.md) · [Italiano](../it/CONTRIBUTING.md) · [日本語](../ja/CONTRIBUTING.md) · [한국어](../ko/CONTRIBUTING.md) · **Polski** · [Português](../pt/CONTRIBUTING.md) · [Deutsch](../de/CONTRIBUTING.md) · [Türkçe](../tr/CONTRIBUTING.md) · [Українська](../uk/CONTRIBUTING.md) · [简体中文](../zh-Hans/CONTRIBUTING.md) · [繁體中文](../zh-Hant/CONTRIBUTING.md)
<!-- /languages -->

> [!NOTE]
> Ta strona została przetłumaczona z angielskiego z pomocą AI. Wersją główną jest [wersja angielska](../../CONTRIBUTING.md); jeśli się różnią, obowiązuje angielska. Poprawki są bardzo mile widziane: [jak pomóc](../../CONTRIBUTING.md#translations).

Dziękujemy, że chcesz pomóc temu modowi! To mały projekt hobbystyczny, więc każde zgłoszenie błędu,
poprawka tłumaczenia i pomysł są mile widziane.

Przestrzegaj [Kodeksu postępowania](CODE_OF_CONDUCT.md) w issues, dyskusjach i pull requestach.

## <a name="questions-and-help"></a>Pytania i pomoc

Pytania, pomoc i porady trafiają do [Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions),
nie do issues. [Wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-pl) ma FAQ i stronę
rozwiązywania problemów.

## <a name="reporting-bugs"></a>Zgłaszanie błędów

Załóż issue formularzem **Bug report** i podaj:

- wersję moda (widoczną w prawym górnym rogu menu) i wersję gry,
- język, na który ustawiona jest gra,
- co zrobiłeś, co się stało i czego się spodziewałeś,
- linie `[ModMenu]` z dziennika gry, jeśli możesz.

Dziennik znajduje się w `%APPDATA%\Godot\app_userdata\Buckshot Roulette\logs\godot.log`. Jest zapisywany w
całości dopiero przy zamknięciu gry, więc najpierw zamknij grę.

> [!WARNING]
> Dziennik gry może zawierać twoją **nazwę i identyfikator Steam**. Wklejaj tylko linie `[ModMenu]` i
> linie błędów, a przed publikacją usuń wszystko, co osobiste.

Problemów z bezpieczeństwem (na przykład w instalatorze) **nie** zgłaszaj w publicznym issue. Zobacz
[SECURITY.md](SECURITY.md).

## <a name="translations"></a>Tłumaczenia

Mod podąża za ustawieniem języka gry i mówi wszystkimi 16 językami gry. Tłumaczenia nie zostały sprawdzone
przez native speakerów, więc poprawki są bardzo mile widziane.

- Mała poprawka: załóż issue formularzem **Translation fix**.
- Większe zmiany: otwórz pull request.

Wszystkie teksty są w tabeli `STRINGS` na końcu
[`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd). Każdy język używa kodu języka samej gry (`EN`,
`EE`, `RU`, `ES LATAM`, `ES`, `FR`, `IT`, `JA`, `KO`, `PL`, `PT`, `DE`, `TR`, `UA`, `ZHS`, `ZHT`). Gdy
zmieniasz tłumaczenie:

- Zachowaj każdy klucz. Angielski (`EN`) jest wzorcem.
- Zostaw znaczniki dokładnie tak, jak są (`%d` dla liczb, `%s` dla tekstu).
- Zachowaj złamania wiersza `\n` tam, gdzie ma je tekst angielski, żeby menu zachowało układ.
- Używaj słów samej gry tam, gdzie istnieją (ostre i ślepe naboje, krupier, „Double or Nothing”,
  inwerter). Ustaw grę na swój język i zobacz, jak nazywa te rzeczy.
- Zachowaj styl wielkich liter w napisach, które go mają, tak jak robi to gra.

Instalator ma własną, krótszą tabelę: [`setup/Strings.cs`](../../setup/Strings.cs), z tymi samymi kodami
języków. Obowiązują te same zasady, z `{0}` i `{1}` jako znacznikami. Nazwy menu Steam (*Zarządzaj*,
*Przeglądaj pliki lokalne*) muszą odpowiadać temu, co Steam pokazuje w danym języku. Po zmianie zbuduj
instalator (patrz niżej) i obejrzyj okno w swoim języku: uruchom go z `--lang <code>`, na przykład
`--lang PL`.

### <a name="the-documentation"></a>Dokumentacja

README, ten plik, [SECURITY.md](SECURITY.md), [ACCESSIBILITY.md](ACCESSIBILITY.md),
[CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) i wiki są przetłumaczone na te same 15 języków. Tłumaczenia
powstały z pomocą AI, a angielski pozostaje wersją główną. Tłumaczenia z repozytorium są w
[`translations/`](../../translations), jeden folder na język (`et`, `ru`, `es-419`, `es`, `fr`, `it`, `ja`,
`ko`, `pl`, `pt`, `de`, `tr`, `uk`, `zh-Hans`, `zh-Hant`), z tymi samymi nazwami plików co po angielsku.
Strony wiki danego języka kończą się jego kodem, na przykład `FAQ-pl`.

- Popraw tłumaczenie pull requestem, który zmienia tylko ten plik, albo, w przypadku wiki, formularzem
  **Translation fix**.
- Zostaw pierwszą linię (`<!-- translation: ... -->`), pasek języków i linki bez zmian.
- Pierwsza linia zawiera sumę kontrolną tekstu angielskiego, z którego powstało tłumaczenie. Gdy tekst
  angielski się zmienia, poniższe sprawdzenie nie przechodzi, dopóki tłumaczenia też nie zostaną
  zaktualizowane, więc nie mogą zostać w tyle. Jeśli zmieniasz angielski dokument, wspomnij o tym w pull
  requeście; nie musisz go tłumaczyć sam.
- Issues, dyskusje i pull requesty można pisać we własnym języku.

## <a name="code"></a>Kod

- Cały mod to jeden plik GDScript dla silnika Godot 4.1 gry:
  [`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd).
- Wcięcia rób tabulatorami, jak w reszcie pliku.
- Komentarze w kodzie, linie dziennika, opisy commitów i dokumentacja są po **angielsku**.
- Tylko tryb dla jednego gracza. Funkcje, które dają przewagę w trybie wieloosobowym albo wysyłają
  fałszywe wyniki, nie zostaną przyjęte. Wszystko, co pokazuje więcej niż podpowiedź albo zmienia zasady
  (oszustwa i mody), musi blokować ranking i osiągnięcia Steam dla tej rozgrywki.

### <a name="testing"></a>Testy

Wszystkie automatyczne sprawdzenia uruchamia jedno polecenie w folderze repozytorium:

```powershell
powershell -ExecutionPolicy Bypass -File .github\check.ps1
```

Trwa to około minuty i kończy się „All good” albo wymienia sprawdzenia, które nie przeszły:

- **Repozytorium:** tylko pliki moda dozwolonych typów (nigdy dane gry), żadnych identyfikatorów Steam,
  folderów użytkownika Windows ani prywatnych adresów e-mail w żadnym pliku, skrypty w czystym ASCII,
  właściwe końce linii.
- **Wersje:** `VERSION` w modzie zgadza się z README, formularzem błędu i SECURITY.md.
- **Skrypty PowerShell:** [PSScriptAnalyzer](https://github.com/PowerShell/PSScriptAnalyzer) nie znajduje
  ostrzeżeń ani błędów.
- **Skrypt moda:** kompiluje się w Godot 4.1.1, silniku gry, a jego teksty są kompletne we wszystkich 16
  językach, z tymi samymi znacznikami co angielski.
- **Instalator:** buduje się, a jego teksty są kompletne we wszystkich 16 językach.
- **Instalatory:** [`.github/tests/installer_test.ps1`](../../.github/tests/installer_test.ps1) instaluje,
  aktualizuje i usuwa moda za pomocą `install.ps1`, obu plików .bat i instalatora na fałszywych folderach
  gry w folderze tymczasowym, i próbuje ataków przez łącza z [SECURITY.md](SECURITY.md) na obu
  instalatorach.
- **README:** tabela statystyk zgadza się z `.github\project-stats.ps1 -Markdown`.
- **Tłumaczenia:** każdy język ma wszystkie pięć przetłumaczonych dokumentów, każdy zrobiony z aktualnego
  tekstu angielskiego (suma kontrolna w jego pierwszej linii), a paski języków łączą je wszystkie. Pogrubienie i kursywa muszą się wyświetlać na GitHubie we wszystkich dokumentach, także obok tekstu koreańskiego, japońskiego lub chińskiego.

Pierwsze uruchomienie pobiera Godot 4.1.1 i PSScriptAnalyzer 1.25.0 w tych stałych wersjach (ich sumy
kontrolne są sprawdzane) do `%LOCALAPPDATA%\buckshot-modmenu-check`. Twoja gra i ustawienia moda nie są
ruszane. `-Step build,installers` uruchamia tylko niektóre sprawdzenia (nazwy są w skrypcie).

GitHub uruchamia te same sprawdzenia przy każdym pushu i pull requeście
([`.github/workflows/check.yml`](../../.github/workflows/check.yml)); wynik pojawia się obok commita.

Potem uruchom `install.bat` i przetestuj zmianę w grze.

### <a name="the-setup"></a>Instalator

Graficzny instalator to [`setup/Setup.cs`](../../setup/Setup.cs) z tekstami w
[`setup/Strings.cs`](../../setup/Strings.cs), program Windows Forms w C# 5, który kompilator .NET Framework 4
każdego Windows 10 i 11 potrafi zbudować, więc nie trzeba żadnego SDK ani pobierania:

```powershell
powershell -ExecutionPolicy Bypass -File setup\build.ps1
```

To zapisuje `setup\bin\buckshot-roulette-modmenu-vX.Y.Z-setup.exe` (z plikiem moda w środku, wersja
wzięta z `VERSION` w modzie) i wyświetla jego sumę SHA256. `setup\bin` nie jest commitowany.

Operacje na plikach obu instalatorów to jeden kawałek kodu: blok C# (`$ModFilesCode`) w
[`install.ps1`](../../install.ps1), który `install.ps1` ładuje przez `Add-Type`, a `build.ps1` kompiluje do
instalatora. Zmieniaj instalację i usuwanie tylko tam, zostań przy C# 5 i ASCII i przestrzegaj jego zasad
(patrz [SECURITY.md](SECURITY.md)): foldery trzymane otwarte, pliki otwierane względem nich, łącza
odrzucane, nic nie jest zapisywane w istniejącym pliku. Instalator może też działać bez okna (`--install`
albo `--uninstall`, opcjonalnie z `--path "<game folder>"`), co przydaje się do testów na kopii folderu
gry. `--lang <code>` otwiera okno w jednym z 16 języków zamiast wykrytego (kod gry jak `DE` czy
`ES LATAM` albo nazwa Windows jak `pt-BR`).

## <a name="no-game-data"></a>Żadnych danych gry

> [!IMPORTANT]
> To repozytorium nigdy nie może zawierać danych gry: żadnych plików gry, wypakowanych skryptów ani scen,
> modeli, tekstur, dźwięków czy czcionek. Pull requesty, które dodają coś z tego, zostaną zamknięte.
> Miejsce tutaj ma tylko kod moda, instalator i dokumentacja.

## <a name="pull-requests"></a>Pull requesty

1. Zrób fork repozytorium i utwórz gałąź.
2. Wprowadź zmianę i przetestuj ją, jak opisano wyżej (`.github\check.ps1` i w grze).
3. Zaktualizuj wszystko, co opisuje zmianę: [README.md](README.md), pozostałe dokumenty w tym repozytorium
   i zrzuty ekranu w `docs/`. Tylko współpracownicy mogą edytować wiki, więc napisz w pull requeście,
   które strony wiki wymagają zmian.
4. Otwórz pull request i wypełnij listę kontrolną.

GitHub uruchamia potem sprawdzenia i swoje skanowanie kodu na pull requeście. Pull request trafia do
`main` jako dokładnie jeden commit, więc tabela statystyk jego gałęzi liczy go jako jeden commit, bez
względu na to, ile ich ma. Każdy scalony pull request staje się wydaniem z własnym numerem wersji. Zmiany
opiekuna idą tą samą drogą, przez pull request.

Współtworząc, zgadzasz się, że twój wkład jest objęty [licencją MIT](../../LICENSE).
