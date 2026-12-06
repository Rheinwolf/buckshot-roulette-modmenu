<!-- translation: README.md ffa1faeddd32051d -->
# <a name="buckshot-roulette--mod-menu"></a>Buckshot Roulette – menu mod

<!-- languages -->
[English](../../README.md) · [Eesti](../et/README.md) · [Русский](../ru/README.md) · [Español (Latinoamérica)](../es-419/README.md) · [Español (España)](../es/README.md) · [Français](../fr/README.md) · **Italiano** · [日本語](../ja/README.md) · [한국어](../ko/README.md) · [Polski](../pl/README.md) · [Português](../pt/README.md) · [Deutsch](../de/README.md) · [Türkçe](../tr/README.md) · [Українська](../uk/README.md) · [简体中文](../zh-Hans/README.md) · [繁體中文](../zh-Hant/README.md)
<!-- /languages -->

> [!NOTE]
> Questa pagina è stata tradotta dall'inglese con l'aiuto dell'IA. La versione principale è quella [in inglese](../../README.md): se differiscono, vale l'inglese. Le correzioni sono benvenute: [come aiutare](../../CONTRIBUTING.md#translations).

> [!IMPORTANT]
> **Mod amatoriale non ufficiale di [Rheinwolf](https://github.com/Rheinwolf).** **Non** sono lo sviluppatore di Buckshot Roulette, solo un modder per hobby.
> Buckshot Roulette è un gioco di **Mike Klubnika** (editore: **CRITICAL REFLEX**). Questo progetto non è
> affiliato con loro né approvato da loro.
>
> **Questo repository non contiene dati del gioco:** niente file del gioco, niente script estratti, niente
> modelli, texture o suoni. Contiene solo lo script della mod e i suoi programmi di installazione (più
> alcuni screenshot del gioco in `docs/`). Ti serve una tua copia del gioco, acquistata legalmente.

Un piccolo menu mod per Buckshot Roulette (versione Steam). Premi **F1** per aprirlo. Nel menu principale
del gioco, la riga con la versione del gioco in basso a sinistra mostra che la mod è caricata, per esempio
`V2.2.0 (STEAM) - VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)`. La prima volta che apri il menu parte una breve
intro:

![Intro](../../docs/intro.png)

![Menu mod](../../docs/menu.png)

## <a name="what-the-engine-can-do"></a>Cosa sa fare il motore

Il motore del gioco stesso, con le impostazioni grafiche della mod al massimo e un rendering a
**15360×8640 (16K)**. Nemmeno una texture o un modello nuovo: solo ciò che c'è nel gioco installato.

[![Il tavolo del banco, renderizzato a 15360x8640 e ridotto a 3840x2160](../../docs/render-table-4k.jpg)](../../docs/render-table-4k.jpg)

![A sinistra: l'immagine del gioco a 960x540. A destra: la stessa vista, renderizzata a 15360x8640](../../docs/render-compare.jpg)

![Il volto del banco: 192x108 pixel nell'originale, 3072x1728 pixel con la mod](../../docs/render-zoom.jpg)

<details>
<summary>Altri render</summary>

![La vista del giocatore sul tavolo](../../docs/render-player-view.jpg)

![La vista del giocatore: originale e mod affiancati](../../docs/render-compare-player-view.jpg)

![Il banco da vicino](../../docs/render-dealer.jpg)

![Il bagno](../../docs/render-restroom.jpg)

![Il defibrillatore e il radioregistratore](../../docs/render-defibrillator.jpg)

![Il club](../../docs/render-club.jpg)

![Un cliente del club](../../docs/render-smoker.jpg)
</details>

*Come sono state fatte:* ogni immagine è un singolo fotogramma a 15360×8640, renderizzato su una GeForce
RTX 3050 (6 GB) a circa 1 fotogramma al secondo, poi ridotto a 4K o 1080p. Impostazioni: filtro
anisotropico 16x, risoluzione ombre 16384, filtro ombre Ultra, FXAA, anti-banding, filtro retrò
disattivato. La telecamera si trova nelle posizioni di telecamera del gioco stesso. Per queste immagini la
scena è stata eseguita senza gli script del gioco, quindi sul tavolo non c'è nulla e i segni di clic `[ ]`
sono sempre visibili. Il lato «originale» è l'immagine del gioco a 960×540 con il suo filtro retrò,
ingrandita senza smussatura. Nel gioco, questa stessa dimensione corrisponde alla risoluzione 3D 4320p con
il 200 % di supersampling e il limite di rendering 8x su uno schermo 1080p o 1440p (vedi
[Limite di rendering beta](#beta-render-limit)).

## <a name="features"></a>Funzioni

| Opzione | Predefinito | Cosa fa | Classifica e obiettivi |
|---|---|---|---|
| **Promemoria** | **sì** | Mostra quanti colpi veri e a salve sono rimasti. Il gioco stesso annuncia questi numeri quando carica il fucile; basterebbe contarli. Sotto i numeri, un contorno grigio per ogni colpo. Un colpo che hai visto con il **telefono usa e getta** o la **lente d'ingrandimento** prende il suo colore e avanza man mano che si spara. | restano aperti |
| **Indicatore grande** | no | Raddoppia la dimensione dell'indicatore colpi. | nessun effetto |
| **Log di debug** | no | Scrive ciò che fa la mod, gli FPS, gli scatti e gli errori in `mods\buckshot_modmenu.log` nella cartella del gioco, riga per riga, mentre succede. Al massimo 128 MB, conservato tra una sessione e l'altra, così i problemi si possono rintracciare anche dopo. Vedi [Log di debug](#debug-log). | nessun effetto |
| **Trucchi** | no | Apre la pagina dei trucchi con quattro schede: l'ordine dei colpi, invulnerabile, ricarica vite, il banco a 1 vita, scegliere l'oggetto che peschi, i tuoi oggetti per caricamento, invertire il colpo in canna, danno doppio e manette infinite. Vedi [Trucchi](#cheats). | bloccati |
| **Mod** | originale | Apre la pagina delle mod con tre schede: *il banco sa tutto* (una partita hardcore), vite, colpi e oggetti per caricamento, il pool di oggetti e un oggetto proprio che manda il colpo in canna in fondo, con F2 o come vero oggetto dalla valigetta. Vedi [Mod](#mods). | bloccati |
| **Grafica** | originale | Apre la pagina grafica con tre schede: risoluzione 3D fino a 8K, supersampling, un limite di rendering beta fino a 16x, MSAA, FXAA, TAA, filtri texture, qualità delle ombre, bagliore, il filtro retrò, luminosità, nitidezza, anti-banding, VSync, un limite FPS, e la posizione del contatore FPS e dell'indicatore colpi. Vedi [Grafica](#graphics). | nessun effetto |

Mentre giochi, l'**indicatore colpi** (in alto a sinistra, a meno che non lo sposti nella pagina grafica)
mostra sempre se la partita in corso conterebbe ancora per la classifica. I numeri e la fila dei colpi
restano sullo schermo per tutto il round, anche tra due caricamenti («VERI 0 A SALVE 0»), così
l'indicatore non continua a comparire e sparire:

![Indicatore colpi](../../docs/hud.png)

*A sinistra: solo il promemoria. Il telefono usa e getta ha mostrato che il colpo 3 è vero, il resto è
sconosciuto (grigio). Al centro: ordine dei colpi e il banco sa tutto insieme, un duello alla pari
(DUELLO). A destra: solo il banco sa tutto, una partita hardcore (HARDCORE), più altre mod (MOD): l'oggetto
proprio *colpo in fondo*, ancora usabile due volte in questo caricamento.*

## <a name="cheats"></a>Trucchi

La riga **Trucchi** apre una pagina con quattro schede: **CONOSCENZA**, **VITE**, **OGGETTI** e
**FUCILE**. Di base è tutto disattivato. Una stella (\*) accanto al nome di una scheda significa che lì è
attivo qualcosa. **Clicca** su un'impostazione per passare al valore successivo e usa il **clic destro**
per tornare indietro. **[ RIPRISTINA ]** disattiva tutti i trucchi.

Ogni trucco costa la partita in cui è stato usato: **niente classifica, niente obiettivi di Steam**, vedi
[Correttezza e classifica](#fairness-and-leaderboard).

![Pagina dei trucchi, scheda CONOSCENZA](../../docs/cheats.png)

<details>
<summary>Le schede VITE, OGGETTI e FUCILE</summary>

![Pagina dei trucchi, scheda VITE](../../docs/cheats-lives.png)

![Pagina dei trucchi, scheda OGGETTI](../../docs/cheats-items.png)

![Pagina dei trucchi, scheda FUCILE](../../docs/cheats-shotgun.png)
</details>

*Valori di esempio.*

| Scheda | Trucco | Valori | Cosa fa |
|---|---|---|---|
| CONOSCENZA | **Ordine dei colpi** | **No**, Sì | Colora ogni colpo nell'indicatore colpi, così vedi sempre l'ordine esatto. Il colpo in canna è segnato in giallo. Non peschi più la lente d'ingrandimento né il telefono usa e getta, perché non ti servirebbero: escono più spesso gli altri oggetti. Il banco li riceve comunque. (Si chiamava *modalità trucchi* fino alla v1.5.1.) |
| VITE | **Invulnerabile** | **No**, Sì | Gli spari e la medicina scaduta non ti costano vite. |
| VITE | **Ricarica vite** | [ USA ] | Le tue vite tornano al massimo. Solo durante il tuo turno. |
| VITE | **Banco a 1 vita** | [ USA ] | Il banco scende a 1 vita. Solo durante il tuo turno. |
| OGGETTI | **Scegli oggetto** | **Casuale**, uno dei 9 oggetti, *colpo in fondo* | Ogni oggetto che peschi dalla valigetta è questo. Deve essere nel pool di oggetti della partita in corso (vedi [Mod](#mods)); altrimenti la riga dice «NON NEL POOL» e peschi a caso. *Colpo in fondo* funziona solo finché esce dalla valigetta. |
| OGGETTI | **I tuoi oggetti per caricamento** | **Originale**, da 1 a 8 | Quanti oggetti peschi per caricamento. Il banco tiene il suo numero. |
| FUCILE | **Inverti il colpo in canna** | [ USA ] | Un vero diventa a salve, un a salve diventa vero. Solo durante il tuo turno. |
| FUCILE | **Danno doppio** | **No**, Sì | I tuoi spari al banco tolgono il doppio delle vite. |
| FUCILE | **Manette infinite** | **No**, Sì | Il banco ammanettato resta ammanettato fino al caricamento successivo. |

I pulsanti **[ USA ]** agiscono una volta e richiedono il tuo turno: se non è il tuo turno o non c'è nulla
da fare (per esempio, le tue vite sono già al massimo), il pulsante lo dice.

## <a name="mods"></a>Mod

La riga **Mod** apre una pagina con tre schede: **REGOLE**, **POOL DI OGGETTI** e **OGGETTI PROPRI**. Le mod
cambiano le regole di una partita invece di aiutarti: *il banco sa tutto* la rende persino molto più
difficile. Tutto parte dalle regole del gioco stesso, e **[ RIPRISTINA ]** le riporta. Come i trucchi, una mod
costa la partita: **niente classifica, niente obiettivi di Steam**.

![Pagina delle mod, scheda REGOLE](../../docs/mods.png)

<details>
<summary>Le schede POOL DI OGGETTI e OGGETTI PROPRI</summary>

![Pagina delle mod, scheda POOL DI OGGETTI](../../docs/mods-pool.png)

![Pagina delle mod, scheda OGGETTI PROPRI](../../docs/mods-custom.png)
</details>

*Valori di esempio. Con l'ordine dei colpi attivo, la lente d'ingrandimento e il telefono usa e getta
mostrano SOLO IL BANCO.*

| Scheda | Mod | Valori | Cosa fa |
|---|---|---|---|
| REGOLE | **Il banco sa tutto** | **No**, Sì | Il banco conosce ogni colpo, sempre. Da sola è una partita hardcore: l'indicatore colpi dice HARDCORE. Insieme al trucco *ordine dei colpi*, entrambe le parti sanno tutto: un duello alla pari, mostrato come DUELLO. Il banco non pesca più la lente d'ingrandimento né il telefono usa e getta, escono più spesso i suoi altri oggetti. (Si chiamava *modalità duello* fino alla v1.5.1.) |
| REGOLE | **Vite** | **Originale**, da 1 a 6 | Le vite di entrambe le parti all'inizio di un round. Una modifica si vede dal round successivo. |
| REGOLE | **Colpi per caricamento** | **Originale**, da 2 a 8 | Quanti colpi entrano nel fucile per caricamento. Veri e a salve mantengono più o meno il mix del gioco. |
| REGOLE | **Oggetti per caricamento** | **Originale**, da 0 a 8 | Quanti oggetti peschi tu e pesca il banco per caricamento, anche nel primo round. 0 = nessun oggetto. |
| POOL DI OGGETTI | **Sega, lente d'ingrandimento, birra, pacchetto di sigarette, manette, medicina scaduta, telefono usa e getta, adrenalina, invertitore** | **Originale**, Sì, No | Quali oggetti possono uscire dalla valigetta. *Sì* = anche in una modalità di gioco che esclude quell'oggetto (il gioco principale ha solo i primi cinque). *No* = mai. Se il pool diventasse troppo piccolo per il gioco, viene usato il suo e la pagina lo dice. |
| OGGETTI PROPRI | **Colpo in fondo** | **No**, da 1 a 3 | Un oggetto proprio solo per te, usabile fino a tante volte per caricamento: il colpo in canna va in fondo al fucile e sale il successivo. Usalo nel tuo turno con **F2**, oppure con **[ USA ]** nella riga sotto. L'indicatore colpi mostra quanti usi restano. |
| OGGETTI PROPRI | **Nella valigetta** | **No**, da 1 a 3 | *Colpo in fondo* come vero oggetto: un colpo giallo che esce dalla valigetta come gli altri oggetti, solo per te, al massimo tanti alla volta sul tuo tavolo. Raccoglilo nel tuo turno per usarlo. Funziona da solo: la riga sopra può restare spenta. |

**Colpo in fondo** funziona come un oggetto che non è nella valigetta. Quello che tu e il banco sapevate dei
colpi si sposta insieme a loro: un colpo che hai visto con la lente d'ingrandimento resta noto anche in fondo,
e il banco dimentica il colpo in canna che conosceva (con *il banco sa tutto* conosce subito il nuovo). Con un
solo colpo rimasto non c'è niente da mandare in fondo, e subito dopo l'invertitore, finché non conosci il
colpo in canna, l'oggetto aspetta che tu lo conosca. La mod occupa F2 solo finché l'oggetto è attivo.

**Nella valigetta** (dalla v1.8.0) lo stesso oggetto diventa vero: un colpo giallo da fucile che peschi
insieme ai tuoi altri oggetti. Il banco non lo riceve mai e non te lo prende mai. Passaci sopra con il mouse
per leggere cosa fa, e raccoglilo nel tuo turno: il colpo in canna va in fondo, con il suono del gioco di un
colpo che viene caricato. Finché non può fare nulla (resta un solo colpo, oppure subito dopo l'invertitore
finché non conosci il colpo in canna), il gioco non te lo lascia raccogliere, come qualsiasi oggetto che in
quel momento non si può usare, e lo tieni per dopo. Anche il trucco *scegli oggetto* può sceglierlo.

![Colpo in fondo dalla tua parte del tavolo](../../docs/briefcase-item.jpg)

*Il colpo giallo dalla tua parte del tavolo, accanto a un invertitore, una birra e una lente d'ingrandimento.
Il filtro retrò del gioco ne attenua il giallo.*

**La lente d'ingrandimento e il telefono usa e getta** mostrano soltanto colpi, quindi sono inutili per
una parte che conosce ogni colpo. Con *ordine dei colpi* attivo non li peschi più; con *il banco sa tutto*
attivo non li pesca più il banco. Le loro righe nel pool di oggetti dicono allora in giallo chi li riceve
ancora: SOLO IL BANCO, SOLO TU, o NO quando entrambe le parti sanno tutto. Metti una riga su **Sì** per
tenere quell'oggetto per entrambe le parti.

## <a name="graphics"></a>Grafica

La riga **Grafica** apre una sua pagina con tre schede: **QUALITÀ**, **DETTAGLI** e **SCHERMO**. Clicca su
una scheda per passarci. Una stella (\*) accanto al nome di una scheda significa che almeno
un'impostazione di quella scheda è diversa dall'originale. **Clicca** su un'impostazione per passare al
valore successivo e usa il **clic destro** per tornare al precedente. Ogni impostazione parte dall'aspetto
originale del gioco, e **[ RIPRISTINA ]** riporta tutto in qualsiasi momento.

![Pagina grafica, scheda QUALITÀ](../../docs/graphics.png)

<details>
<summary>Le schede DETTAGLI e SCHERMO</summary>

![Pagina grafica, scheda DETTAGLI](../../docs/graphics-details.png)

![Pagina grafica, scheda SCHERMO](../../docs/graphics-screen.png)
</details>

*Valori di esempio.*

**QUALITÀ**

| Impostazione | Valori | Cosa fa |
|---|---|---|
| **Risoluzione 3D** | **Originale**, 720p, 1080p, 1440p, 2160p (4K), 2880p (5K), 3240p (6K), 4320p (8K), Nativa | La risoluzione di rendering della scena 3D. *Originale* è il 960×540 del gioco. *Nativa* è il tuo schermo. Funzionano anche valori superiori al tuo schermo: la scena viene renderizzata più grande e poi ridotta. Appena non è *Originale*, anche testi e menu vengono disegnati nitidi alla risoluzione della finestra. |
| **Supersampling** | **No**, 125 %, 150 %, 200 % | Moltiplica la risoluzione 3D scelta, la renderizza e poi la riduce, per i bordi più puliti. Molto pesante. Funziona anche con *Originale*: 200 % renderizza a 1920×1080 e mantiene l'aspetto pixel. |
| **Limite di rendering** | **2x**, 4x (beta), 8x (beta), 16x (beta) | Di quanto la risoluzione 3D può superare il tuo schermo, per lato. 2x è il limite proprio del motore. 4x, 8x e 16x sono una beta che va oltre, vedi [Limite di rendering: 2x o 4x-16x?](#render-limit-2x-or-4x-16x). **Disattiva prima MSAA e TAA**, altrimenti il gioco può bloccarsi. Ha effetto solo se la risoluzione 3D non è *Originale*. |
| **Upscaling** | **Bilineare**, FSR 1.0 | Come viene ingrandita l'immagine 3D quando è più piccola della finestra (per esempio 720p su uno schermo 1440p). FSR 1.0 è più nitido. Nessun effetto alla risoluzione nativa o superiore. |
| **MSAA** | **No**, 2x, 4x, 8x | Smussa i bordi degli oggetti 3D. Costa molte prestazioni. |
| **FXAA** | **No**, Sì | Smussa i bordi in post-elaborazione. Non costa quasi nulla, l'immagine diventa un po' più morbida. |
| **TAA** | **No**, Sì | Smussa bordi e sfarfallio su più fotogrammi. Può sbavare in movimento. |

**DETTAGLI**

| Impostazione | Valori | Cosa fa |
|---|---|---|
| **Filtro texture** | **Originale**, Bilineare, Trilineare, Anisotropico 2x, 4x, 8x, 16x | *Originale* mantiene il mix del gioco tra texture nitide al pixel e texture smussate. Gli altri valori applicano un unico filtro a tutte le texture 3D. Il filtro anisotropico mantiene nitide le texture viste di sbieco, per esempio il tavolo. Si applica subito, senza riavvio. |
| **Risoluzione ombre** | 32, 64, 128, 256, 512, 1024, 2048, **4096**, 8192, 16384, 32768, 65536, 131072, 262144 px | La dimensione della mappa delle ombre delle luci. Valori più alti danno bordi delle ombre più nitidi, ma richiedono più memoria grafica e costano fotogrammi al secondo. A 2048 i bordi diventano visibilmente seghettati, sotto la maggior parte delle ombre svanisce. La mod controlla la texture più grande che la tua scheda grafica consente (16384 o 32768 sulle schede attuali): oltre, usa quel limite e aggiunge «(MAX)» al valore. Vedi [La risoluzione delle ombre nel dettaglio](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Graphics-it#shadow-resolution-in-detail). |
| **Filtro ombre** | Netto, Molto basso, **Basso**, Medio, Alto, Ultra | Quanto sono morbidi i bordi delle ombre. *Netto* non ha nessuna morbidezza. Alto e Ultra costano molti fotogrammi al secondo. |
| **Bagliore** | **No**, Basso, Alto | Un leggero bagliore intorno alle luci e alle superfici chiare. Non fa parte dell'aspetto originale. |

**SCHERMO**

| Impostazione | Valori | Cosa fa |
|---|---|---|
| **Luminosità** | 50 %, 70 %, 85 %, **100 %**, 115 %, 130 %, 150 %, 175 %, 200 % | Rende la scena 3D più chiara o più scura. Menu, testi e l'indicatore della mod restano come sono. Le dissolvenze del gioco stesso funzionano ancora sopra. |
| **Nitidezza** | **No**, 25 %, 50 %, 75 %, 100 % | Un filtro di nitidezza sull'immagine 3D, per bordi e texture più definiti, anche dopo FXAA o TAA. Menu e testi non vengono resi più nitidi. Non costa quasi nessun fotogramma al secondo. |
| **Filtro retrò** | **Sì**, No | La riduzione dei colori propria del gioco. È attiva di base, come nell'originale. Disattivala per sfumature di colore morbide. |
| **Anti-banding** | **No**, Sì | Smussa i gradini di colore visibili nelle sfumature scure. Funziona meglio con il filtro retrò disattivato, perché il filtro retrò aggiunge di proposito i suoi gradini di colore. |
| **VSync** | **Sì**, No, Adattivo, Veloce | *Sì* si sincronizza con il tuo schermo, senza tearing. *No* permette più FPS, ma l'immagine può strapparsi. *Adattivo* ha tearing solo quando la frequenza dei fotogrammi scende sotto quella dello schermo. *Veloce* (mailbox) non ha tearing e ha meno ritardo di input; non tutti i driver grafici lo supportano. |
| **Limite FPS** | **No**, 30, 60, 90, 120, 144, 165, 240 | Limita la frequenza dei fotogrammi. Meno calore e rumore delle ventole, soprattutto con VSync disattivato. |
| **Mostra FPS** | **No**, In alto a destra, In basso a destra, In basso al centro, In basso a sinistra, In alto a sinistra, In alto al centro | Mostra la frequenza dei fotogrammi e la risoluzione 3D attuale nel punto scelto, per esempio `60 FPS - 1920X1080`. |
| **Indicatore colpi** | **In alto a sinistra**, In alto al centro, In alto a destra, In basso a destra, In basso al centro, In basso a sinistra | Il punto in cui si trova l'indicatore colpi (numeri, fila dei colpi e riga della classifica) durante un round. A destra o al centro, il suo testo si allinea a quel lato. Se il contatore FPS usa lo stesso punto, si mette subito sopra l'indicatore colpi invece di coprirlo. |

**Grassetto** = l'aspetto originale del gioco e il valore predefinito.

- Le impostazioni vengono salvate e riapplicate all'avvio successivo. Le impostazioni delle versioni
  precedenti vengono mantenute; le nuove impostazioni partono dall'originale. Un contatore FPS che era
  «attivo» prima della v1.5.0 resta in alto a destra.
- Cambiano solo il modo in cui il gioco viene disegnato sul tuo schermo. Non influiscono mai sulla
  classifica.
- **Prestazioni:** il gioco è già pesante in alcune stanze. Con una scheda grafica debole o integrata,
  *Nativa* o superiore può dimezzare la frequenza dei fotogrammi. Se scatta, prova 720p o 1080p con FSR 1.0
  e FXAA.
- **Limite del motore:** il gioco gira su Godot 4.1, che renderizza la scena 3D al massimo al doppio della
  risoluzione del tuo schermo per lato (quattro volte i pixel). Se risoluzione e supersampling insieme
  chiedono più di quanto consente il limite di rendering, la mod usa il massimo e il contatore FPS aggiunge
  «(MAX)». Con il limite di rendering 2x, il massimo su uno schermo 1440p è 5120×2880 (5K), su uno schermo
  4K 7680×4320 (8K). Godot 4.1 non ha SMAA; per bordi ancora più morbidi, aggiungi MSAA, FXAA o TAA.
- **Altri formati** (16:10, 21:9, ...): il gioco mostra sempre un'immagine 16:9 e riempie il resto con
  bande nere. I valori di risoluzione si riferiscono all'altezza di questa immagine 16:9, quindi funzionano
  su qualsiasi schermo.
- Le impostazioni della v1.1.0 vengono riprese. I vecchi valori di risoluzione 150 % e 200 % diventano
  *Nativa* con il 150 % o il 200 % di supersampling.
- **Non offerti:** l'occlusione ambientale (SSAO, SSIL), i riflessi in spazio schermo e un bagliore senza
  bloom sono stati provati sulle scene del gioco e non vi cambiano nulla di visibile. Il campo visivo non
  si può modificare, perché il gioco lo fissa da sé a ogni fotogramma.

### <a name="render-limit-2x-or-4x-16x"></a>Limite di rendering: 2x o 4x-16x?

Il limite di rendering decide di quanto l'immagine 3D può superare il tuo schermo, **per lato**. Conta
solo quando risoluzione 3D e supersampling insieme chiedono più del doppio del tuo schermo.

- **2x** (predefinito) è ciò che il motore del gioco sa fare da solo: fino al doppio della larghezza e al
  doppio dell'altezza del tuo schermo, cioè quattro volte i pixel. Sicuro e stabile su ogni PC.
- **4x, 8x e 16x** sono una **beta** della mod: fino a 4, 8 o 16 volte per lato. La mod renderizza la scena
  in un'immagine nascosta molto più grande e la riduce nella finestra. Bordi e dettagli fini diventano
  ancora più puliti, ma è **estremamente pesante** e pensato per schede grafiche potenti. Disattiva prima
  MSAA e TAA.

Esempio su uno **schermo 1080p** (1920×1080):

| Limite di rendering | Immagine 3D più grande | Necessario per |
|---|---|---|
| **2x** | 3840×2160 (4K) | fino a 2160p, o 1080p con il 200 % di supersampling |
| 4x (beta) | 7680×4320 (8K) | 4320p, o 2160p con il 200 % di supersampling |
| 8x (beta) | 15360×8640 (16K) | 4320p con il 200 % di supersampling, il massimo che offre la mod |
| 16x (beta) | qui come 8x | solo su schermi più piccoli di 1080p, per esempio 1366×768 |

Se scegli più di quanto consente il limite di rendering, la mod renderizza quanto consente e il contatore
FPS aggiunge «(MAX)». Il limite di rendering è quindi un tetto di sicurezza: lascialo su 2x, a meno che tu
non voglia davvero andare più in alto.

### <a name="beta-render-limit"></a>Limite di rendering beta

I limiti di rendering **4x**, **8x** e **16x** vanno oltre il 2x del motore. La finestra smette allora di
disegnare da sé il 3D. Un'immagine nascosta 2, 4 o 8 volte più grande dell'immagine del tuo schermo
renderizza di nuovo la scena fino a 2x, e un filtro ne fa la media per riportarla nella finestra. Gli
effetti a schermo del gioco stesso, come il filtro retrò, restano sopra. I clic funzionano come al solito.

- **È una beta ed è estremamente pesante.** Pensata per provare di cosa è capace una scheda grafica
  potente. Una GPU Intel integrata ha raggiunto circa 1 FPS a 10240×5760, una GeForce RTX 3050 (6 GB) circa
  1 FPS a 15360×8640 (vedi [Cosa sa fare il motore](#what-the-engine-can-do)).
- **L'immagine più grande è 15360×8640 (16K):** 4320p con il 200 % di supersampling. Il limite di
  rendering necessario dipende dal tuo schermo: 4x su uno schermo 4K, 8x a 1080p e 1440p, 16x su schermi
  più piccoli come 1366×768. Se il limite di rendering è più basso, la mod renderizza quanto consente e il
  contatore FPS aggiunge «(MAX)». Inoltre, Godot 4.1 limita qualsiasi immagine 3D a 16384 pixel per lato,
  su ogni scheda grafica.
- **Disattiva MSAA e TAA prima di superare 2x.** Funzionano anche nella beta, ma moltiplicano la memoria
  grafica. Misurato su una GPU Intel integrata: circa 26 byte per pixel senza di loro, più circa 102 per
  l'MSAA 8x e 53 per il TAA. A 15360×8640 sono circa 3,5 GB senza MSAA e circa 17 GB con l'MSAA 8x. Altre
  schede sono diverse. Quando la memoria grafica finisce, il gioco si blocca e va chiuso in Gestione
  attività.
- **Protezione dai crash:** se il gioco non si chiude bene mentre la beta è attiva, l'avvio successivo
  torna al limite di rendering 2x e mostra un breve messaggio.

## <a name="languages"></a>Lingue

La mod segue automaticamente l'**impostazione della lingua del gioco stesso**, anche quando la cambi nel
menu delle opzioni del gioco mentre è in esecuzione. Non c'è nulla da configurare.

Parla tutte le 16 lingue supportate dal gioco: inglese, estone, russo, spagnolo (America Latina), spagnolo
(Spagna), francese, italiano, giapponese, coreano, polacco, portoghese, tedesco, turco, ucraino, cinese
semplificato e cinese tradizionale. Dove possibile, le traduzioni usano i termini del gioco stesso (per
esempio le parole per i colpi veri e a salve, il banco e «Double or Nothing»).

Il **programma di installazione** parla le stesse 16 lingue. Si apre nella lingua in cui giochi. Se non
hai ancora avviato il gioco, usa la lingua di Windows, o l'inglese se non è una delle 16. Il pulsante della
lingua in alto a destra la cambia. `install.bat` e `uninstall.bat` sono in inglese.

Le traduzioni sono state scritte per questa mod e non sono ufficiali. Se qualcosa suona male nella tua
lingua, apri pure una issue o una pull request.

**Anche la documentazione è in tutte le 16 lingue:** questo README, [CONTRIBUTING.md](CONTRIBUTING.md),
[SECURITY.md](SECURITY.md), [ACCESSIBILITY.md](ACCESSIBILITY.md), [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)
e la [wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-it). La barra delle lingue in cima a
ogni pagina la cambia. Le traduzioni sono state fatte con l'aiuto dell'IA e seguono il testo inglese, che
resta la versione principale: se un giorno differiscono, vale il testo inglese. Le correzioni sono molto
benvenute, vedi [CONTRIBUTING.md](CONTRIBUTING.md#translations). Issue, discussioni e pull request possono
essere scritte nella tua lingua.

## <a name="installation"></a>Installazione

> [!IMPORTANT]
> Usa sempre l'[ultima release](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest).
> Tutte le versioni precedenti restano su GitHub perché la storia sia completa, ma i loro programmi di
> installazione hanno problemi di sicurezza noti: vedi [Problemi noti nelle versioni precedenti](SECURITY.md#known-problems-in-older-versions).

### <a name="option-1-the-setup-easiest"></a>Opzione 1: il programma di installazione (il più semplice)

1. Scarica **`buckshot-roulette-modmenu-vX.Y.Z-setup.exe`** dall'
   [ultima release](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest) e avvialo.
2. Il programma di installazione trova il gioco da solo, anche in altre librerie di Steam. Se non ci
   riesce, clicca su **Cambia...** e scegli `Buckshot Roulette.exe` nella cartella del gioco (in Steam:
   clic destro sul gioco, poi *Gestisci > Sfoglia file locali*).
3. Clicca su **Installa**, poi su **Avvia il gioco** e premi **F1**. Puoi chiudere subito il programma di
   installazione.

Il programma di installazione si apre nella lingua del tuo gioco; il pulsante con il globo in alto a
destra la cambia.

<p>
  <img src="../../docs/setup.png" width="49%" alt="Il programma di installazione ha trovato il gioco ed è pronto per l'installazione">
  <img src="../../docs/setup-done.png" width="49%" alt="Il programma di installazione ha finito: avvia il gioco e premi F1">
</p>

Per **aggiornare**, scarica il programma di installazione più recente e clicca su **Aggiorna alla X.Y.Z**.
Le tue impostazioni vengono mantenute. La stessa finestra offre anche **Ripara** e **Rimuovi la mod**. Non
gli serve nient'altro: Windows 10 e 11 hanno già integrato il .NET Framework 4 che usa.

> [!NOTE]
> Il programma di installazione non è firmato (un certificato di firma del codice costa soldi ogni anno),
> quindi Windows può mostrare **«PC protetto da Windows»**. Clicca su **Ulteriori informazioni**, poi su
> **Esegui comunque**. Anche il tuo browser può chiedere se conservare il file. Le note di rilascio
> indicano il checksum SHA256 del file, quindi puoi verificarlo con
> `Get-FileHash .\buckshot-roulette-modmenu-vX.Y.Z-setup.exe`, e il suo codice sorgente è in
> [`setup/`](../../setup/Setup.cs). Se preferisci non avviare un exe, usa l'opzione 2.

### <a name="option-2-the-zip-with-installbat"></a>Opzione 2: lo zip con install.bat

1. Scarica **`buckshot-roulette-modmenu-vX.Y.Z.zip`** dall'
   [ultima release](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest) ed estrailo.
2. Fai doppio clic su **`install.bat`**. Il programma di installazione trova automaticamente
   l'installazione di Steam, anche in altre librerie di Steam.
3. Avvia il gioco. In basso a sinistra nel menu principale, la versione del gioco ora è seguita da
   `- VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)` (con la versione della mod che hai installato). Premi **F1**.

Se il gioco si trova altrove, indica a mano la cartella che contiene `Buckshot Roulette.exe`:

```powershell
.\install.ps1 -GamePath "D:\SteamLibrary\steamapps\common\Buckshot Roulette\Buckshot Roulette_windows"
```

Se il programma di installazione dice «No write access», fai clic destro su `install.bat` e scegli
**Esegui come amministratore** (Steam è spesso installato in `C:\Program Files (x86)`). Il programma di
installazione offre esso stesso un pulsante **Esegui come amministratore** per questo.

Per sicurezza, entrambi i programmi di installazione si rifiutano di lavorare se la cartella del gioco, la
cartella `mods` o uno dei file che scrivono è un collegamento (un collegamento simbolico, una giunzione o
un collegamento fisico), e tengono aperte le cartelle mentre lavorano, così non possono mai essere
ingannati a scrivere altrove. I dettagli sono in [SECURITY.md](SECURITY.md).

<details>
<summary>Installazione manuale</summary>

1. Nella cartella del gioco (dove si trova `Buckshot Roulette.exe`), crea una cartella `mods` e copiaci
   `mods/buckshot_modmenu.gd`.
2. Accanto all'exe, crea un file `override.cfg` (UTF-8 senza BOM). Il percorso deve essere **assoluto** e
   usare barre `/`:

   ```ini
   [autoload]

   BuckshotModMenu="C:/Program Files (x86)/Steam/steamapps/common/Buckshot Roulette/Buckshot Roulette_windows/mods/buckshot_modmenu.gd"
   ```

Se esiste già un `override.cfg`, aggiungigli la voce `[autoload]`.
</details>

## <a name="usage"></a>Uso

- Nel menu principale del gioco, `- VX.Y.Z MOD MENU LOADED (BY RHEINWOLF)` accanto alla versione del
  gioco mostra che la mod è in esecuzione e quale versione hai. Se manca, il gioco non ha caricato la mod
  (vedi la pagina [Risoluzione dei problemi](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Troubleshooting-it)).
  Dopo aver spostato il gioco in un'altra cartella o su un altro disco, avvia di nuovo l'installer: il gioco
  trova la mod tramite il percorso completo scritto durante l'installazione.
- **F1** apre e chiude il menu. La prima volta per sessione di gioco parte l'intro: un clic mostra tutto il
  testo, il successivo apre il menu.
- **Esc** torna indietro: da una pagina alla pagina principale, e dalla pagina principale esce dal menu.
  Backspace e i tasti Start e B di un controller fanno lo stesso, come nel menu del gioco stesso. Finché il
  menu è aperto, tenere premuto Esc non può farti uscire dalla partita per sbaglio.
- **F2** usa nel tuo turno l'oggetto proprio *colpo in fondo*, se è attivo (pagina delle mod, scheda OGGETTI
  PROPRI). Altrimenti F2 resta al gioco.
- Clicca su un'opzione per attivarla o disattivarla. **Trucchi**, **Mod** e **Grafica** aprono una loro
  pagina.
- In quelle pagine, le schede passano da un gruppo di impostazioni all'altro. Un clic porta
  un'impostazione al valore successivo e un clic destro al precedente. **[ RIPRISTINA ]** riporta tutta la
  pagina all'originale e **[ INDIETRO ]** torna alla pagina principale.
- Per attivare il primo trucco o la prima mod a metà di una partita pulita, devi cliccare una seconda
  volta entro 4 secondi, così non perdi per sbaglio la classifica e gli obiettivi.
- Finché il menu è aperto, il gioco non riceve input.
- Le impostazioni vengono salvate in `%APPDATA%\Godot\app_userdata\Buckshot Roulette\buckshot_modmenu.cfg`.
  Le impostazioni delle versioni precedenti vengono riprese: la *modalità trucchi* diventa il trucco
  *ordine dei colpi*, la *modalità duello* la mod *il banco sa tutto*.

### <a name="debug-log"></a>Log di debug

Attiva **Log di debug** nel menu quando vuoi rintracciare un problema. La mod scrive allora in
`mods\buckshot_modmenu.log` nella cartella del gioco, con un orario su ogni riga e un salvataggio
immediato, così nulla va perso se il gioco va in crash o si blocca:

- l'inizio e la fine di ogni sessione di gioco (un inizio senza fine significa che il gioco è andato in
  crash o si è bloccato), il tuo sistema (versione di Windows, processore, scheda grafica, e la versione
  del driver se il log è attivo all'avvio del gioco) e tutte le impostazioni della mod,
- tutto ciò che fa la mod (opzioni, trucchi e mod, modifiche grafiche, protezione della classifica e degli
  obiettivi),
- ciò che tutti al tavolo vedono comunque: ogni nuovo caricamento con i suoi numeri e ogni colpo sparato o
  espulso. L'ordine nascosto compare solo finché *ordine dei colpi* o *il banco sa tutto* sono attivi,
  quando la partita comunque non conta più,
- FPS, risoluzione 3D e memoria grafica ogni 10 secondi, oltre agli scatti,
- le righe di errore del log del gioco stesso dalla tua ultima sessione di gioco. Altri avvii dell'exe del
  gioco nel frattempo (per esempio test della mod o strumenti) vengono saltati, così i loro errori non
  compaiono mai come se fossero tuoi.

Il log tiene fino a 128 MB: quando `buckshot_modmenu.log` raggiunge 64 MB, diventa
`buckshot_modmenu.old.log` (sostituendo quello vecchio) e inizia un nuovo file. Gli ID di Steam e il tuo
nome utente di Windows vengono mascherati: il nome diventa `<user>` ovunque sia un nome di cartella in un
percorso, anche fuori da `C:\Users` (per esempio in una libreria di Steam come `D:\<name>\SteamLibrary`).
Se la cartella del gioco non è scrivibile, il log va accanto alle impostazioni.

## <a name="fairness-and-leaderboard"></a>Correttezza e classifica

- Il gioco invia un punteggio solo nella modalità **«Double or Nothing»**, alla fine di una partita.
- Il **promemoria** mostra solo ciò che potresti ricordare da solo: i numeri che il gioco annuncia quando
  carica il fucile, meno i colpi sparati o espulsi davanti a te. Per questo la classifica resta aperta con
  esso. Se un **invertitore** inverte il colpo in canna, il promemoria non lo rivela. Mostra «IN CANNA:
  INVERTITO, SCONOSCIUTO» e i numeri di prima.
- Colora anche i colpi che **tu** hai visto con il telefono usa e getta o la lente d'ingrandimento, e li
  segue mentre i colpi vengono sparati, espulsi o invertiti. È la stessa informazione che il gioco ti ha
  mostrato. I colpi che guarda il banco restano grigi. Dopo il caricamento successivo, tutto torna
  sconosciuto.
- Appena **un trucco o una mod** è stato attivo durante una partita, anche solo per poco, o è stato usato
  un pulsante dei trucchi, quella partita viene segnata. La mod blocca allora l'invio del punteggio per
  esattamente quella partita e impedisce che gli **obiettivi di Steam** del gioco si sblocchino fino alla
  fine della partita. Disattivarlo di nuovo non toglie il segno. Una nuova partita parte pulita. Il menu e
  l'indicatore colpi mostrano sempre se la partita in corso conta ancora.
- *Il banco sa tutto* rende il gioco più difficile, non più facile, ma cambia le regole, quindi conta come
  una mod come tutte le altre.
- Se l'invio o gli obiettivi non possono essere bloccati in modo sicuro (per esempio dopo un aggiornamento
  del gioco), trucchi e mod non hanno effetto in quella partita; il menu dice allora «TRUCCHI INATTIVI
  (MANCA LA PROTEZIONE)». Così la mod non invia mai un punteggio truccato e non sblocca mai un obiettivo in
  una partita con trucchi o mod.
- In **multigiocatore**, il menu e tutte le funzioni di gioco sono disattivati. Restano attive solo le
  impostazioni grafiche che hai scelto, perché cambiano solo il modo in cui il gioco viene disegnato sul
  tuo schermo.

Se il promemoria sia considerato corretto in una classifica, alla fine spetta allo sviluppatore e alla
comunità deciderlo. La mod mostra solo informazioni che il gioco stesso annuncia.

## <a name="uninstall"></a>Disinstallazione

Avvia il programma di installazione e clicca su **Rimuovi la mod**, oppure fai doppio clic su
**`uninstall.bat`** dello zip. Entrambi eliminano `override.cfg` (solo se è stato scritto da questa mod),
ripristinano un `override.cfg` salvato durante l'installazione, ed eliminano il file della mod, le
impostazioni e il log di debug. A mano: elimina `override.cfg` e `mods\buckshot_modmenu.gd` nella cartella
del gioco.

## <a name="how-it-works"></a>Come funziona

Buckshot Roulette gira sul motore Godot 4. All'avvio, Godot legge un `override.cfg` accanto all'exe, e
tramite la sua sezione `[autoload]` il gioco carica anche lo script della mod. Questo significa:

- **Nessun file del gioco viene modificato:** niente patch dell'exe, niente estrazione dell'archivio del
  gioco, niente DLL, niente hacking della memoria.
- Durante l'esecuzione, la mod legge lo stato del round in corso, esattamente come fanno gli script del
  gioco stesso.
- Trucchi e mod passano per le variabili del gioco stesso (vite, danno, i numeri di oggetti che consulta il
  suo sorteggio, le impostazioni dei suoi round), nei momenti in cui il gioco stesso le legge. Ciò che
  cambia nelle impostazioni di round del gioco viene restituito quando rimetti un'opzione su *Originale* o
  quando cambia la scena.
- L'oggetto della valigetta viene aggiunto agli elenchi di oggetti del gioco mentre il gioco è in esecuzione:
  una copia dell'invertitore che ha l'aspetto del colpo da fucile del gioco stesso. Il gioco lo pesca come i
  propri oggetti, e la mod fa il suo lavoro quando lo raccogli. Spento, viene tolto di nuovo dagli elenchi.
- Per tenere bloccati gli obiettivi, la mod dà al gestore degli obiettivi del gioco un sostituto con le
  stesse due funzioni, che non sblocca nulla, solo per quella partita. L'invio del punteggio è bloccato
  allo stesso modo.
- Nel menu principale aggiunge la sua riga al testo dell'etichetta della versione del gioco. Lì non cambia
  nient'altro: la versione che il gioco confronta quando entri in una lobby multigiocatore è un valore a
  parte, e le scene multigiocatore non vengono toccate.
- La pagina grafica usa le impostazioni di rendering proprie di Godot (scala di rendering, antialiasing,
  filtri texture, dimensione e filtro della mappa delle ombre, l'esposizione e il bagliore della scena,
  anti-banding, VSync, limite di fotogrammi) e mostra o nasconde il filtro di riduzione dei colori del
  gioco stesso. La nitidezza è un piccolo shader a schermo della mod posato solo sull'immagine 3D. Per il
  limite di rendering beta aggiunge un suo viewport nascosto che mostra la stessa scena 3D. Non tocca il
  file delle impostazioni del gioco, e [ RIPRISTINA ] riporta i valori originali.
- Per il suo indicatore usa il font pixel fornito con il gioco installato. Il font non è incluso qui.
- Il programma di installazione (`setup/Setup.cs`, un piccolo programma Windows Forms, con i suoi testi in
  `setup/Strings.cs`) contiene il file della mod e scrive esattamente le stesse due cose di `install.ps1`:
  il file della mod in `mods\` e `override.cfg`. Trova il gioco tramite l'elenco delle librerie proprio di
  Steam e non cambia nient'altro sul tuo PC. Per aprirsi nella tua lingua, legge solo l'impostazione della
  lingua nel file delle opzioni del gioco stesso. Nessuno dei due programmi di installazione scarica nulla.

## <a name="compatibility"></a>Compatibilità

- Testata con **Buckshot Roulette V2.2.0 (Steam)** su Windows.
- Menu e funzioni di gioco: solo giocatore singolo. Le impostazioni grafiche valgono anche in
  multigiocatore.
- Gli aggiornamenti del gioco possono rompere la mod. Se succede, rimuovila semplicemente (programma di
  installazione o `uninstall.bat`) o aspetta un aggiornamento.

## <a name="help-and-community"></a>Aiuto e comunità

- **Domande e aiuto:** chiedi in [Discussions → Q&A](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions/categories/q-a).
- **Consigli e idee:** condividili nelle [Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions).
- **FAQ e risoluzione dei problemi:** vedi la [wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-it).
- **Bug e correzioni di traduzione:** apri una [issue](https://github.com/Rheinwolf/buckshot-roulette-modmenu/issues/new/choose).
- **Contribuire:** vedi [CONTRIBUTING.md](CONTRIBUTING.md). Rispetta il [Codice di condotta](CODE_OF_CONDUCT.md).
- **Problemi di sicurezza:** segnalali in privato, vedi [SECURITY.md](SECURITY.md).
- **Accessibilità:** vedi [ACCESSIBILITY.md](ACCESSIBILITY.md).

## <a name="credits"></a>Riconoscimenti

- **Mod:** creata da [Rheinwolf](https://github.com/Rheinwolf).
- **Idea per l'oggetto proprio *colpo in fondo*:**
  [u/StinkySlinky1218](https://www.reddit.com/user/StinkySlinky1218/) su Reddit, che ha proposto oggetti
  propri, per esempio uno che manda il colpo attuale in fondo. Grazie!
- **Screenshot:** le immagini in `docs/` mostrano il contenuto del gioco stesso, renderizzato dal suo
  motore con le impostazioni della mod.
- **Buckshot Roulette:** un gioco di **Mike Klubnika**, pubblicato da **CRITICAL REFLEX**. La mod gira nel
  gioco e usa il suo font pixel, ma nessun contenuto del gioco è incluso in questo repository.

## <a name="license"></a>Licenza

Il codice di questa mod è sotto [licenza MIT](../../LICENSE). Buckshot Roulette e tutti i contenuti del gioco,
compresi quelli visibili negli screenshot, appartengono ai rispettivi proprietari.

## <a name="project-statistics"></a>Statistiche del progetto

La dimensione della mod è indicata dalla tabella nel [README inglese](../../README.md#project-statistics),
aggiornata automaticamente a ogni modifica.
