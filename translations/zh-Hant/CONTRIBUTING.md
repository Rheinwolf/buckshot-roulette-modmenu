<!-- translation: CONTRIBUTING.md e9b9f39391a80402 -->
# <a name="contributing"></a>參與貢獻

<!-- languages -->
[English](../../CONTRIBUTING.md) · [Eesti](../et/CONTRIBUTING.md) · [Русский](../ru/CONTRIBUTING.md) · [Español (Latinoamérica)](../es-419/CONTRIBUTING.md) · [Español (España)](../es/CONTRIBUTING.md) · [Français](../fr/CONTRIBUTING.md) · [Italiano](../it/CONTRIBUTING.md) · [日本語](../ja/CONTRIBUTING.md) · [한국어](../ko/CONTRIBUTING.md) · [Polski](../pl/CONTRIBUTING.md) · [Português](../pt/CONTRIBUTING.md) · [Deutsch](../de/CONTRIBUTING.md) · [Türkçe](../tr/CONTRIBUTING.md) · [Українська](../uk/CONTRIBUTING.md) · [简体中文](../zh-Hans/CONTRIBUTING.md) · **繁體中文**
<!-- /languages -->

> [!NOTE]
> 本頁面藉助 AI 從英文翻譯而來，[英文版](../../CONTRIBUTING.md)為主要版本，如有出入以英文版為準。非常歡迎指正：[如何參與](../../CONTRIBUTING.md#translations)。

感謝你願意幫助這個模組！這是一個小小的業餘專案，所以每一個錯誤回報、翻譯修正和想法都非常歡迎。

請在 Issue、討論和提取要求中遵守[行為準則](CODE_OF_CONDUCT.md)。

## <a name="questions-and-help"></a>提問與協助

提問、求助和技巧請發到 [Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions)，而不是 Issue。[Wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-zh-Hant) 中有 FAQ 和疑難排解頁面。

## <a name="reporting-bugs"></a>回報錯誤

請使用 **Bug report** 表單建立 Issue，並寫明：

- 模組版本（顯示在選單右上角）和遊戲版本，
- 遊戲設定的語言，
- 你做了什麼、發生了什麼，以及你原本期待什麼，
- 如果可以，附上遊戲日誌中的 `[ModMenu]` 行。

日誌位於 `%APPDATA%\Godot\app_userdata\Buckshot Roulette\logs\godot.log`。它要在遊戲關閉時才會完整寫入，所以請先結束遊戲。

> [!WARNING]
> 遊戲日誌中可能包含你的 **Steam 名稱和 Steam ID**。只貼上 `[ModMenu]` 行和錯誤行，並在發布前刪除所有個人資訊。

安全性問題（例如安裝程式中的問題）**不要**在公開的 Issue 中回報。請參閱 [SECURITY.md](SECURITY.md)。

## <a name="translations"></a>翻譯

模組會跟隨遊戲的語言設定，支援遊戲的全部 16 種語言。這些翻譯沒有經過母語人士審校，所以非常歡迎修正。

- 小修正：使用 **Translation fix** 表單建立 Issue。
- 較大的修改：建立提取要求。

所有文字都在 [`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd) 結尾的 `STRINGS` 表中。每種語言都使用遊戲自己的語言代碼（`EN`、`EE`、`RU`、`ES LATAM`、`ES`、`FR`、`IT`、`JA`、`KO`、`PL`、`PT`、`DE`、`TR`、`UA`、`ZHS`、`ZHT`）。修改翻譯時：

- 保留每一個鍵。英文（`EN`）是參照標準。
- 預留位置保持原樣（數字用 `%d`，文字用 `%s`）。
- 英文文字中有 `\n` 換行的地方請保留換行，這樣選單才能維持版面。
- 如果遊戲本身有對應的說法就使用它（實彈和空包彈、莊家、「Double or Nothing」、逆轉器）。把遊戲設成你的語言，看看它是怎麼稱呼這些東西的。
- 和遊戲一樣，對使用大寫的文字保持大寫風格。

安裝程式有自己更短的表：[`setup/Strings.cs`](../../setup/Strings.cs)，使用相同的語言代碼。規則相同，預留位置為 `{0}` 和 `{1}`。Steam 選單名稱（*管理*、*瀏覽本機檔案*）必須與 Steam 在該語言中顯示的一致。修改後請建置安裝程式（見下文），並查看你的語言下的視窗：用 `--lang <code>` 啟動，例如 `--lang PL`。

### <a name="the-documentation"></a>文件

README、本檔案、[SECURITY.md](SECURITY.md)、[ACCESSIBILITY.md](ACCESSIBILITY.md)、[CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) 和 Wiki 都已翻譯成同樣的 15 種語言。這些翻譯是在 AI 的協助下完成的，英文仍然是主要版本。儲存庫中的翻譯位於 [`translations/`](../../translations)，每種語言一個資料夾（`et`、`ru`、`es-419`、`es`、`fr`、`it`、`ja`、`ko`、`pl`、`pt`、`de`、`tr`、`uk`、`zh-Hans`、`zh-Hant`），檔名與英文相同。每種語言的 Wiki 頁面名稱以該語言的代碼結尾，例如 `FAQ-zh-Hant`。

- 請用只修改該檔案的提取要求來修正翻譯；Wiki 的翻譯請使用 **Translation fix** 表單。
- 第一行（`<!-- translation: ... -->`）、語言列和連結請保持原樣。
- 第一行包含翻譯所依據的英文文字的總和檢查碼。英文文字一旦改變，下面的檢查就會失敗，直到翻譯也更新為止，因此翻譯不會落後。如果你修改了英文文件，請在提取要求中說明；你不必自己翻譯。
- Issue、討論和提取要求都可以用你自己的語言書寫。

## <a name="code"></a>程式碼

- 整個模組就是一個為遊戲的 Godot 4.1 引擎撰寫的 GDScript 檔案：[`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd)。
- 和檔案的其他部分一樣，使用定位字元縮排。
- 程式碼註解、日誌行、提交訊息和文件都使用**英文**。
- 僅限單人模式。在多人模式中帶來優勢或傳送假分數的功能不會被接受。任何顯示比記憶輔助更多資訊或改變規則的東西（作弊和模組）都必須阻擋該局的排行榜和 Steam 成就。

### <a name="testing"></a>測試

所有自動檢查都可以在儲存庫資料夾中用一條指令執行：

```powershell
powershell -ExecutionPolicy Bypass -File .github\check.ps1
```

大約需要一分鐘，最後會顯示「All good」，或列出失敗的檢查：

- **儲存庫：** 只有允許類型的模組檔案（絕不含遊戲資料），任何檔案中都沒有 Steam ID、Windows 使用者資料夾或私人電子郵件地址，指令碼為純 ASCII，行尾正確。
- **版本：** 模組中的 `VERSION` 與 README、錯誤回報表單和 SECURITY.md 一致。
- **PowerShell 指令碼：** [PSScriptAnalyzer](https://github.com/PowerShell/PSScriptAnalyzer) 沒有發現警告或錯誤。
- **模組指令碼：** 能在遊戲的引擎 Godot 4.1.1 中編譯，文字在全部 16 種語言中都完整，且使用與英文相同的預留位置。
- **安裝程式：** 能夠建置，文字在全部 16 種語言中都完整。
- **各安裝程式：** [`.github/tests/installer_test.ps1`](../../.github/tests/installer_test.ps1) 在暫存資料夾中的假遊戲資料夾上，用 `install.ps1`、兩個 .bat 檔案和安裝程式安裝、更新並移除模組，並對兩個安裝程式嘗試 [SECURITY.md](SECURITY.md) 中的連結攻擊。
- **README：** 統計表與 `.github\project-stats.ps1 -Markdown` 一致。
- **翻譯：** 每種語言都有全部五份翻譯文件，每份都由目前的英文文字翻譯而來（第一行中的總和檢查碼），並且語言列把它們全部連接起來。所有文件中的粗體和斜體都必須在 GitHub 上正確顯示，包括緊鄰韓語、日語或中文文字的地方。

第一次執行時會把 Godot 4.1.1 和 PSScriptAnalyzer 1.25.0 以這些固定版本（並驗證其總和檢查碼）下載到 `%LOCALAPPDATA%\buckshot-modmenu-check`。你的遊戲和模組設定不會被更動。`-Step build,installers` 只執行部分檢查（名稱見指令碼）。

GitHub 會在每次推送和提取要求時執行同樣的檢查（[`.github/workflows/check.yml`](../../.github/workflows/check.yml)）；結果顯示在提交旁邊。

接著執行 `install.bat`，在遊戲中測試變更。

### <a name="the-setup"></a>安裝程式

圖形安裝程式是 [`setup/Setup.cs`](../../setup/Setup.cs)，文字在 [`setup/Strings.cs`](../../setup/Strings.cs) 中。這是一個 C# 5 的 Windows Forms 程式，每台 Windows 10 和 11 內建的 .NET Framework 4 編譯器都能建置，因此不需要任何 SDK 或下載：

```powershell
powershell -ExecutionPolicy Bypass -File setup\build.ps1
```

這會產生 `setup\bin\buckshot-roulette-modmenu-vX.Y.Z-setup.exe`（內含模組檔案，版本取自模組中的 `VERSION`），並顯示其 SHA256 總和檢查碼。`setup\bin` 不會被提交。

兩個安裝程式的檔案操作是同一段程式碼：[`install.ps1`](../../install.ps1) 中的 C# 程式碼區塊（`$ModFilesCode`），`install.ps1` 用 `Add-Type` 載入它，`build.ps1` 把它編譯進安裝程式。安裝和移除只在這裡修改，維持 C# 5 和 ASCII，並遵守它的規則（見 [SECURITY.md](SECURITY.md)）：資料夾保持開啟，檔案相對於資料夾開啟，拒絕連結，不對現有檔案寫入任何內容。安裝程式也可以不顯示視窗執行（`--install` 或 `--uninstall`，可選擇加上 `--path "<game folder>"`），方便在遊戲資料夾的副本上測試。`--lang <code>` 會用 16 種語言之一開啟視窗，而不是偵測到的語言（遊戲代碼如 `DE` 或 `ES LATAM`，或 Windows 名稱如 `pt-BR`）。

## <a name="no-game-data"></a>不含遊戲資料

> [!IMPORTANT]
> 本儲存庫絕不能包含遊戲資料：不能有遊戲檔案、擷取出的指令碼或場景、模型、材質、聲音或字型。加入這些內容的提取要求會被關閉。這裡只放模組程式碼、安裝程式和文件。

## <a name="pull-requests"></a>提取要求

1. 分支（fork）儲存庫並建立一個分支。
2. 進行修改，並依上文所述進行測試（`.github\check.ps1` 和遊戲內）。
3. 更新所有描述該修改的內容：[README.md](README.md)、本儲存庫的其他文件，以及 `docs/` 中的截圖。只有協作者可以編輯 Wiki，所以請在提取要求中寫明哪些 Wiki 頁面需要修改。
4. 建立提取要求並填寫檢查清單。

之後 GitHub 會對提取要求執行檢查和程式碼掃描。一個提取要求會以恰好一個提交的形式進入 `main`，因此無論其分支包含多少個提交，統計表都只把它算作一個提交。每個合併的提取要求都會成為一個擁有自己版本號碼的發行。維護者的修改也走同樣的流程，透過提取要求。

參與貢獻即表示你同意你的貢獻採用 [MIT 授權](../../LICENSE)。
