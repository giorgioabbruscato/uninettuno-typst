// ESEMPI_USO.typ
// Esempi di come usare immagini, tabelle e citazioni nel template

// ============================================================
// 1. COME USARE IMMAGINI
// ============================================================

// Immagine semplice con didascalia
#figure(
  image("path/to/image.png", width: 80%),
  caption: [
    Descrizione della figura che spiega cosa rappresenta l'immagine.
    Una buona didascalia è sempre importante.
  ],
) <fig:myimage>

// Riferimento all'immagine nel testo:
// Come si vede in @fig:myimage, la figura mostra...

// Immagine in due colonne
#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  [
    #figure(
      image("image1.png", width: 100%),
      caption: "Immagine sinistra"
    )
  ],
  [
    #figure(
      image("image2.png", width: 100%),
      caption: "Immagine destra"
    )
  ]
)

// ============================================================
// 2. COME USARE TABELLE
// ============================================================

// Tabella semplice con didascalia
#figure(
  table(
    columns: (1fr, 1fr, 1fr),
    inset: 10pt,
    align: horizon,
    
    [*Colonna 1*], [*Colonna 2*], [*Colonna 3*],
    
    [Valore 1], [Valore 2], [Valore 3],
    [Valore 4], [Valore 5], [Valore 6],
    [Valore 7], [Valore 8], [Valore 9],
  ),
  caption: [
    Descrizione della tabella. Le tabelle sono utili per presentare dati strutturati.
  ],
  kind: table,
  supplement: "Tabella"
) <tab:mydata>

// Nel testo:
// Come mostrato in @tab:mydata, i dati indicano che...

// ============================================================
// 3. COME USARE CITAZIONI
// ============================================================

// Citazione inline (il numero appare automaticamente)
Secondo la ricerca di @vaswani2017attention, i transformer hanno rivoluzionato il campo dell'NLP.

// Citazione multipla
Molti studi @devlin2018bert, @brown2020language, @touvron2023llama mostrano...

// Citazione con pagina specifica
Come indicato in @lewis2020retrieval[p. 9461], la RAG combina...

// ============================================================
// 4. LISTE E ENUMERAZIONI
// ============================================================

// Lista non ordinata
- Primo punto
- Secondo punto
  - Sottopunto
  - Altro sottopunto
- Terzo punto

// Lista ordinata
+ Primo passo
+ Secondo passo
  + Sotto-passo 1
  + Sotto-passo 2
+ Terzo passo

// ============================================================
// 5. FORMULE MATEMATICHE
// ============================================================

// Formula inline
Il valore di $x = 2y + 3$ è calcolato.

// Formula in blocco
$
x = frac(-b plus.minus sqrt(b^2 - 4a c))(2a)
$

// Esempio: Softmax
$
"softmax"(x_i) = frac(e^x_i)(sum_j e^x_j)
$

// ============================================================
// 6. CODICE
// ============================================================

// Blocco di codice con evidenziazione
```python
def transformer_forward(x, attention_weights):
    """
    Forward pass del transformer.
    """
    output = attention(x, attention_weights)
    return output
```

// Codice inline nel testo
La funzione `softmax()` normalizza...

// ============================================================
// 7. NOTE E OSSERVAZIONI
// ============================================================

// Nota importante
#block(
  fill: rgb("#f0f0f0"),
  inset: 15pt,
  radius: 5pt,
  [
    *Nota importante:* Questo è un blocco di nota evidenziato
    che attira l'attenzione su informazioni critiche.
  ]
)

// ============================================================
// 8. STRUTTURA DI UN CAPITOLO COMPLETO
// ============================================================

= Capitolo Esempio

== Introduzione alla sezione

Il capitolo introduce il tema principale e spiega il contesto. Può includere
riferimenti a concetti precedenti @vaswani2017attention.

== Analisi teorica

Questa sezione fornisce il background teorico necessario.

=== Sottosezione

Approfondimenti su aspetti specifici.

