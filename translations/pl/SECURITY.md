<!-- translation: SECURITY.md f8e959e0310e7bd4 -->
# <a name="security-policy"></a>Polityka bezpieczeństwa

<!-- languages -->
[English](../../SECURITY.md) · [Eesti](../et/SECURITY.md) · [Русский](../ru/SECURITY.md) · [Español (Latinoamérica)](../es-419/SECURITY.md) · [Español (España)](../es/SECURITY.md) · [Français](../fr/SECURITY.md) · [Italiano](../it/SECURITY.md) · [日本語](../ja/SECURITY.md) · [한국어](../ko/SECURITY.md) · **Polski** · [Português](../pt/SECURITY.md) · [Deutsch](../de/SECURITY.md) · [Türkçe](../tr/SECURITY.md) · [Українська](../uk/SECURITY.md) · [简体中文](../zh-Hans/SECURITY.md) · [繁體中文](../zh-Hant/SECURITY.md)
<!-- /languages -->

> [!NOTE]
> Ta strona została przetłumaczona z angielskiego z pomocą AI. Wersją główną jest [wersja angielska](../../SECURITY.md); jeśli się różnią, obowiązuje angielska. Poprawki są bardzo mile widziane: [jak pomóc](../../CONTRIBUTING.md#translations).

## <a name="supported-versions"></a>Wspierane wersje

Poprawki dostaje tylko najnowsza wersja.

| Wersja | Wspierana |
|---|---|
| 1.8.x | tak |
| starsze | nie, zaktualizuj |

## <a name="known-problems-in-older-versions"></a>Znane problemy w starszych wersjach

Każda wersja, od pierwszej, zostaje na GitHubie ze swoim wydaniem, żeby historia była kompletna. Te
wersje mają znane problemy z bezpieczeństwem w instalatorach, a ich informacje o wydaniu mają na górze
ostrzeżenie. Zawsze używaj [najnowszego wydania](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest).

| Problem | Wersje | Naprawione w |
|---|---|---|
| Instalator nie sprawdza łączy: dowiązanie symboliczne, punkt połączenia lub dowiązanie twarde w folderze gry może sprawić, że zapisze lub usunie pliki gdzie indziej (CWE-59) | 0.9.9 do 1.6.1 | 1.6.2 (częściowo), 1.6.6 |
| Dziennik debugowania (domyślnie wyłączony) może pokazywać nazwę użytkownika Windows w ścieżkach poza `C:\Users` (CWE-532) | 1.5.0 do 1.6.1 | 1.6.2 |
| Instalatory sprawdzają łącza tylko po ścieżce: łącze podmienione między sprawdzeniem a zapisem, dowiązanie twarde lub łącze nad folderem gry nadal działają (CWE-59, CWE-61, CWE-367) | 1.6.2 do 1.6.5 | 1.6.6 |
| Instalator ładuje biblioteki DLL Windows z folderu, z którego został uruchomiony, więc podrzucona obok biblioteka DLL zostaje uruchomiona (CWE-427) | 1.6.2 do 1.6.5 | 1.6.6 |
| Ścieżki z rejestru i z plików Steam są używane bez sprawdzenia, więc zmanipulowana wartość mogłaby na przykład sprawić, że Windows sięgnie do udziału sieciowego (CWE-22) | 0.9.9 do 1.6.7 | 1.6.8 |

Zgłosiło je skanowanie kodu GitHuba (alerty od #2 do #10, #13, #14 i #17). Sam mod w grze nigdy nie był
dotknięty.

## <a name="what-counts-as-a-security-problem"></a>Co jest problemem bezpieczeństwa

Mod to plik GDScript, który gra ładuje przy starcie. Działa z tymi samymi uprawnieniami co sama gra.
Instalatory zapisują `override.cfg` i plik moda w folderze gry: `install.ps1` (z archiwum zip) oraz plik
exe instalatora (`setup/Setup.cs`), który zawiera plik moda. Oba wykonują ten sam kod dla plików: blok C#
w `install.ps1`, który kompilacja instalatora wbudowuje. Żaden z nich niczego nie pobiera.

Plik exe instalatora nie jest podpisany. Każde wydanie podaje sumę kontrolną SHA256 pliku exe i archiwum
zip, więc możesz sprawdzić, czy twój plik to ten zbudowany z tego repozytorium.

Instalatory często działają jako administrator, a biblioteki Steam często są zapisywalne dla każdego
użytkownika komputera. Dlatego nikt, kto może pisać w folderze gry, nie może mieć możliwości przekierowania
instalatorów do innych plików:

- Folder gry, `mods` i folder ustawień są otwierane raz i trzymane otwarte, dopóki instalator pracuje,
  więc w międzyczasie nie można ich przemianować ani zastąpić łączem. Każdy plik jest otwierany względem
  nich, więc żadna ścieżka nie jest rozwiązywana dwa razy.
- Łącza są odrzucane: dowiązania symboliczne, punkty połączenia i dowiązania twarde, sprawdzane na samym
  otwartym pliku.
- Nic nie jest zapisywane w istniejącym pliku. Nowa treść trafia do nowego pliku, który potem przejmuje
  nazwę, więc nawet plik podmieniony w ostatniej chwili zostaje zastąpiony, a nie zapisany „przez” niego.
- `override.cfg` dostaje prawdziwą ścieżkę folderu gry, bez łączy.
- Jeśli folder na drodze do ustawień moda jest łączem, deinstalator zostawia ustawienia w spokoju.
- Ścieżki spoza instalatorów (folder Steam w rejestrze, lista bibliotek Steam, nazwa folderu gry w
  manifeście Steam, `--path`) są używane tylko wtedy, gdy są zwykłymi ścieżkami bezwzględnymi: bez części
  `..`, bez ścieżek urządzeń jak `\\?\`, a foldery Steam tylko na dysku lokalnym. Dzięki temu uszkodzona
  lub zmanipulowana wartość nie może skierować instalatorów gdzie indziej ani sprawić, że Windows sięgnie
  do udziału sieciowego.
- Instalator ładuje biblioteki DLL Windows tylko z `System32`, nigdy z folderu, do którego został
  pobrany.

Dziennik debugowania maskuje identyfikatory Steam i nazwę użytkownika Windows wszędzie tam, gdzie pojawia
się ona jako nazwa folderu w ścieżce.

Te zabezpieczenia pojawiły się w 1.6.2 i 1.6.6, a sprawdzanie ścieżek w 1.6.8, za każdym razem po tym,
jak skanowanie kodu GitHuba wskazało słabe miejsca.
Każdy atak opisany przez skanowanie jest odtworzony w teście
([`.github/tests/installer_test.ps1`](../../.github/tests/installer_test.ps1)), który przy każdym pushu działa
przeciwko obu instalatorom.

Zgłaszaj na przykład:

- instalator (`install.ps1` albo plik exe instalatora), który zapisuje, usuwa lub nadpisuje pliki poza
  folderem gry albo plikiem ustawień moda,
- mod lub instalator, który uruchamia kod albo ładuje pliki z miejsc, z których nie powinien,
- wszystko, co mogłoby ujawnić dane osobowe, takie jak twoja nazwa Steam albo identyfikator Steam.

Nie są problemami bezpieczeństwa (do nich użyj zwykłego issue albo Discussions):

- błędy, awarie lub złe liczby w modzie,
- sposoby oszukiwania w samej grze. Mod działa tylko w trybie dla jednego gracza i blokuje ranking oraz
  osiągnięcia Steam dla rozgrywki, w której było aktywne oszustwo lub mod.

## <a name="how-to-report"></a>Jak zgłosić

**Nie zakładaj publicznego issue** w sprawie problemów z bezpieczeństwem.

Zamiast tego zgłoś to prywatnie przez GitHuba:
[**Report a vulnerability**](https://github.com/Rheinwolf/buckshot-roulette-modmenu/security/advisories/new)
(karta Security, potem „Report a vulnerability”).

Napisz, co znalazłeś, jak to odtworzyć i jakiej wersji używałeś. To projekt hobbystyczny, więc nie ma
stałego czasu odpowiedzi, ale zgłoszenia zostaną przejrzane jak najszybciej. Możesz pisać po polsku.
