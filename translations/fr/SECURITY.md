<!-- translation: SECURITY.md 057e8438e2643025 -->
# <a name="security-policy"></a>Politique de sécurité

<!-- languages -->
[English](../../SECURITY.md) · [Eesti](../et/SECURITY.md) · [Русский](../ru/SECURITY.md) · [Español (Latinoamérica)](../es-419/SECURITY.md) · [Español (España)](../es/SECURITY.md) · **Français** · [Italiano](../it/SECURITY.md) · [日本語](../ja/SECURITY.md) · [한국어](../ko/SECURITY.md) · [Polski](../pl/SECURITY.md) · [Português](../pt/SECURITY.md) · [Deutsch](../de/SECURITY.md) · [Türkçe](../tr/SECURITY.md) · [Українська](../uk/SECURITY.md) · [简体中文](../zh-Hans/SECURITY.md) · [繁體中文](../zh-Hant/SECURITY.md)
<!-- /languages -->

> [!NOTE]
> Cette page a été traduite de l'anglais avec l'aide de l'IA. La version de référence est la [version anglaise](../../SECURITY.md) : en cas de différence, c'est elle qui fait foi. Les corrections sont les bienvenues : [comment aider](../../CONTRIBUTING.md#translations).

## <a name="supported-versions"></a>Versions prises en charge

Seule la dernière version reçoit des correctifs.

| Version | Prise en charge |
|---|---|
| 1.7.x | oui |
| plus anciennes | non, merci de mettre à jour |

## <a name="known-problems-in-older-versions"></a>Problèmes connus dans les anciennes versions

Chaque version depuis la toute première reste sur GitHub avec sa release, pour que l'historique soit
complet. Ces versions ont des problèmes de sécurité connus dans leurs installateurs, et leurs notes de
version portent un avertissement en haut. Utilise toujours la [dernière release](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest).

| Problème | Versions | Corrigé dans |
|---|---|---|
| L'installateur ne vérifie pas les liens : un lien symbolique, une jonction ou un lien physique dans le dossier du jeu peut lui faire écrire ou supprimer des fichiers ailleurs (CWE-59) | 0.9.9 à 1.6.1 | 1.6.2 (en partie), 1.6.6 |
| Le journal de débogage (désactivé par défaut) peut montrer le nom d'utilisateur Windows dans des chemins hors de `C:\Users` (CWE-532) | 1.5.0 à 1.6.1 | 1.6.2 |
| Les installateurs ne vérifient les liens que par leur chemin : un lien échangé entre la vérification et l'écriture, un lien physique ou un lien au-dessus du dossier du jeu fonctionnent toujours (CWE-59, CWE-61, CWE-367) | 1.6.2 à 1.6.5 | 1.6.6 |
| L'installateur charge des DLL Windows depuis le dossier d'où il a été lancé, si bien qu'une DLL déposée à côté s'exécute (CWE-427) | 1.6.2 à 1.6.5 | 1.6.6 |
| Les chemins venant du registre et des fichiers de Steam sont utilisés sans vérification, si bien qu'une valeur piégée pourrait par exemple faire se connecter Windows à un partage réseau (CWE-22) | 0.9.9 à 1.6.7 | 1.6.8 |

L'analyse de code de GitHub les a signalés (alertes #2 à #10, #13, #14 et #17). Le mod lui-même, dans le
jeu, n'a jamais été concerné.

## <a name="what-counts-as-a-security-problem"></a>Ce qui compte comme problème de sécurité

Le mod est un fichier GDScript que le jeu charge au démarrage. Il s'exécute avec les mêmes droits que le
jeu lui-même. Les installateurs écrivent `override.cfg` et le fichier du mod dans le dossier du jeu :
`install.ps1` (du zip) et l'exe d'installation (`setup/Setup.cs`), qui contient le fichier du mod.
Les deux exécutent le même code de fichiers : le bloc C# de `install.ps1`, que la compilation de
l'installateur intègre. Aucun des deux ne télécharge quoi que ce soit.

L'exe d'installation n'est pas signé. Chaque release indique la somme de contrôle SHA256 de l'exe et du
zip, pour que tu puisses vérifier que ton téléchargement est bien celui compilé depuis ce dépôt.

Les installateurs s'exécutent souvent en administrateur, et les bibliothèques Steam sont souvent
modifiables par tous les utilisateurs du PC. Personne pouvant écrire dans le dossier du jeu ne doit donc
pouvoir rediriger les installateurs vers d'autres fichiers :

- Le dossier du jeu, `mods` et le dossier des réglages sont ouverts une fois et gardés ouverts pendant que
  l'installateur travaille, si bien qu'ils ne peuvent pas être renommés ou remplacés par un lien entre-temps.
  Chaque fichier est ouvert relativement à eux, si bien qu'aucun chemin n'est résolu deux fois.
- Les liens sont refusés : liens symboliques, jonctions et liens physiques, vérifiés sur le fichier
  ouvert lui-même.
- Rien n'est écrit dans un fichier existant. Le nouveau contenu va dans un nouveau fichier qui prend
  ensuite le nom, si bien que même un fichier échangé au dernier moment est remplacé, jamais écrit à
  travers.
- `override.cfg` reçoit le vrai chemin du dossier du jeu, sans aucun lien.
- Si un dossier sur le chemin des réglages du mod est un lien, le désinstallateur laisse les réglages
  tranquilles.
- Les chemins venant de l'extérieur des installateurs (le dossier de Steam dans le registre, la liste des
  bibliothèques Steam, le nom du dossier du jeu dans le manifeste de Steam, `--path`) ne sont utilisés que
  s'ils sont de simples chemins absolus : pas de parties `..`, pas de chemins de périphérique comme
  `\\?\`, et des dossiers Steam uniquement sur un disque local. Ainsi, une valeur abîmée ou piégée ne peut
  pas envoyer les installateurs ailleurs, ni faire se connecter Windows à un partage réseau.
- L'installateur ne charge les DLL Windows que depuis `System32`, jamais depuis le dossier où il a été
  téléchargé.

Le journal de débogage masque les identifiants Steam et le nom d'utilisateur Windows partout où il
apparaît comme nom de dossier dans un chemin.

Ces protections sont arrivées en 1.6.2 et 1.6.6, et les vérifications de chemins en 1.6.8, chaque fois
après que l'analyse de code de GitHub a signalé les points faibles.
Chaque attaque décrite par l'analyse est reproduite dans un test
([`.github/tests/installer_test.ps1`](../../.github/tests/installer_test.ps1)) qui tourne contre les deux
installateurs à chaque push.

Signale par exemple :

- un installateur (`install.ps1` ou l'exe d'installation) qui écrit, supprime ou écrase des fichiers hors
  du dossier du jeu ou du propre fichier de réglages du mod,
- le mod ou l'installateur qui exécute du code ou charge des fichiers depuis des endroits où il ne
  devrait pas,
- tout ce qui pourrait exposer des données personnelles, comme ton nom Steam ou ton identifiant Steam.

Ne sont pas des problèmes de sécurité (utilise plutôt une issue normale ou les Discussions) :

- les bugs, plantages ou mauvais nombres dans le mod,
- les moyens de tricher dans le jeu lui-même. Le mod ne fonctionne qu'en solo et bloque le classement et
  les succès Steam pour une partie pendant laquelle une triche ou un mod était actif.

## <a name="how-to-report"></a>Comment signaler

Merci de **ne pas ouvrir d'issue publique** pour les problèmes de sécurité.

Signale-le plutôt en privé via GitHub :
[**Report a vulnerability**](https://github.com/Rheinwolf/buckshot-roulette-modmenu/security/advisories/new)
(onglet Security, puis « Report a vulnerability »).

Indique ce que tu as trouvé, comment le reproduire et quelle version tu as utilisée. C'est un projet de
loisir, donc il n'y a pas de délai de réponse fixe, mais les signalements seront examinés dès que
possible. Tu peux écrire en français.
