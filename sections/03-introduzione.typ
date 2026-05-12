
// 03-introduzione.typ

= Capitolo: LLM'S e RAG'S

== Introduzione all'LLM

Un Large Language Model (LLM) [4] è un sistema di intelligenza artificiale progettato per analizzare e produrre testo in modo autonomo. Si tratta di modelli addestrati su quantità estremamente estese di dati, da cui deriva l’aggettivo large. La loro architettura si basa su tecniche di machine learning e, in particolare, su reti neurali della famiglia dei transformer.

In termini più intuitivi, un LLM può essere visto come un software che ha osservato un numero sufficiente di esempi da riuscire a interpretare il linguaggio umano e altri tipi di informazioni complesse. L’addestramento avviene spesso su raccolte di testi provenienti dal web, che possono raggiungere dimensioni enormi. In alcuni casi, dopo la fase iniziale, il modello continua a essere aggiornato con nuovi contenuti.

La qualità dei dati utilizzati durante l’apprendimento è fondamentale: dataset poco curati porterebbero il modello a interiorizzare schemi linguistici inaccurati o distorti. Per questo motivo, chi sviluppa un LLM seleziona con attenzione le fonti da cui attingere. Il funzionamento interno si basa sul deep learning, un approccio che permette di individuare pattern e relazioni all’interno di dati non strutturati attraverso analisi probabilistiche, senza richiedere un intervento umano diretto.

Dopo l’addestramento principale, i modelli vengono spesso ulteriormente perfezionati. Questa fase può includere la messa a punto dei parametri o l’ottimizzazione rispetto ai prompt, così da specializzarli in compiti specifici come rispondere a domande, generare testi coerenti o tradurre da una lingua all’altra.

== A cosa servono gli LLM?

Gli LLM possono essere istruiti per svolgere un’ampia varietà di compiti. Tra gli impieghi più diffusi rientra l’utilizzo come sistemi di intelligenza artificiale generativa: quando ricevono un prompt o una domanda, sono in grado di produrre contenuti testuali coerenti e pertinenti. Un esempio noto è ChatGPT, che può elaborare testi di natura molto diversa come saggi, componimenti poetici o risposte discorsive  a partire dagli input forniti dagli utenti.

L’addestramento di un LLM può basarsi su qualunque insieme di dati sufficientemente esteso e complesso, inclusi i linguaggi di programmazione. Alcuni modelli sono infatti in grado di assistere gli sviluppatori nella scrittura del codice: possono generare funzioni su richiesta oppure completare porzioni di programma a partire da frammenti già esistenti.

Oltre a queste applicazioni, gli LLM trovano impiego in numerosi altri contesti, tra cui:

- L’analisi del sentiment: è una tecnica di Intelligenza Artificiale, basata soprattutto su Natural Language Processing (NLP), che permette di identificare e classificare il tono emotivo di un testo. L’obiettivo è capire se un contenuto esprime un sentimento positivo, negativo o neutro, oppure emozioni più specifiche come rabbia, gioia, paura o soddisfazione. è ampiamente usata in ambiti come social media monitoring, customer feedback, marketing, assistenza clienti e analisi della reputazione online, aiutando aziende e organizzazioni a comprendere opinioni, percezioni e trend emotivi degli utenti in modo automatico e scalabile.

- La ricerca sul DNA: supportata dall’Intelligenza Artificiale utilizza algoritmi di machine learning e deep learning per analizzare grandi quantità di dati genetici in modo rapido ed efficiente. L’IA è in grado di individuare pattern, mutazioni e correlazioni nel DNA che sarebbero difficili da rilevare con metodi tradizionali.Queste tecnologie vengono impiegate per la identificazione di varianti genetiche, la predizione di malattie, lo studio dell’evoluzione genetica e lo sviluppo della medicina personalizzata. Modelli avanzati, come le reti neurali profonde, possono analizzare sequenze genomiche per prevedere l’effetto di specifiche mutazioni sul funzionamento delle cellule.

