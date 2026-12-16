# Emendamenti - Modello Dati

## Entità Core

### OpsPrgEmeEmendamento
Entità principale che rappresenta un emendamento.

**Campi Chiave:**
- `id` (UUID) - Chiave primaria
- `idChkIst` (UUID) - Riferimento all'istanza checklist
- `cdProjectCode` (String) - Codice progetto
- `tsDataRichiesta` (LocalDateTime) - Timestamp della richiesta
- `idUtenteRichiesta` (UUID) - Utente richiedente
- `idRuoloRichiesta` (UUID) - Ruolo richiedente
- `idTipoEmendamento` (UUID) - Tipo di emendamento
- `idEuProgramme` (UUID) - ID programma europeo
- `pgProgressivoAnnoEmendamento` (Integer) - Numero progressivo per anno
- `flHasEmendamentiRelati` (FlagType) - Ha emendamenti correlati
- `flRichiedeAllegatiDestinatario` (FlagType) - Richiede allegati destinatario
- `idUtenteInCarico` (UUID) - Ufficiale AN in carica
- `tsDataPresaInCarico` (LocalDateTime) - Timestamp presa in carico

### OpsChkIst
Entità istanza generica per checklist ed emendamenti. Questa tabella implementa il pattern di **specializzazione polimorfica** attraverso il campo `id_tipo`.

**Architettura di Specializzazione:**

La tabella `ops_chk_ist` funge da tabella base polimorfica che può essere specializzata in tre tipi distinti:

1. **EMENDAMENTO**: Rappresenta una richiesta di variazione/emendamento
   - Relazione 1-1 con `OpsPrgEmeEmendamento` (shared primary key)
   - Contiene i valori delle variazioni EME_RV_* in `ops_chk_ist_valore`
   - Workflow: BOZZA → INVIATA → INCARIC → IN_INTEGRAZIONE → DAFIRM/EMEND/RIGETT

2. **CHECKLIST**: Rappresenta una checklist di valutazione
   - Relazione 1-1 con `OpsChkIstChecklist`
   - Contiene i valori dei controlli EME_CHK_* in `ops_chk_ist_valore`
   - Workflow: IN_COMPILAZIONE → COMPLETATA
   - Sempre collegata a un emendamento (id_entita_riferimento)

3. **RIP**: Rappresenta un Report Intermedio
   - Usata per i report intermedi dei progetti
   - Workflow specifico per report

**Relazioni di Specializzazione:**

```
ops_chk_ist (id_tipo = EMENDAMENTO)
    ↓ 1-1 (shared PK)
ops_prg_eme_emendamento (id_chk_ist = ops_chk_ist.id)

ops_chk_ist (id_tipo = CHECKLIST)
    ↓ 1-1
ops_chk_ist_checklist (id_chk_ist = ops_chk_ist.id)
    ↓ N-1
ops_chk_ist_valore (valori EME_CHK_*)

ops_chk_ist (id_tipo = EMENDAMENTO)
    ↓ N-1
ops_chk_ist_valore (valori EME_RV_*)
```

**Campi Chiave:**
- `id` (UUID) - Chiave primaria
- `id_tipo` (UUID) - Tipo istanza (FK verso ops_chk_mtd_tipo: EMENDAMENTO, CHECKLIST, RIP)
- `idEntita` (UUID) - Riferimento entità generica (UUID progetto per emendamenti, UUID emendamento per checklist)
- `cdProjectCode` (String) - Codice progetto
- `cdKa` (String) - Key Action
- `cdRound` (String) - Round
- `cdSettore` (String) - Settore
- `yrCall` (Integer) - Anno call
- `id_stato_corrente` (UUID) - Stato corrente (FK verso ops_chk_mtd_stato)
- `flAnnullata` (FlagType) - Flag annullata
- `ntNote` (String) - Note
- `tsCreazione` (LocalDateTime) - Timestamp creazione
- `tsUltimoAggiornamento` (LocalDateTime) - Timestamp ultimo aggiornamento

### OpsChkIstChecklist
Istanza checklist collegata a un emendamento.

**Campi Chiave:**
- `id` (UUID) - Chiave primaria
- `idChkIst` (UUID) - Riferimento all'istanza padre
- `idEntitaRiferimento` (UUID) - Entità di riferimento (ID emendamento)
- `cdProjectCode` (String) - Codice progetto

### OpsChkIstValore
Istanze di valori di campo per checklist e variazioni.

