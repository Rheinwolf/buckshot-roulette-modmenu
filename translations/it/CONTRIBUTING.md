<!-- translation: CONTRIBUTING.md e9b9f39391a80402 -->
# <a name="contributing"></a>Contribuire

<!-- languages -->
[English](../../CONTRIBUTING.md) · [Eesti](../et/CONTRIBUTING.md) · [Русский](../ru/CONTRIBUTING.md) · [Español (Latinoamérica)](../es-419/CONTRIBUTING.md) · [Español (España)](../es/CONTRIBUTING.md) · [Français](../fr/CONTRIBUTING.md) · **Italiano** · [日本語](../ja/CONTRIBUTING.md) · [한국어](../ko/CONTRIBUTING.md) · [Polski](../pl/CONTRIBUTING.md) · [Português](../pt/CONTRIBUTING.md) · [Deutsch](../de/CONTRIBUTING.md) · [Türkçe](../tr/CONTRIBUTING.md) · [Українська](../uk/CONTRIBUTING.md) · [简体中文](../zh-Hans/CONTRIBUTING.md) · [繁體中文](../zh-Hant/CONTRIBUTING.md)
<!-- /languages -->

> [!NOTE]
> Questa pagina è stata tradotta dall'inglese con l'aiuto dell'IA. La versione principale è quella [in inglese](../../CONTRIBUTING.md): se differiscono, vale l'inglese. Le correzioni sono benvenute: [come aiutare](../../CONTRIBUTING.md#translations).

Grazie per voler aiutare questa mod! È un piccolo progetto amatoriale, quindi ogni segnalazione di bug,
correzione di traduzione e idea è benvenuta.

Rispetta il [Codice di condotta](CODE_OF_CONDUCT.md) nelle issue, nelle discussioni e nelle pull request.

## <a name="questions-and-help"></a>Domande e aiuto

Domande, aiuto e consigli vanno nelle [Discussions](https://github.com/Rheinwolf/buckshot-roulette-modmenu/discussions),
non nelle issue. La [wiki](https://github.com/Rheinwolf/buckshot-roulette-modmenu/wiki/Home-it) ha delle FAQ e
una pagina per la risoluzione dei problemi.

## <a name="reporting-bugs"></a>Segnalare bug

Apri una issue con il modulo **Bug report** e indica:

- la versione della mod (mostrata in alto a destra nel menu) e la versione del gioco,
- la lingua in cui è impostato il gioco,
- cosa hai fatto, cosa è successo e cosa ti aspettavi,
- le righe `[ModMenu]` del log del gioco, se puoi.

Il log si trova in `%APPDATA%\Godot\app_userdata\Buckshot Roulette\logs\godot.log`. Viene scritto per
intero solo quando il gioco si chiude, quindi chiudi prima il gioco.

> [!WARNING]
> Il log del gioco può contenere il tuo **nome e ID di Steam**. Incolla solo le righe `[ModMenu]` e le
> righe di errore, e togli tutto ciò che è personale prima di pubblicare.

I problemi di sicurezza (per esempio nel programma di installazione) **non** vanno segnalati in una issue
pubblica. Vedi [SECURITY.md](SECURITY.md).

## <a name="translations"></a>Traduzioni

La mod segue l'impostazione della lingua del gioco e parla tutte le 16 lingue del gioco. Le traduzioni non
sono state controllate da madrelingua, quindi le correzioni sono molto benvenute.

- Piccola correzione: apri una issue con il modulo **Translation fix**.
- Modifiche più grandi: apri una pull request.

Tutti i testi si trovano nella tabella `STRINGS` alla fine di
[`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd). Ogni lingua usa il codice di lingua del gioco
stesso (`EN`, `EE`, `RU`, `ES LATAM`, `ES`, `FR`, `IT`, `JA`, `KO`, `PL`, `PT`, `DE`, `TR`, `UA`, `ZHS`,
`ZHT`). Quando modifichi una traduzione:

- Mantieni ogni chiave. L'inglese (`EN`) è il riferimento.
- Lascia i segnaposto esattamente come sono (`%d` per i numeri, `%s` per il testo).
- Mantieni gli a capo `\n` dove li ha il testo inglese, così il menu conserva la sua impaginazione.
- Usa le parole del gioco stesso dove esistono (colpi veri e a salve, il banco, «Double or Nothing»,
  l'invertitore). Imposta il gioco nella tua lingua e guarda come chiama queste cose.
- Mantieni lo stile in maiuscolo per le scritte che lo hanno, come fa il gioco.

Il programma di installazione ha una sua tabella più corta: [`setup/Strings.cs`](../../setup/Strings.cs), con
gli stessi codici di lingua. Valgono le stesse regole, con `{0}` e `{1}` come segnaposto. I nomi dei menu
di Steam (*Gestisci*, *Sfoglia file locali*) devono corrispondere a ciò che Steam mostra in quella lingua.
Dopo una modifica, compila il programma di installazione (vedi sotto) e guarda la finestra nella tua
lingua: avvialo con `--lang <code>`, per esempio `--lang PL`.

### <a name="the-documentation"></a>La documentazione

Il README, questo file, [SECURITY.md](SECURITY.md), [ACCESSIBILITY.md](ACCESSIBILITY.md),
[CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) e la wiki sono tradotti nelle stesse 15 lingue. Le traduzioni
sono state fatte con l'aiuto dell'IA, e l'inglese resta la versione principale. Le traduzioni del
repository si trovano in [`translations/`](../../translations), una cartella per lingua (`et`, `ru`, `es-419`,
`es`, `fr`, `it`, `ja`, `ko`, `pl`, `pt`, `de`, `tr`, `uk`, `zh-Hans`, `zh-Hant`), con gli stessi nomi di
file dell'inglese. Le pagine della wiki di una lingua finiscono con il suo codice, per esempio `FAQ-it`.

- Correggi una traduzione con una pull request che modifica solo quel file o, per la wiki, con il modulo
  **Translation fix**.
- Lascia la prima riga (`<!-- translation: ... -->`), la barra delle lingue e i link come sono.
- La prima riga contiene un checksum del testo inglese da cui è stata fatta la traduzione. Quando il testo
  inglese cambia, il controllo qui sotto fallisce finché anche le traduzioni non vengono aggiornate, così
  non possono restare indietro. Se modifichi un documento inglese, scrivilo nella tua pull request; non
  devi tradurlo tu.
- Issue, discussioni e pull request possono essere scritte nella tua lingua.

## <a name="code"></a>Codice

- Tutta la mod è un unico file GDScript per il motore Godot 4.1 del gioco:
  [`mods/buckshot_modmenu.gd`](../../mods/buckshot_modmenu.gd).
- Indenta con le tabulazioni, come il resto del file.
- Commenti nel codice, righe del log, messaggi di commit e documentazione sono in **inglese**.
- Solo giocatore singolo. Funzioni che danno un vantaggio in multigiocatore o inviano punteggi falsi non
  verranno accettate. Tutto ciò che mostra più del promemoria o cambia le regole (trucchi e mod) deve
  bloccare la classifica e gli obiettivi di Steam per quella partita.

### <a name="testing"></a>Test

Tutti i controlli automatici partono con un solo comando, nella cartella del repository:

```powershell
powershell -ExecutionPolicy Bypass -File .github\check.ps1
```

Ci vuole circa un minuto e finisce con «All good» oppure nomina i controlli falliti:

- **Repository:** solo file della mod dei tipi consentiti (mai dati del gioco), nessun ID di Steam,
  cartella utente di Windows o indirizzo e-mail privato in nessun file, script in puro ASCII, fine riga
  corrette.
- **Versioni:** `VERSION` nella mod corrisponde al README, al modulo dei bug e a SECURITY.md.
- **Script PowerShell:** [PSScriptAnalyzer](https://github.com/PowerShell/PSScriptAnalyzer) non trova
  avvisi né errori.
- **Script della mod:** si compila in Godot 4.1.1, il motore del gioco, e i suoi testi sono completi in
  tutte le 16 lingue, con gli stessi segnaposto dell'inglese.
- **Programma di installazione:** si compila, e i suoi testi sono completi in tutte le 16 lingue.
- **Programmi di installazione:** [`.github/tests/installer_test.ps1`](../../.github/tests/installer_test.ps1)
  installa, aggiorna e rimuove la mod con `install.ps1`, entrambi i file .bat e il programma di
  installazione su finte cartelle del gioco nella cartella temporanea, e prova gli attacchi tramite
  collegamenti di [SECURITY.md](SECURITY.md) su entrambi i programmi di installazione.
- **README:** la tabella delle statistiche corrisponde a `.github\project-stats.ps1 -Markdown`.
- **Traduzioni:** ogni lingua ha tutti e cinque i documenti tradotti, ciascuno fatto dal testo inglese
  attuale (il checksum nella sua prima riga), e le barre delle lingue li collegano tutti. Grassetto e corsivo devono apparire su GitHub in tutti i documenti, anche accanto a testo coreano, giapponese o cinese.

Il primo avvio scarica Godot 4.1.1 e PSScriptAnalyzer 1.25.0 in queste versioni fisse (i loro checksum
vengono verificati) in `%LOCALAPPDATA%\buckshot-modmenu-check`. Il tuo gioco e le tue impostazioni della
mod non vengono toccati. `-Step build,installers` avvia solo alcuni controlli (i nomi sono nello script).

GitHub esegue gli stessi controlli a ogni push e pull request
([`.github/workflows/check.yml`](../../.github/workflows/check.yml)); il risultato compare accanto al commit.

Poi avvia `install.bat` e prova la modifica nel gioco.

### <a name="the-setup"></a>Il programma di installazione

Il programma di installazione grafico è [`setup/Setup.cs`](../../setup/Setup.cs) con i suoi testi in
[`setup/Strings.cs`](../../setup/Strings.cs), un programma Windows Forms in C# 5 che il compilatore .NET
Framework 4 di ogni Windows 10 e 11 può compilare, quindi non serve nessun SDK né download:

```powershell
powershell -ExecutionPolicy Bypass -File setup\build.ps1
```

Questo scrive `setup\bin\buckshot-roulette-modmenu-vX.Y.Z-setup.exe` (con dentro il file della mod, la
versione presa da `VERSION` nella mod) e mostra il suo checksum SHA256. `setup\bin` non viene committato.

Le operazioni sui file di entrambi i programmi di installazione sono un unico pezzo di codice: il blocco
C# (`$ModFilesCode`) in [`install.ps1`](../../install.ps1), che `install.ps1` carica con `Add-Type` e che
`build.ps1` compila nel programma di installazione. Modifica installazione e rimozione solo lì, resta su
C# 5 e ASCII, e rispetta le sue regole (vedi [SECURITY.md](SECURITY.md)): cartelle tenute aperte, file
aperti relativamente a esse, collegamenti rifiutati, niente scritto in un file esistente. Il programma di
installazione può girare anche senza finestra (`--install` o `--uninstall`, eventualmente con
`--path "<game folder>"`), il che è comodo per provarlo su una copia della cartella del gioco.
`--lang <code>` apre la finestra in una delle 16 lingue invece di quella rilevata (codice del gioco come
`DE` o `ES LATAM`, o un nome di Windows come `pt-BR`).

## <a name="no-game-data"></a>Niente dati del gioco

> [!IMPORTANT]
> Questo repository non deve mai contenere dati del gioco: niente file del gioco, niente script o scene
> estratti, niente modelli, texture, suoni o font. Le pull request che aggiungono qualcosa di questo
> verranno chiuse. Qui trovano posto solo il codice della mod, il programma di installazione e la
> documentazione.

## <a name="pull-requests"></a>Pull request

1. Fai un fork del repository e crea un branch.
2. Fai la tua modifica e provala come descritto sopra (`.github\check.ps1` e nel gioco).
3. Aggiorna tutto ciò che descrive la modifica: [README.md](README.md), gli altri documenti di questo
   repository e gli screenshot in `docs/`. Solo i collaboratori possono modificare la wiki, quindi indica
   nella tua pull request quali pagine della wiki hanno bisogno di modifiche.
4. Apri una pull request e compila la checklist.

GitHub esegue poi i controlli e la sua scansione del codice sulla pull request. Una pull request entra in
`main` come esattamente un commit, così la tabella delle statistiche del suo branch la conta come un
commit, a prescindere da quanti ne abbia. Ogni pull request unita diventa una release con il suo numero di
versione. Anche le modifiche del manutentore seguono la stessa strada, tramite una pull request.

Contribuendo accetti che il tuo contributo sia sotto [licenza MIT](../../LICENSE).
