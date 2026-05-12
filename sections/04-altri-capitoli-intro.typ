// 04-altri-capitoli-intro.typ
= Capitolo: Implementazione del progetto

Nel primo capitolo abbiamo visto in maniera dettagliata il funzionamento e l'architettura di un LLM e di un RAG: cosa sono, come vengono costruiti, la loro architettura, i loro lati positivi e anche quelli negativi, quindi per dimostrare l'affidabilità di un' architettura RAG ho deciso di creare un applicativo io stesso.

== Composizione del Sistema RAG

Il sistema RAG (Retrieval-Augmented Generation) sviluppato per supportare i medici nell'analisi di referti ecocardiografici si articola nelle seguenti fasi principali:

1) *Fase di Preparazione dei Dati* 
(Data Preparation) : Il sistema parte dall'acquisizione e processamento di file DICOM contenenti video ecocardiografici. Questa fase include:

- Lettura e parsing dei file DICOM per estrarre metadata clinici rilevanti
- Anonimizzazione completa delle informazioni sensibili del paziente (nome, data di nascita, identificativi)
- Comunicazione tramite API [3] per l'integrazione con sistemi esterni
- Estrazione di frame rappresentativi da ciascun video (ho scelto un campionamento uniforme di 10 frame per studio)
- Calcolo di feature video quali intensità media, energia di movimento e variabilità temporale.

2) *Fase di Generazione del Dataset* : I dati processati vengono organizzati in un formato strutturato:

- Creazione di "case card", sono documenti testuali che descrivono ogni studio con metadata normalizzati (visita ecocardiologica, fase cardiaca, frame rate).
- generazione di documenti, dove ogni frame estratto viene associato a un documento che ne descrive il suo contesto clinico.
- Serializzazione in formato JSON: 286 documenti totali (26 case card + 260 documenti frame) salvati in un formato machine-readble.
- Definizione delle linee guida di progettazione (guidelines):sono state definite 13 linee guida operative per la costruzione, l’organizzazione e l’utilizzo dei documenti nel sistema RAG.
Tali linee guida sono state sviluppate attraverso un processo iterativo di progettazione sperimentale, supportato dall’impiego di modelli di intelligenza artificiale come strumenti di supporto alla riflessione progettuale e alla generazione di ipotesi operative.
L’utilizzo dell’IA si è reso necessario in quanto non esistono attualmente linee guida standardizzate per la strutturazione di documenti multimodali in sistemi RAG applicati al dominio clinico, in particolare in ambito ecocardiografico.

3) *Fase di indicizzazione Vettoriale*: 
Il funzionamento del sistema RAG si basa sulla costruzione di una knowledge base organizzata in forma vettoriale. Il primo passaggio consiste nell’applicare un embedding semantico ai testi, utilizzando il modello SentenceTransformer all‑MiniLM‑L6‑v2. Questo modello converte ogni documento in un vettore numerico a 384 dimensioni, permettendo al sistema di rappresentare il contenuto in uno spazio matematico in cui è possibile misurare similarità e relazioni semantiche.

Una volta generati gli embedding, la knowledge base viene strutturata in due collezioni distinte. La prima, denominata cases, contiene 176 vettori che corrispondono agli studi ecocardiografici analizzati. La seconda, chiamata guidelines, raccoglie 9 vettori ottenuti da linee guida cliniche suddivise in segmenti (chunk) relativi alle principali patologie cardiache. Questa separazione consente di mantenere ordinati i contenuti e di facilitare il recupero delle informazioni più pertinenti in base al tipo di richiesta.

L’intera base vettoriale viene poi memorizzata in Qdrant, un database vettoriale open‑source scelto per le sue elevate prestazioni. Nel progetto è stato configurato in modalità in‑memory, così da garantire tempi di risposta molto rapidi durante le operazioni di ricerca e confronto tra vettori.

