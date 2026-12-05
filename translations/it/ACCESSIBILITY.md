<!-- translation: ACCESSIBILITY.md 56eb904186100bcd -->
# <a name="accessibility"></a>Accessibilità

<!-- languages -->
[English](../../ACCESSIBILITY.md) · [Eesti](../et/ACCESSIBILITY.md) · [Русский](../ru/ACCESSIBILITY.md) · [Español (Latinoamérica)](../es-419/ACCESSIBILITY.md) · [Español (España)](../es/ACCESSIBILITY.md) · [Français](../fr/ACCESSIBILITY.md) · **Italiano** · [日本語](../ja/ACCESSIBILITY.md) · [한국어](../ko/ACCESSIBILITY.md) · [Polski](../pl/ACCESSIBILITY.md) · [Português](../pt/ACCESSIBILITY.md) · [Deutsch](../de/ACCESSIBILITY.md) · [Türkçe](../tr/ACCESSIBILITY.md) · [Українська](../uk/ACCESSIBILITY.md) · [简体中文](../zh-Hans/ACCESSIBILITY.md) · [繁體中文](../zh-Hant/ACCESSIBILITY.md)
<!-- /languages -->

> [!NOTE]
> Questa pagina è stata tradotta dall'inglese con l'aiuto dell'IA. La versione principale è quella [in inglese](../../ACCESSIBILITY.md): se differiscono, vale l'inglese. Le correzioni sono benvenute: [come aiutare](../../CONTRIBUTING.md#translations).

Questa mod dovrebbe poter essere usata dal maggior numero possibile di giocatori. Questa pagina descrive
cosa supporta oggi, quali sono i suoi limiti noti e come segnalare una barriera.

## <a name="what-the-mod-does"></a>Cosa fa la mod

- **Testo, non solo colore:** il promemoria mostra i numeri come testo («VERI 3», «A SALVE 2»), e lo
  stato della classifica è scritto per esteso («CLASSIFICA: SÌ / NO»), non solo indicato da un colore.
- **Forma, non solo colore:** nella fila dei colpi, un colpo che non hai visto è un contorno grigio vuoto,
  un colpo che conosci è un blocco pieno con fondello in ottone. Così i colpi noti e quelli sconosciuti si
  distinguono anche per la forma.
- **Modalità daltonici:** se l'opzione per daltonici del gioco è attiva, i colpi usano i colori per
  daltonici del gioco (bianco = vero, grigio scuro = a salve).
- **Indicatore tranquillo:** i numeri e la fila dei colpi restano sullo schermo per tutta la partita, anche
  tra due caricamenti («VERI 0 A SALVE 0»), invece di comparire e sparire.
- **Indicatore grande:** l'opzione «Indicatore grande» raddoppia la dimensione dell'indicatore colpi.
- **Indicatori spostabili:** nella scheda SCHERMO della pagina grafica, l'indicatore colpi e il contatore
  FPS possono essere messi ciascuno in qualsiasi angolo o al centro in alto o in basso, per esempio dove si
  vedono meglio o dove non coprono nulla. Se condividono lo stesso punto, il contatore FPS si mette sopra
  l'indicatore colpi invece di coprirlo.
- **Pagina grafica:** il filtro retrò del gioco (la sua riduzione dei colori) può essere disattivato per
  sfumature di colore morbide, e qualsiasi risoluzione 3D diversa da *Originale* disegna anche testi e menu
  alla risoluzione della finestra, così il font pixel ha bordi più nitidi. Ogni valore si raggiunge con il
  solo tasto sinistro del mouse, perché i valori si ripetono in cerchio. Il clic destro (valore
  precedente) è solo una scorciatoia.
- **Luminosità e nitidezza:** nella scheda SCHERMO della pagina grafica, la scena 3D può essere schiarita
  (fino al 200 %) o scurita (fino al 50 %), per esempio se le stanze buie del gioco sono difficili da
  vedere o le scene chiare danno fastidio. La nitidezza rende più definiti bordi e texture della scena 3D.
  Né l'una né l'altra cambiano menu e testi.
- **Schede senza scorrimento:** le pagine grafica, trucchi e mod sono divise in schede (per esempio
  QUALITÀ, DETTAGLI, SCHERMO), così ogni impostazione sta sullo schermo senza scorrere. Le schede si
  cambiano con un clic sinistro, e una stella (\*) accanto al nome di una scheda indica che lì è stata
  cambiata un'impostazione, come segno e non solo come colore.
- **Un gioco su misura per te:** se il gioco è troppo difficile, veloce o stressante, i trucchi e le mod
  possono renderlo più leggero: *ordine dei colpi* toglie il dover contare e ricordare, *invulnerabile*,
  *ricarica vite* o più vite (pagina mod) tolgono la pressione. Costano solo l'ingresso in classifica e
  gli obiettivi di Steam di quella partita. Al contrario, *il banco sa tutto* lo rende più difficile.
- **Meno calore e rumore delle ventole:** il limite FPS limita la frequenza dei fotogrammi, il che può
  rendere il PC più silenzioso.
- **Ritorno sicuro dalla beta grafica:** il limite di rendering beta avvisa sulla pagina stessa che MSAA e
  TAA andrebbero disattivati prima. Se il gioco non si chiude comunque bene mentre la beta è attiva,
  l'avvio successivo torna al 2x del motore, così gioco e menu restano raggiungibili.
- **16 lingue:** la mod segue automaticamente l'impostazione della lingua del gioco.
- **Le impostazioni vengono ricordate** tra una sessione di gioco e l'altra, così configuri tutto una
  volta sola.
- **Niente input accidentali:** finché il menu è aperto, il gioco non riceve input. L'unica azione a tempo
  è il clic di conferma per il primo trucco o la prima mod in una partita pulita (un secondo clic entro 4
  secondi), che evita di attivarli per sbaglio.

## <a name="the-setup"></a>Il programma di installazione

- **Tastiera:** **Tab** passa da un pulsante all'altro, **Invio** avvia l'azione principale (Installa,
  Aggiorna, Avvia il gioco) ed **Esc** chiude la finestra o annulla la domanda di rimozione. Il pulsante
  selezionato ha un contorno visibile.
- **Lettori di schermo:** ogni pulsante si annuncia come pulsante con il suo nome, la scheda della
  cartella si legge «Cartella del gioco: ...» e la scheda di stato dice il suo titolo e il suo testo. È
  stato verificato tramite l'interfaccia di accessibilità di Windows (MSAA) che usano NVDA e l'Assistente
  vocale, ma non ancora in una vera sessione con un lettore di schermo, quindi i riscontri sono benvenuti.
- **Non solo colore:** ogni stato ha, accanto al suo segno colorato, un titolo a parole («Gioco trovato.
  Pronto per l'installazione.», «Nessun accesso in scrittura alla cartella del gioco.»).
- **Ridimensionamento:** la finestra segue il ridimensionamento dello schermo di Windows e si disegna alla
  risoluzione propria dello schermo, così il testo resta nitido.
- **16 lingue:** il programma di installazione si apre nella lingua del gioco (o in quella di Windows, se
  il gioco non è ancora stato avviato). Il pulsante della lingua in alto a destra la cambia con il mouse o
  con la tastiera (arrivarci con Tab, poi Invio e le frecce). I testi lunghi vanno a capo e la finestra si
  allarga per contenerli, così in nessuna lingua viene tagliato nulla.
- Se il programma di installazione non funziona per te, `install.bat` dello zip fa la stessa cosa in una
  finestra della console.

## <a name="supported-environment"></a>Ambiente supportato

- Buckshot Roulette V2.2.0, versione Steam, su Windows.
- Mouse e tastiera.

## <a name="known-limitations"></a>Limiti noti

- **Per il menu serve un mouse.** F1 apre e chiude il menu, ma le opzioni si cambiano solo con un clic del
  mouse. Non c'è ancora navigazione con tastiera o controller all'interno del menu.
- **F1 non si può cambiare** con un altro tasto.
- **Font pixel piccolo.** La mod usa il font pixel del gioco, pensato per la sua risoluzione di 960×540. Il
  menu stesso non si può ingrandire, solo l'indicatore colpi (con «Indicatore grande»). Una risoluzione 3D
  più alta nella pagina grafica rende il font più nitido, ma non più grande.
- **Colori nella fila dei colpi.** I colpi noti (tutti con *ordine dei colpi*, altrimenti quelli che hai
  visto con il telefono usa e getta o la lente d'ingrandimento) appaiono come blocchi rossi (vero) e blu (a
  salve), con un segno giallo sotto il colpo in canna. La fila non ha ancora un'alternativa testuale; i
  numeri sopra di essa lo sono.
- **Nessun supporto per i lettori di schermo.** Il gioco stesso non espone la sua interfaccia ai lettori
  di schermo, e nemmeno la mod può farlo.

## <a name="report-a-barrier"></a>Segnalare una barriera

Se qualcosa nella mod è difficile o impossibile da usare per te, apri una issue con il modulo
[**Accessibility barrier**](https://github.com/Rheinwolf/buckshot-roulette-modmenu/issues/new?template=accessibility.yml)
o avvia una discussione nelle
[Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions). Descrivi cosa
cercavi di fare, cosa te lo ha impedito e, se vuoi, cosa ti aiuterebbe. Puoi scrivere in italiano.