La @fig:example mostra una visualizzazione del concetto:

#figure(
  image("diagram.png", width: 70%),
  caption: [Diagramma illustrativo del sistema]
) <fig:example>

== Implementazione pratica

Come mostrato in @tab:comparison, i risultati sperimentali indicano:

#figure(
  table(
    columns: (2fr, 1fr, 1fr),
    inset: 8pt,
    [*Metodo*], [*Accuratezza*], [*Tempo*],
    [Baseline], [85%], [2.3s],
    [Nostro approccio], [92%], [1.8s],
  ),
  caption: [Confronto dei metodi proposti],
  kind: table
) <tab:comparison>

== Conclusioni della sezione

I risultati dimostrano l'efficacia dell'approccio proposto rispetto ai
metodi tradizionali.

// ============================================================
// 9. RIFERIMENTI INCROCIATI
// ============================================================

// Nel testo puoi fare riferimento a:
// - Capitoli: @cap:introduzione
// - Sezioni: @sec:analisi
// - Figure: @fig:network
// - Tabelle: @tab:results
// - Equazioni: @eq:softmax

// Esempio:
Come discusso in @sec:trasformers e mostrato in @fig:attention_mechanism,
il meccanismo di attenzione è fondamentale per...

// ============================================================
// 10. FORMATTAZIONE DEL TESTO
// ============================================================

// Testo normale
Questo è un testo normale.

// Testo *bold*
Questo è un testo *bold*.

// Testo _italic_
Questo è un testo _italic_.

// Testo `monospace`
Questo è testo `monospace`.

// Sottolineatura
#underline[Testo sottolineato]

// Combinazioni
*_Bold e italic_* sono possibili.

// ============================================================
// NOTE FINALI

// ============================================================
// 11. SPAZIO PRIMA E DOPO I TITOLI DI SEZIONE/SOTTOSEZIONE
// ============================================================

// Per controllare lo spazio sopra e sotto i titoli,
// modifica lo stile heading con #show nel file main.typ:

#show heading: it => {
  if it.level == 1 {
    v(1.5cm)  // Spazio PRIMA del titolo (quando si passa da testo a titolo)
    set text(size: 14pt, weight: "bold")
    block(spacing: 1em, it)
    v(0.4cm)  // Spazio DOPO (ridotto per distanza minore con sottotitoli)
  } else if it.level == 2 {
    v(1.2cm)  // Spazio prima della sottosezione
    set text(size: 12pt, weight: "bold")
    block(spacing: 0.8em, it)
    v(0.4cm)  // Spazio dopo
  } else if it.level == 3 {
    v(1cm)  // Spazio prima della sotto-sottosezione
    set text(size: 11pt, weight: "bold", style: "italic")
    block(spacing: 0.6em, it)
    v(0.4cm)  // Spazio dopo
  } else {
    it
  }
}

// Note:
// - Lo spazio PRIMA è maggiore (es. 1.5cm) per separare bene testo da titolo
// - Lo spazio DOPO è ridotto (es. 0.4cm) per tenere vicini titolo e sottotitolo
// - Quando c'è: titolo -> sottotitolo, la distanza totale è: 0.4cm + 1.2cm = 1.6cm
// - Quando c'è: testo -> titolo -> testo, hai: 1.5cm sopra + 0.4cm sotto
// Puoi modificare questi valori a piacere.
// Questa configurazione si applica automaticamente a tutti i file inclusi.
// ============================================================

// 1. Tutte le figure e tabelle DEVONO avere didascalie
// 2. Usare sempre label (<fig:>, <tab:>, ecc.) per riferimenti
// 3. Le citazioni si auto-numerano in base all'ordine di apparizione
// 4. Compilare ALMENO 2 volte per aggiornare indici e riferimenti
// 5. Mantenere coerenza nello stile di citazione
// 6. Le immagini dovrebbero essere in alta risoluzione (300+ dpi)
// 7. Usare sempre path relativi per immagini e file
