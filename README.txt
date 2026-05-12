# Template Typst per Tesi UNINETTUNO - Ingegneria

## Istruzioni di Compilazione

Per compilare la tesi, eseguire il seguente comando dalla cartella del progetto:

```bash
typst compile main.typ
```

Oppure aprire la cartella in **Typst Web Editor** o **VS Code con Typst LSP** per la compilazione automatica.

## Configurazione Iniziale

### 1. Modificare i dati della tesi in `main.typ`

Aprire il file [main.typ](main.typ) e aggiornare le seguenti variabili nella sezione "DATI":

- `uni_name_1` e `uni_name_2`: Nome università
- `faculty`: Nome della facoltà
- `course_name`: Nome del corso di laurea
- `work_type`: Tipo di elaborato (es. "ELABORATO FINALE")
- `subject_name`: Nome dell'insegnamento
- `thesis_title`: Titolo della tesi
- `supervisor`: Nome del relatore
- `co_supervisor`: Nome del correlatore (se presente)
- `candidate`: Nome dello studente
- `academic_year`: Anno accademico (es. "2023/2024")

### 2. Struttura dei file

La tesi è organizzata in sezioni:

- **00-ringraziamenti.typ** - Pagina dei ringraziamenti (facoltativa)
- **01-indice.typ** - Indice generale, liste figure e tabelle
- **02-sommario.typ** - Abstract/sommario della tesi
- **03-introduzione.typ** - Capitoli introduttivi e stato dell'arte
- **04-altri-capitoli-intro.typ** - Ulteriori capitoli teorici
- **05-capitoli-principali.typ** - Capitoli di analisi e sviluppo
- **06-conclusioni.typ** - Conclusioni e sviluppi futuri
- **07-bibliografia.typ** - Bibliografia e riferimenti

### 3. Aggiungere la bibliografia

Modificare il file [references.bib](references.bib) con i propri riferimenti nel formato BibTeX.

Esempio di voce:
```bibtex
@article{autore2023,
  title={Titolo articolo},
  author={Autore, Nome},
  journal={Nome Rivista},
  year={2023}
}
```

## Consigli Redazionali

- **Numeri di pagina**: Parte automaticamente dalla pagina 2 (dopo il frontespizio)
- **Numerazione capitoli**: Automatica (formato 1.1.1)
- **Giustificazione testo**: Abilitata di default
- **Font**: Liberation Serif, 12pt
- **Margini**: 2.5cm superiore/inferiore, 3cm sinistro, 2cm destro
- **Lingua**: Impostata a italiano

## Output

Il file compilato sarà disponibile come `main.pdf` nella stessa cartella.

## Requisiti

- Typst (versione 0.6+)
- Python (per estrazione PDF se necessario)

## Supporto

Per ulteriori informazioni sul template e le norme redazionali di ingegneria UNINETTUNO, consultare il documento "Norme-redazionali_Ingegneria.pdf".
