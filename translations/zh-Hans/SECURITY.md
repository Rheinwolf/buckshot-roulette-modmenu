<!-- translation: SECURITY.md f8e959e0310e7bd4 -->
# <a name="security-policy"></a>安全策略

<!-- languages -->
[English](../../SECURITY.md) · [Eesti](../et/SECURITY.md) · [Русский](../ru/SECURITY.md) · [Español (Latinoamérica)](../es-419/SECURITY.md) · [Español (España)](../es/SECURITY.md) · [Français](../fr/SECURITY.md) · [Italiano](../it/SECURITY.md) · [日本語](../ja/SECURITY.md) · [한국어](../ko/SECURITY.md) · [Polski](../pl/SECURITY.md) · [Português](../pt/SECURITY.md) · [Deutsch](../de/SECURITY.md) · [Türkçe](../tr/SECURITY.md) · [Українська](../uk/SECURITY.md) · **简体中文** · [繁體中文](../zh-Hant/SECURITY.md)
<!-- /languages -->

> [!NOTE]
> 本页面借助 AI 从英文翻译而来，[英文版](../../SECURITY.md)为主版本，如有出入以英文版为准。非常欢迎指正：[如何参与](../../CONTRIBUTING.md#translations)。

## <a name="supported-versions"></a>支持的版本

只有最新版本会获得修复。

| 版本 | 支持 |
|---|---|
| 1.8.x | 是 |
| 更早版本 | 否，请更新 |

## <a name="known-problems-in-older-versions"></a>旧版本中的已知问题

为了让历史完整，从最初的版本开始，每个版本都连同其发布保留在 GitHub 上。以下版本的安装程序存在已知的安全问题，它们的发布说明顶部都有警告。请始终使用[最新发布](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest)。

| 问题 | 版本 | 修复于 |
|---|---|---|
| 安装程序不检查链接：游戏文件夹中的符号链接、联接点或硬链接可能使其在别处写入或删除文件（CWE-59） | 0.9.9 至 1.6.1 | 1.6.2（部分）、1.6.6 |
| 调试日志（默认关闭）可能在 `C:\Users` 以外的路径中显示 Windows 用户名（CWE-532） | 1.5.0 至 1.6.1 | 1.6.2 |
| 安装程序只按路径检查链接：在检查和写入之间被替换的链接、硬链接或游戏文件夹上层的链接仍然有效（CWE-59、CWE-61、CWE-367） | 1.6.2 至 1.6.5 | 1.6.6 |
| 安装程序会从其启动的文件夹加载 Windows DLL，因此放在旁边的 DLL 会被执行（CWE-427） | 1.6.2 至 1.6.5 | 1.6.6 |
| 来自注册表和 Steam 文件的路径未经检查就被使用，因此被篡改的值可能例如让 Windows 访问网络共享（CWE-22） | 0.9.9 至 1.6.7 | 1.6.8 |

这些问题由 GitHub 的代码扫描报告（警报 #2 至 #10、#13、#14 和 #17）。游戏中的模组本身从未受到影响。

## <a name="what-counts-as-a-security-problem"></a>什么算安全问题

模组是游戏启动时加载的一个 GDScript 文件。它以与游戏本身相同的权限运行。安装程序会把 `override.cfg` 和模组文件写入游戏文件夹：`install.ps1`（来自 zip）和内含模组文件的安装程序 exe（`setup/Setup.cs`）。两者使用同一段代码处理文件：`install.ps1` 中的 C# 代码块，构建安装程序时会把它编译进去。两者都不会下载任何东西。

安装程序 exe 没有签名。每个发布都列出了 exe 和 zip 的 SHA256 校验和，因此你可以验证下载的文件是否就是从本仓库构建的那个。

安装程序常以管理员身份运行，而 Steam 库常常对电脑上的每个用户都可写。因此，任何能写入游戏文件夹的人都不应能把安装程序引向其他文件：

- 游戏文件夹、`mods` 和设置文件夹只打开一次，并在安装程序工作期间保持打开，因此在此期间无法被重命名或替换为链接。每个文件都相对于它们打开，因此没有任何路径会被解析两次。
- 链接会被拒绝：符号链接、联接点和硬链接，都在已打开的文件本身上检查。
- 不会向现有文件写入任何内容。新内容写入一个新文件，然后由它接管文件名，因此即使是在最后一刻被替换的文件，也只会被替换，而不会被透过它写入。
- `override.cfg` 写入的是游戏文件夹的真实路径，不含链接。
- 如果通往模组设置的路径上有文件夹是链接，卸载程序就不会动设置。
- 来自安装程序外部的路径（注册表中的 Steam 文件夹、Steam 的库列表、Steam 清单中的游戏文件夹名称、`--path`）只有在是普通绝对路径时才会使用：没有 `..` 部分，没有 `\\?\` 这样的设备路径，Steam 文件夹只能位于本地驱动器上。因此损坏或被篡改的值无法把安装程序引到别处，也无法让 Windows 访问网络共享。
- 安装程序只从 `System32` 加载 Windows DLL，绝不会从它被下载到的文件夹加载。

调试日志会屏蔽 Steam ID，以及在路径中作为文件夹名出现的 Windows 用户名。

这些保护措施在 1.6.2 和 1.6.6 中加入，路径检查在 1.6.8 中加入，每次都是在 GitHub 的代码扫描指出弱点之后。
扫描描述的每一种攻击都在一个测试（[`.github/tests/installer_test.ps1`](../../.github/tests/installer_test.ps1)）中重现，每次推送时都会针对两个安装程序运行。

例如，请报告：

- 在游戏文件夹或模组设置文件之外写入、删除或覆盖文件的安装程序（`install.ps1` 或安装程序 exe），
- 从不该加载的位置运行代码或加载文件的模组或安装程序，
- 任何可能泄露个人数据的情况，例如你的 Steam 名称或 Steam ID。

以下不是安全问题（请使用普通 Issue 或 Discussions）：

- 模组中的错误、崩溃或错误的数字，
- 在游戏本身中作弊的方法。模组只在单人模式下工作，并会在开启过作弊或模组的一局中阻止排行榜和 Steam 成就。

## <a name="how-to-report"></a>如何报告

请**不要为安全问题创建公开的 Issue**。

请改为通过 GitHub 私下报告：
[**Report a vulnerability**](https://github.com/Rheinwolf/buckshot-roulette-modmenu/security/advisories/new)
（Security 标签，然后点击“Report a vulnerability”）。

请写明你发现了什么、如何重现，以及你使用的版本。这是一个业余项目，所以没有固定的回复时间，但报告会尽快得到审查。你可以用中文书写。
