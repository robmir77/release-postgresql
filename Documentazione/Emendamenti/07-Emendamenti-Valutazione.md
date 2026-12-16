# Emendamenti - Valutazione e Checklist

## Processo di Valutazione

Il `ChkValutazioniService` gestisce la valutazione degli emendamenti da parte degli ufficiali AN:

**getValutazioni()**: Recupera i dati di valutazione
- Carica i valori della checklist
- Filtra per flag di conferma e visualizzazione
- Risolve i valori visivi per i campi SELECT_QUERY
- Determina i progetti propagabili (inibisce per BILAT_FIRMA_DG)
- Restituisce il modello di valutazione con i valori dei campi

**saveValutazione()**: Salva le valutazioni dei campi individuali
- Aggiorna esitoAn (risultato valutazione)
- Gestisce la logica delle modifiche minori (imposta automaticamente a PRESA_VISIONE)
- Gestisce i campi non confermabili (imposta automaticamente a PRESA_VISIONE se CONFIRMATA)

**confermaValutazioni()**: Conferma tutte le valutazioni
- Valida che tutti i campi obbligatori EME_RV_* siano confermati
- Aggiorna i valori dei campi con i risultati della valutazione
- Transita la checklist allo stato COMPLETATA

## Risultati della Valutazione

| Risultato | Descrizione |
|--------|-------------|
| CONFERMATA | Confermata dall'AN |
| RIGETTATA | Rifiutata dall'AN |
| PRESA_VISIONE | Presa visione (per modifiche minori o campi non confermabili) |

## Logica di Editabilità

I campi sono modificabili in base a:
- Lo stato deve essere IN_COMPILAZIONE
- Il campo non deve avere già un risultato di valutazione
- Il campo deve essere un campo (non un item checklist)

## Checklist di Valutazione

### Creazione Checklist

La checklist viene creata automaticamente quando un emendamento raggiunge lo stato di valutazione (INCARIC).

### Workflow Checklist

```
IN_COMPILAZIONE (In Compilazione)
    ↓
COMPLETATA (Completata)
```

### Struttura Checklist

La checklist è organizzata in:
- **Gruppi** (es. EME_CHK_FORM, EME_CHK_ALLEGATI, EME_CHK_FIN)
- **Sezioni** (es. EME_CHK_FORM_COMPLETEZZA, EME_CHK_FORM_FIRMA)
- **Campi** (es. EME_CHK_FORM_COMPLETEZZA_REQ, EME_CHK_FORM_FIRMA_VALIDA)

### Tipi di Controlli Checklist

- **Controlli Formali**: Verifica completezza e correttezza formale
- **Controlli Documentali**: Verifica allegati e firme digitali
- **Controlli Finanziari**: Verifica impatti budget e finanziari
- **Controlli Organizzativi**: Verifica dati organizzazione e partner
- **Controlli Criticità**: Segnalazione criticità istruttorie

### Flag Speciali

- **flMinorChange**: Indica una modifica minore (automaticamente PRESA_VISIONE)
- **flDaConfermare**: Indica se il campo deve essere confermato
- **flDaVisualizzare**: Indica se il campo deve essere visualizzato
- **flAbilitaReject**: Indica se il campo può essere rifiutato
