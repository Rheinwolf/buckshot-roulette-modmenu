<!-- translation: README.md ffa1faeddd32051d -->
# <a name="buckshot-roulette--mod-menu"></a>Buckshot Roulette – menu de mods

<!-- languages -->
[English](../../README.md) · [Eesti](../et/README.md) · [Русский](../ru/README.md) · [Español (Latinoamérica)](../es-419/README.md) · [Español (España)](../es/README.md) · [Français](../fr/README.md) · [Italiano](../it/README.md) · [日本語](../ja/README.md) · [한국어](../ko/README.md) · [Polski](../pl/README.md) · **Português** · [Deutsch](../de/README.md) · [Türkçe](../tr/README.md) · [Українська](../uk/README.md) · [简体中文](../zh-Hans/README.md) · [繁體中文](../zh-Hant/README.md)
<!-- /languages -->

> [!NOTE]
> Esta página foi traduzida do inglês com a ajuda de IA. A versão principal é a [versão em inglês](../../README.md); se houver diferenças, vale a versão em inglês. As correções são muito bem-vindas: [como ajudar](../../CONTRIBUTING.md#translations).

> [!IMPORTANT]
> **Mod não oficial de fã, feito por [Rheinwolf](https://github.com/Rheinwolf).** **Não** sou o programador do Buckshot Roulette, apenas um modder por passatempo.
> O Buckshot Roulette é um jogo de **Mike Klubnika** (editora: **CRITICAL REFLEX**). Este projeto não está
> associado a eles nem tem o seu apoio.
>
> **Este repositório não contém dados do jogo:** nem ficheiros do jogo, nem scripts extraídos, nem
> modelos, texturas ou sons. Contém apenas o script do mod e os seus instaladores (mais capturas de ecrã do
> jogo em `docs/`). Precisas da tua própria cópia do jogo, comprada legalmente.

Um pequeno menu de mods para o Buckshot Roulette (versão Steam). Carrega em **F1** para o abrir. No menu
principal do jogo, a linha com a versão do jogo em baixo à esquerda mostra que o mod está carregado, por
exemplo `V2.2.0 (STEAM) - VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)`. Da primeira vez que abres o menu, passa
uma breve introdução:

![Introdução](../../docs/intro.png)

![Menu de mods](../../docs/menu.png)

## <a name="what-the-engine-can-do"></a>O que o motor consegue fazer

O próprio motor do jogo, com as definições gráficas do mod no máximo e renderizado a
**15360×8640 (16K)**. Nem uma única textura ou modelo novo: só o que vem com o jogo instalado.

[![A mesa do dealer, renderizada a 15360x8640 e reduzida para 3840x2160](../../docs/render-table-4k.jpg)](../../docs/render-table-4k.jpg)

![Esquerda: a imagem própria do jogo a 960x540. Direita: a mesma vista, renderizada a 15360x8640](../../docs/render-compare.jpg)

![A cara do dealer: 192x108 píxeis no original, 3072x1728 píxeis com o mod](../../docs/render-zoom.jpg)

<details>
<summary>Mais renders</summary>

![A vista do jogador sobre a mesa](../../docs/render-player-view.jpg)

![A vista do jogador: original e mod lado a lado](../../docs/render-compare-player-view.jpg)

![O dealer de perto](../../docs/render-dealer.jpg)

![A casa de banho](../../docs/render-restroom.jpg)

![O desfibrilhador e o rádio](../../docs/render-defibrillator.jpg)

![O clube](../../docs/render-club.jpg)

![Um cliente do clube](../../docs/render-smoker.jpg)
</details>

*Como foram feitas:* cada imagem é um único fotograma de 15360×8640, renderizado numa GeForce RTX 3050
(6 GB) a cerca de 1 fotograma por segundo e depois reduzido para 4K ou 1080p. Definições: filtragem
anisotrópica 16x, resolução das sombras 16384, filtro das sombras Ultra, FXAA, anti-bandas, filtro retrô
desligado. A câmara está nas posições de câmara do próprio jogo. Para estas imagens a cena correu sem os
scripts do jogo, por isso não há nada em cima da mesa e as marcas de clique `[ ]` estão sempre visíveis. O
lado «original» é a imagem própria do jogo a 960×540 com o seu filtro retrô, ampliada sem suavização. No
jogo, esse mesmo tamanho é resolução 3D 4320p com 200 % de superamostragem e limite de render 8x num ecrã
de 1080p ou 1440p (ver [Limite de render beta](#beta-render-limit)).

## <a name="features"></a>Funcionalidades

| Opção | Predefinição | O que faz | Classificação e conquistas |
|---|---|---|---|
| **Ajuda de memória** | **ligada** | Mostra quantas munições reais e sem bala faltam. O próprio jogo anuncia estes números quando carrega a espingarda; só terias de ir contando. Por baixo dos números, um contorno cinzento por munição. Uma munição que viste com o **telemóvel descartável** ou a **lupa** recebe a sua cor e vai avançando à medida que se disparam munições. | ficam abertas |
| **Painel grande** | desligado | Duplica o tamanho do painel de munição. | sem efeito |
| **Log de depuração** | desligado | Escreve o que o mod faz, os FPS, as quebras e os erros em `mods\buckshot_modmenu.log` na pasta do jogo, linha a linha, à medida que acontece. No máximo 128 MB, guardado entre sessões, para que os problemas possam ser investigados mais tarde. Ver [Log de depuração](#debug-log). | sem efeito |
| **Trapaças** | desligado | Abre a página de trapaças com quatro separadores: a ordem das munições, invulnerável, repor as tuas vidas, o dealer com 1 vida, escolher o item que tiras, os teus itens por carga, inverter a munição na câmara, dano a dobrar e algemas sem fim. Ver [Trapaças](#cheats). | bloqueadas |
| **Mods** | original | Abre a página de mods com três separadores: *o dealer sabe tudo* (um jogo hardcore), vidas, munições e itens por carga, o conjunto de itens e um item próprio que manda a munição na câmara para o fim, com F2 ou como item verdadeiro da mala. Ver [Mods](#mods). | bloqueadas |
| **Gráficos** | original | Abre a página de gráficos com três separadores: resolução 3D até 8K, superamostragem, um limite de render beta até 16x, MSAA, FXAA, TAA, filtros de textura, qualidade das sombras, bloom, o filtro retrô, brilho, nitidez, anti-bandas, VSync, um limite de FPS e onde ficam o contador de FPS e o painel de munição. Ver [Gráficos](#graphics). | sem efeito |

Enquanto jogas, o **painel de munição** (em cima à esquerda, a menos que o mudes de sítio na página de
gráficos) mostra sempre se a partida atual ainda contaria para a classificação. Os números e a fila de
munições ficam no ecrã durante toda a partida, também entre duas cargas («REAIS 0 SEM BALA 0»), por isso
o painel não aparece e desaparece:

![Painel de munição](../../docs/hud.png)

*Esquerda: só a ajuda de memória. O telemóvel descartável mostrou que a munição 3 é real, o resto é
desconhecido (cinzento). Centro: ordem das munições e o dealer sabe tudo juntos, um duelo de igual para
igual (DUELO). Direita: o dealer sabe tudo sozinho, um jogo hardcore (HARDCORE), mais outros mods (MODS): o
item próprio *munição para o fim*, ainda com dois usos nesta carga.*

## <a name="cheats"></a>Trapaças

A linha **Trapaças** abre uma página com quatro separadores: **CONHECIMENTO**, **VIDAS**, **ITENS** e
**ESPINGARDA**. Tudo está desligado por predefinição. Uma estrela (\*) junto ao nome de um separador
significa que alguma coisa nesse separador está ligada. **Clica** numa definição para passar ao valor
seguinte e usa o **clique direito** para voltar. **[ REDEFINIR ]** desliga todas as trapaças.

Cada trapaça custa a partida em que foi usada: **sem classificação, sem conquistas do Steam**, ver
[Jogo limpo e classificação](#fairness-and-leaderboard).

![Página de trapaças, separador CONHECIMENTO](../../docs/cheats.png)

<details>
<summary>Os separadores VIDAS, ITENS e ESPINGARDA</summary>

![Página de trapaças, separador VIDAS](../../docs/cheats-lives.png)

![Página de trapaças, separador ITENS](../../docs/cheats-items.png)

![Página de trapaças, separador ESPINGARDA](../../docs/cheats-shotgun.png)
</details>

*Valores de exemplo.*

| Separador | Trapaça | Valores | O que faz |
|---|---|---|---|
| CONHECIMENTO | **Ordem das munições** | **Desligado**, Ligado | Colore cada munição no painel de munição, por isso vês a ordem exata o tempo todo. A munição na câmara está marcada a amarelo. Deixas de tirar a lupa e o telemóvel descartável, não te serviriam de nada: em vez disso, os teus outros itens saem mais vezes. O dealer continua a recebê-los. (Até à v1.5.1 chamava-se *modo trapaça*.) |
| VIDAS | **Invulnerável** | **Desligado**, Ligado | Os tiros e o medicamento fora de prazo não te tiram vidas. |
| VIDAS | **Repor vidas** | [ USAR ] | As tuas vidas voltam ao máximo. Só na tua vez. |
| VIDAS | **Dealer com 1 vida** | [ USAR ] | O dealer desce para 1 vida. Só na tua vez. |
| ITENS | **Escolher item** | **Aleatório**, um dos 9 itens, *munição para o fim* | Cada item que tiras da mala é este. Tem de estar no conjunto de itens do jogo atual (ver [Mods](#mods)); caso contrário, a linha diz «FORA DO CONJUNTO» e tiras ao acaso. *Munição para o fim* só funciona enquanto sai da mala. |
| ITENS | **Os teus itens por carga** | **Original**, 1 a 8 | Quantos itens tiras por carga. O dealer mantém a sua quantidade. |
| ESPINGARDA | **Inverter munição na câmara** | [ USAR ] | A real passa a sem bala e a sem bala passa a real. Só na tua vez. |
| ESPINGARDA | **Dano a dobrar** | **Desligado**, Ligado | Os teus tiros no dealer tiram o dobro das vidas. |
| ESPINGARDA | **Algemas sem fim** | **Desligado**, Ligado | Um dealer algemado continua algemado até à carga seguinte. |

Os botões **[ USAR ]** atuam uma vez e precisam da tua vez: se não for a tua vez ou não houver nada a
fazer (por exemplo, as tuas vidas já estão no máximo), o botão diz isso.

## Mods

A linha **Mods** abre uma página com três separadores: **REGRAS**, **CONJUNTO DE ITENS** e **ITENS PRÓPRIOS**.
Os mods mudam as regras de um jogo em vez de te ajudarem: *o dealer sabe tudo* até o torna muito mais difícil.
Tudo começa nas regras do próprio jogo, e **[ REDEFINIR ]** repõe-nas. Tal como as trapaças, um mod custa a
partida: **sem classificação, sem conquistas do Steam**.

![Página de mods, separador REGRAS](../../docs/mods.png)

<details>
<summary>Os separadores CONJUNTO DE ITENS e ITENS PRÓPRIOS</summary>

![Página de mods, separador CONJUNTO DE ITENS](../../docs/mods-pool.png)

![Página de mods, separador ITENS PRÓPRIOS](../../docs/mods-custom.png)
</details>

*Valores de exemplo. Com a ordem das munições ligada, a lupa e o telemóvel descartável mostram SÓ O
DEALER.*

| Separador | Mod | Valores | O que faz |
|---|---|---|---|
| REGRAS | **O dealer sabe tudo** | **Desligado**, Ligado | O dealer conhece cada munição, o tempo todo. Sozinho, é um jogo hardcore: o painel de munição mostra HARDCORE. Juntamente com a trapaça *ordem das munições*, os dois lados sabem tudo: um duelo de igual para igual, mostrado como DUELO. O dealer deixa de tirar a lupa e o telemóvel descartável, e os seus outros itens saem mais vezes. (Até à v1.5.1 chamava-se *modo duelo*.) |
| REGRAS | **Vidas** | **Original**, 1 a 6 | As vidas dos dois lados no início de uma ronda. Uma alteração nota-se a partir da ronda seguinte. |
| REGRAS | **Munições por carga** | **Original**, 2 a 8 | Quantas munições entram na espingarda por carga. As reais e as sem bala mantêm mais ou menos a mistura do jogo. |
| REGRAS | **Itens por carga** | **Original**, 0 a 8 | Quantos itens tu e o dealer tiram por carga, também na primeira ronda. 0 = sem itens. |
| CONJUNTO DE ITENS | **Serrote, lupa, cerveja, maço de cigarros, algemas, medicamento fora de prazo, telemóvel descartável, adrenalina, inversor** | **Original**, Ligado, Desligado | Que itens podem sair da mala. *Ligado* = também num modo de jogo que deixa esse item de fora (o jogo principal só tem os cinco primeiros). *Desligado* = nunca. Se o conjunto ficasse pequeno demais para o jogo, é usado o do próprio jogo e a página diz isso. |
| ITENS PRÓPRIOS | **Munição para o fim** | **Desligado**, 1 a 3 | Um item próprio só para ti, que podes usar até esse número de vezes por carga: a munição na câmara vai para o fim da espingarda e a seguinte sobe. Usa-o na tua vez com **F2**, ou com **[ USAR ]** na linha de baixo. O painel de munição mostra quantos usos restam. |
| ITENS PRÓPRIOS | **Na maleta** | **Desligado**, 1 a 3 | *Munição para o fim* como item verdadeiro: uma munição amarela que sai da mala como os outros itens, só para ti, no máximo esse número de cada vez na tua mesa. Apanha-a na tua vez para a usares. Funciona sozinha: a linha de cima pode ficar desligada. |

**Munição para o fim** funciona como um item que não está na mala. O que tu e o dealer sabiam sobre as
munições move-se com elas: uma munição que viste com a lupa continua conhecida no fim, e o dealer esquece a
munição na câmara que conhecia (com *o dealer sabe tudo* conhece logo a nova). Com uma só munição não há nada
para mandar para o fim, e logo a seguir ao inversor, enquanto não conheceres a munição na câmara, o item
espera até a conheceres. O mod só ocupa o F2 enquanto o item está ligado.

**Na maleta** (desde a v1.8.0), o mesmo item passa a ser verdadeiro: uma munição amarela de espingarda que
tiras juntamente com os teus outros itens. O dealer nunca a recebe e nunca ta tira. Passa o rato por cima para
leres o que faz, e apanha-a na tua vez: a munição na câmara vai para o fim, com o som do jogo de uma munição a
ser carregada. Enquanto não puder fazer nada (resta uma só munição, ou logo a seguir ao inversor enquanto não
conheceres a munição na câmara), o jogo não te deixa apanhá-la, como qualquer item que não pode ser usado
nesse momento, e guarda-la para mais tarde. A trapaça *escolher item* também a pode escolher.

![Munição para o fim do teu lado da mesa](../../docs/briefcase-item.jpg)

*A munição amarela do teu lado da mesa, ao lado de um inversor, uma cerveja e uma lupa. O filtro retro do jogo
suaviza o seu amarelo.*

**A lupa e o telemóvel descartável** só mostram munições, por isso são inúteis para um lado que conhece
cada munição. Com a *ordem das munições* ligada, deixas de os tirar; com *o dealer sabe tudo* ligado, o
dealer deixa de os tirar. As suas linhas no conjunto de itens mostram então, a amarelo, quem ainda os
recebe: SÓ O DEALER, SÓ TU, ou DESLIGADO quando os dois lados sabem tudo. Põe uma linha em **Ligado** para
manter esse item para os dois lados.

## <a name="graphics"></a>Gráficos

A linha **Gráficos** abre uma página própria com três separadores: **QUALIDADE**, **DETALHES** e **ECRÃ**.
Clica num separador para mudar para ele. Uma estrela (\*) junto ao nome de um separador significa que pelo
menos uma definição nesse separador difere do original. **Clica** numa definição para passar ao valor
seguinte e usa o **clique direito** para voltar ao anterior. Cada definição começa no aspeto original do
jogo, e **[ REDEFINIR ]** repõe tudo a qualquer momento.

![Página de gráficos, separador QUALIDADE](../../docs/graphics.png)

<details>
<summary>Os separadores DETALHES e ECRÃ</summary>

![Página de gráficos, separador DETALHES](../../docs/graphics-details.png)

![Página de gráficos, separador ECRÃ](../../docs/graphics-screen.png)
</details>

*Valores de exemplo.*

**QUALIDADE**

| Definição | Valores | O que faz |
|---|---|---|
| **Resolução 3D** | **Original**, 720p, 1080p, 1440p, 2160p (4K), 2880p (5K), 3240p (6K), 4320p (8K), Nativa | A resolução a que a cena 3D é renderizada. *Original* é o 960×540 do jogo. *Nativa* é o teu ecrã. Valores acima do teu ecrã também funcionam: a cena é renderizada maior e reduzida. Assim que isto não é *Original*, os textos e os menus também são desenhados nítidos à resolução da janela. |
| **Superamostragem** | **Desligado**, 125 %, 150 %, 200 % | Multiplica a resolução 3D que escolheste, renderiza-a e reduz-a, para os contornos mais limpos. Muito exigente. Também funciona com *Original*: 200 % renderiza 1920×1080 e mantém o aspeto pixelizado. |
| **Limite de render** | **2x**, 4x (beta), 8x (beta), 16x (beta) | Até onde a resolução 3D pode ir acima do teu ecrã, por lado. 2x é o limite próprio do motor. 4x, 8x e 16x são uma beta que vai além dele, ver [Limite de render: 2x ou 4x-16x?](#render-limit-2x-or-4x-16x). **Desliga antes o MSAA e o TAA**, ou o jogo pode bloquear. Só tem efeito quando a resolução 3D não é *Original*. |
| **Upscaling** | **Bilinear**, FSR 1.0 | Como a imagem 3D é ampliada quando é mais pequena do que a janela (por exemplo 720p num monitor de 1440p). O FSR 1.0 é mais nítido. Sem efeito à resolução nativa ou acima. |
| **MSAA** | **Desligado**, 2x, 4x, 8x | Suaviza os contornos dos objetos 3D. Custa muito desempenho. |
| **FXAA** | **Desligado**, Ligado | Suaviza os contornos como pós-efeito. Quase não custa nada, a imagem fica um pouco mais suave. |
| **TAA** | **Desligado**, Ligado | Suaviza os contornos e a cintilação ao longo de vários fotogramas. Pode borrar em movimento. |

**DETALHES**

| Definição | Valores | O que faz |
|---|---|---|
| **Filtro de textura** | **Original**, Bilinear, Trilinear, Anisotrópico 2x, 4x, 8x, 16x | *Original* mantém a mistura do jogo de texturas pixelizadas e suaves. Os outros valores aplicam um único filtro a todas as texturas 3D. A filtragem anisotrópica mantém as texturas nítidas em ângulos rasos, por exemplo a mesa. Tem efeito de imediato, sem reiniciar. |
| **Resolução das sombras** | 32, 64, 128, 256, 512, 1024, 2048, **4096**, 8192, 16384, 32768, 65536, 131072, 262144 px | O tamanho do mapa de sombras das luzes. Valores mais altos dão contornos de sombra mais nítidos, mas precisam de mais memória gráfica e custam taxa de fotogramas. A 2048 os contornos ficam visivelmente serrilhados, e abaixo disso a maioria das sombras desaparece. O mod verifica a maior textura que a tua placa gráfica permite (16384 ou 32768 nas placas atuais): acima disso usa esse limite e acrescenta «(MÁX)» ao valor. Ver [A resolução das sombras em detalhe](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Graphics-pt#shadow-resolution-in-detail). |
| **Filtro das sombras** | Duro, Muito baixo, **Baixo**, Médio, Alto, Ultra | Quão suaves são os contornos das sombras. *Duro* não tem qualquer suavização. Alto e Ultra custam muita taxa de fotogramas. |
| **Bloom** | **Desligado**, Baixo, Alto | Um brilho suave à volta de luzes e superfícies brilhantes. Não faz parte do aspeto original. |

**ECRÃ**

| Definição | Valores | O que faz |
|---|---|---|
| **Brilho** | 50 %, 70 %, 85 %, **100 %**, 115 %, 130 %, 150 %, 175 %, 200 % | Torna a cena 3D mais clara ou mais escura. Os menus, os textos e o painel do mod ficam como estão. As transições próprias do jogo continuam a funcionar por cima. |
| **Nitidez** | **Desligado**, 25 %, 50 %, 75 %, 100 % | Um filtro de nitidez sobre a imagem 3D, para contornos e texturas mais definidos, também depois do FXAA ou do TAA. Os menus e os textos não são afetados. Quase não custa taxa de fotogramas. |
| **Filtro retrô** | **Ligado**, Desligado | A redução de cores própria do jogo. Está ligado por predefinição, como no original. Desliga-o para gradientes de cor suaves. |
| **Anti-bandas** | **Desligado**, Ligado | Suaviza os degraus de cor visíveis nos gradientes escuros. Funciona melhor com o filtro retrô desligado, porque o filtro retrô acrescenta de propósito os seus próprios degraus de cor. |
| **VSync** | **Ligado**, Desligado, Adaptativo, Rápido | *Ligado* sincroniza com o teu monitor, sem tearing. *Desligado* permite mais FPS, mas a imagem pode rasgar. *Adaptativo* só rasga quando a taxa de fotogramas desce abaixo da do monitor. *Rápido* (mailbox) não tem tearing e tem menos atraso de entrada; nem todos os controladores gráficos o suportam. |
| **Limite de FPS** | **Desligado**, 30, 60, 90, 120, 144, 165, 240 | Limita a taxa de fotogramas. Menos calor e ruído das ventoinhas, sobretudo com o VSync desligado. |
| **Mostrar FPS** | **Desligado**, Em cima à direita, Em baixo à direita, Em baixo ao centro, Em baixo à esquerda, Em cima à esquerda, Em cima ao centro | Mostra a taxa de fotogramas e a resolução 3D atual no sítio escolhido, por exemplo `60 FPS - 1920X1080`. |
| **Painel de munição** | **Em cima à esquerda**, Em cima ao centro, Em cima à direita, Em baixo à direita, Em baixo ao centro, Em baixo à esquerda | Onde fica o painel de munição (números, fila de munições e linha da classificação) durante uma partida. À direita ou ao centro, o seu texto alinha-se com esse lado. Se o contador de FPS usar o mesmo sítio, fica mesmo por cima do painel de munição em vez de o tapar. |

**Negrito** = o aspeto original do jogo e a predefinição.

- As definições são guardadas e aplicadas de novo no arranque seguinte. As definições de versões
  anteriores mantêm-se; as definições novas começam no original. Um contador de FPS que estava «ligado»
  antes da v1.5.0 fica em cima à direita.
- Só mudam a forma como o jogo é desenhado no teu próprio ecrã. Nunca afetam a classificação.
- **Desempenho:** o jogo já é exigente em algumas salas. Com gráficos fracos ou integrados, *Nativa* ou
  mais pode cortar a taxa de fotogramas para metade. Se der quebras, experimenta 720p ou 1080p com FSR 1.0
  e FXAA.
- **Limite do motor:** o jogo corre no Godot 4.1, que renderiza a cena 3D no máximo ao dobro da resolução
  do teu ecrã por lado (quatro vezes os píxeis). Se a resolução e a superamostragem juntas pedirem mais do
  que o limite de render permite, o mod usa o máximo e o contador de FPS acrescenta «(MÁX)». Com limite de
  render 2x, o máximo num ecrã de 1440p é 5120×2880 (5K), e num ecrã 4K é 7680×4320 (8K). O Godot 4.1 não
  tem SMAA; para contornos ainda mais suaves, junta MSAA, FXAA ou TAA.
- **Outras proporções** (16:10, 21:9, ...): o jogo mostra sempre uma imagem 16:9 e preenche o resto com
  barras pretas. Os valores de resolução referem-se à altura dessa imagem 16:9, por isso funcionam em
  qualquer ecrã.
- As definições da v1.1.0 são aproveitadas. Os antigos valores de resolução 150 % e 200 % passam a
  *Nativa* com superamostragem de 150 % ou 200 %.
- **Não disponíveis:** a oclusão de ambiente (SSAO, SSIL), os reflexos em espaço de ecrã e um brilho sem
  bloom foram testados nas cenas do jogo e não mudam nada visível aí. O campo de visão não pode ser
  alterado, porque o jogo o define ele próprio em cada fotograma.

### <a name="render-limit-2x-or-4x-16x"></a>Limite de render: 2x ou 4x-16x?

O limite de render decide quanto maior do que o teu ecrã a imagem 3D pode ficar, **por lado**. Só importa
quando a resolução 3D e a superamostragem juntas pedem mais do dobro do teu ecrã.

- **2x** (predefinição) é o que o motor do jogo consegue fazer sozinho: até ao dobro da largura e ao dobro
  da altura do teu ecrã, ou seja quatro vezes os píxeis. Seguro e estável em qualquer PC.
- **4x, 8x e 16x** são uma **beta** do mod: até 4, 8 ou 16 vezes por lado. O mod renderiza a cena numa
  imagem escondida muito maior e reduz-a para dentro da janela. Os contornos e os pequenos detalhes ficam
  ainda mais limpos, mas é **extremamente exigente** e pensado para placas gráficas potentes. Desliga
  antes o MSAA e o TAA.

Exemplo num **ecrã de 1080p** (1920×1080):

| Limite de render | Maior imagem 3D | Necessário para |
|---|---|---|
| **2x** | 3840×2160 (4K) | até 2160p, ou 1080p com 200 % de superamostragem |
| 4x (beta) | 7680×4320 (8K) | 4320p, ou 2160p com 200 % de superamostragem |
| 8x (beta) | 15360×8640 (16K) | 4320p com 200 % de superamostragem, o máximo que o mod oferece |
| 16x (beta) | aqui igual a 8x | só em ecrãs mais pequenos do que 1080p, por exemplo 1366×768 |

Se escolheres mais do que o limite de render permite, o mod renderiza tanto quanto ele permite e o
contador de FPS acrescenta «(MÁX)». Portanto, o limite de render é um teto de segurança: deixa-o em 2x a
menos que queiras mesmo ir mais alto.

### <a name="beta-render-limit"></a>Limite de render beta

Os limites de render **4x**, **8x** e **16x** vão além dos 2x do motor. A janela deixa então de desenhar o
3D ela própria. Uma imagem escondida 2, 4 ou 8 vezes maior do que a imagem do teu ecrã volta a renderizar
a cena até 2x, e um filtro faz a média de volta para dentro da janela. Os efeitos de ecrã próprios do
jogo, como o filtro retrô, continuam por cima. Os cliques funcionam como de costume.

- **É uma beta e é extremamente exigente.** Pensada para testar o que uma placa gráfica potente consegue
  fazer. Uma GPU Intel integrada conseguiu cerca de 1 FPS a 10240×5760, e uma GeForce RTX 3050 (6 GB) cerca
  de 1 FPS a 15360×8640 (ver [O que o motor consegue fazer](#what-the-engine-can-do)).
- **A maior imagem é 15360×8640 (16K):** 4320p com 200 % de superamostragem. O limite de render de que
  precisa depende do teu ecrã: 4x num ecrã 4K, 8x em 1080p e 1440p, 16x em ecrãs mais pequenos como
  1366×768. Se o limite de render for mais baixo, o mod renderiza tanto quanto ele permite e o contador de
  FPS acrescenta «(MÁX)». Além disso, o Godot 4.1 limita qualquer imagem 3D a 16384 píxeis por lado, em
  qualquer placa gráfica.
- **Desliga o MSAA e o TAA antes de passares dos 2x.** Também funcionam na beta, mas multiplicam a memória
  gráfica. Medido numa GPU Intel integrada: cerca de 26 bytes por píxel sem eles, mais cerca de 102 para
  MSAA 8x e 53 para TAA. A 15360×8640 isso dá cerca de 3,5 GB sem MSAA e cerca de 17 GB com MSAA 8x.
  Outras placas são diferentes. Quando a memória gráfica se esgota, o jogo bloqueia e tem de ser terminado
  no Gestor de Tarefas.
- **Proteção contra falhas:** se o jogo não terminar corretamente com a beta ligada, o arranque seguinte
  volta ao limite de render 2x e mostra um aviso curto.

## <a name="languages"></a>Idiomas

O mod segue automaticamente a **definição de idioma do próprio jogo**, também quando a mudas no menu de
definições do jogo com o jogo a correr. Não há nada a configurar.

Fala os 16 idiomas que o jogo suporta: inglês, estónio, russo, espanhol (América Latina), espanhol
(Espanha), francês, italiano, japonês, coreano, polaco, português, alemão, turco, ucraniano, chinês
simplificado e chinês tradicional. Sempre que possível, as traduções usam os termos do próprio jogo (por
exemplo as palavras para as munições reais e sem bala, o dealer e «Double or Nothing»).

O **instalador** fala os mesmos 16 idiomas. Abre no idioma em que jogas. Se ainda não iniciaste o jogo,
usa o idioma do Windows, ou inglês se esse não for um dos 16. O botão de idioma em cima à direita muda-o.
O `install.bat` e o `uninstall.bat` estão em inglês.

As traduções foram escritas para este mod e não são oficiais. Se alguma coisa soar mal no teu idioma, abre
à vontade uma issue ou um pull request.

**A documentação também está nos 16 idiomas:** este README, o [CONTRIBUTING.md](CONTRIBUTING.md), o
[SECURITY.md](SECURITY.md), o [ACCESSIBILITY.md](ACCESSIBILITY.md), o [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)
e a [wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-pt). A barra de idiomas no topo de
cada página muda-o. As traduções foram feitas com ajuda de IA e seguem o texto em inglês, que continua a
ser a versão principal: se alguma vez forem diferentes, vale o texto em inglês. As correções são muito
bem-vindas, ver [CONTRIBUTING.md](CONTRIBUTING.md#translations). As issues, as discussões e os pull
requests podem ser escritos no teu próprio idioma.

## <a name="installation"></a>Instalação

> [!IMPORTANT]
> Usa sempre o [release mais recente](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest).
> Todas as versões anteriores continuam no GitHub para que a história fique completa, mas os seus
> instaladores têm problemas de segurança conhecidos: ver [Problemas conhecidos em versões anteriores](SECURITY.md#known-problems-in-older-versions).

### <a name="option-1-the-setup-easiest"></a>Opção 1: o instalador (o mais fácil)

1. Transfere **`buckshot-roulette-modmenu-vX.Y.Z-setup.exe`** do
   [release mais recente](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest) e
   executa-o.
2. O instalador encontra o jogo sozinho, também noutras bibliotecas do Steam. Se não conseguir, clica em
   **Alterar...** e escolhe `Buckshot Roulette.exe` na pasta do jogo (no Steam: clique direito no jogo,
   depois *Gerir > Explorar ficheiros locais*).
3. Clica em **Instalar**, depois em **Iniciar o jogo** e carrega em **F1**. Podes fechar o instalador logo
   a seguir.

O instalador abre no idioma do teu jogo; o botão com o globo em cima à direita muda-o.

<p>
  <img src="../../docs/setup.png" width="49%" alt="O instalador encontrou o jogo e está pronto para instalar">
  <img src="../../docs/setup-done.png" width="49%" alt="O instalador terminou: inicia o jogo e carrega em F1">
</p>

Para **atualizar**, transfere o instalador mais recente e clica em **Atualizar para X.Y.Z**. As tuas
definições mantêm-se. A mesma janela também tem **Reparar** e **Remover o mod**. Não precisa de mais nada:
o Windows 10 e 11 já trazem o .NET Framework 4 que ele usa.

> [!NOTE]
> O instalador não está assinado (um certificado de assinatura de código custa dinheiro todos os anos),
> por isso o Windows pode mostrar **«O Windows protegeu o seu PC»**. Clica em **Mais informações** e depois
> em **Executar mesmo assim**. O teu navegador também pode perguntar se queres manter o ficheiro. As notas
> de lançamento indicam a soma SHA256 do ficheiro, por isso podes verificá-la com
> `Get-FileHash .\buckshot-roulette-modmenu-vX.Y.Z-setup.exe`, e o seu código-fonte está em
> [`setup/`](../../setup/Setup.cs). Se preferires não executar um exe, usa a opção 2.

### <a name="option-2-the-zip-with-installbat"></a>Opção 2: o zip com install.bat

1. Transfere **`buckshot-roulette-modmenu-vX.Y.Z.zip`** do
   [release mais recente](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest) e
   descomprime-o.
2. Faz duplo clique em **`install.bat`**. O instalador encontra a instalação do Steam automaticamente,
   também noutras bibliotecas do Steam.
3. Inicia o jogo. Em baixo à esquerda no menu principal, a versão do jogo é agora seguida de
   `- VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)` (com a versão do mod que instalaste). Carrega em **F1**.

Se o jogo estiver noutro sítio, indica à mão a pasta que contém `Buckshot Roulette.exe`:

```powershell
.\install.ps1 -GamePath "D:\SteamLibrary\steamapps\common\Buckshot Roulette\Buckshot Roulette_windows"
```

Se o instalador disser «No write access», clica com o botão direito em `install.bat` e escolhe **Executar
como administrador** (o Steam está muitas vezes instalado em `C:\Program Files (x86)`). O instalador
oferece ele próprio um botão **Executar como administrador** para isso.

Por segurança, os dois instaladores recusam-se a trabalhar se a pasta do jogo, a pasta `mods` ou um dos
ficheiros que escrevem for uma ligação (uma ligação simbólica, uma junção ou uma ligação física), e mantêm
as pastas abertas enquanto trabalham, por isso nunca podem ser enganados para escrever noutro sítio. Os
pormenores estão no [SECURITY.md](SECURITY.md).

<details>
<summary>Instalação manual</summary>

1. Na pasta do jogo (onde está o `Buckshot Roulette.exe`), cria uma pasta `mods` e copia para dentro dela
   `mods/buckshot_modmenu.gd`.
2. Ao lado do exe, cria um ficheiro `override.cfg` (UTF-8 sem BOM). O caminho tem de ser **absoluto** e
   usar barras normais `/`:

   ```ini
   [autoload]

   BuckshotModMenu="C:/Program Files (x86)/Steam/steamapps/common/Buckshot Roulette/Buckshot Roulette_windows/mods/buckshot_modmenu.gd"
   ```

Se já existir um `override.cfg`, acrescenta-lhe a entrada `[autoload]`.
</details>

## <a name="usage"></a>Utilização

- No menu principal do jogo, `- VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)` junto à versão do jogo mostra que o
  mod está a correr e que versão tens. Se não aparecer, o jogo não carregou o mod (ver a página
  [Resolução de problemas](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Troubleshooting-pt)).
  Depois de mudares o jogo para outra pasta ou outro disco, executa de novo o instalador: o jogo encontra o
  mod pelo caminho completo escrito na instalação.
- **F1** abre e fecha o menu. Da primeira vez em cada sessão de jogo passa a introdução: um clique mostra o
  texto todo, o seguinte abre o menu.
- **Esc** volta atrás: de uma página para a página principal, e na página principal sai do menu. O Backspace e
  os botões Start e B de um comando fazem o mesmo, como no menu do próprio jogo. Enquanto o menu está aberto,
  manter o Esc premido não te tira do jogo por engano.
- **F2** usa na tua vez o item próprio *munição para o fim*, se estiver ligado (página de mods, separador
  ITENS PRÓPRIOS). Caso contrário, o F2 continua a ser do jogo.
- Clica numa opção para a ligar ou desligar. **Trapaças**, **Mods** e **Gráficos** abrem uma página
  própria.
- Nessas páginas, os separadores mudam entre os grupos de definições. Um clique passa uma definição ao
  valor seguinte e um clique direito ao anterior. **[ REDEFINIR ]** repõe a página inteira no original e
  **[ VOLTAR ]** regressa à página principal.
- Para ligar a primeira trapaça ou o primeiro mod a meio de uma partida limpa, tens de clicar uma segunda
  vez dentro de 4 segundos, para não te excluíres da classificação e das conquistas por engano.
- Enquanto o menu está aberto, o jogo não recebe qualquer entrada.
- As definições são guardadas em `%APPDATA%\Godot\app_userdata\Buckshot Roulette\buckshot_modmenu.cfg`.
  As definições de versões anteriores são aproveitadas: o *modo trapaça* passa a ser a trapaça *ordem das
  munições*, e o *modo duelo* o mod *o dealer sabe tudo*.

### <a name="debug-log"></a>Log de depuração

Liga o **Log de depuração** no menu quando quiseres investigar um problema. O mod escreve então em
`mods\buckshot_modmenu.log` na pasta do jogo, com uma marca de tempo em cada linha e guardando de
imediato, por isso nada se perde se o jogo falhar ou bloquear:

- o início e o fim de cada sessão de jogo (um início sem fim significa que o jogo falhou ou bloqueou), o
  teu sistema (versão do Windows, CPU, placa gráfica, e a versão do controlador se o log estiver ligado
  quando o jogo arranca) e todas as definições do mod,
- tudo o que o mod faz (opções, trapaças e mods, alterações gráficas, proteção da classificação e das
  conquistas),
- o que toda a gente à mesa vê de qualquer forma: cada nova carga com os seus números e cada munição que é
  disparada ou ejetada. A ordem escondida só aparece enquanto a *ordem das munições* ou *o dealer sabe
  tudo* estiver ligado, quando a partida já não conta de qualquer forma,
- os FPS, a resolução 3D e a memória gráfica a cada 10 segundos, e as quebras,
- as linhas de erro do log do próprio jogo da tua última sessão de jogo. Outras execuções do exe do jogo
  pelo meio (por exemplo testes do mod ou ferramentas) são saltadas, por isso os seus erros nunca aparecem
  como teus.

O log guarda até 128 MB: quando `buckshot_modmenu.log` chega aos 64 MB, passa a
`buckshot_modmenu.old.log` (substituindo o anterior) e começa um ficheiro novo. Os Steam ID e o teu nome
de utilizador do Windows são ocultados: o nome passa a `<user>` onde quer que seja um nome de pasta num
caminho, também fora de `C:\Users` (por exemplo numa biblioteca do Steam como `D:\<name>\SteamLibrary`).
Se não for possível escrever na pasta do jogo, o log vai para junto das definições.

## <a name="fairness-and-leaderboard"></a>Jogo limpo e classificação

- O jogo só envia uma pontuação no modo **«Double or Nothing»**, no fim de uma partida.
- A **ajuda de memória** só mostra o que tu próprio poderias memorizar: os números que o jogo anuncia
  quando carrega a espingarda, menos as munições que foram disparadas ou ejetadas à tua frente. É por isso
  que a classificação fica aberta com ela. Se um **inversor** inverter a munição na câmara, a ajuda de
  memória não o revela. Mostra «NA CÂMARA: INVERTIDA, DESCONHECIDA» e os números de antes.
- Também colore as munições que **tu** viste com o telemóvel descartável ou a lupa, e acompanha-as
  enquanto as munições são disparadas, ejetadas ou invertidas. É a mesma informação que o jogo te mostrou.
  As munições que o dealer vê ficam cinzentas. Depois da carga seguinte, tudo volta a ser desconhecido.
- Assim que **uma trapaça ou um mod** esteve ligado durante uma partida, mesmo que por pouco tempo, ou foi
  usado um botão de trapaça, essa partida fica marcada. O mod bloqueia então o envio da pontuação de
  exatamente essa partida e impede que as **conquistas do Steam** do jogo sejam desbloqueadas até a
  partida acabar. Desligar de novo não remove a marca. Uma partida nova começa limpa. O menu e o painel de
  munição dizem sempre se a partida atual ainda conta.
- *O dealer sabe tudo* torna o jogo mais difícil, não mais fácil, mas muda as regras, por isso conta como
  mod como todos os outros.
- Se o envio ou as conquistas não puderem ser bloqueados com segurança (por exemplo depois de uma
  atualização do jogo), as trapaças e os mods não têm efeito nessa partida; o menu diz então «TRAPAÇAS SEM
  EFEITO (FALTA A PROTEÇÃO)». Assim, o mod nunca envia uma pontuação com batota nem desbloqueia uma
  conquista numa partida com trapaças ou mods.
- No **multijogador**, o menu e todas as funcionalidades de jogo estão desligados. Só as definições
  gráficas que escolheste continuam ativas, porque só mudam a forma como o jogo é desenhado no teu próprio
  ecrã.

Se a ajuda de memória é justa numa classificação cabe, em última análise, ao programador e à comunidade
decidir. O mod só mostra informação que o próprio jogo anuncia.

## <a name="uninstall"></a>Desinstalação

Executa o instalador e clica em **Remover o mod**, ou faz duplo clique em **`uninstall.bat`** do zip.
Ambos removem o `override.cfg` (só se tiver sido escrito por este mod), repõem um `override.cfg` que tenha
sido guardado durante a instalação, e apagam o ficheiro do mod, as definições e o log de depuração. À mão:
apaga o `override.cfg` e o `mods\buckshot_modmenu.gd` na pasta do jogo.

## <a name="how-it-works"></a>Como funciona

O Buckshot Roulette corre no motor Godot 4. Ao arrancar, o Godot lê um `override.cfg` ao lado do exe, e
através da sua secção `[autoload]` o jogo carrega também o script do mod. Isto significa:

- **Nenhum ficheiro do jogo é alterado:** sem patches ao exe, sem desempacotar o arquivo do jogo, sem DLL,
  sem hacking de memória.
- Durante a execução, o mod lê o estado da partida em curso, tal como fazem os scripts do próprio jogo.
- As trapaças e os mods funcionam através das variáveis do próprio jogo (vidas, dano, as quantidades de
  itens que o seu sorteio consulta, as definições das suas rondas), nos momentos em que o próprio jogo as
  lê. O que ele altera nas definições de ronda do jogo é devolvido quando pões uma opção em *Original* ou
  a cena muda.
- O item da mala é adicionado às listas de itens do jogo enquanto este corre: uma cópia do inversor com o
  aspeto da própria munição de espingarda do jogo. O jogo tira-o como os seus próprios itens, e o mod faz o
  seu trabalho quando o apanhas. Desligado, volta a ser retirado das listas.
- Para manter as conquistas bloqueadas, o mod dá ao gestor de conquistas do jogo um substituto com as
  mesmas duas funções que não desbloqueia nada, só para essa partida. O envio da pontuação é bloqueado da
  mesma forma.
- No menu principal acrescenta a sua linha ao texto da etiqueta de versão do jogo. Nada mais muda aí: a
  versão que o jogo compara quando entras numa sala de multijogador é um valor à parte, e as cenas de
  multijogador não são tocadas.
- A página de gráficos usa as definições de render próprias do Godot (escala de render, anti-aliasing,
  filtros de textura, tamanho e filtro do mapa de sombras, a exposição e o brilho da cena, anti-bandas,
  VSync, limite de taxa de fotogramas) e mostra ou esconde o filtro de redução de cores do próprio jogo. A
  nitidez é um pequeno shader de ecrã do mod que fica só por cima da imagem 3D. Para o limite de render
  beta acrescenta um viewport escondido próprio que mostra a mesma cena 3D. Não toca no ficheiro de
  definições do jogo, e [ REDEFINIR ] repõe os valores originais.
- Para o seu painel usa a letra pixelizada que vem com o jogo instalado. A letra não está incluída aqui.
- O instalador (`setup/Setup.cs`, um pequeno programa Windows Forms, com os seus textos em
  `setup/Strings.cs`) leva o ficheiro do mod dentro e escreve exatamente as mesmas duas coisas que o
  `install.ps1`: o ficheiro do mod em `mods\` e o `override.cfg`. Encontra o jogo através da lista de
  bibliotecas do próprio Steam e não altera mais nada no teu PC. Para abrir no teu idioma, só lê a
  definição de idioma do ficheiro de opções do próprio jogo. Nenhum dos instaladores transfere nada.

## <a name="compatibility"></a>Compatibilidade

- Testado com o **Buckshot Roulette V2.2.0 (Steam)** no Windows.
- Menu e funcionalidades de jogo: só um jogador. As definições gráficas também se aplicam no multijogador.
- As atualizações do jogo podem estragar o mod. Se isso acontecer, basta removê-lo (instalador ou
  `uninstall.bat`) ou esperar por uma atualização.

## <a name="help-and-community"></a>Ajuda e comunidade

- **Perguntas e ajuda:** pergunta nas [Discussions → Q&A](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions/categories/q-a).
- **Dicas e ideias:** partilha-as nas [Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions).
- **Perguntas frequentes e resolução de problemas:** ver a [wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-pt).
- **Erros e correções de tradução:** abre uma [issue](https://github.com/Rheinwolf/buckshot-roulette-modmenu/issues/new/choose).
- **Contribuir:** ver o [CONTRIBUTING.md](CONTRIBUTING.md). Segue o [Código de conduta](CODE_OF_CONDUCT.md).
- **Problemas de segurança:** comunica-os em privado, ver o [SECURITY.md](SECURITY.md).
- **Acessibilidade:** ver o [ACCESSIBILITY.md](ACCESSIBILITY.md).

## <a name="credits"></a>Créditos

- **Mod:** feito por [Rheinwolf](https://github.com/Rheinwolf).
- **Ideia do item próprio *munição para o fim*:**
  [u/StinkySlinky1218](https://www.reddit.com/user/StinkySlinky1218/) no Reddit, que sugeriu itens próprios,
  por exemplo um que manda a munição atual para o fim. Obrigado!
- **Capturas de ecrã:** as imagens em `docs/` mostram o conteúdo do próprio jogo, renderizado pelo seu
  próprio motor com as definições do mod.
- **Buckshot Roulette:** um jogo de **Mike Klubnika**, publicado pela **CRITICAL REFLEX**. O mod corre
  dentro do jogo e usa a sua letra pixelizada, mas nenhum conteúdo do jogo está incluído neste
  repositório.

## <a name="license"></a>Licença

O código deste mod está sob a [licença MIT](../../LICENSE). O Buckshot Roulette e todo o conteúdo do jogo,
também o que se vê nas capturas de ecrã, pertencem aos respetivos donos.

## <a name="project-statistics"></a>Estatísticas do projeto

Quanto o mod cresceu mostra a tabela do [README em inglês](../../README.md#project-statistics), que é
atualizada automaticamente a cada alteração.