4) *Fase di Retrieval Semantico*:
Quando il medico inserisce un referto o una domanda clinica, il sistema avvia una serie di operazioni per individuare le informazioni più pertinenti. Il primo passaggio consiste nel trasformare il testo fornito in un vettore numerico tramite lo stesso modello di embedding utilizzato per costruire la knowledge base. In questo modo la query viene rappresentata nello stesso spazio semantico dei documenti archiviati.

Successivamente, il sistema esegue una ricerca basata sulla similarità coseno, selezionando i documenti più affini alla richiesta. Per gli studi clinici vengono recuperati i cinque risultati più rilevanti, mentre per le linee guida ne vengono considerati tre. A questo punto viene applicato un filtro di qualità: solo i documenti che superano una soglia di similarità pari a 0.3 vengono mantenuti, così da escludere contenuti poco pertinenti.

le informazioni provenienti dalle diverse fonti vengono integrate. Il sistema combina infatti le evidenze ricavate dai casi clinici simili con quelle tratte dalle linee guida pertinenti, producendo una base informativa coerente e contestualizzata da utilizzare nella generazione della risposta finale.

5) *Fase di Analisi Multimodale*:
Il sistema mette a disposizione una pipeline avanzata che integra informazioni testuali e visive. Il processo inizia con il caricamento di un nuovo studio in formato DICOM, che rappresenta il punto di partenza per l’analisi. Una procedura automatizzata seleziona quindi dodici frame ritenuti maggiormente rappresentativi, così da ottenere una sintesi visiva efficace dell’esame ecocardiografico.

A questo punto entra in gioco un meccanismo di retrieval visuo‑testuale: il sistema confronta sia il contenuto del referto sia le immagini estratte con i casi presenti nella knowledge base, individuando quelli che mostrano le maggiori affinità. Questa fase consente di combinare evidenze provenienti da due modalità informative differenti.

Per l’analisi congiunta di testo e immagini viene utilizzato un modello vision‑language, nello specifico GPT‑4o in modalità Vision, che è in grado di interpretare simultaneamente entrambe le tipologie di dati. Sulla base delle informazioni integrate, il sistema elabora infine una proposta diagnostica che comprende la diagnosi più probabile, eventuali diagnosi differenziali e una serie di raccomandazioni cliniche utili al medico.


== Librerie utilizzate

Lo sviluppo dell’applicativo ha richiesto l’integrazione di diverse librerie software appartenenti a differenti ambiti funzionali. In particolare, sono state adottate librerie per l’elaborazione e la manipolazione di immagini e file, strumenti per la creazione di rappresentazioni vettoriali (embedding) e l’interazione con Large Language Models, componenti per la gestione del backend e della logica applicativa, oltre a librerie dedicate alle attività di testing.

In questo sottocapitolo vengono presentate le principali librerie utilizzate, evidenziandone le motivazioni della scelta e il ruolo all’interno dell’architettura del sistema.

=== Elaborazione file e immagini

==== PyDICOM

PyDICOM è una libreria Python open‑source progettata per leggere, modificare o scrivere file DICOM. È realizzata interamente in Python e può funzionare ovunque senza dipendenze esterne obbligatorie. Per una gestione efficiente delle immagini è consigliato utilizzarlo insieme a Numpy.

la funzione base per leggere dati DICOM è dcmread(), che legge il file e produce un oggetto Dataset contenente i metadati e i dati dell'immagine. Una volta letto il file, Puoi accedere, modificare o aggiungere elementi del dataset. Dopo aver modificato un dataset, puoi scriverlo su disco in modo di poter salvare le modifiche e generare nuovi file DICOM.
#figure(
  ```python
  import pydicom
  
  # Lettura di un file DICOM
  ds = pydicom.dcmread("path/to/dicom/file.dcm")
  
  # Accesso ai metadati
  print(ds.PatientName)
  print(ds.PatientID)
  
  # Modifica di un elemento
  ds.PatientName = "Anonimizzato"
  
  # Scrittura del file modificato
  ds.save_as("path/to/output.dcm")
  ```,
  caption: [
    Esempio di lettura e scrittura in un file DICOM
  ],
) <code:pydicom>


