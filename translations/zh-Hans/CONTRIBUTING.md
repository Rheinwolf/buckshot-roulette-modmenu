<!-- translation: CONTRIBUTING.md e9b9f39391a80402 -->
# <a name="contributing"></a>参与贡献

<!-- languages -->
[English](../../CONTRIBUTING.md) · [Eesti](../et/CONTRIBUTING.md) · [Русский](../ru/CONTRIBUTING.md) · [Español (Latinoamérica)](../es-419/CONTRIBUTING.md) · [Español (España)](../es/CONTRIBUTING.md) · [Français](../fr/CONTRIBUTING.md) · [Italiano](../it/CONTRIBUTING.md) · [日本語](../ja/CONTRIBUTING.md) · [한국어](../ko/CONTRIBUTING.md) · [Polski](../pl/CONTRIBUTING.md) · [Português](../pt/CONTRIBUTING.md) · [Deutsch](../de/CONTRIBUTING.md) · [Türkçe](../tr/CONTRIBUTING.md) · [Українська](../uk/CONTRIBUTING.md) · **简体中文** · [繁體中文](../zh-Hant/CONTRIBUTING.md)
<!-- /languages -->

> [!NOTE]
> 本页面借助 AI 从英文翻译而来，[英文版](../../CONTRIBUTING.md)为主版本，如有出入以英文版为准。非常欢迎指正：[如何参与](../../CONTRIBUTING.md#translations)。

感谢你愿意帮助这个模组！这是一个小小的业余项目，所以每一个错误报告、翻译修正和想法都非常欢迎。

请在 Issue、讨论和拉取请求中遵守[行为准则](CODE_OF_CONDUCT.md)。

## <a name="questions-and-help"></a>提问与帮助

提问、求助和技巧请发到 [Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions)，而不是 Issue。[Wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-zh-Hans) 中有 FAQ 和故障排除页面。

## <a name="reporting-bugs"></a>报告错误

请使用 **Bug report** 表单创建 Issue，并写明：

- 模组版本（显示在菜单右上角）和游戏版本，
- 游戏设置的语言，
- 你做了什么、发生了什么，以及你原本期待什么，
- 如果可以，附上游戏日志中的 `[ModMenu]` 行。

日志位于 `%APPDATA%\Godot\app_userdata\Buckshot Roulette\logs\godot.log`。它要在游戏关闭时才会完整写入，所以请先退出游戏。

> [!WARNING]
> 游戏日志中可能包含你的 **Steam 名称和 Steam ID**。只粘贴 `[ModMenu]` 行和错误行，并在发布前删除所有个人信息。

安全问题（例如安装程序中的问题）**不要**在公开的 Issue 中报告。请参阅 [SECURITY.md](SECURITY.md)。

## <a name="translations"></a>翻译

模组会跟随游戏的语言设置，支持游戏的全部 16 种语言。这些翻译没有经过母语者审校，所以非常欢迎修正。

- 小修正：使用 **Translation fix** 表单创建 Issue。
- 较大的修改：创建拉取请求。

所有文本都在 [`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd) 末尾的 `STRINGS` 表中。每种语言都使用游戏自己的语言代码（`EN`、`EE`、`RU`、`ES LATAM`、`ES`、`FR`、`IT`、`JA`、`KO`、`PL`、`PT`、`DE`、`TR`、`UA`、`ZHS`、`ZHT`）。修改翻译时：

- 保留每一个键。英语（`EN`）是参照标准。
- 占位符保持原样（数字用 `%d`，文本用 `%s`）。
- 英语文本中有 `\n` 换行的地方请保留换行，这样菜单才能保持布局。
- 如果游戏本身有对应的说法就使用它（实弹和空包弹、庄家、“Double or Nothing”、逆转器）。把游戏设成你的语言，看看它是怎么称呼这些东西的。
- 和游戏一样，对使用大写的文字保持大写风格。

安装程序有自己更短的表：[`setup/Strings.cs`](../../setup/Strings.cs)，使用相同的语言代码。规则相同，占位符为 `{0}` 和 `{1}`。Steam 菜单名称（*管理*、*浏览本地文件*）必须与 Steam 在该语言中显示的一致。修改后请构建安装程序（见下文），并查看你的语言下的窗口：用 `--lang <code>` 启动，例如 `--lang PL`。

### <a name="the-documentation"></a>文档

README、本文件、[SECURITY.md](SECURITY.md)、[ACCESSIBILITY.md](ACCESSIBILITY.md)、[CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) 和 Wiki 都已翻译成同样的 15 种语言。这些翻译是在 AI 的帮助下完成的，英语仍然是主版本。仓库中的翻译位于 [`translations/`](../../translations)，每种语言一个文件夹（`et`、`ru`、`es-419`、`es`、`fr`、`it`、`ja`、`ko`、`pl`、`pt`、`de`、`tr`、`uk`、`zh-Hans`、`zh-Hant`），文件名与英语相同。每种语言的 Wiki 页面名称以该语言的代码结尾，例如 `FAQ-zh-Hans`。

- 请用只修改该文件的拉取请求来修正翻译；Wiki 的翻译请使用 **Translation fix** 表单。
- 第一行（`<!-- translation: ... -->`）、语言栏和链接请保持原样。
- 第一行包含翻译所依据的英语文本的校验和。英语文本一旦改变，下面的检查就会失败，直到翻译也更新为止，因此翻译不会落后。如果你修改了英语文档，请在拉取请求中说明；你不必自己翻译。
- Issue、讨论和拉取请求都可以用你自己的语言书写。

## <a name="code"></a>代码

- 整个模组就是一个为游戏的 Godot 4.1 引擎编写的 GDScript 文件：[`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd)。
- 和文件的其他部分一样，使用制表符缩进。
- 代码注释、日志行、提交信息和文档都使用**英语**。
- 仅限单人模式。在多人模式中带来优势或发送虚假分数的功能不会被接受。任何显示比记忆辅助更多信息或改变规则的东西（作弊和模组）都必须阻止该局的排行榜和 Steam 成就。

### <a name="testing"></a>测试

所有自动检查都可以在仓库文件夹中用一条命令运行：

```powershell
powershell -ExecutionPolicy Bypass -File .github\check.ps1
```

大约需要一分钟，最后会显示“All good”，或列出失败的检查：

- **仓库：** 只有允许类型的模组文件（绝不含游戏数据），任何文件中都没有 Steam ID、Windows 用户文件夹或私人电子邮件地址，脚本为纯 ASCII，行尾正确。
- **版本：** 模组中的 `VERSION` 与 README、错误报告表单和 SECURITY.md 一致。
- **PowerShell 脚本：** [PSScriptAnalyzer](https://github.com/PowerShell/PSScriptAnalyzer) 没有发现警告或错误。
- **模组脚本：** 能在游戏的引擎 Godot 4.1.1 中编译，文本在全部 16 种语言中都完整，且使用与英语相同的占位符。
- **安装程序：** 能够构建，文本在全部 16 种语言中都完整。
- **安装程序们：** [`.github/tests/installer_test.ps1`](../../.github/tests/installer_test.ps1) 在临时文件夹中的假游戏文件夹上，用 `install.ps1`、两个 .bat 文件和安装程序安装、更新并移除模组，并对两个安装程序尝试 [SECURITY.md](SECURITY.md) 中的链接攻击。
- **README：** 统计表与 `.github\project-stats.ps1 -Markdown` 一致。
- **翻译：** 每种语言都有全部五份翻译文档，每份都由当前的英语文本翻译而来（第一行中的校验和），并且语言栏把它们全部连接起来。所有文档中的粗体和斜体都必须在 GitHub 上正确显示，包括紧挨着韩语、日语或中文文字的地方。

第一次运行时会把 Godot 4.1.1 和 PSScriptAnalyzer 1.25.0 以这些固定版本（并校验其校验和）下载到 `%LOCALAPPDATA%\buckshot-modmenu-check`。你的游戏和模组设置不会被触碰。`-Step build,installers` 只运行部分检查（名称见脚本）。

GitHub 会在每次推送和拉取请求时运行同样的检查（[`.github/workflows/check.yml`](../../.github/workflows/check.yml)）；结果显示在提交旁边。

然后运行 `install.bat`，在游戏中测试改动。

### <a name="the-setup"></a>安装程序

图形安装程序是 [`setup/Setup.cs`](../../setup/Setup.cs)，文本在 [`setup/Strings.cs`](../../setup/Strings.cs) 中。这是一个 C# 5 的 Windows Forms 程序，每台 Windows 10 和 11 自带的 .NET Framework 4 编译器都能构建，因此不需要任何 SDK 或下载：

```powershell
powershell -ExecutionPolicy Bypass -File setup\build.ps1
```

这会生成 `setup\bin\buckshot-roulette-modmenu-vX.Y.Z-setup.exe`（内含模组文件，版本取自模组中的 `VERSION`），并显示其 SHA256 校验和。`setup\bin` 不会被提交。

两个安装程序的文件操作是同一段代码：[`install.ps1`](../../install.ps1) 中的 C# 代码块（`$ModFilesCode`），`install.ps1` 用 `Add-Type` 加载它，`build.ps1` 把它编译进安装程序。安装和移除只在这里修改，保持 C# 5 和 ASCII，并遵守它的规则（见 [SECURITY.md](SECURITY.md)）：文件夹保持打开，文件相对于文件夹打开，拒绝链接，不向现有文件写入任何内容。安装程序也可以不显示窗口运行（`--install` 或 `--uninstall`，可选加上 `--path "<game folder>"`），方便在游戏文件夹的副本上测试。`--lang <code>` 会用 16 种语言之一打开窗口，而不是检测到的语言（游戏代码如 `DE` 或 `ES LATAM`，或 Windows 名称如 `pt-BR`）。

## <a name="no-game-data"></a>不含游戏数据

> [!IMPORTANT]
> 本仓库绝不能包含游戏数据：不能有游戏文件、提取的脚本或场景、模型、纹理、声音或字体。添加这些内容的拉取请求会被关闭。这里只放模组代码、安装程序和文档。

## <a name="pull-requests"></a>拉取请求

1. 复刻（fork）仓库并创建一个分支。
2. 进行修改，并按上文所述进行测试（`.github\check.ps1` 和游戏内）。
3. 更新所有描述该修改的内容：[README.md](README.md)、本仓库的其他文档，以及 `docs/` 中的截图。只有协作者可以编辑 Wiki，所以请在拉取请求中写明哪些 Wiki 页面需要修改。
4. 创建拉取请求并填写检查清单。

之后 GitHub 会对拉取请求运行检查和代码扫描。一个拉取请求会以恰好一个提交的形式进入 `main`，因此无论其分支包含多少个提交，统计表都只把它算作一个提交。每个合并的拉取请求都会成为一个拥有自己版本号的发布。维护者的修改也走同样的流程，通过拉取请求。

参与贡献即表示你同意你的贡献采用 [MIT 许可证](../../LICENSE)。