- Nel servizio clienti: l’Intelligenza Artificiale viene utilizzata per migliorare l’efficienza e la qualità dell’assistenza agli utenti. Tecnologie come chatbot e assistenti virtuali, basati su NLP, sono in grado di comprendere le richieste dei clienti e fornire risposte automatiche rapide e coerenti, 24 ore su 24. L’IA permette anche di analizzare il sentiment delle conversazioni, individuando clienti insoddisfatti o situazioni critiche, e di instradare le richieste più complesse agli operatori umani. Inoltre, attraverso l’analisi dei dati storici, i sistemi intelligenti possono prevedere i bisogni dei clienti, personalizzare le risposte e suggerire soluzioni mirate.

- I chatbot: basati su Intelligenza Artificiale sono sistemi progettati per simulare una conversazione con l’utente in modo naturale. Utilizzano tecniche di Natural Language Processing (NLP) e machine learning per comprendere il linguaggio umano, interpretare le richieste e generare risposte appropriate.

- La ricerca online: basata sull’intelligenza artificiale utilizza algoritmi avanzati per migliorare la qualità e la pertinenza dei risultati rispetto alle ricerche tradizionali. I motori di ricerca intelligenti analizzano non solo le parole chiave, ma anche il contesto, l’intento dell’utente e le relazioni semantiche tra i termini.

== Architettura dell'LLM

=== Tokenizzation
Poiché l’architettura dei transformer opera nativamente su numeri (moltiplicazioni di matrici, prodotti scalari, funzioni di attivazione) piuttosto che su testo, è necessario mappare ogni input testuale in una rappresentazione numerica. Questo processo si articola in tre passaggi.

In primo luogo, l’input testuale viene elaborato da un processore, che esegue entrambe le trasformazioni testuali e suddivide il testo in segmenti denominati pretokens. Questa fase è nota come pretokenizzazione.

In secondo luogo, ciascun pretoken viene ulteriormente segmentato in token dal tokenizzatore, il quale si aspetta di ricevere esclusivamente l’output del preprocessore. Ogni token è una stringa di uno o più caratteri appartenenti a un insieme finito di stringhe, detto vocabolario.

Infine, poiché il vocabolario è finito e noto a priori, a ciascun token può essere assegnato un identificatore numerico. Questa mappatura viene applicata alla sequenza di token, consentendo di rappresentare qualsiasi testo in input come una sequenza numerica. Essendo la mappatura biunivoca, il lato output può generare una sequenza di identificatori numerici che può poi essere convertita nuovamente in token. Dopo aver annullato alcune operazioni di preprocessing, il risultato finale è nuovamente un testo leggibile.

Addestramento di un tokenizzatore
Addestrare un tokenizzatore, a volte indicato come vocabolarizzazione, significa individuare un vocabolario adatto V, ma comporta anche l'apprendimento di come utilizzarlo efficacemente. Una stringa qualsiasi $s$ di lunghezza $|s|$ può essere infatti segmentata in $2^{|s|-1}$ modalità ipotetiche, alcune delle quali contengono segmenti non presenti nel vocabolario.

L’iperparametro più rilevante durante la vocabolarizzazione è la dimensione del vocabolario |V|. Se il vocabolario è piccolo, esso tende a essere costituito principalmente da caratteri singoli e stringhe brevi, con conseguente segmentazione delle parole in numerosi token. Al contrario, vocabolari di dimensioni maggiori consentono di dedicare token a parole intere; tuttavia, a seconda del preprocessore e del tokenizzatore utilizzati, non è detto che i token più lunghi disponibili vengano sempre impiegati per segmentare una parola.

=== Embeddings

Gli embedding vettoriali [6] sono un modo per convertire parole, frasi e altri tipi di dati in numeri che ne catturano il significato e le relazioni. Essi rappresentano diversi tipi di dati come punti in uno spazio multidimensionale, in cui i punti di dati simili sono raggruppati più vicini tra loro. Queste rappresentazioni numeriche aiutano le macchine a comprendere ed elaborare i dati in modo più efficace.

