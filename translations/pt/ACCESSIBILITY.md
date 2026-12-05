<!-- translation: ACCESSIBILITY.md 56eb904186100bcd -->
# <a name="accessibility"></a>Acessibilidade

<!-- languages -->
[English](../../ACCESSIBILITY.md) · [Eesti](../et/ACCESSIBILITY.md) · [Русский](../ru/ACCESSIBILITY.md) · [Español (Latinoamérica)](../es-419/ACCESSIBILITY.md) · [Español (España)](../es/ACCESSIBILITY.md) · [Français](../fr/ACCESSIBILITY.md) · [Italiano](../it/ACCESSIBILITY.md) · [日本語](../ja/ACCESSIBILITY.md) · [한국어](../ko/ACCESSIBILITY.md) · [Polski](../pl/ACCESSIBILITY.md) · **Português** · [Deutsch](../de/ACCESSIBILITY.md) · [Türkçe](../tr/ACCESSIBILITY.md) · [Українська](../uk/ACCESSIBILITY.md) · [简体中文](../zh-Hans/ACCESSIBILITY.md) · [繁體中文](../zh-Hant/ACCESSIBILITY.md)
<!-- /languages -->

> [!NOTE]
> Esta página foi traduzida do inglês com a ajuda de IA. A versão principal é a [versão em inglês](../../ACCESSIBILITY.md); se houver diferenças, vale a versão em inglês. As correções são muito bem-vindas: [como ajudar](../../CONTRIBUTING.md#translations).

Este mod deve poder ser usado pelo maior número possível de jogadores. Esta página descreve o que ele
suporta hoje, quais são os seus limites conhecidos e como comunicar uma barreira.

## <a name="what-the-mod-does"></a>O que o mod faz

- **Texto, não só cor:** a ajuda de memória mostra os números como texto («REAIS 3», «SEM BALA 2»), e o
  estado da classificação está escrito («CLASSIFICAÇÃO: SIM / NÃO»), não só indicado por uma cor.
- **Forma, não só cor:** na fila de munições, uma munição que não viste é um contorno cinzento oco, e uma
  munição que conheces é um bloco cheio com base de latão. Assim, as munições conhecidas e as
  desconhecidas também se distinguem pela forma.
- **Modo para daltónicos:** se a opção para daltónicos do próprio jogo estiver ligada, as munições usam as
  cores do jogo para daltónicos (branco = real, cinzento-escuro = sem bala).
- **Painel calmo:** os números e a fila de munições ficam no ecrã durante toda a partida, também entre duas
  cargas («REAIS 0 SEM BALA 0»), em vez de aparecerem e desaparecerem.
- **Painel grande:** a opção «Painel grande» duplica o tamanho do painel de munição.
- **Painéis móveis:** no separador ECRÃ da página de gráficos, o painel de munição e o contador de FPS
  podem ser colocados, cada um, em qualquer canto ou em cima ou em baixo ao centro, por exemplo onde se
  vejam melhor ou onde não tapem nada. Se ambos partilharem o mesmo lugar, o contador de FPS fica por cima
  do painel de munição em vez de o tapar.
- **Página de gráficos:** o filtro retrô do jogo (a sua redução de cores) pode ser desligado para
  gradientes de cor suaves, e qualquer resolução 3D diferente de *Original* também desenha os textos e os
  menus à resolução da janela, por isso a letra pixelizada fica com contornos mais nítidos. Qualquer valor
  pode ser alcançado só com o botão esquerdo do rato, porque os valores se repetem em círculo. O clique
  direito (valor anterior) é apenas um atalho.
- **Brilho e nitidez:** no separador ECRÃ da página de gráficos, a cena 3D pode ficar mais clara (até
  200 %) ou mais escura (até 50 %), por exemplo se as salas escuras do jogo forem difíceis de ver ou as
  cenas claras forem desconfortáveis. A nitidez torna os contornos e as texturas da cena 3D mais
  definidos. Nenhuma das duas altera os menus e os textos.
- **Separadores sem deslocar:** as páginas de gráficos, trapaças e mods estão divididas em separadores
  (por exemplo QUALIDADE, DETALHES, ECRÃ), por isso cada definição cabe no ecrã sem deslocar. Os
  separadores mudam-se com um clique esquerdo, e uma estrela (\*) junto ao nome de um separador mostra que
  uma definição nele foi alterada, como sinal e não só como cor.
- **Um jogo à tua medida:** se o jogo for difícil, rápido ou stressante demais, as trapaças e os mods
  podem torná-lo mais suave: *ordem das munições* tira a necessidade de contar e memorizar,
  *invulnerável*, *repor vidas* ou mais vidas (página de mods) tiram a pressão. Só custam a entrada na
  classificação e as conquistas do Steam dessa partida. Ao contrário, *o dealer sabe tudo* torna-o mais
  difícil.
- **Menos calor e ruído das ventoinhas:** o limite de FPS limita a taxa de fotogramas, o que pode tornar o
  PC mais silencioso.
- **Regresso seguro da beta dos gráficos:** o limite de render beta avisa na própria página que o MSAA e o
  TAA devem ser desligados antes. Se mesmo assim o jogo não terminar corretamente com a beta ligada, o
  arranque seguinte volta aos 2x do motor, para que o jogo e o menu continuem acessíveis.
- **16 idiomas:** o mod segue automaticamente a definição de idioma do jogo.
- **As definições ficam guardadas** entre sessões de jogo, por isso só configuras tudo uma vez.
- **Sem cliques acidentais:** enquanto o menu está aberto, o jogo não recebe qualquer entrada. A única ação
  com tempo é o clique de confirmação para a primeira trapaça ou o primeiro mod numa partida limpa (um
  segundo clique dentro de 4 segundos), que protege contra ligá-los por engano.

## <a name="the-setup"></a>O instalador

- **Teclado:** **Tab** passa de botão em botão, **Enter** inicia a ação principal (Instalar, Atualizar,
  Iniciar o jogo) e **Esc** fecha a janela ou cancela a pergunta de remoção. O botão com o foco tem um
  contorno visível.
- **Leitores de ecrã:** cada botão anuncia-se como botão com o seu nome, o cartão da pasta é lido como
  «Pasta do jogo: ...» e o cartão de estado diz o seu título e o seu texto. Isto foi verificado através da
  interface de acessibilidade do Windows (MSAA) que o NVDA e o Narrador usam, mas ainda não numa sessão
  real com um leitor de ecrã, por isso os comentários são bem-vindos.
- **Não só cor:** cada estado tem, junto à sua marca colorida, um título em palavras («Jogo encontrado.
  Pronto para instalar.», «Sem permissão de escrita na pasta do jogo.»).
- **Escala:** a janela segue a escala de ecrã do Windows e desenha-se na resolução própria do ecrã, por
  isso o texto fica nítido.
- **16 idiomas:** o instalador abre no idioma do jogo (ou no idioma do Windows, se o jogo ainda não tiver
  sido iniciado). O botão de idioma em cima à direita muda-o com o rato ou com o teclado (chegar lá com
  Tab, depois Enter e as setas). Os textos longos passam para a linha seguinte e a janela cresce para os
  acolher, por isso nada é cortado em nenhum idioma.
- Se o instalador não funcionar contigo, o `install.bat` do zip faz o mesmo numa janela de consola.

## <a name="supported-environment"></a>Ambiente suportado

- Buckshot Roulette V2.2.0, versão Steam, no Windows.
- Rato e teclado.

## <a name="known-limitations"></a>Limitações conhecidas

- **É preciso um rato para o menu.** F1 abre e fecha o menu, mas as opções só podem ser alteradas com um
  clique do rato. Ainda não há navegação por teclado ou comando dentro do menu.
- **F1 não pode ser trocado** por outra tecla.
- **Letra pixelizada pequena.** O mod usa a letra pixelizada do jogo, pensada para a resolução de 960×540
  do jogo. O próprio menu não pode ser aumentado, só o painel de munição (com «Painel grande»). Uma
  resolução 3D mais alta na página de gráficos torna a letra mais nítida, mas não maior.
- **Cores na fila de munições.** As munições conhecidas (todas com *ordem das munições*; caso contrário,
  as que viste com o telemóvel descartável ou a lupa) aparecem como blocos vermelhos (real) e azuis (sem
  bala), com uma marca amarela por baixo da munição na câmara. A fila ainda não tem alternativa em texto;
  os números por cima dela são uma.
- **Sem suporte para leitores de ecrã.** O próprio jogo não expõe a sua interface aos leitores de ecrã, e
  o mod também não consegue.

## <a name="report-a-barrier"></a>Comunicar uma barreira

Se alguma coisa no mod for difícil ou impossível de usar para ti, abre uma issue com o formulário
[**Accessibility barrier**](https://github.com/Rheinwolf/buckshot-roulette-modmenu/issues/new?template=accessibility.yml)
ou inicia um tópico nas
[Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions). Descreve o que
tentaste fazer, o que te impediu e, se quiseres, o que te ajudaria. Podes escrever em português.
