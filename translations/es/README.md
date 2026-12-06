<!-- translation: README.md ffa1faeddd32051d -->
# <a name="buckshot-roulette--mod-menu"></a>Buckshot Roulette – menú de mods

<!-- languages -->
[English](../../README.md) · [Eesti](../et/README.md) · [Русский](../ru/README.md) · [Español (Latinoamérica)](../es-419/README.md) · **Español (España)** · [Français](../fr/README.md) · [Italiano](../it/README.md) · [日本語](../ja/README.md) · [한국어](../ko/README.md) · [Polski](../pl/README.md) · [Português](../pt/README.md) · [Deutsch](../de/README.md) · [Türkçe](../tr/README.md) · [Українська](../uk/README.md) · [简体中文](../zh-Hans/README.md) · [繁體中文](../zh-Hant/README.md)
<!-- /languages -->

> [!NOTE]
> Esta página se ha traducido del inglés con ayuda de IA. La versión principal es la [versión en inglés](../../README.md); si difieren, prevalece la versión en inglés. Las correcciones son muy bienvenidas: [cómo ayudar](../../CONTRIBUTING.md#translations).

> [!IMPORTANT]
> **Mod no oficial de fans creado por [Rheinwolf](https://github.com/Rheinwolf).** **No** soy el desarrollador de Buckshot Roulette, solo un aficionado a los mods.
> Buckshot Roulette es un juego de **Mike Klubnika** (editor: **CRITICAL REFLEX**). Este proyecto no está
> afiliado a ellos ni cuenta con su respaldo.
>
> **Este repositorio no contiene datos del juego:** ni archivos del juego, ni scripts extraídos, ni
> modelos, texturas o sonidos. Solo contiene el script del mod y sus instaladores (más capturas del juego
> en `docs/`). Necesitas tu propia copia del juego, comprada legalmente.

Un pequeño menú de mods para Buckshot Roulette (versión de Steam). Pulsa **F1** para abrirlo. En el menú
principal del juego, la línea con la versión del juego abajo a la izquierda muestra que el mod está
cargado, por ejemplo `V2.2.0 (STEAM) - VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)`. La primera vez que abres el
menú, se reproduce una breve introducción:

![Introducción](../../docs/intro.png)

![Menú de mods](../../docs/menu.png)

## <a name="what-the-engine-can-do"></a>Lo que puede hacer el motor

El motor propio del juego, con los ajustes gráficos del mod al máximo y renderizado a
**15360×8640 (16K)**. Ni una sola textura o modelo nuevo: solo lo que trae el juego instalado.

[![La mesa del repartidor, renderizada a 15360x8640 y reducida a 3840x2160](../../docs/render-table-4k.jpg)](../../docs/render-table-4k.jpg)

![Izquierda: la imagen propia del juego a 960x540. Derecha: la misma vista, renderizada a 15360x8640](../../docs/render-compare.jpg)

![La cara del repartidor: 192x108 píxeles en el original, 3072x1728 píxeles con el mod](../../docs/render-zoom.jpg)

<details>
<summary>Más renders</summary>

![La vista del jugador sobre la mesa](../../docs/render-player-view.jpg)

![La vista del jugador: original y mod lado a lado](../../docs/render-compare-player-view.jpg)

![El repartidor de cerca](../../docs/render-dealer.jpg)

![El aseo](../../docs/render-restroom.jpg)

![El desfibrilador y la radiocasete](../../docs/render-defibrillator.jpg)

![El club](../../docs/render-club.jpg)

![Un cliente del club](../../docs/render-smoker.jpg)
</details>

*Cómo se hicieron:* cada imagen es un solo cuadro de 15360×8640, renderizado en una GeForce RTX 3050
(6 GB) a cerca de 1 cuadro por segundo y luego reducido a 4K o 1080p. Ajustes: filtrado anisotrópico 16x,
resolución de sombras 16384, filtro de sombras Ultra, FXAA, anti-bandas, filtro retro desactivado. La
cámara está en las posiciones de cámara propias del juego. Para estas imágenes la escena se ejecutó sin
los scripts del juego, así que no hay nada sobre la mesa y las marcas de clic `[ ]` siempre se ven. El lado
«original» es la imagen propia del juego a 960×540 con su filtro retro, ampliada sin suavizado. En el
juego, ese mismo tamaño es resolución 3D 4320p con 200 % de supermuestreo y límite de render 8x en una
pantalla de 1080p o 1440p (ver [Límite de render beta](#beta-render-limit)).

## <a name="features"></a>Funciones

| Opción | Por defecto | Qué hace | Clasificación y logros |
|---|---|---|---|
| **Ayuda de memoria** | **sí** | Muestra cuántas balas cargadas y de fogueo quedan. El juego anuncia estos números él mismo cuando carga la escopeta; solo tendrías que llevar la cuenta. Debajo de los números, un contorno gris por bala. Una bala que viste con el **teléfono desechable** o la **lupa** toma su color y se va moviendo a medida que se disparan balas. | siguen abiertos |
| **Panel grande** | no | Duplica el tamaño del panel de balas. | sin efecto |
| **Registro de depuración** | no | Escribe lo que hace el mod, los FPS, los tirones y los errores en `mods\buckshot_modmenu.log` en la carpeta del juego, línea por línea a medida que ocurre. Como máximo 128 MB, conservado entre sesiones, para poder rastrear problemas después. Ver [Registro de depuración](#debug-log). | sin efecto |
| **Trampas** | no | Abre la página de trampas con cuatro pestañas: el orden de las balas, invulnerable, rellenar tus vidas, el repartidor a 1 vida, elegir el objeto que sacas, tus objetos por carga, invertir la bala en la recámara, daño doble y esposas infinitas. Ver [Trampas](#cheats). | bloqueados |
| **Mods** | original | Abre la página de mods con tres pestañas: *el repartidor lo sabe todo* (una partida hardcore), vidas, balas y objetos por carga, el pool de objetos y un objeto propio que manda la bala de la recámara al fondo, con F2 o como objeto real del maletín. Ver [Mods](#mods). | bloqueados |
| **Gráficos** | original | Abre la página de gráficos con tres pestañas: resolución 3D hasta 8K, supermuestreo, un límite de render beta hasta 16x, MSAA, FXAA, TAA, filtros de texturas, calidad de sombras, resplandor, el filtro retro, brillo, nitidez, anti-bandas, VSync, un límite de FPS, y dónde se ubican el contador de FPS y el panel de balas. Ver [Gráficos](#graphics). | sin efecto |

Mientras juegas, el **panel de balas** (arriba a la izquierda, salvo que lo muevas en la página de
gráficos) siempre muestra si la partida actual todavía contaría para la clasificación. Los números y la
fila de balas se quedan en pantalla toda la partida, también entre dos cargas («CARGADAS 0 DE FOGUEO 0»),
así que el panel no aparece y desaparece:

![Panel de balas](../../docs/hud.png)

*Izquierda: solo la ayuda de memoria. El teléfono desechable mostró que la bala 3 está cargada, el resto es
desconocido (gris). Centro: orden de las balas y el repartidor lo sabe todo juntos, un duelo de igual a igual
(DUELO). Derecha: el repartidor lo sabe todo solo, una partida hardcore (HARDCORE), más otros mods (MODS): el
objeto propio *bala al fondo*, con dos usos restantes en esta carga.*

## <a name="cheats"></a>Trampas

La fila **Trampas** abre una página con cuatro pestañas: **CONOCIMIENTO**, **VIDAS**, **OBJETOS** y
**ESCOPETA**. Todo está desactivado por defecto. Una estrella (\*) junto al nombre de una pestaña significa
que algo en esa pestaña está activado. **Haz clic** en un ajuste para pasar al siguiente valor y **clic
derecho** para volver. **[ RESTABLECER ]** desactiva todas las trampas.

Cada trampa cuesta la partida en la que se usó: **sin clasificación, sin logros de Steam**, ver
[Juego limpio y clasificación](#fairness-and-leaderboard).

![Página de trampas, pestaña CONOCIMIENTO](../../docs/cheats.png)

<details>
<summary>Las pestañas VIDAS, OBJETOS y ESCOPETA</summary>

![Página de trampas, pestaña VIDAS](../../docs/cheats-lives.png)

![Página de trampas, pestaña OBJETOS](../../docs/cheats-items.png)

![Página de trampas, pestaña ESCOPETA](../../docs/cheats-shotgun.png)
</details>

*Valores de ejemplo.*

| Pestaña | Trampa | Valores | Qué hace |
|---|---|---|---|
| CONOCIMIENTO | **Orden de las balas** | **No**, Sí | Colorea cada bala en el panel de balas, así ves el orden exacto todo el tiempo. La bala de la recámara está marcada en amarillo. Ya no sacas la lupa ni el teléfono desechable, no te servirían de nada: en su lugar salen más a menudo tus otros objetos. El repartidor los sigue recibiendo. (Hasta v1.5.1 se llamaba *modo trampa*.) |
| VIDAS | **Invulnerable** | **No**, Sí | Los disparos y la medicina caducada no te quitan vidas. |
| VIDAS | **Rellenar vidas** | [ USAR ] | Tus vidas vuelven al máximo. Solo en tu turno. |
| VIDAS | **Repartidor a 1 vida** | [ USAR ] | El repartidor baja a 1 vida. Solo en tu turno. |
| OBJETOS | **Elegir objeto** | **Aleatorio**, uno de los 9 objetos, *bala al fondo* | Cada objeto que sacas del maletín es este. Tiene que estar en el pool de objetos de la partida actual (ver [Mods](#mods)); si no, la fila dice «NO ESTÁ EN EL POOL» y sacas al azar. *Bala al fondo* solo funciona mientras sale del maletín. |
| OBJETOS | **Tus objetos por carga** | **Original**, 1 a 8 | Cuántos objetos sacas por carga. El repartidor conserva su cantidad. |
| ESCOPETA | **Invertir bala en la recámara** | [ USAR ] | La cargada pasa a ser de fogueo y la de fogueo pasa a ser cargada. Solo en tu turno. |
| ESCOPETA | **Daño doble** | **No**, Sí | Tus disparos al repartidor le quitan el doble de vidas. |
| ESCOPETA | **Esposas infinitas** | **No**, Sí | Un repartidor esposado sigue esposado hasta la siguiente carga. |

Los botones **[ USAR ]** actúan una vez y necesitan tu turno: si no es tu turno o no hay nada que hacer
(por ejemplo, tus vidas ya están al máximo), el botón lo dice.

## Mods

La fila **Mods** abre una página con tres pestañas: **REGLAS**, **POOL DE OBJETOS** y **OBJETOS PROPIOS**. Los
mods cambian las reglas de una partida en lugar de ayudarte: *el repartidor lo sabe todo* incluso la hace
mucho más difícil. Todo empieza con las reglas propias del juego, y **[ RESTABLECER ]** las devuelve. Como las
trampas, un mod cuesta la partida: **sin clasificación, sin logros de Steam**.

![Página de mods, pestaña REGLAS](../../docs/mods.png)

<details>
<summary>Las pestañas POOL DE OBJETOS y OBJETOS PROPIOS</summary>

![Página de mods, pestaña POOL DE OBJETOS](../../docs/mods-pool.png)

![Página de mods, pestaña OBJETOS PROPIOS](../../docs/mods-custom.png)
</details>

*Valores de ejemplo. Con el orden de las balas activado, la lupa y el teléfono desechable muestran SOLO EL
REPARTIDOR.*

| Pestaña | Mod | Valores | Qué hace |
|---|---|---|---|
| REGLAS | **El repartidor lo sabe todo** | **No**, Sí | El repartidor conoce cada bala, todo el tiempo. Solo, es una partida hardcore: el panel de balas muestra HARDCORE. Junto con la trampa *orden de las balas*, los dos lados lo saben todo: un duelo de igual a igual, mostrado como DUELO. El repartidor ya no saca la lupa ni el teléfono desechable, en su lugar salen más a menudo sus otros objetos. (Hasta v1.5.1 se llamaba *modo duelo*.) |
| REGLAS | **Vidas** | **Original**, 1 a 6 | Las vidas de los dos lados al comienzo de una ronda. Un cambio se ve a partir de la siguiente ronda. |
| REGLAS | **Balas por carga** | **Original**, 2 a 8 | Cuántas balas entran en la escopeta por carga. Las cargadas y las de fogueo mantienen más o menos la mezcla del juego. |
| REGLAS | **Objetos por carga** | **Original**, 0 a 8 | Cuántos objetos sacan tú y el repartidor por carga, también en la primera ronda. 0 = sin objetos. |
| POOL DE OBJETOS | **Serrucho, lupa, cerveza, paquete de cigarrillos, esposas, medicina caducada, teléfono desechable, adrenalina, inversor** | **Original**, Sí, No | Qué objetos pueden salir del maletín. *Sí* = también en un modo de juego que deja fuera ese objeto (el juego principal solo tiene los cinco primeros). *No* = nunca. Si el pool quedara demasiado pequeño para el juego, se usa el propio del juego y la página lo indica. |
| OBJETOS PROPIOS | **Bala al fondo** | **No**, 1 a 3 | Un objeto propio solo para ti, que puedes usar hasta ese número de veces por carga: la bala de la recámara va al fondo de la escopeta y sube la siguiente. Úsalo en tu turno con **F2**, o con **[ USAR ]** en la fila de abajo. El panel de balas muestra cuántos usos quedan. |
| OBJETOS PROPIOS | **En el maletín** | **No**, 1 a 3 | *Bala al fondo* como objeto real: una bala amarilla que sale del maletín como los demás objetos, solo para ti, como máximo ese número a la vez en tu mesa. Cógela en tu turno para usarla. Funciona por su cuenta: la fila de arriba puede quedarse desactivada. |

**Bala al fondo** funciona como un objeto que no está en el maletín. Lo que tú y el repartidor sabíais de las
balas se mueve con ellas: una bala que viste con la lupa sigue siendo conocida al fondo, y el repartidor
olvida la bala de la recámara que conocía (con *el repartidor lo sabe todo* conoce la nueva al instante). Con
una sola bala no hay nada que mandar al fondo, y justo después del inversor, mientras no conozcas la bala de
la recámara, espera hasta que la conozcas. El mod solo ocupa F2 mientras el objeto está activado.

**En el maletín** (desde v1.8.0), el mismo objeto es uno real: una bala amarilla de escopeta que sacas junto
con tus otros objetos. El repartidor nunca la recibe ni te la quita. Pasa el ratón por encima para leer qué
hace, y cógela en tu turno: la bala de la recámara va al fondo, con el sonido del juego de una bala al
cargarse. Mientras no pueda hacer nada (queda una sola bala, o justo después del inversor mientras no conozcas
la bala de la recámara), el juego no te deja cogerla, como cualquier objeto que no se puede usar en ese
momento, y te la quedas para después. La trampa *elegir objeto* también puede elegirla.

![Bala al fondo en tu lado de la mesa](../../docs/briefcase-item.jpg)

*La bala amarilla en tu lado de la mesa, junto a un inversor, una cerveza y una lupa. El filtro retro del
juego suaviza su amarillo.*

**La lupa y el teléfono desechable** solo muestran balas, así que no le sirven a un lado que conoce cada
bala. Con *orden de las balas* activado, tú ya no los sacas; con *el repartidor lo sabe todo* activado, el
repartidor ya no los saca. Sus filas en el pool de objetos muestran entonces en amarillo quién los sigue
recibiendo: SOLO EL REPARTIDOR, SOLO TÚ, o NO cuando los dos lados lo saben todo. Pon una fila en **Sí** para
mantener ese objeto para los dos lados.

## <a name="graphics"></a>Gráficos

La fila **Gráficos** abre una página propia con tres pestañas: **CALIDAD**, **DETALLES** y **PANTALLA**.
Haz clic en una pestaña para cambiar a ella. Una estrella (\*) junto al nombre de una pestaña significa que
al menos un ajuste en esa pestaña es distinto del original. **Haz clic** en un ajuste para pasar al
siguiente valor y **clic derecho** para volver al anterior. Cada ajuste empieza con el aspecto original del
juego, y **[ RESTABLECER ]** lo devuelve todo en cualquier momento.

![Página de gráficos, pestaña CALIDAD](../../docs/graphics.png)

<details>
<summary>Las pestañas DETALLES y PANTALLA</summary>

![Página de gráficos, pestaña DETALLES](../../docs/graphics-details.png)

![Página de gráficos, pestaña PANTALLA](../../docs/graphics-screen.png)
</details>

*Valores de ejemplo.*

**CALIDAD**

| Ajuste | Valores | Qué hace |
|---|---|---|
| **Resolución 3D** | **Original**, 720p, 1080p, 1440p, 2160p (4K), 2880p (5K), 3240p (6K), 4320p (8K), Nativa | La resolución a la que se renderiza la escena 3D. *Original* es el 960×540 del juego. *Nativa* es tu pantalla. Los valores por encima de tu pantalla también funcionan: la escena se renderiza más grande y se reduce. En cuanto esto no es *Original*, los textos y menús también se dibujan nítidos a la resolución de la ventana. |
| **Supermuestreo** | **No**, 125 %, 150 %, 200 % | Multiplica la resolución 3D que elegiste, la renderiza y la reduce, para obtener los bordes más limpios. Muy exigente. También funciona con *Original*: 200 % renderiza 1920×1080 y mantiene el aspecto pixelado. |
| **Límite de render** | **2x**, 4x (beta), 8x (beta), 16x (beta) | Cuánto puede superar la resolución 3D a tu pantalla, por lado. 2x es el límite propio del motor. 4x, 8x y 16x son una beta que va más allá, ver [Límite de render: ¿2x o 4x-16x?](#render-limit-2x-or-4x-16x). **Desactiva antes MSAA y TAA**, o el juego puede congelarse. Solo tiene efecto cuando la resolución 3D no es *Original*. |
| **Escalado** | **Bilineal**, FSR 1.0 | Cómo se amplía la imagen 3D cuando es más pequeña que la ventana (por ejemplo 720p en un monitor de 1440p). FSR 1.0 es más nítido. Sin efecto a resolución nativa o superior. |
| **MSAA** | **No**, 2x, 4x, 8x | Suaviza los bordes de los objetos 3D. Cuesta mucho rendimiento. |
| **FXAA** | **No**, Sí | Suaviza los bordes como efecto posterior. Casi no cuesta nada, la imagen queda un poco más suave. |
| **TAA** | **No**, Sí | Suaviza los bordes y el parpadeo a lo largo de varios cuadros. Puede emborronar en movimiento. |

**DETALLES**

| Ajuste | Valores | Qué hace |
|---|---|---|
| **Filtro de texturas** | **Original**, Bilineal, Trilineal, Anisotrópico 2x, 4x, 8x, 16x | *Original* mantiene la mezcla del juego de texturas pixeladas y suaves. Los demás valores aplican un mismo filtro a todas las texturas 3D. El filtrado anisotrópico mantiene las texturas nítidas en ángulos planos, por ejemplo la mesa. Se aplica al instante, sin reiniciar. |
| **Resolución de sombras** | 32, 64, 128, 256, 512, 1024, 2048, **4096**, 8192, 16384, 32768, 65536, 131072, 262144 px | El tamaño del mapa de sombras de las luces. Los valores más altos dan bordes de sombra más nítidos, pero necesitan más memoria gráfica y cuestan tasa de cuadros. En 2048 los bordes se ven claramente dentados, y por debajo la mayoría de las sombras se desvanecen. El mod comprueba la textura más grande que permite tu tarjeta gráfica (16384 o 32768 en las tarjetas actuales): por encima usa ese límite y añade «(MÁX)» al valor. Ver [La resolución de sombras en detalle](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Graphics-es#shadow-resolution-in-detail). |
| **Filtro de sombras** | Duro, Muy bajo, **Bajo**, Medio, Alto, Ultra | Qué tan suaves son los bordes de las sombras. *Duro* no tiene ningún suavizado. Alto y Ultra cuestan mucha tasa de cuadros. |
| **Resplandor** | **No**, Bajo, Alto | Un brillo suave alrededor de luces y superficies brillantes. No forma parte del aspecto original. |

**PANTALLA**

| Ajuste | Valores | Qué hace |
|---|---|---|
| **Brillo** | 50 %, 70 %, 85 %, **100 %**, 115 %, 130 %, 150 %, 175 %, 200 % | Hace la escena 3D más clara o más oscura. Los menús, los textos y el panel del mod se quedan como están. Los fundidos propios del juego siguen funcionando por encima. |
| **Nitidez** | **No**, 25 %, 50 %, 75 %, 100 % | Un filtro de nitidez sobre la imagen 3D, para bordes y texturas más definidos, también después de FXAA o TAA. Los menús y textos no se afilan. Casi no cuesta tasa de cuadros. |
| **Filtro retro** | **Sí**, No | La reducción de colores propia del juego. Está activado por defecto, como en el original. Desactívalo para tener degradados de color suaves. |
| **Anti-bandas** | **No**, Sí | Suaviza los escalones de color visibles en los degradados oscuros. Funciona mejor con el filtro retro desactivado, porque el filtro retro añade sus propios escalones de color a propósito. |
| **VSync** | **Sí**, No, Adaptativo, Rápido | *Sí* sincroniza con tu monitor, sin tearing. *No* permite más FPS, pero la imagen puede cortarse. *Adaptativo* solo se corta cuando la tasa de cuadros baja de la del monitor. *Rápido* (mailbox) no tiene tearing y tiene menos retraso de entrada; no todos los drivers gráficos lo admiten. |
| **Límite de FPS** | **No**, 30, 60, 90, 120, 144, 165, 240 | Limita la tasa de cuadros. Menos calor y ruido de ventiladores, sobre todo con VSync desactivado. |
| **Mostrar FPS** | **No**, Arriba a la derecha, Abajo a la derecha, Abajo al centro, Abajo a la izquierda, Arriba a la izquierda, Arriba al centro | Muestra la tasa de cuadros y la resolución 3D actual en el lugar elegido, por ejemplo `60 FPS - 1920X1080`. |
| **Panel de balas** | **Arriba a la izquierda**, Arriba al centro, Arriba a la derecha, Abajo a la derecha, Abajo al centro, Abajo a la izquierda | Dónde se ubica el panel de balas (números, fila de balas y línea de clasificación) durante una partida. A la derecha o en el centro, su texto se alinea con ese lado. Si el contador de FPS usa el mismo lugar, se coloca justo encima del panel de balas en lugar de taparlo. |

**Negrita** = el aspecto original del juego y el valor por defecto.

- Los ajustes se guardan y se vuelven a aplicar en el siguiente inicio. Los ajustes de versiones anteriores
  se conservan; los ajustes nuevos empiezan en el original. Un contador de FPS que estaba «activado» antes
  de v1.5.0 se queda arriba a la derecha.
- Solo cambian cómo se dibuja el juego en tu propia pantalla. Nunca afectan la clasificación.
- **Rendimiento:** el juego ya es exigente en algunas salas. Con gráficos débiles o integrados, *Nativa* o
  más puede reducir la tasa de cuadros a la mitad. Si va a tirones, prueba 720p o 1080p con FSR 1.0 y FXAA.
- **Límite del motor:** el juego funciona con Godot 4.1, que renderiza la escena 3D como máximo al doble de
  la resolución de tu pantalla por lado (cuatro veces los píxeles). Si la resolución y el supermuestreo
  juntos piden más de lo que permite el límite de render, el mod usa el máximo y el contador de FPS añade
  «(MÁX)». Con límite de render 2x, el máximo en una pantalla de 1440p es 5120×2880 (5K), y en una pantalla
  4K es 7680×4320 (8K). Godot 4.1 no tiene SMAA; para bordes aún más suaves, añade MSAA, FXAA o TAA.
- **Otras relaciones de aspecto** (16:10, 21:9, ...): el juego siempre muestra una imagen 16:9 y llena el
  resto con barras negras. Los valores de resolución se refieren a la altura de esa imagen 16:9, así que
  funcionan en cualquier pantalla.
- Los ajustes de v1.1.0 se conservan. Los antiguos valores de resolución 150 % y 200 % pasan a ser
  *Nativa* con supermuestreo de 150 % o 200 %.
- **No se ofrecen:** la oclusión ambiental (SSAO, SSIL), los reflejos en espacio de pantalla y un brillo
  sin bloom se probaron en las escenas del juego y no cambian nada visible ahí. El campo de visión no se
  puede cambiar, porque el juego lo fija él mismo en cada cuadro.

### <a name="render-limit-2x-or-4x-16x"></a>Límite de render: ¿2x o 4x-16x?

El límite de render decide cuánto más grande que tu pantalla puede ser la imagen 3D, **por lado**. Solo
importa cuando la resolución 3D y el supermuestreo juntos piden más del doble de tu pantalla.

- **2x** (por defecto) es lo que el motor del juego puede hacer por sí mismo: hasta el doble del ancho y
  el doble del alto de tu pantalla, o sea cuatro veces los píxeles. Seguro y estable en cualquier PC.
- **4x, 8x y 16x** son una **beta** del mod: hasta 4, 8 o 16 veces por lado. El mod renderiza la escena en
  una imagen oculta mucho más grande y la reduce dentro de la ventana. Los bordes y los detalles finos
  quedan todavía más limpios, pero es **extremadamente exigente** y está pensado para tarjetas gráficas
  potentes. Desactiva antes MSAA y TAA.

Ejemplo en una **pantalla de 1080p** (1920×1080):

| Límite de render | Imagen 3D más grande | Necesario para |
|---|---|---|
| **2x** | 3840×2160 (4K) | hasta 2160p, o 1080p con 200 % de supermuestreo |
| 4x (beta) | 7680×4320 (8K) | 4320p, o 2160p con 200 % de supermuestreo |
| 8x (beta) | 15360×8640 (16K) | 4320p con 200 % de supermuestreo, lo máximo que ofrece el mod |
| 16x (beta) | aquí igual que 8x | solo en pantallas más pequeñas que 1080p, por ejemplo 1366×768 |

Si eliges más de lo que permite el límite de render, el mod renderiza tanto como este permite y el
contador de FPS añade «(MÁX)». Así que el límite de render es un tope de seguridad: déjalo en 2x a menos
que de verdad quieras ir más alto.

### <a name="beta-render-limit"></a>Límite de render beta

Los límites de render **4x**, **8x** y **16x** van más allá del 2x del motor. La ventana deja entonces de
dibujar el 3D por sí misma. Una imagen oculta 2, 4 u 8 veces el tamaño de la imagen de tu pantalla vuelve a
renderizar la escena hasta 2x, y un filtro la promedia de vuelta dentro de la ventana. Los efectos de
pantalla propios del juego, como el filtro retro, siguen encima. Los clics funcionan como siempre.

- **Es una beta y es extremadamente exigente.** Pensada para probar lo que puede hacer una tarjeta gráfica
  potente. Una GPU Intel integrada logró cerca de 1 FPS a 10240×5760, y una GeForce RTX 3050 (6 GB) cerca
  de 1 FPS a 15360×8640 (ver [Lo que puede hacer el motor](#what-the-engine-can-do)).
- **La imagen más grande es 15360×8640 (16K):** 4320p con 200 % de supermuestreo. El límite de render que
  necesita depende de tu pantalla: 4x en una pantalla 4K, 8x en 1080p y 1440p, 16x en pantallas más
  pequeñas como 1366×768. Si el límite de render es menor, el mod renderiza tanto como este permite y el
  contador de FPS añade «(MÁX)». Además, Godot 4.1 limita cualquier imagen 3D a 16384 píxeles por lado, en
  cualquier tarjeta gráfica.
- **Desactiva MSAA y TAA antes de pasar de 2x.** También funcionan en la beta, pero multiplican la memoria
  gráfica. Medido en una GPU Intel integrada: cerca de 26 bytes por píxel sin ellos, más cerca de 102 para
  MSAA 8x y 53 para TAA. A 15360×8640 eso es cerca de 3,5 GB sin MSAA y cerca de 17 GB con MSAA 8x. Otras
  tarjetas son distintas. Cuando se acaba la memoria gráfica, el juego se congela y hay que cerrarlo desde
  el Administrador de tareas.
- **Protección contra fallos:** si el juego no se cierra bien mientras la beta está activada, el siguiente
  inicio vuelve al límite de render 2x y muestra un aviso breve.

## <a name="languages"></a>Idiomas

El mod sigue automáticamente el **ajuste de idioma propio del juego**, también cuando lo cambias en el menú
de opciones del juego mientras el juego está abierto. No hay nada que configurar.

Habla los 16 idiomas que admite el juego: inglés, estonio, ruso, español (Latinoamérica), español (España), francés, italiano, japonés, coreano, polaco, portugués, alemán, turco, ucraniano, chino
simplificado y chino tradicional. Cuando es posible, las traducciones usan los términos propios del juego
(por ejemplo las palabras para las balas cargadas y de fogueo, el repartidor y «Double or Nothing»).

El **instalador** habla los mismos 16 idiomas. Se abre en el idioma en el que juegas. Si todavía no has iniciado el juego, usa el idioma de Windows, o inglés si ese no es uno de los 16. El botón de idioma
arriba a la derecha lo cambia. `install.bat` y `uninstall.bat` están en inglés.

Las traducciones se escribieron para este mod y no son oficiales. Si algo suena mal en tu idioma, abre
con confianza un issue o un pull request.

**La documentación también está en los 16 idiomas:** este README, [CONTRIBUTING.md](CONTRIBUTING.md),
[SECURITY.md](SECURITY.md), [ACCESSIBILITY.md](ACCESSIBILITY.md), [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)
y la [wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-es). La barra de idiomas arriba de
cada página la cambia. Las traducciones se hicieron con ayuda de IA y siguen el texto en inglés, que sigue
siendo la versión principal: si alguna vez difieren, vale el texto en inglés. Las correcciones son muy
bienvenidas, ver [CONTRIBUTING.md](CONTRIBUTING.md#translations). Los issues, las discusiones y los pull
requests se pueden escribir en tu propio idioma.

## <a name="installation"></a>Instalación

> [!IMPORTANT]
> Usa siempre el [release más reciente](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest).
> Todas las versiones anteriores siguen en GitHub para que la historia esté completa, pero sus
> instaladores tienen problemas de seguridad conocidos: ver [Problemas conocidos en versiones anteriores](SECURITY.md#known-problems-in-older-versions).

### <a name="option-1-the-setup-easiest"></a>Opción 1: el instalador (lo más fácil)

1. Descarga **`buckshot-roulette-modmenu-vX.Y.Z-setup.exe`** del
   [release más reciente](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest) y
   ejecútalo.
2. El instalador encuentra el juego solo, también en otras bibliotecas de Steam. Si no puede, haz clic en
   **Cambiar...** y elige `Buckshot Roulette.exe` en la carpeta del juego (en Steam: clic derecho en el
   juego, luego *Administrar > Explorar archivos locales*).
3. Haz clic en **Instalar**, luego en **Iniciar el juego** y pulsa **F1**. Puedes cerrar el instalador
   enseguida.

El instalador se abre en el idioma de tu juego; el botón con el globo arriba a la derecha lo cambia.

<p>
  <img src="../../docs/setup.png" width="49%" alt="El instalador encontró el juego y está listo para instalar">
  <img src="../../docs/setup-done.png" width="49%" alt="El instalador terminó: inicia el juego y pulsa F1">
</p>

Para **actualizar**, descarga el instalador más nuevo y haz clic en **Actualizar a X.Y.Z**. Tus ajustes se
conservan. La misma ventana también tiene **Reparar** y **Quitar el mod**. No necesita nada más: Windows 10
y 11 ya traen el .NET Framework 4 que usa.

> [!NOTE]
> El instalador no está firmado (un certificado de firma de código cuesta dinero cada año), así que
> Windows puede mostrar **«Windows protegió su PC»**. Haz clic en **Más información** y luego en
> **Ejecutar de todas formas**. Tu navegador también puede preguntar si quieres conservar el archivo. Las
> notas de la versión indican la suma SHA256 del archivo, así que puedes comprobarla con
> `Get-FileHash .\buckshot-roulette-modmenu-vX.Y.Z-setup.exe`, y su código fuente está en
> [`setup/`](../../setup/Setup.cs). Si prefieres no ejecutar un exe, usa la opción 2.

### <a name="option-2-the-zip-with-installbat"></a>Opción 2: el zip con install.bat

1. Descarga **`buckshot-roulette-modmenu-vX.Y.Z.zip`** del
   [release más reciente](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest) y
   descomprímelo.
2. Haz doble clic en **`install.bat`**. El instalador encuentra la instalación de Steam automáticamente,
   también en otras bibliotecas de Steam.
3. Inicia el juego. Abajo a la izquierda del menú principal, después de la versión del juego ahora aparece
   `- VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)` (con la versión del mod que instalaste). Pulsa **F1**.

Si el juego está en otro lugar, indica a mano la carpeta que contiene `Buckshot Roulette.exe`:

```powershell
.\install.ps1 -GamePath "D:\SteamLibrary\steamapps\common\Buckshot Roulette\Buckshot Roulette_windows"
```

Si el instalador dice «No write access», haz clic derecho en `install.bat` y elige **Ejecutar como
administrador** (Steam suele estar instalado en `C:\Program Files (x86)`). El instalador ofrece él mismo
un botón **Ejecutar como administrador** para esto.

Por seguridad, los dos instaladores se niegan a trabajar si la carpeta del juego, la carpeta `mods` o uno
de los archivos que escriben es un enlace (un enlace simbólico, una unión o un enlace duro), y mantienen
las carpetas abiertas mientras trabajan, así que nunca se los puede engañar para que escriban en otro
lugar. Los detalles están en [SECURITY.md](SECURITY.md).

<details>
<summary>Instalación manual</summary>

1. En la carpeta del juego (donde está `Buckshot Roulette.exe`), crea una carpeta `mods` y copia dentro
   `mods/buckshot_modmenu.gd`.
2. Junto al exe, crea un archivo `override.cfg` (UTF-8 sin BOM). La ruta debe ser **absoluta** y usar
   barras normales `/`:

   ```ini
   [autoload]

   BuckshotModMenu="C:/Program Files (x86)/Steam/steamapps/common/Buckshot Roulette/Buckshot Roulette_windows/mods/buckshot_modmenu.gd"
   ```

Si ya existe un `override.cfg`, añádele la entrada `[autoload]`.
</details>

## <a name="usage"></a>Uso

- En el menú principal del juego, `- VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)` junto a la versión del juego
  muestra que el mod está funcionando y qué versión tienes. Si no aparece, el juego no cargó el mod (ver la
  página [Solución de problemas](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Troubleshooting-es)).
  Si has movido el juego a otra carpeta o unidad, vuelve a ejecutar el instalador: el juego encuentra el mod
  por la ruta completa que se escribió al instalarlo.
- **F1** abre y cierra el menú. La primera vez en cada sesión de juego se reproduce la introducción: un
  clic muestra todo el texto, el siguiente abre el menú.
- **Esc** vuelve atrás: de una página a la página principal, y desde la página principal sale del menú.
  Retroceso y los botones Start y B de un mando hacen lo mismo, como en el menú del propio juego. Mientras el
  menú está abierto, mantener Esc no te saca del juego por accidente.
- **F2** usa en tu turno el objeto propio *bala al fondo*, si está activado (página de mods, pestaña OBJETOS
  PROPIOS). Si no, F2 sigue siendo del juego.
- Haz clic en una opción para cambiarla. **Trampas**, **Mods** y **Gráficos** abren una página propia.
- En esas páginas, las pestañas cambian entre los grupos de ajustes. Un clic pasa un ajuste al siguiente
  valor y un clic derecho al anterior. **[ RESTABLECER ]** devuelve toda la página al original y
  **[ VOLVER ]** regresa a la página principal.
- Para activar la primera trampa o el primer mod en medio de una partida limpia, tienes que hacer clic una
  segunda vez dentro de 4 segundos, así no te quedas sin clasificación ni logros por accidente.
- Mientras el menú está abierto, el juego no recibe ninguna entrada.
- Los ajustes se guardan en `%APPDATA%\Godot\app_userdata\Buckshot Roulette\buckshot_modmenu.cfg`. Los
  ajustes de versiones anteriores se conservan: el *modo trampa* pasa a ser la trampa *orden de las
  balas*, y el *modo duelo* el mod *el repartidor lo sabe todo*.

### <a name="debug-log"></a>Registro de depuración

Activa **Registro de depuración** en el menú cuando quieras rastrear un problema. El mod escribe entonces
en `mods\buckshot_modmenu.log` en la carpeta del juego, con una marca de tiempo en cada línea y guardando
al instante, así que no se pierde nada si el juego se cierra o se congela:

- el inicio y el final de cada sesión de juego (un inicio sin final significa que el juego se cerró o se
  congeló), tu sistema (versión de Windows, CPU, tarjeta gráfica, y la versión del driver si el registro
  está activado al iniciar el juego) y todos los ajustes del mod,
- todo lo que hace el mod (opciones, trampas y mods, cambios gráficos, protección de la clasificación y de
  los logros),
- lo que todos en la mesa ven de todas formas: cada nueva carga con sus números y cada bala que se dispara
  o se expulsa. El orden oculto solo aparece mientras *orden de las balas* o *el repartidor lo sabe todo* está
  activado, cuando la partida ya no cuenta de todas formas,
- los FPS, la resolución 3D y la memoria gráfica cada 10 segundos, y los tirones,
- las líneas de error del propio registro del juego de tu última sesión de juego. Las otras ejecuciones del
  exe del juego entre medio (por ejemplo pruebas del mod o herramientas) se saltan, así que sus errores
  nunca aparecen como tuyos.

El registro guarda hasta 128 MB: cuando `buckshot_modmenu.log` llega a 64 MB, pasa a ser
`buckshot_modmenu.old.log` (reemplazando al anterior) y empieza un archivo nuevo. Los Steam ID y tu nombre
de usuario de Windows se ocultan: el nombre pasa a ser `<user>` dondequiera que sea un nombre de carpeta en
una ruta, también fuera de `C:\Users` (por ejemplo en una biblioteca de Steam como
`D:\<name>\SteamLibrary`). Si no se puede escribir en la carpeta del juego, el registro va junto a los
ajustes.

## <a name="fairness-and-leaderboard"></a>Juego limpio y clasificación

- El juego solo sube una puntuación en el modo **«Double or Nothing»**, al final de una partida.
- La **ayuda de memoria** solo muestra lo que podrías recordar tú mismo: los números que el juego anuncia
  cuando carga la escopeta, menos las balas que se dispararon o se expulsaron delante de ti. Por eso la
  clasificación sigue abierta con ella. Si un **inversor** invierte la bala de la recámara, la ayuda de
  memoria no lo revela. Muestra «EN LA RECÁMARA: INVERTIDA, DESCONOCIDA» y los números de antes.
- También colorea las balas que **tú** viste con el teléfono desechable o la lupa, y las sigue mientras se
  disparan, se expulsan o se invierten balas. Es la misma información que te mostró el juego. Las balas
  que mira el repartidor siguen en gris. Después de la siguiente carga, todo vuelve a ser desconocido.
- En cuanto **una trampa o un mod** estuvo activado durante una partida, aunque sea brevemente, o se usó un
  botón de trampa, esa partida queda marcada. El mod bloquea entonces la subida de la puntuación de
  exactamente esa partida e impide que los **logros de Steam** del juego se desbloqueen hasta que termine
  la partida. Desactivarlo de nuevo no quita la marca. Una partida nueva empieza limpia. El menú y el panel
  de balas siempre dicen si la partida actual todavía cuenta.
- *El repartidor lo sabe todo* hace el juego más difícil, no más fácil, pero cambia las reglas, así que cuenta
  como mod igual que todos los demás.
- Si la subida o los logros no se pueden bloquear con seguridad (por ejemplo después de una actualización
  del juego), las trampas y los mods no tienen efecto en esa partida; el menú dice entonces «TRAMPAS
  SIN EFECTO (FALTA LA PROTECCIÓN)». Así, el mod nunca sube una puntuación con trampa ni
  desbloquea un logro en una partida con trampas o mods.
- En **multijugador**, el menú y todas las funciones de juego están desactivados. Solo siguen activos los
  ajustes gráficos que elegiste, porque solo cambian cómo se dibuja el juego en tu propia pantalla.

Si la ayuda de memoria se considera justa en una clasificación lo deciden, en última instancia, el
desarrollador y la comunidad. El mod solo muestra información que el propio juego anuncia.

## <a name="uninstall"></a>Desinstalación

Ejecuta el instalador y haz clic en **Quitar el mod**, o haz doble clic en **`uninstall.bat`** del zip.
Los dos quitan el `override.cfg` (solo si lo escribió este mod), restauran un `override.cfg` que se haya
respaldado durante la instalación, y borran el archivo del mod, los ajustes y el registro de depuración. A
mano: borra `override.cfg` y `mods\buckshot_modmenu.gd` en la carpeta del juego.

## <a name="how-it-works"></a>Cómo funciona

Buckshot Roulette funciona con el motor Godot 4. Al iniciar, Godot lee un `override.cfg` junto al exe, y a
través de su sección `[autoload]` el juego también carga el script del mod. Esto significa:

- **No se cambia ningún archivo del juego:** ni parches al exe, ni desempaquetar el archivo del juego, ni
  DLL, ni hackeo de memoria.
- Mientras se ejecuta, el mod lee el estado de la partida en curso, igual que lo hacen los scripts propios
  del juego.
- Las trampas y los mods funcionan a través de las variables propias del juego (vidas, daño, las cantidades
  de objetos que mira su sorteo, los ajustes de sus rondas), en los momentos en que el propio juego las
  lee. Lo que cambia en los ajustes de ronda del juego se devuelve cuando pones una opción en *Original* o
  cambia la escena.
- El objeto del maletín se añade a las listas de objetos del juego mientras se ejecuta: una copia del inversor
  que parece la propia bala de escopeta del juego. El juego lo saca como sus propios objetos, y el mod hace su
  trabajo cuando lo coges. Al desactivarlo, se quita otra vez de las listas.
- Para mantener los logros bloqueados, el mod le da al gestor de logros del juego un sustituto con las
  mismas dos funciones que no desbloquea nada, solo para esa partida. La subida de la puntuación se bloquea
  de la misma forma.
- En el menú principal añade su línea al texto de la etiqueta de versión del juego. Nada más cambia ahí:
  la versión que el juego compara cuando entras a una sala multijugador es un valor aparte, y las escenas
  multijugador no se tocan.
- La página de gráficos usa los ajustes de render propios de Godot (escala de render, antialiasing,
  filtros de texturas, tamaño y filtro del mapa de sombras, la exposición y el resplandor de la escena,
  anti-bandas, VSync, límite de tasa de cuadros) y muestra u oculta el filtro de reducción de colores
  propio del juego. La nitidez es un pequeño shader de pantalla del mod que va solo sobre la imagen 3D.
  Para el límite de render beta añade un viewport oculto propio que muestra la misma escena 3D. No toca
  el archivo de ajustes del juego, y [ RESTABLECER ] devuelve los valores originales.
- Para su panel usa la fuente pixelada que viene con el juego instalado. La fuente no está incluida aquí.
- El instalador (`setup/Setup.cs`, un pequeño programa de Windows Forms, con sus textos en
  `setup/Strings.cs`) lleva el archivo del mod dentro y escribe exactamente las mismas dos cosas que
  `install.ps1`: el archivo del mod en `mods\` y el `override.cfg`. Encuentra el juego a través de la lista
  de bibliotecas propia de Steam y no cambia nada más en tu PC. Para abrirse en tu idioma, solo lee el
  ajuste de idioma del archivo de opciones propio del juego. Ningún instalador descarga nada.

## <a name="compatibility"></a>Compatibilidad

- Probado con **Buckshot Roulette V2.2.0 (Steam)** en Windows.
- Menú y funciones de juego: solo un jugador. Los ajustes gráficos también se aplican en multijugador.
- Las actualizaciones del juego pueden romper el mod. Si pasa, simplemente quítalo (instalador o
  `uninstall.bat`) o espera una actualización.

## <a name="help-and-community"></a>Ayuda y comunidad

- **Preguntas y ayuda:** pregunta en [Discussions → Q&A](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions/categories/q-a).
- **Consejos e ideas:** compártelos en [Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions).
- **Preguntas frecuentes y solución de problemas:** ver la [wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-es).
- **Errores y correcciones de traducción:** abre un [issue](https://github.com/Rheinwolf/buckshot-roulette-modmenu/issues/new/choose).
- **Contribuir:** ver [CONTRIBUTING.md](CONTRIBUTING.md). Sigue el [Código de conducta](CODE_OF_CONDUCT.md).
- **Problemas de seguridad:** repórtalos en privado, ver [SECURITY.md](SECURITY.md).
- **Accesibilidad:** ver [ACCESSIBILITY.md](ACCESSIBILITY.md).

## <a name="credits"></a>Créditos

- **Mod:** hecho por [Rheinwolf](https://github.com/Rheinwolf).
- **Idea del objeto propio *bala al fondo*:**
  [u/StinkySlinky1218](https://www.reddit.com/user/StinkySlinky1218/) en Reddit, que propuso objetos propios,
  por ejemplo uno que manda la bala actual al fondo. ¡Gracias!
- **Capturas:** las imágenes de `docs/` muestran el contenido propio del juego, renderizado por su propio
  motor con los ajustes del mod.
- **Buckshot Roulette:** un juego de **Mike Klubnika**, publicado por **CRITICAL REFLEX**. El mod funciona
  dentro del juego y usa su fuente pixelada, pero nada del contenido del juego está incluido en este
  repositorio.

## <a name="license"></a>Licencia

El código de este mod tiene la [licencia MIT](../../LICENSE). Buckshot Roulette y todo el contenido del juego,
también el que se ve en las capturas, pertenecen a sus respectivos dueños.

## <a name="project-statistics"></a>Estadísticas del proyecto

Cuánto ha crecido el mod lo cuenta la tabla del [README en inglés](../../README.md#project-statistics), que
se actualiza automáticamente con cada cambio.
