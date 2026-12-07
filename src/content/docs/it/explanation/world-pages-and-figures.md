---
title: Pagine del mondo, grafici e cronologie
description: Perché una pagina del mondo è una cartella di lingue come un passaggio, perché i suoi dettagli sono un file a sé e le sue sezioni si nominano con ancore, perché grafici e cronologie si disegnano solo lì, perché una figura è un preset e perché una campagna non porta ancora con sé le pagine.
---

Una storia accade da qualche parte. I luoghi, i popoli e le storie che le stanno dietro sono gli appunti dell'autore sul mondo, e una **pagina del mondo** è il tipo di file che li contiene. È Markdown, come un passaggio o una nota, ed è l'unico posto di un progetto in cui si disegna un grafico o una cronologia.

## Una pagina è la cartella di un passaggio

Una pagina del mondo è una cartella chiamata `*.loc.wiki.bdl`, che contiene un `<locale>.md` per lingua e un `touch.json`:

```
world/places/elsenmar.loc.wiki.bdl/
  en-US.md
  it-IT.md
  touch.json
```

È esattamente la struttura di un passaggio, ed è voluto. Una pagina del mondo la leggono i lettori di ogni lingua in cui la storia viene pubblicata, quindi va tradotta, e un giorno sarà doppiata dove la storia è doppiata. Un passaggio era già la risposta a *un documento, tante lingue*, con i segni da cui lavora un traduttore, quindi una pagina lo riusa per intero invece di inventare una seconda risposta. Tutto ciò che [Passaggi e traduzioni](/it/explanation/passages-and-translations/) dice della cartella vale anche per una pagina: una lingua è un `<locale>.md` per un identificativo di lingua noto, una traduzione più vecchia della sua fonte è segnata sul suo chip di lingua, attivare una lingua dà a ogni pagina un file vuoto per quella lingua, ed eliminare una lingua propone di cancellarne le parole anche da ogni pagina.

Il progetto più semplice, un unico file `.wiki.md`, ha perso proprio su questo punto: una pagina in più lingue sarebbe stata o più file che l'app doveva accoppiare per nome, o un solo file con tutte le lingue dentro, ed entrambe le strade sarebbero state un secondo progetto per un problema già risolto.

Ciò che distingue una pagina da un passaggio è l'editor. Una pagina non ha la barra del tempo di lettura, che dà il ritmo a una scena letta ad alta voce, mentre una pagina è un posto in cui cercare le cose. Ha invece un indice accanto all'editor, perché cercare le cose è lo scopo di una pagina. E niente su una lavagna punta a una pagina: una scheda Narration non ne propone mai una.

## I dettagli di una pagina sono un file a sé

Parte di ciò che un autore sa di una pagina non è prosa: che tipo di cosa è, gli altri nomi con cui è nota, quanto conta, quando si colloca e quando ciò che dice è vero. Tutto questo si tiene in un `page.json` nella cartella della pagina, accanto alle sue lingue, e non come front matter in cima al Markdown.

Il front matter lo metterebbe in ogni file di lingua. Una pagina in quattro lingue conterrebbe allora quattro copie degli stessi fatti, un traduttore riceverebbe chiavi da tradurre che non vanno tradotte, e due copie che divergono avrebbero bisogno di una regola su quale vince. Una pagina è un documento in più lingue, e ciò che è vero in ogni lingua va scritto una volta, accanto a loro. I file di prosa restano Markdown semplice che qualsiasi editor apre.

**Le etichette sono dell'autore, non tipi forniti dall'app.** Un mondo ha le categorie di cui la sua storia ha bisogno, luoghi e fazioni in uno, navi e stelle in un altro, e un elenco fisso non andrebbe bene a nessuno. Così un'etichetta è un nome e un colore creati una volta per tutto il progetto, come l'etichetta di una issue su un servizio di hosting del codice, e una pagina la nomina con un id che non cambia mai, così rinominare un'etichetta non tocca nessuna pagina. Le etichette per ora non si traducono: un nome è il vocabolario di lavoro dell'autore, non qualcosa che vede un lettore.

## Una sezione si nomina con la sua ancora

Una pagina può essere vera a lungo mentre una sua sezione lo è per meno tempo, come un regno dentro la storia di una città. Quella sezione ha bisogno di un nome che i dettagli della pagina possano usare, e il suo titolo non va bene: il titolo si traduce, quindi *Il regno di Torygg* e *The reign of Torygg* sono la stessa sezione con due titoli diversi, e un titolo cambia ogni volta che l'autore lo riformula.

