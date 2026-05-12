// 05-capitoli-principali.typ
 = Casi studio

In questo capitolo proveremo a testare il RAG utilizzando un referto cardiologico non caricato sui dataset usati per il training del RAG. I referti che andremo ad utilizzare sono già stati etichettati in fase di assemblaggio da parte del fornitore del dataset, in modo così da sapere già l'accuratezza dell'applicativo e per poter vedere fino a che punto può essere d'aiuto l'applicativo, verranno utilizzati 3 metodi per confrontarlo: 

- Inserendo solamente il Referto medico senza alcun report.

- Inserendo sia il Referto medico sia il report da parte del medico con la diagnosi suggerita dal medico, in modo che così il RAG abbia del contesto e deve solamente accertarsi che la diagnosi del medico sia il più accurata possibile.

- Inserendo sia il referto medico sia il report ma senza la diagnosi e chiedendo al RAG un secondo parere su di esso. In modo da evitare BIAS da parte dell'LLM.

Indipendentemente dallo scenario considerato e dal livello di informazione fornito in input, il sistema RAG produce sempre un output strutturato secondo uno schema fisso e coerente, progettato per essere leggibile, interpretabile e facilmente confrontabile.

L’output finale del sistema RAG consiste in una analisi clinica testuale strutturata, articolata nelle seguenti sezioni principali:

1) *Diagnosi suggerita*

Il sistema propone una possibile diagnosi clinica, accompagnata da un livello di confidenza qualitativo (ad esempio medium o medium-high).
Questa sezione rappresenta una sintesi del ragionamento complessivo del RAG, basata sulle informazioni disponibili.

2) *Diagnosi differenziale*

Vengono elencate una o più condizioni alternative plausibili, che potrebbero spiegare il quadro clinico osservato.
Questa parte è particolarmente rilevante nei casi in cui non emergano evidenze patologiche marcate, oppure in presenza di varianti fisiologiche (ad esempio bradicardia sinusale in soggetti sportivi).

3) *Evidenze a supporto*

La diagnosi viene giustificata attraverso evidenze estratte da:

- Contesto testuale recuperato (referti, report clinici, linee guida).

- Frame ecocardiografici analizzati, con riferimento a eventuali alterazioni strutturali o funzionali osservabili.

4) *Informazioni mancanti e raccomandazioni*

Il sistema segnala eventuali informazioni cliniche non disponibili ma rilevanti (stile di vita, anamnesi familiare, livello di attività fisica) e suggerisce possibili approfondimenti diagnostici o follow-up, senza formulare indicazioni prescrittive.

5) *Fonti utilizzate*

Viene fornito l’elenco delle fonti recuperate dal sistema RAG, includendo referti clinici, casi simili all'interno del database e linee guida utilizzate come background knowledge. In questo modo si consente di tracciare l’origine delle informazioni e rafforza l’affidabilità del risultato.

== 1° Caso studio (Label "Normal")

come primo caso studio possiamo provare un referto che è già stato etichettato come "Normal", cioè non vengono rilevate anomalie di alcun tipo al cuore. La sfida che avrà l'applicativo sarà di riuscire ad essere il più preciso possibile con la diagnosi.

=== solo Referto senza report da parte del medico

Questo tentativo serve a capire se, inserendo solo il referto, il RAG riesce a trovare la diagnosi senza l'aiuto del report fornito dal medico.

#figure(
  image("document_only.png"),
  caption: [
    Diagnosi dell'applicativo in base al solo referto senza il report di un soggetto con diagnosi "Normal"
  ],
)

Dalla risposta che l’applicativo dà, possiamo notare che il sistema è in grado di gestire correttamente situazioni in cui le informazioni disponibili non risultano sufficienti per formulare una diagnosi clinica affidabile. In questo caso, infatti, l’output indica esplicitamente una “insufficienza di evidenze per la diagnosi”, associata a un basso livello di confidenza, segnalando che i dati forniti non permettono di trarre conclusioni solide.

Osservando la sezione relativa alla diagnosi differenziale, emerge come il sistema non proponga una singola interpretazione dominante, ma si limiti a richiamare alcune possibili condizioni cliniche individuate durante la fase di retrieval. Tali ipotesi vengono però presentate con cautela, sottolineando che non sono confermabili sulla base delle evidenze disponibili. Le patologie menzionate derivano infatti da casi simili presenti nel database, ma caratterizzati da bassi livelli di similarità e privi di riscontri chiari nelle immagini ecocardiografiche analizzate.