Gli embedding di parole e di frasi sono due dei sottotipi più comuni di embedding vettoriali, ma ne esistono anche altri. Alcuni embedding vettoriali possono rappresentare documenti interi, così come vettori di immagini progettati per confrontare contenuti visivi, vettori di profilo utente per determinare le preferenze di un utente, vettori di prodotti che aiutano a identificare prodotti simili e molti altri. Gli embedding vettoriali aiutano gli algoritmi di machine learning a individuare schemi nei dati e a svolgere compiti come l’analisi del sentiment, la traduzione automatica, i sistemi di raccomandazione e molto altro.

Esistono diverse tipologie di embedding vettoriali ampiamente utilizzate in differenti contesti applicativi.

Gli embedding di parole rappresentano singole parole come vettori in uno spazio continuo. Metodi quali Word2Vec, GloVe e FastText apprendono tali rappresentazioni a partire da grandi corpora testuali, catturando relazioni semantiche e informazioni contestuali.

Gli embedding di frasi estendono questo concetto a sequenze di parole, rappresentando frasi intere come vettori densi. Modelli come Universal Sentence Encoder (USE) e SkipThought producono embedding in grado di preservare il significato complessivo e il contesto semantico della frase.

Gli embedding di documenti consentono di rappresentare testi di lunghezza variabile, come articoli, documenti accademici o libri, mediante un’unica rappresentazione vettoriale. Tecniche come Doc2Vec e Paragraph Vectors sono progettate per catturare il contenuto semantico e il contesto globale del documento.

Gli embedding di immagini rappresentano contenuti visivi come vettori numerici, estratti mediante reti neurali convoluzionali. Modelli pre-addestrati come ResNet e VGG sono comunemente utilizzati per generare embedding impiegati in compiti di classificazione delle immagini, rilevamento di oggetti e valutazione della similarità visiva.

Gli embedding degli utenti modellano gli utenti di un sistema come vettori, incorporando informazioni relative a preferenze, comportamenti e caratteristiche. Tali rappresentazioni trovano applicazione nei sistemi di raccomandazione, nel marketing personalizzato e nella segmentazione degli utenti.

Analogamente, gli embedding di prodotti rappresentano elementi di cataloghi di e-commerce o sistemi di raccomandazione come vettori, codificando attributi, caratteristiche e informazioni semantiche. Queste rappresentazioni permettono di confrontare, raccomandare e analizzare i prodotti in modo efficace.

Gli embedding vettoriali vengono generati attraverso un processo di apprendimento automatico in cui un modello viene addestrato a trasformare diversi tipi di dati, come testo o immagini, in rappresentazioni numeriche sotto forma di vettori.

Il processo di costruzione degli embedding inizia con la raccolta di un ampio insieme di dati rappresentativo della tipologia di informazioni che si intende modellare. Successivamente, i dati vengono sottoposti a una fase di preprocessing, che ha lo scopo di ridurre il rumore e rendere l’input adatto all’addestramento del modello. A seconda della natura dei dati, questa fase può includere operazioni quali la normalizzazione del testo, la rimozione di elementi non informativi o il ridimensionamento delle immagini.

Una volta preprocessati, i dati vengono forniti in ingresso a un modello di rete neurale selezionato in base agli obiettivi dell’applicazione. Durante la fase di addestramento, il modello apprende schemi e relazioni latenti presenti nei dati, aggiornando iterativamente i propri parametri interni. Ad esempio, nel caso dei dati testuali, il modello può apprendere associazioni semantiche tra parole che compaiono frequentemente in contesti simili, mentre nel caso delle immagini può imparare a riconoscere specifiche caratteristiche visive.

Come risultato di questo processo di apprendimento, il modello produce vettori numerici che codificano il significato o le caratteristiche salienti dei dati di input. Ogni elemento, come una parola, una frase o un’immagine, viene così rappresentato da un vettore in uno spazio continuo di dimensione fissata.

La qualità degli embedding ottenuti può essere valutata misurandone le prestazioni in compiti specifici, come la classificazione o la ricerca di similarità, oppure tramite valutazioni umane che stimano la coerenza semantica delle rappresentazioni. Una volta verificata l’efficacia degli embedding, essi possono essere impiegati per l’analisi e l’elaborazione dei dataset, costituendo una base fondamentale per numerose applicazioni di machine learning e deep learning.

