# Emendamenti - Integrazioni e Richieste

## Richieste di Integrazione

### Tipi di Richiesta

Il sistema supporta tre tipi di richieste di integrazione:

1. **VAR_TIPO_RICHIESTA** (Prima Richiesta)
2. **VAR_TIPO_SOLLECITO** (Primo Sollecito)
3. **VAR_TIPO_ULTIMATUM** (Secondo Sollecito)

### Logica delle Richieste

Il `ChkEmendamentoIntegrazioneService` gestisce le richieste di integrazione:

**determinaTipoRichiesta()**: Determina il tipo appropriato di richiesta
- Controlla l'ultima richiesta chiusa nel ciclo
- Restituisce il prossimo tipo nella sequenza (RICHIESTA → SOLLECITO → ULTIMATUM)
- Lancia errore se tutti i tipi sono stati inviati

**inviaRichiesta()**: Invia una richiesta di integrazione
- Valida lo stato dell'emendamento (deve essere INCARIC o IN_INTEGRAZIONE)
- Per VAR_TIPO_RICHIESTA, valida che la valutazione della checklist sia negativa con motivazione
- Crea il record della richiesta in `OpsPicRegistroRichieste`
- Genera la comunicazione
- Crea gli slot allegati richiesti
- Genera PDF tramite JasperReports
- Carica su SharePoint
- Invia notifica email

**getRichiesteByIdEmendamento()**: Recupera le richieste di integrazione con filtraggio
- Supporta il filtraggio per tipo, intervallo date, stato e utente

### Documenti Richiesti

Il sistema può richiedere documenti specifici dall'organizzazione:

| Codice Documento | Etichetta |
|---------------|-------|
| VAR_DOC_VISURA_CAM | Visura Camerale |
| VAR_DOC_CERT_CF_PIVA | Certificato CF / Partita IVA |
| VAR_DOC_DECRETO_RL | Decreto Rappresentante Legale |
| VAR_DOC_VERB_NOMINA | Verbale di nomina |
| VAR_DOC_RINUNCIA_PAR | Rinuncia Partner Uscente |
| VAR_DOC_RIPART_BUD | Nuova Ripartizione Budget |
| VAR_DOC_RIPART_KA2 | Ripartizione KA2 |
| VAR_DOC_FORZA_MAGG | Allegati Forza Maggiore |
| VAR_DOC_MANDATE | Allegare mandate |
| VAR_DOC_PRES_NV_PART | Presentazione del nuovo partner |
| VAR_DOC_RIPART_ATT | Ripartizione attività (KA2) |

## Punti di Integrazione

### Integrazione PMM/BM

Il sistema si integra con PMM/BM per:
- Recupero dati progetto
- Recupero dati organizzazione
- Recupero dati partner
- Recupero dati budget

### Integrazione URBI

Il sistema si integra con URBI per:
- Protocollazione dei documenti
- Recupero documenti protocollati
- Gestione firme digitali

**Tipi Documento URBI:**
- `UrbiTipoDocEnum.EMENDAMENTO`: Tipo documento per emendamenti
- `UrbiTipoSezioneProtocolloEnum.PARTENZA`: Sezione protocollo per documenti in uscita

Il metodo `buildUrbiProtocolloFilter()` costruisce il filtro per le query URBI.

**Logica di Protocollazione:**
- **Richiesta di variazione** (`invioRichiestaVariazione`, `submitVariazioni`): protocollazione **DISABILITATA** durante il passaggio da BOZZA a INVIATA
- **Salvataggio emendamento** (`salvaEmendamento`): protocollazione solo se `fl_richiede_protocollo = YES` e `fl_richiede_emendamento = NO`
- **Passaggio in EMEND** (`protocollaSeConfigurato`): protocollazione per tipi con `fl_richiede_protocollo = YES` e `fl_richiede_emendamento = YES`, con controllo per evitare duplicati

### Integrazione SharePoint

Il sistema utilizza SharePoint per:
- Archiviazione documenti
- Gestione allegati
- Condivisione documenti tra sistemi

### Integrazione Email

Il sistema invia notifiche email per:
- Conferma invio emendamento
- Richiesta integrazione
- Sollecito integrazione
- Ultimatum
- Conferma approvazione/rifiuto

Gestite da `MailService`.
