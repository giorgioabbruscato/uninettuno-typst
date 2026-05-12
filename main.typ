// main.typ — Template Typst (UNINETTUNO / Ingegneria) — adattato dal modello Word
// Compila con: typst compile main.typ

#set document(
  title: "Elaborato Finale",
  author: "Studente UNINETTUNO",
)

// Configurazione pagina secondo norme UNINETTUNO
#set page(
  paper: "a4",
  margin: (top: 2.5cm, bottom: 2.5cm, left: 3cm, right: 2cm),
  header: context {
    if here().page() > 1 [
      #set text(size: 10pt, style: "italic")
      #h(1fr)
    ]
  },
  footer: context {
    if here().page() > 1 [
      #set align(center)
      #set text(size: 10pt)
      #here().page()
    ]
  },
)

// ---------- DATI (cambiali qui) ----------
#let uni_name_1 = "UNIVERSITÀ TELEMATICA INTERNAZIONALE"
#let uni_name_2 = "UNINETTUNO"

#let faculty = "FACOLTÀ DI INGEGNERIA"
#let course_prefix = "Corso di Laurea Triennale"
#let course_level = "" // oppure "[Triennale]" / "" ecc.
#let course_name = "Ingegneria Informatica"

#let work_type = "ELABORATO FINALE"
#let subject_prefix = "in"
#let subject_name = "Sistemi Informativi E Basi Di Dati"

#let thesis_title = "Integrazione di Architetture RAG Multimodali nella Diagnostica Cardiologica: Metodi, Modelli e Validazione Clinica ​"

#let supervisor_label = "RELATORE:"
#let supervisor = "Prof. Mazzei Mauro"
#let candidate_label = "CANDIDATO:"
#let candidate = "Abbruscato Giorgio"

#let co_supervisor_label = "COORELATORE:"
#let co_supervisor = ""

#let academic_year = "2024/2025"

// ---------- Stile testo e paragrafi ----------

// Stile testo e paragrafi ----------

#set heading(numbering: "1.1.1", outlined: true)
#set par(justify: true, first-line-indent: 0.5cm, leading: 1.5em)
#set text(font: "Times New Roman", size: 12pt, lang: "it")

// Stile sezioni
#show heading: it => {
  if it.level == 1 {
    v(1.5cm)  // Spazio prima del titolo (quando si passa da testo a titolo)
    set text(size: 16pt, weight: "bold")
    block(spacing: 1em, it)
    v(0.4cm)  // Spazio dopo (ridotto per distanza minore con sottotitoli)
  } else if it.level == 2 {
    v(1.2cm)  // Spazio prima della sottosezione
    set text(size: 14pt, weight: "bold")
    block(spacing: 0.8em, it)
    v(0.4cm)  // Spazio dopo
  } else if it.level == 3 {
    v(1cm)  // Spazio prima della sotto-sottosezione
    set text(size: 13pt, weight: "bold")
    block(spacing: 0.6em, it)
    v(0.4cm)  // Spazio dopo
  } else {
    it
  }
}

// ---------- FRONTESPIZIO ----------

#let frontespizio() = {
  set page(margin: (top: 2.5cm, bottom: 2.5cm, left: 3cm, right: 2cm),
    footer: none, header: none)
  
  align(center)[
    #v(1cm)
    #image("sections/logo uninettuno.png", width: 30%)
    
    #v(1.5cm)
    
    #text(size: 12pt, weight: "bold")[#uni_name_1]
    #linebreak()
    #text(size: 12pt, weight: "bold")[#uni_name_2]
    
    #v(2cm)
    
    #text(size: 12pt, weight: "bold")[#faculty]
    
    #v(1cm)
    
    #text(size: 11pt)[#course_prefix in]
    #linebreak()
    #text(size: 11pt, weight: "bold")[#course_name]
    
    #v(1cm)
    
    #text(size: 11pt, weight: "bold")[#work_type]
    
    #v(0.5cm)
    
    #text(size: 11pt)[#subject_prefix]
    #linebreak()
    #text(size: 11pt)[#subject_name]
    
    #v(1.5cm)
    
    #text(size: 13pt, weight: "bold")[
      #thesis_title
    ]
    
    #v(2.5cm)
  ]
  
  grid(
    columns: (1fr, 1fr),
    column-gutter: 2cm,
    align(left)[
      #text(size: 11pt, weight: "bold")[#supervisor_label]
      #linebreak()
      #text(size: 11pt)[#supervisor]
      
      #if co_supervisor != "" [
        #v(1cm)
        #text(size: 11pt, weight: "bold")[#co_supervisor_label]
        #linebreak()
        #text(size: 11pt)[#co_supervisor]
      ]
    ],
    align(right)[
      #text(size: 11pt, weight: "bold")[#candidate_label]
      #linebreak()
      #text(size: 11pt)[#candidate]
    ],
  )
  
  v(1fr)
  
  align(center)[
    #v(1cm)
    #text(size: 11pt, weight: "bold")[
      ANNO ACCADEMICO #academic_year
    ]
  ]
  
  pagebreak()
}

// ---------- CONTENUTO PRINCIPALE ----------

// Chiama il frontespizio
#frontespizio()

// Sezioni della tesi
#include "sections/00-ringraziamenti.typ"
#include "sections/01-indice.typ"
#include "sections/02-sommario.typ"
#include "sections/03-introduzione.typ"
#include "sections/04-altri-capitoli-intro.typ"
#include "sections/05-capitoli-principali.typ"
#include "sections/06-conclusioni.typ"
#include "sections/08-ringraziamenti-finali.typ"
#include "sections/07-bibliografia.typ"