=== Transformer
I transformer [5][7] sono l'architettura per un'ampia gamma di applicazioni di modelli linguistici. sottostante possiamo vedere un'esempio visivo: 
#figure(
  image("Iamagooddog.png"),
  caption: [
   Un'applicazione basata su Transformer che traduce dall'inglese al francese.
  ],
) <fig:myimage>

I transformer completi sono costituiti da un encoder e un decoder:

- per encoder si intende un'enorme rete neurale che converte il testo di input in una rappresentazione intermedia. Facendo esempio con un traduttore il codificatore elabora il testo in input (ad esempio una frase in inglese) in una rappresentazione intermedia.

- per decoder si intende sempre un'enorme rete neurale ma a differenza del decoder converte questa rappresentazione intermedia in testo utile. Sempre facendo riferimento all'esempio del traduttore, il decoder converte questa rappresentazione intermedia in testo di output (la frase equivalente).

#figure(
  image("TransformerBasedTranslator.png"),
  caption: [
    Un Transformer completo contiene sia un encoder sia un decoder.
  ],
) <fig:myimage>

=== Self-Attention (auto-attenzione)

Per migliorare il contesto, i Transformer si basano molto sul concetto di "auto-attenzione". Questo termine fa riferimento alla sequenza di input. Alcuni meccanismi di attenzione esaminano le relazioni tra i token di input e i token in una sequenza di output, ad esempio una traduzione. Tuttavia, l'auto-attenzione valuta solo l'importanza delle relazioni tra i token nella sequenzadi input.

Per semplificare la spiegazione con un esempio, supponiamo che ogni token sia una parola e che il contesto completo sia una sola frase. Consideriamo la seguente frase:

"my dog is always tired because she trains a lot daily."

la frase contiene undici parole, la quale ognuna di queste 11 parole presta attenzione alle altre dieci. Il meccanismo di auto-attenzione Determina la pertinenza di ogni parola vicina rispetto al suo pronome. Possiamo dire che questo tipo di "Self-Attention" sia unidirezionale.

Alcuni meccanismi di auto-attenzione invece sono bidirezionali, il che significa che calcolano i punteggi di pertinenza per i token sia precedenti che successivi alla parola a cui viene prestata attenzione. Consideriamo la seguente frase:

"my dog is always tired because she trains a lot and sleeps poorly."

In questa frase, entrambi le informazioni contribuiscono al significato finale, quindi ogni token deve considerare più contesti contemporaneamente.

=== Come un LLM genera testo

Abbiamo visto come si addestra un LLm per prevedere una o due parole mancanti. infatti gli LLM sono essenzialmente meccanismi di completamento automatico che possono prevedere (e completare) in maniera automatica migliaia di token. Un altro esempio che possiamo fornire è un LLM addestrato su un numero elevato di "problemi" matematici. Questi LLM si limitano a completare automaticamente un prompt di un problema di parole e quindi, possiamo affermare che non sempre può dare risposte consone o corrette per questi tipi di problematiche.

== RAGs

=== Introduzione al RAG

Il termine RAG (Retrieval-Augmented Generation) [1][2][8] indica una tecnica che consente di migliorare le risposte prodotte da un modello linguistico di grandi dimensioni. L’idea centrale è integrare nel processo di generazione informazioni provenienti da una fonte esterna e affidabile, così che il modello possa basarsi su conoscenze aggiornate e verificate, indipendenti dai dati utilizzati durante il suo addestramento iniziale.
Gli LLM vengono normalmente formati su enormi quantità di testo e sfruttano miliardi di parametri per svolgere compiti come la risposta a domande, la traduzione automatica o il completamento di frasi. L’approccio RAG amplia ulteriormente queste capacità, permettendo al modello di operare in contesti specialistici o di accedere al patrimonio informativo interno di un’organizzazione, senza dover procedere a un nuovo addestramento completo.

