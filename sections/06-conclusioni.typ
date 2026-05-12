// 06-conclusioni.typ
// Conclusioni del lavoro di tesi

#pagebreak()

= Conclusioni e Sviluppi Futuri

== Considerazioni Finali

Il lavoro svolto ha avuto come obiettivo la realizzazione e la valutazione di un sistema RAG applicato all’analisi ecocardiografica. I risultati ottenuti mostrano che l’approccio proposto è funzionante e potenzialmente utile come strumento di supporto clinico, anche se presenta ancora diverse limitazioni che ne impediscono un utilizzo diretto in contesti reali.

Nel complesso, il sistema si comporta in modo più affidabile quando le informazioni fornite in input sono chiare e sufficientemente dettagliate. Al contrario, in presenza di dati incompleti o poco strutturati, le prestazioni risultano più variabili.

== Prestazioni Diagnostiche

Dall’analisi dei casi studio emerge che il RAG è in grado di formulare indicazioni diagnostiche coerenti soprattutto quando può fare affidamento su un contesto clinico ben definito.

Nel caso “Normal”, ad esempio, il sistema ha mostrato un livello di confidenza medio-alto quando erano disponibili sia il referto ecocardiografico sia un report diagnostico strutturato. Quando queste informazioni non erano presenti in modo esplicito, il modello ha mantenuto un approccio prudente, limitandosi a indicare la mancanza di evidenze sufficienti.

Nel caso di disfunzione ventricolare con trombosi apicale, invece, sono emersi in modo più evidente i limiti del sistema. La ridotta presenza di casi simili nel dataset di training ha influito negativamente sulle prestazioni, portando il modello a fare maggiore affidamento sul contenuto del report clinico rispetto alle informazioni recuperate tramite il retrieval.

== Gestione dell’Incertezza

Un aspetto rilevante riguarda la gestione dell’incertezza. Il sistema tende a non forzare una diagnosi quando le informazioni disponibili sono poche o ambigue. In questi casi, l’output evidenzia chiaramente i limiti dei dati a disposizione. Questo comportamento è coerente con l’idea di utilizzare il sistema come supporto al medico e non come strumento decisionale autonomo.

== Ruolo del Contesto Clinico

Le analisi svolte confermano che la qualità del contesto clinico fornito in input ha un impatto diretto sull’output del sistema. Report più completi e strutturati portano a risultati più chiari e coerenti. Al contrario, informazioni parziali o imprecise riducono l’affidabilità delle indicazioni fornite. In particolare, quando nel report è presente una diagnosi esplicita, il modello tende a seguirla in modo marcato, soprattutto nei casi meno rappresentati nel dataset.

== Valutazione degli Obiettivi

Rispetto agli obiettivi definiti all’inizio del lavoro, è possibile affermare che il sistema sviluppato ha raggiunto in larga parte i risultati prefissati. In particolare, l’obiettivo di fornire una second opinion clinica strutturata può essere considerato soddisfatto: il sistema è infatti in grado di generare output organizzati che includono la diagnosi suggerita, le possibili diagnosi differenziali, le evidenze a supporto, le informazioni mancanti e i riferimenti alle fonti utilizzate.

Per quanto riguarda la limitazione dei bias tipici dei modelli linguistici, il risultato ottenuto è più parziale. L’integrazione del contesto clinico contribuisce effettivamente a ridurre interpretazioni arbitrarie o non supportate, tuttavia la mancanza di informazioni complete o la scarsa rappresentazione di alcune patologie nel dataset porta il sistema ad adottare un approccio particolarmente conservativo.

L’obiettivo legato alla trasparenza del processo decisionale risulta invece pienamente raggiunto. Il sistema rende sempre esplicite le fonti recuperate e il percorso logico seguito nella formulazione dell’output, permettendo all’utente di comprendere su quali basi vengono proposte le indicazioni diagnostiche.

Infine, il sistema dimostra una buona capacità di adattamento a diversi livelli di informazione disponibili. I risultati mostrano che il RAG può essere utilizzato sia in presenza del solo referto ecocardiografico, sia quando sono disponibili report clinici più dettagliati, mantenendo un comportamento coerente con la quantità e la qualità dei dati forniti.

== Limiti del Lavoro

Il lavoro presenta alcune limitazioni principali:

- la scarsa rappresentazione di patologie rare nel dataset di training;
- la forte dipendenza dalla qualità dei report clinici forniti in input;
- un'analisi delle immagini ecocardiografiche prevalentemente qualitativa, con un utilizzo limitato di misure quantitative.

== Sviluppi Futuri

Sulla base dei risultati ottenuti, è possibile individuare diversi possibili sviluppi futuri per migliorare il sistema proposto. Un primo intervento rilevante riguarda l’ampliamento del dataset, includendo un numero maggiore di casi rari e di malformazioni congenite, così da aumentare la copertura diagnostica e ridurre le incertezze nei casi meno frequenti.

Un ulteriore sviluppo potrebbe essere rappresentato dall’integrazione di algoritmi di computer vision dedicati all’estrazione automatica di parametri ecocardiografici quantitativi, come diametri, volumi e misure di strain. La disponibilità di informazioni numeriche permetterebbe infatti di affiancare all’analisi qualitativa una valutazione più oggettiva.

Risulta inoltre di particolare interesse l’effettuazione di un fine-tuning del modello su dataset cardiologici specialistici, con l’obiettivo di migliorare la precisione diagnostica e ridurre l’influenza di informazioni generiche presenti nei report clinici. In questa direzione, sarebbe auspicabile anche la conduzione di studi di validazione clinica prospettica su un numero più ampio di casi reali, confrontando in modo sistematico le valutazioni del sistema con quelle di specialisti.

Dal punto di vista dell’affidabilità dell’output, l’introduzione di meccanismi più avanzati per la gestione e la calibrazione della confidenza diagnostica potrebbe contribuire a fornire indicazioni più accurate, tenendo conto anche della frequenza delle diverse patologie all’interno del dataset. Allo stesso tempo, l’integrazione dinamica di linee guida cliniche aggiornate consentirebbe di mantenere il sistema allineato con l’evoluzione della letteratura scientifica.

Infine, un’analisi più sistematica dei falsi positivi e dei falsi negativi permetterebbe di individuare i principali punti critici del sistema, fornendo indicazioni utili per orientare futuri interventi di miglioramento.