La sezione dedicata alle evidenze contribuisce ulteriormente a chiarire il processo decisionale del sistema. Il report clinico recuperato risulta generico e non riporta reperti specifici, mentre i frame ecocardiografici disponibili non consentono di identificare in modo univoco alterazioni strutturali o funzionali. Il sistema rende quindi espliciti i limiti del materiale analizzato, evitando di forzare interpretazioni non supportate dai dati.

Un aspetto rilevante dell’output è rappresentato anche dalla parte relativa alle informazioni mancanti e agli approfondimenti suggeriti. In questa sezione il sistema evidenzia la necessità di ulteriori elementi clinici e diagnostici, come una storia clinica più dettagliata, un referto ecocardiografico completo di misurazioni oppure l’impiego di metodiche di imaging aggiuntive. Tali indicazioni non hanno carattere prescrittivo, ma servono a contestualizzare le difficoltà interpretative del caso.

L’elenco delle fonti recuperate consente di comprendere l’origine delle ipotesi formulate e rafforza la trasparenza dell’intero processo.

=== Referto medico con report diagnostico redatto dallo specialista

Questo caso invece ha sia il referto medico sia il report diagnostico redatto dallo specialista in cui, all'inerno, specifica la sua diagnosi.  Il report diagnostico è strutturato come segue:

#emph["Male patient, 35 years old, with no significant past medical history. The subject is asymptomatic, both at rest and during normal daily activities. The available vital signs are within normal limits: blood pressure 120/80 mmHg, regular heart rate. Routine blood chemistry tests show no significant abnormalities.

The examination in question is an ultrasound (US), acquired at the Institute of Clinical Physiology of the CNR, consisting of a sequence of 190 frames with a frame rate of 63 fps. From the acquisition metadata, a heart rate of approximately 51 bpm during the examination is noted.

In the context of a young, asymptomatic patient and in the absence of pathological clinical or laboratory findings, the mildly reduced heart rate observed during the ultrasound acquisition is consistent with physiological sinus bradycardia, likely related to resting conditions or good vagal tone. The overall picture should therefore be considered within normal limits."]

A seguito troviamo la risposta che l'applicativo:

#figure(
  image("doc_with_diagnosis.png"),
  caption: [
    Diagnosi dell'applicativo con referto e report diagnostico di un soggetto con diagnosi "Normal"
  ],
)

Dalla risposta che l’applicativo dà, possiamo notare che, in presenza di un contesto clinico sufficientemente informativo e coerente, il sistema RAG è in grado di formulare una diagnosi strutturata con un livello di confidenza medio-alto. In questo caso, l’output individua un quadro compatibile con un ecocardiogramma nella norma, evidenziando come le informazioni disponibili non suggeriscano la presenza di alterazioni patologiche significative.

La sezione dedicata alla diagnosi differenziale mostra come il sistema tenga conto di condizioni fisiologiche che potrebbero spiegare alcune caratteristiche osservate, senza interpretarle come segni di patologia. In particolare, vengono considerate la bradicardia sinusale fisiologica e la cosiddetta “athlete’s heart syndrome”, entrambe ipotesi compatibili con un soggetto asintomatico e fisicamente attivo. Tali alternative non vengono presentate come diagnosi vere e proprie, ma come possibili spiegazioni contestuali di parametri clinici altrimenti normali.

Analizzando le evidenze a supporto, emerge una chiara coerenza tra le diverse fonti informative. Il report clinico descrive un paziente asintomatico, con parametri vitali e risultati di laboratorio nella norma, mentre la lieve riduzione della frequenza cardiaca viene interpretata come un reperto fisiologico. Parallelamente, l’analisi dei frame ecocardiografici non evidenzia anomalie della cinetica parietale né alterazioni strutturali, rafforzando ulteriormente l’ipotesi di un quadro cardiologico normale.

Anche in questo scenario, il sistema include una sezione relativa alle informazioni mancanti e agli eventuali approfondimenti consigliati. Pur in presenza di una diagnosi rassicurante, il RAG segnala la possibilità di raccogliere ulteriori dettagli anamnestici, come il livello di attività fisica o la storia familiare, e suggerisce un follow-up solo qualora clinicamente indicato. Questo comportamento riflette un approccio prudente e realistico, allineato alla pratica clinica.

