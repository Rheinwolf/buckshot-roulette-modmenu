<!-- translation: SECURITY.md 057e8438e2643025 -->
# <a name="security-policy"></a>Politica di sicurezza

<!-- languages -->
[English](../../SECURITY.md) · [Eesti](../et/SECURITY.md) · [Русский](../ru/SECURITY.md) · [Español (Latinoamérica)](../es-419/SECURITY.md) · [Español (España)](../es/SECURITY.md) · [Français](../fr/SECURITY.md) · **Italiano** · [日本語](../ja/SECURITY.md) · [한국어](../ko/SECURITY.md) · [Polski](../pl/SECURITY.md) · [Português](../pt/SECURITY.md) · [Deutsch](../de/SECURITY.md) · [Türkçe](../tr/SECURITY.md) · [Українська](../uk/SECURITY.md) · [简体中文](../zh-Hans/SECURITY.md) · [繁體中文](../zh-Hant/SECURITY.md)
<!-- /languages -->

> [!NOTE]
> Questa pagina è stata tradotta dall'inglese con l'aiuto dell'IA. La versione principale è quella [in inglese](../../SECURITY.md): se differiscono, vale l'inglese. Le correzioni sono benvenute: [come aiutare](../../CONTRIBUTING.md#translations).

## <a name="supported-versions"></a>Versioni supportate

Solo l'ultima versione riceve correzioni.

| Versione | Supportata |
|---|---|
| 1.7.x | sì |
| precedenti | no, aggiorna per favore |

## <a name="known-problems-in-older-versions"></a>Problemi noti nelle versioni precedenti

Ogni versione, fin dalla primissima, resta su GitHub con la sua release, perché la storia sia completa.
Queste versioni hanno problemi di sicurezza noti nei loro programmi di installazione, e le loro note di
rilascio riportano un avviso in cima. Usa sempre l'[ultima release](https://github.com/Rheinwolf/buckshot-roulette-modmenu/releases/latest).

| Problema | Versioni | Risolto in |
|---|---|---|
| Il programma di installazione non controlla i collegamenti: un collegamento simbolico, una giunzione o un collegamento fisico nella cartella del gioco può fargli scrivere o eliminare file altrove (CWE-59) | da 0.9.9 a 1.6.1 | 1.6.2 (in parte), 1.6.6 |
| Il log di debug (disattivato di default) può mostrare il nome utente di Windows in percorsi fuori da `C:\Users` (CWE-532) | da 1.5.0 a 1.6.1 | 1.6.2 |
| I programmi di installazione controllano i collegamenti solo dal percorso: un collegamento scambiato tra il controllo e la scrittura, un collegamento fisico o un collegamento sopra la cartella del gioco funzionano ancora (CWE-59, CWE-61, CWE-367) | da 1.6.2 a 1.6.5 | 1.6.6 |
| Il programma di installazione carica DLL di Windows dalla cartella da cui è stato avviato, quindi una DLL piazzata accanto viene eseguita (CWE-427) | da 1.6.2 a 1.6.5 | 1.6.6 |
| I percorsi dal registro e dai file di Steam vengono usati senza controlli, quindi un valore manomesso potrebbe per esempio far accedere Windows a una condivisione di rete (CWE-22) | da 0.9.9 a 1.6.7 | 1.6.8 |

Li ha segnalati la scansione del codice di GitHub (avvisi da #2 a #10, #13, #14 e #17). La mod in sé,
all'interno del gioco, non è mai stata coinvolta.

## <a name="what-counts-as-a-security-problem"></a>Cosa conta come problema di sicurezza

La mod è un file GDScript che il gioco carica all'avvio. Gira con gli stessi permessi del gioco stesso. I
programmi di installazione scrivono `override.cfg` e il file della mod nella cartella del gioco:
`install.ps1` (dallo zip) e l'exe di installazione (`setup/Setup.cs`), che contiene il file della mod.
Entrambi eseguono lo stesso codice per i file: il blocco C# in `install.ps1`, che la compilazione del
programma di installazione incorpora. Nessuno dei due scarica nulla.

L'exe di installazione non è firmato. Ogni release indica il checksum SHA256 dell'exe e dello zip, così
puoi verificare che il tuo download sia quello compilato da questo repository.

I programmi di installazione girano spesso come amministratore, e le librerie di Steam sono spesso
scrivibili da ogni utente del PC. Per questo nessuno che possa scrivere nella cartella del gioco deve
poter reindirizzare i programmi di installazione verso altri file:

- La cartella del gioco, `mods` e la cartella delle impostazioni vengono aperte una volta e tenute aperte
  mentre il programma di installazione lavora, così non possono essere rinominate o sostituite da un
  collegamento nel frattempo. Ogni file viene aperto relativamente a esse, così nessun percorso viene
  risolto due volte.
- I collegamenti vengono rifiutati: collegamenti simbolici, giunzioni e collegamenti fisici, controllati
  sul file aperto stesso.
- Nulla viene scritto in un file esistente. Il nuovo contenuto va in un nuovo file che poi prende il
  nome, così anche un file scambiato all'ultimo momento viene sostituito, mai scritto attraverso.
- `override.cfg` riceve il percorso reale della cartella del gioco, senza collegamenti.
- Se una cartella sul percorso verso le impostazioni della mod è un collegamento, il programma di
  disinstallazione lascia stare le impostazioni.
- I percorsi provenienti dall'esterno dei programmi di installazione (la cartella di Steam nel registro,
  l'elenco delle librerie di Steam, il nome della cartella del gioco nel manifest di Steam, `--path`)
  vengono usati solo se sono semplici percorsi assoluti: niente parti `..`, niente percorsi di dispositivo
  come `\\?\`, e cartelle di Steam solo su un'unità locale. Così un valore rovinato o manomesso non può
  mandare i programmi di installazione altrove, né far accedere Windows a una condivisione di rete.
- Il programma di installazione carica le DLL di Windows solo da `System32`, mai dalla cartella in cui è
  stato scaricato.

Il log di debug maschera gli ID di Steam e il nome utente di Windows ovunque compaia come nome di cartella
in un percorso.

Queste protezioni sono arrivate nella 1.6.2 e nella 1.6.6, e i controlli dei percorsi nella 1.6.8, ogni
volta dopo che la scansione del codice di GitHub aveva indicato i punti deboli.
Ogni attacco descritto dalla scansione è ricostruito in un test
([`.github/tests/installer_test.ps1`](../../.github/tests/installer_test.ps1)) che gira contro entrambi i
programmi di installazione a ogni push.

Segnala, per esempio:

- un programma di installazione (`install.ps1` o l'exe di installazione) che scrive, elimina o sovrascrive
  file fuori dalla cartella del gioco o dal file di impostazioni della mod,
- la mod o il programma di installazione che eseguono codice o caricano file da posti da cui non
  dovrebbero,
- qualsiasi cosa che possa esporre dati personali, come il tuo nome su Steam o il tuo ID di Steam.

Non sono problemi di sicurezza (per questi usa una issue normale o le Discussions):

- bug, crash o numeri sbagliati nella mod,
- modi per barare nel gioco stesso. La mod funziona solo in giocatore singolo e blocca la classifica e gli
  obiettivi di Steam per una partita in cui era attivo un trucco o una mod.

## <a name="how-to-report"></a>Come segnalare

Per favore **non aprire una issue pubblica** per i problemi di sicurezza.

Segnalalo invece in privato tramite GitHub:
[**Report a vulnerability**](https://github.com/Rheinwolf/buckshot-roulette-modmenu/security/advisories/new)
(scheda Security, poi «Report a vulnerability»).

Indica cosa hai trovato, come riprodurlo e quale versione hai usato. È un progetto amatoriale, quindi non
c'è un tempo di risposta fisso, ma le segnalazioni verranno esaminate il prima possibile. Puoi scrivere in
italiano.