Questa strategia risulta particolarmente vantaggiosa perché consente di ottenere output più pertinenti, accurati e contestualizzati, mantenendo al tempo stesso costi e complessità operativa relativamente contenuti.
un sistema di Retrival-Agumented Generation (RAG) è composto da più componenti tecnici distinti che collaborano per migliorare la qualità delle risposte generate da un LLM.
Possiamo affermare che un sistema RAG consiste in due componenti primari: il "Retriver" e il "Generator".
Il ruolo del retriver è quello di cercare nella sua conoscenza di base per le informazioni più rilevanti correlate all'input dato dallo user.
invece il ruolo del generator è quello di utilizzare i risultati ottenuti dal retriver per creare una serie di prompt basati su un template di prompt definito. Il suo fine è quello di produrre una risposta coerente e pertinente all'input.

#figure(
  image("retriver-generator-diagram.png"),
  caption: [
    Una rappresentazione visiva di come funziona il retriver e il generator
  ],
)


Gli LLM rappresentano una componente fondamentale dell’attuale panorama dell’Intelligenza Artificiale, in quanto costituiscono la base tecnologica di chatbot avanzati e di numerose applicazioni di elaborazione del linguaggio naturale (NLP). Il loro impiego mira a sviluppare sistemi capaci di fornire risposte pertinenti agli utenti in contesti diversi, integrando informazioni provenienti da fonti affidabili.
Nonostante le loro potenzialità, gli LLM presentano alcune criticità intrinseche. La loro natura probabilistica può generare risposte imprevedibili o non del tutto accurate. Inoltre, i dataset utilizzati per l’addestramento sono statici e fissano un limite temporale alle conoscenze acquisite dal modello, che non può aggiornarsi autonomamente oltre tale soglia.
Tra le principali problematiche che possono emergere nell’utilizzo di un LLM si possono evidenziare:

- presentazione di informazioni false quando non si ha una risposta: in questo caso quando viene chiesto all'LLM una domanda di cui non può sapere la risposta, il modello cerca in qualche modo di "accontentare" l'utente fornendogli comunque una risposta, non curante del fatto che sia veritiera o meno.
- Possibile produzione di contenuti datati o eccessivamente generici in situazioni in cui l’utente richiederebbe invece informazioni precise e aggiornate. Questo limite era particolarmente evidente nelle prime generazioni di modelli come ChatGPT, il cui addestramento si basava su dataset con una soglia temporale ben definita, oltre la quale il modello non disponeva di conoscenze aggiornate.
- Creazione di una risposta da fonti non autorevoli: spesso capita che quando vengono addestrati gli LLM su grandissimi dataset, che a loro volta contengono informazioni "errate" e non vengono sottoposte a revisione.

=== Perché un'architettura RAG è utile

La RAG permette a un LLM di produrre risposte più affidabili, corredate da riferimenti espliciti alle fonti utilizzate. L’output può includere citazioni o indicazioni bibliografiche, offrendo agli utenti la possibilità di consultare direttamente i documenti originali qualora desiderino approfondire o verificare le informazioni. Questo meccanismo contribuisce a rafforzare la trasparenza e la fiducia nei sistemi di IA generativa.

Dal punto di vista dello sviluppo, tale architettura consente di testare e perfezionare le applicazioni in modo più rapido ed efficace. Le fonti informative consultate dal modello possono essere aggiornate, ampliate o ristrette in base alle esigenze operative o ai diversi contesti d’uso. È inoltre possibile definire livelli di accesso differenziati per evitare che il sistema recuperi contenuti sensibili, garantendo così che le risposte generate siano appropriate e conformi alle politiche interne. Allo stesso modo, eventuali errori dovuti al richiamo di documenti non pertinenti possono essere individuati e corretti con maggiore facilità.

Grazie a queste caratteristiche, le organizzazioni possono adottare soluzioni di IA generativa in modo più sicuro e controllato, estendendone l’impiego a un ventaglio più ampio di applicazioni. In sintesi, la RAG rappresenta un metodo efficace per mitigare alcune delle limitazioni tipiche degli LLM, indirizzandoli verso fonti di conoscenza autorevoli e predefinite. Ciò consente alle aziende di esercitare un controllo più preciso sull’output generato e agli utenti di comprendere meglio il processo attraverso cui il modello elabora le risposte.

Per affermare l'utilità di un'architettura RAG possiamo fornire diversi esempi di uso lavorativo sia in ambito IT che anche in contesti dove non sono presenti elementi tecnici a supporto dell' azienda:

