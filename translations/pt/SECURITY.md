<!-- translation: SECURITY.md 057e8438e2643025 -->
# <a name="security-policy"></a>Política de segurança

<!-- languages -->
[English](../../SECURITY.md) · [Eesti](../et/SECURITY.md) · [Русский](../ru/SECURITY.md) · [Español (Latinoamérica)](../es-419/SECURITY.md) · [Español (España)](../es/SECURITY.md) · [Français](../fr/SECURITY.md) · [Italiano](../it/SECURITY.md) · [日本語](../ja/SECURITY.md) · [한국어](../ko/SECURITY.md) · [Polski](../pl/SECURITY.md) · **Português** · [Deutsch](../de/SECURITY.md) · [Türkçe](../tr/SECURITY.md) · [Українська](../uk/SECURITY.md) · [简体中文](../zh-Hans/SECURITY.md) · [繁體中文](../zh-Hant/SECURITY.md)
<!-- /languages -->

> [!NOTE]
> Esta página foi traduzida do inglês com a ajuda de IA. A versão principal é a [versão em inglês](../../SECURITY.md); se houver diferenças, vale a versão em inglês. As correções são muito bem-vindas: [como ajudar](../../CONTRIBUTING.md#translations).

## <a name="supported-versions"></a>Versões suportadas

Só a versão mais recente recebe correções.

| Versão | Suportada |
|---|---|
| 1.7.x | sim |
| anteriores | não, atualiza por favor |

## <a name="known-problems-in-older-versions"></a>Problemas conhecidos em versões anteriores

Todas as versões desde a primeira continuam no GitHub com o seu release, para que a história fique
completa. Essas versões têm problemas de segurança conhecidos nos seus instaladores, e as suas notas de
lançamento têm um aviso no topo. Usa sempre o [release mais recente](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest).

| Problema | Versões | Corrigido em |
|---|---|---|
| O instalador não verifica ligações: uma ligação simbólica, uma junção (junction) ou uma ligação física na pasta do jogo pode levá-lo a escrever ou apagar ficheiros noutro lugar (CWE-59) | 0.9.9 a 1.6.1 | 1.6.2 (em parte), 1.6.6 |
| O log de depuração (desligado por predefinição) pode mostrar o nome de utilizador do Windows em caminhos fora de `C:\Users` (CWE-532) | 1.5.0 a 1.6.1 | 1.6.2 |
| Os instaladores só verificam as ligações pelo caminho: uma ligação trocada entre a verificação e a escrita, uma ligação física ou uma ligação acima da pasta do jogo continuam a funcionar (CWE-59, CWE-61, CWE-367) | 1.6.2 a 1.6.5 | 1.6.6 |
| O instalador carrega DLL do Windows a partir da pasta onde foi iniciado, por isso uma DLL colocada ao lado é executada (CWE-427) | 1.6.2 a 1.6.5 | 1.6.6 |
| Os caminhos do registo do Windows e dos ficheiros do Steam são usados sem verificação, por isso um valor colocado poderia, por exemplo, levar o Windows a iniciar sessão numa partilha de rede (CWE-22) | 0.9.9 a 1.6.7 | 1.6.8 |

A análise de código do GitHub apontou-os (alertas #2 a #10, #13, #14 e #17). O próprio mod, dentro do
jogo, nunca foi afetado.

## <a name="what-counts-as-a-security-problem"></a>O que conta como problema de segurança

O mod é um ficheiro GDScript que o jogo carrega ao arrancar. Corre com as mesmas permissões que o próprio
jogo. Os instaladores escrevem o `override.cfg` e o ficheiro do mod na pasta do jogo: o `install.ps1` (do
zip) e o exe do instalador (`setup/Setup.cs`), que leva o ficheiro do mod dentro. Ambos executam o mesmo
código de ficheiros: o bloco C# do `install.ps1`, que a compilação do instalador inclui. Nenhum deles
transfere nada.

O exe do instalador não está assinado. Cada release indica a soma de verificação SHA256 do exe e do zip,
para que possas verificar que a tua transferência é a que foi compilada a partir deste repositório.

Os instaladores correm muitas vezes como administrador, e as bibliotecas do Steam muitas vezes podem ser
escritas por qualquer utilizador do PC. Por isso, ninguém que consiga escrever na pasta do jogo pode
conseguir redirecionar os instaladores para outros ficheiros:

- A pasta do jogo, `mods` e a pasta das definições são abertas uma vez e mantidas abertas enquanto o
  instalador trabalha, por isso não podem ser renomeadas nem trocadas por uma ligação entretanto. Cada
  ficheiro é aberto em relação a elas, por isso nenhum caminho é resolvido duas vezes.
- As ligações são recusadas: ligações simbólicas, junções e ligações físicas, verificadas no próprio
  ficheiro aberto.
- Nada é escrito num ficheiro existente. O conteúdo novo vai para um ficheiro novo que depois fica com o
  nome, por isso mesmo um ficheiro trocado no último momento é substituído, nunca escrito através dele.
- O `override.cfg` recebe o caminho real da pasta do jogo, sem qualquer ligação.
- Se uma pasta no caminho para as definições do mod for uma ligação, o desinstalador deixa as definições
  em paz.
- Os caminhos que vêm de fora dos instaladores (a pasta do Steam no registo do Windows, a lista de
  bibliotecas do Steam, o nome da pasta do jogo no manifesto do Steam, `--path`) só são usados se forem
  caminhos absolutos simples: sem partes `..`, sem caminhos de dispositivo como `\\?\`, e pastas do Steam
  só numa unidade local. Assim, um valor estragado ou colocado não pode mandar os instaladores para outro
  lado, nem levar o Windows a iniciar sessão numa partilha de rede.
- O instalador carrega as DLL do Windows só a partir de `System32`, nunca da pasta para onde foi
  transferido.

O log de depuração oculta os Steam ID e o nome de utilizador do Windows onde quer que apareça como nome de
pasta num caminho.

Estas proteções chegaram na 1.6.2 e na 1.6.6, e as verificações de caminhos na 1.6.8, sempre depois de a
análise de código do GitHub ter apontado os pontos fracos.
Cada ataque que a análise descreveu está reproduzido num teste
([`.github/tests/installer_test.ps1`](../../.github/tests/installer_test.ps1)) que corre contra ambos os
instaladores em cada push.

Comunica, por exemplo:

- um instalador (`install.ps1` ou o exe do instalador) que escreva, apague ou substitua ficheiros fora da
  pasta do jogo ou do próprio ficheiro de definições do mod,
- o mod ou o instalador a executar código ou a carregar ficheiros de sítios de onde não devia,
- qualquer coisa que possa expor dados pessoais, como o teu nome no Steam ou o teu Steam ID.

Não são problemas de segurança (para isso usa uma issue normal ou as Discussions):

- erros, falhas ou números errados no mod,
- formas de fazer batota no próprio jogo. O mod só funciona em um jogador e bloqueia a classificação e as
  conquistas do Steam numa partida em que uma trapaça ou um mod esteve ligado.

## <a name="how-to-report"></a>Como comunicar

**Não abras uma issue pública** para problemas de segurança.

Em vez disso, comunica-o em privado através do GitHub:
[**Report a vulnerability**](https://github.com/Rheinwolf/buckshot-roulette-modmenu/security/advisories/new)
(separador Security, depois «Report a vulnerability»).

Inclui o que encontraste, como o reproduzir e que versão usaste. É um projeto de passatempo, por isso não
há um tempo de resposta fixo, mas as comunicações serão vistas o mais depressa possível. Podes escrever em
português.
