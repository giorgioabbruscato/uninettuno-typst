// 02-sommario.typ
// Sommario/Abstract della tesi

#pagebreak()

#heading(outlined: false, numbering: none)[Sommario]

#v(0.5cm)

La crescente digitalizzazione in ambito sanitario ha portato alla produzione di una grande quantità di dati eterogenei, tra cui referti testuali, immagini diagnostiche e linee guida medico-scientifiche. In particolare, nel contesto della diagnostica per immagini gli esami clinici vengono spesso archiviati in formato DICOM, contenente sequenze di immagini ad alta complessità informativa.

Parallelamente, le decisioni cliniche devono essere supportate dal rispetto di linee guida aggiornate e da un confronto con casi clinici simili già osservati. Tuttavia, l'accesso a tali informazioni risulta spesso frammentato, privato, manuale e dipendente dall'esperienza del singolo operatore. Quindi ci troviamo in una situazione dove abbiamo tanti dati, ma sono difficili da integrare.

Le moderne tecniche di Intelligenza Artificiale, e in particolare i Large Language Models (LLM), hanno dimostrato notevoli capacità di compressione e generazione del linguaggio naturale. Tuttavia, l'utilizzo diretto di tali modelli in ambito scientifico presenta importanti criticità, tra cui la possibilità di generare informazioni non verificate o non allineate alle evidenze scientifiche. Per ridurre tali limiti si è affermato il paradigma delle Retrieval-Augmented Generation (RAG) [1][2], che combina modelli di AI generativi con sistemi di recupero di conoscenza strutturata. Questo approccio consente di vincolare le risposte del modello a fonti documentali affidabili. La motivazione principale di questo progetto è quindi quella di esplorare e applicare un'architettura RAG multimodale in ambito medico, integrando all'interno dati testuali e immagini diagnostiche, al fine di supportare il processo decisionale clinico.

== Obiettivi del Progetto

Il progetto principale del presente elaborato è la progettazione e realizzazione di un applicativo basato su un'architettura RAG multimodale per il supporto della diagnosi medica. Il progetto si pone l'obiettivo di:

- Progettare una pipeline di acquisizione e preprocessamento di esami clinici in ambito cardiologico in formato DICOM
- Estrarre frame rappresentativi da sequenze di immagini diagnostiche già etichettate
- Indicizzare i casi clinici e le linee guida medico-scientifiche tramite database vettoriali
- Implementare un sistema di retrieval basato su similarità semantica
- Integrare un modello linguistico multimodale per la generazione di risposte motivate e contestualizzate
- Fornire in output suggerimenti diagnostici, diagnosi differenziali ed evidenze a supporto

== Struttura del Progetto

L'applicativo sviluppato nel presente lavoro di tesi implementa un'architettura Retrieval-Augmented Generation (RAG) applicata al dominio medicale, con l'obiettivo di migliorare l'affidabilità e la pertinenza delle risposte generate da un Large Language Model (LLM) in un contesto informativo sensibile come la cardiologia, oggetto di studio principale per questo applicativo.

Il sistema integra un modello linguistico generativo basato su architettura transformer con un modulo di information retrieval, incaricato di selezionare documenti rilevanti da una base di conoscenza medica precedentemente indicizzata. Tali documenti vengono successivamente forniti al modello come contesto, consentendo alla fase di generazione di produrre risposte ancorate a fonti informative esplicite e verificabili.

L'approccio RAG consente di mitigare alcune criticità tipiche dei modelli puramente generativi, quali la produzione di informazioni non corrette o non giustificate (allucinazioni), risultando particolarmente adeguato all'ambito sanitario, in cui accuratezza e tracciabilità delle informazioni sono requisiti essenziali. L'applicativo è concepito come strumento di supporto informativo e non come sistema diagnostico, rivolto a scenari di consultazione, studio o supporto alla comprensione di contenuti clinici.
 In particolare, nel contesto della diagnostica per immagini gli esami clinici vengono spesso archiviati in formato DICOM, contenente sequenze di immagini ad alta complessità informativa.
Parallelamente, le decisioni cliniche devono essere supportate dal rispetto di linee guida aggiornate e da un confronto con casi clinici simili già osservati. Tuttavia, l'acccesso a tali informazioni risulta spesso frammentato, privato, manuale e dipendente dall'esperienza del singolo operatore. Quindi ci troviamo in una situazione dove abbiamo tanti dati, ma sono difficili da integrare.

Le moderne tecniche di Intelligenza Artificiale, e in particolare i Large Language Models (LLM), hanno dimostrato notevoli capacità di compressione e generazione del linguaggio naturale. Tuttavia, l'utilizzo diretto di tali modelli in ambito scientifico presenta importanti criticità, tra cui la possibilità di generare informazioni non verificate o non allineate alle evidenze scientifiche. Per ridurre tali limiti si è affermato il paradigma delle Retrival-Agumented Generation (RAG), che combina modelli di AI generativi con sistemi di recupero di conoscenza strutturata. questo approccio consente di vincolare le risposte del modello a fonti documentali affidabili. La motivazione principale di questo progetto è quindi quella di esplorare e applicare un'architettura RAG multimodale in ambito medico, integrando all'interno dati testuali e immagini diagnostiche, al fine di supportare il processo decisionale clinico.

== obbiettivi del progetto

il progetto principale del presente elaborato è la progettazione e realizzazione di un applicativo basato su un'architettura RAG multimodale per il supporto della diagnosi medica. Il progetto si pone l'obbiettivo di progettare una pipeline di acquisizione e preprocessamento di esami clinici in ambito cardiologico in formato DICOM, di estrarre frame rappresentativi da sequenze di immagini diagnostiche già etichettate, indirizzare i casi clinici e le linee guida medico-scientifiche tramite database vettoriali, implementare un sistema di retrival basato su similarità semantica, integrare un modello linguistico multimodale per la generazione di risposte motivate e contestualizzate e infine fornire in output suggerimenti diagnostici, diagnosi differenziali ed evidenze a supporto.

== Struttura del progetto
L’applicativo sviluppato nel presente lavoro di tesi implementa un’architettura Retrieval-Augmented Generation (RAG) applicata al dominio medicale, con l’obiettivo di migliorare l’affidabilità e la pertinenza delle risposte generate da un Large Language Model (LLM) in un contesto informativo sensibile come la cardiologia, oggetto di studio principale per questo applicativo.

Il sistema integra un modello linguistico generativo basato su architettura transformer con un modulo di information retrieval, incaricato di selezionare documenti rilevanti da una base di conoscenza medica precedentemente indicizzata. Tali documenti vengono successivamente forniti al modello come contesto, consentendo alla fase di generazione di produrre risposte ancorate a fonti informative esplicite e verificabili.

L’approccio RAG consente di mitigare alcune criticità tipiche dei modelli puramente generativi, quali la produzione di informazioni non corrette o non giustificate (allucinazioni), risultando particolarmente adeguato all’ambito sanitario, in cui accuratezza e tracciabilità delle informazioni sono requisiti essenziali. L’applicativo è concepito come strumento di supporto informativo e non come sistema diagnostico, rivolto a scenari di consultazione, studio o supporto alla comprensione di contenuti clinici.