Come primo esempio possiamo trovare l'utilità di un'architettura RAG come supporto all'analisi forense, in quanto i dati rilevanti sono distribuiti tra log, report, playbook e documentazione tecnica. Con questa architettura possiamo recuperare in modo automatizzato log di sistema oppure report di incidenti passati. In questo caso il modello può generare spiegazioni contestualizzate di un evento anomalo in caso di report.

Come secondo esempio possiamo utilizzare un sistema RAG come assistente per documentazione aziendale dove la documentazione è enrome e non strutturata. In questo caso è molto utile perché si evitano le allucinazioni e riesce a mantenere le risposte allineate alla documentazione.

Come terzo esempio può essere utile anche in uno studio legale, Perché con questo sistema possiamo recuperare, ad esempio, articoli di legge, sentenze oppure contratti.

Come ultimo esempio invece può venire utilizzato in ambito clinico come assistente a supporto di decisioni cliniche, in questo caso può essere utile in caso di dubbi da parte del medico o del ricercatore per ridurre il margine di errore al minimo.


=== Come funziona la RAG 

Senza la RAG, l'LLM prende in input dell'utente e crea una risposta in base alle informazioni su cui è stato addestrato o su ciò che già conosce. con la RAG, viene introdotto un componente di recupero delle informazioni che utilizza l'input dell'utente per estrarre prima le informazioni da una nuova origine dati. La richiesta dell'utente e le informazioni pertinenti vengono entrambe fornite all'LLM. l'LLM utilizza le nuove conoscenze e i suoi dati di addestramento per creare risposte migliori.

In un sistema RAG, il processo segue una sequenza ben definita che integra il recupero delle informazioni e generazione constestuale. Quando lo user (utente) invia una query, viene convertita in una rappresentazione numerica chiamata embedding, che consiste in una forma vettoriale che cattura il significato semantico di una frase. Questi embedding permettono di confrontare la query fornita dallo user con altri dati già memorizzati in un database vettoriale, cioè una sorta di "archivio" ottimizzato per la ricerca semantica, dove i documenti o testo vengono rappresentati come vettori. Il retriver utilizza l'embedding della query per cercaree e selezionare i documenti più rilevanti in termini di somiglianza dal database, restituendo risultati più affini semanticamente alla richiesta dell'utente. 
Queste informazioni vengono integrate nel prompt originale prima di essere fornite al modello generativo. In questo modo l'LLM può generare una risposta che unisce la sua conoscenza pre-addestrata con dati esterni aggiornati, migliorando l'accuratezza e pertinenza della risposta.

#figure(
  image("jumpstart-fm-rag.jpg"),
  caption: [
    Rappresentazione visiva del processo di un RAG
  ],
)

=== Creazione di dati esterni

Si definiscono dati esterni tutte le informazioni che non fanno parte del dataset utilizzato per l’addestramento iniziale dell’LLM. Questi contenuti possono provenire da diverse fonti, come API (insiemi di regole e protocolli che permettono la comunicazione tra applicazioni software), database, repository documentali o archivi eterogenei. I dati possono presentarsi in molteplici formati, ad esempio file strutturati, documenti testuali o formati specialistici come i file DICOM.
Per renderli utilizzabili da un sistema di IA generativa, viene impiegata una tecnica nota come embedding, che trasforma tali informazioni in vettori numerici e li memorizza in un database vettoriale. In questo modo si costruisce una base di conoscenza interpretabile dal modello.

=== Recupero di informazioni pertinenti

Una volta disponibile la base di conoscenza vettoriale, il sistema esegue una ricerca di similarità. La richiesta dell’utente viene convertita anch’essa in un vettore e confrontata con quelli presenti nel database, così da individuare i contenuti più rilevanti rispetto alla query.

=== Aumento del prompt LLM

Nella fase successiva, l’architettura RAG arricchisce l’input dell’utente integrando i dati recuperati durante la ricerca. Questo passaggio sfrutta tecniche di prompt engineering per trasmettere al modello linguistico un contesto più completo e mirato. Il prompt così ampliato permette all’LLM di generare risposte più precise, coerenti e aderenti alle informazioni disponibili.