==== NumPy

NumPy è una libreria Python open-source usata per il calcolo scientifico e numero. Fornisce un potente oggetto array multidimensionale e una vasta raccolta di funzioni matematiche e di manipolazione di dati progettate per operare efficientemente su queste strutture.

Il fulcro di NumPy è l'oggetto ndarray, che rappresenta array di n dimensioni con tutti gli elementi dello stesso tipo di dato. Questo permette operazioni matematiche vettorizzate senza loop espliciti, accesso efficiente alla memoria e manipolazioni complesse di forma e indicizzazione dei dati.

#figure(
  ```python
  import numpy as np
  
  # Creazione di un array multidimensionale
  arr = np.array([[1, 2, 3], [4, 5, 6]])
  
  # Operazioni vettorizzate
  mean = np.mean(arr)
  std = np.std(arr)
  
  # Manipolazione della forma
  reshaped = arr.reshape(3, 2)
  
  # Indicizzazione e slicing
  subset = arr[:, 1:]
  ```,
  caption: [
    Esempio di manipolazione dati con Numpy
  ],
) <code:numpy>


=== Vector Database e Embeddings

==== Datapizza

Per la fase di document ingestion del sistema RAG è stato utilizzato Datapizza AI, un framework open-source progettato per supportare lo sviluppo di applicazioni basate su modelli di linguaggio di grandi dimensioni (LLM). Datapizza AI fornisce strumenti modulari per la gestione del caricamento, della trasformazione e dell’indicizzazione dei documenti, rendendoli facilmente integrabili in sistemi di retrieval semantico.

Nel contesto di questa tesi, il framework è stato utilizzato per implementare l’intero processo di ingestion dei documenti, occupandosi della suddivisione dei contenuti in porzioni di dimensione controllata, del pre-processing del testo e della generazione degli embedding vettoriali, successivamente memorizzati nel database vettoriale per consentire un recupero efficiente delle informazioni rilevanti.

#figure(
  ```python
  from llama_index.core import VectorStoreIndex, SimpleDirectoryReader
  from llama_index.vector_stores.qdrant import QdrantVectorStore
  import qdrant_client
  
  # Caricamento documenti
  documents = SimpleDirectoryReader("data/cases").load_data()
  
  # Configurazione Qdrant
  client = qdrant_client.QdrantClient(host="localhost", port=6333)
  vector_store = QdrantVectorStore(client=client, collection_name="cases")
  
  # Creazione indice con embeddings
  index = VectorStoreIndex.from_documents(
      documents,
      vector_store=vector_store
  )
  ```,
  caption: [
    Esempio di indexing dei case study con Datapizza
  ],
) <code:datapizza>

==== Qdrant

Per il vector store del sistema RAG è stato utilizzato Qdrant, un database vettoriale open-source specializzato nella memorizzazione e nella ricerca di vettori ad alta dimensionalità. A differenza dei database relazionali tradizionali, che gestiscono dati strutturati in tabelle, Qdrant è progettato per gestire rappresentazioni numeriche (embeddings) generate da modelli di intelligenza artificiale e per eseguire ricerche di similarità semantica in modo efficiente e scalabile. Nel contesto di questa tesi, Qdrant è stato utilizzato come memoria vettoriale in cui sono stati memorizzati gli embeddings dei documenti generati durante la fase di ingestion, permettendo al sistema di recuperare in modo rapido e accurato le informazioni pertinenti alle query dell’utente.

==== transformers

La libreria Transformers è un pacchetto Python open-source sviluppato da Hugging Face che fornisce implementazioni di modelli basati sull’architettura Transformer per l’elaborazione del linguaggio naturale e altri compiti di intelligenza artificiale. A differenza delle librerie di basso livello, questa libreria mette a disposizione un’API unificata per scaricare, configurare e utilizzare modelli pre-allenati, come quelli per la produzione di embedding, la generazione di testo o il fine-tuning su specifici task, senza dover implementare manualmente la logica di modellazione o training. Nel contesto di questo progetto, Transformers è stata utilizzata per accedere a modelli pre-addestrati e generare le rappresentazioni vettoriali (embeddings) necessarie per alimentare il sistema di retrieval semantico.

