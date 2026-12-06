<!-- translation: README.md ffa1faeddd32051d -->
# <a name="buckshot-roulette--mod-menu"></a>Buckshot Roulette – menu mod

<!-- languages -->
[English](../../README.md) · [Eesti](../et/README.md) · [Русский](../ru/README.md) · [Español (Latinoamérica)](../es-419/README.md) · [Español (España)](../es/README.md) · **Français** · [Italiano](../it/README.md) · [日本語](../ja/README.md) · [한국어](../ko/README.md) · [Polski](../pl/README.md) · [Português](../pt/README.md) · [Deutsch](../de/README.md) · [Türkçe](../tr/README.md) · [Українська](../uk/README.md) · [简体中文](../zh-Hans/README.md) · [繁體中文](../zh-Hant/README.md)
<!-- /languages -->

> [!NOTE]
> Cette page a été traduite de l'anglais avec l'aide de l'IA. La version de référence est la [version anglaise](../../README.md) : en cas de différence, c'est elle qui fait foi. Les corrections sont les bienvenues : [comment aider](../../CONTRIBUTING.md#translations).

> [!IMPORTANT]
> **Mod de fan non officiel par [Rheinwolf](https://github.com/Rheinwolf).** Je ne suis **pas** le développeur de Buckshot Roulette, juste un moddeur amateur.
> Buckshot Roulette est un jeu de **Mike Klubnika** (éditeur : **CRITICAL REFLEX**). Ce projet n'est ni
> affilié à eux ni approuvé par eux.
>
> **Ce dépôt ne contient aucune donnée du jeu :** pas de fichiers du jeu, pas de scripts extraits, pas de
> modèles, textures ou sons. Il ne contient que le script du mod et ses installateurs (plus des captures
> d'écran du jeu dans `docs/`). Il te faut ta propre copie du jeu, achetée légalement.

Un petit menu mod pour Buckshot Roulette (version Steam). Appuie sur **F1** pour l'ouvrir. Dans le menu
principal du jeu, la ligne avec la version du jeu en bas à gauche montre que le mod est chargé, par exemple
`V2.2.0 (STEAM) - VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)`. La première fois que tu ouvres le menu, une
courte intro se lance :

![Intro](../../docs/intro.png)

![Menu mod](../../docs/menu.png)

## <a name="what-the-engine-can-do"></a>Ce que le moteur sait faire

Le moteur du jeu lui-même, avec les réglages graphiques du mod poussés au maximum et un rendu en
**15360×8640 (16K)**. Pas une seule nouvelle texture ni un seul nouveau modèle : uniquement ce que contient
le jeu installé.

[![La table du donneur, rendue en 15360x8640 et réduite en 3840x2160](../../docs/render-table-4k.jpg)](../../docs/render-table-4k.jpg)

![À gauche : l'image du jeu en 960x540. À droite : la même vue, rendue en 15360x8640](../../docs/render-compare.jpg)

![Le visage du donneur : 192x108 pixels dans l'original, 3072x1728 pixels avec le mod](../../docs/render-zoom.jpg)

<details>
<summary>Plus de rendus</summary>

![La vue du joueur sur la table](../../docs/render-player-view.jpg)

![La vue du joueur : original et mod côte à côte](../../docs/render-compare-player-view.jpg)

![Le donneur de près](../../docs/render-dealer.jpg)

![Les toilettes](../../docs/render-restroom.jpg)

![Le défibrillateur et le radiocassette](../../docs/render-defibrillator.jpg)

![Le club](../../docs/render-club.jpg)

![Un client du club](../../docs/render-smoker.jpg)
</details>

*Comment elles ont été faites :* chaque image est une seule image de 15360×8640, rendue sur une GeForce
RTX 3050 (6 Go) à environ 1 image par seconde, puis réduite en 4K ou en 1080p. Réglages : filtrage
anisotrope 16x, résolution des ombres 16384, filtre des ombres Ultra, FXAA, anti-bandes, filtre rétro
désactivé. La caméra est placée aux positions de caméra du jeu lui-même. Pour ces images, la scène a tourné
sans les scripts du jeu, donc rien n'est posé sur la table et les marqueurs de clic `[ ]` sont toujours
visibles. Le côté « original » est l'image du jeu en 960×540 avec son filtre rétro, agrandie sans lissage.
Dans le jeu, cette même taille correspond à la résolution 3D 4320p avec 200 % de suréchantillonnage et la
limite de rendu 8x sur un écran 1080p ou 1440p (voir [Limite de rendu bêta](#beta-render-limit)).

## <a name="features"></a>Fonctionnalités

| Option | Par défaut | Ce qu'elle fait | Classement et succès |
|---|---|---|---|
| **Aide-mémoire** | **oui** | Affiche combien de cartouches réelles et inertes il reste. Le jeu annonce lui-même ces nombres quand il charge le fusil ; il te suffirait de compter. Sous les nombres, un contour gris par cartouche. Une cartouche que tu as vue avec le **téléphone jetable** ou la **loupe** prend sa couleur et avance au fil des tirs. | restent ouverts |
| **Grand affichage** | non | Double la taille de l'affichage des cartouches. | aucun effet |
| **Journal de débogage** | non | Écrit ce que fait le mod, les FPS, les saccades et les erreurs dans `mods\buckshot_modmenu.log` dans le dossier du jeu, ligne par ligne, au fur et à mesure. Au plus 128 Mo, conservé d'une session à l'autre, pour pouvoir retrouver les problèmes plus tard. Voir [Journal de débogage](#debug-log). | aucun effet |
| **Triches** | non | Ouvre la page des triches avec quatre onglets : l'ordre des cartouches, invulnérable, restaurer tes vies, le donneur à 1 vie, choisir l'objet que tu tires, tes objets par chargement, inverser la cartouche chambrée, dégâts doubles et menottes sans fin. Voir [Triches](#cheats). | bloqués |
| **Mods** | original | Ouvre la page des mods avec trois onglets : *le donneur sait tout* (une partie hardcore), les vies, les cartouches et les objets par chargement, la réserve d'objets, et un objet perso qui envoie la cartouche dans la chambre au fond, avec F2 ou comme vrai objet de la mallette. Voir [Mods](#mods). | bloqués |
| **Graphismes** | original | Ouvre la page des graphismes avec trois onglets : résolution 3D jusqu'à 8K, suréchantillonnage, une limite de rendu bêta jusqu'à 16x, MSAA, FXAA, TAA, filtres de textures, qualité des ombres, bloom, le filtre rétro, luminosité, netteté, anti-bandes, VSync, une limite FPS, et l'emplacement de l'affichage FPS et de l'affichage des cartouches. Voir [Graphismes](#graphics). | aucun effet |

Pendant que tu joues, l'**affichage des cartouches** (en haut à gauche, sauf si tu le déplaces dans la
page des graphismes) montre toujours si la partie en cours compterait encore pour le classement. Les
nombres et la rangée de cartouches restent à l'écran toute la manche, y compris entre deux chargements
(« RÉELLES 0 INERTES 0 »), donc l'affichage n'apparaît et ne disparaît pas sans cesse :

![Affichage des cartouches](../../docs/hud.png)

*À gauche : seulement l'aide-mémoire. Le téléphone jetable a montré que la cartouche 3 est réelle, le reste
est inconnu (gris). Au centre : l'ordre des cartouches et le donneur sait tout ensemble, un duel à armes
égales (DUEL). À droite : le donneur sait tout seul, une partie hardcore (HARDCORE), plus d'autres mods
(MODS) : l'objet perso *cartouche au fond*, encore utilisable deux fois dans ce chargement.*

## <a name="cheats"></a>Triches

La ligne **Triches** ouvre une page avec quatre onglets : **SAVOIR**, **VIES**, **OBJETS** et **FUSIL**.
Tout est désactivé par défaut. Une étoile (\*) à côté du nom d'un onglet signifie que quelque chose y est
activé. **Clique** sur un réglage pour passer à la valeur suivante et fais un **clic droit** pour revenir.
**[ RÉINITIALISER ]** désactive toutes les triches.

Chaque triche coûte la partie où elle a été utilisée : **pas de classement, pas de succès Steam**, voir
[Fair-play et classement](#fairness-and-leaderboard).

![Page des triches, onglet SAVOIR](../../docs/cheats.png)

<details>
<summary>Les onglets VIES, OBJETS et FUSIL</summary>

![Page des triches, onglet VIES](../../docs/cheats-lives.png)

![Page des triches, onglet OBJETS](../../docs/cheats-items.png)

![Page des triches, onglet FUSIL](../../docs/cheats-shotgun.png)
</details>

*Valeurs d'exemple.*

| Onglet | Triche | Valeurs | Ce qu'elle fait |
|---|---|---|---|
| SAVOIR | **Ordre des cartouches** | **Non**, Oui | Colore chaque cartouche dans l'affichage des cartouches, si bien que tu vois l'ordre exact en permanence. La cartouche dans la chambre est marquée en jaune. Tu ne tires plus la loupe ni le téléphone jetable, ils ne te serviraient à rien : tes autres objets sortent plus souvent à la place. Le donneur les reçoit toujours. (S'appelait *mode triche* jusqu'à la v1.5.1.) |
| VIES | **Invulnérable** | **Non**, Oui | Les tirs et les médicaments périmés ne te coûtent aucune vie. |
| VIES | **Restaurer les vies** | [ UTILISER ] | Tes vies reviennent au maximum. Seulement à ton tour. |
| VIES | **Donneur à 1 vie** | [ UTILISER ] | Le donneur tombe à 1 vie. Seulement à ton tour. |
| OBJETS | **Choisir l'objet** | **Aléatoire**, l'un des 9 objets, *cartouche au fond* | Chaque objet que tu tires de la mallette est celui-ci. Il doit être dans la réserve d'objets de la partie en cours (voir [Mods](#mods)) ; sinon la ligne indique « PAS DANS LA RÉSERVE » et tu tires au hasard. *Cartouche au fond* ne marche que tant qu'il sort de la mallette. |
| OBJETS | **Tes objets par chargement** | **Original**, 1 à 8 | Combien d'objets tu tires par chargement. Le donneur garde son nombre. |
| FUSIL | **Inverser la cartouche chambrée** | [ UTILISER ] | Une réelle devient inerte, une inerte devient réelle. Seulement à ton tour. |
| FUSIL | **Dégâts doubles** | **Non**, Oui | Tes tirs sur le donneur enlèvent deux fois plus de vies. |
| FUSIL | **Menottes sans fin** | **Non**, Oui | Un donneur menotté reste menotté jusqu'au chargement suivant. |

Les boutons **[ UTILISER ]** agissent une fois et nécessitent ton tour : si ce n'est pas ton tour ou s'il
n'y a rien à faire (par exemple, tes vies sont déjà au maximum), le bouton l'indique.

## Mods

La ligne **Mods** ouvre une page avec trois onglets : **RÈGLES**, **RÉSERVE D'OBJETS** et **OBJETS PERSO**.
Les mods changent les règles d'une partie au lieu de t'aider : *le donneur sait tout* la rend même beaucoup
plus difficile. Tout commence avec les règles du jeu lui-même, et **[ RÉINITIALISER ]** les rétablit. Comme
les triches, un mod coûte la partie : **pas de classement, pas de succès Steam**.

![Page des mods, onglet RÈGLES](../../docs/mods.png)

<details>
<summary>Les onglets RÉSERVE D'OBJETS et OBJETS PERSO</summary>

![Page des mods, onglet RÉSERVE D'OBJETS](../../docs/mods-pool.png)

![Page des mods, onglet OBJETS PERSO](../../docs/mods-custom.png)
</details>

*Valeurs d'exemple. Avec l'ordre des cartouches activé, la loupe et le téléphone jetable affichent DONNEUR
SEULEMENT.*

| Onglet | Mod | Valeurs | Ce qu'il fait |
|---|---|---|---|
| RÈGLES | **Le donneur sait tout** | **Non**, Oui | Le donneur connaît chaque cartouche, en permanence. Seul, c'est une partie hardcore : l'affichage des cartouches indique HARDCORE. Avec la triche *ordre des cartouches*, les deux camps savent tout : un duel à armes égales, affiché DUEL. Le donneur ne tire plus la loupe ni le téléphone jetable, ses autres objets sortent plus souvent à la place. (S'appelait *mode duel* jusqu'à la v1.5.1.) |
| RÈGLES | **Vies** | **Original**, 1 à 6 | Les vies des deux camps au début d'une manche. Un changement se voit à partir de la manche suivante. |
| RÈGLES | **Cartouches par chargement** | **Original**, 2 à 8 | Combien de cartouches entrent dans le fusil par chargement. Réelles et inertes gardent à peu près le mélange du jeu. |
| RÈGLES | **Objets par chargement** | **Original**, 0 à 8 | Combien d'objets toi et le donneur tirez par chargement, y compris à la première manche. 0 = aucun objet. |
| RÉSERVE D'OBJETS | **Scie, loupe, bière, paquet de cigarettes, menottes, médicament périmé, téléphone jetable, adrénaline, inverseur** | **Original**, Oui, Non | Quels objets peuvent sortir de la mallette. *Oui* = aussi dans un mode de jeu qui exclut cet objet (le jeu principal n'a que les cinq premiers). *Non* = jamais. Si la réserve devenait trop petite pour le jeu, la sienne est utilisée et la page l'indique. |
| OBJETS PERSO | **Cartouche au fond** | **Non**, 1 à 3 | Un objet perso rien que pour toi, utilisable jusqu'à ce nombre de fois par chargement : la cartouche dans la chambre part au fond du fusil et la suivante monte. Utilise-le pendant ton tour avec **F2**, ou avec **[ UTILISER ]** dans la ligne du dessous. L'affichage des cartouches indique combien d'utilisations il reste. |
| OBJETS PERSO | **Dans la mallette** | **Non**, 1 à 3 | *Cartouche au fond* comme vrai objet : une cartouche jaune qui sort de la mallette comme les autres objets, rien que pour toi, au plus ce nombre à la fois sur ta table. Prends-la pendant ton tour pour l'utiliser. Fonctionne tout seul : la ligne du dessus peut rester désactivée. |

**Cartouche au fond** fonctionne comme un objet qui n'est pas dans la mallette. Ce que toi et le donneur
saviez des cartouches se déplace avec elles : une cartouche que tu as vue avec la loupe reste connue au fond,
et le donneur oublie la cartouche dans la chambre qu'il connaissait (avec *le donneur sait tout*, il connaît
aussitôt la nouvelle). Avec une seule cartouche, il n'y a rien à envoyer au fond, et juste après l'inverseur,
tant que tu ne connais pas la cartouche dans la chambre, l'objet attend que tu la connaisses. Le mod ne prend
F2 que tant que l'objet est activé.

**Dans la mallette** (depuis la v1.8.0), le même objet devient un vrai : une cartouche de fusil jaune que tu
tires avec tes autres objets. Le donneur ne la reçoit jamais et ne te la prend jamais. Passe la souris dessus
pour lire ce qu'elle fait, et prends-la pendant ton tour : la cartouche dans la chambre part au fond, avec le
bruit du jeu d'une cartouche qu'on charge. Tant qu'elle ne peut rien faire (une seule cartouche restante, ou
juste après l'inverseur tant que tu ne connais pas la cartouche dans la chambre), le jeu ne te laisse pas la
prendre, comme tout objet inutilisable à ce moment-là, et tu la gardes pour plus tard. La triche *choisir
l'objet* peut la choisir aussi.

![Cartouche au fond de ton côté de la table](../../docs/briefcase-item.jpg)

*La cartouche jaune de ton côté de la table, à côté d'un inverseur, d'une bière et d'une loupe. Le filtre
rétro du jeu adoucit son jaune.*

**La loupe et le téléphone jetable** ne font que montrer des cartouches, ils sont donc inutiles à un camp
qui connaît chaque cartouche. Avec *ordre des cartouches* activé, tu ne les tires plus ; avec *le donneur
sait tout* activé, le donneur ne les tire plus. Leurs lignes dans la réserve d'objets indiquent alors en
jaune qui les reçoit encore : DONNEUR SEULEMENT, TOI SEULEMENT, ou NON quand les deux camps savent tout.
Mets une ligne sur **Oui** pour garder cet objet pour les deux camps.

## <a name="graphics"></a>Graphismes

La ligne **Graphismes** ouvre sa propre page avec trois onglets : **QUALITÉ**, **DÉTAILS** et **ÉCRAN**.
Clique sur un onglet pour y passer. Une étoile (\*) à côté du nom d'un onglet signifie qu'au moins un
réglage de cet onglet diffère de l'original. **Clique** sur un réglage pour passer à la valeur suivante et
fais un **clic droit** pour revenir à la précédente. Chaque réglage part du rendu original du jeu, et
**[ RÉINITIALISER ]** rétablit tout à tout moment.

![Page des graphismes, onglet QUALITÉ](../../docs/graphics.png)

<details>
<summary>Les onglets DÉTAILS et ÉCRAN</summary>

![Page des graphismes, onglet DÉTAILS](../../docs/graphics-details.png)

![Page des graphismes, onglet ÉCRAN](../../docs/graphics-screen.png)
</details>

*Valeurs d'exemple.*

**QUALITÉ**

| Réglage | Valeurs | Ce qu'il fait |
|---|---|---|
| **Résolution 3D** | **Original**, 720p, 1080p, 1440p, 2160p (4K), 2880p (5K), 3240p (6K), 4320p (8K), Native | La résolution de rendu de la scène 3D. *Original* est le 960×540 du jeu. *Native* est ton écran. Les valeurs au-dessus de ton écran fonctionnent aussi : la scène est rendue plus grande puis réduite. Dès que ce n'est pas *Original*, les textes et les menus sont aussi dessinés nets à la résolution de la fenêtre. |
| **Suréchantillonnage** | **Non**, 125 %, 150 %, 200 % | Multiplie la résolution 3D choisie, la rend puis la réduit, pour les bords les plus propres. Très exigeant. Fonctionne aussi avec *Original* : 200 % rend en 1920×1080 et garde le look pixel. |
| **Limite de rendu** | **2x**, 4x (bêta), 8x (bêta), 16x (bêta) | Jusqu'où la résolution 3D peut dépasser ton écran, par côté. 2x est la limite propre du moteur. 4x, 8x et 16x sont une bêta qui va au-delà, voir [Limite de rendu : 2x ou 4x-16x ?](#render-limit-2x-or-4x-16x). **Désactive d'abord MSAA et TAA**, sinon le jeu peut se figer. N'a d'effet que si la résolution 3D n'est pas *Original*. |
| **Mise à l'échelle** | **Bilinéaire**, FSR 1.0 | Comment l'image 3D est agrandie quand elle est plus petite que la fenêtre (par exemple 720p sur un écran 1440p). FSR 1.0 est plus net. Sans effet à la résolution native ou au-dessus. |
| **MSAA** | **Non**, 2x, 4x, 8x | Lisse les bords des objets 3D. Coûte beaucoup de performances. |
| **FXAA** | **Non**, Oui | Lisse les bords en post-traitement. Ne coûte presque rien, l'image devient un peu plus douce. |
| **TAA** | **Non**, Oui | Lisse les bords et le scintillement sur plusieurs images. Peut baver en mouvement. |

**DÉTAILS**

| Réglage | Valeurs | Ce qu'il fait |
|---|---|---|
| **Filtre de textures** | **Original**, Bilinéaire, Trilinéaire, Anisotrope 2x, 4x, 8x, 16x | *Original* garde le mélange du jeu entre textures nettes au pixel près et textures lissées. Les autres valeurs appliquent un même filtre à toutes les textures 3D. Le filtrage anisotrope garde les textures nettes sous des angles rasants, par exemple la table. S'applique immédiatement, sans redémarrage. |
| **Résolution des ombres** | 32, 64, 128, 256, 512, 1024, 2048, **4096**, 8192, 16384, 32768, 65536, 131072, 262144 px | La taille de la carte d'ombres des lumières. Des valeurs plus élevées donnent des bords d'ombre plus nets, mais demandent plus de mémoire graphique et coûtent des images par seconde. À 2048, les bords deviennent nettement crénelés, en dessous la plupart des ombres s'estompent. Le mod vérifie la plus grande texture que ta carte graphique autorise (16384 ou 32768 sur les cartes actuelles) : au-delà, il utilise cette limite et ajoute « (MAX) » à la valeur. Voir [La résolution des ombres en détail](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Graphics-fr#shadow-resolution-in-detail). |
| **Filtre des ombres** | Dur, Très bas, **Bas**, Moyen, Haut, Ultra | La douceur des bords des ombres. *Dur* n'a aucun adoucissement. Haut et Ultra coûtent beaucoup d'images par seconde. |
| **Bloom** | **Non**, Bas, Haut | Une douce lueur autour des lumières et des surfaces claires. Ne fait pas partie du rendu original. |

**ÉCRAN**

| Réglage | Valeurs | Ce qu'il fait |
|---|---|---|
| **Luminosité** | 50 %, 70 %, 85 %, **100 %**, 115 %, 130 %, 150 %, 175 %, 200 % | Rend la scène 3D plus claire ou plus sombre. Les menus, les textes et l'affichage du mod restent tels quels. Les fondus du jeu lui-même fonctionnent toujours par-dessus. |
| **Netteté** | **Non**, 25 %, 50 %, 75 %, 100 % | Un filtre de netteté sur l'image 3D, pour des bords et des textures plus précis, y compris après FXAA ou TAA. Les menus et les textes ne sont pas accentués. Ne coûte presque aucune image par seconde. |
| **Filtre rétro** | **Oui**, Non | La réduction des couleurs propre au jeu. Elle est activée par défaut, comme dans l'original. Désactive-la pour des dégradés de couleur lisses. |
| **Anti-bandes** | **Non**, Oui | Lisse les paliers de couleur visibles dans les dégradés sombres. Fonctionne mieux avec le filtre rétro désactivé, car le filtre rétro ajoute volontairement ses propres paliers de couleur. |
| **VSync** | **Oui**, Non, Adaptatif, Rapide | *Oui* se synchronise avec ton écran, sans déchirement. *Non* permet plus de FPS, mais l'image peut se déchirer. *Adaptatif* ne déchire que quand la fréquence d'images tombe sous celle de l'écran. *Rapide* (mailbox) n'a pas de déchirement et moins de latence d'entrée ; tous les pilotes graphiques ne le prennent pas en charge. |
| **Limite FPS** | **Non**, 30, 60, 90, 120, 144, 165, 240 | Plafonne la fréquence d'images. Moins de chaleur et de bruit de ventilateurs, surtout avec VSync désactivé. |
| **Affichage FPS** | **Non**, En haut à droite, En bas à droite, En bas au centre, En bas à gauche, En haut à gauche, En haut au centre | Affiche la fréquence d'images et la résolution 3D actuelle à l'endroit choisi, par exemple `60 FPS - 1920X1080`. |
| **Affichage des cartouches** | **En haut à gauche**, En haut au centre, En haut à droite, En bas à droite, En bas au centre, En bas à gauche | L'endroit où se trouve l'affichage des cartouches (nombres, rangée de cartouches et ligne du classement) pendant une manche. À droite ou au centre, son texte s'aligne sur ce côté. Si l'affichage FPS utilise le même endroit, il se place juste au-dessus de l'affichage des cartouches au lieu de le cacher. |

**Gras** = le rendu original du jeu et la valeur par défaut.

- Les réglages sont enregistrés et réappliqués au démarrage suivant. Les réglages des anciennes versions
  sont conservés ; les nouveaux réglages partent de l'original. Un affichage FPS qui était « activé » avant
  la v1.5.0 reste en haut à droite.
- Ils ne changent que la façon dont le jeu est dessiné sur ton propre écran. Ils n'affectent jamais le
  classement.
- **Performances :** le jeu est déjà exigeant dans certaines salles. Avec une carte graphique faible ou
  intégrée, *Native* ou plus peut diviser la fréquence d'images par deux. Si ça saccade, essaie 720p ou
  1080p avec FSR 1.0 et FXAA.
- **Limite du moteur :** le jeu tourne sous Godot 4.1, qui rend la scène 3D au maximum au double de la
  résolution de ton écran par côté (quatre fois les pixels). Si la résolution et le suréchantillonnage
  ensemble demandent plus que ce que la limite de rendu permet, le mod utilise le maximum et l'affichage
  FPS ajoute « (MAX) ». Avec la limite de rendu 2x, le maximum sur un écran 1440p est 5120×2880 (5K), sur
  un écran 4K 7680×4320 (8K). Godot 4.1 n'a pas de SMAA ; pour des bords encore plus lisses, ajoute MSAA,
  FXAA ou TAA.
- **Autres formats d'image** (16:10, 21:9, ...) : le jeu affiche toujours une image 16:9 et remplit le reste
  avec des bandes noires. Les valeurs de résolution se rapportent à la hauteur de cette image 16:9, donc
  elles fonctionnent sur n'importe quel écran.
- Les réglages de la v1.1.0 sont repris. Les anciennes valeurs de résolution 150 % et 200 % deviennent
  *Native* avec un suréchantillonnage de 150 % ou 200 %.
- **Non proposés :** l'occlusion ambiante (SSAO, SSIL), les réflexions en espace écran et une lueur sans
  bloom ont été testées sur les scènes du jeu et n'y changent rien de visible. Le champ de vision ne peut
  pas être modifié, car le jeu le fixe lui-même à chaque image.

### <a name="render-limit-2x-or-4x-16x"></a>Limite de rendu : 2x ou 4x-16x ?

La limite de rendu décide de combien l'image 3D peut dépasser ton écran, **par côté**. Elle ne compte que
lorsque la résolution 3D et le suréchantillonnage ensemble demandent plus du double de ton écran.

- **2x** (par défaut) est ce que le moteur du jeu sait faire seul : jusqu'au double de la largeur et au
  double de la hauteur de ton écran, soit quatre fois les pixels. Sûr et stable sur tous les PC.
- **4x, 8x et 16x** sont une **bêta** du mod : jusqu'à 4, 8 ou 16 fois par côté. Le mod rend la scène dans
  une image cachée bien plus grande et la réduit dans la fenêtre. Les bords et les fins détails deviennent
  encore plus propres, mais c'est **extrêmement exigeant** et pensé pour des cartes graphiques puissantes.
  Désactive d'abord MSAA et TAA.

Exemple sur un **écran 1080p** (1920×1080) :

| Limite de rendu | Plus grande image 3D | Nécessaire pour |
|---|---|---|
| **2x** | 3840×2160 (4K) | jusqu'à 2160p, ou 1080p avec 200 % de suréchantillonnage |
| 4x (bêta) | 7680×4320 (8K) | 4320p, ou 2160p avec 200 % de suréchantillonnage |
| 8x (bêta) | 15360×8640 (16K) | 4320p avec 200 % de suréchantillonnage, le maximum que propose le mod |
| 16x (bêta) | ici comme 8x | seulement sur des écrans plus petits que 1080p, par exemple 1366×768 |

Si tu choisis plus que ce que la limite de rendu permet, le mod rend autant qu'elle le permet et
l'affichage FPS ajoute « (MAX) ». La limite de rendu est donc un plafond de sécurité : laisse-la sur 2x à
moins de vraiment vouloir aller plus haut.

### <a name="beta-render-limit"></a>Limite de rendu bêta

Les limites de rendu **4x**, **8x** et **16x** vont au-delà du 2x du moteur. La fenêtre cesse alors de
dessiner elle-même la 3D. Une image cachée 2, 4 ou 8 fois plus grande que l'image de ton écran rend de
nouveau la scène jusqu'à 2x, et un filtre en fait la moyenne pour la ramener dans la fenêtre. Les effets
d'écran du jeu lui-même, comme le filtre rétro, restent par-dessus. Les clics fonctionnent comme
d'habitude.

- **C'est une bêta et c'est extrêmement exigeant.** Pensée pour tester ce dont une carte graphique
  puissante est capable. Un GPU Intel intégré a atteint environ 1 FPS en 10240×5760, une GeForce RTX 3050
  (6 Go) environ 1 FPS en 15360×8640 (voir [Ce que le moteur sait faire](#what-the-engine-can-do)).
- **La plus grande image est 15360×8640 (16K) :** 4320p avec 200 % de suréchantillonnage. La limite de
  rendu nécessaire dépend de ton écran : 4x sur un écran 4K, 8x en 1080p et 1440p, 16x sur des écrans plus
  petits comme 1366×768. Si la limite de rendu est plus basse, le mod rend autant qu'elle le permet et
  l'affichage FPS ajoute « (MAX) ». De plus, Godot 4.1 limite toute image 3D à 16384 pixels par côté, sur
  toutes les cartes graphiques.
- **Désactive MSAA et TAA avant de dépasser 2x.** Ils fonctionnent aussi dans la bêta, mais multiplient la
  mémoire graphique. Mesuré sur un GPU Intel intégré : environ 26 octets par pixel sans eux, plus environ
  102 pour le MSAA 8x et 53 pour le TAA. En 15360×8640, cela fait environ 3,5 Go sans MSAA et environ
  17 Go avec le MSAA 8x. D'autres cartes diffèrent. Quand la mémoire graphique est épuisée, le jeu se fige
  et doit être fermé dans le Gestionnaire des tâches.
- **Protection contre les plantages :** si le jeu ne se termine pas proprement pendant que la bêta est
  active, le démarrage suivant revient à la limite de rendu 2x et affiche un court message.

## <a name="languages"></a>Langues

Le mod suit automatiquement le **réglage de langue du jeu lui-même**, y compris quand tu le changes dans
le menu des options du jeu pendant qu'il tourne. Il n'y a rien à configurer.

Il parle les 16 langues prises en charge par le jeu : anglais, estonien, russe, espagnol (Amérique
latine), espagnol (Espagne), français, italien, japonais, coréen, polonais, portugais, allemand, turc,
ukrainien, chinois simplifié et chinois traditionnel. Quand c'est possible, les traductions utilisent les
termes du jeu lui-même (par exemple les mots pour les cartouches réelles et inertes, le donneur et
« Double or Nothing »).

L'**installateur** parle les mêmes 16 langues. Il s'ouvre dans la langue dans laquelle tu joues. Si tu
n'as pas encore lancé le jeu, il utilise la langue de Windows, ou l'anglais si elle ne fait pas partie des
16. Le bouton de langue en haut à droite la change. `install.bat` et `uninstall.bat` sont en anglais.

Les traductions ont été écrites pour ce mod et ne sont pas officielles. Si quelque chose sonne faux dans
ta langue, n'hésite pas à ouvrir une issue ou une pull request.

**La documentation existe aussi dans les 16 langues :** ce README, [CONTRIBUTING.md](CONTRIBUTING.md),
[SECURITY.md](SECURITY.md), [ACCESSIBILITY.md](ACCESSIBILITY.md), [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)
et le [wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-fr). La barre des langues en haut de
chaque page permet d'en changer. Les traductions ont été faites avec l'aide de l'IA et suivent le texte
anglais, qui reste la version principale : si elles diffèrent un jour, c'est le texte anglais qui fait
foi. Les corrections sont très bienvenues, voir [CONTRIBUTING.md](CONTRIBUTING.md#translations). Les
issues, les discussions et les pull requests peuvent être écrites dans ta propre langue.

## Installation

> [!IMPORTANT]
> Utilise toujours la [dernière release](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest).
> Toutes les anciennes versions restent sur GitHub pour que l'historique soit complet, mais leurs
> installateurs ont des problèmes de sécurité connus : voir [Problèmes connus dans les anciennes versions](SECURITY.md#known-problems-in-older-versions).

### <a name="option-1-the-setup-easiest"></a>Option 1 : l'installateur (le plus simple)

1. Télécharge **`buckshot-roulette-modmenu-vX.Y.Z-setup.exe`** depuis la
   [dernière release](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest) et
   lance-le.
2. L'installateur trouve le jeu tout seul, y compris dans d'autres bibliothèques Steam. S'il n'y arrive
   pas, clique sur **Modifier...** et choisis `Buckshot Roulette.exe` dans le dossier du jeu (dans Steam :
   clic droit sur le jeu, puis *Gérer > Parcourir les fichiers locaux*).
3. Clique sur **Installer**, puis sur **Lancer le jeu** et appuie sur **F1**. Tu peux fermer
   l'installateur tout de suite.

L'installateur s'ouvre dans la langue de ton jeu ; le bouton avec le globe en haut à droite la change.

<p>
  <img src="../../docs/setup.png" width="49%" alt="L'installateur a trouvé le jeu et est prêt à installer">
  <img src="../../docs/setup-done.png" width="49%" alt="L'installateur a terminé : lance le jeu et appuie sur F1">
</p>

Pour **mettre à jour**, télécharge le dernier installateur et clique sur **Mettre à jour vers X.Y.Z**. Tes
réglages sont conservés. La même fenêtre propose aussi **Réparer** et **Retirer le mod**. Il n'a besoin de
rien d'autre : Windows 10 et 11 intègrent déjà le .NET Framework 4 qu'il utilise.

> [!NOTE]
> L'installateur n'est pas signé (un certificat de signature de code coûte de l'argent chaque année), donc
> Windows peut afficher **« Windows a protégé votre ordinateur »**. Clique sur **Informations
> complémentaires**, puis sur **Exécuter quand même**. Ton navigateur peut aussi demander s'il faut
> conserver le fichier. Les notes de version indiquent la somme SHA256 du fichier, tu peux donc la vérifier
> avec `Get-FileHash .\buckshot-roulette-modmenu-vX.Y.Z-setup.exe`, et son code source se trouve dans
> [`setup/`](../../setup/Setup.cs). Si tu préfères ne pas lancer d'exe, utilise l'option 2.

### <a name="option-2-the-zip-with-installbat"></a>Option 2 : le zip avec install.bat

1. Télécharge **`buckshot-roulette-modmenu-vX.Y.Z.zip`** depuis la
   [dernière release](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest) et
   décompresse-le.
2. Double-clique sur **`install.bat`**. L'installateur trouve automatiquement l'installation de Steam, y
   compris dans d'autres bibliothèques Steam.
3. Lance le jeu. En bas à gauche du menu principal, la version du jeu est maintenant suivie de
   `- VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)` (avec la version du mod que tu as installée). Appuie sur **F1**.

Si le jeu se trouve ailleurs, indique à la main le dossier qui contient `Buckshot Roulette.exe` :

```powershell
.\install.ps1 -GamePath "D:\SteamLibrary\steamapps\common\Buckshot Roulette\Buckshot Roulette_windows"
```

Si l'installateur dit « No write access », fais un clic droit sur `install.bat` et choisis **Exécuter en
tant qu'administrateur** (Steam est souvent installé dans `C:\Program Files (x86)`). L'installateur propose
lui-même un bouton **Exécuter en tant qu'administrateur** pour cela.

Par sécurité, les deux installateurs refusent de travailler si le dossier du jeu, le dossier `mods` ou l'un
des fichiers qu'ils écrivent est un lien (un lien symbolique, une jonction ou un lien physique), et ils
gardent les dossiers ouverts pendant qu'ils travaillent, si bien qu'on ne peut jamais les piéger pour
qu'ils écrivent ailleurs. Les détails sont dans [SECURITY.md](SECURITY.md).

<details>
<summary>Installation manuelle</summary>

1. Dans le dossier du jeu (là où se trouve `Buckshot Roulette.exe`), crée un dossier `mods` et copie-y
   `mods/buckshot_modmenu.gd`.
2. À côté de l'exe, crée un fichier `override.cfg` (UTF-8 sans BOM). Le chemin doit être **absolu** et
   utiliser des barres obliques `/` :

   ```ini
   [autoload]

   BuckshotModMenu="C:/Program Files (x86)/Steam/steamapps/common/Buckshot Roulette/Buckshot Roulette_windows/mods/buckshot_modmenu.gd"
   ```

Si un `override.cfg` existe déjà, ajoute-lui l'entrée `[autoload]`.
</details>

## <a name="usage"></a>Utilisation

- Dans le menu principal du jeu, `- VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)` à côté de la version du jeu
  montre que le mod tourne et quelle version tu as. S'il manque, le jeu n'a pas chargé le mod (voir la page
  [Dépannage](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Troubleshooting-fr)).
  Après avoir déplacé le jeu dans un autre dossier ou sur un autre disque, relance l'installateur : le jeu
  trouve le mod grâce au chemin complet écrit lors de l'installation.
- **F1** ouvre et ferme le menu. La première fois par session de jeu, l'intro se lance : un clic affiche
  tout le texte, le suivant ouvre le menu.
- **Échap** revient en arrière : d'une page à la page principale, et de la page principale hors du menu.
  Retour arrière et les boutons Start et B d'une manette font de même, comme dans le menu du jeu lui-même.
  Tant que le menu est ouvert, maintenir Échap ne peut pas te faire quitter la partie par accident.
- **F2** utilise pendant ton tour l'objet perso *cartouche au fond*, s'il est activé (page des mods, onglet
  OBJETS PERSO). Sinon, F2 reste au jeu.
- Clique sur une option pour l'activer ou la désactiver. **Triches**, **Mods** et **Graphismes** ouvrent
  leur propre page.
- Sur ces pages, les onglets passent d'un groupe de réglages à l'autre. Un clic passe un réglage à la
  valeur suivante et un clic droit à la précédente. **[ RÉINITIALISER ]** remet toute la page à l'original
  et **[ RETOUR ]** ramène à la page principale.
- Pour activer la première triche ou le premier mod au milieu d'une partie propre, tu dois cliquer une
  seconde fois dans les 4 secondes, pour ne pas te priver par accident du classement et des succès.
- Tant que le menu est ouvert, le jeu ne reçoit aucune saisie.
- Les réglages sont enregistrés dans `%APPDATA%\Godot\app_userdata\Buckshot Roulette\buckshot_modmenu.cfg`.
  Les réglages des anciennes versions sont repris : le *mode triche* devient la triche *ordre des
  cartouches*, le *mode duel* le mod *le donneur sait tout*.

### <a name="debug-log"></a>Journal de débogage

Active **Journal de débogage** dans le menu quand tu veux traquer un problème. Le mod écrit alors dans
`mods\buckshot_modmenu.log` dans le dossier du jeu, avec un horodatage sur chaque ligne et une sauvegarde
immédiate, donc rien n'est perdu si le jeu plante ou se fige :

- le début et la fin de chaque session de jeu (un début sans fin signifie que le jeu a planté ou s'est
  figé), ton système (version de Windows, processeur, carte graphique, et la version du pilote si le
  journal est activé au lancement du jeu) et tous les réglages du mod,
- tout ce que fait le mod (options, triches et mods, changements graphiques, protection du classement et
  des succès),
- ce que tout le monde à la table voit de toute façon : chaque nouveau chargement avec ses nombres et
  chaque cartouche tirée ou éjectée. L'ordre caché n'apparaît que tant que *ordre des cartouches* ou *le
  donneur sait tout* est activé, quand la partie ne compte de toute façon plus,
- les FPS, la résolution 3D et la mémoire graphique toutes les 10 secondes, ainsi que les saccades,
- les lignes d'erreur du journal du jeu lui-même lors de ta dernière session de jeu. Les autres lancements
  de l'exe du jeu entre-temps (par exemple des tests du mod ou des outils) sont ignorés, si bien que leurs
  erreurs n'apparaissent jamais comme les tiennes.

Le journal garde jusqu'à 128 Mo : quand `buckshot_modmenu.log` atteint 64 Mo, il devient
`buckshot_modmenu.old.log` (en remplaçant l'ancien) et un nouveau fichier commence. Les identifiants Steam
et ton nom d'utilisateur Windows sont masqués : le nom devient `<user>` partout où c'est un nom de dossier
dans un chemin, y compris hors de `C:\Users` (par exemple dans une bibliothèque Steam comme
`D:\<name>\SteamLibrary`). Si le dossier du jeu n'est pas accessible en écriture, le journal va à côté
des réglages.

## <a name="fairness-and-leaderboard"></a>Fair-play et classement

- Le jeu n'envoie un score qu'en mode **« Double or Nothing »**, à la fin d'une partie.
- L'**aide-mémoire** ne montre que ce dont tu pourrais te souvenir toi-même : les nombres que le jeu
  annonce quand il charge le fusil, moins les cartouches tirées ou éjectées devant toi. C'est pourquoi le
  classement reste ouvert avec lui. Si un **inverseur** inverse la cartouche dans la chambre,
  l'aide-mémoire ne le révèle pas. Il affiche « CHAMBRE : INVERSÉE, INCONNUE » et les nombres d'avant.
- Il colore aussi les cartouches que **tu** as vues avec le téléphone jetable ou la loupe, et les suit
  pendant que des cartouches sont tirées, éjectées ou inversées. C'est la même information que celle que
  le jeu t'a montrée. Les cartouches que regarde le donneur restent grises. Après le chargement suivant,
  tout redevient inconnu.
- Dès qu'**une triche ou un mod** a été actif pendant une partie, même brièvement, ou qu'un bouton de
  triche a été utilisé, cette partie est marquée. Le mod bloque alors l'envoi du score pour exactement
  cette partie et empêche les **succès Steam** du jeu de se débloquer jusqu'à la fin de la partie. Le
  désactiver de nouveau n'enlève pas la marque. Une nouvelle partie commence propre. Le menu et
  l'affichage des cartouches indiquent toujours si la partie en cours compte encore.
- *Le donneur sait tout* rend le jeu plus difficile, pas plus facile, mais il change les règles, donc il
  compte comme un mod comme tous les autres.
- Si l'envoi ou les succès ne peuvent pas être bloqués de façon sûre (par exemple après une mise à jour du
  jeu), les triches et les mods n'ont aucun effet dans cette partie ; le menu indique alors « TRICHES
  INACTIVES (PAS DE PROTECTION) ». Le mod n'envoie donc jamais un score truqué et ne débloque jamais un
  succès dans une partie avec triches ou mods.
- En **multijoueur**, le menu et toutes les fonctions de jeu sont désactivés. Seuls les réglages
  graphiques que tu as choisis restent actifs, car ils ne changent que la façon dont le jeu est dessiné
  sur ton propre écran.

Que l'aide-mémoire soit considéré comme loyal sur un classement, c'est finalement au développeur et à la
communauté d'en décider. Le mod ne montre que des informations que le jeu annonce lui-même.

## <a name="uninstall"></a>Désinstallation

Lance l'installateur et clique sur **Retirer le mod**, ou double-clique sur **`uninstall.bat`** du zip. Les
deux suppriment `override.cfg` (seulement s'il a été écrit par ce mod), restaurent un `override.cfg`
sauvegardé pendant l'installation, et suppriment le fichier du mod, les réglages et le journal de
débogage. À la main : supprime `override.cfg` et `mods\buckshot_modmenu.gd` dans le dossier du jeu.

## <a name="how-it-works"></a>Comment ça marche

Buckshot Roulette tourne sous le moteur Godot 4. Au démarrage, Godot lit un `override.cfg` à côté de
l'exe, et via sa section `[autoload]` le jeu charge aussi le script du mod. Cela signifie :

- **Aucun fichier du jeu n'est modifié :** pas de patch de l'exe, pas de décompression de l'archive du
  jeu, pas de DLL, pas de piratage de la mémoire.
- Pendant l'exécution, le mod lit l'état de la manche en cours, exactement comme le font les scripts du
  jeu lui-même.
- Les triches et les mods passent par les variables du jeu lui-même (vies, dégâts, les nombres d'objets
  que consulte son tirage au sort, les réglages de ses manches), aux moments où le jeu les lit lui-même. Ce
  qu'il change dans les réglages de manche du jeu est rendu quand tu remets une option sur *Original* ou
  que la scène change.
- L'objet de la mallette est ajouté aux listes d'objets du jeu pendant qu'il tourne : une copie de l'inverseur
  qui ressemble à la cartouche de fusil du jeu lui-même. Le jeu le tire comme ses propres objets, et le mod
  fait son travail quand tu le prends. Désactivé, il est retiré des listes.
- Pour garder les succès bloqués, le mod donne au gestionnaire de succès du jeu un remplaçant avec les
  deux mêmes fonctions, qui ne débloque rien, pour cette partie seulement. L'envoi du score est bloqué de
  la même façon.
- Dans le menu principal, il ajoute sa ligne au texte de l'étiquette de version du jeu. Rien d'autre ne
  change là : la version que le jeu compare quand tu rejoins un salon multijoueur est une valeur à part,
  et les scènes multijoueur ne sont pas touchées.
- La page des graphismes utilise les réglages de rendu propres à Godot (échelle de rendu, anticrénelage,
  filtres de textures, taille et filtre de la carte d'ombres, l'exposition et la lueur de la scène,
  anti-bandes, VSync, plafond de fréquence d'images) et affiche ou masque le filtre de réduction des
  couleurs du jeu lui-même. La netteté est un petit shader d'écran du mod posé uniquement sur l'image 3D.
  Pour la limite de rendu bêta, il ajoute son propre viewport caché qui montre la même scène 3D. Il ne
  touche pas au fichier de réglages du jeu, et [ RÉINITIALISER ] rétablit les valeurs d'origine.
- Pour son affichage, il utilise la police pixel fournie avec le jeu installé. La police n'est pas incluse
  ici.
- L'installateur (`setup/Setup.cs`, un petit programme Windows Forms, avec ses textes dans
  `setup/Strings.cs`) contient le fichier du mod et écrit exactement les deux mêmes choses que
  `install.ps1` : le fichier du mod dans `mods\` et `override.cfg`. Il trouve le jeu via la liste des
  bibliothèques propre à Steam et ne change rien d'autre sur ton PC. Pour s'ouvrir dans ta langue, il lit
  seulement le réglage de langue dans le fichier d'options du jeu lui-même. Aucun des deux installateurs
  ne télécharge quoi que ce soit.

## <a name="compatibility"></a>Compatibilité

- Testé avec **Buckshot Roulette V2.2.0 (Steam)** sous Windows.
- Menu et fonctions de jeu : solo uniquement. Les réglages graphiques s'appliquent aussi en multijoueur.
- Les mises à jour du jeu peuvent casser le mod. Si cela arrive, retire-le simplement (installateur ou
  `uninstall.bat`) ou attends une mise à jour.

## <a name="help-and-community"></a>Aide et communauté

- **Questions et aide :** demande dans [Discussions → Q&A](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions/categories/q-a).
- **Astuces et idées :** partage-les dans les [Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions).
- **FAQ et dépannage :** voir le [wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-fr).
- **Bugs et corrections de traduction :** ouvre une [issue](https://github.com/Rheinwolf/buckshot-roulette-modmenu/issues/new/choose).
- **Contribuer :** voir [CONTRIBUTING.md](CONTRIBUTING.md). Merci de respecter le [Code de conduite](CODE_OF_CONDUCT.md).
- **Problèmes de sécurité :** signale-les en privé, voir [SECURITY.md](SECURITY.md).
- **Accessibilité :** voir [ACCESSIBILITY.md](ACCESSIBILITY.md).

## <a name="credits"></a>Crédits

- **Mod :** créé par [Rheinwolf](https://github.com/Rheinwolf).
- **Idée de l'objet perso *cartouche au fond* :**
  [u/StinkySlinky1218](https://www.reddit.com/user/StinkySlinky1218/) sur Reddit, qui a proposé des objets
  perso, par exemple un qui envoie la cartouche actuelle au fond. Merci !
- **Captures d'écran :** les images de `docs/` montrent le contenu du jeu lui-même, rendu par son propre
  moteur avec les réglages du mod.
- **Buckshot Roulette :** un jeu de **Mike Klubnika**, édité par **CRITICAL REFLEX**. Le mod tourne dans
  le jeu et utilise sa police pixel, mais aucun contenu du jeu n'est inclus dans ce dépôt.

## <a name="license"></a>Licence

Le code de ce mod est sous [licence MIT](../../LICENSE). Buckshot Roulette et tout le contenu du jeu, y compris
celui visible sur les captures d'écran, appartiennent à leurs propriétaires respectifs.

## <a name="project-statistics"></a>Statistiques du projet

La taille du mod est indiquée par le tableau du [README anglais](../../README.md#project-statistics), mis
à jour automatiquement à chaque changement.
