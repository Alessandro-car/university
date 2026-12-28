// Import everything from the template file

#import "@preview/fletcher:0.5.8": diagram, node, edge
#import "../../typst_templates/classic_template.typ": *

#set heading(numbering: "1.1")

// Disattiva esplicitamente la numerazione per il livello 4 in poi
#show heading.where(level: 4): set heading(numbering: none)
#show heading.where(level: 5): set heading(numbering: none)
#show heading.where(level: 6): set heading(numbering: none)
// Apply the classic configuration
#show: doc => conf(
  title: "Metodi per il ritrovamento delle informazioni",
  index: true,
  doc,
)

= Introduzione
== Gestire la conoscenza
Gestire la conoscenza significa raccogliere la conoscenza, organizzarla, distribuirla e renderla accessibile a chi ne ha bisogno (nel momento e nel posto in cui serve) al fine di:
- risparmiare tempo,
- migliorare la qualità dei servizi,
- ridurre i tempi di accesso all'informazione ed alla fruizione dei servizi.
La conoscenza è un capitale:
- intangibile,
- volatile,
- difficile da concretizzare e conservare.
Circa il 90% dei dati presenti nei database del mondo è in forma non strutturata. Gli obiettivi sono quelli di costruire sistemi in grado di processare documenti in linguaggio naturale e ritrovare conoscenza da basi di dati in forma testuale.
== Acquisizione della conoscenza
Il processo di acquisizione della conoscenza dal testo in linguaggio naturale è chiamato *text mining*. La classificazione delle tecniche di estrazione ed esplorazione dei dati si basa sull'incrocio di due dimensioni fondamentali: l'obiettivo dell'utente e la natura dei dati analizzati.
- L'approccio dell'utente:
	- *Search (Goal-oriented)*: l'utente ha un obiettivo e sa cosa sta cercando. Formula una query per recuperare informazioni o documenti specifici.
	- *Discover (Opportunistic)*: l'utente ha un approccio esplorativo. Non cerca un dato esatto noto a priori, ma vuole "scoprire" pattern nascosti, tendenze, anomalie o estrarre nuova conoscenza dai dati.
- Il formato dei dati:
	- *Structured Data*: Dati strutturati, tipicamente organizzati in schemi rigidi.
	- *Unstructured Data*: Dati non strutturati, composti prevalentemente da testo libero in linguaggio naturale, privi di uno schema predefinito.
Incrociando queste dimensioni si ottengono quattro diverse aree di studio e applicazione:
- *Data Retrieval (Dati Strutturati + Search)*: consiste nel recuperare record esatti da un database strutturato. Si basa su logica deterministica: un record corrisponde o non corrisponde alla query,
- *Information Retrieval (Dati non Strutturati + Search)*. È la ricerca di informazioni all'interno di collezioni di documenti testuali. Poiché il testo non è strutturato, il sistema restituisce un ranking di documenti in base al loro grado di "rilevanza" rispetto alla query.
- *Data Mining (Dati strutturati + Discover)*. È l'applicazione di algoritmi statistici e di machine learning su grandi database strutturati per scoprire pattern ricorrenti, regole di associazione o per addestrare modelli predittivi.
- *Text Mining (Dati non strutturati + Discover)*. È il processo di derivazione di informazioni di alta qualità, pattern e nuova conoscenza partendo da enormi quantità di testo libero.
Tutto ciò è mostrato nella seguente figura.
#figure(
image("images/conoscenza.png", width: 70%),
caption: [Processo di acquisizione della conoscenza]
)
=== Data Retrieval
Come detto in precedenza, il processo di data retrieval è il ritrovamento di un record in un database strutturato.
#figure(
image("images/data_retrieval.png", width: 70%),
caption: [Data Retrieval]
)
=== Information Retrieval
Il processo di information retrieval è la ricerca di un'informazione rilevante in una sorgente di dati non strutturati (tipicamente in formato testo).
#figure(
image("images/information_retrieval.png", width: 70%),
caption: [Information Retrieval]
)

=== Data mining
Il processo di data mining permette di scoprire nuova conoscenza attraverso l'analisi di dati.
#figure(
image("images/data_mining.png", width: 70%),
caption: [Data Mining]
)

=== Il processo KDD
Il processo KDD, acronimo per _Knowledge Discovery from Databases_, è un processo non banale di identificazione valida, nuova e potenzialmente, e utilmente di comprensibili pattern nei dati.
=== Text Mining
Il processo di text mining è la scoperta di nuova conoscenza attraverso l'analisi del testo.
#figure(
image("images/text_mining.png", width: 70%),
caption: [Text Mining]
)
Il processo di text mining si può dividere nei seguenti passi:
+ *Text Preprocessing (Pre-elaborazione del testo)*. Coinvolge l'analisi _sintattica_ e _semantica_ per preparare i dati in un formato leggibile dalle fasi successive.
+ *Features Generation (Generazione delle Feature / Trasformazione del testo)*. Consiste nel trasformare il testo pre-elaborato in una rappresentazione matematica o strutturata. L'approccio principale è il *Bag of words* che ignora l'ordine delle parole e la grammatica, concentrandosi sulla presenza e la molteplicità dei termini.
+ *Features Selection (Selezione delle feature)*. La fase precedente genera uno spazio vettoriale di dimensioni enormi, questa fase seleziona solo le caratteristiche più rilevanti e informative. Si basa su tecniche come:
	- *simple counting*: metodi basati sul conteggio semplice delle frequenze dei termini.
	- *statistics:* valutazioni statistiche per capire quali feature hanno il maggiore potere discriminante.
+ *Text/data mining*. È il cuore del processo, dove si applicano gli algoritmi di machine learning ai dati ormai strutturati e filtrati. Si divide in due paradigmi:
	- *Classification (Supervised learning)*. Apprendimento supervisionato, dove si addestra un modello su testi già etichettati per classificare nuovi documenti.
	- *Clustering (Unsupervised learning)*. Apprendimento non supervisionato, dove l'algoritmo raggruppa autonomamente i documenti in base alle loro similarità intrinseche, senza avere categorie predefinite.
+ *Analyzing result (Interpretazione e valutazione)*. L'ultima fase in cui i pattern estratti vengono analizzati e interpretati per estrarre il vero e proprio "valore" o "conoscenza". Questa fase prevede un *meccanismo di feedback*. L'interpretazione dei risultati può portare a rivalutare e modificare i parametri di qualsiasi delle fasi precedenti per migliorare l'output finale.\
Il text mining è importante anche nell'impresa, in quanto il processo di estrazione di conoscenza, precedentemente sconosciuta, da fonti testuali è utilizzabile per prendere decisioni aziendali. Inoltre, permette di organizzare e di categorizzare scoprendo tendenze e apprendendo concetti. Inoltre, il text mining nell'impresa è anche necessario in quanto scoprire tendenze, idee, opinioni e gusti degli utenti sta diventando sempre più impegnativo. Ci sono tante fonti da analizzare come e-mail, forum, articoli, ecc., e l'obiettivo è quello di analizzare migliaia di testi in pochi secondi raggruppandoli in funzione del loro contenuto.
== Ritrovamento delle informazioni intelligente
=== Ritrovamento delle informazioni
Il ritrovamento delle informazioni, oppure _information Retrieval, IR_, si occupa della rappresentazione, dell'archiviazione, organizzazione e accesso a elementi informativi, come documenti, pagine Web, cataloghi online, record strutturati e oggetti multimediali. L'ambito di ricerca iniziale nell'area del ritrovamento delle informazioni riguardava l'indicizzazione del testo e la ricerca di documenti utili in una collezione. Cercare pagine nel web è un compito non banale in quanto bisogna prima ritrovare documenti relativi ad una data query e poi ritrovare, in modo efficiente, informazioni da un grande set di documenti. \
Il compito del ritrovamento delle informazioni è quello di trovare una classifica di un insieme di documenti che sono relativi ad una data query. Data la query dell'utente l'obiettivo di un sistema di ritrovamento delle informazioni è quello di ritrovare informazioni utili o rilevanti per l'utente. Il sistema IR deve classificare le informazioni in accordo con un grado di rilevanza alla query data dall'utente.
=== Come le persone cercano informazioni
L'interazione degli utenti con le interfacce di ricerca è influenzata da diversi fattori. Nel campo dell'information retrieval, si fa, inoltre, una distinzione fondamentale tra le modalità con cui si cerca l'informazione. \
Il modo in cui un utente interagisce con un'interfaccia di ricerca varia in funzione di tre elementi:
- *il tipo di compito*: l'obiettivo pratico che l'utente deve portare a termine.
- *l'esperienza nel dominio*: il livello di conoscenza pregressa che chi cerca l'informazione possiede riguardo allo specifico argomento trattato.
- *tempo e sforzo*: la quantità di tempo e di impegno cognitivo che l'utente ha a disposizione o è disposto a investire nel processo.
Come detto prima, si opera una distinzione principale tra due approcci alla ricerca:
- *information lookup*, ricerca mirata;
- *exploratory search*, ricerca esplorativa.
I compiti basati sull'information lookup presentano le seguenti caratteristiche:
- sono assimilabili al recupero di dati di fatto o alla ricerca di risposte dirette a domande specifiche;
- il bisogno dell'utente può essere soddisfatto ottenendo pezzi discreti di informazioni, come numeri, date, siti Web, ecc.;
- questa modalità si sposa molto bene con i paradigmi di interazione standard offerti dai classici motori di ricerca Web. \
L'exploratory search, invece, è divisa in compiti di apprendimento e compiti investigativi. La ricerca di apprendimento richiede più di singole coppie query-risposta e richiede a chi effettua la ricerca di spendere tempo per: analizzare e leggere molteplici elementi di informazione e per sintetizzare i contenuti in una nuova forma comprensibile. \
Il compito investigativo riguarda un processo a lungo termine che:
- coinvolge interazioni che prendono luogo in un periodo di tempo prolungato;
- può restituire risultati che necessitano di essere valutati criticamente prima di essere integrati nel personale bagaglio professionale e di conoscenza;
- può occuparsi di trovare una grande proporzione di informazioni rilevanti disponibili.
La ricerca di informazioni può essere vista come parte di un processo più grande al quale ci si riferisce come _sensemaking_. Il processo di *sensemaking* è un processo iterativo che consiste nel formulare una rappresentazione concettuale a partire da una vasta collezione di dati. All'interno di questo processo, la maggior parte dello sforzo cognitivo e del tempo dell'utente viene investita nella sintesi, ovvero nella creazione di una "buona rappresentazione" strutturata dell'argomento. \
Le attività di sensemaking possono svilupparsi secondo diverse modalità operative:
- *interwoven search, ricerca intrecciata*. In alcuni casi, l'attività di ricerca si intreccia continuamente con l'analisi lungo tutto l'arco del processo.
- *batch process, ricerca a blocchi*. In altri casi, il processo è diviso in fasi distinte: l'utente esegue prima un blocco intensivo di sole ricerche, che viene poi seguito da un blocco separato dedicato interamente all'analisi e alla sintesi dei risultati raccolti. \
Degli esempi di compiti di analisi profonda che richiedono l'utilizzo del processo di sensemaking sono:
- *Legal discovery*: il processo in ambito legale di ricerca, raccolta e analisi di grandi quantità di documenti o prove elettroniche.
- *Epidemiologia*: il tracciamento e lo studio della diffusione delle malattie.
- *Analisi del customer care*: lo studio sistematico dei reclami dei clienti con l'obiettivo di migliorare il servizio offerto.
- *Business intelligence*: l'acquisizione e l'analisi di dati complessi per ricavare informazioni strategiche e supportare le decisioni aziendali.
== Sistemi di ritrovamento delle informazioni
=== Rilevanza
La rilevanza è un giudizio soggettivo e può includere:
- essere sul giusto argomento;
- avere informazioni recenti;
- soddisfare gli obiettivi dell'utente e del suo uso previsto delle informazioni.
La definizione più semplice di rilevanza è che la query appare parola per parola nel documento. Una nozione più generale, invece, è che le parole nella stringa appaiono frequentemente nel documento, in qualsiasi ordine. Per questo si usa il termine di _bag of words_, intesa come una sacca di parole di cui non importa l'ordine. \
Il problema di queste parole chiave è che è possibile non ritrovare documenti rilevanti che includono, però, dei sinonimi di tali parole. Oppure, è possibile ritrovare documenti irrilevanti che possono contenere termini polisemici, ovvero stessa parola ma con significato diverso. Ad esempio, la parola "bat" in inglese può significare sia pipistrello che la mazza da baseball.
=== Ritrovamento delle informazioni intelligente
Un sistema di _intelligent IR_ si distingue dai sistemi di base per le seguenti caratteristiche:
- prende in considerazione il _significato_ delle parole utilizzate;
- prende in considerazione l'_ordine_ delle parole all'interno della query;
- si adatta all'utente basandosi su un feedback che può essere diretto o indiretto;
- nel processo di _relevance feedback_, il sistema raccoglie il feedback fornito, genera una nuova query e ripete l'operazione di recupero delle informazioni.
Analizziamo l'architettura di un sistema IR:
#figure(
image("images/architettura_ir.png", width: 70%),
caption: [Architettura di un sistema IR]
)
Dalla foto precedente descriviamo le seguenti componenti:
- *Text operations*, le operazioni sul testo. Questa fase si occupa di formare le parole indice, ovvero i _token_. Include operazioni come:
	- la rimozione delle stopword
	- lo stemming, ovvero ridurre le parole alle loro radici tramite la rimozione di prefissi e suffissi.
- *Indexing*, l'indicizzazione. Questa fase consiste nel costruire un _indice invertito_ detto _inverted index_ che mappa le parole verso i puntatori dei documenti in cui esse compaiono.
- *Searching*, la ricerca. Questa fase ha lo scopo di recuperare, a partire dall'inverted index, i documenti che contengono uno specifico token di ricerca.
- *Ranking*. Questa fase assegna un punteggio a tutti i documenti recuperati basandosi su una metrica di rilevanza. Questa componente può occuparsi anche del raggruppamento, ovvero trovare elementi in comune per presentare all'utente dei gruppi di documenti.
Le aree di ricerca dei sistemi di intelligent IR riguardano il processing del linguaggio naturale e il machine learning.
=== Natural Language Processing
Il Natural Language Processing, NLP, nell'ambito dell'Information Retrieval si caratterizza per i seguenti aspetti:
- è focalizzato sull'analisi sintattica, semantica e pragmatica del testo e del discorso in linguaggio naturale.
- la capacità di analizzare la sintassi e la semantica potrebbe consentire un recupero delle informazioni basato sul significato, piuttosto che sulle semplici parole chiave.
L'applicazione del Natural Language Processing al campo dell'Information Retrieval si sta sviluppando lungo diverse direzioni di ricerca principali:
- *Word Sense Disambiguation*. Sviluppo di metodi per determinare il significato corretto di una parola ambigua basandosi sul contesto in cui si trova.
- *Information Extraction*. Utilizzo di metodi volti a identificare specifiche porzioni di informazione all'interno di un documento.
- *Question answering*. Creazione di metodi per fornire risposte a specifiche domande poste in linguaggio naturale ricavandole da ampi corpi di documenti.
=== Machine learning
Il campo del Machine Learning si concentra sui seguenti aspetti:
- È focalizzato sullo sviluppo di sistemi computazionali che sono in grado di migliorare le proprie prestazioni attraverso l'esperienza.
- *Apprendimento supervisionato (Supervised learning)*. Prevede la classificazione automatica di esempi basandosi sull'apprendimento di concetti derivati da esempi di addestramento precedentemente etichettati.
- *Apprendimento non supervisionato (Unsupervised learning)*. Consiste nell'utilizzo di metodi automatici per raggruppare esempi non etichettati all'interno di gruppi che risultino significativi.
= Boolean and Vector Space Retrieval Models
== Retrieval Models
Un modello di ritrovamento, detto *retrieval model*, specifica i dettagli di:
- rappresentazione dei documenti;
- rappresentazione delle query
- funzione di ritrovamento, detta *retrieval function*.
Per implementare la funzione di ritrovamento bisogna determinare la nozione di rilevanza che può essere binaria o continua.\
Inoltre, determina anche la funzione di classificazione, detta *ranking function* che assegna i punteggi ai documenti relativi ad una data query.
== Definizione formale dei modelli IR
Definiamo formalmente i modelli di ritrovamento, _IR models_, come segue:
#definizione(title: "Modello IR")[
Un modello di ritrovamento delle informazioni è una quadrupla $[D, Q, F, R(q_i, d_j)]$ ove:
+ $D$ è un insieme di viste logiche per i documenti nella collezione.
+ $Q$ è un insieme di viste logiche per le informazioni che servono all'utente. Queste viste sono chiamate _query_.
+ $F$ è un framework per la modellazione dei documenti e query.
+ $R(q_i, d_j)$ è una funzione di ranking, che confronta la query con il documento e rileva quanto il documento è rilevante rispetto alla query data.
]
Esistono diversi modelli di ritrovamento, come mostrati nella figura di seguito: \
#figure(
image("images/taxonomy_IR.jpg", width: 70%),
caption: [Tassonomia dei modelli di ritrovamento]
)
== Modello di ritrovamento booleano
Il modello di ritrovamento booleano è basato sulla teoria degli insiemi. Per approcciarsi a questi modelli ci sono dei passi comuni nella fase di preprocessing:
- rimuovere caratteri non voluti, come tag HTML, punteggiature, numeri, ecc.
- dividere il documento in _token_ dividendolo sulla base degli spazi;
- ricondurre i token alla radice, detta operazione di _stemming_
- rimuovere comuni parole chiuse, come congiunzioni, articoli, ecc.
- Individuare frasi comuni, possibilmente usando un dizionario specifico di dominio
- costruire gli indici invertiti, detti _inverted index_, che permettono di accedere alla lista dei documenti che contengono una data parola, detta _keyword_.
Nel modello di ritrovamento booleano un documento è rappresentato mediante un *insieme* di parole e le query sono espressioni booleane di keyword collegate tramite le operazioni di AND, OR e NOT, includendo l'uso di parentesi tonde per indicare lo scopo. In output si ottiene se il documento è rilevante o meno, non ci sono corrispondenze parziali o una classificazione di rilevanza. Quindi la nozione di rilevanza in questo modello è di tipo booleana.
=== Vettori di incidenza
Consideriamo la seguente tabella:
#let header(content) = text(fill: rgb("#0000cc"))[#content]
#let row-title(content) = text(fill: rgb("#9c3115"))[#content]
#table(
  columns: 7,
  // Aggiunge solo la linea grigia superiore alla prima riga
  stroke: (x, y) => if y == 0 { (top: 0.5pt + rgb("#f0f0f0")) } else { none },
  align: (x, y) => if x == 0 { right + horizon } else { center + horizon },
  column-gutter: 0.6em,
  row-gutter: 0.6em,

  // Intestazione
  [], header[Antony and Cleopatra], header[Julius Caesar], header[The Tempest], header[Hamlet], header[Othello], header[Macbeth],

  // Dati
  row-title[Antony], [1], [1], [0], [0], [0], [1],
  row-title[Brutus], [1], [1], [0], [1], [0], [0],
  row-title[Caesar], [1], [1], [0], [1], [1], [1],
  row-title[Calpurnia], [0], [1], [0], [0], [0], [0],
  row-title[Cleopatra], [1], [0], [0], [0], [0], [0],
  row-title[mercy], [1], [0], [1], [1], [1], [1],
  row-title[worser], [1], [0], [1], [1], [1], [0]
)
Quindi, per ogni termine abbiamo un vettore composto da 0 o 1. Per rispondere ad una query come:
$
"Brutus, Caesar and NOT Calpurnia"
$
si prendono i vettori per le rispettive parole:
- _Brutus_: 110100;
- _Caesar_: _110111_;
- _Calpurnia_ (complementato): 101111.
Infine, eseguiamo l'and bit a bit e otteniamo:
$
110100 " AND " 110111 " AND " 101111 = 100100
$
=== Indice invertito
Per ogni termine $t$, memorizziamo una lista di tutti i documenti che contengono tale termine. Ogni documento è identificato da un *docID*, ovvero un numero seriale per i documenti. \
Supponiamo di implementare gli indici invertiti utilizzando array di dimensione statica e consideriamo la seguente figura:
#figure(
image("images/indici_invertiti_statici.png", width: 70%),
)
Se, ad esempio, si aggiunge la parola _Caesar_ al documento 14, non possiamo inserire quest'ultimo nell'array e, quindi, bisogna usare strutture dati in grado di supportare liste di *postings* a dimensione variabile. \
In memoria centrale, questo problema si risolve tipicamente utilizzando:
- *Liste concatenate*
- *Array a lunghezza variabile*.
Queste soluzioni dinamiche permettono di aggiungere nuovi *docID* man mano che l'indice cresce, accettando dei compromessi tra l'ottimizzazione dello spazio occupato e la facilità di inserimento. Su disco, invece, è normale e ottimale mantenere una sequenza continua di dati per velocizzare i tempi di lettura. \
Inoltre, a prescindere dalla struttura dinamica scelta in memoria, è fondamentale ricordare che i documenti all'interno di ogni lista di *posting* devono sempre essere mantenuti ordinati per *docID* crescente per garantire l'efficienza delle operazioni di intersezione durante le query. \
Segue un esempio di costruzione dell'indice invertito:
#figure(
image("images/costruzione_indice.png", width: 70%),
caption: [Costruzione dell'indice invertito]
)
=== Fasi dell'Indicizzatore
Analizziamo i passi che compongono l'indicizzatore:
+ Creazione delle coppie (Token, docID)
	- Il processo estrae il testo e genera una sequenza formata da coppie di valori: un *token modificato* e l'*ID del documento* in cui quel token compare.
	- I token vengono definiti "modificati" perché subiscono una pre-elaborazione prima di essere inseriti nella tabella.
+ *Ordinamento*. Una volta generata la sequenza iniziale di coppie (Token, docID), il sistema procede con l'ordinamento di questi dati. Questo passaggio è identificato come la fase centrale e più importante del processo di indicizzazione. \
	L'algoritmo riorganizza l'intera tabella applicando due criteri di ordinamento in sequenza:
	+ *Ordinamento primario per termine*: tutte le coppie vengono ordinate alfabeticamente in base alla colonna del token. In questo modo, tutte le occorrenze della stessa parola vengono raggruppate vicine.
	+ *Ordinamento secondario per docID*: a parità di termine, le tuple vengono ordinate in modo crescente in base all'identificativo del documento.
+ *Dizionario e postings*. Dopo aver ordinato alfabeticamente i termini e i relativi docID, il sistema trasforma la lista lineare nella struttura finale dell'indice invertito attraverso tre operazioni fondamentali:
	- *Unione dei termini (Merging)*: le entrate multiple dello stesso termine relative a un singolo documento vengono unite. Se una parola compare più volte, non si creano puntatori duplicati allo stesso documento, ma le occorrenze vengono compattate.
	- *Divisione in due strutture (Split)*: I dati elaborati vengono formalmente suddivisi nelle due componenti principali: il *Dizionario* e le relative liste di *Postings*.
	- *Aggiunta della Document Frequency*: Per ogni termine nel dizionario viene aggiunta l'informazione sulla _Document Frequency_. Questo valore indica il numero totale di documenti distinti all'interno della collezione in cui quel termine è presente.
=== Elaborazione della query: Operazione AND
Per comprendere come il sistema estrae i documenti a partire da un indice invertito, consideriamo l'elaborazione di una query con operatore logico AND: *Brutus AND Caesar*. \
Le fasi dell'elaborazione sono le seguenti.
+ Localizza il termine *Brutus* all'interno del Dizionario e ne recupera la rispettiva lista di _postings_.
+ Localizza il termine *Caesar* nel Dizionario e ne recupera la relativa lista di _postings_.
+ Esegue un Merge delle due liste di postings per individuare i documenti che contengono contemporaneamente entrambe le parole. \
Affinchè l'intersezione sia computazionalmente efficiente, sussistono due vincoli fondamentali:
- I postings all'interno di ciascuna lista devono essere rigorosamente ordinati per docID;
- Le liste devono essere processate in *ordine di lunghezza crescente*, iniziando dalle parole più rare per ridurre da subito il numero di documenti da confrontare.
L'algoritmo di intersezione è il seguente.
#algoritmo(title: [Intersezione])[
  #pseudocode-list[
	+ Intersect($p_1$, $p_2$)
    + $a n s w e r <- chevron.l chevron.r$
    + *while* $p_1 != "NIL"$ *and* $p_2 != "NIL"$
      + *do if* $d o c I D(p_1) = d o c I D(p_2)$
        + *then* $"ADD"(a n s w e r, d o c I D(p_1))$
        + $p_1 <- n e x t(p_1)$
        + $p_2 <- n e x t(p_2)$
      + *else if* $d o c I D(p_1) < d o c I D(p_2)$
        + *then* $p_1 <- n e x t(p_1)$
        + *else* $p_2 <- n e x t(p_2)$
    + *return* $a n s w e r$
  ]
] <alg:intersect>
=== Query booleane: corrispondenza esatta
Il modello di ritrovamento booleano si basa sulla capacità di sottoporre al sistema delle query formulate come vere e proprie espressioni booleane.
+ *Caratteristiche del modello*.
	- Le query booleane utilizzano gli operatori logici fondamentali.
	- In questo modello, ogni documento viene visto e trattato matematicamente come un semplice _insieme di parole_.
	- La sua natura è *precisa*: l'esito della ricerca è puramente binario. Un documento soddisfa esattamente la condizione dettata dalla query oppure non la soddisfa affatto.
	- Per via di queste caratteristiche, rappresenta forse il modello più semplice su cui sia possibile costruire un sistema di Information Retrieval.
+ *Rilevanza storica e attuale*
	- È stato lo strumento di retrieval principale in ambito commerciale per circa tre decenni.
	- Ancora oggi, molti dei sistemi di ricerca di uso comune si basano su logica booleana. Tra questi figurano la ricerca all'interno delle email, i cataloghi delle biblioteche e la funzione Spotlight di Mac OS X.
=== Problemi del modello booleano
Nonostante la loro semplicità, i modelli di retrieval booleano presentano diverse criticità e limitazioni:
- *Estrema rigidità*: l'utilizzo dell'operatore AND richiede che tutti i termini siano presenti, portando spesso a ottenere troppi pochi risultati. Al contrario, l'operatore OR si accontenta di un qualsiasi termine, rischiando di generare una mole eccessiva di risultati.
- *Difficoltà nell'esprimere richieste complesse*. Risulta complicato esprimere i bisogni informativi complessi degli utenti, poiché queste informazioni devono essere obbligatoriamente tradotte e forzate all'interno di un'espressione booleana.
- *Mancanza di controllo sul volume dei risultati*. È difficile controllare il numero di documenti che il sistema recupera, poiché tutti i documenti che presentano una corrispondenza verranno inevitabilmente restituiti.
- *Difficoltà nel ranking*. Non è possibile generare una classifica di rilevanza accurata, dato che tutti i documenti recuperati soddisfano logicamente la query allo stesso livello.
- *Difficoltà nell'applicazione del relevance feedback*. Risulta problematico implementare meccanismi di feedback. Se l'utente identifica un documento restituito come rilevante o irrilevante, non è chiaro come la query originale debba essere modificata di conseguenza.
== Fasi di preprocessing
Quando un sistema si appresta a elaborare un documento grezzo, deve prima determinare alcune sue caratteristiche fondamentali, rispondendo a tre domande:
- *Formato*: in quale formato si trova il file;
- *Lingua*: in quale lingua è scritto il testo;
- *Codifica*: quale codifica dei caratteri viene utilizzata.
Dal punto di vista formale, ognuna di queste sfide rappresenta un vero e proprio *problema di classificazione*. Nonostante la loro natura, nella pratica questi compiti vengono spesso affrontati in modo _euristico_: invece di addestrare modelli complessi, la classificazione viene predetta applicando delle regole semplici. Un esempio di questa implementazione è il riconoscimento della lingua: se nel testo ci sono molte occorrenze della parola \"the\", allora il documento è in inglese. \
Durante il processo di parsing e indicizzazione, i sistemi devono affrontare diverse complicazioni legate alla varietà di formati e lingue:
+ *la gestione del multilinguismo*
	- la collezione di documenti da indicizzare può includere testi scritti in molte lingue differenti. Questo implica che un singolo indice potrebbe trovarsi a memorizzare e gestire termini appartenenti a diverse lingue contemporaneamente
+ *documenti e componenti ibridi*. In alcuni casi, un singolo documento o i vari componenti che lo formano possono contenere al loro interno molteplici lingue o formati. Un tipico esempio è un'email scritta in francesese che ha come allegato un documento PDF scritto in tedesco.
+ *Il problema dell'unità documentale*. Alla luce di queste complessità strutturali, sorge una domanda fondamentale: come si definisce esattamente un "documento unitario" da indicizzare? Ci sono diverse interpretazioni a seconda del contesto:
	- è un singolo file?
	- è un'email?
	- è un'email considerata insieme a tutti i suoi allegati?
	- oppure un gruppo di file interconnessi?
=== Tokenizzazione
La tokenizzazione è il processo di suddivisione del testo grezzo in unità fondamentali e significative. Analizziamone un esempio.
#esempio[
Sia data in input la frase:
$
"Friends, Romans and Countrymen"
$
e in output il sistema elabora il testo e restituisce un insieme di tokens. In questo esempio specifico vengono estratti:
$
"Friends Romans Countrymen"
$
]
Diamo una definizione formale di token.
#definizione(title: "Token")[
Un *token* è definito come un'istanza di una specifica sequenza di caratteri all'interno del testo.
]
Ogni token così generato diventa un candidato potenziale per diventare una voce vera e propria all'interno dell'indice. Tuttavia, per diventare una voce definitiva dell'indice, il token deve prima subire un *ulteriore processamento*. \
La domanda fondamentale che guida le fasi successive della progettazione di un indicizzatore è: *quali sono i token validi da emettere?* \
Nel processo di tokenizzazione sorgono diverse problematiche e ambiguità su come interpretare correttamente i caratteri speciali, i trattini e la punteggiatura. I casi critici principali sono i seguenti:
- *Gestione degli apostrofi e dei genitivi*. Prendendo come esempio la frase "Finland's capital", come deve essere gestito il termine possessivo? Il token risultante deve essere _Finland?, Finlands?_ oppure _Finland's?_
- *Parole con trattino*. Espressioni come "Hewlett-Packard" devono essere suddivise in due token distinti? Ci sono casi come "state-of-the-art", in cui bisogna decidere se spezzare o meno una sequenza complessa unita da trattini. Esistono parole ambigue come "co-education", o variazioni ortografiche come _lowercase_, _lower-case_ e _lower case_.
	In questi casi, può rilevarsi efficace fare in modo che sia l'utente stesso a inserire eventuali trattini per guidare la ricerca.
- *Nomi composti*. Nomi propri come "San Francisco" devono essere considerati come un unico token oppure come token separati? E soprattutto: con quale criterio logico si decide se un'espressione plurinominale costituisce un token unico?
==== La gestione dei numeri nella tokenizzazione
La gestione delle sequenze numeriche e dei codici alfanumerici rappresenta un aspetto critico durante la tokenizzazione, a causa della grande varietà di formati esistenti. \
Ad esempio le date possono essere rappresentate come _3/20/91_, _Mar. 12, 1991_ oppure _20/3/91_.\
Spesso queste stringhe contengono spazi interni che complicano la separazione dei token. I sistemi di IR meno recenti potrebbero scegliere di non indicizzare affatto i numeri. Tuttavia, indicizzare i numeri è spesso estremamente utile: basti pensare alla ricerca sul web di codici di errore o di _stack trace_. Una possibile soluzione tecnica a questo problema è l'uso degli *n-grammi*. Molto spesso, i metadati associati vengono indicizzati separatamente come *meta-data*.
==== Problematiche legate alla lingua
Le scelte di tokenizzazione variano profondamente in base alle specificità linguistiche e morfologiche della lingua in cui è scritto il documento.
+ *Caso di lingua francese*:
	- *Gestione delle elisioni*: un'espressione come l'_ensemble_ solleva il dubbio se debba essere considerata come un token unico oppure come due distinti. Le opzioni di suddivisione includono: separare in _L_ e _ensemble_?, considerare _L'_? oppure espandere in _Le_ e _ensemble_.
	- *Problemi di corrispondenza (matching)*. Spesso si desidera che la ricerca di _l'ensemble_ restituisca una corrispondenza anche con forme simili come un _ensemble_. Tuttavia, su Google questo comportamento non era garantito fino al 2003, evidenziando le grandi sfide legate all'*internazionalizzazione*.
+ *Caso del Tedesco*:
	- *Composti nominali non segmentati*. In lingua tedesca i sostantivi composti vengono scritti uniti senza spazi. Un esempio strano è la parola _Lebensversicherungsgesellschaftsangestellter_, che significa letteralmente "impiegato di una compagnia di assicurazioni sulla vita".
	- *L'uso del Compound Splitter*. Per ovviare a questo problema, i sistemi di Information Retrieval in lingua tedesca traggono enormi vantaggi dall'integrazione di un modulo di scompozione noto come *compound splitter*. L'adozione di questo modulo può incrementare le prestazioni di ricerca per il tedesco fino al 15%.
+ *Caso di cinese e giapponese*:
	- Assenza di spazi: il cinese e il giapponese non prevedono spazi tra le parole;
	- Tokenizzazione non unica: a causa di ciò, non è sempre garantita una tokenizzazione univoca;
	- Nel caso del giapponese ci sono _alfabeti multipli mescolati_: la gestione diventa più complessa a causa della presenza contemporanea di più alfabeti intrecciati tra loro. Le date e gli importi si presentano in formati differenti. Inoltre, l'utente finale può scegliere di esprimere la propria query internamente utilizzando l'alfabeto hiragana.
+ *Caso di arabo e ebraico*
	- _Direzione di scrittura_: l'arabo e l'ebraico si scrivono fondamentalmente da destra a sinistra, sebbene determinati elementi come i numeri siano scritti da sinistra a destra.
	- _Rappresentazione e Unicode_: grazie all'utilizzo di Unicode, la presentazione visiva di superficie risulta complessa a causa della mescolanza di direzioni, ma la forma memorizzata sottostante rimane lineare e diretta.
==== Stop words
Con una stop list, puoi escludere completamente dal dizionario le parole più comuni, in quanto hanno un contenuto semantico piccolo e ce ne sono tante. \
La tendenza attuale però tende ad includere nel dizionario anche le stop word. Questo perchè sono state sviluppate tecniche di compressione efficaci e lo spazio richiesto per includere le stop words nel sistema è diventato estremamente ridotto. Inoltre ci sono avanzate tecniche di ottimizzazione che fanno si che il costo computazionale al momento della query sia minimo. \
Infine, ci sono dei casi in cui le stop words sono necessarie:
- _Ricerche per frase_: risultano indispensabili per query specifiche come "King of Denmark"
- Titoli di opere o canzoni: sono essenziali per gestire stringhe come "Let it be".
- _Query "relazionali"_: servono per interpretare correttamente ricerche come "flights to London".
==== Normalizzazione dei termini
La normalizzazione dei termini è necessaria sia per le parole presenti nel testo indicizzato e sia per le parole inserite nelle query in una forma comune. L'obiettivo è, ad esempio, fare in modo che il sistema riconosca e metta in corrispondenza forme equivalenti come _U.S.A_ e _USA_. \
Il risultato del processo di normalizzazione prende il nome di *termine*, inteso come una parola normalizzata (_word type_) che rappresenta una singola voce all'interno del dizionario del sistema di Information Retrieval. \
Il processo definisce implicitamente delle classi di equivalenza tra i termini. Questo avviene operativamente attraverso regole quali:
- La rimozione dei punti per formare un termine standard ad esempio _U.S.A_ e _USA_ appartengono alla classe di equivalenza $[U S A]$.
- La rimozione dei trattini, ad esempio _anti-discriminatory_ e _antidiscriminatory_ appartengono alla classe di equivalenza $["antidiscriminatory"]$.
Inoltre, ci sono lingue in cui anche gli accenti possono diventare critici. Ad esempio, il termine francese _résumé_ rispetto a _resume_. Queste forme differenti dovrebbero essere trattate come equivalenti dal sistema. \
Il fattore più importante da considerare nella progettazione è il modo in cui gli utenti tendono a digitare le proprie query per queste parole. Anche nelle lingue che prevono standardmente l'uso di accenti, gli utenti spesso non li digitano quando effettuano una ricerca. Di conseguenza, è spesso preferibile normalizzare i termini riconducibili a una forma priva di accenti. \
Anche le date e l'alternanza nell'uso giapponese dei caratteri _kana_ rispetto ai caratteri cinesi devono essere normalizzati. Il processo di tokenizzazione e normalizzazione dipende strettamente dalla lingua e risulta pertanto profondamente intrecciato con il rilevamento della lingua stessa. Ad esempio nella frase "Morgen will ich in MIT" bisogna stabilire se si tratta effettivamente della preposizione tedesca _mit_. \
La regola fondamentale è quella di normalizzare sia il testo che viene inserito nell'indice sia i termini specifici della query, riconducendoli esattamente alla medesima forma standard. \
Un'altra operazione fondamentale è quella della riduzione delle maiuscole, e ci sono diversi modi per farlo:
- _Conversione universale_: prevede di ridurre tutte le lettere a minuscole;
- _Eccezioni contestuali_: si valutano le maiuscole a metà frase, come nel caso di _General Motors_, o la distinzione tra acronimi e parole comuni.
Risulta spesso ottimale applicare la conversione in minuscolo a tutto, poiché gli utenti tendono a digitare in minuscolo a prescindere dalla capitalizzazione formalmente corretta. \
Ci si interroga su quale sia l'effetto concreto delle operazioni di normalizzazione sulle prestazioni del sistema in termini di precisione e richiamo. \
Un'alternativa alle classi di equivalenza è quella di includere nel dizionario tante varianti di un termine e poi fare un'espansione asimmetrica a query time. Ad esempio se l'utente inserisce la query _window_ il sistema cerca per _window, windows_. Questo approccio è potenzialmente più potente ma meno efficiente.
==== Thesauri e Soundex
Analizziamo la gestione di sinonimi e omonimi. È possibile gestirli tramite classi di equivalenza costruite manualmente, come ad esempio l'equivalenza tra _Car_ e _automobile_, oppure tra _color_ e _colour_. Si possono riscrivere i termini per formare classi di equivalenza: quando un documento contiene la parola _automobile_, ad esempio, viene indicizzato sotto la forma combinata _car-automobile_ (e viceversa). Un'alternativa consiste nell'espandere la query in fase di ricerca, facendo in modo che se la query contiene _automobile_, il sistema cerchi anche sotto _car_. \
Per gestire gli errori di ortografia, invece, si applica l'approccio _soundex_, un sistema che raggruppa le parole in classi di equivalenza basandosi su euristiche di tipo fonetico.
=== Lemmatizzazione
Il processo di lemmatizzazione consiste nel ridurre le forme flesse o varianti alla loro forma base, ovvero la forma che si cercherebbe all'interno di un dizionario. Esempi di lemmatizzazione sono:
- le voci verbali _am, are, is_ vengono ricondotte a _be_;
- i termini _car, cars, car's, cars'_ vengono ricondotti a _car_.
Un esempio di trasformazione di una frase è: "the boy's cars are different colors" che diventa "the boy car be different color". \
Diamo una definizione formale di lemmatizzazione:
#definizione(title: "Lemmatizzazione")[
La lemmatizzazione implica l'esecuzione di una riduzione "corretta" alla forma del lemma presente come intestazione nel dizionario.
]
=== Stemming
Il processo di stemming consiste nel ridurre i termini alle "radici" prima di procedere con l'indicizzazione. Lo stemming suggerisce un'operazione grossolana di rimozione dei suffissi, la cui implementazione è dipendente dalla lingua. Ad esempio, parole derivate come _automate, automatic_ e _automation_ vengono tutte ridotte alla forma comune _automat_. \
Analizziamone un impatto pratico sul testo:
$
"for example compressed and compression are both accepted as equivalent compress"
$
venga trasformata in forme alterate quali
$
"for exampl compress and compress ar both accept as equival to compress"
$
==== Algoritmo di Porter
L'algoritmo di Porter è l'algoritmo più diffuso per lo stemming della lingua inglese. I risultati suggeriscono che sia almeno tanto valido quanto le altre opzioni di stemming disponibili. Il processo si basa su convenzioni e su 5 fasi di riduzione.
- Le fasi vengono applicate in modo sequenziale.
- Ciascuna fase è costituita da un insieme di comandi.
- Una convenzione tipica stabilisce che, tra le regole presenti in un comando composto, si debba selezionare quella che si applica al suffisso più lungo.
Analizziamone un esempio pratico: la parola _Girls_, la lettera "s" viene identificata come suffisso, mentre _Girl_ costituisce la radice.
== Punteggio, Pesatura dei Termini e Modello dello Spazio Vettoriale
=== Problemi del ritrovamento booleano
Fino ad ora, le nostre query sono state booleane, quindi i documenti potevano essere rilevanti o meno. Il modello di ritrovamento booleano è utile per utenti esperti che hanno una conoscenza completa dei loro bisogni e della collezione di documenti. È anche utile per le applicazioni che possono facilmente consumare migliaia di risultati. \
Non risulta efficiente, però, per la maggior parte degli utenti in quanto non capaci di scrivere query booleane (oppure se lo sono, pensano che sia troppo impegnativo). Inoltre, la maggior parte degli utenti non vogliono guardare tra migliaia di risultati. \
Le query booleane spesso risultano in troppi pochi risultati oppure in troppi risultati. Ci vogliono grandi capacità per costruire una query che produce un numero di documenti rilevanti ragionevoli, in quanto le operazioni di AND ne producono pochi e l'operazione di OR ne producono tanti.
=== Ranked Retrieval Models
I modelli di ritrovamento basati su ranking, anziché restituire un insieme non ordinato di documenti che soddisfano un'espressione booleana, il sistema restituisce un ordinamento sui migliori documenti della collezione rispetto a una specifica query. \
Inoltre, invece di utilizzare un linguaggio di interrogazione basato su operatori ed espressioni formali, la query dell'utente è costituita semplicemente da una o più parole scritte in linguaggio naturale. In linea di principio si possono distinguere due scelte separate, ovvero il linguaggio di interrogazione (_query language_) e il modello di ritrovamento (_retrieval model_). Tuttavia, nella pratica, i modelli di ritrovamento basati sul ranking sono normalmente associati alla query a testo libero. \
Quando un sistema produce una classifica di risultati, un insieme di risultati troppo grande non è più un problema, in quanto ne mostriamo i primi $k (approx 10)$.
=== Classificazione come base del ranked retrieval
L'obiettivo dei sistemi di ranking è restituire in ordine i documenti che hanno la maggiore probabilità di risultare utili per l'utente che effettua la ricerca. Sorge spontanea la domanda su come sia possibile ordinare per grado di importanza i documenti presenti nella collezione in relazione a una determinata query. \
Si assegna un punteggio, ad esempio compreso nell'intervallo [0, 1], a ciascun documento. Questo punteggio misura quanto bene un documento e una query riescono a "corrispondere". \
Ci serve un modo per assegnare un punteggio ad un documento. Per iniziare la trattazione, si prende in considerazione una query composta da un unico termine. Se il termine della query non compare all'interno del documento il punteggio deve essere pari a 0. A tal proposito ci si chiede il motivo di questa regola e se sia possibile adottare soluzioni migliori. Più il termine della query è frequente all'interno del documento, maggiore dovrebbe essere il punteggio assegnato.
==== Primo approccio: Coefficiente di Jaccard
Il coefficiente di Jaccard rappresenta una misura comunemente impiegata per calcolare la sovrapposizione tra due insiemi, $A$ e $B$. \
Il coefficiente si calcola come il rapporto tra la cardinalità dell'intersezione e la cardinalità dell'unione dei due insiemi, espresso dalla formula:
$
j a c c a r d(A, B) = bar A inter B bar backslash bar A union B bar
$
Analizziamone alcune proprietà:
- $j a c c a r d(A, B) = 1$ nel caso di insiemi identici;
- $j a c c a r d(A, B) = 0$ nel caso in cui l'intersezione sia nulla.
Gli insiemi non devono necessariamente avere la stessa dimensione e il coefficiente assegna sempre un valore compreso tra 0 e 1.
#esempio[
Viene posto l'interrogativo su quale sia il punteggio di corrispondenza tra query e documento calcolato dal coefficiente di Jaccard per due documenti specifici. Sia data la seguente query:
$
Q: "ides of march"
$
I documenti sono:
- $D_1: "caesar died in march"$
- $D_2: "the long march"$.
Applichiamo la formula
$
j a c c a r d(Q, D) = bar Q inter D bar backslash bar Q union D bar
$
e otteniamo:
- $j a c c a r d(Q, D_1) = 1/6$
- $j a c c a r d(Q, D_2) = 1/5$
]
Il coefficiente di Jaccard non considera la *frequenza dei termini*. Inoltre, i termini rari all'interno di una collezione sono più informativi rispetto a quelli frequenti, ma il coefficiente di Jaccard ignora completamente questa informazione. Emerge la necessità di disporre di un metodo più sofisticato per effettuare la normalizzazione basata sulla lunghezza del testo.
==== Secondo approccio: matrici di conteggio termini-documenti
Consideriamo il numero di volte in cui un determinato termine compare all'interno di un documento. Ciascun documento viene rappresentato come un vettore di conteggio appartenente a $NN^V$ corrispondente a una colonna della matrice.
#let blu = rgb("#0000ff")
#let marrone = rgb("#993300")

#let opere = (
  "Antony and Cleopatra", "Julius Caesar", "The Tempest",
  "Hamlet", "Othello", "Macbeth",
)

#let dati = (
  ("Antony",    157,  73, 0, 0, 0, 0),
  ("Brutus",      4, 157, 0, 1, 0, 0),
  ("Caesar",    232, 227, 0, 2, 1, 1),
  ("Calpurnia",   0,  10, 0, 0, 0, 0),
  ("Cleopatra",  57,   0, 0, 0, 0, 0),
  ("mercy",       2,   0, 3, 5, 5, 1),
  ("worser",      2,   0, 1, 1, 1, 0),
)

#table(
  columns: 7,
  inset: (x: 10pt, y: 7pt),
  align: center + horizon,
  stroke: (x, y) => if x == 2 {
    (
      left: red,
      right: red,
      top: if y == 0 { red },
      bottom: if y == dati.len() { red },
    )
  },

  // intestazione
  [],
  ..opere.map(o => text(fill: blu, weight: "bold", o)),

  // righe
  ..dati
    .map(r => (
      text(fill: marrone, weight: "bold", r.at(0)),
      ..r.slice(1).map(n => text(weight: "bold", str(n))),
    ))
    .flatten(),
)
=== Bag of words model
In questo modello si fa uso della rappresentazione vettoriale che non tiene conto dell'ordine delle parole all'interno di un documento. Ad esempio frasi come "John is quicker than Mary" e "Mary is quicker than John" generano esattamente gli stessi vettori. \
Per certi versi, questo modello rappresenta un passo indietro rispetto all'indice posizionale, il quale era in grado di distinguere questi due documenti.
=== Term frequency tf
#definizione(title: "Term frequency")[
La frequenza del termine $t f_(t, d)$ di un termine $t$ in un documento $d$ è definita come il numero di volte in cui $t$ compare all'interno di $d$.
]
Vogliamo utilizzare il valore di $t f$ nel calcolo dei punteggi di corrispondenza tra query e documento, ma ci si interroga su come farlo correttamente. La frequenza grezza in sè non è ciò che vogliamo. Un documento con 10 occorrenze di un termine è certamente più rilevante rispetto a un documento con una sola occorrenza, ma non è 10 volte più rilevante. \
La rilevanza non cresce in modo direttamente proporzionale rispetto alla frequenza del termine. È bene notare che la frequenza, nell'ambito dell'Information Retrieval, è pari al conteggio puro.
==== Pesatura basata sulla frequenza logaritmica
Il peso basato sulla frequenza logaritmica di un termine $t$ in un documento $d$ è definito dalla funzione a tratti:
$
w_(t, d) = cases(
1 + log_10(t f_(t, d)) & "se" t f_(t, d) > 0,
0 & "altrimenti"
)
$
Ad esempio:
- $0 -> 0$
- $1 -> 1$
- $2 -> 1.3$
- $10 -> 2$
- $1000 -> 4$ e così via.
Per una coppia documento query il punteggio complessivo si ottiene sommando i pesi per tutti i termini $t$ presenti sia nella query $q$ che nel documento $d$:
$
s c o r e(d, q) = sum_(t in q inter d)(1 + log(t f_(t, d)))
$
La *condizione di annullamento*, ovvero se il punteggio è pari 0, si avvera se nessuno dei termini della query è presente all'interno del documento. \
La formula precedentemente introdotta definisce il cosiddetto *_sublinear tf-scaling_*, in cui il peso è calcolato come
$
w_(t, d) = cases(
1 + log_10(t f_(t, d)) & "se" t f_(t, d) > 0,
0 & "altrimenti"
)
$
L'approccio normale, *normal* è il metodo più semplice e diretto e consiste nell'utilizzare il numero puro di occorrenze del termine all'interno del documento. Ma, come discusso in precedenza, l'utilizzo di una scala sublineare per la frequenza dei termini risulta complessivamente migliore e più efficace.
=== Document frequency
I termini rari, nell'intera collezione dei documenti, sono più informativi dei termini frequenti, ad esempio delle stop word. \
Consideriamo un termine in una query che è raro nella collezione, ad esempio _aracnocentrico_. Un documento che contiene tale termine sarà, molto probabilmente, rilevante alla query "aracnocentrico". Quindi, dobbiamo assegnare un peso alto per termini considerati rari. \
Generalmente i termini frequenti sono *meno informativi* dei termini rari. \
==== idf weight
$d f_t$ è la _frequenza del documento_ del termine $t$: il numero di documenti che contiene tale termine $t$
- $d f_t$ è una misura inversa dell'informatività di $t$, più piccola è meglio è.
- $d f_t <=N$
Definiamo con _idf_, *inverse document frequency*, di $t$ come
$
i d f_t = log(N / (d f_t))
$
è una funzione che dipende solo da $t$, non dal documento. Utilizziamo $log(N / (d f_t))$ e non $N / (d f_t)$ per attenuare l'effetto di _idf_. \
Per ogni termine $t$ nella collezione di documenti esiste il corrispettivo valore di _idf_. \
L'idf non ha effetto su query che presentano un unico termine in quanto esiste un valore di idf per ogni termine nella collezione. Il valore di idf influisce sulla classificazione dei documenti per query che hanno almeno 2 termini. \
==== Differenza fra collection e document frequency
La collection frequency di un termine $t$ conta il numero di occorrenze di $t$ nella collezione, contando occorrenze multiple. La document frequency, conta in quanti documenti è presente il termine $t$. \
Per avere una ricerca migliore uniamo questi due concetti nel *tf-idf weighting*.
==== tf-idf weighting
Il *tf-idf weight* di un termine è il prodotto del suo _tf weight_ e del suo _idf weight_:
$
w_(t, d) = (1 + log(t f_(t, d))) times log(N / (d f_t))
$
Questo è il migliore schema di pesatura nell'ambito dell'information retrieval. È bene notare che il segno "-" non indica sottrazione, ma un trattino. Ci sono altre nomenclature per questo schema, come *tf.idf* oppure *tf* $times$ *idf*.
Il tf-idf ha 2 proprietà:
+ Aumenta con il numero di occorrenze in un documento;
+ Aumenta con la rarità del termine nella collezione.
Con questo possiamo definire la classificazione finale dei documenti data una query con la seguente formula:
$
S c o r e(d, q) = sum_(t in q inter d)t f_(t, d) times i d f_t
$
=== Documenti come vettori
Supponiamo di avere uno spazio vettoriale con $V$ dimensioni, ove:
- i termini sono gli assi dello spazio;
- i documenti sono i punti o i vettori nello spazio.
In un web search engine questo spazio vettoriale può arrivare anche ad avere una dimensione di decine di milioni. \
Questi sono vettori molto scarsi in quanto la maggior parte delle voci è pari a 0.
=== Query come vettori
Vogliamo fare la stessa cosa fatta per i documenti, rappresentare le query come uno spazio vettoriale e vogliamo classificare i documenti secondo la loro vicinanza alla query nello spazio vettoriale. La vicinanza rappresenta la similarità dei vettori e l'inverso della distanza. \
Stiamo volgendo la nostra attenzione per non far ricorso al modello di ritrovamento booleano e per classificare con un punteggio più alto i documenti più rilevanti rispetto ai documenti meno rilevanti.
==== Formalizzazione della prossimità nello spazio vettoriale
Un primo approccio è quello di considerare la distanza tra due punti, intesa come la distanza tra gli estremi dei due vettori. \
Ci si interroga sulla possibilità di utilizzare la distanza euclidea ma è una cattiva idea perchè restituisce valori elevati quando viene applicata a vettori con lunghezze differenti. Consideriamo il seguente esempio:
#figure(
image("images/distanza_euclidea.png", width: 70%),
)
La distanza euclidea tra $q$ e $d_2$ è grande anche quando la distribuzione dei termini nella query $q$ e la distribuzione dei termini nel documento $d_2$ sono molto simili.\
La soluzione è quella di utilizzare l'angolo anziché la distanza. Consideriamo il seguente esperimento: si prenda un documento $d$ e lo si concaten a se stesso. Questo documento viene chiamato $d'$. Semanticamente $d$ e $d'$ possiedono esattamente lo stesso contenuto. La distanza euclidea tra i due documenti può risultare piuttosto grande. Se si utilizza la rappresentazione $t f_(t, d)$ l'angolo tra i due documenti è pari a 0, il che corrisponde alla massima somiglianza. \
Quindi l'idea è quella di ordinare i documenti in base all'angolo che formano con la query.
==== Dagli angoli ai coseni
Le due seguenti modalità di ordinamento risultano equivalenti:
- ordinare i documenti in ordine _decrescente_ rispetto all'angolo compreso tra la query e il documento;
- ordinare i documenti in ordine crescente rispetto al coseno tra query e documento ($cos("query", "documenti")$)
La funzione coseno è monotonicamente decrescente nell'intervallo $[0^degree, 180^degree]$. \
Analizziamo come e perchè dovremmo calcolare i coseni. \
Un vettore può essere normalizzato dividendo ciascun componente per la sua lunghezza, per questo utilizziamo la norma 2, $L_2$:
$
lr(||arrow(x)||)_2 = sqrt(sum_i x_i^2)
$
Dividendo un vettore per la sua norma 2 lo rende un vettore di lunghezza pari ad 1, quindi un *versore*. I due documenti $d$ e $d'$ dell'esperimento precedente avranno vettori identici dopo averli normalizzati. Quindi documenti lunghi e corti avranno un peso comparabile. \
Consideriamo ora la formula $cos("query", "document")$.
$
cos(arrow(q), arrow(d)) = (arrow(q) dot.c arrow(d))/(|arrow(q)| |arrow(d)|) = (arrow(q))/(|arrow(q)|) dot.c (arrow(d))/(|arrow(d)|) = (sum_(i=1)^(|V|)q_i d_i)/(sqrt(sum_(i=1)^(|V|)q_i^2) sqrt(sum_(i=1)^(|V|)d_i^2))
$
Per vettori normalizzati, la similarità del coseno è semplicemente il prodotto scalare:
$
cos(arrow(q), arrow(d)) = arrow(q) dot.c arrow(d) = sum_(i=1)^(|V|)q_i d_i
$
#esempio(title: "Similarità del coseno tra 3 documenti")[
Consideriamo i tre documenti:
- _Sas: Sense and Sensibility_
- _Pap: Pride, and Prejudice_
- _WH: Wuthering Heights?_
e consideriamo la frequenza dei termini:
#figure(
image("images/cos_tf_ex.png", width: 70%),
caption: [Term frequency]
)
Il peso calcolato tramite log frequency è il seguente:
#figure(
image("images/log_ex.png", width: 70%),
caption: [Log frequency]
)
Normalizzando tali pesi otteniamo:
#figure(
image("images/norm_ex.png", width: 70%),
caption: [Normalizzazione della lunghezza]
)
Analizziamo i calcoli del coseno:
$
cos("Sas, PaP") approx 0.789 times 0.832 + 0.515 times 0.555 + 0.335 times 0.0 + 0.0 times 0.0 approx 0.94
$
$
cos("Sas, WH") approx 0.79
$
$
cos("Pap, WH") approx 0.69
$
]
Per calcolare il punteggio tramite coseno si utilizza il seguente algoritmo:
#algoritmo(title: [CosineScore($q$)])[
  #pseudocode-list[
    + _float_ $S c o r e s[N] = 0$
    + _float_ $L e n g t h[N]$
    + *for each* query term $t$
      + *do* calculate $w_{t,q}$ and fetch postings list for $t$
        + *for each* pair$(d, "tf"_{t,d})$ in postings list
          + *do* $S c o r e s[d] "+=" w_{t,d} times w_{t,q}$
    + Read the array $L e n g t h$
    + *for each* $d$
      + *do* $S c o r e s[d] = (S c o r e s[d]) / (L e n g t h[d])$
    + *return* Top $K$ components of $S c o r e s[]$
  ]
] <alg:cosine-score>
Il tf-idf weighting ha diverse varianti:
#figure(
image("images/tf-idf-varianti.png", width: 90%),
caption: [Varianti del tf-idf weighting]
) <fig:varianti_tf_idf>
Alcuni motori di ricerca consentono di avere sistemi di classificazioni diversi per documenti e query. Si usa una specifica notazione per specificare il sistema di classificazione usato per le query e per i documenti, ed è il seguente _ddd.qqq_ utilizzando gli acronimi della @fig:varianti_tf_idf . Uno schema di pesatura comunemente usato è _lnc.ltc_. Lo schema lnc per i documenti è il term frequency logaritmico (_l_), senza inverse document frequency (_n_) e con normalizzazione del coseno (_c_). Per la query invece si adotta il term frequency logaritmico (_l_), l'inverse document frequency (_t_) e la normalizzazione del coseno.
=== Riepilogo
Il ranking nello spazio vettoriale permette di:
- rappresentare la query come un vettore pesato (tf-idf);
- ciascun documento viene rappresentato come un vettore pesato tf-idf;
- viene calcolato il punteggio di somiglianza del coseno tra il vettore della query e il vettore di ciascun documento;
- i documenti vengono ordinati rispetto alla query in base al punteggio ottenuto;
- vengono restituiti all'utente i primi $K$ documenti.
== Integrazione di conoscenza lessicale: WordNet
WordNet è un'ontologia linguistica che rappresenta in maniera esplicita e formale la conoscenza linguistica umana. L'obiettivo di WordNet è quello di consentire la ricerca concettuale nei dizionari e il risultato è quello di aver definito un database lessicale. \
WordNet è un'ontologia linguistica top-level in quanto rappresenta la conoscenza linguistica che presenta due aspetti fondamentali:
- _senso comune_: costituisce una forma di conoscenza di senso comune.
- _versatilità d'uso_: può essere impiegata trasversalmente in qualsiasi dominio.
=== Utilizzo di WordNet
Sistemi per Information Retrieval e Text Categorization utilizzano la conoscenza linguistica di WordNet per aggiungere "semantica" al processo di ritrovamento/categorizzazione. \
La memoria lessicale umana si suddivide in quattro parti ognuna rispettivamente dedicata a: nomi, verbi, aggettivi e avverbi. Gli ideatori di WordNet, ispirandosi a tale teoria, hanno suddiviso in modo analogo la conoscenza lessicale.
=== Concetto di parola
La parola è un'associazione fra una word form e una word meaning:
- _word form_: espressione fisica della parola ovvero l'insieme di lettere che la costituisce;
- _word meaning_: concetto lessicale che la word form vuole esprimere ovvero il suo significato sottinteso.
WordNet realizza il mapping tra word form e word meaning.
#figure(
image("images/wordnet.png", width: 70%),
caption: [Mapping tra word form e word meaning]
)
Una word form è *polisemica* se ad essa possono essere associate più word meaning. Due word form sono *sinonimi* se ad esse è associata la stessa word meaning. \
Lo scopo principale di WordNet è quello di riuscire a trasferire ad un computer tutta la conoscenza linguistica (le word form, le word meaning e il mapping fra queste). La rappresentazione delle word form, in una forma comprensibile ad un calcolatore, non ha suscitato molti problemi. \
Ogni word meaning è rappresentata dall'insieme delle word form che possono essere usate per esprimerla: _synset_. Un synset associato ad una word form consente all'utente di inferire la semantica della word form in esame purché conosca la semantica di almeno una word form elencata nel synset.
#figure(
image("images/synset.png", width: 70%),
caption: [Synset]
)
Se una parola è polisemica, viene applicato l'algoritmo di disambiguazione *WSD (Word Sense Disambiguation)*.
=== Synset Semantic Similarity
La metrica di Leacock-Chodorow introduce un approccio per quantificare la somiglianza tra due synset $a$ e $b$ sfruttando la struttura tassonomica di WordNet.
#algoritmo(title: [Funzione SINSIM])[
  #pseudocode-list[
    + *function* $"SINSIM"(a, b)$
    	+ $N_p <-$ the number of nodes in path $p$ from $a$ to $b$
    	+ $D <-$ maximum depth of the taxonomy
    	+ $r <- -log(N_p / 2D)$
    + *return* $r$
  ]
] <alg:sinsim>
Sia dato il seguente esempio:
#figure(
image("images/leacock_chodorow.png", width: 70%)
)
Per la coppia $S I N S I M("cat", "mouse")$, il percorso attraversa 5 nodi e applicando la formula con $D= 16$ si ottiene il valore $log(5/32) = 0.806$.
=== Relazioni tra synset
Wordnet organizza i concetti attraverso due tipi fondamentali di relazioni semantiche che catturano la struttura della conoscenza lessicale umana. Queste relazioni sono:
- *Iperonimia/Iponimia*. Relazioni gerarchica *_is_a_* che esprimono specializzazione tra concetti.
- *Meronimia/Olonimia*. Relazioni *parte-tutto* che descrivono come gli elementi costituiscono strutture più complesse.
==== Iperonimia e Iponimia: la Gerarchia
#definizione(title: "Iperonimia")[
L'_iperonimia_ rappresenta una relazione _is_a_ asimmetrica transitiva. Un synset _Y_ è iperonimo di $X$ se $X$ è un tipo di $Y$.
]
L'_iponimia_ è la relazione inversa: $X$ è iponimo di $Y$ se $X$ rappresenta un tipo più specifico di _Y_. \
Analizziamone le proprietà.
- *Asimmetria*: se $X$ è iponimo di $Y$, $Y$ non può essere iponimo di $X$.
- *Transitività*: se $A$ è iponimo di $B$ e $B$ è iponimo di $C$, allora $A$ è iponimo di $C$.
- *Ereditarietà*: gli iponimi ereditano le proprietà dei loro iperonimi (nodi superiori della tassonomia).
==== Profondità e Ampiezza della Gerarchia
La struttura gerarchica di WordNet varia significativamente tra domini semantici, riflettendo diversi livelli di specificità. Si possono avere 16 livelli massimi, ovvero la profondità massima della gerarchia per sostantivi. Ci possono essere 8 livelli medi che è la profondità tipica della maggior parte delle gerarchia e ci possono essere 25.000 synset foglia, ovvero concetti terminali senza iponimi.
==== Meronimia e Olonimia: Relazioni parte-tutto
Le relazioni parte-tutto catturano la composizione strutturale degli oggetti e sono fondamentali per comprendere la struttura fisica e funzionale delle entità. Le diverse tipologie di *meronimia* sono le seguenti.
- *Part-Meronym* (Parte-Tutto strutturale). Riguarda i componenti fisici e strutturali di un oggetto. Ad esempio una "ruota" è parte di un'automobile.
- *Member-Meronym* (Membro - Collezione). Riguarda l'appartenenza di un elemento individuale a un gruppo o collezione. Ad esempio un "albero" è membro di una "foresta".
- *Substance-Meronym* (Materiale - Sostanza). Riguarda la materia prima o il materiale costitutivo con cui è fatto un oggetto. Ad esempio il "legno" è la sostanza di un "tavolo".
#esempio(title: "Struttura di un albero")[
#figure(
image("images/meronimia.png", width: 70%),
caption: [Esempi di meronimia]
)
]
==== Differenze Formali tra le relazioni.
Analizziamo le differenze fra le relazioni di iperonimia/iponimia rispetto a quelle di meronimia/olonimia. Le relazioni di iperonimia/iponimia sono delle relazioni tassonomiche, sono transitive e godono della proprietà di ereditarietà. Le relazioni di meronimia indicano una relazione compositiva, la transitività è limitata, non c'è ereditarietà ed esiste una dipendenza strutturale.
==== Applicazioni nel Natural Language Processing
Le relazioni semantiche sono fondamentali per numerose applicazioni di elaborazione del linguaggio naturale e rappresentazione della conoscenza. Sono importanti per i seguenti motivi.
- *Disambiguazione del senso*. Le gerarchie aiutano a risolvere l'ambiguità lessicale attraverso vincoli semantici.
- *Espansione di Query*. Gli iperonimi e iponimi migliorano il recupero dell'informazione.
- *Inferenza Semantica*. Le relazioni permettono di dedurre proprietà implicite e inferenze logiche.
- *Similarity Semantica*. La distanza nella gerarchia quantifica la similarità concettuale.
= Relevance Feedback
Il relevance feedback è il feedback dell'utente sulla rilevanza dei documenti sul set iniziale dei risultati. Il processo di relevance feedback può essere scomposto nelle seguenti fasi.
+ L'utente formula una query (breve e semplice).
+ L'utente marca alcuni risultati come rilevanti o non rilevanti.
+ Il sistema computa una miglior rappresentazione del bisogno informativo basandosi sul feedback ricevuto.
+ Questo processo può ripetersi una o più volte.
Può essere difficile formulare una buona query quando non si ha una buona conoscenza della collezione, per questo si itera il processo di relevance feedback. \
Il processo di modifica della query è comunemente riferito come:
- *relevance feedback*, quando l'utente fornisce informazioni su documenti rilevanti ad una data query, oppure come
- *query expansion* (_espansione della query_), quando l'informazione correlata alla query viene usata per espanderla.
Ci riferiamo ad entrambi come metodi per fornire feedback al sistema. Due approcci comuni dei metodi di feedback sono:
- *feedback esplicito* (_explicit feedback_), dove le informazioni per la riformulazione della query sono fornite direttamente dagli utenti;
- *feedback implicito* (_implicit feedback_), dove le informazioni per la riformulazione della query vengono derivate implicitamente dal sistema.
== Un concetto chiave: il centroide
Il *centroide* è il centro di una massa di un insieme di punti. Ricordiamo che i documenti vengono rappresentati come punti in uno spazio multi-dimensionale. \
Il centroide viene definito come segue:
$
arrow(u)(C) = (1)/(bar C bar)sum_(d in C)arrow(d)
$
dove $C$ è l'insieme dei documenti. Il centroide rappresenta il "documento medio". Il centroide per definizione non è normalizzato. \
Vediamo come si mettono insieme tutte queste informazioni da un punto di vista operazionale. Utilizziamo un algoritmo, detto *algoritmo di Rocchio*.
=== Algoritmo di Rocchio
Definiamo la terminologia riguardante il processo di una data query $q$, come segue:
- $D_r$ è l'insieme dei documenti rilevanti tra i documenti ritrovati;
- $N_r$ è la cardinalità dell'insieme $D_r$;
- $D_n$ è l'insieme dei documenti non rilevanti tra i documenti ritrovati;
- $N_n$ è la cardinalità dell'insieme $D_n$
- $C_r$ è l'insieme dei documenti rilevanti tra tutti i documenti nella collezione;
- $N$ è il numero di documenti nella collezione
- $alpha, beta, gamma$ sono delle costanti di accordatura.
L'algoritmo di rocchio usa il modello a spazio vettoriale per scegliere una query sul feedback di rilevanza. L'algoritmo cerca di separare i documenti rilevanti da quelli non rilevanti, la soluzione è la seguente:
$
arrow(q)_(o p t) = 1/(bar C_r bar)sum_(arrow(d)_j in C_r)arrow(d)_j - 1/(N - bar C_r bar)sum_(arrow(d)_j in.not C_r)arrow(d)_j
$
ove $arrow(q)_(o p t)$ è il vettore della query ottimale. \
Il problema è che non conosciamo veramente l'insieme dei documenti rilevanti $C_r$. \
L'insieme $C_r$ non è noto a priori. Per risolvere questo problema, possiamo formulare una query iniziale e cambiare incrementalmente il vettore di query iniziale. \
Pertanto, l'algoritmo cambia nel seguente modo:
$
arrow(q)_m = alpha arrow(q)_0 + (beta) / N_r sum_(arrow(d)_j in D_r)arrow(d)_j - (gamma)/(N_n)sum_(arrow(d)_j in D_n) arrow(d)_j
$
ove
- $D_r$ è l'insieme dei vettori dei documenti rilevanti noti
- $D_n$ è l'insieme dei vettori dei documenti irrilevanti noti
- $q_m$ è il vettore della query modificato;
- $q_0$ è il vettore della query iniziale;
- $alpha, beta, gamma$ sono i pesi che possono essere scelti a mano oppure possono essere impostati empiricamente.
La nuova query avanza verso i documenti rilevanti e si allontana dai documenti irrilevanti.
#figure(
image("images/rocchio.png", width: 70%),
caption: [Applicazione dell'algoritmo di Rocchio]
)
Ci sono alcune cose che bisogna notare. Ci deve essere un buon tradeoff tra $alpha$, $beta$ e $gamma$ in quanto se abbiamo tanti documenti valutati, vogliamo una $beta$ e una $gamma$ più alti. Alcuni pesi nel vettore della query possono essere negativi, anche se vengono ignorati e vengono impostati a 0. \
Un feedback positivo è più importante di uno negativo, anche se molti sistemi consentono solo l'uso di feedback positivi. \
Il feedback può migliorare la precisione.
=== Problemi del relevance feedback
I problemi del relevance feedback sono i seguenti.
+ *Inefficienza della query lunghe*.
	Query molto lunghe sono inefficienti per i motori di information retrieval per diversi motivi citati di seguito.
	- Comportano tempi di risposta elevanti per l'utente.
	- Rappresentano un costo computazionale elevato per il sistema di recupero.
	Per questo si ricorre ad una soluzione parziale: si ricalcola il peso soltanto di alcuni termini prominenti, ad esempio limitandosi ai primi 20 in base alla frequenza dei termini.
+ *Riluttanza degli utenti*: gli utenti sono spesso riluttanti a fornire un feedback esplicito.
+ *Difficoltà di interpretazione*: dopo aver applicato il relevance feedback, risulta spesso più complesso comprendere il motivo per cui uno specifico documento sia stato recuperato.
+ *Evoluzione del bisogno informativo*: i bisogni informativi possono cambiare durante l'interazione con il sistema.
== Valutazione delle strategie di relevance feedback
- _Metriche e grafici_:
	- Utilizzare la query iniziale $q_0$ per calcolare il grafico di precisione e copertura.
	- Utilizzare la query modificata $q_m$ per calcolare il grafico di precisione e copertura.
+ Metodo 1: *Valutazione su tutti i documenti della collezione*
	- Mostra miglioramenti spettacolari, ma si tratta di una forma di "imbroglio"
	- I documenti già noti come rilevanti ottengono posizioni più elevate nel ranking.
	- La valutazione deve essere effettuata rispetto a documenti non ancora visti dall'utente
+ Metodo 2: Uso della collezione residua (tutti i documenti meno quelli valutati come rilevanti)
	- Le metriche risultano solitamente inferiori rispetto a quelle della query originale.
	- Rappresenta una valutazione più realistica.
	- Consente di confrontare in modo valido le prestazioni relative.
- _Riscontro empirico_: un solo ciclo di feedback di rilevanza risulta spesso molto utile, mentre un secondo ciclo offre talvolta solo benefici marginali.
Il metodo più soddisfacente è quello di utilizzare due collezioni, ognuna con la propria valutazione di rilevanza:
- $q_0$ e il feedback dell'utente vengono usati sulla prima collezione;
- $q_m$ viene eseguita sulla seconda collezione e viene valutata.
Una vera valutazione dell'utilità deve confrontare i metodi a parità di tempo impiegato o a parità di sforzo richiesto dall'utente. Un'alternativa comune al feedback di rilevanza consiste nel permettere all'utente di revisionare e inviare nuovamente la query. Gli utenti potrebbero preferire la revisione e il reinvio della query piuttosto che dover giudicare manualmente la rilevanza dei singoli documenti. \
Non esistono prove evidenti che il feedback di rilevanza rappresenti l'impiego migliore del tempo dell'utente. \
Alcuni motori di ricerca offrono funzionalità di pagine simili o correlate, che costituisce una forma elementare di feedback di rilevanza. Ad esempio Google è basato sul link. Altri motori di ricerca non implementano questa opzione perchè risulta complessa da spiegare all'utente medio, come ad esempio AlltheWeb. \
Il motore di ricerca Excite, invece, integrava un vero e proprio sistema di rilevanza, ma è stato successivamente abbandonato a causa dello scarso utilizzo.
=== Feedback di pseudo-rilevanza
Il feedback di pseudo-rilevanza automatizza la parte manuale del feedback di rilevanza autentico. L'algoritmo di pseudo-rilevanza è basato sui seguenti passi.
+ Recupera un elenco ordinato di risultati per la query dell'utente.
+ Assume che i primi $k$ documenti siano rilevanti.
+ Esegue il feedback di rilevanza (ad esempio, adottando l'algoritmo di Rocchio).
In media questo algoritmo funziona molto bene ma può fallire drasticamente per alcune query, ad esempio se i primi risultati di una ricerca riguardano tutti un sottoargomento specifico. Diverse iterazioni possono causare la deriva della query e ci si chiede il perchè.
=== Relevance feedback indiretto
Il feedback di rilevanza indiretto assegna un punteggio più alto a documenti che gli utenti osservano più spesso. I link su cui si fa clic sono considerati presumibilmente rilevanti e questa assunzione si basa sul fatto che i sommari visualizzati siano validi, ecc. \
Questo tipo di feedback non è necessariamente specifico per un singolo utente o per una specifica query. Questo aspetto rientra nell'area generale del _clickstream mining_. \
Oggigiorno questo processo viene gestito come parte integrante del ranking basato sull'apprendimento automatico.
== Espansione della query
Nel feedback di rilevanza, gli utenti forniscono input aggiuntivi sui documenti, che vengono usati per riassegnare un peso ai termini della query per quei documenti. Nell'*espansione della query*, l'utente fornisce input aggiuntivi (se è un buon termine o un cattivo termine) su *parole o frasi*.\
Un esempio sono le cosiddete _search images_ presenti su google:
#figure(
image("images/search_images.png", width: 70%),
)
Le ricerche correlate, come mostrate nella figura soprastante, sono tecniche di *query assist*. Il processo di query assist viene generalmente effettuato tramite l'analisi dei log delle query e questo processo raccomanda query frequenti e recenti che contengono la stringa parziale digitata dall'utente. Questo viene trattato come un problema di ordinamento in cui ciascuna query precedente è vista come un documento, ordinando per rango quelle che corrispondono alla stringa parziale. \
Per ampliare la query dell'utente si possono adottare diverse tecniche.
- *Thesaurus manuale*. Ad esempio, in _MedLine_ per il termine *physician* i sinonimi sono: _doc, doctor, MD, medico, ecc._
	Il thesaurus può riguardare query correlate anziché limitarsi ai soli sinonimi.
- *Analisi globale*: di natura statica, basata sull'interezza dei documenti nella collezione. Solitamente viene applicato il processo di thesaurus derivato in modo automatico e vengono applicate statistiche di co-occorrenza. Alternativamente, si possono effettuare perfezionamenti basato sul query log mining che è l'approccio comune usato sul Web.
- *Analisi locale*: di natura dinamica. Vengono analizzati i documenti inclusi nell'insieme dei risultati.
=== Espansione della query basato su thesaurus
Per ogni termine $t$ in una query, si espande quella query con sinonimi e parole correlate prese dal thesaurus, ad esempio:
$
"feline" -> "feline cat"
$
Questo approccio incrementa generalmente la copertura ed è ampiemente utilizzato in ambiti scientifici e ingegneristici. Tuttavia, presenta grossi svantaggi: ha un costo di produzione manuale molto elevato, richiede un aggiornamento costante per seguire l'evoluzione scientifica e rischia di abbassare drasticamente la precisione a causa dell'ambiguità dei termini. Ad esempio, espandere in modo improprio _interest rate_ può portare a risultati distorti come _interest rate floating value_. Per mitigare questo problema, i termini aggiunti vengono solitamente pesati meno rispetto a quelli originali.
= Valutazione dei Sistemi di Ritrovamento
Ci sono tanti modelli, algoritmi e sistemi di ritrovamento, ma dobbiamo capire quali siano i migliori. \
Dobbiamo capire quale sia il miglior componente per:
- funzione di ranking;
- selezione dei termini;
- pesatura dei termini.
È importante capire quanto in basso nella lista ordinata dei risultati un utente debba spingersi per trovare alcuni o tutti i documenti rilevanti.
== Difficoltà nel valutare sistemi di ritrovamento
L'efficacia di un sistema di ritrovamento è collegata alla rilevanza degli elementi ritrovati. La rilevanza, tipicamente, non è binaria ma è continua. Anche se fosse binaria, sarebbe difficile effettuare un giudizio. La rilevanza, da un punto di vista umano, è:
- *soggettiva*: dipende dal giudizio di uno specifico utente;
- *situazionale*: dipende dai bisogni attuali di un utente;
- *cognitiva*: dipende dalla percezione e dal comportamento umano;
- *dinamico*: ci sono cambiamenti nel corso del tempo;
- *contestuale*: influenzata dallo stato dell'utente, come mood, tempo disponibile, ecc.
=== Paradigma di Cranfield
La valutazione dei sistemi di ritrovamento è il risultato di un esperimento condotto al college di Cranfield da un bibliotecario, Cyrill Cleverdon. \
Le intuizioni tratte da questi esperimenti costituiscono ancora oggi la base fondamentale per la valutazione dei sistemi di ritrovamento. Cleverdon prese in considerazione un nuovo sistema di indicizzazione denominato _Uniterm_. Il sistema prevedeva l'analisi di 40.000 intestazioni di argomento, che portarono a 7.000 parole distinte. Successivamente, venne eseguito un test che consisteva nell'indicizzare manualmente 200 documenti utilizzando il sistema _Uniterm_, chiedendo poi di eseguire alcune query. \
Il cuore del *paradigma di Cranfield* risiede nell'utilizzo di una *collezione di riferimento di test*, composta strutturalmente da tre elementi fondamentali:
+ un insieme di documenti;
+ delle query;
+ dei relativi giudizi di rilevanza.
In questo contesto, il concetto di rilevanza viene intesto in senso stretto come _rilevanza tematica_, verificando se un documento contenga informazioni che vertono sullo stesso argomento della query. \
Questo impianto metodologico ha trovato concreta realizzazione nella nota collezione *Cranfield 2*, la quale raccoglieva 1400 articoli di ricerca in lingua inglese appartenenti ad un unico dominio accompagnati da 221 argomento o query di test. L'aspetto cruciale di questa metodologia è che l'utilizzo di una collezione di riferimento standardizzata permette di impiegare lo stesso identico set di documenti e query per valutare e confrontare diversi sistemi di ranking. Di conseguenza, l'uniformità di questa configurazione garantisce una valutazione rapida ed efficiente di nuove funzioni di ranking. \
All'interno del paradigma di Cranfield, la procedura operativa per la valutazione comparativa dei sistemi si sviluppa attraverso una sequenza logica strutturata in diverse fasi.
+ Vengono selezionati diversi sistemi di ritrovamento da confrontare.
+ Vengono utilizzati i sistemi scelti per produrre liste pesate dei documenti, dette _runs_, per ogni query.
+ Vengono calcolati l'efficacia di ogni strategia per ogni query nella collezione di test come la funzione di ritrovamento dei documenti ritrovati.
+ I punteggi ottenuti vengono mediati su tutte le query, calcolando l'efficacia globale del sistema o della strategia.
+ Vengono usati i punteggi del passo precedente per classificare i sistemi di ritrovamento tra loro
+ (opzionale, per determinare l'approccio migliore) Vengono eseguiti test statistici per determinare se le differenze tra il punteggio di efficacia per i sistemi e il loro punteggio  è rilevante.
==== Human Labeled Corpus (Test collection)
La costruzione di una collezione di test da parte di esseri umani richiede una metodologia rigorosa che parte da un corpus iniziale di documenti. Su questa base si raccolgono differenti bisogni informativi, i quali vanno tenuti distinti dalle semplice query, specifici per quel determinato corpus. Successivamente, uno o più esperti umani si occupano di etichettare in modo esaustivo i documenti rilevanti associati a ciascun bisogno informativo. Tale approccio si basa tipicamente su giudizi di rilevanza di tipo binario e comporta uno sforzo umano considerevole, in particolare quando si opera su corpus di grandi dimensioni.
== Benchmark standard di rilevanza
Nel panorama dell'Information Retrieval, per superare i limiti dei primi esperimenti e disporre di banchi di prova su larga scala, sono stati definiti dei *benchmark standard di rilevanza*. Il punto di riferimento fondamentale è costituito dalla *TREC, Text Retrieval Conference*, un grande sistema di test, forte di una collezione di un milione di documenti e di una serie annuale di workshop dedicati.\
Con l'espansione della rete, la necessità di valutare sistemi su scala Web ha portato allo sviluppo di corpus imponenti, tra cui la collezione *ClueWeb09*, che raccoglie più di un miliardo di pagine web in dieci lingue distribuite su vari domini. A competere figurano altre importanti collezioni, come:
- *ILST*
- *UCKS*
- *MEDLARS*
Oltre a corpus storici, nel panorama dei benchmark standard rientrano raccolte di documenti di riferimento come *Reuters*. All'interno di questi contesti vengono definiti specifici compiti di recupero, espressi talvolta sotto forma di query. Per effettuare la valutazione, esperti umani si occupano di etichettare ciascun documento rispetto a ogni query, distinguendolo in rilevante o non rilevante. Tale attività di giudizio viene condotta almeno su sottoinsiemi di documenti, mediante una tecnica nota come _pooling_, restituiti da alcuni sistemi per quella specifica query.
== Precisione e richiamo
Per valutare l'efficacia di un sistema di Information Retrieval, si fa affidamento a due metriche fondamentali: la *precisione* e la *copertura (recall)*. \
Questi parametri vengono definiti analizzando la relazione tra l'intera collezione di documenti, l'insiemi dei documenti realmente rilevanti per un dato bisogno informativo e l'insieme dei documenti effettivamente recuperati dal sistema. Attraverso una rappresentazione a insiemi o una matrice di contingenza, è possibile suddividere i risultati i documenti recuperati e rilevanti, recuperati ma irrilevanti, non recuperati ma rilevanti, e infine non recuperati e irrilevanti.
#figure(
image("images/rapp_insieme.png", width: 70%),
caption: [Insiemi di documenti rilevanti e non]
)
#figure(
image("images/mat_doc.png", width: 70%),
caption: [Matrice di contingenza]
)
La *precisione* misura l'esattezza dei risultati restituiti e si calcola nel seguente modo:
$
"precision" = ("Number of relevant documents retrieved") / ("Total number of documents retrieved")
$
In altre parole, indica quale percentuale dei risultati forniti sia effettivamente pertinente per l'utente. \
La *copertura* misura la completezza del processo di recupero e si determina nel seguente modo:
$
"recall" = ("Number of relevant documents retrieved") / ("Total number of relevant documents")
$
Tale metrica evidenzia la capacità del sistema di individuare quanta parte dell'informazione utile disponibile sia stata effettivamente portata alla luce. \
Trasformiamo la matrice di contingenza nel seguente modo:
#figure(
image("images/mat_doc2.png", width: 70%),
)
Calcoliamo la precisione e la copertura nel seguente modo:
$
"precision" = ("Number of relevant documents retrieved") / ("Total number of documents retrieved") = ("TP") / ("TP + FP")
$
$
"recall" = ("Number of relevant documents retrieved") / ("Total number of relevant documents") = ("TP") / ("TP + FN")
$
Approfondendo ulteriormente il concetto di *precisione* e *copertura*, possiamo definirli formalmente anche attraverso la probabilità condizionata e le specifiche capacità del sistema:
- Precisione:
	- Rappresenta la frazione di documenti recuperati che risulta effettivamente rilevante.
	- Corrisponde alla capacità del sistema di collocare i documenti più pertinenti ai vertici della graduatoria.
	- Dal punto di vista probabilistico, si esprime come la probabilità che un documento sia rilevante dato che è stato recuperato: $P("rilevante" bar "recuperato")$
- Copertura:
	- Rappresenta la frazione di documenti rilevanti che viene effettivamente recuperata dal sistema.
	- Riflette la capacità della ricerca di individuare *tutti* gli elementi pertinenti presenti all'interno del corpus.
	- Dal punto di vista probabilistico, si esprime come la probabilità che un documento sia stato recuperato dato che è rilevante: $P("recuperato" bar "rilevante")$
Analizzando il comportamento di precisione e copertura, sorge spontaneo chiedersi quale sia il livello di copertura di una query nel caso in cui venissero recuperati tutti i documenti della collezione. Adottando questa strategia estrema è possibile ottenere una copertura elevata, sebbene associata a una precisione molto bassa. \
La copertura costituisce una funzione non decrescente rispetto al numero di documenti recuperati. Questa proprietà si spiega osservando che, incrementando la quantità di documenti restituiti, se il documento aggiunto è rilevante aumentano i veri positivi e diminuiscono i falsi negativi, mentre se è irrilevante aumentano i falsi positivi e diminuiscono i veri negativi: in entrambi i casi, il rapporto che definisce la copertura non subisce diminuzioni. \
Per contro, in un sistema efficiente, la precisione tende tipicamente a diminuire all'aumentare del numero di documenti recuperati o dalla copertura stessa. Sebbene questo comportamento non rappresenti un teorema matematico rigoroso, gode di una fortissima e costante conferma empirica. \
La determinazione della copertura presenta notevoli difficoltà pratiche, principalmente perchè il numero totale di elementi rilevanti all'interno di un'intera collezione non è sempre disponibile. Per superare questo ostacolo e stimare tale valore, si ricorre solitamente a due approcci principali:
- *Campionamento del database*: si estrae un campione rappresentativo attraverso la base di dati e si effettuano giudizi di rilevanza su questi specifici elementi.
- *Aggregazioni di algoritmi multipli*: si applicano diversi algoritmi di recupero allo stesso database a fronte della medesima query, assumendo che l'insieme aggregato degli elementi rilevanti restituiti dai vari sistemi costituisca l'intero insieme di riferimento.
Il seguente grafo mette in relazione la copertura e la precisione ed evidenzia chiaramente il tradeoff tra queste due metriche.
#figure(
image("images/tradeoff.png", width: 70%),
caption: [Tradeoff tra precisione e copertura]
)
In uno scenario ideale, si vorrebbe raggiungere il punto in cui entrambe le metriche assumono valore massimo pari a 1. \
Tuttavia, nella realtà operativa i sistemi si muovono lungo una curva di compromesso:
- *Alta precisione e bassa copertura*: concentrandosi sui primi risultati, il sistema restituisce documenti rilevanti ma rischia di tralasciarne molti altri che potrebbero rivelarsi utili.
- *Alta copertura e bassa precisione*: cercando di includere la maggior parte dei documenti pertinenti (ad esempio espandendo il recupero), il sistema intercetta i documenti rilevanti ma finisce per includere una grande quantità di materiale irrilevante o "spazzatura" (junk).
=== Limiti nell'utilizzo della precisione e della copertura
L'utilizzo delle metriche di precisione e copertura comporta diverse difficoltà pratiche che è necessario considerare. Prima di tutto, per ottenere una valutazione significativa, è opportuno calcolare la media su sistemi estesi di query e grandi collezioni di documenti. Il processo richiede inoltre valutazioni umane della rilevanza, sebbene le persone non si rivelino sempre valutatrici affidabili. Un'ulteriore limitazione deriva dal fatto che tali valutazioni devono solitamente essere binarie, il che rende complessa l'eventuale gestione di giudizi più sfumati. \
Infine, i dati rischiano di risultare fortemente distorti dalla collezione e dalla paternità dei testi, con la conseguenza che i risultati ottenuti in un determinato dominio potrebbero non essere facilmente trasferibili a un altro.
== Accuratezza
Data una query, un sistema, detto *classifier* o _classificatore_, classifica ogni documento come _rilevante_ o _non rilevante_. L'*accuratezza* del classificatore è calcolata come segue:
$
"accuracy" = ("TP" + "TN") / ("TP" + "FP" + "TN" + "FN")
$
L'accuratezza è una misura di precisione comunemente usata nel lavoro del classificazione in machine learning, ma nell'ambito dell'Information Retrieval questa misura non è molto utile.
== Misura F1
La *misura F1* è una misura di efficacia che tiene conto sia della copertura e sia della precisione. Viene effettuata una media armonica tra copertura e precisione:
$
F = (2 P R) / (P + R) = 2 / ((1 / R) + (1/P))
$
Confrontandola con la media aritmetica, entrambi i valori devono essere alti affinchè la media armonica sia alta. \
La misura F1 è la generalizzazione della misura $F_beta$, ove $beta$ è un parametro che serve a dare più o meno peso a uno dei due parametri (precisione o copertura).
$
F_beta = ((1 + beta^2)(P R)) / ((beta^2 P) + R) = (1 + beta^2) / ((beta^2 / R) + (1 / P))
$
Analizziamo il comportamento di questa misura in base al valore di $beta$:
- $beta = 1$: uguale compromesso tra precisione e copertura ($F_beta = F$)
- $beta > 1$: la copertura ha più peso;
- $beta < 1$: la precisione ha più peso;
- $beta = 0$: $F_beta = P$
A completamento di questa misura di valutazione, viene spesso definita anche la misura $E$, la quale si calcola semplicemente come il complemento a uno della misura $F_beta$. $
E = 1 - F_beta
$
== Curva di precisione-copertura
Quando si passa alla *valutazione dei risultati ordinati*, l'approccio metodologico deve adattarsi alla natura della risposta fornita dal sistema. Un sistema di Information Retrieval può restituire un numero variabile di risultati, modificando il proprio comportamento oppure considerando differenti sottoinsiemi dei migliori documenti restituiti a vari livelli di copertura. Attraverso questa variazione sistematica, il valutatore è in grado di tracciare e produrre una curva di precisione-copertura. \
Consideriamo il seguente esempio.
#figure(
image("images/prec-rec.png", width: 70%),
)
ove 1000 rappresenta il numero di documenti rilevanti per la data query. \
La curva di precisione-copertura che ne deriva è la seguente.
#figure(
image("images/prec_rec_curve.png", width: 70%),
caption: [Curva di precisione-copertura]
)
Analizzare il grado di precisione-copertura relativo a una singola query non risulta particolarmente utile né significativo. Per ottenere una valutazione affidabile e complessiva delle prestazioni, è infatti necessario calcolare la media della performance estesa a un intero sistema di query. Tuttavia, questo processo di aggregazione fa emergere una questione tecnica rilevante: i calcoli di precisione e copertura restituiscono soltanto determinati punti discreti sul grafico. Di conseguenza, si pone il problema metodologico di stabilire come determinare i valori intermedi, ovvero come interpolare correttamente lo spazio compreso tra i diversi punti calcolati.
#esempio[
Consideriamo la seguente tabella:
#let rows = (
  (1, 588, true, $R = 1/6 = 0.167; quad P = 1/1 = 1$),
  (2, 589, true, $R = 2/6 = 0.333; quad P = 2/2 = 1$),
  (3, 576, false, none),
  (4, 590, true, $R = 3/6 = 0.5; quad P = 3/4 = 0.75$),
  (5, 986, false, none),
  (6, 592, true, $R = 4/6 = 0.667; quad P = 4/6 = 0.667$),
  (7, 984, false, none),
  (8, 988, false, none),
  (9, 578, false, none),
  (10, 985, false, none),
  (11, 103, false, none),
  (12, 591, false, none),
  (13, 772, true, $R = 5/6 = 0.833; quad P = 5/13 = 0.38$),
  (14, 990, false, none),
)

#table(
  columns: (auto, auto, auto, auto),
  align: center + horizon,
  inset: (x: 8pt, y: 5pt),
  // borders only around the first three columns; labels column has none
  stroke: (x, y) => if x < 3 { 0.5pt } else { none },
  table.header([*n*], [*doc \#*], [*relevant*], []),
  ..rows
    .map(r => (
      [#r.at(0)],
      [#r.at(1)],
      [#if r.at(2) [x]],
      table.cell(align: left, if r.at(3) != none { r.at(3) } else { [] }),
    ))
    .flatten(),
)
Consideriamo ora questa tabella:
#let rows = (
  (1, 588, true, $R = 1/6 = 0.167; quad P = 1/1 = 1$),
  (2, 576, false, none),
  (3, 589, true, $R = 2/6 = 0.333; quad P = 2/3 = 0.667$),
  (4, 342, false, none),
  (5, 590, true, $R = 3/6 = 0.5; quad P = 3/5 = 0.6$),
  (6, 717, false, none),
  (7, 984, false, none),
  (8, 772, true, $R = 4/6 = 0.667; quad P = 4/8 = 0.5$),
  (9, 321, true, $R = 5/6 = 0.833; quad P = 5/9 = 0.556$),
  (10, 498, false, none),
  (11, 113, false, none),
  (12, 628, false, none),
  (13, 772, false, none),
  (14, 592, true, $R = 6/6 = 1.0; quad P = 6/14 = 0.429$),
)

#table(
  columns: (auto, auto, auto, auto),
  align: center + horizon,
  inset: (x: 8pt, y: 5pt),
  // borders only around the first three columns; labels column has none
  stroke: (x, y) => if x < 3 { 0.5pt } else { none },
  table.header(
    [*n*], [*doc \#*], [*relevant*],
    table.cell(align: left)[
      Let total \# of relevant docs be = 6 \
      Check each new recall point:
    ],
  ),
  ..rows
    .map(r => (
      [#r.at(0)],
      [#r.at(1)],
      [#if r.at(2) [x]],
      table.cell(align: left, if r.at(3) != none { r.at(3) } else { [] }),
    ))
    .flatten(),
)
L'ultima tabella ha una precisione e una copertura migliore. Tuttavia, la prima tabella risulta preferibile, nonostante i valori di precisione e copertura siano inferiori, in quanto i documenti li posiziona meglio.
]
=== Interpolazione di una curva di precisione-copertura
Per risolvere il problema dell'interpolazione tra i punti discreti di un grafico di performance e consentire l'aggregazione dei dati tra query differenti, si ricorre all'interpolazione della curva di copertura e precisione. \
Il metodo standard consiste nell'interpolare un valore di precisione in corrispondenza di specifici livelli standard di copertura definiti nell'insieme $r_j in brace.l 0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0 brace.r$ dove $r_0 = 0.0$ e $r_(10) = 1.0$.\
Formalmente, la regola di interpolazione stabilisce che la precisione interpolata al $j$-esimo livello standard di copertura, indicata come $P(r_j)$, è definita come il valore massimo di precisione noto tra tutti i livelli di copertura superiori o uguali a $r_j$:
$
P(r_j) = max_(forall r bar r_j <= r)P(r)
$
#esempio[
Consideriamo la seguente curva:
#figure(
image("images/curva1.png", width: 70%)
)
dove i pallini bianchi rappresentano la prima query. Applicando la formula ho potuto calcolare gli 11 valori di precisione. Ad ogni valore di recall va preso il massimo valore di precisione. Man mano che si va avanti per forza di cose la curva scende verso il basso, non si può mai ottenere un salto, è una crescita costante o decrescente. La curva ad un certo punto va a 0, questo accade quando il sistema non ritrova tutti i documenti rilevanti. Se i documenti rilevanti vengono trovati allora la curva non andrà mai a 0. \
Consideriamo la seguente curva:
#figure(
image("images/curva2.png", width: 70%)
)
Rispetto alla prima curva, questa è peggiore perchè la prima presenta una precisione massima per più documenti rilevanti trovati.
]
Le curve di precisione-copertura sono una particolare forma di metrica che consentono di valutare la funzione di ranking.
== Precisione media
La precisione media calcola la media dei valori di precisione ottenuti in corrispondenza delle posizioni $p$ in cui viene effettivamente recuperato un documento rilevante. \
Formalmente, data una query per cui vengono recuperati $m$ documenti rilevanti, la precisione media si esprime come la media delle precisioni calcolate nei ranghi in cui compaiono i documenti pertinenti:
$
A P = (1) / (m)sum_(k=1)^m "Precision"(p = k)
$
=== MAP
Per estendere la valutazione delle prestazioni a un intero insieme di query, si introduce la *Mean Average Precision, MAP*, la quale si ottiene calcolando la media dei valori di precisione media registrati su un insieme complessivo di interrogazioni. \
Formalmente, considerando un totale di $n$ query all'interno del testo, dove ciascuna $j$-esima query è associata a un numero $m_j$ di documenti rilevanti, la formula della MAP aggrega le prestazioni su tutte le richieste effettuate:
$
"MAP" = 1 / n sum_(j=1)^n 1/(m_j)sum_(k=1)^(m_j)"Precision"(p = k)
$
In questo modo, la metrica riesce a sintetizzare in un unico valore complessivo e robusto l'efficacia dell'intero sistema di recupero, tenendo conto sia della qualità del ranking per le singole query sia del comportamento su molteplici bisogni informativi differenti. \
Nonostante la MAP rappresenti una metrica solida e ampiamente diffusa, essa presenta intrinseci limiti strutturali che ne evidenziano l'insufficienza in determinati contesti di valutazione. Il problema fondamentale risiede nel fatto che la media aritmetica tende a mascherare le variazioni di performance sulle singole query.
Consideriamo il seguente esempio:
#align(center)[
#table(
  columns: (auto, auto, auto),
  align: (left, center, center),
  stroke: none,
  inset: (x: 10pt, y: 6pt),
  [], [IRS1], [IRS2],
  [Q1], [0.02], [0.06],
  [Q2], [0.4], [0.3],
  [Q3], [0.3], [0.3],
  [Q4], [0.18], [0.24],
  [MAP], [0.225], [0.225],
)
]
Nonostante le differenze puntuali nei risultati delle singole interrogazioni, se si calcola la media aritmetica di entrambi i sistemi si ottiene esattamente lo stesso identico punteggio di MAP pari a 0.225. \
Questo limite dimostra che la MAP può restituire valutazioni globali identiche per sistemi che si comportano in modo diverso sulle singole query, occultando le difficoltà specifiche incontrate dal sistema su determinati bisogni informativi e giustificando la necessità di metriche complementari come la *GMAP*.
=== GMAP
Per ovviare ai limiti della media aritmetica utilizzata nella MAP, si introduce la *Geometric Mean Average Precision, GMAP*. Questa metrica si calcola utilizzando la media geometrica dei valori di precisione media associato alle diverse query. \
Dal punto di vista matematico e operativo, la GMAP presenta caratteristiche peculiari:
- gli incrementi nei valori più bassi esercitano un impatto molto più forte sul valore finale, poiché la formula si basa su un prodotto di valori anziché su una somma.
- Risulta ideale per testare i sistemi in presenza di query difficili, ovvero quelle situazioni in cui viene recuperato un numero esiguo di documenti rilevanti.
$
"GMAP" = root(n, product_n "AP"_n)
$
Consideriamo il seguente esempio:
#align(center)[
  #table(
    columns: (auto, auto, auto),
    align: (left, center, center),
    stroke: none,
    inset: (x: 10pt, y: 6pt),
    [], [IRS1], [IRS2],
    [Q1], [0.02], [0.06],
    [Q2], [0.4], [0.3],
    [Q3], [0.3], [0.3],
    [Q4], [0.18], [0.24],
    [MAP], [0.225], [0.225],
    [GMAP], [0.144], [0.19],
  )
]
Riprendendo il confronto tra i due sistemi di recupero ($"IRS"_1$ e $"IRS"_2$) precedentemente analizzati, l'utilizzo della *GMAP* (_Geometric Mean Average Precision_) permette di superare i limiti strutturali della media aritmetica della MAP. Sebbene entrambi i sistemi ottenessero lo stesso identico punteggio di MAP pari a $0.225$, l'applicazione della media geometrica riflette efficacemente le differenze di performance sulle singole query.

- Nel caso del sistema $"IRS"_1$, caratterizzato da valori di precisione media sulle singole query pari a $0.02$ ($"Q"_1$), $0.4$ ($"Q"_2$), $0.3$ ($"Q"_3$) e $0.18$ ($"Q"_4$), il calcolo della GMAP produce un valore complessivo pari a $0.144$.
- Per il sistema $"IRS"_2$, che presenta valori di $0.06$ ($"Q"_1$), $0.3$ ($"Q"_2$), $0.3$ ($"Q"_3$) e $0.24$ ($"Q"_4$), la GMAP risulta pari a $0.19$.

Questo confronto dimostra come la GMAP riesca a penalizzare maggiormente i sistemi che falliscono sulle query difficili --- dando un peso preponderante ai valori più bassi a causa della natura moltiplicativa della formula --- evidenziando così la superiorità complessiva del secondo sistema ($"IRS"_2$) in termini di robustezza e stabilità su tutte le interrogazioni.
== Precision\@k
Nonostante i grafici offrano una visualizzazione dettagliata, gli utenti e i valutatori richiedono spesso delle misure di sintesi immediate. Per rispondere a questa esigenza si ricorre alla precisione a un livello di recupero fisso, nota come *Precision\@k*. Questa metrica calcola la precisione considerando esclusivamente i primi $k$ risultati restituiti dal sistema (valori comunemente impiegati sono $k = 10$ oppure $k = 20$).\
L'utilizzo di questa misura presenta importanti vantaggi e svantaggi operativi:

- *Vantaggi:*
  - Si adatta in modo ottimale alla maggior parte dei contesti di ricerca sul Web, dove l'utente si aspetta di trovare buoni riscontri già nella prima o nelle prime due pagine di risultati.
  - Risulta utile per stimare un valore di taglio (_cutoff_) $k$.
- *Svantaggi:*
  - Si presta difficilmente al calcolo di medie affidabili e introduce la criticità di un parametro $k$ arbitrario.
  - Essendo una misura basata su insiemi (_set-based measure_), non effettua alcuna distinzione tra differenti ordinamenti interni a parità di documenti rilevanti recuperati.
  - La scelta del parametro $k$ può risultare fuorviante e condizionare l'affidabilità della valutazione; ad esempio, se $k = 10$ ma il numero totale di documenti rilevanti per quella query è pari a $5$, la metrica $"Precision@10"$ non potrà mai raggiungere il valore massimo di $1$, neppure nel caso di un sistema di IR perfetto. \
#esempio[
Consideriamo i seguenti sistemi:
#figure(
image("images/precisionk.png", width: 50%)
)
Bisogna capire quale tra $I R S_1$ ed $I R S_2$ sia migliore. Calcoliamo la copertura dei due sistemi:
$
"recall" = ("documenti rilevanti ritrovati")/("documenti totali rilevanti") \
"recall("I R S_1")" = 3/5 = "recall("I R S_2")"
$
Notiamo che la copertura dei sistemi è uguale, quindi non possiamo utilizzare questa metrica. Analizziamo la precisione:
$
"precision" = ("documenti rilevanti trovati")/("documenti totali ritrovati") \
"precision"(I R S_1) = 3/10 = "precision"(I R S_2)
$
La precisione è uguale per entrambi. Calcoliamo la precisione e la copertura per ogni posizione $p$ e otteniamo il seguente risultato:
#figure(
image("images/precisionk2.png", width: 70%),
)
Se la precisione di $I R S_1 > I R S_2$ allora anche la copertura sarà maggiore. Da questo possiamo costruire il grafico di copertura-precisione:
#figure(
image("images/precisionk3.png", width: 50%),
)
Quindi, si conclude che il sistema $I R S_1$, rappresentato dalla linea magenta, mantenga prestazioni complessivamente migliori rispetto a $I R S_2$, rappresentato dalla linea verde, poiché i suoi documenti rilevanti sono concentrati più in alto nella graduatoria.
]
== R-precision
Per ovviare ai limiti derivanti dalla scelta arbitraria di un parametro fisso $k$ come nella Precision\@k, si introduce la metrica della *R-precision*. Questa misura calcola la precisione esattamente alla $R$-esima posizione della graduatoria, dove $R$ rappresenta il numero totale di documenti rilevanti associati a quella specifica query.
\
Tra le sue caratteristiche principali si evidenziano:
- Un sistema ideale può raggiungere un punteggio massimo pari a $1.0$.
- La misura della R-precision risulta particolarmente utile per osservare il comportamento di un algoritmo a livello di singole query.
- I valori di R-precision possono essere mediati sull'intero insieme delle query per ottenere una valutazione complessiva del sistema.
Consideriamo il seguente esempio:
#align(center)[
  #table(
    columns: (auto, auto, auto),
    align: center + horizon,
    inset: (x: 8pt, y: 4pt),
    stroke: 0.5pt,
    table.header([*n*], [*doc \#*], [*relevant*]),
    [1], [588], [x],
    [2], [589], [x],
    [3], [576], [],
    [4], [590], [x],
    [5], [986], [],
    [6], [592], [x],
    table.hline(stroke: 1.5pt),
    [7], [984], [],
    [8], [988], [],
    [9], [578], [],
    [10], [985], [],
    [11], [103], [],
    [12], [591], [],
    [13], [772], [x],
    [14], [990], [],
  )
]
Analizzando la tabella dei risultati ordinati restituiti dal sistema:
- Nelle prime $R$ posizioni (cioè fino a $n = 6$), i documenti rilevanti contrassegnati dalla "x" si trovano alle posizioni $1$, $2$, $4$ e $6$.
- All'interno di questo cutoff pari a $6$, il sistema ha recuperato correttamente $4$ documenti rilevanti su un totale di $6$.
- Di conseguenza, la *R-precision* si calcola come il rapporto $4\/6$, ottenendo un valore pari a $0.67$.
== Mean Reciprocal Rank (MRR)
Per valutare l'efficacia dei motori di ricerca quando l'obiettivo principale è misurare la capacità di restituire documenti rilevanti ai primissimi ranghi della graduatoria, si introduce il concetto di *Mean Reciprocal Rank (MRR)*. In questo specifico contesto, la copertura non rappresenta una metrica adeguata, e ci si interroga se la Precision\@k sia effettivamente lo strumento ideale per rispondere a questa esigenza. \
Per soddisfare la necessità di una metrica più sensibile alla posizione del ranking, si introduce il concetto di *Reciprocal Rank, RR*, definito formalmente come il reciproco della posizione in cui viene recuperato il primo documento rilevante. \
La *Mean Reciprocal Rank* rappresenta la media dei valori di Reciprocal Rank calcolati su un intero insieme di query. \
La MRR viene calcolata come segue.
$
"MRR" = 1/(bar Q bar)sum_(i=1)^(bar Q bar) 1 / ("rank"_i)
$
ove $bar Q bar$ indica il numero totale di query nell'insieme di test e $"rank"_i$ rappresenta la posizione in cui compare il primo documento rilevante per la $i$-esima query. \
#esempio[
Consideriamo l'immagine proposta:
#figure(
image("images/mrr1.png", width: 50%)
)
Analizzando quest'immagine, possiamo osservare un ulteriore limite metodologico delle metriche basate su sistemi come la Precision\@k.
- Nel confronto tra i due sistemi $I R_1$ e $I R_2$, intuitivamente percepiamo che il sistema $I R_2$ risulta migliore, poiché posiziona i documenti rilevanti più in altro rispetto a $I R_1$
- Tuttavia, se calcoliamo la Precision\@5 considerando un taglio a $k = 5$, entrambi i sistemi ottengono lo stesso identico punteggio: $"Precision@5"(q, I R_2) = 2/5 = 0.4$ e $"Precision@5"(q, I R_1) = 2/5=0.4$.
Questo esempio dimostra chiaramente che metriche come la Precision\@k non fanno alcuna distinzione tra differenti ordinamenti interni dei risultati, fallendo nel cogliere la qualità del ranking quando il numero di elementi rilevanti all'interno della soglia è identica. \
Consideriamo ora la seguente immagine:
#figure(
image("images/mrr2.png", width: 50%),
)
L'immagine evidenzia come la metrica del Reciprocal Rank, RR, riesca a cogliere le differenze di ordinamento tra i due sistemi, superando i limiti visti in precedenza con la Precision\@k.
- Nel sistema $I R_2$, il primo documento rilevante compare subito alla prima posizione, restituendo un valore di $R R(q, I R_2) = 1/1 = 1$
- Nel sistema $I R_1$, invece, il primo documento rilevante compare soltanto alla quarta posizione, producendo un valore di $R R(q, I R_1) = 1 / 4 = 0.25$.
Questo dimostra che il sistema $I R_2$ è effettivamente migliore rispetto a $I R_1$ secondo questa metrica, poiché premia in modo sensibile la capacità di posizionare un risultato utile ai primissimi ranghi della graduatoria.
]
La MRR rappresenta una metrica ottimale nei casi in cui l'interesse primario sia focalizzato sul reperimento della *prima risposta corretta*. Tali contesti applicativi includono in particolare:
- I sistemi di Question-Answering (QA).
- Le ricerche di tipo navigazionale, ossia le interrogazioni rivolte ai motori di ricerca alla ricerca di siti specifici, tra cui le query basate su URL, le home-page query e le named-page query.
#esempio[
Consideriamo la seguente tabella:
#align(center)[
  #table(
    columns: (auto, auto, auto, auto, auto),
    align: (left + horizon, left + horizon, left + horizon, left + horizon, left + horizon),
    inset: (x: 10pt, y: 8pt),
    stroke: 0.5pt,
    table.header(
      table.cell(align: center + horizon)[Query],
      table.cell(align: center + horizon)[Results],
      table.cell(align: center + horizon)[Correct \ response],
      table.cell(align: center + horizon)[Rank],
      table.cell(align: center + horizon)[Reciprocal \ Rank],
    ),
    [cat], [catten, \ cati, *cats*], [cats], [3], [1/3],
    [torus], [torii, *tori*, \ toruses], [tori], [2], [1/2],
    [virus], [*viruses*, \ virii, viri], [viruses], [1], [1],
  )
]
Consideriamo un insieme di tre query all'interno della tabella:
- Per la query _cat_, la risposta corretta _cats_ compare alla terza posizione nella lista dei risultati, restituendo un valore di RR pari a $1/3$.
- Per la query _torus_, la risposta corretta _tori_ si trova alla seconda posizione, generando un valore di RR pari a $1/2$.
- Per la query _virus_, la risposta corretta _viruses_ appare direttamente al primo posto ottenendo un valore di $RR$ pari a 1.
Mediando i valori ottenuti per la tre query, il calcolo della MRR risulta pari a
$
(1 / 3 + 1 / 2 + 1)/3 = 11/18 approx 0.61
$
]
== Rilevanza valutata (Non-Binario)
Finora abbiamo esaminato metriche basate su valutazioni di tipo rigorosamente binario, le quali presentano importanti limiti operativi:
- *Limiti del giudizio binario*: la precisione e la copertura tradizionali permettono unicamente valutazioni di tipo binario. Nella realtà dei fatti, però, i documenti sono raramente del tutto pertinenti o totalmente estranei a una query.
- *Perdita di sfumature*: di conseguenza, il sistema binario non offre alcuna distinzione pratica tra documenti altamente rilevanti e documenti blandamente o parzialmente rilevanti.
Per superare questi limiti, si adotta l'utilizzo di *metriche di rilevanza graduata*, che forniscono:
- *Giudizi multi-livello*: vengono integrate fonti di giudizio basate su scale di valutazione estese, come ad esempio scale Likert a 5 punti.
- *Categorie multiple*: ciascun documento non è più confinato a una scelta secca, ma viene giudicato lungo una scala a categorie multiple, distinguendo chiaramente tra livelli come _altamente rilevante_, _parzialmente rilevante_ o _non rilevante_.
Questo approccio consente di modellare in modo molto più accurato la realtà utile dei risultati restituiti dai sistemi di ricerca rispetto alle reali esigenze informative degli utenti.
=== Discounted Cumulative Gain (DCG)
Per superare i limiti delle valutazioni binarie e sfruttare i giudizi di rilevanza graduata che abbiamo appena introdotto, si ricorre al *Discounted Cumulative Gain (DCG)*. Questa metrica combina in modo efficace le valutazioni di rilevanza graduata. \
L'ideazione del DCG si fonda su due osservazioni fondamentali quando si esaminano i risultati di una query:
- i documenti *altamente rilevanti* sono molto più utili rispetto a quelli blandamente o marginalmente rilevanti;
- più è bassa la posizione in graduatoria di un documento rilevante, minore è la sua utilità per l'utente, poiché è statisticamente meno probabile che venga esaminato.
#esempio[
Per comprendere concretamente come applicare il DCG, consideriamo un esempio in cui i risultati delle query vengono valutati su una scala graduata da 0 a 3 (0 non rilevante e 3 fortemente rilevante). \
Supponiamo di avere due query, $q_1$ e $q_2$, per le quali i punteggi di rilevanza graduata assegnati ai documenti sono i seguenti:
- per la query $q_1$:
$
R_(q_1) = brace.l [d_3, 3], [d_5, 3], [d_9, 3], [d_(25), 2], [d_(39), 2], [d_(44), 2], [d_(56), 1], [d_(71), 1], [d_(89), 1], [d_(123), 1] brace.r
$
- Per la query $q_2$:
$
R_(q_2) = brace.l [d_3, 3], [d_(56), 2], [d_(129), 1] brace.r
$
Ciò significa che, ad esempio, mentre il documento $d_3$ risulta altamente rilevante per la query $q_1$, il documento $d_(56)$ viene classificato come blandamente rilevante. Questo sistema a più livelli permette di superare la rigidità della classificazione binaria e di riflettere con maggiore precisione il reale grado di soddisfazione dell'utente.
]
==== Vettore di guadagno
A partire dai giudizi di rilevanza, analizziamo come valutare i risultati di un nuovo algoritmo di ranking introducendo il concetto di *vettore di guadagno G*. \
Gli specialisti assegnano un punteggio di rilevanza graduata ai primi 10-20 risultati restituiti per una determinata query: questa lista ordinata di punteggi prende il nome di *Gain Vector G*. \
#esempio[
Consideriamo i primi 15 documenti delle graduatoria prodotta per le query $q_1$ e $q_2$, i rispettivi vettori di guadagno vengono espressi in forma di sequenza numerica:
$
G_1 = (1, 0, 1, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 3) \
G_2 = (0, 0, 2, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 3)
$
Questo vettore rappresenta la base numerica essenziale su cui si applcia successivamente il fattore di sconto basato sulla posizione per calcolare il valore effettivo del *Discounted Cumulative Gain (DCG)*.
] <es:gain_vector>
==== Cumulative Gain
Sommando progressivamente i punteggi di rilevanza graduata fino a un qualsiasi punto della graduatoria, si ottiene direttamente il guadagno cumulativo, il *cumulated gain CG*. \
#esempio[
Proseguendo l'*@es:gain_vector*, sommiamo progressivamente sui vettori di guadagno e otteniamo i vettori di guadagno cumulato per le due query:
$
C G_1 = (1, 1, 2, 2, 2, 5, 5, 5, 5, 7, 7, 7, 7, 7, 10) \
C G_2 = (0, 0, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 6)
$
] <es:cumulative_gain_vector>
Tuttavia, il semplice guadagno cumulato non tiene ancora conto della posizione in cui compaiono i documenti. Per risolvere questo limite, il passo successivo consisterà nell'introdurre il fattore di sconto, arrivando così alla formula completa del DCG. \
In termini formali, definiamo:
$
C G_j[i] = cases(
G_j[1] & "se" i = 1,
G_j[i] + C G_j[i - 1] & "altrimenti"
)
$
ove $C G_j[i]$ è il guadagno cumulato all'$i$-esima posizione del ranking per la query $q_j$.
==== Fattore di sconto
Viene introdotto un *fattore di sconto, _discount factor D_*, che riduce l'impatto del guadagno man mano che si sposta verso il basso nella graduatoria. \
Un semplice fattore di sconto comunemente adottato consiste nell'utilizzare il *logaritmo della posizione di ranking*. \
Se consideriamo i logaritmi in base 2, questo fattore di sconto sarà pari a $log_2(2)$ alla posizione 2, $log_2(3)$ alla posizione 3, e così via. \
Infine, dividendo il guadagno per il corrispondente fattore di sconto lungo la posizione, si ottiene la formula definita del *Discounted Cumulative Gain (DCG)*. \
In termini formali:
$
D C G_j[i] = cases(
G_j[1] & "se" i = 1,
(G_j[i])/(log_2(i)) + D C G_j[i - 1] & "altrimenti"
)
$
ove $D C G_j[i]$ è il DCG all'$i$-esima posizione della graduatoria per la query $q_j$.
#esempio[
Proseguendo l'*@es:cumulative_gain_vector*, otteniamo i seguenti vettori DCG:
$
D C G_1 = (1, 1, 1.6, 1.6, 1.6, 2.8, 2.8, 2.8, 2.8, 2.8, 3.4, 3.4, 3.4, 3.4, 4.2) \
D C G_2 = (0, 0, 1.3, 1.3, 1.3, 1.3, 1.3, 1.6, 1.6, 1.6, 1.6, 1.6, 1.6, 1.6, 2.4)
$
]
Facciamo delle considerazioni chiave sul DCG.
- *Riduzione dell'impatto sul fondo della classifica*: i guadagni cumulati scontati risentono molto meno dei documenti rilevanti sitauti verso la fine del ranking, poiché è la divisione per il logaritmo della posizione ne riduce drasticamente il peso.
- *Controllo della penalizzazione*: adottando logaritmi in basi inferiori è possibile accentuare ulteriormente il fattore di sconto, rendendo la metrica ancora più severa nei confronti dei risultati posizionati in basso.

==== Curve DCG
Per produrre curve di CG e DCG complessive su un set di test, è necessario calcolare la media dei valori ottenuti sull'intero insieme delle query. \
Dato un insieme di $N_q$ query, la media del guadagno cumulato, $overline(C G)[i]$, e del guadagno cumulato scontato, $overline(D C G)[i]$, per ciascuna posizione $i$ della graduatoria viene calcolata sommando i rispettivi valori di tutte le query e dividendoli per il numero totale $N_q$:
$
overline(C G)[i] = sum_(j=i)^(N_q) (C G_j[i])/(N_q) \
overline(D C G)[i] = sum_(j=1)^(N_q)(D C G_j[i])/(N_q)
$
Questi valori medi aggregati permettono di tracciare grafici di performance uniformi, consentendo di confrontare in modo solido l'efficacia media di differenti algoritmi di ranking su un'intera collezione di interrogazioni.
#figure(
image("images/dcg.png", width: 70%)
)
=== Normalized DCG
==== CG e DCG Ideali
A differenza di quanto avviene per la precisione e la copertura, che vengono calcolate in relazione all'insieme dei documenti rilevanti, i punteggi di CG e DCG visti finora non sono rapportati ad alcuna linea di base fissa. Questo limite implica che l'utilizzo diretto dei punteggi grezzi di CG e DCG può risultare fuorviante quando si cerca di confrontare direttamente due algoritmi di recupero differenti. \
Per ovviare a questo problema, la strategia standard nell'introdurre una linea di base da utilizzare come riferimento per la normalizzazione. \
Questa specifica linea di base è rappresentata proprio dalle metriche di *CG e DCG ideali*, che riflettono il rendimento massimo ottenibile ordinando perfettamente i documenti in base al loro grado di rilevanza. \
Proseguendo con la costruzione delle metriche ideali per la normalizzazione, definiamo il *vettore di guadagno ideale, IG*. \
Per una data query di test $q$, assumendo che le valutazioni di rilevanza espresse dagli specialisti abbiano prodotto $n_3$ documenti con punteggio 3, $n_2$ con punteggio 2, $n_1$ con punteggio 1 e $n_0$ con punteggio 0, il vettore _IG_ viene generato ordinando tutti i punteggi di rilevanza in *ordine decrescente*. La struttura generale assume la forma:
$
I G = (3, dots, 3, 2, dots, 2, 1, dots, 0, dots, 0)
$
#esempio[
Applicando questa regola alle nostre query di esempio, otteniamo i rispettivi vettori di guadagno ideale che rappresentano il limite massimo teorico di performance ottenibile ordinando perfettamente i documenti rilevanti in cima alla graduatoria:
$
I G_1 = (3, 3, 3, 2, 2, 2, 1, 1, 1, 1, 0, 0, 0, 0, 0) \
I G_2 = (3, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
$
]
Questo vettore ideale costituisce il riferimento fondamentale per calcolare successivamente il _Normalized Discounted Cumulative Gain (NDCG)_, permettendo di normalizzare le prestazioni reali di qualsiasi algoritmo di ranking rispetto al miglior risultato teorico possibile. \
==== Gain Cumulato Ideale e Gain Cumulato Scontato Ideale
Analizziamo come calcolare i vettori di *Gain Cumulato Ideale, ICG*, e di *Gain Cumulato Scontato Ideale, IDCG*, in modo del tutto analogo a quanto visto per i vettori standard. \
Analizziamo il calcolo dei vettori _ICG_. Sommando progressivamente i punteggi del vettore di guadagno ideale _IG_, si ottengono i valori massimi teorici cumulati per le query $q_1$ e $q_2$:
$
I C G_1 &= (3, 6, 9, 11, 13, 15, 17, 18, 19, 19, 19, 19, 19, 19) \
I C G_2 &= (3, 5, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6)
$
Analizziamo ora il calcolo dei vettori _IDCG_. Applicando il fattore di sconto basato sul logaritmo della posizione ai vettori ideali, si ottengono i vettori di _Ideal Discount Cumulative Gain, IDCG_.
$
I D C G_1 &= (3.0, 6.0, 7.9, 8.9, 9.8, 10.5, 10.9, 11.2, 11.5, 11.8, 11.8, 11.8, 11.8, 11.8, 11.8) \
I D C G_2 &= (3.0, 5.0, 5.6, 5.6, 5.6, 5.6, 5.6, 5.6, 5.6, 5.6, 5.6, 5.6, 5.6, 5.6, 5.6)
$
Questi vettori _IDCG_ rappresentano il punteggio massimo teorico ottenibile da un sistema ideale per le rispettive query e costituiscono la base di normalizzazione fondamentale per calcolare il punteggio normalizzato finale _NDCG_. \
Calcoliamo i punteggi medi di _ICG_ e _IDCG_ su un intero insieme di query di test. Analogamente a quanto visto per le curve standard, i punteggi medi del guadagno cumulato ideale, $overline(I C G)[i]$, e del guadagno cumulato scontato ideale, $overline(I D C G)[i]$, per ciascuna posizione $i$ si ottengono mediando i valori corrispondenti di tutte le $N_q$ query:
$
overline(I C G)[i] &= sum_(j=1)^(N_q)(I C G_j[i])/(N_q) \
overline(I D C G)[i] &= sum_(j=1)^(N_q) (I D C G_j[i])/(N_q)
$
==== DCG Normalizzato
Sfruttando le metriche ideali calcolate in precedenza per normalizzare i punteggi delle nostre query d'esempio $q_1$ e $q_2$, si ottengono i vettori normalizzati di guadagno cumulato _NCG_ e di guadagno cumulato scontato normalizzato _NDCG_.
$
N C G &= (0.17, 0.09, 0.27, 0.24, 0.21, 0.33, 0.32, 0.35, 0.33, 0.40, 0.40, 0.40, 0.40, 0.40, 0.64) \
N D C G &= (0.17, 0.09, 0.21, 0.20, 0.29, 0.25, 0.25, 0.26, 0.26, 0.29, 0.29, 0.29, 0.29, 0.29, 0.38)
$
L'area sottesa alle curve _NCG_ e _NDCG_ rappresenta direttamente la qualità complessiva dell'algoritmo di ranking. Più grande è l'area sottesa, migliori sono i risultati restituiti dal sistema. Di conseguenza, grazie a questa normalizzazione in scala, i valori ottenuti possono essere impiegati efficacemente per confrontare in modo rigoroso due distinti algoritmi di recupero dell'informazione. \
Possiamo definire formalmente _NCG_ e _NDCG_ come segue:
$
N C G[i] &= (C G[i]) / (I C G[i]) \
N D C G[i] &= (D C G[i]) / (I D C G[i])
$
Ogni valore di _NCG_ e _NDCG_ si trova nel range $[0, 1]$.
== Coefficienti di correlazione dei ranking
Sebbene precisione e copertura consentano di confrontare la rilevanza dei risultati prodotti da due funzioni di ranking differenti, esistono scenari applicativi in cui non è possibile misurare direttamente la rilevanza. \
In molti casi, l'obiettivo principale consiste nel determinare in che modo una funzione di ranking vari rispetto a una seconda funzione di cui conosciamo il comportamento. In queste circostanze, l'interesse si sposta interamente sul confronto dell'ordinamento relativo generato dai due diversi ranking. \
Per raggiungere questo scopo si utilizzano apposite funzioni statistiche denominate proprio *coefficienti di correlazione dei ranking*. \
Le caratteristiche principali di un coefficiente di correlazione $C(R_1, R_2)$, calcolato tra due diversi ordinamenti $R_1$ ed $R_2$ sono i seguenti.
- *Intervallo di valori*: il coefficiente oscilla sempre tra -1 ed 1.
- *Accordo perfetto*: se $C(R_1, R_2) = 1$ l'accordo tra i due ranking è perfetto, il che significa che le due graduatorie sono identiche.
- *Disaccordo perfetto*: Se $C(R_1, R_2) = -1$, il disaccordo è totale, ovvero i due ordinamenti risultano l'uno inverso dell'altro.
- *Indipendenza*: Se $C(R_1, R_2) = 0$, le due classifiche sono completamente indipendenti l'una dall'altra.
- *Trend di concordanza*: valori crescenti del coefficiente indicano un livello progressivamente maggiore di accordo e somiglianza tra i due ranking.
=== Coefficiente di Spearman
Il coefficiente di Spearman è probabilmente la metrica di correlazione dei ranking più utilizzata in assoluto. Si basa sul calcolo delle differenze tra le posizioni occupate da uno stesso documento all'interno di due diverse classifiche. \
Definiamo le seguenti variabili:
- sia $s_(1, j)$ la posizione di un documento $d_j$ nel primo ranking $R_1$
- sia $s_(2, j)$ la posizione dello stesso documento $d_j$ nel secondo ranking $R_2$.
Questo valore costituisce la base empirica per misurare quanto i due ordinamenti concordino o divergano in base allo scostamento di posizione dei singoli documenti.
#esempio[
Consideriamo il seguente risultato:
#let rows = (
  (123, 1, 2, "-1", 1),
  (84, 2, 3, "-1", 1),
  (56, 3, 1, "+2", 4),
  (6, 4, 5, "-1", 1),
  (8, 5, 4, "+1", 1),
  (9, 6, 7, "-1", 1),
  (511, 7, 8, "-1", 1),
  (129, 8, 10, "-2", 4),
  (187, 9, 6, "+3", 9),
  (25, 10, 9, "+1", 1),
)

#align(center)[
  #table(
    columns: 5,
    align: center + horizon,
    inset: (x: 12pt, y: 5pt),
    stroke: 0.5pt,
    table.header(
      [documents],
      [$s_(1,j)$],
      [$s_(2,j)$],
      [$s_(i,j) - s_(2,j)$],
      [$(s_(1,j) - s_(2,j))^2$],
    ),
    table.hline(stroke: 1.5pt),
    ..rows
      .map(r => (
        [$d_(#r.at(0))$],
        [#r.at(1)],
        [#r.at(2)],
        [#r.at(3)],
        [#r.at(4)],
      ))
      .flatten(),
    table.hline(stroke: 1.5pt),
    table.cell(colspan: 4)[Sum of Square Distances],
    [24],
  )
]
Per ciascun documento $d_j$ la tabella evidenzia:
- la posizione occupata nel primo ordinamento;
- la posizione occupata nel secondo ordinamento;
- la differenza di posizione tra i due ranking;
- il quadrato della differenza di posizione, che penalizza maggiormente gli scostamenti più ampi.
Sommando i valori al quadrato ottenuti per tutti e dieci i documenti, si calcola la *Sum of Square Distances*, che in questo esempio è pari a 24. \
Questo valore rappresenta l'input fondamentale per la formula matematica finale del coefficiente di Spearman, permettendo di quantificare in modo preciso il grado di correlazione (o discordanza) tra le due graduatorie.
]
Per produrre una valutazione quantitativa di questa correlazione, sommiamo i quadrati delle differenze di posizione per ciascuna coppia di ranking. \
Se consideriamo $K$ documenti classificati, il valore massimo possibile per la somma dei quadrati delle differenze di ranking è dato dalla formula:
$
(K times (K^2 - 1))/(3)
$
In caso di *accordo perfetto* tra le due graduatorie, la somma delle differenze sarebbe pari a 0. In caso di *totale disaccordo*, la somma delle differenze sarebbe pari al valore calcolato tramite la formula precedente. \
Analizziamo la frazione di normalizzazione che mette a rapporto lo scostamento osservato e il limite massimo teorico:
$
(sum_(j=1)^K (s_(1, j) - s_(2, j))^2)/((K times (K^2 - 1))/(3))
$
Il suo valore è 0 quando i due ranking si trovano in perfetto accordo (numeratore pari a 0). Il suo valore è pari a 1 quando i due ranking sono in totale disaccordo. \
Per mappare questo rapporto nell'intervallo standard dei coefficienti di correlazione, si applicano due passaggi algebrici:
+ moltiplicando la frazione per 2, l'intervallo dei valori si sposta nel range [0, +2]
+ sottraendo il risultato ottenuto da 1, il valore finale si sposta nell'intervallo definitivo $[-1, +1]$, definendo così la formula completa del coefficiente di Spearman. Analizziamo la formula definitiva e completa del *coefficiente di correlazione per ranghi di Spearman*:
$
S(R_1, R_2) = 1 - (6 times sum_(j=1)^K (s_(1, j) - s_(2, j))^2)/(K times (K^2 - 1))
$
ove $S(R_1, R_2)$ è il coefficiente di correlazione di Spearman e $K$ la dimensione dei set posizionati e confrontati.
=== Coefficiente Tau di Kendall
Spesso risulta difficile assegnare un'interpretazione operativa e immediata al coefficiente di Spearman. Una valida alternativa è rappresentata dall'utilizzo di un coefficiente dotato di un'interpretazione molto più naturale e intuitiva, il *coefficiente Tau di Kendall*.  \
Per comprendere la metrica, si considerano due documenti distinti, $d_j$ e $d_k$, e le rispettive posizioni all'interno dei due ordinamenti $R_1$ ed $R_2$. Si valutano le differenze di posizione per questa coppia di documenti in ciascun ranking, ovvero $s_(1, k) - s_(1, j)$ nel primo e $s_(2, k) - s_(2, j)$ nel secondo. Se queste differenze presentano lo *stesso segno*, significa che i due documenti mantengono lo stesso ordine relativo in entrambe le classifiche; di conseguenza, la coppia $[d_k, d_j]$ viene definita *concordante*. Se invece le differenze hanno segno diverso, significa che l'ordine relativo dei due documenti risulta invertito tra un ranking e l'altro; in questo caso, la coppia viene definita *discordante*.
#esempio[
Consideriamo i primi 5 documenti nei due ranking $R_1$ ed $R_2$:
#let rows = (
  (123, 1, 2, "-1"),
  (84, 2, 3, "-1"),
  (56, 3, 1, "+2"),
  (6, 4, 5, "-1"),
  (8, 5, 4, "+1"),
)

#align(center)[
  #table(
    columns: 4,
    align: center + horizon,
    inset: (x: 12pt, y: 5pt),
    stroke: 0.5pt,
    table.header(
      [documents],
      [$s_(1,j)$],
      [$s_(2,j)$],
      [$s_(i,j) - s_(2,j)$],
    ),
    table.hline(stroke: 1.5pt),
    ..rows
      .map(r => (
        [$d_(#r.at(0))$],
        [#r.at(1)],
        [#r.at(2)],
        [#r.at(3)],
      ))
      .flatten(),
  )
]
Tutte le possibili coppie ordinate di documenti che si possono formare a partire dal primo ranking sono:
$
  & [d_123, d_84], quad [d_123, d_56], quad [d_123, d_6], quad [d_123, d_8], \
  & [d_84, d_56], quad [d_84, d_6], quad [d_84, d_8], \
  & [d_56, d_6], quad [d_56, d_8], \
  & [d_6, d_8]
$
per un totale di $1/2 times 5 times 4$ di coppie ordinate. \
Per $R_2$, le coppie ordinate sono:
$
  & [d_56, d_123], quad [d_56, d_84], quad [d_56, d_8], quad [d_56, d_6], \
  & [d_123, d_84], quad [d_123, d_8], quad [d_123, d_6], \
  & [d_84, d_8], quad [d_84, d_6], \
  & [d_8, d_6]
$
Marchiamo con $C$ le coppie concordanti e con $D$ quelle discordanti. Per $R_1$ abbiamo:
$
  & C, D, C, C, \
  & D, C, C, \
  & C, C, \
  & D
$
Per $R_2$:
$
  & D, D, C, C, \
  & C, C, C, \
  & C, C, \
  & D
$
Ci sono un totale di 20 ($K(K - 1)$) coppie ordinate. Tra queste, 14 sono concordanti e 6 sono discordanti.
]
Il coefficiente Tau di Kendall è definito come:
$
tau(R_1, R_2) = P(R_1 = R_2) - P(R_1 != R_2)
$
Nel nostro esempio:
$
tau(R_1, R_2) = 14/20 - 6/20 = 0.4
$
Analizziamo la formulazione probabilistica e la formula definitiva per il calcolo dell'indice Definiamo le componenti di coppia:
- $Delta(R_1, R_2)$ rappresenta il numero di *coppie di documenti discordanti* tra i ranking.
- $K(K-1) - Delta(R_1, R_2)$ rappresenta il numero di *coppie di documenti concordanti* nei due ranking.
La probabilità $P(R_1 = R_2)$ esprime la proporzione di coppie concordanti sul totale delle coppie ordinate $K(K-1)$.
$
P(R_1 = R_2) = (K(K-1)-Delta(R_1, R_2))/(K(K-1))
$
La probabilità complementare $P(R_1 != R_2)$ esprime la proporzione di coppie discordanti:
$
P(R_1 != R_2) = (Delta(R_1, R_2))/(K(K-1))
$
Combinando queste proporzioni e normalizzando il risultato per mappare i valori nell'intervallo $[-1, +1]$, si ottiene l'espressione conclusiva:
$
tau(R_1, R_2) = 1 - (2 times Delta(R_1, R_2))/(K(K-1))
$
= Link analysis e PageRank
L'*idea centrale* è che una pagina web è considerata più importante se riceve un numero maggiore di link. La domanda chiave iniziale distingue tra link in entrata e link in uscita. \
Considerando i link in entrata alla stregua di voti di preferenza, si osserva che un sito come `www.stanford.edu` vanta ben 23.400 link in entrata, mentre un sito meno noto come `www.joe-schmoe.com` ne possiede appena 1. Ci si chiede quindi se tutti i link in entrata abbiano lo stesso peso. La risposta logica è che i *link provenienti da pagine importanti contano di più*. Questo principio introduce una definizione circolare e *ricorsiva*, poiché l'importanza di una pagina dipende dall'importanza delle pagine che la linkano, ponendo le basi per algoritmi iterativi celebri come il PageRank.
== Semplice formulazione ricorsiva
Il voto espresso da ciascun link è direttamente proporzionale all'importanza della pagina sorgente da cui parte. Se una pagina $j$ ha un livello di importanza $r_j$ e possiede $n$ link in uscita, ciascuno di questi link trasmette un valore di voto pari a $r_j / n$. L'importanza complessiva di una pagina $j$ è data esattamente dalla somma dei voti ricevuti attraverso tutti i suoi link in entrata.
#esempio[
Consideriamo il seguente schema:
#figure(
image("images/page_rank.png", width: 50%)
)
Se la pagina $j$ riceve link da pagine come $i$ (che ha 3 link in uscita e importanza $r_i$) e $k$ (che ha 4 link in uscita e importanza $r_k$), la sua importanza si calcola come:
$
r_j = r_i / 3 + r_k / 4
$
]
== Modello di Flusso di PageRank
I principi chiave di questo modello sono i seguenti:
- un voto proveniente da una pagina importante vale di più;
- una pagina è importante se è puntata da altre pagine importanti
Viene definito un punteggio di importanza _rank_ $r_j$ per ciascuna pagina $j$. La formula generale che esprime questo flusso ricorsivo è:
$
r_j = sum_(i arrow j)r_i/d_i
$
dove $d_i$ rappresenta il grado di uscita, ovvero il numero totale di link uscenti dalla pagina sorgente $i$.
#esempio[
Consideriamo il seguente schema:
#figure(
image("images/page_rank2.png", width: 20%)
)
Le equazioni di flusso sono:
$
r_y &= r_y / 2 + r_a / 2 \
r_a &= r_y / 2 + r_m \
r_m &= r_a / 2
$
Quindi si ottiene un sistema composto da 3 equazioni e 3 incognite senza termini noti. Questo comporta l'assenza di un'unica soluzione determinata. Tutte le possibili soluzioni sono equivalenti tra loro a meno di un fattore di scala. Per imporre un'unica soluzione valida, si aggiunge il vincolo di normalizzazione secondo cui la somma dei ranghi deve essere pari a 1:
$
r_y + r_a + r_m = 1
$
] <es:page_rank>
Il metodo di eliminazione di Gauss funziona bene per esempi di piccole dimensioni, ma risulta inefficiente e inadeguato per grafi di grandi dimensioni paragonabili all'intero Web. Per questo motivo, si rende necessaria una formulazione matematica rinnovata, basata sul calcolo matriciale e su metodi iterativi (come le catene di Markov e il metodo delle potenze).
=== Matrice di adiacenza stocastica
Data una pagina $i$ che possiede $d_i$ link in uscita, la matrice viene definita in questo modo:
- se esiste un link dalla pagina $i$ alla pagina $j$ ($i arrow j$), l'elemento della matrice $M_(j i)$ è pari a $1/d_i$.
- altrimenti, se non c'è alcun collegamento diretto, l'elemento $M_(j i) = 0$
Per costruzione, $M$ è una *matrice stocastica per colonne*, il che significa che la somma degli elementi di ciascuna colonna è rigorosamente pari a 1, riflettendo la conservazione del "flusso" di voti tra le pagine del web.
#esempio[
Continuando l'*@es:page_rank* la matrice di adiacenza $M$ è la seguente:
#align(center)[
  #table(
    columns: (auto, 2.5em, 2.5em, 2.5em),
    rows: 2.5em,
    align: center + horizon,
    inset: 6pt,
    // borders only around the 3x3 inner grid, not around the labels
    stroke: (x, y) => if x >= 1 and y >= 1 { 0.5pt } else { none },
    [], [*y*], [*a*], [*m*],
    [*y*], [$1/2$], [$1/2$], [0],
    [*a*], [$1/2$], [0], [1],
    [*m*], [0], [$1/2$], [0],
  )
]
]
Definiamo il *vettore di rank r*, che è un vettore colonna che contiene un'entrata per ciascuna pagina del web:
- ciascun elemento $r_i$ rappresenta il punteggio d'importanza della pagina $i$
- vale il vincolo di normalizzazione globale per cui la somma di tutte le entrate del vettore è pari a 1.
Partendo dalle equazioni scalari in cui l'importanza $r_j$ di una pagina è data dalla somma dei contributi ricevuti dalle pagine entranti ($r_j = sum_(i arrow j)r_i/d_i$), il sistema può essere espresso elegantemente tramite il prodotto tra la matrice stocastica di adiacenza $M$ e il vettore di rank *r*.
$
bold(r) = M dot.c bold(r)
$
Analizziamo la *formulazione agli autovettori* (_eigenvector_). Poiché le equazioni di flusso possono essere scritte nella forma $bold(r) = M dot.c bold(r)$, il vettore di rank $bold(r)$ risulta essere un autovettore della matrice stocastica del web $M$. Più in dettaglio, $bold(r)$ è il primo autovettore associato all'autovalore $lambda = 1$. L'autovalore più grande di $M$ è proprio 1, poiché $M$ è una matrice stocastica per colonne. \
Grazie a questa impostazione è possibile calcolare il vettore $bold(r)$ in modo efficiente per grafi di grandi dimensioni utilizzando un algoritmo iterativo noto come *Power iteration* (_metodo delle potenze_).
#esempio[
Consideriamo il seguente schema:
#figure(
image("images/page_rank2.png", width: 20%)
)
Le equazioni di flusso sono:
$
r_y &= r_y / 2 + r_a / 2 \
r_a &= r_y / 2 + r_m \
r_m &= r_a / 2
$
La matrice di adiacenza stocastica è la seguente:
#align(center)[
  #table(
    columns: (auto, 2.5em, 2.5em, 2.5em),
    rows: 2.5em,
    align: center + horizon,
    inset: 6pt,
    // borders only around the 3x3 inner grid, not around the labels
    stroke: (x, y) => if x >= 1 and y >= 1 { 0.5pt } else { none },
    [], [*y*], [*a*], [*m*],
    [*y*], [½], [½], [0],
    [*a*], [½], [0], [1],
    [*m*], [0], [½], [0],
  )
]
Possiamo esprimere l'intero sistema nella forma compatta agli autovettori $bold(r) = M dot.c bold(r)$, per essere risolto tramite il metodo iterativo delle potenze.
$
  (mat(delim: #none, "y"; "a"; "m")) =
  (mat(delim: #none, 1/2, 1/2, 0; 1/2, 0, 1; 0, 1/2, 0))
  (mat(delim: #none, "y"; "a"; "m"))
$
]
=== Metodo delle potenze
Il *metodo delle potenze*, _power iteration_, è un algoritmo iterativo efficiente per determinare il vettore di importanza su grandi grafi. \
- *Modello di partenza*: grafo web composto da $N$ nodi (pagine) e archi (collegamenti ipertestuali).
- *Fase di inizializzazione*: si assegna un valore iniziale uniforme a tutte le pagine ponendo il vettore di rank iniziale $bold(r)^((0)) = [1 \/ N, dots, 1 \/ N]^T$
- *Processo iterativo*: ad ogni passo si aggiorna il vettore applicando la matrice di transizione, ovvero $bold(r)^((t + 1)) = M dot.c bold(r)^((t))$, che corrisponde alla forma scalare in cui il nuovo rank $r_j^((t + 1))$ si calcola sommando i contributi dei nodi collegati:
$
r_j^((t+1)) = sum_(i arrow j)(r_i^((t)))/(d_i)
$
$quad$ dove $d_i$ è il grado di uscita del nodo sorgente $i$.
- *Condizione d'arresto*: le iterazioni proseguono finchè la differenza tra due vettori successivi diventa inferiore a una soglia di tolleranza $epsilon$, misurata tipicamente tramite la norma $L_1(abs(bold(r)^((t+1)) - bold(r)^((t)))_1 < epsilon)$ o mediante altre norme vettoriali come quella euclidea.
#esempio[
Consideriamo il seguente schema:
#figure(
image("images/page_rank2.png", width: 20%)
)
Le equazioni di flusso sono:
$
r_y &= r_y / 2 + r_a / 2 \
r_a &= r_y / 2 + r_m \
r_m &= r_a / 2
$
La matrice di adiacenza stocastica è la seguente:
#align(center)[
  #table(
    columns: (auto, 2.5em, 2.5em, 2.5em),
    rows: 2.5em,
    align: center + horizon,
    inset: 6pt,
    // borders only around the 3x3 inner grid, not around the labels
    stroke: (x, y) => if x >= 1 and y >= 1 { 0.5pt } else { none },
    [], [*y*], [*a*], [*m*],
    [*y*], [½], [½], [0],
    [*a*], [½], [0], [1],
    [*m*], [0], [½], [0],
  )
]
Il metodo delle potenze prevede i seguenti passi:
+ Poni $r_j = 1 / N$
+ $r'_j = sum_(i arrow j) r_i / d_i$
+ $r = r'$
+ se non converge torna al passo 2.
#align(center)[
  #table(
    columns: 8,
    stroke: none,
    align: center + horizon,
    inset: (x: 9pt, y: 5pt),
    table.cell(rowspan: 3)[$mat(r_y; r_a; r_m)$],
    table.cell(rowspan: 3)[$=$],
    $1/3$, $1/3$, $5/12$, $9/24$, [], $6/15$,
    $1/3$, $3/6$, $1/3$, $11/24$, $dots$, $6/15$,
    $1/3$, $1/6$, $3/12$, $1/6$, [], $3/15$,
    [], [],
    [Iterazione 0,], [1,], [2,], [3,], [$dots$], [],
  )
]
]
== Random Walk Interpretation
Immaginiamo un navigatore casuale, detto _random web surfer_, ovvero un utente che naviga sul Web in modo casuale. In un qualsiasi istante di tempo $t$, il navigatore si trova su una certa pagina $i$. All'istante successivo $t+1$, l'utente sceglie di seguire uno dei link in uscita dalla pagina $i$ in modo uniformemente casuale. Di conseguenza, il navigatore arriva su una nuova pagina $j$ che risulta collegata a $i$. Questo processo si ripete indefinitamente. \
Diamone una *formalizzazione stocastica* con il vettore $bold(p)(t)$. Sia $bold(p)(t)$ un vettore in cui la $i$-esima coordinata rappresenta la probabilità che il navigatore si trovi sulla pagina $i$ al tempo $t$. Per questa ragione, $bold(p)(t)$ costituisce a tutti gli effetti una *distribuzione di probabilità* sulle pagine del web.
=== Distribuzione stazionaria
Per determinare dove si trovi il navigatore casuale al tempo successivo $t + 1$, sapendo che segue un link in modo uniformemente casuale, l'equazione di transizione si esprime moltiplicando la matrice stocastica $M$ per il vettore di probabilità corrente:
$
bold(p)(t + 1) = M dot.c bold(p)(t)
$
Se la passeggiata casuale raggiunge uno stato di equilibrio in cui la distribuzione di probabilità non cambia più nel corso del tempo, ovvero:
$
bold(p)(t + 1) = M dot.c bold(p)(t) = bold(p)(t)
$
allora il vettore $bold(p)(t)$ prende il nome di *distribuzione stazionaria* della passeggiata casuale. \
Poiché il vettore di rank originario $bold(r)$ soddisfa esattamente la medesima relazione algebrica:
$
bold(r) = M dot.c bold(r)
$
Ne consegue che *r rappresenta la distribuzione stazionaria* della passeggiata casuale sul grafo del web, fornendo così una potente interpretazione intuitiva e probabilistica del punteggio di importanza delle pagine.
==== Esistenza e unicità
Proseguendo nell'analisi della passeggiata casuale e dei processi di Markov, introduciamo un risultato teorico fondamentale noto come *Esistenza e unicità*.
#teorema(title: "Esistenza e unicità")[
Per i grafi che soddisfano *determinate condizioni*, la *distribuzione stazionaria è unica*. Questa distribuzione viene inevitabilmente raggiunta nel corso del tempo, indipendentemente da quale sia stata la distribuzione di probabilità iniziale al tempo $t=0$.
]
== PageRank: la formulazione di Google
Ci poniamo tre interrogativi cruciali sulla convergenza e sulla correttezza matematica del modello iterativo appena descritto:
- *Questo processo converge*? Ci si chiede se il metodo iterativo basato sul calcolo matriciale e sul metodo delle potenze raggiunga effettivamente un limite stabile senza oscillare all'infinito.
- *Convergono verso ciò che si desidera?* Anche in caso di convergenza, è necessario verificare che il risultato corrisponda all'unica distribuzione stazionaria corretta e significativa per il grafo.
- *I risultati sono ragionevoli?* Si analizza se i punteggi di importanza assegnati alle pagine rispecchino fedelmente il principio dei link come voti o se emergano anomalie strutturali che richiedono la formulazione correttiva di Google.
=== Problema della convergenza
Analizziamo il *problema dello spider trap*. Uno spider trap si verifica quando un gruppo di pagine possiede link interni che puntano esclusivamente tra loro, senza alcuna via d'uscita verso il resto del grafo. Di conseguenza, un navigatore casuale che entra in questo gruppo finisce per rimanervi intrappolato indefinitamente, assorbendo tutto il flusso o l'importanza del grafo.
#esempio(title: "Spider trap")[
Consideriamo il seguente schema:
#figure(
image("images/spider_trap.png", width: 20%),
caption: [Problema dello spider trap]
)
#align(center)[
  #table(
    columns: 6,
    stroke: none,
    align: center + horizon,
    inset: (x: 10pt, y: 5pt),
    [$r_a$], table.cell(rowspan: 2)[$=$], [1], [0], [1], [0],
    [$r_b$], [0], [1], [0], [1],
    [], [], table.cell(colspan: 4)[Iteration 0, 1, 2, $dots$],
  )
]
In questo caso il PageRank non converge.
]
Analizziamo un'ulteriore problema, il problema del *dead end*. Il dead end si verifica quando una pagina possiede dei link in entrata ma nessun link in uscita verso il resto del grafo. Quando il navigatore casuale raggiunge una pagina di questo tipo, la probabilità vi si accumula senza poter essere ridistribuiti, provocando la dispersione o l'annullamento progressivo del flusso complessivo di importanza.
#esempio(title: "Dead end")[
Consideriamo il seguente schema:
#figure(
image("images/dead_end.png", width: 20%),
caption: [Problema del dead end]
)
#align(center)[
  #table(
    columns: 6,
    stroke: none,
    align: center + horizon,
    inset: (x: 10pt, y: 5pt),
    [$r_a$], table.cell(rowspan: 2)[$=$], [1], [0], [0], [0],
    [$r_b$], [0], [1], [0], [0],
    [], [], table.cell(colspan: 4)[Iteration 0, 1, 2, $dots$],
  )
]
In questo caso il PageRank non converge.
]
=== Problemi del PageRank
Analizziamo i *due problemi principali* che compromettono la convergenza e la corretteza del modello di flusso di base sul Web reale:
+ *Dead ends*: alcune pagine sono prive di link in uscita. La presenza di tali pagine fa sì che il punteggio di importanza si disperda o fuoriesca dal sistema durante le iterazioni.
+ *Spider traps*: si verificano quando tutti i link rimangono confinati all'interno di un gruppo chiuso di pagine. Con il passare del tempo, queste strutture finiscono per intrappolare e assorbire tutta l'importanza del grafo.
==== Soluzione mediante teletrasporti casuali
La soluzione di Google per le spider traps è la seguente: ad ogni passo temporale, il navigatore casuale ha a disposizione *due opzioni*:
- con una probabilità $beta$, sceglie di seguire un link a caso della pagina corrente;
- con una probabilità complementare $1 - beta$, compie un salto (_teleport_) verso una pagina qualsiasi scelta in modo casuale nell'intero grafo.
I valori comunemente impiegati per il parametro $beta$, noto come fattore di smorzamento o _damping factor_, si trovano tipicamente nell'intervallo compreso tra 0.8 e 0.9. Un esempio è mostrato nel seguente schema:
#figure(
image("images/teleport.png", width: 50%),
caption: [Teletrasporti casuali]
)
Nel grafo a sinistra, se si entra nella pagina $m$ si rimane intrappolati, mentre nel secondo ci sono dei salti casuali verso qualsiasi altra pagina. \
La stessa soluzione si può applicare al problema del dead end, come mostrato in figura:
#figure(
image("images/teleport2.png", width: 50%),
caption: [Soluzione al problema del dead end]
)
=== Catene di Markov
L'equazione di transizione del rank tra il tempo $t$ e il tempo $t + 1$ è espressa come:
$
r^((t + 1)) = M r^((t))
$
Definiamo formalmente le *catene di Markov* nel contesto:
- *Insieme degli stati* $X$: rappresenta l'insieme di tutte le pagine web considerate nel grafo.
- *Matrice di transizione $bold(P)$*: identificata dagli elementi $P_(i j) = P(X_t = i bar X_(t - 1) = j)$ che descrivono la probabilità di transizione dallo stato _j_ allo stato _i_.
- *Vettore stazionario $bold(pi)$*: specifica la probabilità stazionaria di trovarsi in ciascuno stato $x in X$
L'*obiettivo* è quello di trovare la distribuzione stazionaria $pi$ tale per cui il sistema soddisfi l'equazione agli autovalori $bold(pi) = bold(P)bold(pi)$. L'introduzione dei teletrasporti modifica la matrice di transizione rendendola irriducibile e aperiodica, garantendo l'esistenza e l'unicità della soluzione. \
Evidenziamo un risultato chiave della *teoria delle catene di Markov*.
#teorema(title: "Teorema fondamentale delle catene di Markov")[
Per *qualsiasi vettore di partenza*, il metodo delle potenze applicato a una matrice di transizione di Markov $P$ convergerà sempre verso un *unico vettore stazionario positivo*, a condizione che la matrice $P$ possieda tre proprietà fondamentali:
+ *Stocastica*.
+ *Irriducibile*.
+ *Aperiodica*.
] <th:markov>
L'introduzione dei teletrasporti casuali garantisce proprio che la matrice del web soddisfi questi requisiti, eliminando trappole per ragni e vincoli ciechi e assicurando una convergenza matematica robusta e indipendente dallo stato iniziale. \
==== Calcolare la matrice stocastica
Vediamo come rendere una matrice $M$ *stocastica*. Una matrice è definita stocastica per colonne quando ciascuna sua colonna somma esattamente 1. Per correggere i nodi privi di link in uscita, si aggiungono dei collegamenti fittizi noti come *green links*, che collegano i nodi senza uscite a tutte le altre pagine del grafo. \
La nuova matrice di transizione $A$ viene definita matematicamente come:
$
A = M + a^T (1/n e)
$
dove:
- $a$ è un vettore binario in cui l'elemento $a_i = 1$ se il nodo $i$ ha un grado d'uscita pari a 0, e 0 altrimenti.
- $e$ è un vettore colonna composto interamente da 1.
- $n$ è il numero totale dei nodi del grafo. \
==== Calcolare la matrice aperiodica
Vediamo come rendere una matrice $M$ *aperiodica*. Una catena di Markov si dice *periodica* se esiste un intero $k > 1$ tale per cui l'intervallo di tempo tra due visite successive e un determinato stato $s$ è sempre multiplo di $k$. Questa condizione provoca oscillazioni nel metodo iterativo, impedendo la convergenza a un unico vettore stazionario. \
Per eliminare la periodicità (garantendo che la catena possa ritornare in un numero variabile di passi) si aggiungono i *green links* sotto forma di auto-anelli o connessioni supplementari, come mostrato nella seguente figura:
#figure(
image("images/periodica.png", width: 70%),
caption: [Soluzione alla periodicità]
)
==== Calcolare la matrice irriducibile
Vediamo come rendere una matrice $M$ *irriducibile*. Una matrice di transizione è irriducibile quando, partendo da qualsiasi stato, esiste una probabilità maggiore di zero di raggiungere qualsiasi altro stato all'interno del sistema. \
Per eliminare le barriere strutturali e garantire che il grafo sia fortemente connesso, si introducono i *green link*, i quali assicurano che ciascun nodo possa comunicare con tutti gli altri. In questo modo si soddisfano tutte e tre le proprietà fondamentali del *@th:markov* richieste per garantire l'esistenza di un'unica distribuzione stazionaria e la convergenza universale del PageRank.
#figure(
image("images/irriducibile.png", width: 70%),
)
=== Random Jumps
La soluzione completa di Google basata sui *random jumps* unisce tutti i concetti visti finora. L'introduzione dei random jumps rende simultaneamente la matrice del web *stocastica, aperiodica* e *irriducibile*.
- Le *due opzioni* del navigatore casuale ad ogni passo:
	+ Con probabilità $beta$, segue un link in modo casuale.
	+ Con probabilità complementare $1 - beta$, compie un salto verso una pagina scelta a caso nell'intero grafo.
L'equazione *definitiva* di PageRank è la seguente:
$
r_j = sum_(i arrow j)beta (r_i)/(d_i) + (1 - beta) 1/n
$
dove $d_i$ è il grado di uscita del nodo $i$ e $n$ il numero totale di pagine. \
La formulazione sopra descritta presuppone l'assenza di vicoli ciechi. Per gestirli nella pratica, è possibile pre-elaborare la matrice $M$ oppure trattare esplicitamente i vicoli ciechi facendo in modo che seguano i link di teletrasporto con probabilità 1. \
L'equazione di PageRank viene tradotta in forma matriciale compatta combinando la matrice di transizione originaria $M$ e il termine di teletrasporto uniforme:
$
A = beta M + (1 - beta)1/n e dot.c e^T
$
dove $e$ rappresenta il vettore colonna composto interamente da 1. \
Poiché la matrice $A$ così definita risulta *stocastica, aperiodica* e *irriducibile*, il processo iterativo converge stabilmente indipendentemente dal vettore iniziale:
$
bold(r)^((t+1)) = A dot.c bold(r)^((t))
$
= Text Categorization
== Il task della classificazione
Gli elementi del task di classificazione sono i seguenti.
- Dati in input:
	- Viene fornita la descrizione di un'istanza $x in X$, dove $X$ rappresenta lo *spazio delle istanze*.
	- È definito un *insieme finito di categorie* $C = brace.l c_1, c_2, dots, c_n brace.r$
- Obiettivi da determinare:
	- Si vuole trovare la categoria associata all'istanza $x$, espressa come $c(x) in C$	- Questo processo è regolato da una *funzione di classificazione* $c(x)$, il cui dominio è lo spazio delle istanze $X$ e il cui codominio è l'insieme delle categorie $C$.
Un esempio di training è costituito da una coppia $chevron.l x, c(x) chevron.r$, dove $x$ è un'istanza appartenente allo spazio delle istanze $X$ ed è associata alla rispettiva categoria $c(x)$, determinata da una funzione di classificazione $c$ che tuttavia *non è nota*. \
L'*insieme di training* $D$ rappresenta l'insieme dei dati di addestramento a disposizione del sistema. A partire dall'insieme $D$, il compito è trovare un'ipotesi (ovvero una funzione di classificazione stimata) $h(x)$ tale per cui sia soddisfatta la condizione:
$
forall chevron.l x, c(x) chevron.r in D : h(x) = c(x)
$
La *consistenza* indica la proprietà per cui l'ipotesi $h$ riesce a riprodurre esattamente le categorie corrette per tutti gli esempi inclusi nell'insieme di training $D$. #esempio[
Dato lo spazio delle istanze $chevron.l "size, color, shape" chevron.r$
- size $in brace.l "small, medium, large" brace.r$
- color $in brace.l "red, blue, green" brace.r$
- shape $in brace.l "square, circle, triangle" brace.r$
e l'insieme delle categorie $C = brace.l "positive, negative" brace.r$.
Definiamo l'insieme di training $D$ come segue:
#let rows = (
  ("1", "small", "red", "circle", "positive"),
  ("2", "large", "red", "circle", "positive"),
  ("3", "small", "red", "triangle", "negative"),
  ("4", "large", "blue", "circle", "negative"),
)

#align(center)[
  #table(
    columns: 5,
    align: left + horizon,
    inset: (x: 10pt, y: 8pt),
    stroke: 0.5pt,
    table.header([Example], [Size], [Color], [Shape], [Category]),
    ..rows.flatten().map(v => [#v]),
  )
]
]
L'obiettivo è quello di generalizzare le osservazioni al fine di classificare correttamente istanze non appartenenti al training set. Memorizzare semplicemente gli esempi garantisce la consistenza ma non generalizza. Il processo di apprendimento mira a definire un *modello generale* di classificazione. \
Il termine _Text Categorization_ designa l'assegnazione automatica di una o più categorie a testi scritti in un linguaggio naturale. Formalmente, il problema di TC consiste nell'approssimare la funzione target:
$
phi': D times C -> brace.l T, F brace.r
$
attaverso la funzione
$
phi: D times C -> brace.l T, F brace.r
$
ove:
-	$D$ è l'insieme dei documenti;
- $C$ è l'insieme delle categorie;
- $phi$ si dice classificatore e deve risultare il più fedele possibile a $phi'$.
Le tipologie di classificazione possono essere:
- *Single-label*: prevede l'assegnazione di una sola classe a ciascun documento, tipicamente in forma binaria.
- *Multi-label*: consente invece di associare una o più classi contemporaneamente a ogni singolo documento.
L'approccio _single-label_ è praticabile quando sussiste l'indipendenza tra le categorie, un'assunzione che nella realtà risulta solitamente vera. Sfruttando il modello _single-label_ binario, classificare un documento rispetto all'insieme $C$ significa risolvere il problema di categorizzazione binaria esattamente $abs(C)$ volte. \
Il caso _single-label binario_ costituisce l'impostazione più generale, impiegata con grandissima frequenza e ampiamente dettagliata nella letteratura di settore.
== Algoritmi di text categorization
Gli algoritmi di text categorization sono diversi, e sono:
- *Apprendimento supervisionato*. I dati di addestramento vengono forniti come input e consistono nelle classi associate ai documenti di input.
- *Apprendimento non supervisionato*. Non viene fornito alcun dato di addestramento.
- *Apprendimento semi-supervisionato*. Sfrutta un set ridotto di dati di addestramento e questo piccolo insieme di dati di training viene combinato con una quantità maggiore di dati non etichettati.
#figure(
  diagram(
    node-stroke: 0.3pt,
    node-corner-radius: 3pt,
    node-inset: 3pt,
    spacing: (0.8em, 1.2em),

    // top levels
    node((2.3, 0), [*Unsupervised Algorithms*], name: <root>),
    node((1, 1), [*Clustering*], name: <clu>),
    node((3.6, 1), [*Naive Text Classification*], name: <ntc>),

    // second level
    node((0, 2), [Partitional \ Clustering], name: <par>),
    node((2, 2), [Agglomerative (Hierarchical) \ Clustering], name: <agg>),
    node((3.6, 2), [Text Classification by Direct Match], name: <tcm>),

    // leaves, each group inside a thicker rounded container
    node((0, 3), [K-means]),
    node((0, 4), [Bisecting \ K-means]),
    node(enclose: ((0, 3), (0, 4)), stroke: 1.5pt, inset: 10pt, name: <g1>),

    node((2, 3), [Single \ Link]),
    node((2, 4), [Complete \ Link]),
    node((2, 5), [Average \ Link]),
    node(enclose: ((2, 3), (2, 4), (2, 5)), stroke: 1.5pt, inset: 10pt, name: <g2>),

    node((3.6, 3), [Vector \ Model]),
    node(enclose: ((3.6, 3),), stroke: 1.5pt, inset: 10pt, name: <g3>),

    // edges (orthogonal, with arrow heads)
    edge(<root>, (2.3, 0.5), (1, 0.5), <clu>, "-|>"),
    edge(<root>, (2.3, 0.5), (3.6, 0.5), <ntc>, "-|>"),
    edge(<clu>, (1, 1.5), (0, 1.5), <par>, "-|>"),
    edge(<clu>, (1, 1.5), (2, 1.5), <agg>, "-|>"),
    edge(<ntc>, <tcm>, "-|>"),
    edge(<par>, <g1>, "-|>"),
    edge(<agg>, <g2>, "-|>"),
    edge(<tcm>, <g3>, "-|>"),
  ),
  caption: [Algoritmi di text categorization non supervisionati],
) \

#figure(
  diagram(
    node-stroke: 0.3pt,
    node-corner-radius: 3pt,
    node-inset: 3pt,
    spacing: (0.8em, 1.2em),

    // root
    node((2.5, 0), [*Supervised Text \ Classification Algorithms*], name: <root>),

    // categories
    node((0, 1), [Decision \ Trees], name: <dt>),
    node((1, 1), [Nearest \ Neighbors], name: <nn>),
    node((2, 1), [Relevance \ Feedback], name: <rf>),
    node((3, 1), [Naive \ Bayes], name: <nb>),
    node((4, 1), [Support Vector \ Machines], name: <svm>),
    node((5, 1), [Ensemble], name: <ens>),

    // leaves, each group inside a thicker rounded container
    node((0, 2), [DT]),
    node(enclose: ((0, 2),), stroke: 0.8pt, inset: 4pt, name: <g1>),

    node((1, 2), [kNN]),
    node((1, 3), [Weighted \ kNN]),
    node(enclose: ((1, 2), (1, 3)), stroke: 0.8pt, inset: 4pt, name: <g2>),

    node((2, 2), [Rocchio]),
    node((2, 3), [Rocchio in a \ Query Zone]),
    node(enclose: ((2, 2), (2, 3)), stroke: 0.8pt, inset: 4pt, name: <g3>),

    node((3, 2), [Binary \ Independence \ Naive Bayes]),
    node((3, 3), [Multinomial Naive \ Bayes]),
    node(enclose: ((3, 2), (3, 3)), stroke: 0.8pt, inset: 4pt, name: <g4>),

    node((4, 2), [SVM]),
    node((4, 3), [SVM Multiple \ Classes]),
    node((4, 4), [SVM Multiple \ Kernels]),
    node(enclose: ((4, 2), (4, 3), (4, 4)), stroke: 0.8pt, inset: 4pt, name: <g5>),

    node((5, 2), [Stacking-based \ Ensemble]),
    node((5, 3), [Boosting-based \ Ensemble]),
    node(enclose: ((5, 2), (5, 3)), stroke: 0.8pt, inset: 4pt, name: <g6>),

    // edges from the root through a horizontal bus
    edge(<root>, (2.5, 0.5), (0, 0.5), <dt>, "-|>"),
    edge(<root>, (2.5, 0.5), (1, 0.5), <nn>, "-|>"),
    edge(<root>, (2.5, 0.5), (2, 0.5), <rf>, "-|>"),
    edge(<root>, (2.5, 0.5), (3, 0.5), <nb>, "-|>"),
    edge(<root>, (2.5, 0.5), (4, 0.5), <svm>, "-|>"),
    edge(<root>, (2.5, 0.5), (5, 0.5), <ens>, "-|>"),

    // category to leaf group
    edge(<dt>, <g1>, "-|>"),
    edge(<nn>, <g2>, "-|>"),
    edge(<rf>, <g3>, "-|>"),
    edge(<nb>, <g4>, "-|>"),
    edge(<svm>, <g5>, "-|>"),
    edge(<ens>, <g6>, "-|>"),
  ),
  caption: [Algoritmi di text categorization supervisionati],
)
=== Algoritmi supervisionati
Siano dati l'insieme dei documenti $D=  brace.l d_1, dots, d_(abs(D)) brace.r$ e l'insieme delle categorie $C = brace.l c_1, dots, c_(abs(C)) brace.r$. La funzione target $phi'$ è nota per ogni valore appartenente al prodotto cartesiano $chevron.l d_j, c_i chevron.r in D times C$. Se il valore della funzione è _True_, la coppia $chevron.l d_j, c_i chevron.r$ viene considerata un esempio *positivo* per $phi'$, mentre in caso contrario viene definita come esempio *negativo*. \
L'insieme dei documenti $D$ viene suddiviso in due sotto-insiemi principali: $T r$ (training set) e $T e$ (Test set), tali per cui l'unione corrisponde all'intero corpus $D$. \
Il classificatore viene costruito partendo unicamente dagli esempi presenti nel training set $T r$ e la fase di testing e validazione viene effettuata utilizzando gli esempi riservati nel test set $T e$. \
Gli algoritmi supervisionati dipendono da un training set. Esso è costituito da un insieme di classi con esempi di documenti associati a ciascuna classe. Gli esempi di addestramento sono determinati da specialisti umani. Il training set viene utilizzato per apprendere la funzione di classificazione. \
Maggiore è il numero di esempi di training, migliore risulta la messa a punto (_fine tuning_) del classificatore. Il problema dell'*overfitting* si manifesta quando il classificatore diventa eccessivamente specifico e legato ai soli esempi di training, perdendo capacità di generalizzazione. \
Per valutare l'efficacia del classificatore occorre utilizzare un insieme di oggetti non visti e questo insieme di verifica è definito *test set*.  \
I principali algoritmi di apprendimento sono:
- *Bayesian (naive)*. Modello probabilistico basato sul teorema di Bayes e sull'assunzione di indipendenza condizionale tra le feature.
- *Neural network*. Reti neurali artificiali capaci di apprendere rappresentazioni complesse dei dati testuali.
- *Relevance feedback (Rocchio)*. Algoritmo classico basato sulla modifica dei vettori di query e documenti tramite feedback di pertinenza.
- *Rule based (ripper)*. Sistemi basati sull'induzione di regole logiche di classificazione.
- *Nearest Neighbor (case based)*. Metodo basato sulle istanze che classifica un documento in base alla vicinanza con gli esempi memorizzati.
- *Support Vector Machines (SVM)*. Modelli a margini massimali ampiamente utilizzati ed efficaci nella classificazione testuale ad alta dimensionalità.
Si utilizza un approccio induttivo che realizza la *costruzione induttiva di un classificatore* in grado di svolgere le funzioni tipiche di un sistema esperto. Il vantaggio di questo approccio è che garantisce una *buona manutenibilità*, poiché elimina la necessità di ingegnerizzare e aggiornare continuamente a mano le regole di classificazione. Lo svantaggio è che richiede tassativamente una *base di documenti pre-classificati* che consenta la generazione e l'addestramento del classificatore. \
La fase di training di un classificatore può essere schematizzata come segue.
#figure(
image("images/training.png", width: 70%)
)

La fase di classificazione e valutazione può essere schematizzata come segue.
#figure(
image("images/classification.png", width: 70%)
)
=== Dimensionalità dello spazio
La dimensione dello spazio dei termini può costituire un problema perchè:
- gli algoritmi di learning non scalano facilmente su grandi valori della dimensione;
- se la dimensione è alta spesso si verificano fenomeni di _overfitting_.
Ci sono due possibili strade da seguire:
- *riduzione locale*, viene scelto un insieme di termini diverso per ciascuna categoria;
- *riduzione globale*, il set di termini è valido per qualunque categoria.
La riduzione può essere per *selezione* oppure per *estrazione*.
==== Riduzione dello spazio per selezione
Gli algoritmi di riduzione dello spazio per selezione sono i seguenti.
- _TSR_ (Term Space Reduction): seleziona un sotto-insieme dell'insieme dei termini che massimizzi la effectiveness al momento della indicizzazione.
- _Wrapper_: partendo da un insieme di termini applica l'algoritmo di learning a sotto-insiemi di termini ottenuti eliminando un termine per volta, fino ad ottenere la effectiveness massima.
- _Filtering_: seleziona un sotto-insieme dei termini in accordo ai valori forniti da una funzione che misura l'importanza dei termini nel processo di categorizzazione.
Gli algoritmi sono riassunti nella seguente tabella.
#let fit(body) = layout(size => {
  let m = measure(body)
  if m.width > size.width {
    scale(size.width / m.width * 100%, reflow: true, body)
  } else {
    body
  }
})

#table(
  columns: (auto, auto, 1fr),
  align: center + horizon,
  inset: (x: 8pt, y: 8pt),
  stroke: 0.5pt,
  table.header([Function], [Denoted by], [Mathematical form]),

  emph[Document frequency],
  $ hash (t_k, c_i) $,
  fit($ P(t_k mid(|) c_i) $),

  emph[DIA association factor],
  $ z(t_k, c_i) $,
  fit($ P(c_i mid(|) t_k) $),

  emph[Information gain],
  $ I G(t_k, c_i) $,
  fit($ sum_(c in {c_i, overline(c)_i}) sum_(t in {t_k, overline(t)_k}) P(t, c) dot log (P(t, c)) / (P(t) dot P(c)) $),

  emph[Mutual information],
  $ M I(t_k, c_i) $,
  fit($ log (P(t_k, c_i)) / (P(t_k) dot P(c_i)) $),

  emph[Chi-square],
  $ chi^2 (t_k, c_i) $,
  fit($ (abs(T r) dot [P(t_k, c_i) dot P(overline(t)_k, overline(c)_i) - P(t_k, overline(c)_i) dot P(overline(t)_k, c_i)]^2) / (P(t_k) dot P(overline(t)_k) dot P(c_i) dot P(overline(c)_i)) $),

  emph[NGL coefficient],
  $ N G L(t_k, c_i) $,
  fit($ (sqrt(abs(T r)) dot [P(t_k, c_i) dot P(overline(t)_k, overline(c)_i) - P(t_k, overline(c)_i) dot P(overline(t)_k, c_i)]) / sqrt(P(t_k) dot P(overline(t)_k) dot P(c_i) dot P(overline(c)_i)) $),

  emph[Relevancy score],
  $ R S(t_k, c_i) $,
  fit($ log (P(t_k mid(|) c_i) + d) / (P(overline(t)_k mid(|) overline(c)_i) + d) $),

  emph[Odds Ratio],
  $ O R(t_k, c_i) $,
  fit($ (P(t_k mid(|) c_i) dot (1 - P(t_k mid(|) overline(c)_i))) / ((1 - P(t_k mid(|) c_i)) dot P(t_k mid(|) overline(c)_i)) $),

  emph[GSS coefficient],
  $ G S S(t_k, c_i) $,
  fit($ P(t_k, c_i) dot P(overline(t)_k, overline(c)_i) - P(t_k, overline(c)_i) dot P(overline(t)_k, c_i) $),
)
=== Il classificatore di Rocchio
I metodi di _relevance feedback_ possono essere utilizzati nell'ambito del TC. I documenti possono essere rappresentati usando vettori di pesi TF/IDF (normalizzati mediante la frequenza massima dei termini). Per ogni categoria, si computa un vettore _prototipo_. Si assegnano documenti di testing alla categoria con il vettore prototipo più vicino secondo una misura di similarità. \
Il relevance feedback di Rocchio:
- modifica la query dell'utente sulla base del feedback ricevuto;
- produce una nuova query in grado di approssimare meglio l'interesse dell'utente.
Questo approccio può essere adattato alla classificazione del testo. Il training set viene interpretato come un'insieme di informazioni di feedback. I termini che appartengono ai documenti di addestramento di una determinata classe $c_p$ forniscono un feedback positivo. I termini appartenenti a documenti di training esterni alla classe $c_p$ forniscono un feedback negativo. \
Le informaazioni di feedback vengono riassunte in un vettore centroide. Un nuovo documento viene classificato in base alla distanza che lo separa dal vettore centroide. \
Ogni documento $d_j$ viene rappresentato come un vettore di termini pesati $arrow(d_j)$. Il vettore viene definito come:
$
arrow(d_j) = (w_(1, j), w_(2, j), dots, w_(t, j))
$
ove:
- $w_(i, j)$ rappresenta il peso del termine $k_i$ all'interno del documento $d_j$;
- $t$ indica la dimensione del vocabolario.
Vediamo come calcolare il vettore centroide $arrow(c_p)$ associato a una specifica classe $c_p$:
$
arrow(c_p) = beta / n_p sum_(d_j in c_p)arrow(d_j) - (gamma) / (N_t - n_p)sum_(d_l in.not c_p) arrow(d_l)
$
ove:
- $n_p$ è il numero di documenti nella classe $c_p$;
- $N_t$ è il numero totale di documenti nel training set;
- i termini appartenenti ai documenti di addestramento inclusi nella classe $c_p$ generano pesi positivi;
- i termini appartenenti ai documenti esterni alla classe $c_p$ generano pesi negativi.
==== Classificazione dei documenti
Il classificatore assegna i documenti di test alla categoria caratterizzata dal vettore prototipo, il centroide, più vicino. Tale vicinanza viene calcolata utilizzando un'apposita misura di somiglianza, come ad esempio la *somiglianza del coseno*. \
Il vettore prototipo per ciascuna categoria può essere calcolato utilizzando esclusivamente i documenti di training associati a quella specifica categoria. Il centroide viene ricavato impiegando unicamente tutti i documenti che appartengono a quella determinata classe, omettendo quindi il termine sottrattivo relativo ai documenti esterni $(d_l in.not c_p)$.
==== Proprietà dell'algoritmo di Rocchio
L'algoritmo di Rocchio presenta le seguenti proprietà.
- Non garantisce un'ipotesi consistente.
- Forma una semplice generalizzazione degli esempi in ogni classe, un _prototipo_.
- La classificazione è basata sulla similarità dei documenti ai vettori prototipo.
- I vettori prototipo non necessitano di medie/normalizzazioni poiché la similarità del coseno non è influenzata dalla lunghezza.
=== Alberi di decisione
Un classificatore basato su alberi di decisione ha:
- per nodi interni i _termini_ usati per l'indicizzazione;
- le diramazioni dei nodi sono test sul peso dei termini nel documento di test;
- per foglie le _categorie_ previste.
La classificazione avviene testando ricorsivamente i valori dei pesi relativi ai termini associati ai nodi interni.
#let bullet-node(pos, name) = node(pos, [], name: name, radius: 1.8pt, fill: black, stroke: none, inset: 0pt)

// leaf: label in small caps
#let leaf(pos, name, u: false) = node(
  pos,
  if u { underline(smallcaps[Wheat]) } else { smallcaps[Wheat] },
  name: name,
  stroke: none,
  inset: 2pt,
)

// edge with a label on the outer left or right side of the picture
// (fletcher's label-side is relative to the edge direction, so it is flipped)
#let br(from, to, txt, side, u: false) = edge(
  from, to, "-",
  label: if u { underline(txt) } else { txt },
  label-side: if side == left { right } else { left },
  label-sep: 1pt,
)

#figure(
  diagram(
    spacing: (2.6em, 2.4em),

    // internal nodes
    bullet-node((3.5, 0), <r>),
    bullet-node((2, 1), <a>),
    bullet-node((5.5, 1), <b>),
    bullet-node((1, 2), <c>),
    bullet-node((4.8, 2), <d>),
    bullet-node((0.2, 3), <e>),
    bullet-node((1, 4), <f>),
    bullet-node((2, 5), <g>),
    bullet-node((3, 6), <h>),

    // leaves
    leaf((2.8, 2), <l1>),
    leaf((6.3, 2), <l2>, u: true),
    leaf((1.8, 3), <l3>),
    leaf((4.3, 3), <l4>, u: true),
    leaf((5.4, 3), <l5>),
    leaf((-0.6, 4), <l6>),
    leaf((0, 5), <l7>),
    leaf((1, 6), <l8>),
    leaf((2.2, 7), <l9>),
    leaf((3.8, 7), <l10>),

    // edges
    br(<r>, <a>, [wheat], left),
    br(<r>, <b>, [wheat], right),
    br(<a>, <c>, [farm], left, u: true),
    br(<a>, <l1>, [farm], right),
    br(<b>, <d>, [bushels], left),
    br(<b>, <l2>, [bushels], right, u: true),
    br(<c>, <e>, [commodity], left, u: true),
    br(<c>, <l3>, [commodity], right),
    br(<d>, <l4>, [export], left),
    br(<d>, <l5>, [export], right),
    br(<e>, <l6>, [agriculture], left),
    br(<e>, <f>, [agriculture], right, u: true),
    br(<f>, <l7>, [tonnes], left),
    br(<f>, <g>, [tonnes], right, u: true),
    br(<g>, <l8>, [winter], left),
    br(<g>, <h>, [winter], right, u: true),
    br(<h>, <l9>, [soft], left),
    br(<h>, <l10>, [soft], right),
  ),
  caption: [Albero di decisione],
)
La classificazione avviene testando ricorsivamente i valori dei pesi relativi ai termini associati ai nodi interni. Un metodo per il learning è invece il seguente:
- Verificare se tutti gli esempi di training appartengono alla stessa categoria.
- In caso negativo, selezionare un termine $t_k$ che partizioni il set di training in classi di documenti in cui al termine $t_k$ sia assegnato lo stesso valore, ponendo ciascuna classe in un sotto-albero diverso.
- Ripetere ricorsivamente sui sotto-alberi finché tutte le foglie non contengono esempi appartenenti alla stessa categoria.
La scelta di $t_k$ per partizionare l'albero viene effettuata massimizzando l'_information gain_.
==== Regole di decisione
Una regola di decisione per categorizzare un testo è espressa in forma normale disgiunta (disgiunzione di clausole congiuntive).
#align(center)[
  #table(
    columns: (auto, auto, auto),
    align: (left + horizon, center + horizon, left + horizon),
    inset: (x: 8pt, y: 4pt),
    // only the outer frame
    stroke: (x, y) => (
      top: if y == 0 { 0.8pt },
      bottom: if y == 4 { 0.8pt },
      left: if x == 0 { 0.8pt },
      right: if x == 2 { 0.8pt },
    ),
    [*if*], $(("wheat" and "farm"))$, [*or*],
    [], $("wheat" and "commodity")$, [*or*],
    [], $("bushels" and "export")$, [*or*],
    [], $("wheat" and "tonnes")$, [*or*],
    [], $("wheat" and "winter" and not "soft")$,
    [*then* #smallcaps[Wheat] *else* $not$ #smallcaps[Wheat]],
  )
]
I classificatori basati su regole di decisione sono simili a quelli basati su alberi di decisione ma sono in genere più compatti. I letterali denotano la presenza (o l'assenza) di termini nel documento sotto esame, mentre la testa della clausola stabilisce di classificare sotto una data categoria. \
Inizialmente ogni esempio di training viene trasformato in una clausola:
$
eta_1, eta_2, dots, eta_n -> gamma_i
$
I termini $eta_i$ rappresentano la presenza di termini nel documento in esame mentre $gamma_i$ vale $c_i$ oppure la sua negazione. Un set di clausole è già un classificatore che però causa _overfitting_. Attraverso una procedura di generalizzazione il set viene semplificato il più possibile giungendo ad una rappresentazione compatta che non sacrifichi però la copertura.
=== Nearest-Neighbor Learning Algorithm
L'apprendimento consiste solo nel memorizzare gli esempi di training presenti in _Tr_. Data un'istanza di testing $x$:
- calcola la similarità tra $x$ e tutti gli esempi in _Tr_;
- assegna a $x$ la categoria dell'esempio più simile in _Tr_.
Non effettua esplicitamente una generalizzazione o determina prototipi di categoria. \
Questo algoritmo viene anche chiamato _case-based_, _memory-based_ o _lazy learning_.
==== K Nearest-Neighbor
Effettuare la classificazione basandosi esclusivamente sull'esempio più vicino (simile) può generare errori a causa di:
- Esempi atipici.
- Rumore (errori di etichettatura presenti negli esempi di training).
L'*alternativa del K-NN* consiste nel trovare i _k_ esempi più simili è restituire la classe della maggioranza tra di essi. Tipicamente si sceglie un valore dispari di $k$ per evitare situazioni di parità; i valori più comuni sono 3 e 5. \
Il metodo Nearest Neighbor dipende da una misura di similarità. La similarità del coseno tra vettori TF-IDF è quella più efficace.
#esempio(title: "3 Nearest Neighbor con distanza euclidea")[
La seguente figura mostra un esempio geometrico basato sull'uso di 3-NN. I punti nel piano rappresentano gli esempi del training set divisi in classi differenti, indicati dai colori. \
Viene tracciata una circonferenza centrata sull'istanza da classificare per delimitare i 3 punti più vicini nello spazio delle feature.
#figure(
image("images/3-NN.png", width: 70%),
caption: [3-NN]
)
L'algoritmo misura le distanze euclidee tra l'oggetto non classificato e i punti circostanti. Seleziona i $k = 3$ vicini più prossimi racchiusi all'interno del raggio di ricerca e assegna all'istanza la classe maggioritaria tra di essi.
]
#algoritmo(title: [Classificazione k-NN con TF-IDF])[
  #pseudocode-list[
    + *Training*
      + *for each* training example $chevron.l x, c(x) chevron.r in T r$ *do*
        + Compute the corresponding TF-IDF vector, $bold(d)_x$, for document $x$
    + *Test instance* $y$:
      + Compute TF-IDF vector $bold(d)$ for document $y$
      + *for each* $chevron.l x, c(x) chevron.r in T r$ *do*
        + Let $s_x = "cosSim"(bold(d), bold(d)_x)$
      + Sort examples, $x$, in $T r$ by decreasing value of $s_x$
      + Let $N$ be the first $k$ examples in $T r$ #text(fill: luma(150), style: "italic")[(get most similar neighbors)]
      + *return* the majority class of examples in $N$
  ]
] <alg:knn-tfidf>

#esempio(title: "KNN per documenti testuali")[
Nel modello dello spazio vettoriale, ciascun documento non è rappresentato da un semplice punto isolato, bensì da un *vettore* che parte dall'origine degli assi cartesiani. \
A differenza dello spazio euclideo standard, per i testi si sfrutta spesso l'angolo compreso tra i vettori per determinare quanto due documenti siano vicini e semanticamente simili. I vettori più vicini in termini di orientamento angolare rappresentano i documenti più affini all'interno del corpus. \
L'algoritmo valuta i vettori appartenenti alle diverse classi per individuare i $k = 3$ vicini più prossimi e assegnare la classe maggioritaria al documento di test.
#figure(
image("images/knn_testo.png", width: 70%),
)
]
=== I metodi Bayesiani
I metodi bayesiani sono metodi di apprendimento e classificazione basati sulla teoria delle probabilità. Il teorema di Bayes riveste un ruolo fondamentale nell'apprendimento e nella classificazione probabilistica. Il metodo utilizza la probabilità  _a priori_ di ciascuna categoria quando non si possiede alcuna informazione su un determinato elemento. \
La categorizzazione produce una distribuzione di probabilità _a posteriori_ sulle possibili categorie a partire dalla descrizione di un elemento.
==== Assiomi della Teoria della Probabilità
Tutte le probabilità sono comprese tra 0 e 1.
$
0 <= P(A) <= 1
$
Una proposizione vera ha probabilità 1, mentre una proposizione falsa ha probabilità 0.
$
P("true") &= 1 \
P("false") &= 0
$
La probabilità dell'unione di due eventi $A$ e $B$ è data dalla formula:
$
P(A or B) = P(A) + P(B) - P(A and B)
$
La probabilità $P(A bar B)$ è la probabilità di $A$ dato $B$. Si assume che $B$ è l'unica informazione che si conosce. La probabilità condizionata si calcola come:
$
P(A bar B) = (P(A and B))/(P(B))
$
Due eventi, $A$ e $B$, sono _indipendenti_ se e solo se:
$
P(A bar B) &= P(A) \
P(B bar A) &= P(B)
$
Quindi, se $A$ e $B$ sono indipendenti:
$
P(A bar B) &= P(A and B)/(P(B)) = P(A) \
P(A and B) &= P(A)P(B)
$
Il teorema di Bayes si presenta nella seguente forma:
$
P(H bar E) = (P(E bar H)P(H))/(P(E))
$
#dimostrazione[
La derivazione si basa direttamente sulle definizioni di base della probabilità condizionata. Dalla definizione di $P(H bar E)$:
$
P(H bar E) = P(H and E)/P(E)
$
Dalla definizione di $P(E bar H)$:
$
P(E bar H) = P(H and E)/P(H)
$
isolando la probabilità congiunta $P(H and E)$ della seconda equazione si ottiene:
$
P(H and E) = P(E bar H)P(H)
$
sostituendo tale risultato nella prima equazione si giunge a:
$
P(H bar E) = (P(E bar H)P(H))/(P(E))
$
]
==== Categorizzazione Bayesiana
Sia $brace.l c_1, c_2, dots, c_n brace.r$ l'insieme complessivo delle classi disponibili nel sistema. Sia $E$ la descrizione di un elemento (ad esempio, un documento testuale rappresentato tramite il vettore delle sue feature/termini). L'obiettivo è determinare la categoria di $E$ calcolando per ogni classe $c_i$ la probabilità condizionata:
$
P(c_i bar E) = (P(c_i)P(E bar c_i))/P(E)
$
Poiché le categorie costituiscono un insieme *completo e disgiunto* (formano cioè una partizione degli eventi), la somma delle probabilità a posteriori di tutte le categorie deve essere necessariamente pari a 1:
$
sum_(i=1)^n P(c_i bar E) = sum_(i = 1)^n (P(c_i)P(E bar c_i))/(P(E)) = 1
$
Sfruttando questa proprietà, è possibile ricavare il fattore di normalizzazione $P(E)$come la somma totale delle probabilità congiunte su tte le categorie (legge della probabilità totale):
$
P(E) = sum_(i=1)^n P(c_i)P(E bar c_i)
$
Per calcolare la probabilità a posteriori, il modello richiede di conoscere le probabilità _a priori_ $P(c_i)$ e le probabilità condizionate $P(E bar c_i)$. Le probabilità a priori delle categorie sono facilmente stimabili direttamente dai dati di training. Se $n_i$ esempi all'interno del dataset $D$ appartengono alla classe $c_i$, la probabilità si calcola come frequenza relativa:
$
P(c_i) = n_i/(abs(D))
$
Si assume che la descrizione di un'istanza $E$ sia data dalla congiunzione di $m$ feature binarie:
$
E = e_1 and e_2 and dots.c and e_m
$
Il numero di istanze possibili cresce in modo *esponenziale rispetto al numero di feature* _m_, rendendo statisticamente impossibile stimare tutte le probabilità condizionate $P(E bar c_i)$ per ogni combinazione tramite la sola osservazione dei dati. \
Questa difficoltà intrinseca motiva la necessità di introdurre ipotesi semplificatrici (come l'indipendenza condizionale tipica del classificatore *Naive Bayes*).
==== Classificatore Naive Bayes
Se si assume che le feature che compongono l'istanza $E$ siano indipendenti tra loro nota la categoria $c_i$ (_conditionally independent_), la probabilità congiunta si semplifica nel prodotto delle probabilità delle singole feature:
$
P(E bar c_i) = P(e_1 and e_2 and dots.c e_m bar c_i) = product_(j=1)^m P(e_j bar c_i)
$
Grazie a questa forte ipotesi semplificatrice, non è più necessario stimare combinazioni esponenziali di feature, ma diventa sufficiente calcolare un numero lineare di parametri, ovvero $P(e_j bar c_i)$ per ciascuna singola feature $e_j$ e categoria $c_i$.
#esempio[
Sia:
- $C=brace.l "allergy, cold, well" brace.r$
- $e_1 = "sneeze"; e_2 = "cough"; e_3 = "fever"$
- $E = brace.l "sneeze, cough," not "fever" brace.r$
#align(center)[
#table(
  columns: (auto, auto, auto, auto),
  align: (left, right, right, right),

  [*Prob*], [*Well*], [*Cold*], [*Allergy*],

  [$P(c_i)$],         [0.9],  [0.05], [0.05],
  [$P("sneeze"|c_i)$], [0.1],  [0.9],  [0.9],
  [$P("cough"|c_i)$],  [0.1],  [0.8],  [0.7],
  [$P("fever"|c_i)$],  [0.01], [0.7],  [0.4],
)
]
$
P("well" bar E) &= (0.9)(0.1)(0.1)(0.99)\/P(E) = 0.0089\/P(E) \
P("cold" bar E) &= (0.05)(0.9)(0.8)(0.3)\/P(E) = 0.01\/P(E) \
P("allergy" bar E) &= (0.05)(0.9)(0.7)(0.6)\/P(E) = 0.019\/P(E) \
$
La categoria più probabile è _allergy_.
]
Normalmente, le probabilità si stimano calcolando le frequenze empiriche nel training set. Se il dataset $D$ contiene $n_i$ esempi appartenenti alla categoria $c_i$, e di questi $n_(i j)$ contengono la feature $e_j$, la probabilità condizionata si calcola come:
$
P(e_j bar c_i) = (n_(i j))/(n_i)
$
Stimare le probabilità in questo modo quando si dispone di dataset limitato è altamente soggetto a errori. Se per puro caso una feature rara $e_k$ non compare mai negli esempi di training di una certa classe, la sua probabilità stimata sarà pari a 0. Di conseguenza, se quella stessa feature $e_k$ si presenta in un documento di test $E$, a causa della produttoria del Naive Bayes l'intero prodotto si azzera, rendendo nulle sia la probabilità congiunta che quella a posteriori. ($forall c_i: P(E bar c_i) = 0$ e $forall c_i : P(c_i bar E) = 0$).
==== Correzione di Laplace
Per gestire il problema delle probabilità pari a 0, si utilizza il seguente approccio. Il documento viene modellato come la generazione di un insieme di parole (_bag of words_) per una determinata categoria, simulando campionamenti ripetuti con reimmissione da un vocabolario $V = brace.l w_1, w_2, dots, w_m brace.r$ in base alle probabilità condizionate $P(w_j bar c_i)$. Per ovviare al problema delle parole mancanti nel training set, si applica la *correzione di Laplace*. \
Si utilizzano stime di probabilità smussate assumendo una distribuzione uniforme su tutte le parole del vocabolario $(p = 1/abs(V))$ e ponendo $m = abs(V)$. \
Questa tecnica equivale ad aggiungere un _campione virtuale_ in cui ogni parola del vocabolario viene osservata esattamente una volta all'interno di ciascuna categoria, evitando così divisioni per zero o azzeramenti anomali delle probabilità a posteriori.
==== Addestramento dell'algoritmo Naive Bayes
L'addestramento dell'algoritmo Naive Bayes è il seguente:
#algoritmo(title: [Addestramento Naive Bayes])[
  #pseudocode-list[
    + Let $V$ be the vocabulary of all words in the documents in $D$
    + *for each* category $c_i in C$ *do*
      + Let $D_i$ be the subset of documents in $D$ in category $c_i$
      + $P(c_i) = |D_i| \/ |D|$
      + Let $T_i$ be the concatenation of all the documents in $D_i$
      + Let $n_i$ be the total number of word occurrences in $T_i$
      + *for each* word $w_j in V$ *do*
        + Let $n_(i j)$ be the number of occurrences of $w_j$ in $T_i$
        + Let $P(w_j | c_i) = (n_(i j) + 1) \/ (n_i + |V|)$
  ]
] <alg:naive-bayes-training>
==== Test dell'algoritmo Naive Bayes
La fase di test dell'algoritmo Naive Bayes è il seguente. \
Dato un documento di test _x_, si indica con _n_ il numero totale di occorrenze di parole presenti in _x_, e con $a_i$ la parola che compare alla $i$-esima posizione del documento. L'algoritmo assegna a $x$ la classe $c_i in C$ che massimizza il punteggio bayesiano:
$
  op("argmax", limits: #true)_(c_i in C) P(c_i) product_(i=1)^n P(a_i mid(|) c_i)
$
Moltiplicare tra loro molte probabilità, può portare a valori così piccoli da scendere sotto il minimo numero rappresentabile in virgola mobile, collassando verso 0. Poiché vale l'identità
$
log(x y) =  log(x) + log(y)
$
conviene effettuare i calcoli sommando i logaritmi delle probabilità anziché moltiplicare direttamente le probabilità. La classe che ottiene il punteggio finale più alto in log-probabilità resta comunque la più probabile, perchè la funzione logaritmo è strettamente crescente e quindi preserva l'ordinamento nell'operazione di argmax.
==== Calibrazione numerica delle probabilità a posteriori
I risultati della classificazione ottenuti selezionando la classe con probabilità a posteriori massima sono solitamente abbastanza accurati. A causa dell'inadeguatezza dell'ipotesi di indipendenza condizionale (che nella realtà die testi è spesso violata, poiché le parole sono correlate), le stime numeriche effettive delle probabilità a posteriori non sono accurate. Le probabilità in uscita tendono in genere a concentrarsi molto vicino a 0 oppure a 1.
=== Valutazione di un classificatore
La valutazione di un classificatore è sperimentale perchè il problema non ha una specifica formale che consenta un altro tipo di valutazione. La valutazione deve essere effettuata su dati di training. \
Definiamo la _classification accuracy_ come:
$
c / n
$
ove:
- $n$ è il numero totale di istanze nel testing;
- $c$ è il numero di istanze di testing classificate correttamente dal sistema.
I risultati possono variare in base all'uso di diversi training e testing sets. Solitamente si mediano i risultati ottenuti su diversi training e test sets per ottenere risultati più significativi. \
Le misure standard di efficacia per i classificatori sono tratte dall'Information Retrieval: _precision_ $(pi)$ e _recall_ ($rho$). $pi$ e $rho$ sono ottenuti mediando su tutte le categorie. $pi$ può essere pensata come la correttezza del classificatore, $rho$
#let frame(x, y) = (
  top: if y in (0, 2) or (y == 1 and x >= 2) or (y == 3 and x != 0) { 0.5pt },
  bottom: if y == 3 { 0.5pt },
  left: if x == 2 { 1.2pt } else { 0.5pt },
  // the "expert judgments" header cell starts at column 2 and spans to the right edge
  right: if x == 3 or (y == 0 and x == 2) { 0.5pt },
)

// small table: single category
#align(center)[
  #block(breakable: false)[
    #table(
      columns: 4,
      align: center + horizon,
      inset: (x: 9pt, y: 5pt),
      stroke: (x, y) => frame(x, y),
      table.cell(rowspan: 2, colspan: 2)[Category \ $c_i$],
      table.cell(colspan: 2)[expert judgments],
      [*YES*], [*NO*],
      [classifier], [*YES*], $T P_i$, $F P_i$,
      [judgments], [*NO*], $F N_i$, $T N_i$,
    )
  ]
]

#v(1.5em)

// large table: category set
#align(center)[
  #block(breakable: false)[
    #table(
      columns: 4,
      align: center + horizon,
      inset: (x: 12pt, y: 9pt),
      stroke: (x, y) => frame(x, y),
      table.cell(rowspan: 2, colspan: 2)[Category set \ $C = {c_1, dots, c_(|C|)}$],
      table.cell(colspan: 2)[expert judgments],
      [*YES*], [*NO*],
      [classifier], [*YES*],
      $ T P = sum_(i=1)^(|C|) T P_i $,
      $ F P = sum_(i=1)^(|C|) F P_i $,
      [judgments], [*NO*],
      $ F N = sum_(i=1)^(|C|) F N_i $,
      $ T N = sum_(i=1)^(|C|) T N_i $,
    )
  ]
]
e calcoliamo $pi$ e $rho$ come:
$
hat(pi)_i = (T P_i)/(T P_i + F P_i) quad hat(rho)_i = (T P_i)/(T P_i + F N_i)
$
Esistono due strategie fondamentali per aggregare le metriche di valutazione su un insieme di categorie $C$ in un problema di classificazione multiclasse/multilabel: *microaveraging* e *macroaveraging*. \
==== Microaveraging
Nel *microaveraging*, i conteggi dei _True Positive, False Positive_ e _False Negative_ vengono sommati globalmente su tutte le classi $abs(C)$ prima di calcolare precisione e recall. La microprecisione $hat(pi)^mu$ viene calcolata come:
$
hat(pi)^mu = (T P)/(T P + F P) = (sum_(i=1)^(abs(C)) T P_i)/(sum_(i=1)^(abs(C)) (T P_i + F P_i))
$
La micro-recall, $hat(rho)^mu$, viene calcolata come:
$
hat(rho)^mu = (T P)/(T P + F N) = (sum_(i=1)^(abs(C)) T P_i)/(sum_(i=1)^(abs(C)) (T P_i + F N_i))
$
Ogni singolo documento ha lo stesso peso, quindi il risultato è fortemente influenzato dalle *classi più frequenti*.
==== Macroaveraging
Nel *macroaveraging*, si calcolano prima la precisione $hat(pi)_i$ e la recall $hat(rho)_i$ separatamente per ciascuna categoria $c_i in C$, e poi se ne fa la media aritmetica semplice sul numero totale di categorie $abs(C)$. La macro-precisione, $hat(pi)^M$, viene calcolata come:
$
hat(pi)^M = (sum_(i=1)^(abs(C)) hat(pi)_i)/(abs(C))
$
La macro-recall, $hat(rho)^(M)$, viene calcolata come:
$
hat(rho)^M = (sum_(i=1)^(abs(C)) hat(rho)_i)/(abs(C))
$
Ogni categoria pesa in modo uguale nella media finale, indipendentemente dalla sua frequenza nel dataset. Di conseguenza, le prestazioni sulle classi *rare* hanno un impatto proporzionalmente molto maggiore rispetto al microaveraging.
==== K-Fold Cross-Validation
In linea teorica, test and training sets devono essere indipendenti ad ogni prova e questo richiede una notevole quantità di dati etichettati. \
Questa tecnica prevede il partizionamento dei dati in $K$ insiemi disgiunti. Si esiguono $K$ prove: ogni prova usa un diverso insieme per il testing, addestrando il sistema sugli altri $K - 1$ insiemi. Le metriche di valutazione sono mediate sulle $K$ prove. Questa procedura garantisce l'indipendenza. Tipicamente a $K$ viene assegnato il valore 10. \
Quindi, si partiziona $D$ ottenendo $K$ insiemi $T e_i$. Si applica iterativamente il train-and-test a
$
chevron.l T r_i = D - T e_i, T e_i chevron.r
$
L'efficacia del sistema è ottenuta mediando quella dei $K$ classificatori. \
Ottenere dataset etichettati non è facile. È interessante osservare come varia l'accuratezza predittiva di un classificatore in base al numero di istanze usate nella fase di learning. Le _curve di apprendimento_ rappresentano la precisione di classificazione su dati di test indipendenti (asse _Y_) rispetto al numero di esempi di training (asse _X_). Utilizzando la _K_-Fold le curve di learning vengono mediate sulle varie prove indipendenti. Per ogni prova generata dalla _K_-fold cross validation, si addestra il classificatore su frazioni del training set con un numero crescente di istanze, misurando l'accuratezza sui dati di test per ogni punto della curva di learning desiderata. \
Un esempio è mostrato nella seguente figura.
#figure(
image("images/learning_curve.png", width: 70%),
caption: [Curva di apprendimento]
)
= Introduzione a LLM e prompting
== Language model e LLM
=== Previsione della parola successiva e definizione di language model
Per chiarire cosa fa un _language model_, consideriamo due esempi. Se si chiede come completare \"_La capitale della Francia è_\", quasi tutti scrivono \"_Parigi_\", mentre per \"_Stamattina colazione ho preso_\" le risposte variano da persona persona. Quindi, alcune continuazioni risultano più probabili di altre e un _language model_ stima proprio questa probabilità con dei numeri.  \
Un language model prevede le parole in arrivo: a partire dall'inizio di una frase, assegna una probabilità a ogni possibile parola successiva del vocabolario, incluse quelle più improbabili. Un language model può attribuire una probabilità anche a una frase intera; mentre i primi modelli contavano quante volte una parola seguiva un'altra nei testi, gli LLM effettuano questa stessa stima mediante una rete neurale, mantenendo identico il compito di prevedere la parola successiva.
=== Definizione di LLM
Un _Large Language Model (LLM)_ è un language model molto grande, il cui compito resta invariato, e ciascuna delle tre parole ne esprime un aspetto costitutivo. _Language_ indica che il modello opera sul testo suddiviso in porzioni chiamate _token_; _Model_ indica che si tratta di una rete neurale di tipo _Transformer_ che calcola le probabilità; _Large_ indica che possiede moltissimi parametri addestrati su migliaia di miliardi di token. In sintesi, un language model assegna una probabilità a ogni possibile parola successiva e un LLM è un language model molto grande, restando aperta la questione di chi scriva le regole per calcolare tali probabilità.
== Machine learning e reti neurali
=== Regole scritte a mano, machine learning e limiti delle regole manuali
Nel caso di *regole scritte a mano* una persona pensa e redice ogni regola. Ad esempio sul problema delle classificazione delle e-mail (spam oppure no), una possibile regola scritta a mano potrebbe essere `SE contiene "viagra" ALLORA spam"`. Nel caso di *machine learning* una persona fornisce esempi, in questo caso e-mail già etichettate come spam o non spam, e l'addestramento estrae un modello e il modello decide sulle e-mail nuove. \
Se uno spammer scrive \"_V!agra_\" al posto di Viagra, un filtro basato su regole scritte a mano non fa scattare la regola e richiede che qualcuno ne scriva una nuova. Un filtro basato su _machine learning_ può anch'esso sbagliare sulle e-mail nuove, ma per aggiornarlo bastano nuovi esempi, aggiungendo le e-mail nuove e ripetendo l'addestramento. Poichè le regole di una lingua sono troppo numerose e ricche di ecceszioni per essere scritte a mano, i language model vengono appresi dai testi.
=== Apprendimento supervisionato, reti neurali, addestramento e inferenza
Un filtro che apprende dagli esempi rientra nell'*apprendimento supervisionato*, dove per ciascun esempio la risposta corretta è già nota. Il _training set_ è l'insieme deglie sempi etichettati. Nell'esempio delle e-mail, ogni e-mail è rappresentata da numeri detti _feature_, come il conteggio di determinate parole; il modello è una funzione che calcola dalle feature la probabilità che l'e-mail sia spam; l'addestramento regola i pesi per ridurre l'errore sul training set; su una nuova e-mail il modello calcola la probabilità e, se supera 0.5, la classifica come spam. \
Ciò che il modello ha appreso risiede nei valori dei pesi, lo stesso principio che vale per le reti neurali. \
Una *rete neurale* riceve numeri e restituisce numeri, e ciò che ha appreso è racchiuso nei pesi. Un esempio di rete neurale ridotta è la seguente.
#figure(
image("images/rete_neurale.png", width: 70%),
caption: [Un esempio di rete neurale ridotta]
)
Ogni unità calcola una somma pesata dei numeri in ingresso, aggiunge un termine costante e applica una funzione non lineare; ogni collegamento ha un peso, e i pesi sono i parametri del modello a cui ci si riferisce quando si parla di miliardi di parametri; il _deep learning_ consiste nell'impiegare molti strati in successione, ciascuno operante sull'output del precedente. \
Durante l'*addestramento* di una rete neurale, ripetuto su moltissimi esempi, la rete genera una previsione che viene confrontata con la risposta giusta per determinare l'errore e aggiustare un poco i pesi a ogni ciclo tramite _backpropagation_ con discesa del gradiante, così da ridurre l'errore. Durante l'*uso (inferenza)*, come accade ogni volta che si scrive a un chatbot, su un nuovo input i pesi rimangono fermi e la rete esegue soltanto il calcolo.
=== Self-supervision e gerarchia AI/ML/DL/LLM
Attraverso la *self-supervision*, da una singola frase si ottengono tanti esempi quante sono le parole da prevedere. Sulla frase \"_La capitale della Francia è Parigi_\", il contesto in ingresso si estende via via da \"La\" (con parola giusta _capitale_), a _La capitale_ (con parola giusta _della_) e così via fino a _La capitale della Francia è_ (con parola giusta _Parigi_). Poichè la risposta corretta è la parola che segue nel testo, non occorrono etichette scritte a meno e l'addestramento può avvenire su migliaia di miliardi di token raccolti dal web. \
Nella gerarchia tra *intelligenza artificiale, machine learning, deep learning* e *LLM*, l'intelligenza artificiale comprende macchine che svolgono compiti che richiedono intelligenza, il _machine learning_ riguarda modelli addestrati sui dati, il _deep learning_ riguarda reti neurali con molti strati e l'LLM è una rete profonda che prevede il token successivo. La tassonomia è mostrata nella seguente figura.
#figure(
image("images/gerarchia_ai.png", width: 70%),
)
== Token, vocabolario ed embedding
=== Tokenizzazione, Byte Pair Encoding e confronto tra lingue
Per convertire il testo in numeri in ingresso, e svolgere il percorso inverso dai numeri a un pezzo di testo in uscita, occorre compiere due scelte: in quali pezzi suddividere la frase e quale numero assegnare a ciascun pezzo. Le alternative per suddividere una frase in token sono;
- *Caratteri*: nessuna parola resta fuori dal vocabolario, ma l'unità è troppo piccola e le sequenze risultano molto lunghe.
- *Parole*: l'insieme delle parole non è chiuso e, all'aumentare del testo letto, emergono continuamente parole nuove mai viste.
- *Subword*: la frase viene suddivisa in pezzi di parola, lasciando come singolo token le parole frequenti e componendo le parole rare o mai viste con pezzi noti; questa è la soluzione adottat dagli LLM.
Il *Byte Pair Encoding (BPE)* opera in quattro passaggi:
+ Si parte dai singoli caratteri.
+ Si contano le coppie di pezzi adiacenti in molti testi senza attraversare i confini tra parole.
+ La coppia più frequentre diventa un nuovo pezzo.
+ Si ripete il ciclo per un numero fissato di volte.
Il vocabolario finale è dato dai simboli inziali più un nuovo pezzo per ogni unione.
#let rows = (
  ([], [], `g  a  t  t  o`),
  ([t + t #sym.arrow.r *tt*], [18], `g  a  tt  o`),
  ([tt + o #sym.arrow.r *tto*], [16], `g  a  tto`),
  ([a + tto #sym.arrow.r *atto*], [13], `g  atto`),
  ([g + atto #sym.arrow.r *gatto*], [5], `gatto`),
)

#figure(
  table(
    columns: (auto, auto, auto),
    align: left + horizon,
    inset: (x: 10pt, y: 7pt),
    // only horizontal lines
    stroke: none,
    table.hline(stroke: 0.8pt),
    table.header([*Unione*], [*Volte*], [*«gatto» diventa*]),
    table.hline(stroke: 0.5pt),
    ..rows.flatten(),
    table.hline(stroke: 0.8pt),
  ),
  kind: table,
  caption: [
    Esempio calcolato su cinque parole: gatto ×5, matto ×4, fatto ×4, tatto ×3, gatti ×2. Dopo quattro unioni «gatto» è un pezzo unico, «gatti» resta g + a + tt + i. Il pezzo «atto» serve anche per «matto» e «fatto».
  ],
)
Consideriamo il seguente esempio:
#let tok(s) = box(
  stroke: 0.4pt,
  inset: (x: 3pt, y: 3pt),
  radius: 2pt,
  raw(s),
)

#let line(label, tokens, n) = (
  label,
  tokens.map(tok).join(h(2pt)),
  [*#n token*],
)

#table(
  columns: (auto, 1fr, auto),
  align: (left + horizon, left + horizon, right + horizon),
  inset: (x: 8pt, y: 8pt),
  stroke: none,
  ..line(
    [Inglese · GPT-2],
    ("The", "_capital", "_of", "_France", "_is", "_Paris"),
    6,
  ),
  ..line(
    [Italiano · GPT-2],
    ("La", "_capit", "ale", "_de", "lla", "_Franc", "ia", "_è [1/2]", "[2/2]", "_Par", "igi"),
    11,
  ),
  ..line(
    [Italiano · GPT-4o],
    ("La", "_capitale", "_della", "_Francia", "_è", "_Par", "igi"),
    7,
  ),
)
Notiamo che restano interi i pezzi frequenti *nei testi usato* per costruire il vocabolario. Se sono quasi tutti in inglese, l'italiano viene spezzato. Una frase divisa in più token richiede più calcolo.
=== Vocabolario, limiti degli ID e dei vettori one-hot, embedding e posizione
Il *vocabolario* è l'elenco chiuso dei token conosciuti dal modello, dove il numero di riga costituisce l'*ID*; viene costruito una solta volta prima dell'addestramento e rimane fisso. Il modello può leggere e scrivere solo sequenze di questi token, componendo parole nuove con i pezzi dell'elenco, e usa il vocabolario due volte: per leggere (ogni token in ingresso è una riga) e per scrivere (un punteggio per ogni riga). \
Fornire direttamente gli ID alla rete non funziona perchè gli ID sono etichette come i numeri di matricola. Anche i *vettori one-hot*, vettori lunghi quanto il vocabolario, fatti di tutti 0 e un solo 1, hanno limiti: tutti i token risultano ugualmente distanti tra loro (_gatto_ è lontano da _cane_ quanto _Francia_) e nei modelli servono soltanto a selezionare una riga della tabella degli _embedding_, mentre occorre un vettore più piccolo in cui token simili abbiano numeri simili. \
L'*embedding* è un vettore compatto di numeri reali, anche negativi, collocato in una tabella con una riga per token dove l'ID indica quale riga prelevare. I valori della tabella si apprendono dai dati al pari degli altri pesi: partono casuali e l'addestramento li regola affinché token usati in modo simile abbiano vettori simili. Visualizzando gli embedding come punti in uno spazio, i token usati in modo simile si trovano vicini, come _pizza, pasta e pane_. Sul piano geometrico compaiono analogie come `Parigi - Francia + Italia` che cade vicino _Roma_, oppure `re - uomo + donna` $approx$ `regina`: ciò funziona bene con parole frequenti e con alcune relazioni, ma funziona male per molte altre e gli _embedding_ riproducono anche stereotipi presenti nei testi, per esempio sulle professioni. Alla base c'è l'*ipotesi distribuzionale* secondo cui parole che compaiono in contesti simili tendono ad avere significati simili e gli embedding apprendono proprio nell'ambito del compito di previsione. \
A ciascun embedding si somma componente per componente un *vettore della posizione*, della stessa lunghezza, che dipende solo dalla posizione del token, facendo sì che lo stesso token in due posizioni diverse entri nella rete con due vettori differenti. Tuttavia, gli embedding fissi sono uguali in ogni frase: lo stesso token ha lo stesso embedding, mentre il significato dipende dalla parole circorstanti e richiede un meccanismo che aggiorni ciascun vettore guardando il resto della frase.
== Il Transformer
=== Ruolo del contesto, limiti di RNN/LSTM e elaborazione parallela
Per capire cosa significhi _porta_ in _La porta è nuova_ e in _Marco porta la pizza_, si attribuisce più peso ad alcune parole intorno, e il _Transformer_ svolge questo compito tramite il meccanismo chiamato _attention_. I modelli più diffusi per il testo fino al 2017 erano le reti ricorrenti (*RNN*), che leggono i token in ordine e a ogni passi calcolano uno stato nascosto a partire dallo stato precedente e dal token corrente. Uno schemna è mostrato nella seguente figura:
#figure(
image("images/rnn.png", width: 70%),
caption: [RNN]
)
Le RNN sono lente perchè il passo 5 attende il passo 4 e i passi non si calcolano in parallelo, e inoltre tra due parole lontane l'informazione deve attraversare tutti passi intermedi; le *LSTM*, varianti progettate per ricordare più a lungo, riducono ma non eliminano il problema. \
Il *Transformer* rinuncia alla ricorrenza e si basa unicamente sull'_attention_: ogni token guarda direttamente tutti gli altri (_self-attention_), tutti i token si elaborano in parallelo come richiesto dalle GPU, due parole lontano sono collegate in un solo passo.
=== Self-attention, embedding contestuali, query/key/value, multi-head e ordine delle parole
Nella *self-attention*, per aggiornare il vettore di un token, il modello calcola un peso per ciascun token della frase con pesi che sommano a 1 e ottiene il nuovo vettore come media pesata dei vettori di tutti i token della stessa sequenza, da cui il termine _self_, perchè i token guardano gli altri token della stessa sequenza. In questo modo il nuovo vettore di _porta_ incorpora anche un po' di _La_ e molto di _nuova_. Un esempio è mostrato nella seguente figura:
#figure(
image("images/self_attention.png", width: 70%),
caption: [Meccanismo di self-attention]
)
Ne derivano *embedding contestuali*, per cui lo stesso embedding statico in ingresso genera vettori diversi in uscita a seconda della frase; ad esempio _porta_ come oggetto in _La porta è nuova_ e _porta_ come azione in _Marco porta la pizza_ con pesi mostrati nella seguente figura:
#figure(
image("images/esempio_embedding.png", width: 70%),
caption: [Embedding contestuali]
)
Per ciascun token, tramite tre matrici di pesi apprese dai dati, il modello ricava tre vettori:
- *Query*: ciò che il token cerca negli altri token.
- *Key*: ciò che il token espone al confronto con le query.
- *Value*: ciò che il token trasmette a chi lo seleziona.
Il meccanismo opera come una ricerca in cui la query è la domanda, le key sono le voci di un indice e i value sono i documenti, e ciò che un token cerca si apprende in addestramento come gli altri pesi. Il calcolo dell'attention procede in tre fasi:
+ *confronto* tramite prodotto scalare tra la query di _porta_ e la _key_ di ogni token per ottenere un punteggio per token;
+ *pesi* tramite _softmax_ che converte i punteggi in pesi sommati a 1;
+ *somma* dei _value_ ciascuno moltiplicato per il proprio peso, prendendo un po' di ciascun value in proporzione al punteggio.
Con la *multi-head attention*, l'attention viene calcolata più volte in parallelo con pesi diversi, dove ogni calcolo è una testa: all'interno dello stesso strato i risultati delle teste vengono concatenati e riportati alla dimensione del vettore del token, lavorando ciascuna testa su vettori più piccoli così che il costo totale resti simile a quello di una testa sola.
#figure(
image("images/multi_head.png", width: 70%),
caption: [Multi-head attention]
) <fig:multi-head>
Sebbene nell'esempio della figura @fig:multi-head una testa sembri dare più peso a chi compie l'azione e l'altra a cosa viene portato, in un modello reale nessuno assegna un ruolo alle teste e molte sono difficili da interpretare. \
Togliendo il vettore della posizione, l'_attention_ da sola non distingue _Anna vede Marco_ da _Marco vede Anna_, perchè i pesi derivano dal confronto tra _query_ e _key_ (quindi dal contenuto dei token) e non dalla posizione; a questo serve il vettore della posizione, mentre negli LLM ogni token guarda solo quellio che lo precedono, il che offre già qualche informazione sull'ordina ma non sostituisce i vettori di posizione.
=== Blocco del Transformer, rete feed-forward, impilamento, interpretabilità e generazione
Un *blocco del Transformer* comprende la _multi-head self-attention_ (dove più teste lavorano in parallelo ed è l'unico punto in cui un token riceve informazioni dagli altri) e la _rete feed-forward_ (che rielabora il vettore di ciascun token uno alla volta); il risultato di ciascun componente si somma al vettore del token (_residual stream_), mentre la normalizzazione applicata prima di ogni componente serve ad addestrare reti molto profonde. Lo schema di un transformer è il seguente:
#figure(
image("images/blocco_transformer.png", width: 70%),
caption: [Il blocco del Transformer]
)
La *rete feed-forward* interviene dopo l'attention sul vettore di un token alla volta; entra il vettore di _Francia_ (di dimensione _d_), passa per uno _strato largo_ di circa $4 dot.c d$ unità dove un'unità riconosce di cosa si parla e si attiva, aggiungendo al vettore ciò che il modello sa su _Francia_, e il risultato si somma al vettore di _Francia_. Mentre l'attention sposta informazioni tra i token, la rete feed-forward aggiunge al vettore di un token quanto memorizzato nei pesi.
#figure(
image("images/rete_ff.png", width: 70%),
caption: [Rete feed-forward]
)
Impilando $N$ *blocchi del transfomer in sequenza*, ciascun blocco legge il vettore di un token e vi aggiunge qualcosa, combinando un passo dopo l'altro le informazioni raccolte. Nei blocchi inferiori il vettore descrive soprattutto il token stesso e si riconoscono schemi superficiali, mentre nei blocchi superiori il vettore descrive soprattutto il token successivo ed emergono schemi legati al significato. \
Nei modelli reali, però, osservare i calcoli interni è complesso perchè una singola unità può rispondere a fenomeni privi di legame apparente tra loro, come citazini accademiche, dialoghi in inglese, richieste HTTP, in quanto i concetti sono distribuiti su molte unità. Con strumenti dedicati si possono talvolta osservare passaggi intermedi, ma il metodo coglie solo una parte del calcolo e richiede oer di lavoro per un _prompt_ di poche decine di parole; la struttura è nota, ma i calcoli interni restano oggetto di ricerca. \
Per passare dal vettore finale alle *probabilità sul vocabolario*, si prende il vettore finale dell'ultimo token in ingresso e msi calcola un punteggio, chiamato _logit_, per ogni riga del vocabolario, di solito usano la setssa tabella degli embedding letta al contrario, mentre una funzione _softmax_ trasforma i punteggi in probabilità, poichè il token da scrivere non ha ancora un vettore e la previsione si legge dall'ultimo token letto. \
Nella *generazione autoregressiva*, a ogni passo entra l'intero testo scritto fino a quel momento ed esce un solo token; ogni token può guardare solo qeulli scritti prima di lui, il token scelto viene aggiunto in fondo all'ingresso diventando l'ultimo per il passo successiva e la generazione termina quando esce un token di fine. \
Con gli stessi componenti si realizzano tre architetture:
+ *encoder-decoder*: legge una sequenza e ne scrive un'altra;
+ *solo encoder*: ogni token guarda entrambe le direzioni, come BERT addestrato a indovinare parole nascoste per rappresentare e analizzare un testo;
+ *solo decoder*; ogni token guarda solo quelli precedenti e scrive un token ala volta: i modelli GPT e gli LLM usati ogni giorno.
L'affermazione degli LLM è stata resa possibile dalla convergenza di tre fattori: *algoritmo, dati* (enorme quantità di testo sul web) e *calcolo* (GPU per calcoli paralleli), che insieme consentono reti con miliardi di parametri.
== Addestramento di un LLM
=== Le tre fasi dell'addestramento
Partendo da pesi casuali, un assistente si ottiene attraverso tre fasi di addestramento:
+ *Pre-training*: su migliaia di miliardi di token presi dal web, in ogni posizione il modello prevede il token successivo in parallelo; l'errore misura quanto era bassa la probabilità assegnata al token vero e per ridurlo si aggiustano tutti i pesi, compresa la tabella degli embedding, ottenendo un *modello base* capace di continuare un testo in modo plausibile. In addestramento, per evitare che il modello copi la risposta già presente nella frase, e perchè durante l'uso quel token non c'è ancora, i token successivi vengono nascosti con la *maschera casuale*, così l'uscita dipende solo da ciò che precede e le previsioni per tutte le posizioni si calcolano in una volta sola. Se si scrive _Qual è la capitale della Francia?_ a un modello base, esso può proseguire con _Parigi_, oppure continuare come un elenco di domande (_E quella della Germania?_), perchè risponde alle istruzioni solo dopo le fasi successive.
+ *Instruction tuning*: tramite coppie istruzione-risposta, scritte da persone o ricavate da dataset esistenti o generate con altri modelli, usando l'istruzione come contesto e calcolando l'errore solo sui token della risposta, a un costo pari a una piccola frazione del _pre-training_, il modello impara a seguire le istruzioni in generale, anche su tipi di compito tenuti fuori dall'addestramento.
+ *Apprendimento delle preferenze (RLHF)*: per render la risposta anche utile, onesta e non dannosa, si articola in tre passaggi:
	+ _giudizi_ di persone che confrontano più risposte allo stesso prompt e le ordinano,
	+ un _reward model_ che impara da quei giudizi a dare un punteggio a qualsiasi risposta (necessario perchè nel passo successivo l'LLM genera di continuo risposte nuove chhe sarebbe troppo costoso far giudicare ogni volta a una persona),
	+ _aggiustamento_ dell'LLM tramite _reinforcement learning (Reinforcement Learning from Human Feedback)_ per ottenere punteggi più alti dal reward model.
Nello studio che ha reso noto RLHF, le risposte del modello così addestrato erano preferite a quello del modello di partenza nell'85% dei confronti, ma lo studio avverte che il modello continua a inventare fatti e a fare errori semplici. Tra i *metodi senza reward model, DPO* (_Direct Preference Optimization_) fa apprendere all'LLM direttamente dalle coppie risposta preferita e ripsposta scartata senza reward model né reinforcement learning, con varianti quali *IPO* (_Identity Preference Optimization_), *KTO* (_Kahneman-Tversky Optimization_), *ORPO* (_Odds Ratio Preference Optimization_) e *SimPO* (_Simple Preference Optimization_).
=== Dimensione dei parametri, tipi di disponibilità, pesi fermi
I modelli di architettura recenti hanno miliardi di parametri, mentre per i modelli proprietari più recenti questi numeri non sono pubblici: più parametri comportano maggiori necessità di dati, calcolo e costi. In base a ciò che viene reso disponibile dopo l'addestramento, si distinguono modelli *proprietari* (usati come servizio, con pesi e architettura riservati, come GPT, Gemini o Claude), *open weights* (pesi scaricabili ed eseguibili, con dati e codice di addestramento riservati) e *open source* (pesi, codice di addestramento e descrizione dettagliata dei dati), per cui il termine open va sermpre precisato indicando cosa sia aperto. \
Se si corregge l'errore di un chatbot in una conversazione e il giorno dopo si apre una conversazione nuova, di suo il modello non lo ricorda: durante l'uso i pesi restano fermi e la correzzione era nel testo della conversazione precedente. Anche quando alcune applicazioni salvano appunti sull'utente e li reinseriscono nel testo delle conversazioni successive, i pesi non cambiano; per lo stesso motivo il modello conosce il mondo solo fino alla data dei suoi dati tutto ciò che sa in più passa al testo che gli viene fornito. Il _pre-training_ prevede il token successivo su un'enorme mole di testo producendo un modello base, l'_instruction tuning_ e le preferenze lo trasformano in un assistente e, terminato l'addestramento, i pesi restano fermi.
== La generazione del testo
=== Decoding, greedy decoding, sampling e temperatura
A fronte della stessa richiesta, ad esempio _Scrivi l'inizio di una storia_, lo stesso modello calcola le stesse probabilità entrambe le volte, ma può generare testi differenti perchè il token da scrivere viene estratto a sorte secondo quelle probabilità mediante il *decoding*, e il token estratto rientra nell'ingresso facendo divergere le continuazioni. \
Il *greedy decoding* sceglie sempre il token più probabile prducendo con lo stesso ainzio sempre lo stesso testo, generico e ripetitivo, ed è poco usato con gli LLM. Il *sampling* estrae a sorte secondo le probabilità, rendendo il testo più vario, ma nel vocabolario reale i token poco probabili sono moltissimi e insieme pesano, così ogni tanto può uscirne uno che rende strana la frase; gli LLM estraggono a sorte dopo aver regolato la distribuzione. \
La *temperatura* modifica la distribuzione rendendola più appuntita o più piatta: sotto 1 la concetra sui token più probabili (più prevedibile), mentre sopra 1 la appiattisce (più varia, ma con più errori). Per temperature maggiori di 0 si dividono i logit per la temperatura e poi si applica la softmax, mentre temperatura pari a 0 è un caso a parte in cui non si usa la formula e si prende sempre il token più probabile.
=== Top-k, top-p sampling
Poichè nel vocabolario reale la coda contiene moltissimi token poco probabili, il *top-k sampling* mantiene i $k$ token più probabili e ricalcola le probabilità affinchè sommino a 1, mentre il *top-p (nucleus sampling)* mantiene il gruppo più piccolo di token la cui probabilità totale raggiunge la soglia $p$, così da avere più candidati quando il modello è incerto e meno quando è sicuro. Si estrae poi a sorte solo tra i token rimasti, spesso combinando top-k, top-p e temperatura.
== Prompt, conversazione e contesto
=== Prompt, few-shot/zero-shot, system prompt, turni e finestra di contesto
Il *prompt* è il testo dato in ingresso al modello, che lo continua un token alla volta lasciando fermi i pesi, e può comprendere *istruzioni* (come _Riassumi questo testo in due frasi_), *esempi* (come _Ecco un riassunto fatto bene_) e *materiale* (un testo da riassumere, una tabella, ecc.). Inserire esempiu nel prompt si chiama *few-shot prompting*, mentre non inserirne si dice *zero-shot*; bastano pochi esempi per mostrare compito e formato della rispsota, e ciò che iul modello ne ricava svanisce al termine della conversazione. \
Il *system prompt* è la prima istruzione, redatta da chi costruisce l'applicazione e di solito non visibile all'utente, che fissa compito, ruolo e tono (ad esempio _Sei l'assistente della segreteria studenti. Rispondi in breve_). Il _system prompt_ e i turni di _Utente_ e _Assistente_ confluiscono in un'unica sequenza di token: a ogni turno rientra nel modello l'intera conversazione dall'inizio e il modello scrive il turno successivo dell'assistente, ricordando la conversazione proprio perchè la rilegge per intero a ogni turno. \
Il *contesto* è tutto il testo letto dal modello in un passo, e la sua lunghezza massima è la *finestra di contesto*. Una finestra più lunga costa di più perchè ogni token viene confrontato con tutti quelli che lo precedono e il calcolo cresce con il quadrato della lunghezza; quando la conversazione supera la finestra, l'applicazione deve rimuovere o riassumere il testo più vecchio, chhe per il modello smette di esistere.
=== Limiti di un modello senza strumenti
Un modello senza strumenti e con dati fermi a un anno fa risponde bene a domande la cui risposta è nei dati di addestramento, ma non a eventi successivi ai dati o a informazioni contenute in un documento mai letto, rischiando comunque di scrivere una risposta plausibile ma sbagliata. I tre limiti principali di un modello senza strumenti riguardano:
- *Fatti recenti*: i dati si fermano a una certa data e ciò che è accaduto dopo non è presente.
- *Documenti privati*: e-mail, cartelle cliniche e documenti aziendali non figuravano nei dati.
- *Allucinazioni*: testo scorretto scritto con sicurezza, con fatti e persone inesistenti senza indicare le fonti e senza dire _non lo so_ perchè addestrato a continuare il testo in modo plausibile, continuazione che esiste sempre.
= Recommender Systems
== Information Overload
Con il passare del tempo la crescita continua dei dati digitali ha un impatto sull'attività quotidiana degli utenti. Una statistica aggiornata al 2026 calcola che il volume annuo di dati generati nel mondo raggiunge circa 274.4 ZB a fronte di una capacità di storage installata nel 2026 di circa 13 ZB. \
Questo aumento massiccio di dati, spesso eterogenei e non strutturati, genera il fenomeno dell'*information overload*. A questo si lega il *paradox of choice* di Barry Schwartz, secondo cui un'abbondanza eccessiva di alternative può disorientare e ridurre la soddisfazione nella scelta. Le conseguenze dirette di questo sovraccarico sono la difficoltà di analizzare manualmente volumi così grandi di dati, il tempo richiesto per trovare le informazioni rilevanti e la fatica nell'estrarre insight e prendere buone decisioni. \
== Information Retrieval, Information Filtering e definizione del problema
=== Intelligent Information Access
L'*intelligent information access* riunisce discipline quali _information retrieval, information filtering, user modeling, natural language processing, AI_ e _machine learning_, includendo oggi anche _large language models, AI agents, multimodal information access_ e dimensioni di _responsibile & trustworthy_, per prendere buone decisioni in presenza di _information overload_. \
Passando dall'_information retrieval_ all'_information filtering_ mira a esporre gli utenti soltanto alle informazioni rilevanti per loro, come filtri sui risultati di ricerca, filtri e-mail basati su profili personali o filtri in e-commerce, indirizzando automaticamente le informazioni di maggior valore in base al modello dell'utente.
=== Confronto tra IR e IF
L'_information retrieval_ nasce per un bisogno informativo dinamico e specifico su fonti relativamente stabili e non strutturate, rappresentato da _query_, con l'obiettivo di selezionare gli item rilevanti per la query, un uso _ad hoc_, utenti spesso occasionali o non noti al sistema e un database relativamente statico; l'_information filtering_, invece, risponde a un bisogno stabile e specifico su fonti dinamiche e non strutturate, rappresentato da _profili_, con l'obiettivo di scartare gli item non rilevanti o raccogliere quelli rilevanti, un uso ripetitivo, utenti di lungo periodo e profilati e un database molto grande e dinamico. \
Nello scenario attuale anche l'_information retrieval_ presenta uso ripetitivo, utenti di lungo periodo e profilati e datbase molto grandi e dinamici, pur restando ambiti strettamente collegati e orientati allo stesso fine di ottimizare l'accesso a fonti non strutturate.
=== Applicazioni odierne e casi d'uso commerciali
Tra i sistemi pioneristici compaiono *Grundy* e *Tapestry* (uso del _collaborative filtering_ per ordinare i messaggi di posta elettronica in base ai comportamenti e agli interessi dell'utente). Tra gli esempi odierni di _information filtering_ e _recommender systems_ vengono indicati i *filtri antispam* (che filtrano e-mail indesiderate tramite parole chiave, reputazione del mittente e pattern di _machine learning_), i *feed personalizzati* di notizie e social (che filtrano e ordinano contenuti in base a interessi, _engagement_ e connessioni) e le *raccomandazioni di prodotti e contenuti*.
=== Formulazione del problema, passaggio al ranking e prospettive di valore
Secondo la definizione di Burke, i _recommender systems_ guidano l'utente in modo personalizzato verso oggetti interessanti o utili in un ampio spazio di opzioni. Secondo la definiziione di Kangas, i recommender systems evidenziano i suggerimenti personalizzati ottenuti abbinando gli item a profili o gruppi di utenti. Nella formulazione più comune, il problema viene ricondotto alla stima delle valutazioni per gli item non ancora visti o valutati da un utente. \
Più formalmente, dato un insieme di utenti $U = brace.l u_1, dots, u_M brace.r$ e un insieme di item $X = brace.l x_1, dots, x_N brace.r$, si mira a stimare una funzione di utilità $f: U times X -> R$ per predire quanto un utente apprezzerà un item sconosciuto e raccomandare per ciascun utente $u in U$ l'item $x'_u = "argmax"_(x in X)f(u, x)$. \
==== Passaggio dal rating prediction al ranking
Agli utenti, spesso, interessa cosa scegliere più che il numero esatto di stelle assegnato, specie per item poco rilevanti, previsioni accurate dei voti non garantiscono necessariamente buone raccomandazioni o l'ordinamento migliore, e i sistemi reali presentano tipicamente liste *Top-N*. Nel valutare quando un suggerimento sia buono, si contrappongono e si bilanciano la *prospettiva dell'utente*, orientata a soddisfazione, novità, diversità e a massimizzare rilevanza, piacere e scoperta, e la *prospettiva del provider*, orientata a massimizzare profitto, _engagement, retention_ ed _fairness_, ricercando un bilanciamento ottimale tra _user value_ e _business value_.
== Architettura e tassonomia dei Recommnder Systems
Un _recommender system_ elabora *dati utente* (profilo come età, località e interessil rating/feedback come like, valutazioni e recensioni; acquisti passati; comportamenti come valutazioni, click e tempo trascorso) e *dati del catalogo item* (ad esempio libri, abbigliamento, elettronica, film, descritti tramite metadati come categoria, brand e descrizione, caratteristiche di contenuto come testo, immagini e attributi, e popolarità come numero di visualizzazioni o acquisti), impara le preferenze dell'utente, analizza le caratteristiche degli item, predice la rilevanza, ordina gli item e seleziona le raccomandazioni *Top-N*.
=== Paradigmi, modelli e approcci trasversali
La tassonomia degli algoritmi distingue anzitutto tra metodi *non-personalized* e *personalized*. Gli algoritmi personalizzati si leggono lungo due dimensioni complementari: il *paradigma* di produzione della raccomandazione, _memory-based_, che non apprende un modello ma usa direttamente i dati osservati e la similarità, oppure _model-based_, che apprende un modello parametrico dei dati per predire le preferenze, e il *modello di raccomandazione*, articolati in *collaborative filtering* (basato su interazioni utente-item e dati della comunità), *content-based* (basato su caratteristiche di item o utenti) e *hybrid* (combinazione di più input, modelli di conoscenza e meccanismi, con evoluzioni _knowledge-aware_ anche multimodali). A questi si affiancano approcci trasversali quali _sequential / session-based (Transformers), context-aware, multimodal_ e _lim-enhanced / generative_.
== Collaborative Filtering
=== Principio di base e intuizione del User-Based CF
Approfondendo il *collaborative filtering (CF)*, il principio di fondo è ricorrere alla \"_wisdom of the crows_\". Le lettere di raccomandazione o le recensioni che gli utenti esprimano valutazioni implicitamente o esplicitamanete e che chi ha avuto gusti simili in passati avrà gusti simili in futuro. Un esempio è il seguente.
#figure(
image("images/cf.png", width: 70%),
)
Questo esempio evidenzia come utenti con preferenze comuni (ad esempio _User 2_ e _User 4_ che condividono l'apprezzamento per _item 3_ e _item 4_) portino a individuare potenziali raccomandazioni. \
Gli approcci di _pure CF_ prendono in ingresso esclusivamente una matrice di rating utente-item e producono una previsione numerica del gradimento o una lista *top-N*. \
Nel *user-based collaborative filtering* (o _user-based nearest-neighbor CF_), dato un utente attivo come _Alice_ e un item non ancora visto o valutato come _item 5_ (su una matrice con _Alice_ e _User 1 - User 4_ valutati su _item 1 - item 5_), si cercano i vicini con gusti simili che hanno valutato l'item target e si stima la preferenza dell'utente attivo (assumendo stabilità e coerenza delle preferenze nel tempo). Le domande centrali riguardano come misurare la similarità, quanti vicini considerare e come generare la predizione. Un esempio è rappresentato nella seguente tabella.
#let rows = (
  ("Alice", "5", "3", "4", "4", "?"),
  ("User1", "3", "1", "2", "3", "3"),
  ("User2", "4", "3", "4", "3", "5"),
  ("User3", "3", "3", "1", "5", "4"),
  ("User4", "1", "5", "5", "2", "1"),
)

#align(center)[
  #table(
    columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr),
    align: center + horizon,
    inset: (x: 10pt, y: 6pt),
    stroke: 0.5pt,
    table.header([], [*Item1*], [*Item2*], [*Item3*], [*Item4*], [*Item5*]),
    table.hline(stroke: 1.5pt),
    ..rows.at(0).map(v => [#v]),
    table.hline(stroke: 1.5pt),
    ..rows.slice(1).flatten().map(v => [#v]),
  )
]
=== Misure di similarità tra utenti ed esempi di calcolo
==== Correlazione di Pearson
La *correlazione di Pearson* misura la correlazione lineare tra i vettori di rating (valori tra -1 e 1), tenendo conto della media dei voti di ciascun utente:
$
#let num = $sum_(p in P)(r_(a, p) - overline(r)_a)(r_(b, p) - overline(r)_b)$
#let denom = $sqrt(sum_(p in P)(r_(a, p) - overline(r)_a)^2)sqrt(sum_(p in P)(r_(b, p) - overline(r)_b)^2)$
"sim"(a, b) = num / denom
$
dove
- $a, b$ sono utenti;
- $r_(a, p)$ è il rating dell'utente $a$ per l'item $p$;
- $overline(r)_x$ è il rating medio dell'utente $x$;
- $P$ è l'insieme degli item valutati sia da $a$ che da $b$.
La seguente tabella mostra un esempio del calcolo delle similarità mediante la correlazione di Pearson.
#let alice = ("Alice", "5", "3", "4", "4", "?")
#let users = (
  ("User1", "3", "1", "2", "3", "3", "0.85"),
  ("User2", "4", "3", "4", "3", "5", "0.70"),
  ("User3", "3", "3", "1", "5", "4", "0.00"),
  ("User4", "1", "5", "5", "2", "1", "−0.79"),
)

#align(center)[
  #table(
    columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr, auto, auto),
    align: center + horizon,
    inset: (x: 10pt, y: 6pt),
    // borders only on the first six columns; the last two hold arrows and labels
    stroke: (x, y) => if x < 6 { 0.5pt } else { none },
    table.header([], [*Item1*], [*Item2*], [*Item3*], [*Item4*], [*Item5*], [], []),
    table.hline(end: 6, stroke: 1.5pt),
    ..alice.map(v => [#v]), [], [],
    table.hline(end: 6, stroke: 1.5pt),
    ..users
      .map(u => (
        ..u.slice(0, 6).map(v => [#v]),
        $arrow.l.long$,
        table.cell(align: left)[sim = #u.at(6)],
      ))
      .flatten(),
  )
]
==== Similarità del coseno e coseno centrato sulla media
La *similarità del coseno*, detta _cosine similarity_, misura il coseno dell'angolo $theta$ tra due vettori di rating:
$
"sim"(u, v) = (u dot.c v)/(norm(u)norm(v))
$
Consideriamo la seguente tabella.
#let rows = (
  ("Alice", "5", "3", "4", "4", "?"),
  ("User1", "3", "1", "2", "3", "3"),
  ("User2", "4", "3", "4", "3", "5"),
  ("User3", "3", "3", "1", "5", "4"),
  ("User4", "1", "5", "5", "2", "1"),
)

// rows whose name is highlighted in the image
#let highlighted = ("Alice", "User2", "User4")

#align(center)[
  #table(
    columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr),
    align: center + horizon,
    inset: (x: 10pt, y: 8pt),
    stroke: 0.5pt,
    table.header([], [*Item1*], [*Item2*], [*Item3*], [*Item4*], [*Item5*]),
    ..rows
      .map(r => (
        if r.at(0) in highlighted { [*#r.at(0)*] } else { [#r.at(0)] },
        ..r.slice(1).map(v => [*#v*]),
      ))
      .flatten(),
  )
]
Nell'esempio su `Item1 - Item4` (`Item5` è escluso perchè non valutato da Alice):
- Confrontando Alice su User2 otteniamo: $ "sim(Alice, User2)" = (57)/(sqrt(66) times sqrt(50)) approx 0.992 $
- Confrontando Alice con User4 otteniamo: $ "sim(Alice, User4)" = (48)/(sqrt(66) times sqrt(55))approx 0.797 $
La scelta tra il coefficiente di Pearson e la similarità del coseno dipende dallo scenario. Il *Mean-Centered Cosine* calcola la similarità del coseno sui voti centrati rispetto alla media per rimuovere i _bias_ di valutazione degli utenti.
Ci sono diverse misure di similarità che sono descritte brevemente nella seguente tabella.
#let lc = text(size: 0.85em)[_(meno comune)_]

// scales the body down only if it is wider than the available width
#let fit(body) = layout(size => {
  let m = measure(body)
  if m.width > size.width {
    scale(size.width / m.width * 100%, reflow: true, body)
  } else {
    body
  }
})

#figure(
  table(
    columns: (3.2cm, 1.2fr, 1fr),
    align: (left + horizon, center + horizon, left + horizon),
    inset: (x: 8pt, y: 10pt),
    stroke: 0.5pt,
    table.header([*Misura di similarità*], [*Formula*], [*Breve descrizione*]),

    [*Correlazione di Pearson*],
    fit($ "sim"_P (u, v) = (sum_i (r_(u,i) - overline(r)_u)(r_(v,i) - overline(r)_v)) / (sqrt(sum_i (r_(u,i) - overline(r)_u)^2) sqrt(sum_i (r_(v,i) - overline(r)_v)^2)) $),
    [Misura la *correlazione lineare* tra due vettori di valutazioni, tenendo conto della valutazione media degli utenti.],

    [*Correlazione di Spearman* \ #lc],
    fit($ "sim"_S (u, v) = 1 - (6 sum_i d_i^2) / (n (n^2 - 1)) $),
    [*Correlazione di rango* che misura la *relazione monotona* tra le valutazioni di due utenti. Usa i ranghi delle valutazioni (non i loro valori effettivi), rendendola più *robusta ai cambi di scala* e agli *outlier*.],

    [*Similarità del coseno*],
    fit($ "sim"_C (u, v) = (bold(r)_u dot bold(r)_v) / (norm(bold(r)_u) norm(bold(r)_v)) $),
    [Misura il coseno dell'*angolo* tra due vettori di valutazioni, catturandone l'orientamento (accordo).],

    [*Coseno centrato sulla media*],
    fit($ "sim"_(M C) (u, v) = (sum_i (r_(u,i) - overline(r)_u)(r_(v,i) - overline(r)_v)) / (sqrt(sum_i (r_(u,i) - overline(r)_u)^2) sqrt(sum_i (r_(v,i) - overline(r)_v)^2)) $),
    [Similarità del coseno calcolata su valutazioni *centrate sulla media*, rimuovendo i bias di valutazione degli utenti.],

    [*Correlazione $tau$ di Kendall* \ #lc],
    fit($ "sim"_K (u, v) = (n_c - n_d) / binom(n, 2) $),
    [Correlazione di rango che confronta il numero di coppie di elementi *concordanti* ($n_c$, stesso ordine) e *discordanti* ($n_d$, ordine opposto). In genere è *più robusta ai pareggi* di Spearman.],
  ),
  kind: table,
  caption: [Altri metodi del calcolo della similarità],
) <fig:misure_sim>
==== Correlazioni di rango: Spearman e Kendall
Le misure basate sui ranghi valutano l'ordinamento delle preferenze:
- *Spearman*: misura la relazione monotona tramite i ranghi del rating $ (rho_s(u, v) = "corr"("rank"(u), "rank"(v))) $. Nella @fig:misure_sim compare anche la formula per calcolare la similarità tra due utenti.
- *Kendall*: confronta le coppie concordanti ($C$ o $n_c$, stesso ordine) e discordanti ($D$ o $n_d$, ordine opposto) con correzione per i pareggi $(T_u, T_v)$: $ tau_b(u, v) = (C - D)/(sqrt(C + D + T_u)(C + D + T_v))$
Consideriamo la seguente tabella.
#let rows = (
  ("Alice", "4.0", "1.0", "2.5", "2.5"),
  ("User2", "3.5", "1.5", "3.5", "1.5"),
  ("User4", "1.0", "3.5", "3.5", "2.0"),
)

#align(center)[
  #table(
    columns: (auto, 1fr, 1fr, 1fr, 1fr),
    align: center + horizon,
    inset: (x: 10pt, y: 6pt),
    stroke: 0.5pt,
    table.header([], [*Item1*], [*Item2*], [*Item3*], [*Item4*]),
    ..rows
      .map(r => (
        [*#r.at(0)*],
        ..r.slice(1).map(v => [#v]),
      ))
      .flatten(),
  )
]
Calcolando il coefficiente di Kendall tra Alice e User2 otteniamo:
$
tau_b = ((3)/(sqrt(4 times 5))) approx 0.671
$
con $C = 3, D = 0, T_("Alice") = 1, T_("User2") = 2$
Tra Alice e User4 otteniamo:
$
tau_b = (-4)/(sqrt(5 times 5)) = -0.800
$
con $C = 0, D = 4, T_("Alice") = 1, T_("User4") = 1$.
=== Calcolo della predizione
Una volta individuati i vicini $b in N$ (con similarità positiva e che abbiano valutato l'item target $p$), la predizione del rating dell'utente $a$ per l'item $p$ si ottiene sommando alla media dell'utente target ($overline(r)_a$) la media pesata degli scostamenti dei vicini rispetto alla propria media $overline(r)_b$:
$
"pred"(a, p) = overline(r)_a + (sum_(b in N) "sim"(a, b) dot.c (r_(b, p) - overline(r)_b))/(sum_(b in N)"sim"(a, b))
$
#esempio[
Consideriamo la seguente tabella:
#let rows = (
  ("Alice", "5", "3", "4", "4", "?", "—"),
  ("User1", "3", "1", "2", "3", "3", "0,85"),
  ("User2", "4", "3", "4", "3", "5", "0,70"),
  ("User3", "3", "3", "1", "5", "4", "0,00"),
  ("User4", "1", "5", "5", "2", "1", "−0,79"),
)

#align(center)[
  #table(
    columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr, 1.6fr),
    align: center + horizon,
    inset: (x: 10pt, y: 6pt),
    stroke: 0.5pt,
    table.header(
      [*Utente*], [*Item1*], [*Item2*], [*Item3*], [*Item4*], [*Item5*],
      [*sim(Alice, utente)*],
    ),
    ..rows
      .map(r => (
        [*#r.at(0)*],
        ..r.slice(1).map(v => [#v]),
      ))
      .flatten(),
  )
]
Le medie dei voti ponderate per ciascun utente sono:
- $overline(r)_("Alice") = (5 + 3 + 4 + 4)/(4) = 4$
- $overline(r)_("User1") = (3 + 1 + 2 + 3 + 3)/5 = 2.4$
- $overline(r)_("User2") = (4 + 3 + 4 + 3 + 5)/(5) = 3.8$
Con un solo vicino (`User1`) la predizione è:
$
4 + (0.85 dot.c (3 - 2.4))/(0.85) = 4 + 0.6 = 4.6
$
Con 2 vicini (`User1 + User2`) la predizione è:
$
4 + (0.85 dot.c (3 - 2.4) + 0.7 dot.c (5 - 3.8))/(0.85 + 0.7) = 4 + (0.51 + 0.84)/(1.55) approx 4.87
$
]
=== Vantaggi, problemi e miglioramenti del Collaborative Filtering
I *vantaggi* del CF sono:
+ *Cattura preferenze oltre il contenuto dell'item*: apprende dal comportamento collettivo, includendo gusti, contesto e fattori soggettivi non esplicitati nelle descrizioni;
+ *Trova raccomandazioni inaspettate e diverse*: può suggerire item di categorie diverse rispetto a quanto già consumato, favorendo scoperta e _serendipity_;
+ *Non richiede feature degli item*: funzione anche quando gli utem sono difficili da descrivere o privi di metadati affidabili;
+ *Si adatta a gusti complessi e mutevoli*: segue l'evoluzione degli interessi nel tempo.
I *problemi* principali sono:
- *User cold-start*: un nuovo utente non ha valutazioni da confrontare con altri utenti, quindi non ha similarità basate sui voti né vicini affidabili;
- *Item cold-start*: un nuovo item è a catalogo ma nessuno lo ha ancora valutato, mancando una storia di valutazioni e vicini affidabili basati sui rating;
- *Data sparsity*: gli utenti valutano solo una piccola frazione del catalogo, generando pochi item co-valutati e similarità inaffidabili;
- *Grey sheep problem*: un utente condivide alcuni like/dislike con gruppi diversi ma non si allinea in modo coerente a nessuno, rendendo più difficili le raccomandazioni;
- *Sensitivity to similarity and neighborhood size:* diverse misure di similarità e diversi valori di $k$ portano a raccomandazioni differenti;
- *Scalability*: trovare utenti simili diventa computazionalmente costoso al crescere della base utenti;
- *Altri problemi*: _popularity bias_ (gli item popolari tendono a dominare, limitando la visibilità di contenuti di nicchia), _changing preferences_ (le interazion i storiche possono non riflettere più gli interessi attuali, sebbene esistano strategie per pesare la novità delle preferenze), _limited coverage_ (difficoltà nel raccomandare item con poche o nessuna interazione) e _vulnerability to manipulation_ (profili falsi e valutazioni coordinate possono distorcere vicinati e raccomandazioni).
Per *migliorare le predizioni* vengono presentate diverse tecniche:
- *Significance weighting*: riduce linearmente il peso della similarità quando il numero di item in comune è inferiore a una soglia $gamma > 0$: $ w'_(u v) = (min(abs(L_(u v)), gamma))/(gamma) times w_(u v) $ \
e analogamente per la similarità tra item $ w_(i j)$: $ w'_(i j) = (min(abs(U_(i j)), gamma))/(gamma) times w_(i j) $ \
Ad esempio, con $gamma = 5$ e 3 item in comune, il fattore di penalizzazione è $3/5$, riducendo la similarità tra gli utenti.
- *Inverse User Frequency e Frequency-Weighted Pearson Correlation (FWPC)*: l'accordo su item molto popolari/graditi da tutti è meno informativo dell'accordo su item controversi o più rari; ispirandosi all'IDF dell'IR, si assegna all'item $i$ il peso: $ lambda_i = log((abs(U))/(abs(U_i))) $ \
e si calcola la correlazione pesata per frequenza tra utenti $u$ e $v$: $ "FWPC"(u, v) = (sum_(i in L_(u v)) lambda_i (r_(u i) - overline(r)_u) (r_(v i) - overline(r)_v))/(sqrt(sum_(i in L_(u v)) lambda_i (r_(u i) - overline(r)_u)^2 sum_(i in L_(u v)) lambda_i (r_(v i) - overline(r)_v)^2)) $ \
Questa correlazione presenta due proprietà:
+ *Case amplification*: dà maggior peso ai vicini molto simili;
+ *Neighborhood selection*: usa una soglia di similarità o un numero fisso di vicini.
== Item-based Collaborative Filtering
Nell'*Item-Based CF*, l'idea di base è usare la *similarità tra item* per fare predizioni (_People who liked this item also liked that one_, rispetto al User-Based _People with tastes similar to yours liked this item_). \
In questo contesto collaborativo, due item sono considerati simili se hanno ricevuto *valutazioni simili dagli altri utenti*, osservando i rispettivi vettori/colonne di rating. Un esempio è mostrato nella seguente tabella.
#let rows = (
  ("Alice", "5", "3", "4", "4", "?"),
  ("User1", "3", "1", "2", "3", "3"),
  ("User2", "4", "3", "4", "3", "5"),
  ("User3", "3", "3", "1", "5", "4"),
  ("User4", "1", "5", "5", "2", "1"),
)

// geometry, so the highlight shapes can be placed over the cells
#let lw = 2.2cm   // width of the first column
#let cw = 2cm     // width of each item column
#let rh = 0.8cm   // row height

#let ring(col) = place(
  top + left,
  dx: lw + (col + 0.5) * cw - 0.6cm,
  dy: 1.5 * rh - 0.4cm,
  ellipse(width: 1.2cm, height: 0.8cm, stroke: 1pt),
)

#let group(col) = place(
  top + left,
  dx: lw + col * cw + 0.1cm,
  dy: 2 * rh - 0.05cm,
  rect(width: cw - 0.2cm, height: 4 * rh + 0.1cm, radius: 6pt, stroke: 1pt),
)

#align(center)[
  #box[
    #table(
      columns: (lw, cw, cw, cw, cw, cw),
      rows: rh,
      align: center + horizon,
      stroke: 0.5pt,
      table.header([], [*Item1*], [*Item2*], [*Item3*], [*Item4*], [*Item5*]),
      ..rows.flatten().map(v => [#v]),
    )
    // circled values in Alice's row
    #ring(0)
    #ring(3)
    // rounded boxes around the columns of Item1, Item4 and Item5
    #group(0)
    #group(3)
    #group(4)
  ]
]
Per valutare item simili si usa la *cosine similarity* e una sua variante, la *adjusted cosine similarity* per misurare la somiglianza tra due item.
=== Cosine Similarity
In questo approccio, gli item sono visti come vettori in uno spazio $n$-dimensionale (dove le dimensioni corrispondono agli utenti/valutazioni), e la somiglianza viene calcolata a partire dall'angolo $theta$ compreso tra i vettori $a$ e $b$:
$
"sim"(a, b) = (a dot.c b)/(norm(a) dot.c norm(b))
$
Questo approccio produce generalmente buoni risultati nel confronto _item-to-item_. Tuttavia, nella similarità del coseno standard non si tiene conto del fatto che utenti diversi possono avere scale di giudizio differenti (ad esempio, un utente severo che dà voti bassi in media rispetto a uno generoso che dà quasi sempre voti alti).
=== Adjusted Cosine Similarity
Per compensare le differenze tra le scale di valutazione degli utenti, si sottrae a ciascun voto la media dei voti espressi da quello specifico utente ($overline(r)_u$), centrando così le valutazioni rispetto al comportamento medio di ciascun utente:
$
#let num = $sum_(u in U) (r_(u, a) - overline(r)_u)(r_(u, b) - overline(r)_u)$
#let denom = $ sqrt(sum_(u in U) (r_(u, a) - overline(r)_u)^2) sqrt(sum_(u in U) (r_(u, b) - overline(r)_u)^2)$
"sim"_("adj") (a, b) = num / denom
$
ove
- $U$: insieme degli utenti che hanno valutato *entrambi* gli item $a$ e $b$.
- $r_(u, a)$ e $r_(u, b)$: valutazioni assegnate dall'utente $u$ rispettivamente all'item $a$ e all'item $b$.
- $overline(r)_u$: valutazione media dell'utente $u$ su tutti gli item da lui valutati.
Rispetto alla cosine similarity classica, questa correzione evita che due item appaiano artificiosamente simili solo perchè apprezzati da utenti con punteggi medi elevati. \
Nell'Item-Based CF il vettore di un item viene costruito estraendo i valori lungo la colonna corrispondente all'item. Ogni vettore ha una dimensione per ciascun utente considerato.
=== Predizione nell'Item-Based CF
Introduciamo il calcolo della *previsione del voto* nell'Item-Based CF per un utente $u$ su un item target $p$:
$
"pred"(u, p) = (sum_(i in "ratedItem"(u)) "sim"(i, p) dot.c r_(u, i))/(sum_(i in "ratedItem"(u)) "sim"(i, p))
$
ove:
- $"pred"(u, p)$ è il voto previsto per l'utente $u$ sull'item $p$;
- $"ratedItem"(u)$ è l'insieme degli item già valutati dall'utente $u$;
- $"sim"(i, p)$ è la similarità tra un item $i$ già valutato da $u$ e l'item target $p$
- $r_(u, i)$ è la valutazione assegnata dall'utente $u$ all'item $i$.
Si tratta di una *media pesata* dei voti che l'utente $u$ ha già dato agli altri item, dove il peso di ciascun voto $r_(u, i)$ è dato dalla somiglianza $"sim"(i, p)$ tra quell'item $i$ e l'item da predire $p$:
- gli item più simili a $p$ influenzano maggiormente la previsione;
- il denominatore normalizza il risultato affinchè resti sulla stessa scala delle valutazioni originali.
#esempio[
Consideriamo la seguente tabella.
#let rows = (
  ("Alice", "5", "3", "4", "4", "?"),
  ("User1", "3", "1", "2", "3", "3"),
  ("User2", "4", "3", "4", "3", "5"),
  ("User3", "3", "3", "1", "5", "4"),
  ("User4", "1", "5", "5", "2", "1"),
)

#align(center)[
  #table(
    columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr),
    align: center + horizon,
    inset: (x: 10pt, y: 6pt),
    stroke: 0.5pt,
    table.header([*Utente*], [*Item1*], [*Item2*], [*Item3*], [*Item4*], [*Item5*]),
    ..rows
      .map(r => (
        [*#r.at(0)*],
        ..r.slice(1).map(v => [#v]),
      ))
      .flatten(),
  )
]
Nel calcolo delle predizioni consideriamo solo i voti da `User1` a `User4` in quanto il voto su `Item5` di Alice è ignoto. \
Calcolando la similarità tra gli item con l'`Item5` otteniamo:
#let rows = (
  ("Item1", $(3, 4, 3, 1)$, $42 \/ (sqrt(35) sqrt(51))$, "0,9941", "5", true),
  ("Item2", $(1, 3, 3, 5)$, $35 \/ (sqrt(44) sqrt(51))$, "0,7389", "3", false),
  ("Item3", $(2, 4, 1, 5)$, $35 \/ (sqrt(46) sqrt(51))$, "0,7226", "4", false),
  ("Item4", $(3, 3, 5, 2)$, $46 \/ (sqrt(47) sqrt(51))$, "0,9396", "4", true),
)

#align(center)[
  #table(
    columns: (auto, 1fr, 1.4fr, auto, auto),
    align: center + horizon,
    inset: (x: 10pt, y: 6pt),
    stroke: 0.5pt,
    table.header(
      [*Item*], [*Vettore (User1–User4)*], [*Calcolo del coseno*],
      [*Similarità $approx$*], [*Voto di Alice*],
    ),
    ..rows
      .map(r => (
        [*#r.at(0)*],
        r.at(1),
        r.at(2),
        if r.at(5) { [*#r.at(3)*] } else { [#r.at(3)] },
        [#r.at(4)],
      ))
      .flatten(),
  )
]
ove $bold(v)_5 = (3, 5, 4, 1)$ e $norm(bold(v)_5) = sqrt(3^2 + 5^2 + 4^2 + 1^2) = sqrt(51)$
Confrontando le predizioni con tutti e 4 gli item otteniamo:
$
(0.9941 dot.c 5 + 0.7389 dot.c 3 + 0.7226 dot.c 4 + 0.9396 dot.c 4)/(0.9941 + 0.7389 + 0.7226 + 0.9396) approx 4.08
$
Confrontandola con gli item più simili (`Item1` e `Item4`) otteniamo:
$
(0.9941 dot.c 5 + 0.9396 dot.c 4)/(0.9941 + 0.9396) approx 4.51
$
]
L'item-based filtering di per sé non risolve automaticamente il problema della scalabilità quando il catalogo o la base utenti crescono, ma presenta vantaggi strutturali rispetto all'approccio user-based:
- *Pre-calcolo offline*: tutte le similarità a coppie tra item vengono calcolate in anticipo, riducendo la latenza a run-time.
- *Intorno ridotto a runtime*: al momento della predizione per un utente, si considerano tipicamente solo gli item che quell'utente ha già valutato, rendendo il calcolo veloce.
- *Maggiore stabilità*: le similarità tra item tendono a essere più stabili nel tempo rispetto a quelle tra utenti, perchè i gusti o le interazioni dei singoli utenti cambiano più frequentemente rispetto alle relazioni intrinseche tra prodotti/contenuti.
=== Modelli a fattori latenti
È possibile comprimere la matrice _user-item_ in rappresentazioni latente a dimensione ridotta, evitando di dover immagazzinare e confrontare esplicitamente tutte le coppie di item. \
Nella matrice _user-item_ la maggior parte delle valutazioni è mancante rispetto a quelle osservate. Quando ci sono pochi item valutati in comume, le stime di similarità diventano instabili ed è difficile individuare vicini affidabili. Al crescere del numero di utenti e item, calcolare le similarità e cercare i vicini per un utente target $u$ diventa computazionalmente oneroso in termini di tempo e risorse. \
I modelli a fattori latenti invece di affidarsi direttamente alle similarità esplicite tra utenti o item:
- apprendono *pattern condivisi* dai dati di interazione;
- rappresentano utenti e item in modo *compatto*;
- usano tali rappresentazioni per *predire i voti mancanti*.
Invece di stimare similarità locali basate su pochi elementi in comune, il modello impara *pattern condivisi* dall'intera matrice delle interazioni $R$ e la approssima tramite il prodotto di due matrici a rango ridotto:
$
R approx P times Q^T
$
ove
- $R$ è la matrice originale delle valutazioni osservate e mancanti;
- $P$ associa a ciascun un utente un vettore di $k$ fattori latenti che ne descrive le preferenze implicite;
- $Q^T$ associa a ciascun item un vettore di $k$ fattori latenti che ne descrive le caratteristiche implicite.
I parametri di $P$ e $Q$ vengono ottimizzati insieme sulle valutazioni osservate, così la previsione per una cella vuota sfrutta informazioni propagate da tutta la matrice e dipende meno dalla sovrapposizione diretta tra singole coppie di utenti o item. Una volta appresi i valori latenti, stimare il gradimento di un utente $u$ per un item $i$ richiede semplicemente il prodotto scalare $bold(p)_u dot.c bold(q)_i$ senza dover scorrere insiemi di vicini. \
Per fattorizzare la matrice user-item si utilizza la *SVD*, _Singular Value Decomposition_.
==== Singular Value Decomposition
Una matrice reale $M$ può essere scritta come il prodotto di tre matrici:
$
M = U Sigma V^T
$
ove:
- $U$: le sue colonne sono i _left singular vectors_
- $Sigma$: i valori sulla diagonale sono i _singular values_, ordinati dal più grande al più piccolo.
- $V^T$: le sue righe sono i _right singular vectors_ trasposti.
Mantenendo solo i $k$ *valori singolari più grandi* e i relativi vettori corrispondenti si ottiene un'approssimazione compatta della matrice originale:
$
M approx M_k = U_k Sigma_k V_k^T
$
Ad esempio con $k = 2$:
- $U_2$ contiene le prime 2 colonne di $U$
- $Sigma_2$ mantiene i 2 valori singolari più grandi
- $V_2^T$ contiene le prime 2 righe di $V^T$
Nel campo dei recommender system, trattenere i $k$ componenti principali equivale a proiettare utenti e item su $k$ fattori latenti più rilevanti. I fattori latenti vengono solitamente appresi direttamente a partire dalle valutazioni osservate.
#esempio[
Sia data la seguente tabella di ratings per dei film:
#let movies = (
  "Barbie", "Oppenheimer", "Spider-Man", "The Matrix", "Dune", "Titanic",
  "Interstellar", "Coco", "Avatar", "Inside Out", "Inception", "Up",
)

#let users = (
  ("Anna",  (1, none, 3, none, none, 5, none, none, 5, none, 4, none)),
  ("Luca",  (none, none, 5, 4, none, none, 4, none, none, 2, 1, 3)),
  ("Marta", (2, 4, none, 1, 2, none, 3, none, 4, 3, 5, none)),
  ("Giulia", (none, 2, 4, "?", 5, none, none, 4, none, none, 2, none)),
  ("Paolo", (none, none, 4, 3, 4, 2, none, none, none, none, 2, 5)),
  ("Sara",  (1, none, 3, none, 3, none, none, 2, none, none, 4, none)),
)

#set text(size: 8pt)

#align(center)[
  *01 USER–ITEM RATINGS*

  #v(0.4em)

  #table(
    columns: (auto, ..12 * (1fr,)),
    align: center + horizon,
    inset: (x: 4pt, y: 5pt),
    // thin grid everywhere, thicker frame for the cell to predict
    stroke: (x, y) => 0.4pt,
    table.header(
      [],
      ..movies.enumerate().map(((i, m)) => [
        *#m* \
        #text(size: 0.75em)[i#(i + 1)]
      ]),
    ),
    ..users
      .map(((name, vals)) => (
        if name == "Giulia" { [*#name*] } else { [#name] },
        ..vals.map(v => if v == "?" {
          table.cell(stroke: 1.5pt)[*?*]
        } else if v == none {
          []
        } else {
          [#v]
        }),
      ))
      .flatten(),
  )

  #v(0.3em)
  #align(left)[
    #text(size: 0.85em)[Blank cells = ratings not observed. The highlighted cell will be predicted below.]
  ]
]
Con i fattori latenti otteniamo le matrici $P$ e $Q^T$:
#let P = (
  ("Anna", "0,1", "−0,4", "0,2"),
  ("Luca", "−0,5", "0,6", "0,5"),
  ("Marta", "−0,2", "0,3", "0,5"),
  ("Giulia", "1,1", "2,1", "0,3"),
  ("Paolo", "−0,7", "2,1", "−2,0"),
  ("Sara", "−1,0", "0,7", "0,3"),
)

#let items = (
  "Barbie", "Oppen.", "Spider-", "Matrix", "Dune", "Titanic",
  "Interst.", "Coco", "Avatar", "InsideOut", "Incept.", "Up",
)

#let Qt = (
  ("f1", "1,1", "−0,2", "0,3", "0,5", "−2,0", "−0,5", "0,8", "−0,4", "0,3", "1,4", "2,4", "−0,9"),
  ("f2", "−0,8", "0,7", "0,5", "1,4", "0,3", "−1,0", "1,4", "2,9", "−0,7", "1,2", "−0,1", "1,3"),
  ("f3", "2,1", "−0,4", "0,6", "1,7", "2,4", "0,9", "−0,3", "0,4", "0,8", "0,7", "−0,6", "0,1"),
)

#set text(size: 8pt)

// P: user factors (6 x 3)
#align(center)[
  *P · user factors (6 × 3)*

  #v(0.3em)

  #table(
    columns: (auto, 1fr, 1fr, 1fr),
    align: center + horizon,
    inset: (x: 8pt, y: 5pt),
    stroke: (x, y) => (top: 0.4pt, bottom: 0.4pt),
    table.header([*USER*], [*f1*], [*f2*], [*f3*]),
    ..P
      .map(r => if r.at(0) == "Giulia" {
        r.map(v => table.cell(stroke: (top: 1pt, bottom: 1pt))[*#v*])
      } else {
        r.map(v => [#v])
      })
      .flatten(),
  )
]

#v(1.5em)

// Q^T: item factors (3 x 12), "Matrix" column highlighted
#align(center)[
  *$Q^T$ · item factors (3 × 12)*

  #v(0.3em)

  #table(
    columns: (auto, ..12 * (1fr,)),
    align: center + horizon,
    inset: (x: 4pt, y: 6pt),
    stroke: (x, y) => (top: 0.4pt, bottom: 0.4pt),
    table.header(
      [],
      ..items.enumerate().map(((i, m)) => if i == 3 {
        table.cell(stroke: (left: 1pt, right: 1pt, top: 1pt))[
          *i#(i + 1)* \ *#m*
        ]
      } else {
        [i#(i + 1) \ #m]
      }),
    ),
    ..Qt
      .map(r => (
        [*#r.at(0)*],
        ..r.slice(1).enumerate().map(((i, v)) => if i == 3 {
          table.cell(stroke: (left: 1pt, right: 1pt, top: 0.4pt, bottom: 0.4pt))[*#v*]
        } else {
          [#v]
        }),
      ))
      .flatten(),
  )
]
Se vogliamo ottenere una predizione per l'utente Giulia sul film Matrix ci basta calcolare il prodotto scalare:
$
r(u, i) = p^T_u q_i
$
In questo esempio:
$
r("Giulia, Matrix") = 1.1 times 0.5 + 2.1 times 1.4 + 0.3 times 1.7 = 0.55 + 2.94 + 0.51 = 4.00
$
]
Il collaborative filtering si bassa sulle interazioni _user-item_ senza richiedere descrizioni o metadati espliciti sugli item. I metodi basati sui vicini sfruttano le somiglianze tra utenti o item, mentre i modelli di fattorizzazione colgono preferenze latenti. L'assenza del bisogno di descrivere gli item è un vantaggio, ma la sparsità del feedback e le presenza di nuovi item rendono più difficile generare raccomandazioni affidabili. Fornire speigazi9oni chiare e convincenti sul perchè un item viene raccomandato può risultare difficile. Per superare limiti come il _cold start_ o la mancanza di trasparenza, i sistemi reali combinano spesso il collaborative filtering con approcci content-based o ibridi.
== Content-Based Recommender System
A differenza del _collaborative filtering_, un sistema _content-based_ raccomanda item *simili a quelli che l'utente ha apprezzato in passato*, basandosi sul profilo costruito analizzando il contenuto degli item valutati dall'utente stesso. \
Nell'architettura generale di un *CBRS* (_Content based recommender system_) si distinguono tre fasi principali:
+ *Content Analysis*;
+ *Learning User Profiles*;
+ *Returning Recommendations*.
L'approccio conten-based non dipende direttamente dalle valutazioni o dalle somiglianze con altri utenti. Un sistema content-based puro genera raccomandazioni esclusivamente sul profilo dell'utente, costruito analizzando il contenuto degli item che quell'utente ha valutato in passato. \
Ogni utente viene trattato come un'entità indipendente. Le raccomandazioni si basano esclusivamente sulle preferenze del singolo utente. Il profilo cattura i temi, i generi o le caratteristiche degli item apprezzati dall'utente. \
Ogni item è descritto mediante un insieme di *feature*. Se i contenuti sono testuali, queste feature possono essere estratte da trame di film, articoli di cronaca o riassunti di libri. \
Il sistema confronta le feature di ciascun item candidato con quelle presenti nel profilo utente, raccomandando quelli con maggiore sovrapposizione.
=== Vantaggi del Content-Based Filtering
Confrontiamo i limiti del collaborative filtering con i corrispondenti vantaggi del Content-Based Filtering.
+ *Cold-start sui nuovi item*.
	- _Limite del CF_: non può raccomandare efficacemente elementi nuovi finché non accumulano un numero sufficiente di interazioni.
	- _Vantaggio del Content-Based_: può proporre subito un nuovo item non appena sono disponibili le sue feature, senza attendere interazioni pregresee, indirizzandolo verso utenti interessati a elementi simili.
+ *Trasparenza limitata*.
	- _Limite del CF_: si basa su schemi emersi da altri utenti, rendendo più difficile fornire spiegazioni intuitive.
	- _Vantaggio del Content-Based_: permette spiegazioni dirette e trasparenti legate agli attributi dell'item.
+ *Mancato sfruttamento del contenuto*.
	- _Limite del CF_: ignora tipicamente le feature dell'item affidandosi solo alle interazioni utente-item, perdendo informazioni descrittive ricche.
	- _Vantaggio del Content-Based_: valorizza descrizioni testuali, categorie, tag, attributi e conoscenza di dominio per modellare con maggiore dettaglio l'item e il profilo.
Naturalmente, il content-based puro ha a sua volta dei contro, come il cold-start per un utente appena arrivato senza preferenze note o la tendenza a raccomandare contenuti troppo simili a quelli già visti.
=== Architettura di un CBRS
L'architettura generale di un CBRS è schematizzata nella seguente figura.
#figure(
image("images/cbrs.png", width: 70%),
caption: [Architettura di un CBRS]
) <fig:cbrs>
==== Proprietà del Contenuto
Il contenuto di un item si divide in due categorie principali.
+ *Contenuto strutturato*. Formato da dati espliciti e ben definiti, come tag, categorie e attributi. Vengono estratti direttamente parole chiave/attributi e vengono rappresentati tramite un insieme di keyword o campi strutturati.
+ *Contenuto non strutturato*. Formato da testo libero in lingauggio naturale, come titoli, recensioni e descrizioni. Per raccogliere questo tipo di contenuto c'è una fase di pre-elaborazione testuale mediante tecniche di NLP/IR e rappresentazione tramite un *Vector Space Model (VSM)*.
Sulla base di questo possiamo categorizzare i CBRS in base alla categoria delle keyword, se strutturate o meno.
#let tag(t) = box(
  stroke: 0.4pt,
  inset: (x: 4pt, y: 2pt),
  radius: 3pt,
  raw(t),
)

#block[
#set text(size: 9pt)

#table(
  columns: (auto, 1fr, 1.4fr),
  align: left + horizon,
  inset: (x: 8pt, y: 10pt),
  stroke: 0.5pt,
  table.header(
    [*Passo della pipeline*],
    [*Parole chiave strutturate* \ #text(size: 0.85em)[(es. tag, categorie)]],
    [*Testo non strutturato* \ #text(size: 0.85em)[(es. recensioni, descrizioni, articoli)]],
  ),

  [*Analisi del contenuto*],
  [
    - Raccolta dei dati

    #tag("#magic") #tag("#school") #tag("#fantasy")
  ],
  [
    - Raccolta dei contenuti
    - Elaborazione dei dati #text(size: 0.85em)[(tecniche NLP)]
    - Rappresentazione VSM
  ],

  [*Profilazione dell'utente*],
  [
    - Raccolta delle parole chiave in base alle preferenze dell'utente

    #tag("#magic") #tag("#adventure") #tag("#school")
  ],
  [
    - Costruzione di un *vettore centroide* #text(size: 0.85em)[(che rappresenta il profilo dell'utente)]

    $ bold(u) = 1/n sum_(i=1)^n bold(v)_i $
  ],

  [*Raccomandazione*],
  [
    - Sovrapposizione tra parole chiave #text(size: 0.85em)[(es. Jaccard)]

    #align(center)[
      $\{"magic", "school"\} inter \{"magic", "fantasy"\}$
    ]
  ],
  [
    - Similarità tra vettori #text(size: 0.85em)[(es. similarità del coseno)]

    $ "sim"(bold(u), bold(v)) = (bold(u) dot bold(v)) / (norm(bold(u)) norm(bold(v))) $
  ],
)
]
=== Matching tramite Dice Similarity
Per confrontare un item non ancora visto, $p$, con il profilo utente, $u$, usando la sovrapposizione delle keyword, si introduce il concetto di *Dice similarity*.
$
"sim"(u, p) = (2 abs(K_u inter K_p))/(abs(K_u) + abs(K_p))
$
A differenza del coefficiente di Jaccard, la Dice similarity pesa il doppio l'interesezione rispetto alla somma delle cardinalità dei due insiemi (dando un peso relativo maggiore ai termini condivisi). Inoltre, oltre ad una singola metrica sulle keyword è possibile combinare più metriche specifiche per i diversi attributi.
=== Problemi di un approccio semplificato
Evidenziamo i principali limiti di un approccio content-based semplificato su attributi struttrati, insiemi di keyword e matching diretto.
- *Exact matching*: si basa sull'identità esatta tra stringhe/keyword o categorie, perdendo sinonimi, varianti lessicali e similarità semantica.
- *Uniform weighting*: assegna la stessa importanza a tutte le feature o keyword, trattando termini comuni o generici allo stesso modo di attributi più discriminanti.
- *Poor numeric handling*: tratta valori numerici continui in modo rigido o discreto, per cui deue prezzi molto vicini (come 25.65 e 26.00) rischiano di essere consdiderati semplicemente diversi anzichè simili.
- *Limited preference modeling*: non tiene conto dell'intensità delle preferenze dell'utente né del feedback negativo.
Per superare questi limiti servono modelli più flessibili e ricchi, passando verso il *contenuto non struttato*, pesature non uniformi, rappresentazioni vettoriali/semantiche e meccanismi di apprendimento del profilo più espressivi (capaci di pesare meglio le feature e integrare preferenze graduali o feedback negativo).
=== CBRS basati sul VSM
Nei CBRS basati sul VSM vengono collegati direttamente la rappresentazione di contenuti testuali non strutturati ai modelli classici dell'Information Retrieval. Analizziamo come vengono mappati gli elementi dei CBRS in elementi dell'Information Retrieval.
- *Document* $->$ *Items*: ogni item del catalogo viene trattato come un documento all'interno della collezione.
- *Term* $->$ *Keywords*: i termini sono le parole/keyword che compaiono nelle descrizioni testuali non strutturate dell'item.
- *Pre-elaborazione testuale*: il testo viene tokenizzato e processato tramite tecniche di NLP/Information Retrieval prima di popolare la *term-document matrix*, che qui diventa una matrice termine-item.
Poichè vengono ereditati concetti e definizioni dell'Information Retrieval sostituendo _items_ a _documents_, su questa rappresentazione si possono applicare direttamente;
- schemi di pesatura come tf-idf per dare più peso ai termini distintivi di un item rispetto a quelli troppo frequenti nell'intero catalogo;
- profili utente costruiti come vettori nello stesso spazio;
- misure di similarità vettoriale come la *cosine similarity* per ordinare gli item candidati.
#esempio(title: "Calcolo del profilo utente tramite centroide")[
Consideriamo la seguente tabella:
#let rows = (
  ("simulation", "1.204", "0.602", "0", "0"),
  ("machines", "0.903", "1.505", "0", "0"),
  ("time travel", "0", "0", "3.010", "0"),
  ("war", "0.125", "0.500", "0", "0.375"),
  ("romance", "0", "0", "0.602", "1.204"),
)

#align(center)[
  #table(
    columns: (auto, 1fr, 1fr, 1fr, 1fr),
    align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
    inset: (x: 10pt, y: 8pt),
    // only horizontal lines: above the header, under it, and at the bottom
    stroke: none,
    table.hline(stroke: 0.8pt),
    table.header(
      [*Terms* \ #text(size: 0.85em)[Items $arrow.r$]],
      [*The Matrix*],
      [*The Matrix \ Revolutions*],
      [*Back to \ the Future*],
      [*Gone with \ the Wind*],
    ),
    table.hline(stroke: 0.5pt),
    ..rows
      .map(r => (
        [*#r.at(0)*],
        ..r.slice(1).map(v => [#v]),
      ))
      .flatten(),
    table.hline(stroke: 0.8pt),
  )
]
Ogni colonna diventa un vettore con 5 coordinate rappresentate dai valori del tf-idf.
$
bold(v)_1 &= (1.204, 0.903, 0.125, 0)^T \
bold(v)_2 &= (0.602, 1.505, 0, 0.500, 0)^T \
bold(v)_3 &= (0, 0, 3.010, 0, 0.602)^T \
bold(v)_4 &= (0, 0, 0, 0.375, 1.204)^T
$
Un contenuto simile, con questa rappresentazione, viene definito come un vettore con direzione simile, e quindi corrisponde agli item più vicini nello spazio vettoriale. \
Supponendo che all'utente piacciano i film Matrix e Back to the Future, calcoliamo il profilo dell'utente calando il vettore centroide tra i due film:
$
bold(c)_u &= (bold(v)_1 + bold(v)_3)/2 \
bold(c)_u &= (0.602, 0.4515, 1.505, 0.0625, 0.301)^T
$
Con questo vettore possiamo classificare i due film non visti utilizzando la similarità del coseno:
$
"sim"(u, i) = (bold(c)_u dot.c bold(v)_i)/(norm(bold(c)_u) dot.c norm(bold(v)_i))
$
ottenendo un valore di 0.3699 per il film \"The Matrix Revolutions\" e un valore di 0.1789 per il film \"Gone with the Wind\". La raccomandazione è quindi \"The Matrix Revolutions\".
]
Elenchiamo, infine, alcuni punti chiave del Content-Based Recommnder System.
- *Apprendimento delle preferenze individuali*: il _content-based filtering_ modello i gusti di ciacun utente a partire dalla sua cronologia e abbina le feature degli item alle preferenze inferite.
- *Centralità della rappresentazione degli item*: il sistema può cogliere solo ciò che è codificato nella rappresentazione scelta, andando da keyword a metadati strutturati/testuali fino a _semantic embedding_.
- *Vantaggi sui nuovi item e limiti residui*: descrizioni ricche mitigano il problema del cold-start per nuovi item, ma restano aperte sfide cruciali come il cold-start per nuovi utenti e l'*ooverspecialization*, cioè tendere a proporre elementi troppo simili a quelli già graditi, limitando novità e diversità.
=== Un approccio alternativo: kNN Content-Based
Analizziamo un approccio alternativo per i Contet-Based Recommender Systems: il *kNN Content-Based*, che applica la logica dei _nearest neighbors_ direttamente sul contenuto degli item valutati dall'utente, anzichè aggregarli in un unico vettore centroide. \
Dato l'insieme $D$ degli item già valutati dall'utente, per un item non ancora visto $i$ si cercano i suoi $k$ vicini più prossimi all'interno di $D$. La similarità tra due item viene misurata tramite il loro contenuto (ad esempio con la *cosine similarity* sui rispettivi vettori di feature). Si usa il feedback dell'utente su quei vicini per stimare la predizione su $i$: ad esempio, se tra i $k=5$ item più simili a $i$ ben 4 sono stati apprezzati dall'utente, il sistema prevede che anche $i$ verrà gradito. \
Quindi, il centroide media tutti gli item graditi in un singolo prototipo globale; il kNN valuta la prossimità locale rispetto ai singoli item già visti, preservando sfumature puntuali. È particolarmente efficace per catturare interessi momentanei o vicende/storie in evoluzione. In pratica viene spesso affiancato a modello orientati alle preferenze di lungo periodo così da bilanciare stabilità del profilo e reattività alle novità.
=== Algoritmo di Rocchio ai CBRS
Riprendiamo il concetto dell'algoritmo di Rocchio e lo adattiamo alla modellazione delle preferenze individuali dell'utente. Nel Vector Space Model c'è un problema: il VSM base (come il semplice centroide degli item graditi) non tiene conto delle *preferenze negative*. Per considerare anche questo aspetto la soluzione è quella di suare l'algoritmo di Rocchio per costruire un vettore prototipo del profilo utente che integri sia esempi positivi sia esempi negativi. \
Gli item valutati vengono suddivisi in due insiemi, $D^+$ (item valutati positivamente) e $D^-$ (item valutati negativamente), rappresentati tramite *VSM* e pesatura *tf-idf*. I vettori degli item positivi e negativi vengono combinati in un unico *vettore prototipo* per il profilo utente, regolato da parametri di controllo che determinano il peso relativo della componente positiva e di quella negativa, ad esempio nella formula classica:
$
bold(p)_u = alpha (1)/(abs(D^+))sum_(bold(v) in D^+) bold(v) - beta (1)/(abs(D^-)) sum_(bold(v) in D^-) bold(v)
$
Gli item non ancora visti vengono valutati misurando la loro prossimità al prototipo tramite la *similarità del coseno* (e considerati interessanti se rientrano in una certa soglia/vicinanza). \
Rispetto al centroide puro, Rocchio permette di evitare il profilo dalle feature caratteristiche degli elementi non graditi, pur mantenendo una rappresentazione compatta a singolo vettore per utente.
=== Raccomandazione come un problema di Text Classification
La raccomandazione content-based può essere formulata come un problema classico di *text classification*, sfruttando i metodi probabilistici basati sul teorema di Bayes. \
Il compito di raccomandazione viene ricondotto alla distinzione tra due classi per ciascun utente: *liked* e *disliked*. Ogni documento/item è rappresentato in modo binario indicando la presenza (1) o l'assenza (0) di ciacun termine del vocabolario. Si calcola la probabilità che un nuovo documento appartenga alla classe _liked_ o _disliked_ applicando il *teorema di Bayes* sulle feature osservate. \
Questa formulazione collega direttamente i sistemi di raccomandazione al modello *Naive Bayes* già incontrato nella classificazione del testo, dove la presenza/assenza di ogni parola del vocabolario contribuisce indipendentemente a stimare $P("liked" bar d)$ e $P("disliked" bar d)$.
#esempio[
Consideriamo la seguente tabella.
#let rows = (
  ("1", "1", "1", "1", "0", "1"),
  ("2", "0", "0", "1", "1", "0"),
  ("3", "1", "1", "0", "0", "1"),
  ("4", "1", "0", "1", "1", "1"),
  ("5", "0", "0", "0", "0", "0"),
  ("6", "1", "1", "0", "0", "?"),
)

#align(center)[
  #table(
    columns: 6,
    align: center + horizon,
    inset: (x: 10pt, y: 6pt),
    stroke: 0.5pt,
    table.header(
      [*Doc-ID*], [*recomm.*], [*intelligent*], [*learning*], [*school*], [*Label*],
    ),
    ..rows.flatten().map(v => [#v]),
  )
]
Calcoliamo le probabilità per Doc-ID 6. Calcoliamo la probabilità che il documento 6 appartenga alla classe _liked_.
$
P("Recomm" = 1 bar "Label" = 1) &= 3/3 \
P("Intelligent" = 1 bar "Label" = 1) &= 2/3 \
P("Learning" = 0 bar "Label" = 1) &= 1/3 \
P("School" = 0 bar "Label" = 1) &= 2/3 \
P("Label" = 1 bar "Doc" = 6) &= 3/3 times 2/3 times 1/3 times 2/3 approx 0.149
$
Calcoliamo la probabilità che il documento 6 appartenga alla classe _disliked_.
$
P("Recomm" = 1 bar "Label" = 0) &= 0/2 \
P("Intelligent" = 1 bar "Label" = 0) &= 0/2 \
P("Learning" = 0 bar "Label" = 0) &= 0/2 \
P("School" = 0 bar "Label" = 0) &= 1/2 \
P("Label" = 0 bar "Doc" = 6) &= 0/2 times 0/2 times 0/2 times 1/2 = 0
$
Quindi la predsizione è $"Label" = 1$.
]
=== Criticità dei CBRS
Analizziamo le criticità principali dei CBRS.
- *Limited feature coverage*: descrizioni assenti, incomplete o poco informative rendono invisibili al sistema aspetti rilevanti dell'item, impedendo un matching accurato.
- *Overspecialization*: poiché il sistema raccomanda item simili a quelli già apprezzati, rischia di proporre contenuti ripetitivi o troppo vicini al profilo storico, riducendo la scoperta di novità e la _serendipity_ (scoperte inaspettate ma rilevanti).
- *User cold-start*: per un nuovo utente senza cronologia o valutazioni iniziali non ci sono ababstanza informaizoni per costruire un profilo affidabile.
- *Limited relational understanding*: le feature isolate o piatte di un singolo item possono non cogliere relazioni strutturali o semantiche tra entità che una conoscenza strutturata, come un _knowledge graph_, può invece far emergere.
Analizziamo anche i limiti di una rappresentazione basata su *keyword*, cioè la classica bag-of-words / VSM lessicale.
+ *Disallineamnto lessicale e sinonimia*: item semanticamente simili ma descritti con parole diverse risultano poco sovrapponibili, producendo una similarità bassa.
+ *Mancanza di comprensione semantica*: i vettori basati su keyword trattato i termini come unità indipendenti e prive di contesto o relazioni semantiche. Ad esempio, \"good, movie\" e \"bad, movie\" condividono la parola _movie_ e hanno struttura simile, quindi possono risultare ad alta similarità pur avendo significati opposti.
+ *Sensibilità al vocabolario e sparsità*: le rappresentazioni sono *sparse* (molti zeri nei vettori del vocabolario) e fortemente dipendenti dalle parole esatte usate; termini rari, formulazioni differenti o descrizioni parziali portano a stime di similarità poco affidabili.
#esempio(title: "Ambiguità lessicale")[
Consideriamo la seguente tabella:
#let docs = (
  ([Python & Java \ Programming], [Relevant manual]),
  ([Pythons of Java], [Reptiles on an island]),
  ([Machine Learning \ in Python], [Relevant manual]),
  ([Java Coffee \ Guide], [Coffee origins]),
  ([User profile], [Programming interests]),
)

#let rows = (
  ("python", "1.249", "2.499", "1.249", "0", "1.000"),
  ("java", "1.249", "2.249", "0", "1.499", "1.000"),
  ("code", "2.408", "0", "1.204", "0", "0.301"),
  ("programming", "1.806", "0", "0.903", "0", "0.301"),
  ("reptile", "0", "1.204", "0", "0", "0"),
  ("data", "0", "0", "4.816", "0", "0"),
  ("coffee", "0", "0", "0", "6.021", "0"),
)

#set text(size: 9pt)

#align(center)[
  #table(
    columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr),
    align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
    inset: (x: 8pt, y: 6pt),
    // horizontal lines only, plus a vertical line before the user profile column
    stroke: (x, y) => (left: if x == 5 { 0.5pt }),
    table.hline(stroke: 0.8pt),
    table.header(
      [*Terms*],
      ..docs.map(((t, s)) => [*#t* \ #text(size: 0.75em)[#s]]),
    ),
    table.hline(stroke: 0.5pt),
    ..rows
      .map(r => (
        [*#r.at(0)*],
        ..r.slice(1).map(v => [#v]),
      ))
      .flatten(),
    table.hline(stroke: 0.5pt),
    [*Cosine*], [*0.731*], [*0.900*], [*0.245*], [*0.164*], [—],
    table.hline(stroke: 0.8pt),
  )
]
La parola _python_ può riferirsi al linguaggio di programmazione oppure ai serpenti. La parola _java_ può riferirsi al linguaggio di programmazione, ai serpenti/all'isola di Giava oppure al caffè. Poichè il VSM puramente lessicale tratta ogni termine come una dimensione isolata senza disambiguarne il senso, il documento *Pythons of Java* condivide _python_ e _java_ con i manuali di programmazione e _java_ con la guida sul caffè, rischiando di risultare artificialmente vicino a item di tutt'altro dominio.
]
Per risolvere questi problemi i CBRS si nsono evoluti nei *Knowledge-Aware Recommender Systems*. Questi sistemi, invece di trattare parole o feature isolate, collegano tiem, attributi e concetti più ampi attraverso una *conoscenza strutturata*, come _Knowledge Graph_ o _ontologie_, permetendo di disambiguare i concetti e cogliere legami semantici indiretti. Questo permette l'integrazione di informazioni eterogenee oltre al testo, rendendo le raccomandazioni più ricche, espressive e meno vincolate alla sola sovrapposizione lessicale.
= Design e valutazione dei Recommender Systems
Dal lato del *fornitore del servizio*, l'obiettivo di un recommender system si articola in due direttrici principali:
+ *persuasione*: il sistema mira a far crescere le vendite nei modelli _pay per usage_, ad aumentare la fidelizzazione dei clienti nei modelli basati su abbonamento oppure ad accrescere il tempo di visualizzazione degli utenti nei modelli sostenuti da pubblicità, raccomandando item che hanno probabilità di adattarsi ai bisogni e ai desider dell'utente e tenendo conto anche degli obiettivi dell'utente stesso;
+ *predizione*: il sistema mira a prevedere il comportamento dell'utente anche senza emettere raccomandazioni, supportando attività di *dimensionamento*, *definizione del rpezzo / pianificazione pubblicitaria* e *marketing*.
Il successo delle raccomandazioni per il fornitore del servizio può essere misurato in due modi:
- in modo *diretto*, ad esempio tramite il _conversion rate_ (il rapporto tra il numero di vendite realizzate grazie alle raccomandazinoi e il numero delle raccomandazioni);
- in modo *indiretto* tramite il _lift factor_ (l'incremento delle vendite dopo l'introduzione del recommender system).
Dal lato degli *utenti*, gli obiettivi che un recommender system può supportare includono trovare alcuni buoni item, trovare tutti i buoni item, individuare una sequenza o un insieme coordinato di item e capire se un determinato item sia di interesse, insieme ad altri possibili scopi.
== Progettazione dei Recommender Systems
=== Funzionamento dei Recommender Systems
Un recommender system riceve in ingresso le *interazioni tra utenti e contenuti*, i *dati demografici dell'utente* e i *metadati del contenuto*, e produce in uscita le *raccomandazioni*. Sul piano algoritmico, i recommender systems si dividono nel seguente modo.
#figure(
image("images/rec_sys.png", width: 70%),
caption: [Algoritmi di recommender system]
)
=== Spazio di progettazione, domini applicativi e requisiti non funzionali
Lo *spazio di progettazione* di un recommender system dipende dai *requisiti funzionali* (legati a obiettivi e motivazioni del servizio e dell'utente), dal *dominio applicativo* e dai *requisiti non funzionali*, in particolare *prestazioni* e *sicurezza*. \
Nei *domini applicativi* cambiano diversi fattori rilevanti: il tipo di prodotti raccomandati (beni o servizi), la quantità e il tipo di informazioni disponibili sugli ite, la quantità e il tipo di informazioni disponibili sugli utenti, il modo in cui gli item vengono generati e cambiano nel tempo, il livello di conoscenza che gli utenti hanno sugli item, il compito che l'utente sta affrontando e il contesto. \
Tra i *requisiti non funzionali*, le *prestazioni* comprendono innanzitutto l'*adattabilità*, intesa come la capacità di reagire tempestivamente ai cambiamenti nelle preferenze dell'utente, nella disponibilità degli item e nei parametri contestuali, misurata in termini di qualità della raccomandazione per nuovi utenti, nuovi item, nuovi segnali e nuovi contesti e dipendente sia dalla fase di training sia dalla fase di raccomandazione on-line. Un secondo aspetto è il *tempo di risposta* della fase on-line, correlato alla conversione dell'acquirente e al bounce rate. \
Un terzo aspetto è la *scalabilità*, ovvero la capacità di fornire raccomandazioni di buona qualità e tempestive indipendentemente dalla dimensione del _dataset_ e dal numero di raccomandazioni concorrenti; essa viene misurata in termini di massimo numero di raccomandazioni on-line al secondo mediante _load test_, e un basso tempo di risposta non è né necessario né sufficiente per garantire la scalabilità. \
Rientrano nelle prestazioni anche i *requisiti di CPU, memoria e storage*, particolarmente rilevanti nella fase online e nei sistemi embedded, e legate alle scelte architetturali tra calcolo server side (maggiore carico sul server, minore scalabilità) e calcolo client side (vincoli di CPU e memoria del client). \
Sul fronte della *sicurezza*, i *problemi di privacy*, ad esempio il divieto di archiviare profili utente in una posizione centralizzata o fuori da un determinato Paese, o il limite sui tipi di informazioni utente raccoglibili e conservabili, e la *sicurezza  robustezza agli attacchi*, volti sia ad alterare l'esito del recommender system sia a identificare i dati personali degli utenti.
=== Variabili del design space ed elicitazione delle preferenze
Le variabili principali dello *spazio di progettazione* includono le *tecniche di elicitazione*, le *informazioni sugli item*, gli *algoritmi* e l'*interfaccia*, oltre ad altri elementi. \
Quando un nuovo utente entra in un RS, il sistema cerca anzitutto di apprenderne le preferenze tramite il processo chiamato *preference elicitation*. Raccogliere valutazioni serve a due scopi distinti: *community utility (cold-start)*, apprendere regole di raccomandazione, come il fatto che utenti a cui piace A apprezzano anche B, nella fase di apprendimento dell'algoritmo e sollecitando valutazioni per item che ne hanno poche, e *new user utility*, applicare le regole di raccomandazione, ad esempio che l'utente Paolo ama i film di fantascienza, nella fase di raccomandazione dell'algoritmo e raccogliendo valutazioni dai nuovi utenti. \
L'efficacia del processo di elicitazione dipende dall'obiettivo (*common utility* vs *user utility*) e dalla strategia, che comprende la scelta tra controllo *umano o del sistema*, raccolta *esplicita o implicita*, il *tipo di informazione raccolta*, la *scala di valutazione* e la *lunghezza del profilo*.
=== Qualità di un RS e compromessi di progettazione
La *qualità di un RS* si articola su diversi livelli: qualità dei dati (ossia metadati dei contenuti e profili utente), qualità dell'algoritmo, qualità di presentazione e interazione e qualità percepite. Tra gli *indicatori di qualità* di un RS vengono elencati: _rilevanza, copertura, diversità, fiducia, novità, opinione dell'utente, attrattività, compatibilità contestuale, serendipità, utilità, rischio, robustezza, tasso di apprendimento, usabilità, stabilità e coerenza_. \
Nella progettazione emergono *compromessi* tra qualità delle raccomandazioni e sforzo di elicitazione, costo dell'arricchimento dei dati e complessità computazionale. In particolare, il sistema ha bisogno di raccogliere abbastanza informazioni per apprendere le preferenze dell'utente e migliorare l'utilità delle raccomandazioni, ma raccogliere informazioni aggiunge un peso sull'utente e può influire negativamente sull'esperienza d'uso.
L'aumento delle opzioni di voto accresce lo sforzo di valutazione dell'utente e il rumore, mentre una scala di valutazione con maggiore precisione migliora l'accuratezza.
== Valutazione off-line
Esistono due tecniche di valutazione: la *valutazione centrata sul sistema (system-centric evalutation, off-line)* e la *valutazione centrata sull'utente (user-centric evaluation, on-line)*. \
Nella *valutazione off-line*, il sistema viene valutato rispetto a un _dataset_ di _ground truth_ di opinioni già predisposto, senza che gli utenti interagiscano con il sistema sotto test, confrontando l'opinione stimata dal RS con i giudizi raccolti in precedenza da utenti reali. Nella *valutazione on-line*, invece, gli utenti interagiscono con un recommender system in esecuzione, ricevono raccomandazioni e forniscono feedback raccolto tramite *analisi soggettiva (esplicita)*, come interviste o questionari, o *analisi oggettiva comportamentale (implicita)*, come l'analisi dei log di sistema, studi di laboratorio o studi sul campo e confronti A/B tra sistemi alternativi.
=== Partizionamento del dataset e della User-Rating-Matrix (URM)
Per la valutazione off-line, il dataset viene suddiviso distinguendo la _ground truth_ (item rilevanti e non rilevanti) e gli item raccomandati. Le metriche di valutazione off-line richiedono di partizionare la *user-rating-matrix (URM)* in tre parti: *Traning, Tuning* e *Testing*, che devono essere disgiunte, altrimenti non sono partizioni. \
Le tecniche di partizionamento della URM presentate sono:
- *Hold-out*: un insieme casuale di valutazioni viene trattenuto dalla URM per costituire il _test set_ (ad esempio $(100 - x)percent$), mentre le restanti ($x percent$) formano il _training set_: questa tecnica modifica i profili utente e può comportare _overfitting_ perchè gli utenti testati non sono del tutto sconosciuti al modello.
- *K-fold*: gli utenti della URM vengono divisi in $K$ partizioni, usando $K - 1$ partizioni per il _training_ e la partizione rimanente per il _test_, così che gli utenti testati siano sconosciuti al sistmea perchè non usati per costruire il modello.
- *Leave-one-out*: durante il _testing_, per ciascun utente si testa un item valutato alla volta dal _test set_
=== Qualità off-line e accuratezza
Con l'analisi off-line si cercano di misurare *Accuracy, Confidence, Coverage, Diversity, Novelty, Serendipity* e *Stability and Consistency*. \
L'*accuratezza* confronta le raccomandazioni con un insieme predefinito di opinioni corrette degli utenti sugli item (_ground truth_) e impiega metodi diversi a seconda dell'obiettivo: *errore* (quale valutazione un utente assegna a un item), *classificazione* (quali item interessano a un utente) o *ranking* (qual è l'ordinamento degli item dal più interessante al meno interessante per un utente). \
Per la *predizione delle valutazioni degli utenti (metriche di errore)*, introduciamo il concetto di *RMSE (Root Mean Squared Error)* e *MAE (Mean Average Error)* sul test set $T$.
$
"RMSE" = sqrt((sum_(u, i in T) (r_(u i) - hat(r)_(u i))^2)/(abs(T))) quad "MAE" = (sum_(u, i in T) abs(r_(u i) - hat(r)_(u i)))/(abs(T))
$
ove:
- $r_(u i)$ è la valutazione dell'utente $u$ per l'item $i$ e $hat(r)_(u i)$  è la valutazione stimata, sotto l'ipotesi che le valutazioni mancanti siano _missing-at-random_ (implicita nel testare sulle sole osservazioni osservate). \
Per *raccomdare item interessanti (metriche di classificazione)*, vengono definite *precision, recall* e *fallout*:
$
"precision" &= (hash "relevant recommended items")/(hash "recommended items") \
"recall" &= (hash "relevant recommended items")/(hash "tested relevant items") \
"fallout" &= (hash "irrelevant recommended items")/(hash "tested irrelevant items")
$
Sotto l'ipotesi *All-Missing-As-Negative (AMAN)*, tutte le valutazioni mancanti sono considerate non rilevanti e la precisione calcolata con ipotesi AMAN sottostima la precisione reale sui dati completi non noti. \
*INSERIRE ESEMPIO SLIDE 62 e 63* \
Per combinare recall e precision, introduciamo il concetto di *Mean Average Precision (MAP)* e l'*F-measure* (media armonica tra precision e recall):
$
F_1 = (2 times "precision" times "recall")/("precision" + "recall")
$
È bene anche considerare l'*Item Popularity Bias*: i dataset sbilanciati contengono molti item popolari, che vengono raccomandati facilmente anche da algoritmi banali, portando a scarsa novità e serendipity, bassa utilità per utenti e fornitori e apprendimento anche dei modelli sofisticati sulla maggioranza delle valutazioni. \
Quando agli utenti viene presentata una *lista ordinata di raccomandazioni*, si usano le *metriche di ranking*, che dipendono dalla disponibilità di un ordinamento di riferimento (_true ranking_):
- *Normalized Discounted Cumulative Gain (NDCG)*, indicata come rapporto tra CDG e $"CDG"_("IDEAL")$: $ "NDCG" = ("CDG")/("CDG"_("IDEAL")) $
- *Spearman's Rho*, calcolato sul rango reale $r_(u i)$ e sul rango stimato $r'_(u i)$dell'item $i$ per l'utente $u$ (con media $overline(r)$, $overline(r')$ e deviazione standard std), che non gestisce bene gli ordinamenti parziali: $ rho = 1/(hash "users")(sum_i (r_(u i) - overline(r)(r'_(u i) - overline(r'))))/("std"(r_(u i))"std"(r'_(u i))) $
- *Kendall's Tau*, basato sul numero di coppie concordanti $C$ e discordanti $D$ e sulle coppie con lo stesso rango reale $I$ o stimato $I'$, con l'osservazione che uno scambio tra la posizione 1 e la 2 è considerato grave quanto uno scambio tra la posizione 1000 e 1001: $ tau = (C - D) / (sqrt((C + D + I)(C + D + I')))$
=== Coverage, Diversity, Novelty, Serendipity e Stability/Consistency
Oltre all'accuratezza, la valutazione off-line considera altre dimensioni di qualità:
- *Coverage*: percentuale di item per cui il recommender system è in grado di fornire predizioni. Si distingue in *predicition coverage (potential)*, percentuale di item raccomandabili agli utenti, proprietà progettuale dell'algoritmo, e *catalogue converage (de-facto)*, percentuale di item effettivamente raccomandati almeno una volta agli utenti, misurata come unione degli item raccomandati per ciascun utente testato. La coverage può aumentare a scapito di una riduzione dell'accuratezza.
- *Diversity*: dissimilarità tra gli item all'interno della stessa lista, misurabile tramite la distanza media tra coppie di item su una lista di lunghezza $N$: $ "diversity" = (sum_(i, j) "distance"(i, j)) / (N(N - 1))$ \
Viene definita anche la *temporal diversity*, ossia la diversità delle liste di raccomdanzione top-$N$ nel tempo, che misura quanto gli stessi item non vengano raccomandati ripetutamente allo stesso utente ed è in contrato con la consistency: $ "diversity" = (abs(L_("NOW") backslash L_("PREVIOUS")))/(N) $ \
dove $L_("NOW")$ è la lista degli item raccomandati ora e $L_("PREVIOUS")$ è la lista degli item raccomandati in passato.
- *Novelty*: misura quanto le raccomandazioni possano essere pecepite come nuove dagli utenti, definita come il rapporto tra il numero di item rilevanti e sconosciuti raccomandati e il numero di item rilevanti raccomandati, e ritenuta difficile da misurare. Esistono anche due approssimazioni: una *distance based* (Novelty $approx$ Diversity, poichè raccomdanzioni diverse aumentano la probabilità di raccomandazioni nuove) e una *discovery based* (Novelty $approx 1 backslash$ Popularity, dove l'impopolarità corrisponde alla novità sull'intero insieme di utenti e $"Popularity"(i)$ è la percentuale di utenti che hanno valutato l'item $i$): $ "novelty" = (sum_(i in "hits") log_2(1 backslash "popularity"(i)))/(hash "hits") $
- *Serendipity*: raccomandazioni inaspettate, sorprendenti e interessanti che l'utente non avrebbe altrimenti scoperto, dove le raccomandazioni inaspettate sono intese come differenza tra il numero di raccomandazioni dell'algoritmo testato e quelle di un algoritmo \"ovvio\", collocandosi all'intersezione tra rilevanza e novità.
- *Stability and Consistency*: la *stability* è il grado di cambiamento nelle valutazioni predette quando il profilo dell'utente viene esteso con nuove valutazioni stimate, misurabile tramite _mean absolute shift (MAS)_ o _root mean squared shift (RMSS)_, mentre la *consistency* è il grado di cambiamento nella lista raccomandata quando il profilo dell'utente viene esteso con nuovi item raccomandati ed è posta in realzione all _temporal diversity_ #figure(image("images/stability.png", width: 70%))

= Approfondimento laboratorio
== Apache Lucene
Apache Lucene non è un motore di ricerca completo, ma una libreria inm Java per indicizzazione e ricerca full-text. Nel suo ciclo di vita, i concetti teorici diventano classi del package `org.apache.lucene`: un `Document` raccoglie `Field` (nome, tipo e valore), dove il flag di memorizzazione decide se il contenuto originale resta recuperabile insieme ai risultati senza impedire la ricerca sul campo. \
In scrittura si apre una directory su disco (`FSDirectory`), si configura `IndexWriterConfig` con modalità di apertura (`CREATE, APPEND, CREATE_OR_APPEND`) e analizzatore, poi si inseriscono documenti tramite `IndexWriter` con commit e chiusura; in lettura `DirectoryReader / IndexReader` espone lo stato dell'indice, come il numero di documenti attivi. Per i campi si distinguono `TextField` (analizzato), `StringField` (indicizzato tal quale), campi binari e numerici, oltre a `FieldType` per configurazioni su misura.
```java
// Apertura directory dell'indice su file system
FSDirectory fsdir = FSDirectory.open(new File("./resources/documenti_news").toPath());

// Configurazione IndexWriter (CREATE sovrascrive, APPEND accoda)
IndexWriterConfig iwc = new IndexWriterConfig(new StandardAnalyzer());
iwc.setOpenMode(IndexWriterConfig.OpenMode.CREATE);
IndexWriter writer = new IndexWriter(fsdir, iwc);

// Creazione del documento e aggiunta dei campi
Document doc = new Document();
doc.add(new TextField("super_name", "Spider-Man", Field.Store.NO));
doc.add(new TextField("name", "Peter Parker", Field.Store.NO));
doc.add(new TextField("category", "superhero", Field.Store.NO));
doc.add(new TextField("powers", "agility, spider-sense", Field.Store.NO));

writer.addDocument(doc);
writer.close();

// Verifica del numero di documenti attivi nell'indice
IndexReader reader = DirectoryReader.open(fsdir);
int numDocs = reader.numDocs();
System.out.println("Numero di documenti nell'indice: " + numDocs);```
Per aggiungere più documenti atomicamente in un solo blocco si usa `addDocuments(Iterable<...>)` seguito da `writer.commit()`, come mostrato nel seguente codice:
```java
List<Document> docs = new ArrayList<>();
Document doc1 = new Document();
doc1.add(new TextField("title", "Alice in Wonderland", Field.Store.YES));
doc1.add(new TextField("content", "A girl falls into a rabbit hole.", Field.Store.YES));
docs.add(doc1);

writer.addDocuments(docs);
writer.commit();
```
Sul piano del ranking, Lucene adotta il modello vettoriale e calcola la rilevanza con Okapi BM25 che perfeziona TF-IDF introducendo due parametri.
+ Il parametro $k_i$ controlla la saturazione della frequenza (con valore predefinito di 1.2 in Lucene)
+ Il parametro $b$ regola la normalizzazione rispetto alla lunghezza media del documento per evitare che testi molto lunghi prevalgano solo per estensione.
$
"Score"(D, Q) = sum_(i in Q) "IDF"(q_i) dot ("tf"(q_i, D) dot (k_1 +  1)) / ("tf"(q_i, D) + k_1 dot (1 - b + b dot abs(D) / "avgdl"))
$
La ricerca si appoggia a `IndexSearcher` e a parser come `QueryParser` (con sintassi `campo:valore` e campo di default) restituendo `TopDocs`. Prima dell'indice e della query interviene l'analisi testuale: un `Analyzer` combina un `Tokenizer` (che spezza il testo in `TokenStream`) e una sequenza di `ToklenFilter` (minuscole, stopword, lunghezza, stemming come Porter), con varianti pronte (`Keyword, WhiteSpace, Simple, Stop, Standard`) e la possibilità di estendere `Analyzer` per l'italiano.

```java
IndexSearcher searcher = new IndexSearcher(DirectoryReader.open(fsdir));
QueryParser qp = new QueryParser("name", new StandardAnalyzer());
Query q = qp.parse("parker");
TopDocs topdocs = searcher.search(q, 10);
System.out.println("Found " + topdocs.totalHits.value + " document(s).");
```
Per interrogare più campi in parallelo si utilizza `MultiFieldQueryParser`, che espande la query in una disgiunzione su tutti i campi indicati (concettualmente `name:parker OR category:parker OR powers:parker`):
```java
String[] fields = {"name", "category", "powers"};
MultiFieldQueryParser parser = new MultiFieldQueryParser(fields, analyzer);
Query query = parser.parse("parker");
TopDocs results = searcher.search(query, 10);
```
Tra i tokenizer si distinguono `StandardTokenizer, WhiteSpaceTokenizer` e `LetterTokenizer`; tr ai filtri `LowerCaseFilter, StopFilter, LengthFilter` e `PorterStemFilter`.
```java
public static List<String> getTokens(Reader reader, Analyzer analyzer) throws IOException {
    List<String> tokens = new ArrayList<>();
    TokenStream tokenStream = analyzer.tokenStream("text", reader);
    tokenStream.reset();
    CharTermAttribute cattr = tokenStream.addAttribute(CharTermAttribute.class);
    while (tokenStream.incrementToken()) {
        tokens.add(cattr.toString());
    }
    tokenStream.end();
    return tokens;
}
```
Oltre alle stringhe parsate, Lucene permette di comporre query a codice con `BooleanQuery.Builder` e `TermQuery`, legando le clausole con `SHOULD` (logica `OR`) e `MUST` (logica `AND`).
```java
FSDirectory fsdir = FSDirectory.open(new File("./resources/alice").toPath());
IndexSearcher searcher = new IndexSearcher(DirectoryReader.open(fsdir));

BooleanQuery.Builder qb = new BooleanQuery.Builder();
qb.add(new TermQuery(new Term("chapter", "rabbit")), BooleanClause.Occur.SHOULD);
qb.add(new TermQuery(new Term("chapter_text", "alice")), BooleanClause.Occur.SHOULD);
Query q = qb.build();

TopDocs topdocs = searcher.search(q, 10);
System.out.println("Found " + topdocs.totalHits.value + " document(s).");
```
La sintassi di ricerca di `QueryParser` supporta wildcard (`tes*`, `te?t`, `te*t`), fuzzy search basate sulla distanza di Levenshtein, range search inclusivi o esclusivi (`mod_date:[20020101 TO 20030101`), proximity search sulle frasi (`"jakarta apache"~10`), boosting dei termini (`jakarta^4 apache`), opearatori booleani, operatori di obbligo e probizione (`+`/`-`) ed escape dei caratteri speciali con `\`.
Per la manutenzione dell'indice, IndexWriter espone `deleteDocuments(Term...), deleteDocuments(Query...), updateDocument(Term, doc)` e `updateDocuments(Term, docs)` (l'aggiornamento cancella e reinserisce atomicamente). Va ricordato che la cancellazione non recupera immediatamente lo spazio occupato su disco. \
Quando servono informazioni a grana fine, per highlighting, feedback, clustering o confronto tra documenti, entrano in gioco le Posting API e i Term Vectors: si abilita la memorizzazione di vettori, posizioni e offset su un `FieldType` in fase di indicizzazione, poi in lettura si risale da `IndexReader.getTermVectors` a `Fields`, `Terms`, `TermsEnum` e `PostingsEnum` per leggere frequenze, posizioni e offset iniziali/finali.
```java
FieldType ft = new FieldType(TextField.TYPE_NOT_STORED);
ft.setTokenized(true);
ft.setStoreTermVectors(true);
ft.setStoreTermVectorPositions(true);
ft.setStoreTermVectorOffsets(true);
// opzionale: ft.setStoreTermVectorPayloads(true);

Document doc1 = new Document();
doc1.add(new StringField("id", "1", Field.Store.YES));
doc1.add(new Field("text", new FileReader("./resources/text/es1.txt"), ft));
writer.addDocument(doc1);

Fields fields = ireader.getTermVectors(docid);
for (String field : fields) {
    Terms terms = fields.terms(field);
    TermsEnum termsEnum = terms.iterator();
    BytesRef term;
    while ((term = termsEnum.next()) != null) {
        System.out.print(term.utf8ToString());
        PostingsEnum postings = termsEnum.postings(null, PostingsEnum.ALL);
        while (postings.nextDoc() != DocIdSetIterator.NO_MORE_DOCS) {
            System.out.println(":" + postings.freq());
            for (int i = 0; i < postings.freq(); i++) {
                int position = postings.nextPosition();
                System.out.println("\t" + position + "\t{"
                    + postings.startOffset() + ", " + postings.endOffset() + "}");
            }
        }
    }
}
```
== Spacy
*spaCy* è una libreria Python veloce, scalabile e ad alto livello per il Natural Language Processing (NLP). Il notebook di riferimento utilizza la versione `3.8.18`, installabile tramite `pip`, e si appoggia a modelli linguistici addestrati che racchiudono tutto ciò che serve per elaborare testi in una specifica lingua. spaCy mette a disposizione pipeline di dimensioni, velocità e accuratezza differenti: per l'inglese, la differenza tra il modello piccolo (`en_core_web_sm`, 12.8 MB) e quello grande (`en_core_web_lg`, 400.7 MB) è di circa 31 volte in termini di peso. \
Una volta scaricato il modello, lo si scarica con `spacy.load`, ottenendo una pipeline convenzionalmente chiamata `nlp`. Ispezionando `nlp.pipe_names` si osservano i componenti attivi nell'ordine di esecuzione: `['token2vec', 'tagger', 'parser', 'attribute_ruler', 'lemmatizer', 'ner']`. `tok2vec` trasforma ogni token in un vettore numerico; `tagger` predice il `tag_` fine-grained sfruttando il contesto; `parser` calcola l'analisi sintattica a dipendenze e ricava i confini di frase; `attribute_ruler` applica regole deterministiche per assegnare attributi ai token, ricavando in particolare `pos_` dal `tag_`; `lemmatizer` assegna la forma base infine `ner` riconosce le entità nominate salvandole in `doc.ents`. La tokenizzazione è invece un componente speciale sempre incluso in ogni pipeline, motiva per cui non compare esplicitamente in `pipe_names`. \
La tokenizzazione è il primo passo di quasi tutte le applicazioni NLP. Passando una stringa alla pipeline `nlp`, si ottiene un oggetto `Doc`, cioè una sequenza di oggetti `Token`. Nonostante l'elaborazione, `Doc` conserva tutte le informazioni del testo sorgente.
```python
text = "Hello World!"
doc = nlp(text)

for i, token in enumerate(doc):
    print(f"Token {i}: {token.text}")

print("".join([token.text_with_ws for token in doc]))

for token in doc:
    print(f"Token: {token.text}, Start index: {token.idx}")
```
Ogni `Token` espone attributi linguistici e ortografici fondamentali: `.lemma_` fornisce la forma canonica del dizionario; `.is_punct` e `.is_space` segnalano rispettivamente punteggiatura e spazi; `.shape_` riassume la forma ortografica; `pos_` riporta l'Universal POS tag e `tag_` il Penn Treebank POS tag, più granulare e capace di distinguere singolare/plurale o i diversi tempi verbali.
```python
text = "On January 12th, I am going to eat apples"
doc = nlp(text)

print("text\ti\tidx\tlemma_\tis_punct\tis_space\tshape_\tpos_\ttag_")
print("-" * 80)
for token in doc:
    print("{0}\t{1}\t{2}\t{3}\t\t{4}\t\t{5}\t{6}\t{7}\t{8}".format(
        token.text, token.i, token.idx, token.lemma_,
        token.is_punct, token.is_space, token.shape_,
        token.pos_, token.tag_
    ))
```
La _sentence segmentation_ individua i confini tra le frasi in un testo continuo. L'oggetto `Doc` permette di iterare direttamente sulle singole frasi attraverso l'attributo `.sents`; ciascuna frase è a sua volta composta da oggetti `Token` dotati degli stessi attributi appena visti.
```python
text = "This is a sentence. This is another sentence."
doc = nlp(text)

for i, sent in enumerate(doc.sents):
    print(f"Sentence {i}: {sent}")

first_sent = next(doc.sents)
for tok in first_sent:
    print(f"{type(tok)}\t{tok.text}")
```
La riduzione di caratteri speciali e stopword riduce il rumore nei dati e rientra nella fase di _feature engineering_ del machine learning classico. Ad esempio, in un task si _sentiment analysis_, se per un artefatto del dataset tutte le frasi positivi contenessero una virgola, un modello potrebbe fare overfitting su quel segnale spurio. Per filtrare i caratteri speciali si sfruttano le proprietà booleane di `Token`: `.is_punct` per la punteggiatura, `.is_alpha` per parole composte esclusivamente da lettere, `.is_digit` per i numeri `.is_space` per gli spazi. Ricomponendo con `.text_with_ws` è possibile ottenere una stringa ripulita mantenendo la spaziatura originale.
```python
text = "Sample text with numbers (123), symbols @$%^&* and punctuation :;,."
doc = nlp(text)

clean_text = [token.text for token in doc if token.is_alpha]
print("Tokens without numbers, symbols, and punctuations:", clean_text)
"".join([token.text_with_ws for token in doc if token.is_alpha])
```
Per le stopword non esiste una lista universale valida per ogni applicazione e può essere personalizzato tramite `nlp.vocab`.
```python
text = "The movie I saw last night was not that good"
doc = nlp(text)
print("Tokens without stopwords:", [token.text for token in doc if not token.is_stop])

# Personalizzazione del vocabolario
nlp.vocab["saw"].is_stop = True
nlp.vocab["not"].is_stop = False

doc = nlp(text)
print("Tokens without stopwords:", [token.text for token in doc if not token.is_stop])
"".join([token.text_with_ws for token in doc if not token.is_stop])
```
Lemmatizzazione e stemming riducono le parole alle rispettive forme base per uniformarne le varianti. In spacy la lemmatizzazione è nativa e accessibile tramite `.lemma_`; lo stemming non è invece incluso nativamente e viene eseguito ricorrendo al `PorterStemmer` dela libreria *NLTK*.
```python
text = "The studies showed that the mice were running."
doc = nlp(text)

lemmas = [token.lemma_ for token in doc]
print("Lemmas:", lemmas)

# Stemming tramite NLTK (dopo !pip install nltk)
from nltk.stem import PorterStemmer

stemmer = PorterStemmer()
stems = [stemmer.stem(token.text) for token in doc]
print("Stems:", stems)
```
Il POS tagging assegna a ogni token il ruolo grammaticale all'interno della frase, accessibile sia nella forma universale sia in quella dettagliata Penn Treebank. \
La _Named Entity Recognition_ (NER) identifica e classifica entità nominate come persone, luoghi, organizzazioni o valori numerici. spaCy supporta 18 categorie principali: `PERSON`, `NORP` (nazionalità, gruppi religiosi o politici), `FAC` (edifici, aereoporti, ponti), `ORG`, `GPE` (stati e città), `LOC` (luoghi non-GPE), `PRODUCT`, `EVENT`, `WORK_OF_ART`, `LAW`, `LANGUAGE`, `DATE`, `TIME`, `PERCENT`, `MONEY`, `QUANTITY`, `ORDINAL` e `CARDINAL`. Le entità rilevate si trovano in `doc.ents`. A livello di singolo token, la posizione all'interno di un'entità segue la notazione *IOB* (_Inside, Outside, Beginning_), leggibile tramite `token.ent_iob_` e `token.ent_type_`.
```python
text = "On January 12th, I will be in Rome."
doc = nlp(text)
for ent in doc.ents:
    print(f"Entity text: {ent.text} \t Label: {ent.label_} \t Start index: {ent.start_char}  \t End index: {ent.end_char}")

# Annotazione IOB a livello di token
text = "Next week I'll be in Madrid."
doc = nlp(text)
iob_tagged = [
    (
        token.text,
        token.tag_,
        "{0}-{1}".format(token.ent_iob_, token.ent_type_) if token.ent_iob_ != 'O' else token.ent_iob_
    ) for token in doc
]
print(iob_tagged)

# Visualizzazione con displaCy
from spacy import displacy
text = "I just bought 2 shares at 9 a.m. because the stock went up 30% in just 2 days, according to the WSJ"
doc = nlp(text)
displacy.render(doc, style='ent', jupyter=True)
```
Un _noun chunk_ è un sintagma nominale che raccoglie un sostantivo insieme ai suoi modificatori. In spaCy si accede ai noun chunks tramtie `doc.noun_chunks`, potendo ispezionare il testo completo e la testa grammaticale del sintagma (`.root.text`). \
Il _dependency parsing_ ricostruisce la struttura sintattica della frase come albero di dipendenze, collegando ogni token alla sua parola reggente tramite una relazione grammaticale. Nella frase _The quick brown fox jumps over the lazy dog_, il verbo _jumps_ è la radice (`ROOT`); _fox_ ne è il soggetto nominale (`nsubj`), modificato dal determinante _The_ e dagli aggettivi _quick_ e _brown_ (`amod`); la preposizione _over_ (`prep`) dipende da _jumps_ e rende l'oggetto preoposizionale _dog_ (`pobj`), a sua volta specificato da _the_ (`det`) e _lazy_ (`amod`).
```python
text = "The quick brown fox jumps over the lazy dog."
doc = nlp(text)

for token in doc:
    print("{0}/{1} <--{2}-- {3}/{4}".format(
        token.text, token.tag_, token.dep_, token.head.text, token.head.tag_))

displacy.render(doc, style='dep', jupyter=True)
```
La _sentiment analysis_ classifica la polarità emotiva di un testo misurandone l'intensità. spaCy non include nativamente un modulo per questo compito e, per questo, si affianca la libreria *vaderSentiment*. Il metodo `popularity_scores` di `SentimentIntensityAnalyzer` restituisce un dizionario `neg, neu` e `pos` nell'intervallo [0, 1] e `compound` nell'intervallo [-1, 1] come punteggio riassuntivo. Combinando VADER con `doc.sents` è possibile valutare il sentiment di ogni singola frase. \
È possibile integrare questo comportamento sugli oggetti `Span` (frasi in spaCy), tramite `Span.set_extension`.
```python
from spacy.tokens import Span

def compute_sentiment_scores(sent):
    return sentiment_analyzer.polarity_scores(sent.text)

Span.set_extension('sentiment_score', getter=compute_sentiment_scores, force=True)

doc = nlp(text)
for sent in doc.sents:
    print(f"Sentiment for '{sent.text}': {sent._.sentiment_score}")
```
Inoltre, è possibile creare un vero e proprio componente aggiuntivo da inserire nella pipeline nativa di spaCy. Il codice per farlo è il seguente:
```python
import nltk
from nltk.corpus import wordnet as wn
from spacy.tokens import Token
from spacy.language import Language

nltk.download('wordnet')

def penn_to_wordnet(tag):
    if tag.startswith('N'):
        return 'n'  # Noun
    elif tag.startswith('V'):
        return 'v'  # Verb
    elif tag.startswith('J'):
        return 'a'  # Adjective
    elif tag.startswith('R'):
        return 'r'  # Adverb
    return None

class WordnetDefinition:
    def __init__(self, nlp):
        Token.set_extension('definition', default=None, force=True)

    def __call__(self, doc):
        for token in doc:
            wn_pos = penn_to_wordnet(token.tag_)
            if wn_pos is None:
                continue
            synsets = wn.synsets(token.lemma_, wn_pos)
            if synsets:
                synset = synsets[0]
                token._.definition = synset.definition(lang="eng")
        return doc

@Language.factory("wordnet_definition")
def create_wordnet_definition_component(nlp, name):
    return WordnetDefinition(nlp)

nlp.add_pipe("wordnet_definition", last=True)
doc = nlp("Paris is the awesome capital of France.")
for token in doc:
    print(f"Token: {token.lemma_}\nDefinition: {token._.definition}\n")
```
La differenza tra un attributo definito tramite _getter_ e un componente esplicito della pipeline risiede nel momento di esecuzione: il getter è *lazy* e ricalcola il valore ogni volta che vi si accede; il componente di pipeline è *eager*, calcola tutto durante la chiamata `nlp(text)` ed è preferibile quando il dato viene letto frequentemente, con l'ulteriore vantaggio di poter essere parallelizzato.
== Implementazione di un Content-Base Recommender System
Un sistema _content-based_ suggerisce film simili, per contenuto, a quelli che l'utente ha già apprezzato. Il notebook segue questa pipeline:
+ caricamento e preparazione dei dati;
+ rappresentazione dei film come vettori (TF-IDF o conteggi);
+ calcolo della similarità (coseno o Pearson);
+ raccomandazione a partire da un film o da un profilo utente.
Il dataset TMDB è diviso in due file: `movies.csv` (metadati, 4803 film e 20 colonne) e `credits.csv` (cast e troupe). Vanno scaricati dagli URL _raw_:
```python
movie_data_all = pd.read_csv("movies.csv", encoding='utf-8')
```
Il voto medio viene corretto in base al numero di voti:
$ "WR" = v / (v + m) dot R + m / (v + m) dot C $
dove $v$ è il numero di voti del film, $R$ il suo voto medio, $C$ il voto medio globale e $m$ il 90° percentile di `vote_count`. Con pochi voti, $"WR"$ si avvicina a $C$.
```python
m = movie_data_all['vote_count'].quantile(0.90)
C = movie_data_all['vote_average'].mean()

def weighted_rating(movies):
    v = movies['vote_count']
    R = movies['vote_average']
    return (v/(v+m) * R) + (m/(m+v) * C)

movie_data_all['weighted_rating'] = movie_data_all.apply(weighted_rating, axis=1)
```
`TfidfVectorizer` di scikit-learn usa di default una variante con IDF smussato e normalizza ogni riga in norma $L_2$.

```python
from sklearn.feature_extraction.text import TfidfVectorizer
tfidf = TfidfVectorizer(stop_words='english')
movie_data_all['overview'] = movie_data_all['overview'].fillna('')
tfidf_matrix = tfidf.fit_transform(movie_data_all['overview'])  # (4803, 20978)
```
Il `CountVectorizer` è il modello _bag-of-words_: conta le occorrenze, senza IDF. I termini più frequenti nelle trame sono _life_, _new_, _young_, _world_, _man_.
```python
from sklearn.feature_extraction.text import CountVectorizer
cntVec = CountVectorizer(stop_words='english')
cntVec_matrix = cntVec.fit_transform(movie_data_all['overview'])  # (4803, 20978)

words = cntVec.get_feature_names_out()
counts = cntVec_matrix.sum(axis=0).reshape(-1,1).tolist()
word_count = dict(sorted(zip(words, counts), key=lambda x: x[1], reverse=True)[:20])
wordcloud = WordCloud(max_words=100, relative_scaling=0.5,
                      background_color='white', height=2000, width=3000)
wordcloud = wordcloud.generate(str(overview_all))
plt.imshow(wordcloud, interpolation="bilinear")
```
Calcoliamo la similarità

```python
from sklearn.metrics.pairwise import linear_kernel

def computeCosineSimilarity(word_matrix):
    return linear_kernel(word_matrix, word_matrix)  # prodotto scalare

def computePearsonCorrelation(word_matrix):
    return np.corrcoef(word_matrix)                 # richiede matrice densa
```
Per raccomandare un singolo film si costruisce la mappa titolo $arrow.r$ indice, si ordinano i film per similarità, si scarta il primo (il film stesso), si prendono i 10 successivi e li si riordina per `weighted_rating`.

```python
movie_indices = pd.Series(movie_data_all.index,
                          index=movie_data_all['title']).drop_duplicates()

def get_movie_recommendations(movie_title, similarity_scores):
    movie_idx = movie_indices[movie_title]
    similarity_scores = list(enumerate(similarity_scores[movie_idx]))
    similarity_scores = sorted(similarity_scores, key=lambda x: x[1], reverse=True)
    similarity_scores = similarity_scores[1:11]
    movie_similar_indices = [i[0] for i in similarity_scores]
    return movie_data_all[['title', 'weighted_rating']] \
        .iloc[movie_similar_indices] \
        .sort_values('weighted_rating', ascending=False)
```

```python
cosine_similarity = computeCosineSimilarity(tfidf_matrix)
get_movie_recommendations('Spectre', cosine_similarity)

corrcoef_similarity = computePearsonCorrelation(tfidf_matrix.toarray())
get_movie_recommendations('Spectre', corrcoef_similarity)
```
Con più film visti, il profilo utente è il *centroide* dei loro vettori:

$ bold(u) = 1 / abs(P) sum_(i in P) bold(x)_i $
La similarità va calcolata al momento, perché il profilo non è noto a priori (problema di scalabilità). I film già in $P$ vengono esclusi.

```python
def get_movie_recommendations_given_profile(movie_titles, similarity_scores, k=10):
    # similarity_scores è in realtà la matrice degli embedding
    movie_indices_list = [movie_indices[t] for t in movie_titles if t in movie_indices]

    movie_embeddings = similarity_scores[movie_indices_list]
    user_profile_embedding = np.asarray(np.mean(movie_embeddings, axis=0))

    cosine_similarities = linear_kernel(
        user_profile_embedding.reshape(1, -1), similarity_scores).flatten()
    ranked = sorted(enumerate(cosine_similarities), key=lambda x: x[1], reverse=True)

    recommended_movies = []
    for idx, score in ranked:
        if idx not in movie_indices_list:
            recommended_movies.append((idx, score))
            if len(recommended_movies) == k:
                break

    movie_similar_indices = [movie[0] for movie in recommended_movies]
    return movie_data_all[['title', 'weighted_rating']] \
        .iloc[movie_similar_indices] \
        .sort_values('weighted_rating', ascending=False)

get_movie_recommendations_given_profile(['The Avengers', 'Star Wars'], tfidf_matrix)
```
Oltre alla trama si sfruttano regista, attori, keyword e generi.
```python
credit_data_all = pd.read_csv("credits.csv")
movie_credit_merged = movie_data_all.merge(credit_data_all,
    left_on=['id', 'title'], right_on=['movie_id', 'title'], how='inner')  # (4803, 24)

from ast import literal_eval
for feature in ['cast', 'crew', 'genres', 'keywords']:
    movie_credit_merged[feature] = movie_credit_merged[feature].apply(literal_eval)
```

Per estrarre le feature si utilizza il metodo `isinstance`:
```python
def get_director(crew):
    for data in crew:
        if data.get('job') == 'Director':
            return data.get('name')
    return ''

def get_actors(cast):      # primi 5 attori
    return [x['name'] for x in cast][:5] if isinstance(cast, list) else []

def get_genres(genres):    # tutti i generi
    return [x['name'] for x in genres] if isinstance(genres, list) else []

def get_keywords(keywords):  # prime 10 keyword
    return [x['name'] for x in keywords][:10] if isinstance(keywords, list) else []

movie_credit_merged['director'] = movie_credit_merged['crew'].apply(get_director)
movie_credit_merged['actors'] = movie_credit_merged['cast'].apply(get_actors)
movie_credit_merged['genre_names'] = movie_credit_merged['genres'].apply(get_genres)
movie_credit_merged['keyword_names'] = movie_credit_merged['keywords'].apply(get_keywords)
```
Si passa al minuscolo e si tolgono gli spazi, così ogni nome diventa un unico token (es. `jamescameron`). Tutto viene poi concatenato in una sola stringa.

```python
def cleanUpData(data):
    if isinstance(data, list):
        return [str.lower(val.replace(" ", "")) for val in data]
    if isinstance(data, str):
        return str.lower(data.replace(" ", ""))
    return ''

for feature in ['director', 'actors', 'keyword_names', 'genre_names']:
    movie_credit_merged[feature] = movie_credit_merged[feature].apply(cleanUpData)

def createSoup(data):
    return data['director'] + ' ' + ' '.join(data['actors']) \
        + ' ' + ' '.join(data['keyword_names']) + ' ' + ' '.join(data['genre_names'])

movie_credit_merged['soup'] = movie_credit_merged.apply(createSoup, axis=1)
```

Dopodichè si effettuano raccomandazioni sulla _soup_:
```python
cntVec_matrix = cntVec.fit_transform(movie_credit_merged['soup'])  # (4803, 19502)

cosine_similarity = computeCosineSimilarity(cntVec_matrix)
get_movie_recommendations('Spectre', cosine_similarity)

corrcoef_similarity = computePearsonCorrelation(cntVec_matrix.toarray())
get_movie_recommendations('Spectre', corrcoef_similarity)

get_movie_recommendations_given_profile(['The Avengers', 'Star Wars'], cntVec_matrix)
```

Per il profilo dell'esempio compaiono soprattutto film Marvel e Star Wars.
== Classificatori come Content-Based RecSys
La raccomandazione diventa un problema di *classificazione binaria per utente*: dagli embedding dei film già valutati si impara a distinguere _like_ da _dislike_, poi si ordinano i film del catalogo per probabilità di like. Si confrontano KNN e Naive Bayes.

Due file: `ratings.csv` (voti da 1 a 5) e `metadata.csv` (titolo, generi e trama dei film).

```python
import warnings
warnings.filterwarnings("ignore")
import pandas as pd

ratings = pd.read_csv('ratings.csv')
metadata = pd.read_csv('metadata.csv')
```

Si individua l'utente più attivo e si sceglie, tra quelli con 100--300 voti, l'utente usato nel resto del notebook.

```python
interaction_counts = ratings['user_id'].value_counts()
most_active_user = interaction_counts.idxmax()
max_interactions = interaction_counts.max()

bet_int_users = interaction_counts[(interaction_counts > 100) &
                                   (interaction_counts < 300)].reset_index()
user_id = list(bet_int_users['user_id'])[0]
```

Per la classificazione i voti 4--5 diventano 1 (like), i voti 1--3 diventano 0 (dislike).

```python
ratings['bin_rat'] = (ratings['rating'] >= 4).astype(int)
```

Unendo voti e metadati si ottengono le preferenze dell'utente:

```python
df = pd.merge(metadata, ratings, on='movie_id').sort_values(by=['user_id'])

user_like = df[(df['user_id'] == user_id) & (df['bin_rat'] == 1)]['name']
user_dislike = df[(df['user_id'] == user_id) & (df['bin_rat'] == 0)]['name']
```

Ogni film è rappresentato dal vettore TF-IDF della sua trama, usando le stopword inglesi di NLTK. La matrice ha una riga per film e una colonna per termine.

```python
from sklearn.feature_extraction.text import TfidfVectorizer
import nltk
from nltk.corpus import stopwords

metadata['overview'] = metadata['overview'].fillna('')

nltk.download('stopwords')
stop_words = list(stopwords.words('english'))

vectorizer = TfidfVectorizer(stop_words=stop_words)
tfidf_matrix = vectorizer.fit_transform(metadata['overview'])

tfidf_features = pd.DataFrame(tfidf_matrix.toarray(),
    columns=vectorizer.get_feature_names_out(), index=metadata['movie_id'])
```

Si calcola la similarità coseno tra tutti i film e si prendono i 10 più vicini a un film scelto, escludendo il film stesso.

$ cos(bold(a), bold(b)) = (bold(a) dot bold(b)) / (norm(bold(a)) norm(bold(b))) $

```python
from sklearn.metrics.pairwise import cosine_similarity
similarity_matrix = cosine_similarity(tfidf_matrix)

item_id = chosen_movie_id  # id del film di riferimento
item_index = tfidf_features.index.get_loc(item_id)
similarity_scores = list(enumerate(similarity_matrix[item_index]))
similarity_scores = sorted(similarity_scores, key=lambda x: x[1], reverse=True)

top_k_similar = similarity_scores[1:11]
top_k_similar_ids = [(tfidf_features.index[i], s) for i, s in top_k_similar]
```

$X$ contiene gli embedding dei film votati (prima i like, poi i dislike), $y$ le etichette: $X in RR^(n times d)$, $y in {0, 1}^n$, con $n$ film votati e $d$ termini.

```python
import numpy as np

movie_embs = tfidf_matrix.toarray()

likes = df[(df['user_id'] == user_id) & (df['bin_rat'] == 1)]['movie_id']
like_indices = [tfidf_features.index.get_loc(i) for i in likes]
like_embeddings = movie_embs[like_indices]

dislikes = df[(df['user_id'] == user_id) & (df['bin_rat'] == 0)]['movie_id']
dislike_indices = [tfidf_features.index.get_loc(i) for i in dislikes]
dislike_embeddings = movie_embs[dislike_indices]

X = np.array([np.array(e) for e in like_embeddings] +
             [np.array(e) for e in dislike_embeddings])
y = np.array([1] * len(likes) + [0] * len(dislikes))
```

Con il classificatore K-Nearest Neighbors (KNN) un film viene classificato in base ai $k = 20$ film votati più vicini. La probabilità di like è la frazione di vicini positivi:

$ P("like" | bold(x)) = 1 / k sum_(i in N_k (bold(x))) y_i $

```python
from sklearn.neighbors import KNeighborsClassifier
cb_knn = KNeighborsClassifier(n_neighbors=20)
cb_knn.fit(X, y)
```

Si predice la probabilità per i film non ancora visti e si prendono i primi 10.

```python
all_movie_ids = set(tfidf_features.index)
observed_movie_ids = set(likes + dislikes)
unobserved_movie_ids = all_movie_ids - observed_movie_ids

unobserved_indices = [tfidf_features.index.get_loc(i) for i in unobserved_movie_ids]
unobserved_embeddings = movie_embs[unobserved_indices]

scores = cb_knn.predict_proba(unobserved_embeddings)
like_scores = scores[:, 1]

movie_scores = list(zip(unobserved_movie_ids, like_scores))
sorted_movie_scores = sorted(movie_scores, key=lambda x: x[1], reverse=True)

for i, (movie_id, score) in enumerate(sorted_movie_scores[0:10]):
    name = metadata[metadata['movie_id'] == movie_id]['name'].values[0]
    print(f"{i+1}): {name}, Score: {score:.4f}")
```

Il secondo classificatore, Naive Bayes multinomiale, applica il teorema di Bayes assumendo le feature indipendenti data la classe:

$ P(c | bold(x)) prop P(c) product_j P(t_j | c)^(x_j) $

È pensato per conteggi, ma in pratica funziona anche con pesi TF-IDF.

```python
from sklearn.naive_bayes import MultinomialNB
cb_nb = MultinomialNB()
cb_nb.fit(X, y)

scores = cb_nb.predict_proba(unobserved_embeddings)
```

La procedura di raccomandazione è la stessa del KNN, ma la classifica ottenuta è diversa.
== Collaborative e Contet-Based Filtering con Cornac
Il laboratorio costruisce e confronta raccomandatori _collaborative filtering_ (CF) e _content-based_ (CB) all'interno di un unico framework, *Cornac*. Tutti i modelli ricevono lo stesso split e sono valutati con le stesse metriche, così le differenze dipendono dai modelli e non dal resto della pipeline. Si usano i voti di MovieLens, i metadati di film e utenti e un testo descrittivo per ogni film.

```python
import numpy as np
import pandas as pd
import scipy.sparse as sp
from sklearn.preprocessing import normalize
import cornac
from cornac.datasets import movielens
from cornac.data import TextModality
from cornac.data.text import BaseTokenizer
from cornac.eval_methods import RatioSplit, BaseMethod
from cornac.metrics import Precision, Recall, NDCG, AUC, RMSE, MAE
from cornac.models import Recommender, GlobalAvg, BaselineOnly, MostPop, SVD, EASE
from cornac.exception import ScoreException

SEED = 42
ratings_uirt = movielens.load_feedback(fmt="UIRT", variant="1M")  # (user, item, voto, timestamp)
```

L'analisi esplorativa mette in luce le difficoltà tipiche dei dati di raccomandazione: la matrice utenti--film è molto *sparsa*, la popolarità ha una *coda lunga* e utenti diversi usano la scala dei voti in modo diverso (_user bias_). La densità e la media smorzata, che avvicina alla media globale $mu$ i film con pochi voti, sono:

$ "densità" = (\#"voti") / (\#"utenti" times \#"film"), quad tilde(r)_i = (sum_u r_(u i) + m mu) / (n_i + m) $

```python
density = n_ratings / (n_users * n_items)
item_stats["damped_mean"] = (item_stats.mean_rating * item_stats.n_ratings + m * mu) \
                            / (item_stats.n_ratings + m)
```

Il testo di ogni film unisce generi, trama e recensioni. Si tengono solo i film che hanno trama o recensioni, così CF e CB lavorano sullo stesso catalogo.

```python
def build_text(row):
    reviews = row["reviews"]
    if MAX_REVIEW_WORDS is not None:
        reviews = " ".join(reviews.split()[:MAX_REVIEW_WORDS])
    parts = []
    if row["genres"]:      parts.append(f"Genres: {row['genres']}.")
    if row["description"]: parts.append(f"Plot: {row['description']}")
    if reviews:            parts.append(f"Reviews: {reviews}")
    return "\n".join(parts)

has_plot = set(plot_ids)
data = [(u, i, r) for (u, i, r, t) in ratings_uirt if i in has_plot]
```

Il protocollo di valutazione tiene l'80% dei voti per il training e il 20% per il test. Un film è _rilevante_ se ha voto almeno 4. Il testo viene agganciato allo split come *modalità*: i modelli CF la ignorano, quelli CB la leggono.

```python
def make_text_modality():
    return TextModality(corpus=plots, ids=plot_ids,
        tokenizer=BaseTokenizer(sep=" ", stop_words="english"),
        max_vocab=8000, max_doc_freq=0.5)

split = RatioSplit(data=data, test_size=0.2, rating_threshold=4.0,
    exclude_unknowns=True, item_text=make_text_modality(), seed=SEED, verbose=True)
train = split.train_set

rating_metrics = [MAE(), RMSE()]
ranking_metrics = [Precision(k=10), Recall(k=10), NDCG(k=10), AUC()]
```

MAE e RMSE misurano l'errore sul voto predetto e hanno senso solo per modelli che producono voti. Le metriche di ranking valutano invece la lista top-$K$: Precision (quota di rilevanti nella lista), Recall (quota di rilevanti trovati), NDCG (premia i successi in alto) e AUC (probabilità che un film rilevante preceda uno non rilevante).

I modelli *neighbourhood* usano solo le interazioni. *ItemKNN* confronta le colonne della matrice $R$ (film), *UserKNN* le righe (utenti), entrambi con la similarità coseno. Si tengono i $k$ vicini più simili e lo score è una somma pesata:

$ "score"_"item" (u, i) = sum_(j in I_u inter N_k (i)) "sim"(i, j) r_(u j), quad
  "score"_"user" (u, i) = sum_(v in N_k (u)) "sim"(u, v) r_(v i) $

Essendo una somma e non una media, lo score non è un voto predetto e premia i film con molte evidenze. Poiché i voti sono positivi, la similarità cattura soprattutto la _co-occorrenza_: anche un voto basso spinge in alto i film simili. Con $k$ piccolo le raccomandazioni sono più personali ma rumorose; con $k$ grande tendono ai film popolari.

```python
def keep_top_k(S, k):
    S = np.asarray(S, dtype=np.float32)
    np.fill_diagonal(S, 0)
    cols = np.argpartition(-S, k, axis=1)[:, :k]
    rows = np.repeat(np.arange(S.shape[0]), k)
    return sp.csr_matrix((S[rows, cols.ravel()], (rows, cols.ravel())), shape=S.shape)
```

Per creare un modello in Cornac basta estendere `Recommender` e implementare `fit` e `score`:

```python
class ItemKNN(Recommender):
    def __init__(self, k=100, name="ItemKNN"):
        super().__init__(name=name)
        self.k = k

    def fit(self, train_set, val_set=None):
        super().fit(train_set, val_set)
        self.R = train_set.matrix.tocsr().astype(np.float32)
        items = normalize(self.R.T.tocsr())
        self.sim = keep_top_k((items @ items.T).toarray(), self.k)
        return self

    def score(self, user_idx, item_idx=None):
        if self.is_unknown_user(user_idx):
            raise ScoreException(f"Unknown user {user_idx}")
        s = (self.R[user_idx] @ self.sim.T).toarray().ravel()
        return s if item_idx is None else s[item_idx]
```

`UserKNN` è identico, salvo che normalizza le righe (`users = normalize(self.R)`), calcola `users @ users.T` e ottiene lo score con `self.sim[user_idx] @ self.R`. La somma permette di spiegare ogni raccomandazione scomponendola nei suoi termini:

```python
r_u = model.R[u_].toarray().ravel()
terms = r_u * model.sim[i_].toarray().ravel()  # un contributo per ogni film votato
idx = np.nonzero(terms)[0]
idx = idx[np.argsort(-terms[idx])]             # "perché hai visto..."
```

L'`ItemKNN` integrato in Cornac è invece pensato per predire voti: calcola il coseno solo sui voti in comune e fa una media pesata. Film con pochissimi voti possono così ottenere similarità 1 e finire in cima, il che è dannoso per il ranking.

*EASE* mantiene la struttura di ItemKNN, ma _impara_ la matrice dei pesi item--item $B$ dalla matrice binaria $X$, con soluzione in forma chiusa:

$ min_B norm(X - X B)_F^2 + lambda norm(B)_F^2 quad "con" "diag"(B) = 0 $

$ hat(B) = I - P "diagMat"(bold(1) ⊘ "diag"(P)), quad P = (X^top X + lambda I)^(-1) $

La *matrix factorisation* (SVD) comprime ogni utente e ogni film in un vettore di $k$ fattori latenti. A differenza del KNN, può avvicinare due film anche se non hanno valutatori in comune.

$ hat(r)_(u i) = mu + b_u + b_i + bold(p)_u^top bold(q)_i $

I parametri si apprendono con la discesa stocastica del gradiente sui soli voti osservati, con regSeguono alcune osservazioni critiche, che non sono nel notebook.

- *Cold start ottimistico.* Il testo dei film include le recensioni, se presenti. Un film appena uscito di solito non ne ha, quindi la simulazione può sovrastimare i modelli CB. Per un test più realistico si possono usare solo generi e trama.
- *Download senza verifica.* Se il controllo del certificato fallisce, il notebook scarica il dataset disattivando la verifica TLS. Meglio correggere i certificati dell'ambiente.
- *Embedding scaricati.* Il `wget -O` sovrascrive il file degli embedding e, se il checksum non coincide, viene solo stampato un avviso: il file viene caricato comunque.olarizzazione $lambda$. Dato l'errore $e_(u i) = r_(u i) - hat(r)_(u i)$:

$ b_u &<- b_u + eta (e_(u i) - lambda b_u) \
  b_i &<- b_i + eta (e_(u i) - lambda b_i) \
  bold(p)_u &<- bold(p)_u + eta (e_(u i) bold(q)_i - lambda bold(p)_u) \
  bold(q)_i &<- bold(q)_i + eta (e_(u i) bold(p)_u - lambda bold(q)_i) $

```python
def make_svd(k=50, lambda_reg=0.05, name="SVD"):
    return SVD(k=k, max_iter=30, learning_rate=0.01,
               lambda_reg=lambda_reg, seed=SEED, name=name)

svd = make_svd()
cornac.Experiment(eval_method=split,
    models=[GlobalAvg(), BaselineOnly(max_iter=30, seed=SEED), svd],
    metrics=rating_metrics).run()
```

Il confronto con `GlobalAvg` e `BaselineOnly` separa il contributo dei bias da quello degli embedding. Aumentando $k$ o riducendo $lambda$ l'errore di training cala, ma cresce il rischio di overfitting. Come ranker, SVD può proporre film di nicchia con pochi voti molto alti, perché ottimizza il voto e non la probabilità che il film venga visto.

```python
def svd_rmse(model, dataset):
    u_idx, i_idx, r = dataset.uir_tuple
    pred = (model.global_mean + model.u_biases[u_idx] + model.i_biases[i_idx]
            + np.sum(model.u_factors[u_idx] * model.i_factors[i_idx], axis=1))
    return np.sqrt(np.mean((r - np.clip(pred, 1, 5)) ** 2))
```

Gli embedding $bold(q)_i$ catturano strutture interpretabili: si confrontano con il coseno e si visualizzano in 2D con la PCA. Sono affidabili solo per film con abbastanza voti.

```python
Qn = normalize(svd.i_factors)
reliable = n_train >= MIN_TRAIN_RATINGS
sims = Qn @ Qn[train.iid_map[REF_MOVIE]]       # REF_MOVIE: id di un film scelto

pca = PCA(n_components=2, random_state=SEED).fit(Qn[np.where(reliable)[0]])
XY = pca.transform(Qn)
```

I modelli *content-based* non guardano gli altri utenti. Il profilo utente è la somma dei vettori dei film votati, pesati con il voto centrato sulla media dell'utente, e lo score è il coseno con il film:

$ bold(x)_u = sum_(i in I_u) (r_(u i) - macron(r)_u) bold(v)_i / norm(bold(v)_i), quad "score"(u, i) = cos(bold(x)_u, bold(v)_i) $

La classe base gestisce i profili; le sottoclassi definiscono solo come rappresentare i film.

```python
class ContentProfile(Recommender):
    def __init__(self, name="ContentProfile", weighting="centered",
                 trainable=True, verbose=False):
        super().__init__(name=name, trainable=trainable, verbose=verbose)
        self.weighting = weighting

    def item_vectors(self, train_set, n_items):
        raise NotImplementedError

    def fit(self, train_set, val_set=None):
        super().fit(train_set, val_set)
        # total_items: include anche i film senza voti (cold start)
        self.item_vecs = normalize(self.item_vectors(train_set, self.total_items))

        R = train_set.matrix.tocsr().astype(np.float64)
        W = R.copy()
        counts = np.diff(W.indptr)
        if self.weighting == "centered":
            means = np.asarray(R.sum(axis=1)).ravel() / np.maximum(counts, 1)
            W.data -= np.repeat(means, counts)
            flat = np.repeat(np.asarray(abs(W).sum(axis=1)).ravel() == 0, counts)
            W.data[flat] = 1.0              # utenti con voti tutti uguali
        elif self.weighting == "liked":
            W.data = (W.data >= 4).astype(np.float64)
        else:
            raise ValueError(self.weighting)
        W.eliminate_zeros()

        self.user_profiles = normalize(W @ self.item_vecs[: R.shape[1]])
        return self

    def score(self, user_idx, item_idx=None):
        if self.is_unknown_user(user_idx):
            raise ScoreException(f"Can't make score prediction for user {user_idx}")
        s = self.item_vecs @ self.user_profiles[user_idx].T
        s = s.toarray().ravel() if sp.issparse(s) else np.asarray(s).ravel()
        return s if item_idx is None else s[item_idx]
```

La prima rappresentazione è TF-IDF, semplice e interpretabile ma cieca ai sinonimi e all'ordine delle parole:

$ "tf-idf"(t, d) = "tf"(t, d) dot log N / "df"(t) $

```python
class ContentTFIDF(ContentProfile):
    def item_vectors(self, train_set, n_items):
        return train_set.item_text.batch_tfidf(np.arange(n_items), keep_sparse=True)
```

La seconda usa il Transformer *MiniLM* (`all-MiniLM-L6-v2`), che produce vettori densi di 384 dimensioni capaci di cogliere il significato. Il modello non viene riaddestrato. Per non troncare i testi lunghi, li si divide in finestre sovrapposte, si codifica ogni finestra e si fa la media pesata per lunghezza.

```python
encoder = SentenceTransformer("sentence-transformers/all-MiniLM-L6-v2", device=device)

enc = tok(plots, max_length=encoder.max_seq_length, truncation=True, stride=STRIDE,
          return_overflowing_tokens=True, padding=False)
ids, owner = enc["input_ids"], np.asarray(enc["overflow_to_sample_mapping"])
# ... codifica a batch dei chunk in chunk_emb, lens = lunghezza di ogni chunk
A = sp.csr_matrix((lens, (owner, np.arange(len(ids)))), shape=(len(plots), len(ids)))
plot_emb = np.asarray(A @ chunk_emb, dtype=np.float32)
plot_emb /= np.linalg.norm(plot_emb, axis=1, keepdims=True)

def semantic_search(query, n=8):
    q = encoder.encode([query], normalize_embeddings=True)[0]
    sims = plot_emb @ q
    top = np.argsort(-sims)[:n]
    return pd.DataFrame({"title": [title.get(plot_ids[t], plot_ids[t]) for t in top],
                         "cosine": sims[top]})

class ContentMiniLM(ContentProfile):
    def __init__(self, item_embeddings, name="Content-MiniLM", **kwargs):
        super().__init__(name=name, **kwargs)
        self.item_embeddings = item_embeddings

    def item_vectors(self, train_set, n_items):
        dim = len(next(iter(self.item_embeddings.values())))
        V = np.zeros((n_items, dim), dtype=np.float32)
        for raw_id, idx in self.iid_map.items():
            if idx < n_items and raw_id in self.item_embeddings:
                V[idx] = self.item_embeddings[raw_id]
        return V
```

Tutti i modelli vengono poi confrontati in un unico esperimento, usando solo metriche di ranking.

```python
cf_models = [MostPop(), UserKNN(k=100), ItemKNN(k=100), make_svd(),
             EASE(lamb=500, name="EASE")]
models = cf_models + [ContentTFIDF(name="Content-TFIDF"),
                      ContentMiniLM(dict(zip(plot_ids, plot_emb)))]

exp = cornac.Experiment(eval_method=split, models=models,
                        metrics=ranking_metrics, user_based=True)
exp.run()
```

Oltre all'accuratezza si misurano la *copertura* del catalogo, la popolarità media dei film consigliati, la quota di coda lunga e la *personalizzazione* (quanto differiscono le liste di utenti diversi). Due modelli con NDCG simile possono comportarsi in modo molto diverso.

```python
def beyond_accuracy(model, users_, k=10):
    lists = [[train.iid_map[i] for i in
              model.recommend(u_, k=k, remove_seen=True, train_set=train)] for u_ in users_]
    flat = np.concatenate(lists)
    pairs = rng.choice(len(lists), size=(1000, 2))
    overlap = np.mean([len(set(lists[a]) & set(lists[b])) / k for a, b in pairs if a != b])
    return {"coverage": len(set(flat)) / train.num_items,
            "avg popularity": n_train[flat].mean(),
            "long-tail share": np.mean([x not in head_items for x in flat]),
            "personalisation": 1 - overlap}
```

Infine si simula il *cold start*, togliendo dal training tutti i voti del 20% dei film. I modelli CF non sanno nulla di questi film e non riescono a ordinarli, mentre i CB ci riescono grazie al testo. In pratica i sistemi reali combinano i due approcci.

```python
all_items = np.array(sorted({i for _, i, _ in data}))
cold_items = set(rng.choice(all_items, size=int(0.2 * len(all_items)), replace=False))
cold_train = [r for r in data if r[1] not in cold_items]
cold_test = [r for r in data if r[1] in cold_items]

cold_split = BaseMethod.from_splits(train_data=cold_train, test_data=cold_test,
    rating_threshold=4.0, exclude_unknowns=False,
    item_text=make_text_modality(), seed=SEED, verbose=True)

cornac.Experiment(eval_method=cold_split,
    models=[Random(), MostPop(), make_svd(), ContentTFIDF(name="Content-TFIDF"),
            ContentMiniLM(minilm_emb, name="Content-MiniLM")],
    metrics=[Recall(k=50), NDCG(k=50), AUC()], user_based=True).run()
```
