<!-- translation: ACCESSIBILITY.md 56eb904186100bcd -->
# <a name="accessibility"></a>Accesibilidad

<!-- languages -->
[English](../../ACCESSIBILITY.md) · [Eesti](../et/ACCESSIBILITY.md) · [Русский](../ru/ACCESSIBILITY.md) · [Español (Latinoamérica)](../es-419/ACCESSIBILITY.md) · **Español (España)** · [Français](../fr/ACCESSIBILITY.md) · [Italiano](../it/ACCESSIBILITY.md) · [日本語](../ja/ACCESSIBILITY.md) · [한국어](../ko/ACCESSIBILITY.md) · [Polski](../pl/ACCESSIBILITY.md) · [Português](../pt/ACCESSIBILITY.md) · [Deutsch](../de/ACCESSIBILITY.md) · [Türkçe](../tr/ACCESSIBILITY.md) · [Українська](../uk/ACCESSIBILITY.md) · [简体中文](../zh-Hans/ACCESSIBILITY.md) · [繁體中文](../zh-Hant/ACCESSIBILITY.md)
<!-- /languages -->

> [!NOTE]
> Esta página se ha traducido del inglés con ayuda de IA. La versión principal es la [versión en inglés](../../ACCESSIBILITY.md); si difieren, prevalece la versión en inglés. Las correcciones son muy bienvenidas: [cómo ayudar](../../CONTRIBUTING.md#translations).

Este mod debería poder usarlo la mayor cantidad posible de jugadores. Esta página describe lo que admite
hoy, cuáles son sus límites conocidos y cómo reportar una barrera.

## <a name="what-the-mod-does"></a>Lo que hace el mod

- **Texto, no solo color:** la ayuda de memoria muestra los números como texto («CARGADAS 3», «DE FOGUEO
  2»), y el estado de la clasificación está escrito («CLASIFICACIÓN: SÍ / NO»), no solo indicado con un
  color.
- **Forma, no solo color:** en la fila de balas, una bala que no viste es un contorno gris hueco, y una
  bala que conoces es un bloque relleno con base de latón. Así, las balas conocidas y las desconocidas
  también se distinguen por la forma.
- **Modo para daltónicos:** si la opción para daltónicos del propio juego está activada, las balas usan
  los colores del juego para daltónicos (blanco = cargada, gris oscuro = de fogueo).
- **Panel tranquilo:** los números y la fila de balas se quedan en pantalla toda la partida, también entre
  dos cargas («CARGADAS 0 DE FOGUEO 0»), en lugar de aparecer y desaparecer.
- **Panel grande:** la opción «Panel grande» duplica el tamaño del panel de balas.
- **Paneles movibles:** en la pestaña PANTALLA de la página de gráficos, el panel de balas y el contador
  de FPS se pueden poner cada uno en cualquier esquina o arriba o abajo en el centro, por ejemplo donde
  se vean mejor o donde no tapen nada. Si los dos comparten lugar, el contador de FPS se coloca encima del
  panel de balas en lugar de taparlo.
- **Página de gráficos:** el filtro retro del juego (su reducción de colores) se puede desactivar para
  tener degradados de color suaves, y cualquier resolución 3D distinta de *Original* también dibuja los
  textos y menús a la resolución de la ventana, así que la fuente pixelada tiene bordes más nítidos. Se
  puede llegar a cualquier valor solo con el botón izquierdo del ratón, porque los valores se repiten en
  círculo. El clic derecho (valor anterior) es solo un atajo.
- **Brillo y nitidez:** en la pestaña PANTALLA de la página de gráficos, la escena 3D se puede aclarar
  (hasta 200 %) u oscurecer (hasta 50 %), por ejemplo si las salas oscuras del juego se ven mal o las
  escenas claras resultan molestas. La nitidez hace más definidos los bordes y las texturas de la escena
  3D. Ninguna de las dos cambia los menús ni los textos.
- **Pestañas sin desplazamiento:** las páginas de gráficos, trampas y mods están divididas en pestañas
  (por ejemplo CALIDAD, DETALLES, PANTALLA), así que cada ajuste cabe en pantalla sin desplazarse. Las
  pestañas se cambian con un clic izquierdo, y una estrella (\*) junto al nombre de una pestaña indica
  que se cambió un ajuste en ella, como signo y no solo como color.
- **Un juego a tu medida:** si el juego es demasiado difícil, rápido o estresante, las trampas y los mods
  pueden hacerlo más llevadero: *orden de las balas* quita el tener que contar y recordar,
  *invulnerable*, *rellenar vidas* o más vidas (página de mods) quitan la presión. Solo cuestan la entrada
  en la clasificación y los logros de Steam de esa partida. Al revés, *el repartidor lo sabe todo* lo hace
  más difícil.
- **Menos calor y ruido de ventiladores:** el límite de FPS limita la tasa de cuadros, lo que puede hacer
  que el PC sea más silenciosa.
- **Vuelta segura de la beta de gráficos:** el límite de render beta avisa en la misma página que conviene
  desactivar antes MSAA y TAA. Si aun así el juego no se cierra bien mientras la beta está activada, el
  siguiente inicio vuelve al 2x del motor, así que el juego y el menú siguen siendo accesibles.
- **16 idiomas:** el mod sigue automáticamente el ajuste de idioma del juego.
- **Los ajustes se recuerdan** entre sesiones de juego, así que solo configuras todo una vez.
- **Sin entradas accidentales:** mientras el menú está abierto, el juego no recibe ninguna entrada. La
  única acción con tiempo es el clic de confirmación para la primera trampa o el primer mod en una
  partida limpia (un segundo clic dentro de 4 segundos), que protege contra activarlos por accidente.

## <a name="the-setup"></a>El instalador

- **Teclado:** **Tab** se mueve entre los botones, **Enter** inicia la acción principal (Instalar,
  Actualizar, Iniciar el juego) y **Esc** cierra la ventana o cancela la pregunta de quitar el mod. El
  botón con el foco tiene un contorno visible.
- **Lectores de pantalla:** cada botón se anuncia como botón con su nombre, la tarjeta de la carpeta se
  lee como «Carpeta del juego: ...» y la tarjeta de estado da su título y su texto. Esto se comprobó a
  través de la interfaz de accesibilidad de Windows (MSAA) que usan NVDA y Narrador, pero todavía no en
  una sesión real con un lector de pantalla, así que se agradecen los comentarios.
- **No solo color:** cada estado tiene, junto a su marca de color, un título en palabras («Juego
  encontrado. Listo para instalar.», «No hay permiso de escritura en la carpeta del juego.»).
- **Escalado:** la ventana sigue el escalado de pantalla de Windows y se dibuja a la resolución propia de
  la pantalla, así que el texto se mantiene nítido.
- **16 idiomas:** el instalador se abre en el idioma del juego (o en el de Windows, si el juego todavía no
  se inició). El botón de idioma arriba a la derecha lo cambia con el ratón o con el teclado (llegar con
  Tab, luego Enter y las flechas). Los textos largos se ajustan y la ventana crece para que quepan, así
  que en ningún idioma se corta nada.
- Si el instalador no te funciona, `install.bat` del zip hace lo mismo en una ventana de consola.

## <a name="supported-environment"></a>Entorno compatible

- Buckshot Roulette V2.2.0, versión de Steam, en Windows.
- Ratón y teclado.

## <a name="known-limitations"></a>Limitaciones conocidas

- **Se necesita un ratón para el menú.** F1 abre y cierra el menú, pero las opciones solo se pueden
  cambiar con un clic. Todavía no hay navegación con teclado o mando dentro del menú.
- **F1 no se puede cambiar** por otra tecla.
- **Fuente pixelada pequeña.** El mod usa la fuente pixelada del juego, pensada para su resolución de
  960×540. El menú en sí no se puede agrandar, solo el panel de balas (con «Panel grande»). Una resolución
  3D más alta en la página de gráficos hace la fuente más nítida, pero no más grande.
- **Colores en la fila de balas.** Las balas conocidas (todas con *orden de las balas*; si no, las que
  viste con el teléfono desechable o la lupa) se muestran como bloques rojos (cargada) y azules (de
  fogueo), con una marca amarilla debajo de la bala de la recámara. La fila todavía no tiene alternativa
  en texto; los números que tiene encima sí lo son.
- **Sin soporte para lectores de pantalla.** El propio juego no expone su interfaz a los lectores de
  pantalla, y el mod tampoco puede.

## <a name="report-a-barrier"></a>Reportar una barrera

Si algo del mod te resulta difícil o imposible de usar, abre un issue con el formulario
[**Accessibility barrier**](https://github.com/Rheinwolf/buckshot-roulette-modmenu/issues/new?template=accessibility.yml)
o empieza un hilo en
[Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions). Describe qué
intentabas hacer, qué te lo impidió y, si quieres, qué te ayudaría. Puedes escribir en español.