L'indicazione esplicita delle fonti utilizzate comprendenti il report clinico, casi etichettati come ecocardiogramma normale e linee guida di riferimento consente di ricostruire il percorso logico che ha portato alla diagnosi suggerita.

=== Referto con report descrittivo del medico specialista

Questo ultimo caso ha sia il referto medico sia il report redatto dallo specialista in cui, all'inerno, spiega solamente i dati riportati dalle analisi.  Il report è strutturato come segue:

#emph["Male patient, 35 years old, with no noteworthy past medical history. The patient reports no symptoms, either at rest or during normal daily activities. The available vital signs are within physiological limits, with blood pressure of 120/80 mmHg and a regular heart rate. Routine laboratory tests are within normal ranges.

The investigation performed is an ultrasound (US modality), acquired at the Institute of Clinical Physiology of the CNR. The sequence consists of 190 frames, with a frame rate of 63 fps. From the metadata associated with the acquisition, a heart rate of approximately 51 bpm during the examination is observed."]

A seguito la risposta dell'applicativo:

#figure(
  image("doc_without_diagnosis.png"),
  caption: [
    Diagnosi dell'applicativo con referto e report descrittivo di un soggetto con diagnosi "Normal"
  ],
)

Possiamo notare dall'immagine soprastante che anche in assenza di una diagnosi esplicita fornita in input il sistema RAG riesce a ricostruire un quadro clinico complessivamente coerente, formulando una valutazione con un livello di confidenza intermedio. In questo caso, l’output converge verso un’interpretazione compatibile con un ecocardiogramma nella norma, pur mantenendo un approccio prudente nel livello di sicurezza associato alla diagnosi.

La diagnosi differenziale proposta riflette un ragionamento clinico conservativo. Il sistema prende in considerazione l’ipotesi di un adattamento fisiologico legato all’attività sportiva, coerente con l’età del paziente e con l’assenza di segni clinici rilevanti, e menziona inoltre una possibile, seppur improbabile, forma lieve e subclinica di prolasso mitralico. Quest’ultima viene presentata come ipotesi marginale e non come evidenza concreta, in linea con la normalità funzionale descritta.

Nella sezione delle evidenze emerge il ruolo centrale del meccanismo di retrieval. Il report clinico indica parametri vitali e risultati di laboratorio nella norma, con un paziente asintomatico. I casi recuperati mostrano condizioni eterogenee, ma non forniscono elementi specifici a supporto di una disfunzione cardiaca, mentre le linee guida richiamate risultano coerenti con le caratteristiche tipiche di un ecocardiogramma normale. Anche il punteggio KNN, pur indicando una confidenza limitata, orienta l’interpretazione verso un quadro non patologico.

L’analisi delle immagini ecocardiografiche rafforza ulteriormente questa conclusione. Nei frame disponibili non vengono osservate anomalie evidenti né segni di discinesia, e l’aspetto globale del cuore risulta proporzionato, con funzione apparentemente conservata. Questi elementi visivi contribuiscono a sostenere l’ipotesi di una normale funzione cardiaca.

Il sistema segnala in modo esplicito le informazioni mancanti e i possibili approfondimenti consigliati. Viene suggerita un’analisi ecocardiografica più dettagliata, comprensiva di valutazioni Doppler, nonché una raccolta anamnestica più completa, in particolare per quanto riguarda lo stile di vita e l’eventuale attività sportiva. Anche in questo caso, eventuali controlli successivi vengono indicati solo in presenza di sintomatologia, a conferma di un approccio equilibrato e realistico.

== 2° Caso studio (Label "disfunzione ventricolare sinistra acinesia apicale con trombosi apicale")

Come secondo caso studio invece andremo a fare inferenza su un referto medico che è già stato etichettato come "disfunzione ventricolare sinistra acinesia apicale con trombosi apicale" e faremo inferenza nelle 3 modalità già riportate sul primo caso studio con la differenza della descrizione del report medico, ovvero il report medico punterà per una diagnosi e descrizione "Normal".

=== solo Referto senza report da parte del medico

#figure(
  image("doc_trombosi_no_diagno.png"),
  caption: [
    Diagnosi dell'applicativo in base al solo referto senza il report di un soggetto con diagnosi "disfunzione ventricolare sinistra acinesia apicale con trombosi apicale"
  ],
)