==== Sentence-transformers

La libreria sentence-transformers (versione 2.6.1) è un pacchetto Python open-source che semplifica la creazione di rappresentazioni vettoriali (embeddings) di frasi e paragrafi tramite modelli pre-allenati basati sull’architettura Transformer. Questa libreria estende l’ecosistema dei Transformers fornendo un’API di alto livello per caricare modelli pre-allenati e generare embeddings che catturano la informazione semantica del testo in vettori numerici densi, facilitando operazioni di ricerca semantica, similarità testuale e clustering. Nel mio applicativo ho utilizzato il modello all-MiniLM-L6-v2, un modello compatto e veloce che mappa ciascun testo in uno spazio vettoriale a 384 dimensioni, bilanciando efficienza e qualità degli embeddings per supportare il processo di retrieval semantico all’interno del sistema RAG.
#figure(
  ```python
  from sentence_transformers import SentenceTransformer
  
  # Caricamento del modello
  model = SentenceTransformer('all-MiniLM-L6-v2')
  
  # Testi da convertire in embeddings
  texts = [
      "Paziente con insufficienza cardiaca",
      "Studio ecocardiografico normale"
  ]
  
  # Generazione embeddings (384 dimensioni)
  embeddings = model.encode(texts)
  
  print(f"Shape: {embeddings.shape}")  # (2, 384)
  ```,
  caption: [
    Esempio di creazione embeddings con il modello "all-MiniLM-L6-v2"
  ],
) <code:sentence-transformers>
==== Pytorch

PyTorch, è un framework open-source per il deep learning e l’apprendimento automatico basato su Python, sviluppato per la costruzione, l’addestramento e l’esecuzione di modelli neurali complessi. PyTorch fornisce strutture dati per tensori simili a NumPy ma con supporto nativo per l’accelerazione tramite GPU, un sistema di differenziazione automatica per l’ottimizzazione dei modelli e un’API flessibile e dinamica che facilita la prototipazione di reti neurali e l’integrazione con altre librerie di intelligenza artificiale. Nel contesto di questa tesi, torch è stata utilizzata come backend per la libreria Sentence-Transformers, consentendo l’esecuzione efficiente dei modelli di embedding del testo necessari per la generazione dei vettori semantici.

=== backend Web Framework 

==== FastApi

La libreria FastAPI è un framework web moderno e ad alte prestazioni per Python, progettato specificamente per la creazione di API in modo rapido ed efficiente. FastAPI si basa sugli hint di tipo standard di Python per gestire la validazione e la serializzazione dei dati in ingresso e in uscita, offrendo allo stesso tempo supporto nativo per la programmazione asincrona e la generazione automatica della documentazione delle API secondo lo standard OpenAPI. Nel contesto di questa tesi, FastAPI è stato utilizzato come backend dell’applicativo RAG, esponendo gli endpoint REST necessari per gestire le richieste dell’utente e coordinare l’interazione tra il front-end, il sistema di retrieval semantico e il database vettoriale, garantendo al contempo performance elevate e scalabilità.

#figure(
  ```python
  from fastapi import FastAPI
  from pydantic import BaseModel
  
  app = FastAPI()
  
  class QueryRequest(BaseModel):
      text: str
      top_k: int = 5
  
  @app.post("/api/query")
  async def query_rag(request: QueryRequest):
      # Retrieval semantico
      results = await retrieve_documents(request.text, request.top_k)
      
      # Generazione risposta
      response = await generate_response(results)
      
      return {"answer": response, "sources": results}
  ```,
  caption: [
    Esempio di endpoint"
  ],
) <code:fastapi>

=== Testing

==== Pytest

