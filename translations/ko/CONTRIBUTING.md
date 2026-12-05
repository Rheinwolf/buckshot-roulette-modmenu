<!-- translation: CONTRIBUTING.md e9b9f39391a80402 -->
# <a name="contributing"></a>기여하기

<!-- languages -->
[English](../../CONTRIBUTING.md) · [Eesti](../et/CONTRIBUTING.md) · [Русский](../ru/CONTRIBUTING.md) · [Español (Latinoamérica)](../es-419/CONTRIBUTING.md) · [Español (España)](../es/CONTRIBUTING.md) · [Français](../fr/CONTRIBUTING.md) · [Italiano](../it/CONTRIBUTING.md) · [日本語](../ja/CONTRIBUTING.md) · **한국어** · [Polski](../pl/CONTRIBUTING.md) · [Português](../pt/CONTRIBUTING.md) · [Deutsch](../de/CONTRIBUTING.md) · [Türkçe](../tr/CONTRIBUTING.md) · [Українська](../uk/CONTRIBUTING.md) · [简体中文](../zh-Hans/CONTRIBUTING.md) · [繁體中文](../zh-Hant/CONTRIBUTING.md)
<!-- /languages -->

> [!NOTE]
> 이 페이지는 AI의 도움을 받아 영어에서 번역되었습니다. 기준은 [영어 원문](../../CONTRIBUTING.md)이며, 내용이 다르면 영어 원문이 우선합니다. 수정 제안은 언제나 환영합니다: [도움을 주는 방법](../../CONTRIBUTING.md#translations).

이 모드를 돕고 싶어 해 주셔서 고맙습니다! 작은 취미 프로젝트라서 버그 신고, 번역 수정, 아이디어 모두 환영합니다.

이슈, 토론, 풀 리퀘스트에서는 [행동 강령](CODE_OF_CONDUCT.md)을 지켜 주세요.

## <a name="questions-and-help"></a>질문과 도움

질문, 도움, 팁은 이슈가 아니라 [Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions)에 올려 주세요. [위키](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-ko)에는 FAQ와 문제 해결 페이지가 있습니다.

## <a name="reporting-bugs"></a>버그 신고

**Bug report** 양식으로 이슈를 열고 다음을 적어 주세요:

- 모드 버전(메뉴 오른쪽 위에 표시됨)과 게임 버전,
- 게임이 설정된 언어,
- 무엇을 했고, 무슨 일이 일어났고, 무엇을 기대했는지,
- 가능하다면 게임 로그의 `[ModMenu]` 줄.

로그는 `%APPDATA%\Godot\app_userdata\Buckshot Roulette\logs\godot.log`에 있습니다. 게임을 닫을 때에야 전부 기록되므로 먼저 게임을 종료하세요.

> [!WARNING]
> 게임 로그에는 **Steam 이름과 Steam ID**가 들어 있을 수 있습니다. `[ModMenu]` 줄과 오류 줄만 붙여 넣고, 올리기 전에 개인적인 내용은 모두 지우세요.

보안 문제(예: 설치 프로그램의 문제)는 공개 이슈로 신고하면 **안 됩니다**. [SECURITY.md](SECURITY.md)를 참고하세요.

## <a name="translations"></a>번역

모드는 게임의 언어 설정을 따르며 게임의 16개 언어를 모두 지원합니다. 번역은 원어민의 검토를 받지 않았으므로 수정을 크게 환영합니다.

- 작은 수정: **Translation fix** 양식으로 이슈를 여세요.
- 큰 변경: 풀 리퀘스트를 여세요.

모든 문구는 [`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd) 끝의 `STRINGS` 표에 있습니다. 각 언어는 게임 자체의 언어 코드를 사용합니다(`EN`, `EE`, `RU`, `ES LATAM`, `ES`, `FR`, `IT`, `JA`, `KO`, `PL`, `PT`, `DE`, `TR`, `UA`, `ZHS`, `ZHT`). 번역을 바꿀 때는:

- 모든 키를 남겨 두세요. 영어(`EN`)가 기준입니다.
- 자리 표시자는 그대로 두세요(숫자는 `%d`, 글자는 `%s`).
- 메뉴 배치가 유지되도록, 영어 문장에 `\n` 줄바꿈이 있는 곳에는 줄바꿈을 남겨 두세요.
- 게임 자체의 단어가 있으면 그것을 쓰세요(실탄과 공포탄, 딜러, "Double or Nothing", 인버터). 게임을 내 언어로 설정하고 그것들을 어떻게 부르는지 확인하세요.
- 게임처럼, 대문자로 쓰인 글자는 대문자 스타일을 유지하세요.

설치 프로그램에는 같은 언어 코드를 쓰는 별도의 짧은 표가 있습니다: [`setup/Strings.cs`](../../setup/Strings.cs). 같은 규칙이 적용되며 자리 표시자는 `{0}`과 `{1}`입니다. Steam 메뉴 이름(*관리*, *로컬 파일 보기*)은 그 언어에서 Steam이 보여 주는 것과 같아야 합니다. 바꾼 뒤에는 설치 프로그램을 빌드하고(아래 참고) 내 언어로 창을 확인하세요: `--lang <code>`를 붙여 실행합니다. 예: `--lang PL`.

### <a name="the-documentation"></a>문서

README, 이 파일, [SECURITY.md](SECURITY.md), [ACCESSIBILITY.md](ACCESSIBILITY.md), [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md), 위키는 같은 15개 언어로 번역되어 있습니다. 번역은 AI의 도움을 받아 만들었고, 영어가 계속 기본판입니다. 저장소의 번역은 [`translations/`](../../translations)에 있으며, 언어마다 폴더가 하나씩 있고(`et`, `ru`, `es-419`, `es`, `fr`, `it`, `ja`, `ko`, `pl`, `pt`, `de`, `tr`, `uk`, `zh-Hans`, `zh-Hant`) 파일 이름은 영어와 같습니다. 각 언어의 위키 페이지는 이름 끝에 그 언어 코드가 붙습니다. 예: `FAQ-ko`.

- 번역은 그 파일만 바꾸는 풀 리퀘스트로 고치거나, 위키라면 **Translation fix** 양식을 사용하세요.
- 첫 줄(`<!-- translation: ... -->`), 언어 표시줄, 링크는 그대로 두세요.
- 첫 줄에는 번역의 바탕이 된 영어 문장의 체크섬이 들어 있습니다. 영어 문장이 바뀌면 번역도 업데이트될 때까지 아래 검사가 실패하므로, 번역이 뒤처질 수 없습니다. 영어 문서를 바꿨다면 풀 리퀘스트에 그 사실을 적어 주세요. 직접 번역할 필요는 없습니다.
- 이슈, 토론, 풀 리퀘스트는 내 언어로 써도 됩니다.

## <a name="code"></a>코드

- 모드 전체는 게임의 Godot 4.1 엔진용 GDScript 파일 하나입니다: [`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd).
- 파일의 나머지 부분처럼 탭으로 들여쓰세요.
- 코드 주석, 로그 줄, 커밋 메시지, 문서는 **영어**로 씁니다.
- 싱글플레이 전용입니다. 멀티플레이에서 이점을 주거나 가짜 점수를 보내는 기능은 받지 않습니다. 기억 보조보다 더 많은 것을 보여 주거나 규칙을 바꾸는 모든 것(치트와 모드)은 그 판의 리더보드와 Steam 도전 과제를 막아야 합니다.

### <a name="testing"></a>테스트

모든 자동 검사는 저장소 폴더에서 명령 하나로 실행됩니다:

```powershell
powershell -ExecutionPolicy Bypass -File .github\check.ps1
```

약 1분이 걸리며 "All good"로 끝나거나 실패한 검사의 이름을 알려 줍니다:

- **저장소:** 허용된 종류의 모드 파일만(게임 데이터는 절대 없음), 어떤 파일에도 Steam ID, Windows 사용자 폴더, 개인 이메일 주소가 없음, 스크립트는 순수 ASCII, 올바른 줄 끝.
- **버전:** 모드의 `VERSION`이 README, 버그 양식, SECURITY.md와 일치함.
- **PowerShell 스크립트:** [PSScriptAnalyzer](https://github.com/PowerShell/PSScriptAnalyzer)가 경고나 오류를 찾지 못함.
- **모드 스크립트:** 게임의 엔진인 Godot 4.1.1에서 컴파일되고, 문구가 16개 언어 모두에서 완전하며 영어와 같은 자리 표시자를 사용함.
- **설치 프로그램:** 빌드되고, 문구가 16개 언어 모두에서 완전함.
- **설치 프로그램들:** [`.github/tests/installer_test.ps1`](../../.github/tests/installer_test.ps1)이 임시 폴더의 가짜 게임 폴더에서 `install.ps1`, 두 .bat 파일, 설치 프로그램으로 모드를 설치, 업데이트, 제거하고, [SECURITY.md](SECURITY.md)의 링크 공격을 두 설치 프로그램 모두에 시도함.
- **README:** 통계 표가 `.github\project-stats.ps1 -Markdown`과 일치함.
- **번역:** 모든 언어에 번역된 문서 다섯 개가 모두 있고, 각각 현재 영어 문장으로 만들어졌으며(첫 줄의 체크섬), 언어 표시줄이 모두를 연결함. 굵은 글씨와 기울임꼴은 한국어, 일본어, 중국어 문장 옆에서도 모든 문서에서 GitHub에 제대로 보여야 함.

처음 실행할 때 Godot 4.1.1과 PSScriptAnalyzer 1.25.0을 이 고정 버전으로(체크섬을 확인하며) `%LOCALAPPDATA%\buckshot-modmenu-check`에 내려받습니다. 게임과 모드 설정은 건드리지 않습니다. `-Step build,installers`로 일부 검사만 실행할 수 있습니다(이름은 스크립트에 있음).

GitHub는 푸시와 풀 리퀘스트마다 같은 검사를 실행하며([`.github/workflows/check.yml`](../../.github/workflows/check.yml)), 결과는 커밋 옆에 표시됩니다.

그런 다음 `install.bat`을 실행하고 게임에서 변경 사항을 확인하세요.

### <a name="the-setup"></a>설치 프로그램

그래픽 설치 프로그램은 [`setup/Setup.cs`](../../setup/Setup.cs)이고 문구는 [`setup/Strings.cs`](../../setup/Strings.cs)에 있습니다. 모든 Windows 10과 11에 있는 .NET Framework 4 컴파일러로 빌드할 수 있는 C# 5 Windows Forms 프로그램이므로 SDK나 다운로드가 필요 없습니다:

```powershell
powershell -ExecutionPolicy Bypass -File setup\build.ps1
```

이 명령은 `setup\bin\buckshot-roulette-modmenu-vX.Y.Z-setup.exe`를 만들고(모드 파일이 들어 있으며, 버전은 모드의 `VERSION`에서 가져옴) SHA256 체크섬을 보여 줍니다. `setup\bin`은 커밋하지 않습니다.

두 설치 프로그램의 파일 작업은 하나의 코드입니다: [`install.ps1`](../../install.ps1) 안의 C# 블록(`$ModFilesCode`)으로, `install.ps1`은 이것을 `Add-Type`으로 불러오고 `build.ps1`은 설치 프로그램에 컴파일해 넣습니다. 설치와 제거는 여기서만 바꾸고, C# 5와 ASCII를 지키며, 그 규칙을 따르세요([SECURITY.md](SECURITY.md) 참고): 폴더는 열린 채로 유지, 파일은 그 폴더를 기준으로 열기, 링크는 거부, 기존 파일에는 아무것도 쓰지 않기. 설치 프로그램은 창 없이도 실행할 수 있어서(`--install` 또는 `--uninstall`, 필요하면 `--path "<game folder>"`와 함께) 게임 폴더의 복사본에서 시험하기 편합니다. `--lang <code>`는 감지된 언어 대신 16개 언어 중 하나로 창을 엽니다(`DE`나 `ES LATAM` 같은 게임 코드, 또는 `pt-BR` 같은 Windows 이름).

## <a name="no-game-data"></a>게임 데이터 금지

> [!IMPORTANT]
> 이 저장소에는 절대로 게임 데이터가 들어가면 안 됩니다: 게임 파일, 추출한 스크립트나 씬, 모델, 텍스처, 사운드, 글꼴 모두 안 됩니다. 이런 것을 추가하는 풀 리퀘스트는 닫힙니다. 여기에는 모드 코드, 설치 프로그램, 문서만 들어갑니다.

## <a name="pull-requests"></a>풀 리퀘스트

1. 저장소를 포크하고 브랜치를 만드세요.
2. 변경하고, 위에서 설명한 대로 테스트하세요(`.github\check.ps1`과 게임 안에서).
3. 변경 사항을 설명하는 모든 것을 업데이트하세요: [README.md](README.md), 이 저장소의 다른 문서, `docs/`의 스크린샷. 위키는 협업자만 편집할 수 있으므로, 바꿔야 할 위키 페이지를 풀 리퀘스트에 적어 주세요.
4. 풀 리퀘스트를 열고 체크리스트를 채우세요.

그러면 GitHub가 풀 리퀘스트에 대해 검사와 코드 스캔을 실행합니다. 풀 리퀘스트는 정확히 커밋 하나로 `main`에 들어가므로, 그 브랜치의 통계 표는 커밋이 몇 개든 하나로 셉니다. 병합된 모든 풀 리퀘스트는 고유한 버전 번호를 가진 릴리스가 됩니다. 관리자의 변경도 같은 길을 거쳐 풀 리퀘스트로 들어갑니다.

기여하면 여러분의 기여가 [MIT 라이선스](../../LICENSE)를 따르는 데 동의하는 것입니다.
