# Emendamenti - Validazione e Sicurezza

## Validazione dei Campi

Il sistema utilizza regole di validazione basate su metadati:

### Tipi di Regola

- **VALIDAZIONE**: Validazione standard con messaggio di errore
- **ALERT**: Avviso senza blocco
- **CALCOLO**: Calcolo automatico

### Valutazione delle Regole

Il `ChkRulesEvaluationService` valuta le regole in base a:
- Metadati del campo (`OpsChkMtdCampoRule`)
- Valori correnti dei campi
- Condizioni SQL con parametri
- Priorità (le regole con priorità più alta hanno la precedenza)

### Validazione Cross-Campo

Le regole possono fare riferimento ad altri campi usando la sintassi placeholder:
- `:campoCode` riferisce il valore di un altro campo
- Le query SQL sono parametrizzate con i valori correnti

### Campi Obbligatori Dinamici

I campi possono diventare obbligatori in base alla valutazione delle regole:
- Il flag `flObbligatorio` può essere impostato dinamicamente dalle regole
- Il `tpDato` può essere modificato (es. da TEXT a HIDDEN_TEXT)

### Campi Calcolati

I campi calcolati sono definiti in `OpsChkMtdCampoCalcolo`:
- La formula SQL definisce il calcolo
- Calcolati automaticamente e non modificabili
- Identificati dal controllo `isCampoCalcolato()`

## Controllo degli Accessi

### Accesso Basato sui Ruoli

Il sistema utilizza il controllo degli accessi basato sui ruoli:

**Ruoli Organizzazione:**
- Possono creare e modificare emendamenti in stato BOZZA
- Possono inviare emendamenti (transizione a INVIATA)
- Possono rispondere alle richieste di integrazione

**Ruoli Ufficiale AN:**
- ROLE_OFF_AN: Ufficiale AN generale
- ROLE_OFF_AN_PRJ: Ufficiale AN per progetti specifici
- Possono prendere in carico gli emendamenti
- Possono valutare gli emendamenti
- Possono inviare richieste di integrazione
- Possono accettare/rifiutare gli emendamenti

**Ruoli Admin:**
- ROLE_ADMIN_INDIRE: Admin con accesso indiretto
- Ha accesso più ampio ai progetti per la propagazione

### Visibilità dei Progetti

La visibilità dei progetti è controllata attraverso:
- Tabella `ops_lgn_visibilita_utenti_progetti`
- Appartenenza all'organizzazione
- Assegnazioni di settore
- Per gli ufficiali AN, filtraggio basato sul settore

### Controlli di Editabilità

Il metodo `isEditabile()` determina se un'istanza è modificabile:
- Restituisce false se lo stato è uno stato di chiusura (`flStatoChiusura = YES`)
- Restituisce false se già valutata
- Restituisce false se non nello stato appropriato

## Sicurezza

### Validazione degli Input

Il sistema implementa validazione rigorosa degli input:
- Validazione lato server per tutti i dati
- Sanitizzazione dei parametri SQL
- Controllo dei tipi di dati
- Verifica dei formati (date, UUID, ecc.)

### Tracciamento delle Operazioni

Il sistema traccia tutte le operazioni critiche:
- Tracciamento utente (idUtenteCreazione, idUtenteAggiornamento)
- Tracciamento storia degli stati
- Timestamp per tutte le operazioni

### Gestione delle Transazioni

Le operazioni critiche sono gestite in transazioni:
- Transazioni ACID per integrità dati
- Rollback in caso di errore
- Gestione concorrenza ottimistica