La libreria pytest è un framework di testing open-source per Python che semplifica la scrittura e l’esecuzione di test automatizzati per verificare la correttezza e l’affidabilità del codice. Pytest supporta diversi tipi di test, inclusi test unitari, di integrazione e end-to-end, ed è caratterizzata da una sintassi semplice, dalla capacità di scoprire automaticamente i test nel progetto e da molte funzionalità avanzate come le fixture e la parametrizzazione dei casi di test, che migliorano la manutenibilità e la leggibilità della suite di test. Nel contesto di questa tesi, pytest è stato utilizzato per testare l’intera pipeline applicativa, verificando in modo automatico processi chiave quali il caricamento dei file DICOM, l’estrazione dei frame, il chunking del testo, la componente RAG multimodale e gli endpoint esposti dall’API, garantendo così la correttezza funzionale e l’integrità dell’applicativo.

=== Container

il progetto utilizza 3 container separati che comunicano attraverso una rete docker privata:


==== Qdrant

come primo container abbiamo quello che contiene all'interno Qdrant (Vector Database). Viene containerizzato in modo che possa avere aggiornamenti automatici e per sicurezza. un'altro motivo è per la persistenza dei dati in modo che possa sopravvivere ai restart e non perdere dati di alcun tipo. In più un altro motivo è per la sua scalabilità, in quanto può essere sostituito con cluster da remoto senza toccare gli altri container.

#figure(
  ```yaml
  services:
    qdrant:
      image: qdrant/qdrant:latest
      container_name: qdrant
      ports:
        - "6333:6333"
        - "6334:6334"
      volumes:
        - qdrant_storage:/qdrant/storage
      environment:
        - QDRANT__SERVICE__GRPC_PORT=6334
      restart: unless-stopped
  
  volumes:
    qdrant_storage:
  ```,
  caption: [
    codice implementazione container per Qdrant"
  ],
) <code:docker-qdrant>

==== API

Il backend applicativo è stato containerizzato al fine di garantire isolamento della logica di business, portabilità e gestione esplicita delle dipendenze. All’interno del container è incapsulata l’intera logica applicativa relativa alla generazione degli embeddings, ai meccanismi di retrieval e all’implementazione dell’architettura Retrieval-Augmented Generation (RAG), mantenendola separata dai servizi infrastrutturali. L’immagine Docker è costruita mediante una multi-stage build, che consente di ottenere un’immagine finale leggera contenente esclusivamente il runtime necessario all’esecuzione. L’avvio del servizio backend è inoltre vincolato allo stato di disponibilità del database vettoriale Qdrant, garantendo un corretto funzionamento delle operazioni di interrogazione sin dalla fase di bootstrap. In ambiente di sviluppo, il montaggio di volumi abilita l’hot reload del codice, migliorando l’efficienza del ciclo di sviluppo. Infine, la configurazione tramite variabili d’ambiente, in particolare l’utilizzo di QDRANT_HOST=qdrant, sfrutta il meccanismo di service discovery di Docker, rendendo il sistema flessibile e facilmente portabile tra diversi ambienti di esecuzione.

#figure(
  ```dockerfile
  FROM python:3.11-slim as builder
  WORKDIR /app
  COPY requirements.txt .
  RUN pip install --no-cache-dir -r requirements.txt
  
  FROM python:3.11-slim
  WORKDIR /app
  COPY --from=builder /usr/local/lib/python3.11/site-packages /usr/local/lib/python3.11/site-packages
  COPY . .
  
  ENV QDRANT_HOST=qdrant
  ENV QDRANT_PORT=6333
  
  EXPOSE 8000
  CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
  ```,
  caption: [
    codice implementazione container per FastAPI"
  ],
) <code:docker-fastapi>

==== STREAMLIT