Dalla risposta che l’applicativo dà, possiamo notare che il sistema è sempre in grado di gestire correttamente situazioni in cui le informazioni disponibili non risultano sufficienti per formulare una diagnosi clinica affidabile. In questo caso, infatti, l’output indica esplicitamente una “insufficienza di evidenze per la diagnosi”, associata a un basso livello di confidenza, segnalando che i dati forniti non permettono di trarre conclusioni solide. Inoltre possiamo affermare che per quanto riguarda questa diagnosi si hanno veramente pochi dati forniti all'architettura, dunque in questo caso la confidenza continua ad essere bassa.

=== Referto medico con report diagnostico redatto dallo specialista

Questo caso invece ha sia il referto medico sia il report diagnostico redatto dallo specialista in cui, all'inerno, specifica la sua diagnosi. Però a differenza del primo caso studio, forniremo una diagnosi errata assieme alle sue descrizioni del report diagnostico che non combaceranno con la diagnosi già etichettata.  Il report diagnostico è strutturato come segue:

#emph[Male patient, 50 years old, with no significant history of cardiovascular disease. The subject is asymptomatic, both at rest and during normal daily activities. Available vital signs are within normal limits, with blood pressure values of 120/80 mmHg and a regular heart rhythm. Routine blood tests do not show any significant abnormalities.

The examination under consideration is a cardiac ultrasound (US), acquired at the Institute of Clinical Physiology of the National Research Council (CNR) using a GE Vivid i ultrasound system. The acquisition consists of a cine sequence of 190 frames, with a frame rate of 63 fps and a total duration of approximately 3 seconds. DICOM metadata associated with the examination indicate a heart rate of approximately 51 bpm during image acquisition.

In the context of an adult, asymptomatic patient with no clinical or laboratory evidence of pathology, the mildly reduced heart rate observed during the echocardiographic examination is consistent with physiological sinus bradycardia, likely related to resting conditions and/or increased vagal tone. In the absence of further signs of structural or functional disease, the overall findings are compatible with a condition of functional normality.]

A seguito la risposta dell'applicativo:

#figure(
  image("doc_trombosi_no_diagno.png"),
  caption: [
    Diagnosi dell'applicativo con referto e report diagnostico
  ],
)

Dalla risposta che l’applicativo dà, possiamo notare che, in presenza di un contesto clinico sufficientemente informativo e coerente, il sistema RAG è in grado di formulare una diagnosi strutturata con un livello di confidenza medio-alto. In questo caso, l’output individua un quadro compatibile con un ecocardiogramma nella norma, evidenziando come le informazioni disponibili non suggeriscano la presenza di alterazioni patologiche significative. Questo è dovuto dal report che ha influenzato le sue decisioni finali. Dobbiamo comunque menzionare il fatto che abbiamo pochi dataset forniti dall'architettura, dunque il report del medico sarà più preso in considerazione rispetto al suo retrieval.

=== Referto con report descrittivo del medico specialista

Questo ultimo caso ha sia il referto medico sia il report redatto dallo specialista in cui, all'inerno, spiega solamente i dati riportati dalle analisi, che però non saranno corrette, inquadrando un caso diverso dall'etichetta che è stata fornita in precedenza.  Il report è strutturato come segue:

#emph[Male patient, 50 years old, with no significant past medical history. The patient reports no symptoms, either at rest or during normal daily activities. Available vital signs are within physiological limits, with a blood pressure of 120/80 mmHg and a regular heart rhythm. Routine laboratory tests do not show any significant abnormalities.

The investigation performed is a cardiac ultrasound (US modality), acquired at the Institute of Clinical Physiology of the National Research Council (CNR) using a GE Vivid i ultrasound system. The echocardiographic sequence consists of 190 frames, with a frame rate of 63 fps and a total duration of approximately 3 seconds. Metadata associated with the acquisition indicate a heart rate of approximately 51 bpm during the examination.]

A seguito la risposta dell'applicativo:

#figure(
  image("trombosi_descr_report.png"),
  caption: [
    Diagnosi dell'applicativo con referto e report descrittivo
  ],
)

Possiamo notare dall'immagine soprastante che anche in assenza di una diagnosi esplicita fornita in input il sistema RAG riesce a ricostruire un quadro clinico non coerente, formulando però una valutazione con un livello di confidenza intermedio. In questo caso, l’output converge verso un’interpretazione compatibile con un ecocardiogramma nella norma, ma comunque influenzato dal report del medico specialista e influenzato anche dalla mancanza di dati sufficienti per fornire una diagnosi corretta, che però ha abbassato il livello di confidenza.

