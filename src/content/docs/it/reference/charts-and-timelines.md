---
title: Grafici e cronologie
description: I due formati di figura che disegna una pagina del mondo, chiave per chiave — un grafico e una cronologia — con i loro limiti, cosa viene rifiutato e dove si disegna una figura.
---

Una **figura** è un blocco recintato il cui linguaggio è `chart` o `timeline`. Le sue righe si leggono come un unico oggetto JSON. Solo una [pagina del mondo](/it/explanation/world-pages-and-figures/) ne disegna una; in una nota o in un passaggio è mostrata come codice, e Messaggi lo segnala sotto *Figure*.

## Regole per entrambe

| Regola | |
| --- | --- |
| Corpo | Un oggetto JSON, sulle righe tra il recinto di apertura e quello di chiusura. |
| `version` | Intero obbligatorio, letto prima di ogni altra chiave. Se manca, il blocco viene rifiutato. Un valore oltre quello che questa build conosce indica una versione più recente, e viene rifiutato come tale. |
| Chiavi | Le chiavi nelle tabelle qui sotto sono l'elenco completo. Una chiave non elencata viene rifiutata, per nome. |
| Aspetto | Nessuna chiave imposta un colore, una dimensione, un carattere, l'intervallo di un asse, la posizione di una legenda o un'animazione. Ogni figura la disegna il tema. |
| Motore | Una figura appartiene all'editor. Una campagna compilata non contiene pagine del mondo, quindi non contiene figure. |
| Esportazione | Un'esportazione del progetto porta il blocco così com'è scritto. |

## Grafico

```` ```chart ````, versione 1.

```json
{
  "version": 1,
  "type": "bar",
  "title": "Raccolti, anno 312",
  "unit": "tonnellate",
  "labels": ["Elsenmar", "Varga", "Fenn"],
  "series": [
    { "name": "Grano", "values": [120, 90, 40] },
    { "name": "Orzo", "values": [60, 75, 30] }
  ]
}
```

| Chiave | Tipo | | |
| --- | --- | --- | --- |
| `version` | intero | obbligatoria | `1`. |
| `type` | stringa | obbligatoria | `bar`, `line`, `pie` o `radar`. |
| `labels` | array di stringhe | obbligatoria | Le categorie, in ordine: le barre, i punti lungo una linea, gli spicchi, i raggi del radar. Almeno una; almeno tre per `radar`; al massimo otto per `pie`. |
| `series` | array di oggetti | obbligatoria | Almeno una e al massimo otto; esattamente una per `pie`. |
| `series[].name` | stringa | obbligatoria | Nominata nella legenda. |
| `series[].values` | array di numeri | obbligatoria | Uno per etichetta, nell'ordine delle etichette. Per `pie`, ciascuno almeno zero e con somma maggiore di zero. |
| `title` | stringa | facoltativa | Una riga sopra il grafico. |
| `unit` | stringa | facoltativa | Cosa contano i valori, scritto sull'asse dei valori. Ignorata da `pie`. |

### Tipi di grafico

| `type` | Disegna | Più serie |
| --- | --- | --- |
| `bar` | Quanto, per etichetta | Barre raggruppate |
| `line` | Come un valore è cambiato lungo etichette lette in ordine | Una linea ciascuna |
| `pie` | Come si divide un intero | Rifiutate: una torta ha una sola serie |
| `radar` | Come si confrontano più cose sulle stesse qualità | Una forma ciascuna |

La serie *n* usa l'*n*-esimo colore dell'insieme usato dai percorsi tracciati, nel tema e nella modalità per la visione dei colori scelti dal lettore.

## Cronologia

```` ```timeline ````, versione 1.

```json
{
  "version": 1,
  "preset": "alternating",
  "title": "L'età del sale",
  "entries": [
    { "when": "Anno 0", "title": "Fondazione di Elsenmar", "body": "Sulle *saline*, dagli esuli di Varga." },
    { "when": "Anno 212", "title": "La peste grigia" },
    { "when": "Anno 312", "title": "Il raccolto fallito" }
  ]
}
```

| Chiave | Tipo | | |
| --- | --- | --- | --- |
| `version` | intero | obbligatoria | `1`. |
| `preset` | stringa | obbligatoria | `list`, `alternating` o `horizontal`. |
| `entries` | array di oggetti | obbligatoria | Almeno una, disegnate nell'ordine in cui sono scritte. Niente le riordina. |
| `entries[].when` | stringa | obbligatoria | Quando è accaduto, nel calendario del mondo. Testo, mai interpretato come data. |
| `entries[].title` | stringa | obbligatoria | Cosa è accaduto, in una riga. |
| `entries[].body` | stringa | facoltativa | Altro, in Markdown in linea: enfasi, codice, un collegamento. Niente titoli, elenchi, immagini o blocchi recintati. |
| `title` | stringa | facoltativa | Una riga sopra la cronologia. |

### Preset

| `preset` | Disposizione |
| --- | --- |
| `list` | Lungo la pagina, la linea a sinistra, ogni voce accanto. |
| `alternating` | Lungo la pagina, la linea al centro, le voci a turno da un lato e dall'altro. |
| `horizontal` | In orizzontale, una voce per tappa, con scorrimento laterale quando è più larga del riquadro. |

## Quando una figura non si può disegnare

| Caso | Nell'anteprima | In Messaggi, sotto *Figure* |
| --- | --- | --- |
| Il corpo non si legge: non è JSON, una chiave manca o è sconosciuta, un conteggio è sbagliato, un limite qui sopra è superato | «Questo blocco non può essere disegnato», e cosa viene rifiutato e dove, per esempio `expected 3 values, one per label, found 2 (at series[1].values)` | Un avviso: «Un blocco alla riga N di *file* non può essere disegnato» |
| `version` supera quella che questa build conosce | «Creato con una versione più recente di Ripple Effect — aggiorna per vedere questo blocco» | Un problema: «Un blocco alla riga N di *file* è stato creato con una versione più recente» |
| Il blocco è in una nota o in un passaggio | Il blocco, come codice | Un avviso: «Una figura alla riga N di *file* è mostrata come codice» |

Una pagina è nominata in Messaggi con la sua lingua, come `<pagina>/<locale>.md`. Messaggi si aggiorna quando un documento viene aperto o salvato, non mentre scrivi; l'anteprima si aggiorna mentre scrivi. I messaggi sulle figure non hanno codice. Il motivo del rifiuto è in inglese, come lo scrive il lettore del formato.

## Vedi anche

- [Come scrivere una pagina del mondo](/it/how-to/write-a-world-page/): costruisci un grafico o una cronologia con le finestre di dialogo dell'editor, o a mano.
- [Pagine del mondo, grafici e cronologie](/it/explanation/world-pages-and-figures/): perché una figura è un preset, e perché si disegna solo in una pagina.
- [File del progetto e cartella .ripple](/it/reference/project-files/): una pagina del mondo su disco.
