# Struttura della Tesi UNINETTUNO - Guida Completa

## 📋 Overview

Questo template è stato ottimizzato per soddisfare i requisiti di struttura per una tesi di laurea in Ingegneria presso l'Università Telematica UNINETTUNO.

## 📁 Struttura dei File

### File Principale
- **main.typ** - File principale che gestisce:
  - Configurazione pagina (margini: 3cm sin, 2.5cm sup/inf, 2cm des)
  - Variabili della tesi (titolo, nomi, anno accademico, ecc.)
  - Stile testo (font Liberation Serif 12pt, giustificato)
  - Template del frontespizio
  - Inclusione di tutte le sezioni

### Sezioni della Tesi

#### 1. **00-ringraziamenti.typ**
- Pagina opzionale per i ringraziamenti
- Formato: titolo centrato in h14pt, corpo testo giustificato

#### 2. **01-indice.typ** ⭐ AUTOMICO
- Indice generale con outline automatico
- Elenco delle figure
- Elenco delle tabelle
- Nota: Attualizziunghe l'indice in automatico alla compilazione

#### 3. **02-sommario.typ** ⭐ IMPORTANTE
- Abstract/Sommario della tesi (max ~2 pagine)
- Contiene:
  - Contesto generale
  - Motivazione del progetto
  - Obiettivi specifici (lista puntata)
  - Struttura del progetto

#### 4. **03-introduzione.typ**
- Capitoli introduttivi e stato dell'arte
- Contiene spiegazione di concetti preliminari
- Sezioni su: LLM, embeddings, transformer

#### 5. **04-altri-capitoli-intro.typ**
- Capitoli teorici aggiuntivi se necessari
- Per argomenti di supporto non coperti da insegnamenti

#### 6. **05-capitoli-principali.typ**
- Capitoli di analisi e sviluppo
- LA SEZIONE PIÙ IMPORTANTE (60-70% della tesi)
- Deve contenere:
  - Descrizione problema
  - Strategie risolutive
  - Implementazione della soluzione
  - Risultati ottenuti

#### 7. **06-conclusioni.typ**
- Conclusioni e sviluppi futuri
- NON è un riassunto
- Verifica della metodologia
- Correlazione con gli obiettivi iniziali
- Prospettive future e limitazioni

#### 8. **07-bibliografia.typ** ⭐ AUTOMCA
- Riferimenti bibliografici (20+ citazioni)
- Collegata a **references.bib**
- Stile IEEE

### File di Supporto
- **references.bib** - Database BibTeX per la bibliografia
- **README.txt** - Guida di compilazione e configurazione

## 🎨 Stile e Formattazione

### Titoli
- **Livello 1 (Capitoli):** 14pt, bold
- **Livello 2 (Sezioni):** 12pt, bold
- **Livello 3 (Sottosezioni):** 11pt, bold italic

### Numerazione
- Automatica: 1.1.1
- Capitoli hanno numerazione 1, 2, 3...
- Sezioni: 1.1, 1.2, 2.1...

### Paragrafi
- Giustificazione abilitata
- Rientro prima riga: 0.5cm
- Lingua: Italiano

## 📄 Configurazione del Frontespizio

Il frontespizio è stato migliorato con:
- Layout professionali con margini corretti
- Grid a 3 colonne per relatore/correlatore/candidato
- Titolo in evidenza (14pt, bold)
- Footer con anno accademico

### Variabili da Modificare in main.typ

```typst
// UNIVERSITÀ
#let uni_name_1 = "UNIVERSITÀ TELEMATICA INTERNAZIONALE"
#let uni_name_2 = "UNINETTUNO"

// CORSO E FACOLTÀ
#let faculty = "FACOLTÀ DI INGEGNERIA"
#let course_prefix = "Corso di Laurea"
#let course_level = "[Magistrale]"  // o "[Triennale]"
#let course_name = "Ingegneria [SPECIALIZZAZIONE]"

// TIPO ELABORATO
#let work_type = "ELABORATO FINALE"
#let subject_prefix = "in"
#let subject_name = "[NOME INSEGNAMENTO]"

// TITOLO E PERSONE
#let thesis_title = "[TITOLO TESI]"
#let supervisor = "Prof. [NOME]"
#let co_supervisor = "Prof. [NOME]"  // opzionale
#let candidate = "[NOME STUDENTE]"
#let academic_year = "2023/2024"
```

## 📊 Requisiti di Contenuto

### Sommario (02-sommario.typ)
✅ Contesto e motivazione
✅ Obiettivi della ricerca (lista puntata)
✅ Struttura del lavoro
✅ Max 2-3 pagine

### Introduzione (03-introduzione.typ)
✅ Stato dell'arte
✅ Concetti teorici di base
✅ Problemi affrontati

### Capitoli Principali (05-capitoli-principali.typ)
✅ Analisi del problema (adeguate dimensioni)
✅ Strategie risolutive
✅ Implementazione e risultati
✅ Discussione e validazione

### Conclusioni (06-conclusioni.typ)
✅ Riassunto dei risultati
✅ Correlazione con gli obiettivi
✅ Sviluppi futuri
✅ Limitazioni riscontrate

### Bibliografia (07-bibliografia.typ)
✅ Min. 20 riferimenti
✅ Primariamente libri e articoli scientifici
✅ URLs con data di consultazione
✅ Stile uniforme (IEEE)

## 🔗 Aggiungere Citazioni

Nel testo, usare il formato:

```typst
Secondo la ricerca di @vaswani2017attention, i transformer...

#cite(<vaswani2017attention>)
```

I riferimenti sono definiti in **references.bib**

## ⚙️ Compilazione

```bash
# Compilare una sola volta
typst compile main.typ

# Compilare con watch (autocompilazione)
typst watch main.typ

# Output PDF
main.pdf
```

## ✅ Checklist Pre-Consegna

- [ ] Modificare dati personali in main.typ
- [ ] Aggiornare titolo, nomi relatore/candidato
- [ ] Compilare sommario completo
- [ ] Riempire capitoli principali (min 60% della tesi)
- [ ] Scrivere conclusioni articolate
- [ ] Aggiungere min. 20 riferimenti in references.bib
- [ ] Verificare indice generato automaticamente
- [ ] Controllare numero pagine (min. 60-80 pp.)
- [ ] Revisione ortografica e grammaticale
- [ ] Compilazione PDF finale
- [ ] Verifica link e citazioni funzionano

## 📞 Note Importanti

- **Non** fare bibliografie al termine dei capitoli
- **Non** numerare la pagina 1 (frontespizio)
- **Tutti** gli headings devono essere numerati tranne Indice, Sommario, Conclusioni se singole
- I margini seguono standard UNINETTUNO
- Le figure e tabelle sono inserite automaticamente nell'indice

## 📖 Ulteriori Risorse

- Norme redazionali: `Norme-redazionali_Ingegneria.pdf`
- Documentazione Typst: https://typst.app/docs/
- Format BibTeX: https://www.bibtex.org/

---

**Template creato:** 18 Gennaio 2026
**Versione:** 2.0
**Compatibile con:** Typst 0.6+