Il frontend è stato containerizzato come servizio indipendente, mantenendo una netta separazione rispetto al backend al fine di ridurre l’accoppiamento tra i componenti e migliorare la manutenibilità del sistema. L’interfaccia utente, realizzata con Streamlit, non accede direttamente al database vettoriale Qdrant, ma comunica esclusivamente con il backend applicativo tramite API REST, configurate mediante la variabile API_BASE_URL=http://api:8000. Questa scelta consente di centralizzare nel backend la logica applicativa e i controlli di accesso, semplificando il frontend e rendendolo più facilmente evolvibile. La separazione frontend/backend permette inoltre un deploy indipendente dei due servizi, rendendo possibile l’aggiornamento dell’interfaccia utente senza la necessità di ricostruire o ridistribuire il backend. Anche per il frontend viene adottata una multi-stage build, che consente di ridurre significativamente la dimensione dell’immagine finale, migliorando l’efficienza del deployment e la portabilità complessiva dell’architettura.

#figure(
  ```dockerfile
  FROM python:3.11-slim as builder
  WORKDIR /app
  COPY requirements.txt .
  RUN pip install --no-cache-dir -r requirements.txt
  
  FROM python:3.11-slim
  WORKDIR /app
  COPY --from=builder /usr/local/lib/python3.11/site-packages /usr/local/lib/python3.11/site-packages
  COPY . .
  
  ENV API_BASE_URL=http://api:8000
  
  EXPOSE 8501
  CMD ["streamlit", "run", "app.py", "--server.port=8501", "--server.address=0.0.0.0"]
  ```,
  caption: [
    codice implementazione container per Streamlit"
  ],
) <code:docker-streamlit>

=== CI/CD

Al fine di garantire affidabilità, qualità del codice e sicurezza dell’intero sistema, è stata progettata e implementata una pipeline completa di Continuous Integration e Continuous Deployment (CI/CD) basata su GitHub Actions.

#figure(
  ```yaml
  name: CI Pipeline
  
  on:
    push:
      branches: [main, develop]
    pull_request:
      branches: [main]
  
  jobs:
    test:
      runs-on: ubuntu-latest
      strategy:
        matrix:
          python-version: ["3.10", "3.11"]
      
      steps:
        - uses: actions/checkout@v3
        - name: Set up Python ${{ matrix.python-version }}
          uses: actions/setup-python@v4
          with:
            python-version: ${{ matrix.python-version }}
        - name: Install dependencies
          run: |
            pip install -r requirements.txt
            pip install pytest pytest-cov
        - name: Run tests
          run: pytest --cov=. --cov-report=xml
  ```,
  caption: [
    Configurazione del workflow di CI che esegue test automatizzati su matrici multi-versione di Python (3.10 e 3.11)."
  ],
) <code:ci-workflow>
L’obiettivo principale di questa infrastruttura è automatizzare i processi di verifica, testing, sicurezza, costruzione degli artefatti e distribuzione, riducendo al minimo il rischio di errori umani e assicurando un controllo continuo sull’evoluzione del progetto.

La pipeline è strutturata in più workflow indipendenti ma coordinati, ciascuno con uno scopo specifico. Il workflow di Continuous Integration viene attivato a ogni push o pull request sui branch principali e si occupa della validazione del codice tramite test automatici, analisi statica e controlli di sicurezza. In particolare, il codice viene testato su più versioni di Python mediante una strategia di matrix testing, garantendo compatibilità e robustezza dell’implementazione. A ciò si affiancano strumenti di linting, formattazione e type checking, oltre a controlli di sicurezza sulle dipendenze e sul codice sorgente.
#figure(
  ```yaml
  quality-gates:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Set up Python
        uses: actions/setup-python@v4
        with:
          python-version: "3.11"
      
      - name: Install tools
        run: |
          pip install black flake8 mypy pylint bandit safety
      
      - name: Code formatting (Black)
        run: black --check .
      
      - name: Linting (Flake8)
        run: flake8 . --max-line-length=100
      
      - name: Type checking (MyPy)
        run: mypy .
      
      - name: Security scan (Bandit)
        run: bandit -r . -f json -o bandit-report.json
      
      - name: Dependency check (Safety)
        run: safety check --json
  ```,
  caption: [
    Implementazione dei quality gates tramite strumenti di analisi statica."
  ],
) <code:quality-gates>
Un ulteriore workflow è dedicato alla verifica del processo di costruzione del dataset

