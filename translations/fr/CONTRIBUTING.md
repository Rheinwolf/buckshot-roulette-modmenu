<!-- translation: CONTRIBUTING.md e9b9f39391a80402 -->
# <a name="contributing"></a>Contribuer

<!-- languages -->
[English](../../CONTRIBUTING.md) · [Eesti](../et/CONTRIBUTING.md) · [Русский](../ru/CONTRIBUTING.md) · [Español (Latinoamérica)](../es-419/CONTRIBUTING.md) · [Español (España)](../es/CONTRIBUTING.md) · **Français** · [Italiano](../it/CONTRIBUTING.md) · [日本語](../ja/CONTRIBUTING.md) · [한국어](../ko/CONTRIBUTING.md) · [Polski](../pl/CONTRIBUTING.md) · [Português](../pt/CONTRIBUTING.md) · [Deutsch](../de/CONTRIBUTING.md) · [Türkçe](../tr/CONTRIBUTING.md) · [Українська](../uk/CONTRIBUTING.md) · [简体中文](../zh-Hans/CONTRIBUTING.md) · [繁體中文](../zh-Hant/CONTRIBUTING.md)
<!-- /languages -->

> [!NOTE]
> Cette page a été traduite de l'anglais avec l'aide de l'IA. La version de référence est la [version anglaise](../../CONTRIBUTING.md) : en cas de différence, c'est elle qui fait foi. Les corrections sont les bienvenues : [comment aider](../../CONTRIBUTING.md#translations).

Merci de vouloir aider ce mod ! C'est un petit projet de loisir, donc chaque rapport de bug, correction de
traduction et idée est le bienvenu.

Merci de respecter le [Code de conduite](CODE_OF_CONDUCT.md) dans les issues, les discussions et les pull
requests.

## <a name="questions-and-help"></a>Questions et aide

Les questions, l'aide et les astuces vont dans les [Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions),
pas dans les issues. Le [wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-fr) a une FAQ
et une page de dépannage.

## <a name="reporting-bugs"></a>Signaler des bugs

Ouvre une issue avec le formulaire **Bug report** et indique :

- la version du mod (affichée en haut à droite du menu) et la version du jeu,
- la langue dans laquelle est réglé le jeu,
- ce que tu as fait, ce qui s'est passé et ce que tu attendais,
- les lignes `[ModMenu]` du journal du jeu, si tu peux.

Le journal se trouve dans `%APPDATA%\Godot\app_userdata\Buckshot Roulette\logs\godot.log`. Il n'est
écrit entièrement qu'à la fermeture du jeu, donc quitte d'abord le jeu.

> [!WARNING]
> Le journal du jeu peut contenir ton **nom Steam et ton identifiant Steam**. Ne colle que les lignes
> `[ModMenu]` et les lignes d'erreur, et retire tout ce qui est personnel avant de publier.

Les problèmes de sécurité (par exemple dans l'installateur) ne doivent **pas** être signalés dans une
issue publique. Voir [SECURITY.md](SECURITY.md).

## <a name="translations"></a>Traductions

Le mod suit le réglage de langue du jeu et parle les 16 langues du jeu. Les traductions n'ont pas été
relues par des locuteurs natifs, donc les corrections sont très bienvenues.

- Petite correction : ouvre une issue avec le formulaire **Translation fix**.
- Changements plus importants : ouvre une pull request.

Tous les textes se trouvent dans la table `STRINGS` à la fin de
[`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd). Chaque langue utilise le code de langue propre
au jeu (`EN`, `EE`, `RU`, `ES LATAM`, `ES`, `FR`, `IT`, `JA`, `KO`, `PL`, `PT`, `DE`, `TR`, `UA`, `ZHS`,
`ZHT`). Quand tu modifies une traduction :

- Garde chaque clé. L'anglais (`EN`) est la référence.
- Laisse les marqueurs exactement tels quels (`%d` pour les nombres, `%s` pour le texte).
- Garde les retours à la ligne `\n` là où le texte anglais en a, pour que le menu garde sa mise en page.
- Utilise les mots du jeu lui-même quand ils existent (cartouches réelles et inertes, le donneur,
  « Double or Nothing », l'inverseur). Passe le jeu dans ta langue et regarde comment il dit ces choses.
- Garde le style en majuscules pour les écritures qui en ont, comme le fait le jeu.

L'installateur a sa propre table, plus courte : [`setup/Strings.cs`](../../setup/Strings.cs), avec les mêmes
codes de langue. Les mêmes règles s'appliquent, avec `{0}` et `{1}` comme marqueurs. Les noms de menus de
Steam (*Gérer*, *Parcourir les fichiers locaux*) doivent correspondre à ce que Steam affiche dans cette
langue. Après un changement, compile l'installateur (voir plus bas) et regarde la fenêtre dans ta langue :
lance-le avec `--lang <code>`, par exemple `--lang PL`.

### <a name="the-documentation"></a>La documentation

Le README, ce fichier, [SECURITY.md](SECURITY.md), [ACCESSIBILITY.md](ACCESSIBILITY.md),
[CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) et le wiki sont traduits dans les mêmes 15 langues. Les
traductions ont été faites avec l'aide de l'IA, et l'anglais reste la version principale. Les traductions
du dépôt se trouvent dans [`translations/`](../../translations), un dossier par langue (`et`, `ru`, `es-419`,
`es`, `fr`, `it`, `ja`, `ko`, `pl`, `pt`, `de`, `tr`, `uk`, `zh-Hans`, `zh-Hant`), avec les mêmes noms de
fichiers qu'en anglais. Les pages du wiki d'une langue se terminent par son code, par exemple `FAQ-fr`.

- Corrige une traduction avec une pull request qui ne modifie que ce fichier ou, pour le wiki, avec le
  formulaire **Translation fix**.
- Laisse la première ligne (`<!-- translation: ... -->`), la barre des langues et les liens tels quels.
- La première ligne contient une somme de contrôle du texte anglais à partir duquel la traduction a été
  faite. Quand le texte anglais change, la vérification ci-dessous échoue jusqu'à ce que les traductions
  soient aussi mises à jour, si bien qu'elles ne peuvent pas prendre de retard. Si tu modifies un document
  anglais, mentionne-le dans ta pull request ; tu n'as pas à le traduire toi-même.
- Les issues, les discussions et les pull requests peuvent être écrites dans ta propre langue.

## Code

- Tout le mod tient dans un seul fichier GDScript pour le moteur Godot 4.1 du jeu :
  [`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd).
- Indente avec des tabulations, comme le reste du fichier.
- Les commentaires du code, les lignes du journal, les messages de commit et la documentation sont en
  **anglais**.
- Solo uniquement. Les fonctions qui donnent un avantage en multijoueur ou envoient des scores truqués ne
  seront pas acceptées. Tout ce qui montre plus que l'aide-mémoire ou change les règles (triches et mods)
  doit bloquer le classement et les succès Steam pour cette partie.

### <a name="testing"></a>Tests

Toutes les vérifications automatiques se lancent avec une seule commande, dans le dossier du dépôt :

```powershell
powershell -ExecutionPolicy Bypass -File .github\check.ps1
```

Cela prend environ une minute et se termine par « All good » ou nomme les vérifications qui ont échoué :

- **Dépôt :** uniquement des fichiers du mod des types autorisés (jamais de données du jeu), aucun
  identifiant Steam, dossier utilisateur Windows ou adresse e-mail privée dans aucun fichier, des scripts
  en ASCII pur, les bonnes fins de ligne.
- **Versions :** `VERSION` dans le mod correspond au README, au formulaire de bug et à SECURITY.md.
- **Scripts PowerShell :** [PSScriptAnalyzer](https://github.com/PowerShell/PSScriptAnalyzer) ne trouve
  ni avertissement ni erreur.
- **Script du mod :** compile dans Godot 4.1.1, le moteur du jeu, et ses textes sont complets dans les 16
  langues, avec les mêmes marqueurs que l'anglais.
- **Installateur :** se compile, et ses textes sont complets dans les 16 langues.
- **Installateurs :** [`.github/tests/installer_test.ps1`](../../.github/tests/installer_test.ps1) installe, met
  à jour et retire le mod avec `install.ps1`, les deux fichiers .bat et l'installateur sur de faux
  dossiers de jeu dans le dossier temporaire, et essaie les attaques par liens de
  [SECURITY.md](SECURITY.md) sur les deux installateurs.
- **README :** le tableau des statistiques correspond à `.github\project-stats.ps1 -Markdown`.
- **Traductions :** chaque langue a les cinq documents traduits, chacun fait à partir du texte anglais
  actuel (la somme de contrôle de sa première ligne), et les barres des langues les relient tous. Le gras et l'italique doivent s'afficher sur GitHub dans tous les documents, y compris à côté de texte coréen, japonais ou chinois.

Le premier lancement télécharge Godot 4.1.1 et PSScriptAnalyzer 1.25.0 dans ces versions fixes (leurs
sommes sont vérifiées) dans `%LOCALAPPDATA%\buckshot-modmenu-check`. Ton jeu et tes réglages du mod ne
sont pas touchés. `-Step build,installers` ne lance que certaines vérifications (les noms sont dans le
script).

GitHub lance les mêmes vérifications à chaque push et pull request
([`.github/workflows/check.yml`](../../.github/workflows/check.yml)) ; le résultat s'affiche à côté du commit.

Lance ensuite `install.bat` et teste le changement dans le jeu.

### <a name="the-setup"></a>L'installateur

L'installateur graphique est [`setup/Setup.cs`](../../setup/Setup.cs) avec ses textes dans
[`setup/Strings.cs`](../../setup/Strings.cs), un programme Windows Forms en C# 5 que le compilateur .NET
Framework 4 de tout Windows 10 et 11 peut compiler, donc aucun SDK ni téléchargement n'est nécessaire :

```powershell
powershell -ExecutionPolicy Bypass -File setup\build.ps1
```

Cela écrit `setup\bin\buckshot-roulette-modmenu-vX.Y.Z-setup.exe` (avec le fichier du mod dedans, la
version tirée de `VERSION` dans le mod) et affiche sa somme SHA256. `setup\bin` n'est pas commité.

Les opérations sur les fichiers des deux installateurs sont un seul morceau de code : le bloc C#
(`$ModFilesCode`) dans [`install.ps1`](../../install.ps1), que `install.ps1` charge avec `Add-Type` et que
`build.ps1` compile dans l'installateur. Ne modifie l'installation et le retrait que là, reste en C# 5 et
en ASCII, et respecte ses règles (voir [SECURITY.md](SECURITY.md)) : dossiers gardés ouverts, fichiers
ouverts relativement à eux, liens refusés, rien d'écrit dans un fichier existant. L'installateur peut aussi
tourner sans fenêtre (`--install` ou `--uninstall`, éventuellement avec `--path "<game folder>"`), ce qui
est pratique pour le tester sur une copie du dossier du jeu. `--lang <code>` ouvre la fenêtre dans l'une
des 16 langues au lieu de celle détectée (code du jeu comme `DE` ou `ES LATAM`, ou un nom Windows comme
`pt-BR`).

## <a name="no-game-data"></a>Pas de données du jeu

> [!IMPORTANT]
> Ce dépôt ne doit jamais contenir de données du jeu : pas de fichiers du jeu, pas de scripts ou de scènes
> extraits, pas de modèles, textures, sons ou polices. Les pull requests qui ajoutent quoi que ce soit de
> cela seront fermées. Seuls le code du mod, l'installateur et la documentation ont leur place ici.

## Pull requests

1. Fais un fork du dépôt et crée une branche.
2. Fais ton changement et teste-le comme décrit ci-dessus (`.github\check.ps1` et dans le jeu).
3. Mets à jour tout ce qui décrit le changement : [README.md](README.md), les autres documents de ce dépôt
   et les captures d'écran dans `docs/`. Seuls les collaborateurs peuvent modifier le wiki, donc indique
   dans ta pull request les pages du wiki qui ont besoin de changements.
4. Ouvre une pull request et remplis la liste de contrôle.

GitHub lance ensuite les vérifications et son analyse de code sur la pull request. Une pull request entre
dans `main` sous la forme d'exactement un commit, si bien que le tableau des statistiques de sa branche la
compte comme un commit, quel que soit le nombre qu'elle en a. Chaque pull request fusionnée devient une
release avec son propre numéro de version. Les changements du mainteneur suivent le même chemin, par une
pull request.

En contribuant, tu acceptes que ta contribution soit sous [licence MIT](../../LICENSE).
