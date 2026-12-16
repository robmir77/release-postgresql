# Emendamenti - Gestione Documenti

## Operazioni sui Documenti

Il `ChkEmendamentoDocumentService` gestisce tutte le operazioni sui documenti:

**uploadDocumentoPrincipaleEmendamento()**: Carica il documento principale dell'emendamento
- Carica su SharePoint
- Registra nel registro documenti
- Collega all'emendamento

**downloadAllegatoEmendamento()**: Scarica allegati specifici
- Recupera da SharePoint o URBI
- Gestisce firme P7M

**getEmendamentoFile()**: Recupera il file principale dell'emendamento
- Dà priorità al protocollato rispetto all'originale
- Gestisce diversi stati appropriatamente

**downloadEmendamentoByIdEmendamento()**: Scarica in base allo stato dell'emendamento
- EMEND/DAFIRM/RIGETT: Restituisce documento protocollato
- BOZZA/INVIATA/INCARIC: Restituisce documento originale
- Ripiega su SharePoint se URBI fallisce

## Flag Documenti

**flDocDefinitivo**: Flag che indica il documento è definitivo
- Impostato a YES quando l'emendamento raggiunge lo stato DAFIRM o EMEND
- Usato per determinare quale documento scaricare

## Integrazione URBI

Il sistema si integra con URBI per la protocollazione dei documenti:

- **UrbiTipoDocEnum.EMENDAMENTO**: Tipo documento per emendamenti
- **UrbiTipoSezioneProtocolloEnum.PARTENZA**: Sezione protocollo per documenti in uscita

Il metodo `buildUrbiProtocolloFilter()` costruisce il filtro per le query URBI.

**Logica di Protocollazione:**
- **Richiesta di variazione** (`invioRichiestaVariazione`, `submitVariazioni`): protocollazione **DISABILITATA** durante il passaggio da BOZZA a INVIATA
- **Salvataggio emendamento** (`salvaEmendamento`): protocollazione solo se `fl_richiede_protocollo = YES` e `fl_richiede_emendamento = NO`
- **Passaggio in EMEND** (`protocollaSeConfigurato`): protocollazione per tipi con `fl_richiede_protocollo = YES` e `fl_richiede_emendamento = YES`, con controllo per evitare duplicati

## Gestione P7M

Il sistema gestisce documenti firmati digitalmente (formato P7M):
- `getP7mPerAnteprima()`: Estrae il contenuto dal P7M per l'anteprima
- La validazione della firma è gestita da `SignatureService`

## Tipi di Documenti

### Documenti Principali
- Documento principale dell'emendamento (PDF)
- Documento protocollato (dopo URBI)

### Allegati Richiesti
- Visura Camerale
- Certificato CF / Partita IVA
- Decreto Rappresentante Legale
- Verbale di nomina
- Rinuncia Partner Uscente
- Nuova Ripartizione Budget
- Ripartizione KA2
- Allegati Forza Maggiore
- Mandate
- Presentazione del nuovo partner
- Ripartizione attività (KA2)

## Archiviazione

### SharePoint
- Archiviazione documenti originali
- Archiviazione documenti protocollati
- Condivisione tra sistemi

### URBI
- Protocollazione documenti ufficiali
- Recupero documenti protocollati
- Gestione firme digitali
