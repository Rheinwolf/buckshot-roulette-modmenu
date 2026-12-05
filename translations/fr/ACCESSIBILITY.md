<!-- translation: ACCESSIBILITY.md 56eb904186100bcd -->
# <a name="accessibility"></a>Accessibilité

<!-- languages -->
[English](../../ACCESSIBILITY.md) · [Eesti](../et/ACCESSIBILITY.md) · [Русский](../ru/ACCESSIBILITY.md) · [Español (Latinoamérica)](../es-419/ACCESSIBILITY.md) · [Español (España)](../es/ACCESSIBILITY.md) · **Français** · [Italiano](../it/ACCESSIBILITY.md) · [日本語](../ja/ACCESSIBILITY.md) · [한국어](../ko/ACCESSIBILITY.md) · [Polski](../pl/ACCESSIBILITY.md) · [Português](../pt/ACCESSIBILITY.md) · [Deutsch](../de/ACCESSIBILITY.md) · [Türkçe](../tr/ACCESSIBILITY.md) · [Українська](../uk/ACCESSIBILITY.md) · [简体中文](../zh-Hans/ACCESSIBILITY.md) · [繁體中文](../zh-Hant/ACCESSIBILITY.md)
<!-- /languages -->

> [!NOTE]
> Cette page a été traduite de l'anglais avec l'aide de l'IA. La version de référence est la [version anglaise](../../ACCESSIBILITY.md) : en cas de différence, c'est elle qui fait foi. Les corrections sont les bienvenues : [comment aider](../../CONTRIBUTING.md#translations).

Ce mod doit pouvoir être utilisé par le plus grand nombre possible de joueurs. Cette page décrit ce qu'il
prend en charge aujourd'hui, ses limites connues et comment signaler un obstacle.

## <a name="what-the-mod-does"></a>Ce que fait le mod

- **Du texte, pas seulement de la couleur :** l'aide-mémoire affiche les nombres en texte (« RÉELLES 3 »,
  « INERTES 2 »), et l'état du classement est écrit en toutes lettres (« CLASSEMENT : OUI / NON »), pas
  seulement indiqué par une couleur.
- **De la forme, pas seulement de la couleur :** dans la rangée de cartouches, une cartouche que tu n'as
  pas vue est un contour gris creux, une cartouche connue est un bloc plein avec un culot en laiton. Les
  cartouches connues et inconnues se distinguent donc aussi par leur forme.
- **Mode daltonien :** si l'option daltonien du jeu lui-même est activée, les cartouches utilisent les
  couleurs daltoniennes du jeu (blanc = réelle, gris foncé = inerte).
- **Affichage calme :** les nombres et la rangée de cartouches restent à l'écran pendant toute la manche,
  y compris entre deux chargements (« RÉELLES 0 INERTES 0 »), au lieu d'apparaître et de disparaître.
- **Grand affichage :** l'option « Grand affichage » double la taille de l'affichage des cartouches.
- **Affichages déplaçables :** dans l'onglet ÉCRAN de la page des graphismes, l'affichage des cartouches
  et l'affichage FPS peuvent chacun être placés dans n'importe quel coin ou en haut ou en bas au centre,
  par exemple là où ils sont plus faciles à voir ou ne cachent rien. S'ils partagent le même endroit,
  l'affichage FPS se place au-dessus de l'affichage des cartouches au lieu de le cacher.
- **Page des graphismes :** le filtre rétro du jeu (sa réduction des couleurs) peut être désactivé pour
  des dégradés de couleur lisses, et toute résolution 3D autre que *Original* dessine aussi les textes et
  les menus à la résolution de la fenêtre, si bien que la police pixel a des bords plus nets. Chaque
  valeur peut être atteinte avec le seul bouton gauche de la souris, car les valeurs tournent en boucle.
  Le clic droit (valeur précédente) n'est qu'un raccourci.
- **Luminosité et netteté :** dans l'onglet ÉCRAN de la page des graphismes, la scène 3D peut être
  éclaircie (jusqu'à 200 %) ou assombrie (jusqu'à 50 %), par exemple si les salles sombres du jeu sont
  difficiles à voir ou si les scènes claires sont désagréables. La netteté rend les bords et les textures
  de la scène 3D plus précis. Les menus et les textes ne sont modifiés par aucun des deux.
- **Des onglets sans défilement :** les pages des graphismes, des triches et des mods sont divisées en
  onglets (par exemple QUALITÉ, DÉTAILS, ÉCRAN), si bien que chaque réglage tient à l'écran sans
  défilement. On change d'onglet d'un clic gauche, et une étoile (\*) à côté du nom d'un onglet indique
  qu'un réglage y a été modifié, par un signe et pas seulement par une couleur.