**Campi Chiave:**
- `id` (UUID) - Chiave primaria
- `idIst` (UUID) - Riferimento istanza
- `idCampo` (UUID) - Riferimento metadati campo
- `nrIndiceSezione` (Integer) - Indice sezione (per sezioni duplicate)
- `vlValore` (String) - Valore corrente
- `vlValoreIniziale` (String) - Valore iniziale
- `esitoAn` (ChkEsitoAnType) - Esito valutazione AN
- `noteAn` (String) - Note valutazione AN
- `flDaConfermare` (FlagType) - Flag da confermare
- `flDaVisualizzare` (FlagType) - Flag da visualizzare
- `flMinorChange` (FlagType) - Flag modifica minore

### OpsChkIstPropagazione
Target di propagazione per emendamenti multi-progetto.

**Campi Chiave:**
- `id` (UUID) - Chiave primaria
- `idChkIst` (UUID) - Riferimento istanza
- `cdProjectCodePropagato` (String) - Codice progetto target
- `flAccettata` (FlagType) - Flag accettata

## Tabelle Metadati

### OpsChkMtdGruppo
Metadati di gruppo/categoria per le variazioni.

**Campi Chiave:**
- `id` (UUID) - Chiave primaria
- `cdGruppo` (String) - Codice gruppo
- `dlGruppo` (String) - Descrizione gruppo
- `nrOrdine` (Integer) - Ordine
- `flPropagabileMultiProgetto` (FlagType) - Propagabile multi-progetto
- `ntHtmlInfo` (String) - Testo info HTML

### OpsChkMtdSezione
Metadati sezione all'interno dei gruppi.

**Campi Chiave:**
- `id` (UUID) - Chiave primaria
- `idGruppo` (UUID) - Riferimento gruppo
- `cdSezione` (String) - Codice sezione
- `dlDescrizione` (String) - Descrizione
- `nrOrdine` (Integer) - Ordine
- `flAttiva` (FlagType) - Flag attiva
- `flMinorChange` (FlagType) - Flag modifica minore
- `flRichiedeEmendamento` (FlagType) - Flag richiede emendamento
- `flDuplicabile` (FlagType) - Flag duplicabile
- `dtInizioValidita` (LocalDateTime) - Inizio validità
- `dtFineValidita` (LocalDateTime) - Fine validità

### OpsChkMtdCampo
Metadati campo all'interno delle sezioni.

**Campi Chiave:**
- `id` (UUID) - Chiave primaria
- `idSezione` (UUID) - Riferimento sezione
- `cdCampo` (String) - Codice campo
- `dlLabel` (String) - Etichetta
- `nrOrdine` (Integer) - Ordine
- `tpDato` (String) - Tipo dato (SELECT_QUERY, TEXT, DATE, BOOLEAN, ecc.)
- `flObbligatorio` (FlagType) - Flag obbligatorio
- `dsQuerySql` (String) - Query SQL per tipi SELECT_QUERY
- `dtInizioValidita` (LocalDateTime) - Inizio validità
- `dtFineValidita` (LocalDateTime) - Fine validità

### OpsChkMtdCampoRule
Regole di validazione per i campi.

**Campi Chiave:**
- `id` (UUID) - Chiave primaria
- `idCampo` (UUID) - Riferimento campo
- `cdRegola` (String) - Codice regola
- `dsCondizioneSql` (String) - Condizione SQL
- `nrPriorita` (Integer) - Priorità
- `tpRisultato` (String) - Tipo risultato (VALIDAZIONE, ALERT, CALCOLO)
- `dsMessaggioErrore` (String) - Messaggio di errore

### OpsChkMtdCampoCalcolo
Definizioni di campi calcolati.

**Campi Chiave:**
- `id` (UUID) - Chiave primaria
- `idCampoCalcolato` (UUID) - Riferimento campo calcolato
- `dsFormulaSql` (String) - Formula SQL

### OpsChkMtdStato
Metadati stato per il workflow.

**Campi Chiave:**
- `id` (UUID) - Chiave primaria
- `cdStato` (String) - Codice stato
- `dlDescrizioneStato` (String) - Descrizione
- `flStatoChiusura` (FlagType) - Flag stato di chiusura
- `flStatoIniziale` (FlagType) - Flag stato iniziale

---

**Nota**: Per le configurazioni SQL complete delle tabelle metadati (ops_chk_mtd_gruppo, ops_chk_mtd_sezione, ops_chk_mtd_campo), fare riferimento al file **09-Emendamenti-Configurazioni.md**.
