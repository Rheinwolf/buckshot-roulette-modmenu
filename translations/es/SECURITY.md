<!-- translation: SECURITY.md f8e959e0310e7bd4 -->
# <a name="security-policy"></a>Política de seguridad

<!-- languages -->
[English](../../SECURITY.md) · [Eesti](../et/SECURITY.md) · [Русский](../ru/SECURITY.md) · [Español (Latinoamérica)](../es-419/SECURITY.md) · **Español (España)** · [Français](../fr/SECURITY.md) · [Italiano](../it/SECURITY.md) · [日本語](../ja/SECURITY.md) · [한국어](../ko/SECURITY.md) · [Polski](../pl/SECURITY.md) · [Português](../pt/SECURITY.md) · [Deutsch](../de/SECURITY.md) · [Türkçe](../tr/SECURITY.md) · [Українська](../uk/SECURITY.md) · [简体中文](../zh-Hans/SECURITY.md) · [繁體中文](../zh-Hant/SECURITY.md)
<!-- /languages -->

> [!NOTE]
> Esta página se ha traducido del inglés con ayuda de IA. La versión principal es la [versión en inglés](../../SECURITY.md); si difieren, prevalece la versión en inglés. Las correcciones son muy bienvenidas: [cómo ayudar](../../CONTRIBUTING.md#translations).

## <a name="supported-versions"></a>Versiones compatibles

Solo la versión más reciente recibe correcciones.

| Versión | Compatible |
|---|---|
| 1.8.x | sí |
| anteriores | no, actualiza por favor |

## <a name="known-problems-in-older-versions"></a>Problemas conocidos en versiones anteriores

Todas las versiones desde la primera siguen en GitHub con su release, para que la historia esté completa.
Esas versiones tienen problemas de seguridad conocidos en sus instaladores, y sus notas de versión llevan
una advertencia al principio. Usa siempre el [release más reciente](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest).

| Problema | Versiones | Corregido en |
|---|---|---|
| El instalador no comprueba los enlaces: un enlace simbólico, una unión (junction) o un enlace duro en la carpeta del juego puede hacer que escriba o borre archivos en otro lugar (CWE-59) | 0.9.9 a 1.6.1 | 1.6.2 (en parte), 1.6.6 |
| El registro de depuración (desactivado por defecto) puede mostrar el nombre de usuario de Windows en rutas fuera de `C:\Users` (CWE-532) | 1.5.0 a 1.6.1 | 1.6.2 |
| Los instaladores comprueban los enlaces solo por su ruta: un enlace cambiado entre la comprobación y la escritura, un enlace duro o un enlace por encima de la carpeta del juego siguen funcionando (CWE-59, CWE-61, CWE-367) | 1.6.2 a 1.6.5 | 1.6.6 |
| El instalador carga DLL de Windows desde la carpeta desde la que se inició, así que una DLL colocada al lado se ejecuta (CWE-427) | 1.6.2 a 1.6.5 | 1.6.6 |
| Las rutas del registro de Windows y de los archivos de Steam se usan sin comprobar, así que un valor colocado podría, por ejemplo, hacer que Windows inicie sesión en una carpeta de red (CWE-22) | 0.9.9 a 1.6.7 | 1.6.8 |

El escaneo de código de GitHub los señaló (alertas #2 a #10, #13, #14 y #17). El mod en sí, dentro del
juego, nunca se vio afectado.

## <a name="what-counts-as-a-security-problem"></a>Qué cuenta como problema de seguridad

El mod es un archivo GDScript que el juego carga al iniciar. Se ejecuta con los mismos permisos que el
propio juego. Los instaladores escriben `override.cfg` y el archivo del mod en la carpeta del juego:
`install.ps1` (del zip) y el exe del instalador (`setup/Setup.cs`), que lleva el archivo del mod dentro.
Los dos ejecutan el mismo código de archivos: el bloque de C# de `install.ps1`, que la compilación del
instalador incluye. Ninguno descarga nada.

El exe del instalador no está firmado. Cada release indica la suma de comprobación SHA256 del exe y del
zip, para que puedas comprobar que tu descarga es la que se compiló desde este repositorio.

Los instaladores suelen ejecutarse como administrador, y las bibliotecas de Steam suelen poder escribirse
por cualquier usuario del PC. Por eso nadie que pueda escribir en la carpeta del juego debe poder
redirigir los instaladores a otros archivos:

- La carpeta del juego, `mods` y la carpeta de ajustes se abren una vez y se mantienen abiertas mientras
  el instalador trabaja, así que no se pueden renombrar ni cambiar por un enlace mientras tanto. Cada
  archivo se abre en relación con ellas, así que ninguna ruta se resuelve dos veces.
- Los enlaces se rechazan: enlaces simbólicos, uniones y enlaces duros, comprobados en el propio archivo
  abierto.
- No se escribe nada en un archivo existente. El contenido nuevo va a un archivo nuevo que luego toma el
  nombre, así que incluso un archivo cambiado en el último momento se reemplaza, nunca se escribe a
  través de él.
- `override.cfg` recibe la ruta real de la carpeta del juego, sin ningún enlace.
- Si una carpeta en el camino a los ajustes del mod es un enlace, el desinstalador no toca los ajustes.
- Las rutas que vienen de fuera de los instaladores (la carpeta de Steam en el registro de Windows, la
  lista de bibliotecas de Steam, el nombre de la carpeta del juego en el manifiesto de Steam, `--path`)
  solo se usan si son rutas absolutas simples: sin partes `..`, sin rutas de dispositivo como `\\?\`, y
  carpetas de Steam solo en una unidad local. Así, un valor dañado o colocado no puede mandar los
  instaladores a otra parte ni hacer que Windows inicie sesión en una carpeta de red.
- El instalador carga las DLL de Windows solo desde `System32`, nunca desde la carpeta donde se descargó.

El registro de depuración oculta los Steam ID y el nombre de usuario de Windows dondequiera que aparezca
como nombre de carpeta en una ruta.

Estas protecciones llegaron en 1.6.2 y 1.6.6, y las comprobaciones de rutas en 1.6.8, cada vez después de
que el escaneo de código de GitHub señalara los puntos débiles.
Cada ataque que describió el escaneo está reproducido en una prueba
([`.github/tests/installer_test.ps1`](../../.github/tests/installer_test.ps1)) que se ejecuta contra los dos
instaladores en cada push.

Reporta, por ejemplo:

- un instalador (`install.ps1` o el exe del instalador) que escriba, borre o sobrescriba archivos fuera de
  la carpeta del juego o del propio archivo de ajustes del mod,
- el mod o el instalador ejecutando código o cargando archivos desde lugares donde no debería,
- cualquier cosa que pueda exponer datos personales, como tu nombre de Steam o tu Steam ID.

No son problemas de seguridad (para eso usa un issue normal o Discussions):

- errores, cierres inesperados o números incorrectos en el mod,
- formas de hacer trampa en el propio juego. El mod solo funciona en un jugador y bloquea la
  clasificación y los logros de Steam en una partida en la que estuvo activada una trampa o un mod.

## <a name="how-to-report"></a>Cómo reportar

**No abras un issue público** para problemas de seguridad.

En su lugar, repórtalo en privado a través de GitHub:
[**Report a vulnerability**](https://github.com/Rheinwolf/buckshot-roulette-modmenu/security/advisories/new)
(pestaña Security, luego «Report a vulnerability»).

Incluye qué encontraste, cómo reproducirlo y qué versión usaste. Es un proyecto de hobby, así que no hay un
tiempo de respuesta fijo, pero los reportes se revisarán lo antes posible. Puedes escribir en español.