- **Un jeu à ta mesure :** si le jeu est trop difficile, trop rapide ou trop stressant, les triches et les
  mods peuvent l'adoucir : *ordre des cartouches* évite de compter et de retenir, *invulnérable*,
  *restaurer les vies* ou plus de vies (page des mods) enlèvent la pression. Ils ne coûtent que l'entrée
  au classement et les succès Steam de cette partie. À l'inverse, *le donneur sait tout* rend le jeu plus
  difficile.
- **Moins de chaleur et de bruit de ventilateurs :** la limite FPS plafonne la fréquence d'images, ce qui
  peut rendre le PC plus silencieux.
- **Retour sûr depuis la bêta graphique :** la limite de rendu bêta prévient sur la page même qu'il vaut
  mieux désactiver d'abord MSAA et TAA. Si le jeu ne se termine malgré tout pas proprement pendant que la
  bêta est active, le démarrage suivant revient au 2x du moteur, si bien que le jeu et le menu restent
  accessibles.
- **16 langues :** le mod suit automatiquement le réglage de langue du jeu.
- **Les réglages sont mémorisés** d'une session de jeu à l'autre, si bien que tu ne configures tout
  qu'une fois.
- **Pas de saisie accidentelle :** tant que le menu est ouvert, le jeu ne reçoit aucune saisie. La seule
  action minutée est le clic de confirmation pour la première triche ou le premier mod d'une partie
  propre (un second clic dans les 4 secondes), qui évite d'en activer un par accident.

## <a name="the-setup"></a>L'installateur

- **Clavier :** **Tab** passe d'un bouton à l'autre, **Entrée** lance l'action principale (Installer,
  Mettre à jour, Lancer le jeu) et **Échap** ferme la fenêtre ou annule la question de retrait. Le bouton
  sélectionné a un contour visible.
- **Lecteurs d'écran :** chaque bouton s'annonce comme bouton avec son nom, la carte du dossier se lit
  « Dossier du jeu : ... » et la carte d'état donne son titre et son texte. Cela a été vérifié via
  l'interface d'accessibilité de Windows (MSAA) qu'utilisent NVDA et le Narrateur, mais pas encore dans
  une vraie session avec un lecteur d'écran, donc les retours sont les bienvenus.
- **Pas seulement de la couleur :** chaque état a, à côté de sa marque de couleur, un titre en mots
  (« Jeu trouvé. Prêt à installer. », « Pas d'accès en écriture au dossier du jeu. »).
- **Mise à l'échelle :** la fenêtre suit la mise à l'échelle de l'affichage de Windows et se dessine à la
  résolution propre de l'écran, si bien que le texte reste net.
- **16 langues :** l'installateur s'ouvre dans la langue du jeu (ou dans celle de Windows si le jeu n'a
  pas encore été lancé). Le bouton de langue en haut à droite la change à la souris ou au clavier (y aller
  avec Tab, puis Entrée et les flèches). Les longs textes passent à la ligne et la fenêtre s'agrandit pour
  les contenir, si bien que rien n'est coupé dans aucune langue.
- Si l'installateur ne fonctionne pas chez toi, `install.bat` du zip fait la même chose dans une fenêtre
  de console.

## <a name="supported-environment"></a>Environnement pris en charge

- Buckshot Roulette V2.2.0, version Steam, sous Windows.
- Souris et clavier.

## <a name="known-limitations"></a>Limites connues

- **Il faut une souris pour le menu.** F1 ouvre et ferme le menu, mais les options ne se changent que d'un
  clic de souris. Il n'y a pas encore de navigation au clavier ou à la manette dans le menu.
- **F1 ne peut pas être remplacé** par une autre touche.
- **Petite police pixel.** Le mod utilise la police pixel du jeu, conçue pour sa résolution de 960×540. Le
  menu lui-même ne peut pas être agrandi, seulement l'affichage des cartouches (avec « Grand affichage »).
  Une résolution 3D plus élevée dans la page des graphismes rend la police plus nette, mais pas plus
  grande.
- **Couleurs dans la rangée de cartouches.** Les cartouches connues (toutes avec *ordre des cartouches*,
  sinon celles que tu as vues avec le téléphone jetable ou la loupe) apparaissent en blocs rouges (réelle)
  et bleus (inerte), avec une marque jaune sous la cartouche dans la chambre. La rangée n'a pas encore
  d'alternative textuelle ; les nombres au-dessus en sont une.
- **Pas de prise en charge des lecteurs d'écran.** Le jeu lui-même n'expose pas son interface aux lecteurs
  d'écran, et le mod ne le peut pas non plus.

## <a name="report-a-barrier"></a>Signaler un obstacle

Si quelque chose dans le mod est difficile ou impossible à utiliser pour toi, ouvre une issue avec le
formulaire
[**Accessibility barrier**](https://github.com/Rheinwolf/buckshot-roulette-modmenu/issues/new?template=accessibility.yml)
ou lance un fil dans les
[Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions). Décris ce que tu
essayais de faire, ce qui t'en a empêché et, si tu veux, ce qui t'aiderait. Tu peux écrire en français.
