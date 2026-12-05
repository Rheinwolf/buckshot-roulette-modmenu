<!-- translation: CONTRIBUTING.md e9b9f39391a80402 -->
# <a name="contributing"></a>Cómo contribuir

<!-- languages -->
[English](../../CONTRIBUTING.md) · [Eesti](../et/CONTRIBUTING.md) · [Русский](../ru/CONTRIBUTING.md) · [Español (Latinoamérica)](../es-419/CONTRIBUTING.md) · **Español (España)** · [Français](../fr/CONTRIBUTING.md) · [Italiano](../it/CONTRIBUTING.md) · [日本語](../ja/CONTRIBUTING.md) · [한국어](../ko/CONTRIBUTING.md) · [Polski](../pl/CONTRIBUTING.md) · [Português](../pt/CONTRIBUTING.md) · [Deutsch](../de/CONTRIBUTING.md) · [Türkçe](../tr/CONTRIBUTING.md) · [Українська](../uk/CONTRIBUTING.md) · [简体中文](../zh-Hans/CONTRIBUTING.md) · [繁體中文](../zh-Hant/CONTRIBUTING.md)
<!-- /languages -->

> [!NOTE]
> Esta página se ha traducido del inglés con ayuda de IA. La versión principal es la [versión en inglés](../../CONTRIBUTING.md); si difieren, prevalece la versión en inglés. Las correcciones son muy bienvenidas: [cómo ayudar](../../CONTRIBUTING.md#translations).

¡Gracias por querer ayudar con este mod! Es un pequeño proyecto de hobby, así que cualquier reporte de
error, corrección de traducción o idea es bienvenida.

Sigue el [Código de conducta](CODE_OF_CONDUCT.md) en los issues, las discusiones y los pull requests.

## <a name="questions-and-help"></a>Preguntas y ayuda

Las preguntas, la ayuda y los consejos van en [Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions),
no en los issues. La [wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-es) tiene preguntas
frecuentes y una página de solución de problemas.

## <a name="reporting-bugs"></a>Reportar errores

Abre un issue con el formulario **Bug report** e incluye:

- la versión del mod (se ve arriba a la derecha en el menú) y la versión del juego,
- el idioma en el que está el juego,
- qué hiciste, qué pasó y qué esperabas,
- las líneas `[ModMenu]` del registro del juego, si puedes.

El registro está en `%APPDATA%\Godot\app_userdata\Buckshot Roulette\logs\godot.log`. Solo se escribe
completo cuando se cierra el juego, así que primero sal del juego.

> [!WARNING]
> El registro del juego puede contener tu **nombre de Steam y tu Steam ID**. Pega solo las líneas
> `[ModMenu]` y las líneas de error, y quita todo lo personal antes de publicar.

Los problemas de seguridad (por ejemplo en el instalador) **no** se deben reportar en un issue público.
Consulta [SECURITY.md](SECURITY.md).

## <a name="translations"></a>Traducciones

El mod sigue el ajuste de idioma del juego y habla los 16 idiomas del juego. Las traducciones no las
revisaron hablantes nativos, así que las correcciones son muy bienvenidas.

- Corrección pequeña: abre un issue con el formulario **Translation fix**.
- Cambios más grandes: abre un pull request.

Todos los textos están en la tabla `STRINGS` al final de
[`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd). Cada idioma usa el código de idioma propio del
juego (`EN`, `EE`, `RU`, `ES LATAM`, `ES`, `FR`, `IT`, `JA`, `KO`, `PL`, `PT`, `DE`, `TR`, `UA`, `ZHS`,
`ZHT`). Cuando edites una traducción:

- Conserva cada clave. El inglés (`EN`) es la referencia.
- Deja los marcadores exactamente como están (`%d` para números, `%s` para texto).
- Conserva los saltos de línea `\n` donde los tiene el texto en inglés, para que el menú mantenga su
  diseño.
- Usa las palabras propias del juego donde existan (balas cargadas y de fogueo, el repartidor, «Double or
  Nothing», el inversor). Pon el juego en tu idioma y mira cómo dice estas cosas.
- Conserva el estilo en mayúsculas en los alfabetos que lo tienen, como hace el juego.

El instalador tiene su propia tabla, más corta: [`setup/Strings.cs`](../../setup/Strings.cs), con los mismos
códigos de idioma. Se aplican las mismas reglas, con `{0}` y `{1}` como marcadores. Los nombres de los
menús de Steam (*Administrar*, *Explorar archivos locales*) deben coincidir con lo que Steam muestra en
ese idioma. Después de un cambio, compila el instalador (ver abajo) y mira la ventana en tu idioma: ábrelo
con `--lang <code>`, por ejemplo `--lang PL`.

### <a name="the-documentation"></a>La documentación

El README, este archivo, [SECURITY.md](SECURITY.md), [ACCESSIBILITY.md](ACCESSIBILITY.md),
[CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) y la wiki están traducidos a los mismos 15 idiomas. Las
traducciones se hicieron con ayuda de IA, y el inglés sigue siendo la versión principal. Las traducciones
del repositorio están en [`translations/`](../../translations), una carpeta por idioma (`et`, `ru`, `es-419`,
`es`, `fr`, `it`, `ja`, `ko`, `pl`, `pt`, `de`, `tr`, `uk`, `zh-Hans`, `zh-Hant`), con los mismos nombres
de archivo que en inglés. Las páginas de la wiki de un idioma terminan con su código, por ejemplo
`FAQ-es`.

- Corrige una traducción con un pull request que cambie solo ese archivo o, para la wiki, con el
  formulario **Translation fix**.
- Deja la primera línea (`<!-- translation: ... -->`), la barra de idiomas y los enlaces como están.
- La primera línea contiene una suma de comprobación del texto en inglés del que se hizo la traducción.
  Cuando el texto en inglés cambia, la comprobación de abajo falla hasta que las traducciones también se
  actualicen, así que no pueden quedarse atrás. Si cambias un documento en inglés, menciónalo en tu pull
  request; no tienes que traducirlo tú.
- Los issues, las discusiones y los pull requests se pueden escribir en tu propio idioma.

## <a name="code"></a>Código

- Todo el mod es un solo archivo GDScript para el motor Godot 4.1 del juego:
  [`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd).
- Usa tabulaciones para la sangría, como el resto del archivo.
- Los comentarios del código, las líneas del registro, los mensajes de commit y la documentación están en
  **inglés**.
- Solo un jugador. No se aceptarán funciones que den ventaja en multijugador o suban puntuaciones con
  trampa. Todo lo que muestre más que la ayuda de memoria o cambie las reglas (trampas y mods) debe
  bloquear la clasificación y los logros de Steam en esa partida.

### <a name="testing"></a>Pruebas

Todas las comprobaciones automáticas se ejecutan con un solo comando, en la carpeta del repositorio:

```powershell
powershell -ExecutionPolicy Bypass -File .github\check.ps1
```

Tarda alrededor de un minuto y termina con «All good» o nombra las comprobaciones que fallaron:

- **Repositorio:** solo archivos del mod de los tipos permitidos (nunca datos del juego), ningún Steam ID,
  carpeta de usuario de Windows ni dirección de correo privada en ningún archivo, scripts en ASCII puro,
  los finales de línea correctos.
- **Versiones:** `VERSION` en el mod coincide con el README, el formulario de errores y SECURITY.md.
- **Scripts de PowerShell:** [PSScriptAnalyzer](https://github.com/PowerShell/PSScriptAnalyzer) no
  encuentra advertencias ni errores.
- **Script del mod:** compila en Godot 4.1.1, el motor del juego, y sus textos están completos en los 16
  idiomas, con los mismos marcadores que el inglés.
- **Instalador:** se compila, y sus textos están completos en los 16 idiomas.
- **Instaladores:** [`.github/tests/installer_test.ps1`](../../.github/tests/installer_test.ps1) instala,
  actualiza y quita el mod con `install.ps1`, los dos archivos .bat y el instalador en carpetas de juego
  falsas dentro de la carpeta temporal, y prueba los ataques con enlaces de [SECURITY.md](SECURITY.md) en
  los dos instaladores.
- **README:** la tabla de estadísticas coincide con `.github\project-stats.ps1 -Markdown`.
- **Traducciones:** cada idioma tiene los cinco documentos traducidos, cada uno hecho a partir del texto
  actual en inglés (la suma de comprobación de su primera línea), y las barras de idiomas enlazan todos. Las negritas y las cursivas deben verse en GitHub en todos los documentos, también junto a texto en coreano, japonés o chino.

La primera ejecución descarga Godot 4.1.1 y PSScriptAnalyzer 1.25.0 en estas versiones fijas (se
comprueban sus sumas) en `%LOCALAPPDATA%\buckshot-modmenu-check`. Tu juego y tus ajustes del mod no se
tocan. `-Step build,installers` ejecuta solo algunas comprobaciones (los nombres están en el script).

GitHub ejecuta las mismas comprobaciones en cada push y pull request
([`.github/workflows/check.yml`](../../.github/workflows/check.yml)); el resultado aparece junto al commit.

Después ejecuta `install.bat` y prueba el cambio en el juego.

### <a name="the-setup"></a>El instalador

El instalador gráfico es [`setup/Setup.cs`](../../setup/Setup.cs) con sus textos en
[`setup/Strings.cs`](../../setup/Strings.cs), un programa de Windows Forms en C# 5 que el compilador de .NET
Framework 4 de cualquier Windows 10 y 11 puede compilar, así que no hace falta ningún SDK ni descarga:

```powershell
powershell -ExecutionPolicy Bypass -File setup\build.ps1
```

Esto escribe `setup\bin\buckshot-roulette-modmenu-vX.Y.Z-setup.exe` (con el archivo del mod dentro, la
versión tomada de `VERSION` en el mod) y muestra su suma SHA256. `setup\bin` no se sube al repositorio.

Las operaciones de archivos de los dos instaladores son un solo trozo de código: el bloque de C#
(`$ModFilesCode`) en [`install.ps1`](../../install.ps1), que `install.ps1` carga con `Add-Type` y `build.ps1`
compila dentro del instalador. Cambia la instalación y la desinstalación solo ahí, mantenlo en C# 5 y
ASCII, y respeta sus reglas (ver [SECURITY.md](SECURITY.md)): carpetas abiertas mientras se trabaja,
archivos abiertos en relación con ellas, enlaces rechazados, nada escrito en un archivo existente. El
instalador también puede ejecutarse sin ventana (`--install` o `--uninstall`, opcionalmente con
`--path "<game folder>"`), lo que es práctico para probarlo con una copia de la carpeta del juego.
`--lang <code>` abre la ventana en uno de los 16 idiomas en lugar del detectado (código del juego como
`DE` o `ES LATAM`, o un nombre de Windows como `pt-BR`).

## <a name="no-game-data"></a>Nada de datos del juego

> [!IMPORTANT]
> Este repositorio nunca debe contener datos del juego: ni archivos del juego, ni scripts o escenas
> extraídos, ni modelos, texturas, sonidos o fuentes. Los pull requests que añadan algo de esto se
> cerrarán. Aquí solo van el código del mod, el instalador y la documentación.

## Pull requests

1. Haz un fork del repositorio y crea una rama.
2. Haz tu cambio y pruébalo como se describe arriba (`.github\check.ps1` y en el juego).
3. Actualiza todo lo que describe el cambio: [README.md](README.md), los demás documentos de este
   repositorio y las capturas de `docs/`. Solo los colaboradores pueden editar la wiki, así que menciona
   en tu pull request las páginas de la wiki que necesitan cambios.
4. Abre un pull request y completa la lista de verificación.

Luego GitHub ejecuta las comprobaciones y su escaneo de código en el pull request. Un pull request entra en
`main` como exactamente un commit, así que la tabla de estadísticas de su rama lo cuenta como un commit,
tenga los que tenga. Cada pull request integrado se convierte en un release con su propio número de
versión. Los cambios del responsable siguen el mismo camino, a través de un pull request.

Al contribuir, aceptas que tu contribución tenga la [licencia MIT](../../LICENSE).