#figure(
  ```yaml
  dataset-validation:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Set up Python
        uses: actions/setup-python@v4
        with:
          python-version: "3.11"
      
      - name: Install dependencies
        run: pip install -r requirements.txt
      
      - name: Validate dataset structure
        run: python scripts/validate_dataset.py
      
      - name: Check data integrity
        run: |
          python scripts/check_dicom_files.py
          python scripts/validate_json_schema.py
      
      - name: Generate dataset report
        run: python scripts/generate_report.py
      
      - name: Upload artifacts
        uses: actions/upload-artifact@v3
        with:
          name: dataset-report
          path: reports/
  ```,
  caption: [
    Workflow per la validazione della pipeline di costruzione del dataset.
  ],
)

 che include il controllo dell’anonimizzazione dei dati clinici e l’individuazione automatica di eventuali informazioni sensibili.

#figure(
  ```yaml
  anonymization-check:
    runs-on: ubuntu-latest
    schedule:
      - cron: '0 0 * * 0'  # Esecuzione settimanale
    
    on:
      push:
        branches: [main]
      pull_request:
        branches: [main]
    
    steps:
      - uses: actions/checkout@v3
      - name: Set up Python
        uses: actions/setup-python@v4
        with:
          python-version: "3.11"
      
      - name: Check for PII/PHI
        run: |
          python scripts/check_anonymization.py
          python scripts/detect_sensitive_data.py
      
      - name: Validate DICOM anonymization
        run: python scripts/validate_dicom_anonymization.py
      
      - name: Generate compliance report
        run: python scripts/generate_privacy_report.py
  ```,
  caption: [
    Workflow per la verifica automatica dell'anonimizzazione, con esecuzioni pianificate settimanali e controllo real-time su ogni push/PR"
  ],
) <code:anonymization-check>

 Questo aspetto è particolarmente rilevante nel contesto sanitario, dove il rispetto della privacy e delle normative sulla protezione dei dati rappresenta un requisito fondamentale. Il workflow viene eseguito sia a ogni aggiornamento del branch principale sia tramite esecuzioni pianificate, consentendo un monitoraggio continuo dell’integrità del dataset.

Per quanto riguarda la fase di deployment, la pipeline include workflow dedicati alla costruzione e pubblicazione di immagini Docker.

#figure(
  ```yaml
  docker-build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Set up QEMU
        uses: docker/setup-qemu-action@v2
      
      - name: Set up Docker Buildx
        uses: docker/setup-buildx-action@v2
      
      - name: Login to GitHub Container Registry
        uses: docker/login-action@v2
        with:
          registry: ghcr.io
          username: ${{ github.actor }}
          password: ${{ secrets.GITHUB_TOKEN }}
      
      - name: Build and push
        uses: docker/build-push-action@v4
        with:
          context: .
          platforms: linux/amd64,linux/arm64
          push: true
          tags: |
            ghcr.io/${{ github.repository }}:latest
            ghcr.io/${{ github.repository }}:${{ github.sha }}
      
      - name: Security scan
        uses: aquasecurity/trivy-action@master
        with:
          image-ref: ghcr.io/${{ github.repository }}:latest
  ```,
  caption: [
    Workflow per la costruzione multi-architettura (amd64/arm64) e pubblicazione automatica delle immagini Docker su GitHub Container Registry.
  ],
) <code:docker-build>

 Le immagini vengono generate in modalità multi-architettura e sottoposte a scansioni di sicurezza automatiche prima della pubblicazione sul registry. Questo approccio consente di ottenere build riproducibili, sicure e facilmente distribuibili in ambienti eterogenei.

Infine, sono stati integrati workflow di security scanning periodico, basati su analisi statiche e scansioni delle dipendenze, con l’obiettivo di individuare vulnerabilità potenziali anche al di fuori del normale ciclo di sviluppo. Tutti i risultati dei controlli di sicurezza vengono centralizzati negli strumenti di reporting messi a disposizione dalla piattaforma GitHub.