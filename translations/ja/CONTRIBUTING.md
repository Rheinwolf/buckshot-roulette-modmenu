<!-- translation: CONTRIBUTING.md e9b9f39391a80402 -->
# <a name="contributing"></a>貢献する

<!-- languages -->
[English](../../CONTRIBUTING.md) · [Eesti](../et/CONTRIBUTING.md) · [Русский](../ru/CONTRIBUTING.md) · [Español (Latinoamérica)](../es-419/CONTRIBUTING.md) · [Español (España)](../es/CONTRIBUTING.md) · [Français](../fr/CONTRIBUTING.md) · [Italiano](../it/CONTRIBUTING.md) · **日本語** · [한국어](../ko/CONTRIBUTING.md) · [Polski](../pl/CONTRIBUTING.md) · [Português](../pt/CONTRIBUTING.md) · [Deutsch](../de/CONTRIBUTING.md) · [Türkçe](../tr/CONTRIBUTING.md) · [Українська](../uk/CONTRIBUTING.md) · [简体中文](../zh-Hans/CONTRIBUTING.md) · [繁體中文](../zh-Hant/CONTRIBUTING.md)
<!-- /languages -->

> [!NOTE]
> このページはAIの助けを借りて英語から翻訳されました。基準は[英語版](../../CONTRIBUTING.md)で、内容が異なる場合は英語版が優先されます。修正はいつでも歓迎です：[協力する方法](../../CONTRIBUTING.md#translations)。

この MOD を手伝おうと思ってくれてありがとうございます! 小さな趣味のプロジェクトなので、バグ報告、翻訳の修正、アイデアはどれも大歓迎です。

Issue、ディスカッション、プルリクエストでは [行動規範](CODE_OF_CONDUCT.md) を守ってください。

## <a name="questions-and-help"></a>質問とヘルプ

質問、ヘルプ、ヒントは Issue ではなく [Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions) へどうぞ。[Wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-ja) には FAQ とトラブルシューティングのページがあります。

## <a name="reporting-bugs"></a>バグの報告

**Bug report** フォームで Issue を作成し、次のことを書いてください:

- MOD のバージョン(メニューの右上に表示)とゲームのバージョン、
- ゲームの言語設定、
- 何をして、何が起き、何を期待していたか、
- 可能であれば、ゲームのログの `[ModMenu]` の行。

ログは `%APPDATA%\Godot\app_userdata\Buckshot Roulette\logs\godot.log` にあります。ゲームを閉じたときに初めて全部書き出されるので、先にゲームを終了してください。

> [!WARNING]
> ゲームのログには **Steam の名前と Steam ID** が含まれていることがあります。`[ModMenu]` の行とエラーの行だけを貼り、投稿する前に個人的な情報はすべて消してください。

セキュリティの問題(たとえばインストーラーの問題)は、公開の Issue で報告**しないでください**。[SECURITY.md](SECURITY.md) を参照してください。

## <a name="translations"></a>翻訳

MOD はゲームの言語設定に従い、ゲームの 16 言語すべてに対応しています。翻訳はネイティブスピーカーの確認を受けていないので、修正は大歓迎です。

- 小さな修正: **Translation fix** フォームで Issue を作成してください。
- 大きな変更: プルリクエストを作成してください。

すべての文言は [`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd) の末尾にある `STRINGS` テーブルにあります。各言語はゲーム自身の言語コードを使います(`EN`、`EE`、`RU`、`ES LATAM`、`ES`、`FR`、`IT`、`JA`、`KO`、`PL`、`PT`、`DE`、`TR`、`UA`、`ZHS`、`ZHT`)。翻訳を変更するときは:

- すべてのキーを残してください。英語(`EN`)が基準です。
- プレースホルダーはそのまま残してください(数字は `%d`、文字列は `%s`)。
- メニューのレイアウトを保つため、英語の文に `\n` の改行がある所では改行を残してください。
- ゲーム自身の言葉があればそれを使ってください(実弾と空包、ディーラー、「Double or Nothing」、インバーター)。ゲームを自分の言語にして、それらがどう呼ばれているか確認してください。
- ゲームと同じように、大文字で書かれている表記は大文字のスタイルを保ってください。

インストーラーには、同じ言語コードを使う独自の短いテーブルがあります: [`setup/Strings.cs`](../../setup/Strings.cs)。同じルールが適用され、プレースホルダーは `{0}` と `{1}` です。Steam のメニュー名(*管理*、*ローカルファイルを閲覧*)は、その言語で Steam が表示するものと一致させてください。変更後はインストーラーをビルドし(下記参照)、自分の言語でウィンドウを確認してください: `--lang <code>` を付けて起動します。たとえば `--lang PL` です。

### <a name="the-documentation"></a>ドキュメント

README、このファイル、[SECURITY.md](SECURITY.md)、[ACCESSIBILITY.md](ACCESSIBILITY.md)、[CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)、Wiki は同じ 15 言語に翻訳されています。翻訳は AI の助けを借りて作られ、英語が引き続きメインの版です。リポジトリの翻訳は [`translations/`](../../translations) にあり、言語ごとに 1 つのフォルダー(`et`、`ru`、`es-419`、`es`、`fr`、`it`、`ja`、`ko`、`pl`、`pt`、`de`、`tr`、`uk`、`zh-Hans`、`zh-Hant`)で、ファイル名は英語と同じです。各言語の Wiki ページは末尾にその言語のコードが付きます。たとえば `FAQ-ja` です。

- 翻訳は、そのファイルだけを変更するプルリクエストで修正してください。Wiki の場合は **Translation fix** フォームを使ってください。
- 1 行目(`<!-- translation: ... -->`)、言語バー、リンクはそのままにしてください。
- 1 行目には、翻訳の元になった英語の文のチェックサムが入っています。英語の文が変わると、翻訳も更新されるまで下のチェックが失敗するので、翻訳が古いまま残ることはありません。英語のドキュメントを変更した場合は、プルリクエストでそのことを書いてください。自分で翻訳する必要はありません。
- Issue、ディスカッション、プルリクエストは自分の言語で書いて構いません。

## <a name="code"></a>コード

- MOD 全体は、ゲームの Godot 4.1 エンジン向けの 1 つの GDScript ファイルです: [`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd)。
- ファイルの他の部分と同じように、インデントにはタブを使ってください。
- コードのコメント、ログの行、コミットメッセージ、ドキュメントは **英語** です。
- シングルプレイ専用です。マルチプレイで有利になる機能や、不正なスコアを送信する機能は受け付けません。記憶サポート以上の情報を見せるもの、またはルールを変えるもの(チートと MOD)は、そのランのリーダーボードと Steam 実績をブロックしなければなりません。

### <a name="testing"></a>テスト

すべての自動チェックは、リポジトリのフォルダーで 1 つのコマンドで実行できます:

```powershell
powershell -ExecutionPolicy Bypass -File .github\check.ps1
```

約 1 分かかり、「All good」で終わるか、失敗したチェックの名前を表示します:

- **リポジトリ:** 許可された種類の MOD ファイルだけ(ゲームデータは決して含まない)、どのファイルにも Steam ID、Windows のユーザーフォルダー、個人のメールアドレスがない、スクリプトは純粋な ASCII、改行コードが正しい。
- **バージョン:** MOD の `VERSION` が README、バグ報告フォーム、SECURITY.md と一致する。
- **PowerShell スクリプト:** [PSScriptAnalyzer](https://github.com/PowerShell/PSScriptAnalyzer) が警告もエラーも見つけない。
- **MOD スクリプト:** ゲームのエンジンである Godot 4.1.1 でコンパイルでき、文言が 16 言語すべてで揃っていて、英語と同じプレースホルダーを使っている。
- **インストーラー:** ビルドでき、文言が 16 言語すべてで揃っている。
- **インストーラー類:** [`.github/tests/installer_test.ps1`](../../.github/tests/installer_test.ps1) が、一時フォルダー内の偽のゲームフォルダーで、`install.ps1`、2 つの .bat ファイル、インストーラーを使って MOD のインストール、更新、削除を行い、[SECURITY.md](SECURITY.md) のリンク攻撃を両方のインストーラーに対して試す。
- **README:** 統計表が `.github\project-stats.ps1 -Markdown` と一致する。
- **翻訳:** どの言語にも 5 つの翻訳ドキュメントがすべてあり、それぞれ現在の英語の文から作られていて(1 行目のチェックサム)、言語バーがそれらをすべてつないでいる。太字と斜体は、韓国語・日本語・中国語の文章の隣でも、すべてのドキュメントで GitHub 上に正しく表示される。

初回の実行では、Godot 4.1.1 と PSScriptAnalyzer 1.25.0 をこの固定バージョンで(チェックサムを確認して)`%LOCALAPPDATA%\buckshot-modmenu-check` にダウンロードします。ゲームと MOD の設定には触れません。`-Step build,installers` で一部のチェックだけを実行できます(名前はスクリプト内にあります)。

GitHub はプッシュとプルリクエストのたびに同じチェックを実行し([`.github/workflows/check.yml`](../../.github/workflows/check.yml))、結果はコミットの横に表示されます。

その後 `install.bat` を実行し、ゲーム内で変更を確認してください。

### <a name="the-setup"></a>インストーラー

グラフィカルなインストーラーは [`setup/Setup.cs`](../../setup/Setup.cs) で、文言は [`setup/Strings.cs`](../../setup/Strings.cs) にあります。Windows 10 と 11 に標準で入っている .NET Framework 4 のコンパイラーでビルドできる C# 5 の Windows Forms プログラムなので、SDK もダウンロードも不要です:

```powershell
powershell -ExecutionPolicy Bypass -File setup\build.ps1
```

これにより `setup\bin\buckshot-roulette-modmenu-vX.Y.Z-setup.exe` が作られ(MOD ファイルを内蔵し、バージョンは MOD の `VERSION` から取得)、その SHA256 チェックサムが表示されます。`setup\bin` はコミットされません。

両方のインストーラーのファイル操作は 1 つのコードです: [`install.ps1`](../../install.ps1) 内の C# ブロック(`$ModFilesCode`)で、`install.ps1` は `Add-Type` でこれを読み込み、`build.ps1` はこれをインストーラーにコンパイルします。インストールと削除の変更はここだけで行い、C# 5 と ASCII を守り、そのルールに従ってください([SECURITY.md](SECURITY.md) を参照): フォルダーは開いたままにする、ファイルはそれを基準に開く、リンクは拒否する、既存のファイルには何も書き込まない。インストーラーはウィンドウなしでも動きます(`--install` または `--uninstall`、必要なら `--path "<game folder>"` を付けて)。ゲームフォルダーのコピーで試すのに便利です。`--lang <code>` を付けると、検出された言語の代わりに 16 言語のいずれかでウィンドウが開きます(`DE` や `ES LATAM` のようなゲームのコード、または `pt-BR` のような Windows の名前)。

## <a name="no-game-data"></a>ゲームデータは入れない

> [!IMPORTANT]
> このリポジトリには決してゲームデータを入れてはいけません: ゲームのファイル、抽出したスクリプトやシーン、モデル、テクスチャ、サウンド、フォントは一切不可です。これらを追加するプルリクエストは閉じられます。ここに置けるのは MOD のコード、インストーラー、ドキュメントだけです。

## <a name="pull-requests"></a>プルリクエスト

1. リポジトリをフォークし、ブランチを作成します。
2. 変更を行い、上で説明したようにテストします(`.github\check.ps1` とゲーム内)。
3. 変更を説明するものをすべて更新します: [README.md](README.md)、このリポジトリの他のドキュメント、`docs/` のスクリーンショット。Wiki を編集できるのはコラボレーターだけなので、変更が必要な Wiki ページをプルリクエストに書いてください。
4. プルリクエストを作成し、チェックリストを埋めます。

その後 GitHub がプルリクエストに対してチェックとコードスキャンを実行します。プルリクエストはちょうど 1 つのコミットとして `main` に入るので、そのブランチの統計表では、含まれるコミット数に関係なく 1 コミットとして数えられます。マージされたプルリクエストはすべて、独自のバージョン番号を持つリリースになります。メンテナーの変更も同じ道をたどり、プルリクエストを通ります。

貢献することで、あなたの貢献が [MIT ライセンス](../../LICENSE) の下にあることに同意したものとみなされます。
