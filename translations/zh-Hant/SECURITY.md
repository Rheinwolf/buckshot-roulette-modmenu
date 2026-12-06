<!-- translation: SECURITY.md f8e959e0310e7bd4 -->
# <a name="security-policy"></a>安全性政策

<!-- languages -->
[English](../../SECURITY.md) · [Eesti](../et/SECURITY.md) · [Русский](../ru/SECURITY.md) · [Español (Latinoamérica)](../es-419/SECURITY.md) · [Español (España)](../es/SECURITY.md) · [Français](../fr/SECURITY.md) · [Italiano](../it/SECURITY.md) · [日本語](../ja/SECURITY.md) · [한국어](../ko/SECURITY.md) · [Polski](../pl/SECURITY.md) · [Português](../pt/SECURITY.md) · [Deutsch](../de/SECURITY.md) · [Türkçe](../tr/SECURITY.md) · [Українська](../uk/SECURITY.md) · [简体中文](../zh-Hans/SECURITY.md) · **繁體中文**
<!-- /languages -->

> [!NOTE]
> 本頁面藉助 AI 從英文翻譯而來，[英文版](../../SECURITY.md)為主要版本，如有出入以英文版為準。非常歡迎指正：[如何參與](../../CONTRIBUTING.md#translations)。

## <a name="supported-versions"></a>支援的版本

只有最新版本會獲得修正。

| 版本 | 支援 |
|---|---|
| 1.8.x | 是 |
| 更早版本 | 否，請更新 |

## <a name="known-problems-in-older-versions"></a>舊版本中的已知問題

為了讓歷史完整，從最初的版本開始，每個版本都連同其發行保留在 GitHub 上。以下版本的安裝程式存在已知的安全性問題，它們的發行說明頂端都有警告。請一律使用[最新發行](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest)。

| 問題 | 版本 | 修正於 |
|---|---|---|
| 安裝程式不檢查連結：遊戲資料夾中的符號連結、連接點或硬連結可能使其在別處寫入或刪除檔案（CWE-59） | 0.9.9 至 1.6.1 | 1.6.2（部分）、1.6.6 |
| 除錯日誌（預設關閉）可能在 `C:\Users` 以外的路徑中顯示 Windows 使用者名稱（CWE-532） | 1.5.0 至 1.6.1 | 1.6.2 |
| 安裝程式只依路徑檢查連結：在檢查和寫入之間被替換的連結、硬連結或遊戲資料夾上層的連結仍然有效（CWE-59、CWE-61、CWE-367） | 1.6.2 至 1.6.5 | 1.6.6 |
| 安裝程式會從其啟動的資料夾載入 Windows DLL，因此放在旁邊的 DLL 會被執行（CWE-427） | 1.6.2 至 1.6.5 | 1.6.6 |
| 來自登錄檔和 Steam 檔案的路徑未經檢查就被使用，因此被竄改的值可能例如讓 Windows 存取網路共用（CWE-22） | 0.9.9 至 1.6.7 | 1.6.8 |

這些問題由 GitHub 的程式碼掃描回報（警示 #2 至 #10、#13、#14 和 #17）。遊戲中的模組本身從未受到影響。

## <a name="what-counts-as-a-security-problem"></a>什麼算安全性問題

模組是遊戲啟動時載入的一個 GDScript 檔案。它以與遊戲本身相同的權限執行。安裝程式會把 `override.cfg` 和模組檔案寫入遊戲資料夾：`install.ps1`（來自 zip）和內含模組檔案的安裝程式 exe（`setup/Setup.cs`）。兩者使用同一段程式碼處理檔案：`install.ps1` 中的 C# 程式碼區塊，建置安裝程式時會把它編譯進去。兩者都不會下載任何東西。

安裝程式 exe 沒有簽署。每個發行都列出了 exe 和 zip 的 SHA256 總和檢查碼，因此你可以驗證下載的檔案是否就是從本儲存庫建置的那個。

安裝程式常以系統管理員身分執行，而 Steam 遊戲庫常常對電腦上的每個使用者都可寫入。因此，任何能寫入遊戲資料夾的人都不應能把安裝程式引向其他檔案：

- 遊戲資料夾、`mods` 和設定資料夾只開啟一次，並在安裝程式工作期間保持開啟，因此在此期間無法被重新命名或替換為連結。每個檔案都相對於它們開啟，因此沒有任何路徑會被解析兩次。
- 連結會被拒絕：符號連結、連接點和硬連結，都在已開啟的檔案本身上檢查。
- 不會對現有檔案寫入任何內容。新內容寫入一個新檔案，然後由它接手檔名，因此即使是在最後一刻被替換的檔案，也只會被取代，而不會被透過它寫入。
- `override.cfg` 寫入的是遊戲資料夾的真實路徑，不含連結。
- 如果通往模組設定的路徑上有資料夾是連結，解除安裝程式就不會動設定。
- 來自安裝程式外部的路徑（登錄檔中的 Steam 資料夾、Steam 的遊戲庫清單、Steam 資訊清單中的遊戲資料夾名稱、`--path`）只有在是一般的絕對路徑時才會使用：沒有 `..` 部分，沒有 `\\?\` 這類裝置路徑，Steam 資料夾只能位於本機磁碟上。因此損壞或被竄改的值無法把安裝程式引到別處，也無法讓 Windows 存取網路共用。
- 安裝程式只從 `System32` 載入 Windows DLL，絕不會從它被下載到的資料夾載入。

除錯日誌會遮蔽 Steam ID，以及在路徑中作為資料夾名稱出現的 Windows 使用者名稱。

這些保護措施在 1.6.2 和 1.6.6 中加入，路徑檢查在 1.6.8 中加入，每次都是在 GitHub 的程式碼掃描指出弱點之後。
掃描描述的每一種攻擊都在一個測試（[`.github/tests/installer_test.ps1`](../../.github/tests/installer_test.ps1)）中重現，每次推送時都會針對兩個安裝程式執行。

例如，請回報：

- 在遊戲資料夾或模組設定檔之外寫入、刪除或覆寫檔案的安裝程式（`install.ps1` 或安裝程式 exe），
- 從不該載入的位置執行程式碼或載入檔案的模組或安裝程式，
- 任何可能洩漏個人資料的情況，例如你的 Steam 名稱或 Steam ID。

以下不是安全性問題（請使用一般 Issue 或 Discussions）：

- 模組中的錯誤、當機或錯誤的數字，
- 在遊戲本身中作弊的方法。模組只在單人模式下運作，並會在開啟過作弊或模組的一局中阻擋排行榜和 Steam 成就。

## <a name="how-to-report"></a>如何回報

請**不要為安全性問題建立公開的 Issue**。

請改為透過 GitHub 私下回報：
[**Report a vulnerability**](https://github.com/Rheinwolf/buckshot-roulette-modmenu/security/advisories/new)
（Security 分頁，然後點選「Report a vulnerability」）。

請寫明你發現了什麼、如何重現，以及你使用的版本。這是一個業餘專案，所以沒有固定的回覆時間，但回報會盡快獲得審查。你可以用中文書寫。
