<!-- translation: CONTRIBUTING.md e9b9f39391a80402 -->
# <a name="contributing"></a>Como contribuir

<!-- languages -->
[English](../../CONTRIBUTING.md) · [Eesti](../et/CONTRIBUTING.md) · [Русский](../ru/CONTRIBUTING.md) · [Español (Latinoamérica)](../es-419/CONTRIBUTING.md) · [Español (España)](../es/CONTRIBUTING.md) · [Français](../fr/CONTRIBUTING.md) · [Italiano](../it/CONTRIBUTING.md) · [日本語](../ja/CONTRIBUTING.md) · [한국어](../ko/CONTRIBUTING.md) · [Polski](../pl/CONTRIBUTING.md) · **Português** · [Deutsch](../de/CONTRIBUTING.md) · [Türkçe](../tr/CONTRIBUTING.md) · [Українська](../uk/CONTRIBUTING.md) · [简体中文](../zh-Hans/CONTRIBUTING.md) · [繁體中文](../zh-Hant/CONTRIBUTING.md)
<!-- /languages -->

> [!NOTE]
> Esta página foi traduzida do inglês com a ajuda de IA. A versão principal é a [versão em inglês](../../CONTRIBUTING.md); se houver diferenças, vale a versão em inglês. As correções são muito bem-vindas: [como ajudar](../../CONTRIBUTING.md#translations).

Obrigado por quereres ajudar com este mod! É um pequeno projeto de passatempo, por isso qualquer
relatório de erro, correção de tradução ou ideia é bem-vinda.

Segue o [Código de conduta](CODE_OF_CONDUCT.md) nas issues, nas discussões e nos pull requests.

## <a name="questions-and-help"></a>Perguntas e ajuda

Perguntas, ajuda e dicas vão para as [Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions),
não para as issues. A [wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-pt) tem perguntas
frequentes e uma página de resolução de problemas.

## <a name="reporting-bugs"></a>Comunicar erros

Abre uma issue com o formulário **Bug report** e indica:

- a versão do mod (aparece em cima à direita no menu) e a versão do jogo,
- o idioma em que o jogo está,
- o que fizeste, o que aconteceu e o que esperavas,
- as linhas `[ModMenu]` do log do jogo, se conseguires.

O log está em `%APPDATA%\Godot\app_userdata\Buckshot Roulette\logs\godot.log`. Só é escrito por
completo quando o jogo fecha, por isso sai primeiro do jogo.

> [!WARNING]
> O log do jogo pode conter o teu **nome no Steam e o teu Steam ID**. Cola só as linhas `[ModMenu]` e as
> linhas de erro, e remove tudo o que for pessoal antes de publicar.

Os problemas de segurança (por exemplo no instalador) **não** devem ser comunicados numa issue pública.
Consulta o [SECURITY.md](SECURITY.md).

## <a name="translations"></a>Traduções

O mod segue a definição de idioma do jogo e fala os 16 idiomas do jogo. As traduções não foram revistas
por falantes nativos, por isso as correções são muito bem-vindas.

- Correção pequena: abre uma issue com o formulário **Translation fix**.
- Alterações maiores: abre um pull request.

Todos os textos estão na tabela `STRINGS` no fim de
[`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd). Cada idioma usa o código de idioma próprio do
jogo (`EN`, `EE`, `RU`, `ES LATAM`, `ES`, `FR`, `IT`, `JA`, `KO`, `PL`, `PT`, `DE`, `TR`, `UA`, `ZHS`,
`ZHT`). Quando editares uma tradução:

- Mantém todas as chaves. O inglês (`EN`) é a referência.
- Deixa os marcadores exatamente como estão (`%d` para números, `%s` para texto).
- Mantém as quebras de linha `\n` onde o texto em inglês as tem, para que o menu mantenha o seu aspeto.
- Usa as palavras próprias do jogo onde existirem (munições reais e sem bala, o dealer, «Double or
  Nothing», o inversor). Põe o jogo no teu idioma e vê como ele diz estas coisas.
- Mantém o estilo em maiúsculas nos alfabetos que o têm, como faz o jogo.

O instalador tem a sua própria tabela, mais curta: [`setup/Strings.cs`](../../setup/Strings.cs), com os mesmos
códigos de idioma. Aplicam-se as mesmas regras, com `{0}` e `{1}` como marcadores. Os nomes dos menus do
Steam (*Gerir*, *Explorar ficheiros locais*) devem coincidir com o que o Steam mostra nesse idioma. Depois
de uma alteração, compila o instalador (ver abaixo) e vê a janela no teu idioma: abre-o com
`--lang <code>`, por exemplo `--lang PL`.

### <a name="the-documentation"></a>A documentação

O README, este ficheiro, o [SECURITY.md](SECURITY.md), o [ACCESSIBILITY.md](ACCESSIBILITY.md), o
[CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) e a wiki estão traduzidos nos mesmos 15 idiomas. As traduções
foram feitas com ajuda de IA, e o inglês continua a ser a versão principal. As traduções do repositório
estão em [`translations/`](../../translations), uma pasta por idioma (`et`, `ru`, `es-419`, `es`, `fr`, `it`,
`ja`, `ko`, `pl`, `pt`, `de`, `tr`, `uk`, `zh-Hans`, `zh-Hant`), com os mesmos nomes de ficheiro que em
inglês. As páginas da wiki de um idioma terminam com o seu código, por exemplo `FAQ-pt`.

- Corrige uma tradução com um pull request que altere só esse ficheiro ou, para a wiki, com o formulário
  **Translation fix**.
- Deixa a primeira linha (`<!-- translation: ... -->`), a barra de idiomas e as ligações como estão.
- A primeira linha contém uma soma de verificação do texto em inglês a partir do qual a tradução foi
  feita. Quando o texto em inglês muda, a verificação abaixo falha até as traduções também serem
  atualizadas, por isso não podem ficar para trás. Se alterares um documento em inglês, menciona-o no teu
  pull request; não tens de o traduzir tu.
- As issues, as discussões e os pull requests podem ser escritos no teu próprio idioma.

## <a name="code"></a>Código

- Todo o mod é um único ficheiro GDScript para o motor Godot 4.1 do jogo:
  [`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd).
- Usa tabulações para a indentação, como o resto do ficheiro.
- Os comentários do código, as linhas do log, as mensagens de commit e a documentação estão em
  **inglês**.
- Só um jogador. Não serão aceites funcionalidades que deem vantagem no multijogador ou enviem pontuações
  com batota. Tudo o que mostre mais do que a ajuda de memória ou altere as regras (trapaças e mods) tem de
  bloquear a classificação e as conquistas do Steam nessa partida.

### <a name="testing"></a>Testes

Todas as verificações automáticas correm com um único comando, na pasta do repositório:

```powershell
powershell -ExecutionPolicy Bypass -File .github\check.ps1
```

Demora cerca de um minuto e termina com «All good» ou diz que verificações falharam:

- **Repositório:** só ficheiros do mod dos tipos permitidos (nunca dados do jogo), nenhum Steam ID, pasta
  de utilizador do Windows ou endereço de e-mail privado em nenhum ficheiro, scripts em ASCII puro, os
  finais de linha corretos.
- **Versões:** `VERSION` no mod coincide com o README, o formulário de erros e o SECURITY.md.
- **Scripts de PowerShell:** o [PSScriptAnalyzer](https://github.com/PowerShell/PSScriptAnalyzer) não
  encontra avisos nem erros.
- **Script do mod:** compila no Godot 4.1.1, o motor do jogo, e os seus textos estão completos nos 16
  idiomas, com os mesmos marcadores que o inglês.
- **Instalador:** compila, e os seus textos estão completos nos 16 idiomas.
- **Instaladores:** o [`.github/tests/installer_test.ps1`](../../.github/tests/installer_test.ps1) instala,
  atualiza e remove o mod com o `install.ps1`, os dois ficheiros .bat e o instalador em pastas de jogo
  falsas na pasta temporária, e experimenta os ataques com ligações do [SECURITY.md](SECURITY.md) nos dois
  instaladores.
- **README:** a tabela de estatísticas coincide com `.github\project-stats.ps1 -Markdown`.
- **Traduções:** cada idioma tem os cinco documentos traduzidos, cada um feito a partir do texto atual em
  inglês (a soma de verificação na sua primeira linha), e as barras de idiomas ligam a todos. Negrito e itálico devem aparecer no GitHub em todos os documentos, também ao lado de texto em coreano, japonês ou chinês.

A primeira execução transfere o Godot 4.1.1 e o PSScriptAnalyzer 1.25.0 nestas versões fixas (as suas
somas são verificadas) para `%LOCALAPPDATA%\buckshot-modmenu-check`. O teu jogo e as tuas definições do
mod não são tocados. `-Step build,installers` corre só algumas verificações (os nomes estão no script).

O GitHub corre as mesmas verificações em cada push e pull request
([`.github/workflows/check.yml`](../../.github/workflows/check.yml)); o resultado aparece junto ao commit.

Depois corre o `install.bat` e testa a alteração no jogo.

### <a name="the-setup"></a>O instalador

O instalador gráfico é o [`setup/Setup.cs`](../../setup/Setup.cs) com os seus textos em
[`setup/Strings.cs`](../../setup/Strings.cs), um programa Windows Forms em C# 5 que o compilador do .NET
Framework 4 de qualquer Windows 10 e 11 consegue compilar, por isso não é preciso nenhum SDK nem
transferência:

```powershell
powershell -ExecutionPolicy Bypass -File setup\build.ps1
```

Isto escreve `setup\bin\buckshot-roulette-modmenu-vX.Y.Z-setup.exe` (com o ficheiro do mod dentro, a
versão tirada de `VERSION` no mod) e mostra a sua soma SHA256. `setup\bin` não é enviado para o
repositório.

As operações de ficheiros dos dois instaladores são um único pedaço de código: o bloco C#
(`$ModFilesCode`) em [`install.ps1`](../../install.ps1), que o `install.ps1` carrega com `Add-Type` e o
`build.ps1` compila no instalador. Altera a instalação e a remoção só aí, mantém-no em C# 5 e ASCII, e
respeita as suas regras (ver [SECURITY.md](SECURITY.md)): pastas mantidas abertas, ficheiros abertos em
relação a elas, ligações recusadas, nada escrito num ficheiro existente. O instalador também pode correr
sem janela (`--install` ou `--uninstall`, opcionalmente com `--path "<game folder>"`), o que é prático
para o testar numa cópia da pasta do jogo. `--lang <code>` abre a janela num dos 16 idiomas em vez do
detetado (código do jogo como `DE` ou `ES LATAM`, ou um nome do Windows como `pt-BR`).

## <a name="no-game-data"></a>Nada de dados do jogo

> [!IMPORTANT]
> Este repositório nunca pode conter dados do jogo: nem ficheiros do jogo, nem scripts ou cenas
> extraídos, nem modelos, texturas, sons ou tipos de letra. Os pull requests que acrescentem alguma coisa
> disto serão fechados. Aqui só cabem o código do mod, o instalador e a documentação.

## Pull requests

1. Faz um fork do repositório e cria um ramo.
2. Faz a tua alteração e testa-a como descrito acima (`.github\check.ps1` e no jogo).
3. Atualiza tudo o que descreve a alteração: o [README.md](README.md), os outros documentos deste
   repositório e as capturas de ecrã em `docs/`. Só os colaboradores podem editar a wiki, por isso indica
   no teu pull request as páginas da wiki que precisam de alterações.
4. Abre um pull request e preenche a lista de verificação.

Depois, o GitHub corre as verificações e a sua análise de código no pull request. Um pull request entra
no `main` como exatamente um commit, por isso a tabela de estatísticas do seu ramo conta-o como um commit,
tenha ele quantos tiver. Cada pull request integrado torna-se um release com o seu próprio número de
versão. As alterações do responsável seguem o mesmo caminho, através de um pull request.

Ao contribuir, aceitas que a tua contribuição fica sob a [licença MIT](../../LICENSE).