Così una sezione che ha bisogno di un nome riceve un'**ancora**, `{#the-reign}`, alla fine del titolo, e l'ancora è la stessa in ogni lingua. È testo dell'autore, scritto nel file dove un traduttore può vederlo e copiarlo, invece di una corrispondenza tenuta dall'app da qualche altra parte che potrebbe smettere di combaciare senza dire nulla. L'editor la disegna come un chip e non la mostra mai nell'anteprima, perché è un nome e non parole. Una lingua a cui manca un'ancora usata da un periodo viene segnalata in Messaggi per quella lingua, che è proprio il file che un traduttore deve correggere.

## Le figure si disegnano in una pagina e da nessun'altra parte

Un blocco recintato il cui linguaggio è `chart` o `timeline` è una **figura**: il suo corpo è JSON, e l'anteprima di una pagina del mondo lo disegna. In una nota o in un passaggio lo stesso blocco è il normale blocco di codice che sarebbe in qualunque altro visualizzatore Markdown, e Messaggi dice, sotto *Figure*, che verrebbe disegnato in una pagina del mondo.

I grafici nei passaggi metterebbero nel mezzo della storia immagini che nessun lettore disegna, perché una figura appartiene all'editor e mai al motore. I grafici nelle note semplici lascerebbero due tipi di documento che sembrano entrambi pagine del mondo, e un autore incerto su quale usare. Un'unica sede risolve entrambe le cose.

## Una figura è un preset

Un grafico sceglie un tipo, a barre, a linee, a torta o radar, e fornisce i suoi dati. Una cronologia sceglie una disposizione, un elenco, lati alterni o in orizzontale, e fornisce i suoi momenti. **Niente dell'aspetto spetta all'autore**: non c'è una chiave per un colore, una dimensione, un carattere, l'intervallo di un asse o la posizione di una legenda. È una scelta, non una prima versione a cui mancano funzioni. Una figura si legge accanto alla prosa dell'autore, nel tema scelto dal lettore, ad alto contrasto o in una modalità per la visione dei colori, e un colore scelto su un monitor in un tema non funziona altrove. Le serie usano gli stessi colori dei percorsi disegnati da una traccia, che reggono già in ognuna di queste modalità, e una legenda nomina sempre ogni serie, così nessun grafico affida il suo significato al solo colore.

Il lettore di una figura è rigoroso. Una chiave sconosciuta viene rifiutata per nome, perché un lettore che la tollerasse disegnerebbe `"lables"` come un grafico senza categorie senza dire nulla. Un numero di valori che non corrisponde alle etichette, o una torta con due serie, vengono rifiutati alla chiave, nell'anteprima e in Messaggi. Il rigore non costa nulla in futuro: una versione successiva che aggiunge una chiave alza la `version` della figura, e un'app più vecchia rifiuta prima quella.

Il `when` di una cronologia è testo, mai una data. Un mondo ha il suo calendario, *Anno 312 del Sale* o *il terzo inverno dopo l'alluvione*, e un tipo data deciderebbe al posto dell'autore quale calendario sia. Quindi i momenti si disegnano nell'ordine in cui sono scritti, e niente li riordina.

## Le figure sono statiche

Una figura è un appunto sul mondo, e i suoi numeri non cambiano durante il gioco. I numeri di un mondo che cambiano davvero, l'oro di un tesoro o la consistenza di un esercito, sono lo stato della storia, e a quello servono le [variabili di console](/it/explanation/console-variables/) e le [entità](/it/explanation/components-and-entities/). Un grafico che leggesse lo stato della storia sarebbe un secondo sistema di stato dentro una pagina.

## Una campagna non porta ancora con sé le pagine

Una pagina del mondo viene indicizzata, trovata da Trova nel progetto, rinominata insieme ai suoi riferimenti e portata da un'esportazione del progetto. **Il compilatore la salta**: una campagna compilata non contiene pagine, e nemmeno le immagini che mostra solo una pagina. Un wiki che il giocatore legge durante il gioco dovrebbe decidere se una pagina si sblocca con la storia, come ci si muove tra le pagine e con cosa le disegna un lettore, e questo è un cambiamento del formato della campagna da fare di proposito, non di passaggio.

## Vedi anche

- [Come scrivere una pagina del mondo](/it/how-to/write-a-world-page/): crea una pagina, orientati al suo interno e costruisci un grafico o una cronologia.
- [Grafici e cronologie](/it/reference/charts-and-timelines/): ogni chiave dei due formati di figura, e cosa viene rifiutato.
- [File del progetto e cartella .ripple](/it/reference/project-files/): la cartella su disco.
- [Come aggiungere, disattivare o cambiare le lingue di un progetto](/it/how-to/manage-languages/): cosa fa a ogni pagina un cambio di lingua.
