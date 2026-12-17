# EMENDAMENTI

Questo documento descrive lo sviluppo e la gestione delle Variazioni ed Emendamenti nel progetto Erasmus, basato sull'implementazione effettiva nel sistema e sui requisiti funzionali definiti.

## Panoramica

Le Variazioni e gli Emendamenti rappresentano due fasi logiche dello stesso oggetto applicativo, gestito tramite un'unica struttura dati e identificato da un unico identificativo persistente.

### Distinzione Funzionale

- **Richiesta di Variazione**: Identifica l'oggetto nella fase di compilazione e invio da parte del Beneficiario (stati BOZZA, INVIATA)
- **Emendamento**: Identifica lo stesso oggetto una volta presa in carico dall'Agenzia Nazionale ed entrato nel processo istruttorio (stati IN_VALUTAZIONE, IN_INTEGRAZIONE, ACCETTATO, RIFIUTATO, EMESSO)

Il passaggio da Variazione a Emendamento è determinato esclusivamente dal cambio di stato dell'oggetto e non comporta la creazione di una nuova entità né la duplicazione dei dati.

### Principi Fondamentali

1. **Oggetto applicativo unico**: Variazione ed Emendamento condividono lo stesso identificativo per l'intero ciclo di vita
2. **Separazione configurazione/istanze**: Metadati configurabili vs istanze operative runtime
3. **Storicizzazione completa**: Tutti gli stati e le modifiche sono tracciati
4. **Centralità del Progetto**: Ogni richiesta è sempre associata ad almeno un Progetto
5. **myErasmus come sistema di controllo**: Non modifica direttamente i dati EU, ma gestisce validazione e formalizzazione

## Architettura del Sistema

### Componenti Principali

Il sistema degli emendamenti è organizzato nei seguenti servizi:

- **ChkEmendamentoApplicationService**: Gestione dei progressivi e numerazione
- **ChkEmendamentoCreationService**: Creazione di nuove istanze di emendamento
- **ChkEmendamentoWorkflowService**: Gestione del workflow e delle transizioni di stato
- **ChkEmendamentoQueryService**: Query, ricerca e filtraggio degli emendamenti
- **ChkEmendamentoDocumentService**: Gestione documenti, upload/download, protocollo URBI
- **ChkEmendamentoIntegrazioneService**: Gestione richieste di integrazione, solleciti e ultimatum

### Entità Principali

- **OpsPrgEmeEmendamento**: Entità principale che rappresenta l'emendamento
- **OpsChkIst**: Istanza di checklist associata all'emendamento
- **OpsChkMtdTipo**: Tipo di emendamento
- **OpsChkMtdStato**: Stato dell'emendamento

## Tipi di Emendamenti

Il sistema supporta i seguenti tipi di emendamenti (enum `ChkEmendamentoType`):

1. **UNILAT_PV_BONARIA**: Visione bonaria unilaterale
2. **BILAT_FIRMA_DG**: Firma bilaterale DG
3. **UNILAT_PV_COORD**: Visione coordinata unilaterale
4. **IMPORTATO**: Emendamento importato da sistemi esterni

### Forzatura Automatica a UNILAT_PV_BONARIA

Il sistema implementa una logica speciale nel metodo `ChkTipoService.resolveTipoChk()`:

Il tipo viene forzato automaticamente a UNILAT_PV_BONARIA (presa visione bonaria) in due casi:

1. **Stato PMM non permesso per emendamenti**: Se lo stato del progetto non è uno degli stati in cui sono permessi gli emendamenti
2. **Convenzione non controfirmata**: Se il progetto non ha una convenzione controfirmata (stati CFE, PRO, CON)

Questo perché:
- Gli emendamenti (unilaterale/bilaterale) sono permessi solo per stati specifici di esecuzione del progetto
- Se il progetto non ha convenzione controfirmata, la variazione viene gestita con comunicazione bonaria, non serve emendamento

**Stati PMM in cui sono permessi gli emendamenti**:
- PROJECT_ONGOING - Project ongoing
- FINAL_REPORT_AWAITING_SUBMISSION - Final report - awaiting submission
- FINAL_REPORT_ASSESSING - Final report - assessing
- FINAL_REPORT_ASSESSMENT_COMPLETE - Final report - assessment complete
- FINAL_REPORT_BALANCE_PAYMENT_RESOLVED - Final report - balance payment resolved

Per tutti gli altri stati, il tipo viene forzato a UNILAT_PV_BONARIA.

**Metodi di supporto in ChkTipoService**:
- `isProgettoInStatoNonModificabile(projectCode)`: Verifica se lo stato del progetto è uno degli stati di rigetto o FINALIZED
- `isProgettoFinanziato(projectCode)`: Verifica se il progetto è finanziato/pagato (stato FINALIZED)
- `isStatoEmendamentoPermesso(projectCode)`: Verifica se lo stato PMM è uno degli stati in cui sono permessi gli emendamenti
- `getStatoPMM(projectCode)`: Recupera lo stato PMM del progetto
- `hasConvenzioneControfirmata(projectCode)`: Verifica se il progetto ha una convenzione controfirmata
- `getStatoConvenzione(projectCode)`: Recupera lo stato della convenzione del progetto
- `findByCdTipo(cdTipo)`: Trova un tipo per codice

### Verifica Convenzione Controfirmata

Il sistema verifica se il progetto ha una convenzione controfirmata interrogando la tabella `ops_prg_cnt_accordi_convenzioni`.

**Logica di verifica** (implementata in `ChkTipoService.hasConvenzioneControfirmata()`):
1. Recupera il progetto tramite `projectCode`
2. Cerca record in `ops_prg_cnt_accordi_convenzioni` per `id_progetto`
3. Se record non trovato → progetto non ha convenzione
4. Se record trovato → verifica campo `cd_stato`
5. Se `cd_stato` è CFE, PRO o CON → convenzione controfirmata

**Stati convenzione** (enum `ConvenzioneStatoType`):
- GEN - Generato convenzione
- QUE - Convenzione in coda per la pubblicazione
- ERR - Errore pubblicazione
- PUB - Pubblicato convenzione
- RES - Respinta da Beneficiario per fidejusione
- RIA - Riattivata nuova convenzione
- CFE - Conforme convenzione (controfirmata)
- PRO - Protocollato convenzione (controfirmata)
- CON - Confermato convenzione in un decreto (controfirmata)
- INV - Non utilizzato

**Metodo `isControfirmata()`**:
Restituisce `true` solo per gli stati CFE, PRO e CON.

## Workflow degli Stati

### Stati dell'Emendamento (enum `ChkStatoType`)

Il sistema gestisce gli stati come parte integrante del ciclo di vita dell'oggetto applicativo unico, che assume il ruolo funzionale di Richiesta di Variazione o di Emendamento in funzione dello stato.

1. **BOZZA**: Richiesta di Variazione in fase di compilazione
   - Contenuta in un Registro di Variazioni
   - Modificabile dal Beneficiario
   - Non visibile all'Agenzia Nazionale
   - Non applicabili checklist né workflow istruttori

2. **INVIATA**: Richiesta di Variazione trasmessa all'Agenzia Nazionale
   - Registro bloccato
   - Dati non più modificabili dal Beneficiario
   - In attesa di presa in carico
   - Non ancora attivo il processo istruttorio

3. **IN_VALUTAZIONE** (INCARIC): Emendamento preso in carico dall'AN
   - Entra nel workflow istruttorio
   - Associabile a checklist di valutazione
   - In carico a un utente AN
   - Non più modificabile dal Beneficiario

4. **IN_INTEGRAZIONE**: Emendamento richiede integrazioni
   - Beneficiario può aggiornare solo dati oggetto di integrazione
   - Non consentito inserire nuove variazioni
   - Checklist resta in stato IN_COMPILAZIONE

5. **DAFIRM**: Emendamento pronto per la firma
   - Checklist completata e congelata
   - Emendamento idoneo all'emissione
   - Non consentite ulteriori modifiche

6. **RIGETT** (RIFIUTATO): Emendamento rifiutato
   - Istruttoria conclusa con esito negativo
   - Chiuso definitivamente
   - Checklist completata e consultabile
   - Inviata comunicazione formale al Beneficiario

7. **EMEND** (EMESSO): Emendamento formalizzato
   - Documento firmato secondo tipologia prevista
   - Protocollazione avvenuta
   - Parte integrante del fascicolo procedurale

### Transizioni di Stato

#### Workflow Standard
```
INVIATA → INCARIC → DAFIRM → EMEND
          ↘ RIGETT
```

#### Workflow per UNILAT_PV_BONARIA
```
INVIATA → INCARIC → EMEND
          ↘ RIGETT
```

### Stati del Registro Variazioni

Il Registro Variazioni è un contenitore logico interno al sistema per le Richieste di Variazione in stato BOZZA.

- **BOZZA**: Registro attivo, contenente variazioni modificabili
- **INVIATA**: Registro bloccato, variazioni inviate all'AN

Per ciascun Progetto può esistere al massimo un Registro Variazioni in stato BOZZA. L'accesso alla funzionalità di compilazione avviene sempre a partire dal Progetto (projectCode) e non richiede la conoscenza preventiva dell'identificativo del Registro.

### Regole di Transizione

- **Presa in carico (INVIATA → INCARIC)**:
  - Solo officer AN (ROLE_OFF_AN_PRJ)
  - Assegna l'utente corrente come responsabile
  - Registra timestamp di presa in carico

- **Cambio stato generico**:
  - INCARIC può passare a DAFIRM o RIGETT
  - DAFIRM può passare a EMEND
  - Per UNILAT_PV_BONARIA: INCARIC può passare direttamente a EMEND

- **Numerazione**:
  - Assegnata automaticamente al passaggio a DAFIRM o EMEND
  - Composta da: Anno corrente + Progressivo annuale per project code
  - Gestita da `ChkEmendamentoApplicationService.nextProgressivo()`
  - Utilizza il progressivo per progetto già assegnato da myErasmus al momento della finalizzazione dell'emendamento

### Recupero Numero Emendamento per Firma DG

Per gli emendamenti di tipo **BILAT_FIRMA_DG**, è disponibile un'API per recuperare il numero di emendamento on-demand:

**Endpoint**: `GET /api/emendamenti/numero-emendamento/{idEmendamento}`

**Response DTO**: `NumeroEmendamentoResponseDTO`
```json
{
  "numeroEmendamento": 2,
  "motivo": "Pregresso - file esistente su PMM con pattern emendamento_2_convenzione_XXXXX"
}
```

**Logica di recupero** (implementata in `ChkVariazioniService.getNumeroEmendamentoFirmaDG()`):
1. **Stato EMEND/DAFIRM con numero**: Se l'emendamento è in stato EMEND o DAFIRM e ha già un progressivo → restituisce il numero corrente
2. **Controllo myErasmus**: Se l'emendamento ha già un progressivo assegnato (`pgProgressivoAnnoEmendamento`) → restituisce il numero con motivo "Non eseguo la verifica su PMM: myErasmus ha già una numerazione per il project code {projectCode}"
3. **Controllo PMM (API con fallback DB)**: Se non c'è numerazione su myErasmus, verifica pregressi su PMM
   - Prima prova l'API PMM: `GET /eac/data/1.0.0/pmm-project-tasks?filterField=project_code&filterValue={projectCode}`
   - Filtra per `TASK_NAME = 'SELCON_COMPLETE_AMND'` e `OUTCOME = 'accept'`
   - Estrae il numero di versione dal `TASK_TITLE` usando il pattern `[ v{numero} ]` (es. "Create change or amendment - [ v4 ]")
   - Conta le righe che soddisfano la condizione
   - Calcola il progressivo PMM come `max(maxVersion, rowCount)` dove:
     - `maxVersion` è il massimo VX estratto dai task_title
     - `rowCount` è il numero di righe che soddisfano la condizione
   - Se l'API va in timeout o non è raggiungibile → fallback al DB locale (tabella `eu_pmm_project_tasks`); se l'API risponde senza task corrispondenti non si usa il DB
   - I task name PMM sono centralizzati nell'enum `PmmTaskNameType` (`it.csi.eoperationsBE.enums`)
   - **Se trova pregressi PMM**: il numero suggerito è `max(pmmProgressivo, maxMyErasmus) + 1`, dove `maxMyErasmus` è il massimo `pg_progressivo_anno_emendamento` già presente su myErasmus per il project code. Il motivo distingue i casi:
     - Se `maxMyErasmus > pmmProgressivo`: "Trovati {rowCount} task SELCON_COMPLETE_AMND in stato accept su PMM ({fonte}), ma myErasmus ha numerazioni fino al progressivo {maxMyErasmus} → si usa la numerazione myErasmus dal progressivo {n}"
     - Altrimenti: "Trovati {rowCount} task SELCON_COMPLETE_AMND in stato accept su PMM ({fonte}), il più recente è il numero {maxVersion}" (o senza la seconda parte se `rowCount` è il valore usato)
4. **Nessun pregresso PMM**: Se PMM non ha task corrispondenti, il numero è `maxMyErasmus + 1` con motivo composto:
   - Parte PMM: "L'API PMM non ha trovato nessun task SELCON_COMPLETE_AMND in stato accept per il project code {projectCode}" (se l'API è raggiungibile) oppure "PMM non raggiungibile e nessun task SELCON_COMPLETE_AMND in stato accept trovato per il project code {projectCode}"
   - Parte myErasmus: "myErasmus ha numerazioni fino al progressivo {maxMyErasmus} → si usa la numerazione myErasmus dal progressivo {n}" oppure "myErasmus non ha numerazioni per questo project code → si parte da 1"

**Uso Frontend**:
- Il bottone deve apparire solo per emendamenti di tipo BILAT_FIRMA_DG
- Al click, chiamare l'API con l'`idEmendamento`
- L'API restituisce un DTO con `numeroEmendamento` e `motivo` per spiegare come è stato calcolato il numero

- **Convenzione Naming PDF**:
  - Per emendamenti numerati (Firmati DG): `emendamento_{progressivo}_{project_Code}_{ID_MYERASMUS}.pdf`
  - Per emendamenti non numerati (protocollati direttamente su URBI): `emendamento_{project_Code}_{ID_MYERASMUS}.pdf`
  - Per file protocollati recuperati da URBI:
    - Per Firma DG (numerato): `prtc_emendamento_{progressivo}_{project_Code}_{ID_MYERASMUS}_{suffisso_originale}.pdf`
    - Per altri tipi (non numerati): `prtc_emendamento_{project_Code}_{ID_MYERASMUS}_{suffisso_originale}.pdf`
  - Il suffisso viene mantenuto dal nome originale del file recuperato da URBI (dopo aver rimosso l'estensione .p7M)
  - Il prefisso `prtc_` identifica i file protocollati
  - Il processo di firma mantiene il nome del file invariato (aggiungendo solo .p7m)
  - Il nome del file contiene tutte le informazioni necessarie per identificare numero emendamento, progetto e ID myErasmus
  - Permette il recupero del documento protocollato e firmato da URBI partendo dal nome del file

## Flusso di Compilazione e Validazione

### Struttura Dati

Il sistema gestisce due istanze distinte di `OpsChkIst` per ogni emendamento:

1. **Istanza EMENDAMENTO** (`OpsPrgEmeEmendamento → OpsChkIst` di tipo EMENDAMENTO)
   - Contiene i valori `EME_RV_*` compilati dal RL (Richiedente/Logistics)
   - Rappresenta la richiesta di variazione con i dati proposti

2. **Istanza CHECKLIST** (`OpsChkIstChecklist → OpsChkIst` di tipo CHECKLIST)
   - Contiene i valori `EME_CHK_*` compilati dall'AN (Agenzia Nazionale)
   - Rappresenta i controlli istruttori eseguiti

### Flusso Operativo

1. **RL compila variazioni** (EME_RV_*)
   - Il beneficiario compila i campi della richiesta di variazione
   - I valori vengono salvati nell'istanza EMENDAMENTO

2. **AN valida checklist** (EME_CHK_*)
   - L'Agenzia Nazionale compila la checklist di valutazione
   - I controlli vengono salvati nell'istanza CHECKLIST

3. **Sistema propone valori EME_RV_* da confermare**
   - Il sistema presenta i valori compilati dal RL all'AN

4. **AN conferma i valori EME_RV_***
   - L'AN conferma i valori proposti

5. **Sistema genera documento a firma DG**
   - Viene generato il documento finale

### Problema Notato

Quando viene generato il documento, il codice recupera i valori da `emendamento.getChkIst().getId()` (istanza EMENDAMENTO), ma nei log vengono visualizzate solo le sezioni `EME_CHK_*` (dall'istanza CHECKLIST). I valori delle variazioni `EME_RV_*` non sono presenti nella vista, indicando un possibile problema nel recupero o nella visualizzazione dei dati dall'istanza EMENDAMENTO.

## Correzioni Configurazione

### Rimozione Sezione Cambio OID

Lo script di configurazione `91_Configurazioni.sql` ha rimosso la sezione "Cambio OID" e tutti gli elementi correlati:

**Elementi rimossi**:
- Sezione `EME_RV_DOI_OID` (Cambio OID)
- Campo `EME_RV_DOI_OID` associato alla sezione
- Calcoli campo associati al campo `EME_RV_DOI_OID`
- Allegati associati alla sezione Cambio OID (3 tipi di allegato)
- Seconda sezione `EME_RV_DATI_ORG_OID` (Cambio OID)
- Campo associato alla seconda sezione Cambio OID
- Tipi documento specifici per Cambio OID (2 tipi)

### Rimozione Campo "Data del subentro"

Rimosso il campo "Data del subentro" dalla sezione Partner uscente:
- Campo ID: `aacd88da-7774-4b9a-a61a-79d49e3a4fee`

### Rimozione Campo "Ripartizione attività"

Rimosso il campo "Ripartizione attività : allegare ripartizione (solo KA2)" dalla sezione Partner uscente:
- Campo ID: `2cc5f6d2-2424-4244-9f7e-d79e5a30be75`

### Campo Commentato "Dichiaro che i dati in ORS sono stati aggiornati"

Il campo "Dichiaro che i dati in ORS sono stati aggiornati" dalla sezione Cambi Dati Organizzazione è stato commentato nel DELETE (non rimosso):
- Campo ID: `cff0aa98-4d4f-4a47-bd72-959a06ebe2a0`

### Rimozione Campo "Data Entrante"

Rimosso il campo "Data Entrante" dalla sezione Organizzazione uscente:
- Campo ID: `e83ee049-72ec-4fe9-95c3-6e73987612d0`
- Codice campo: `EME_RV_CEES_EUA_DATA_A`

**DELETE aggiunti**:
```sql
DELETE FROM eplusop.ops_chk_ist_valore WHERE id_campo = 'e83ee049-72ec-4fe9-95c3-6e73987612d0'::uuid;
DELETE FROM eplusop.ops_chk_mtd_campo WHERE id = 'e83ee049-72ec-4fe9-95c3-6e73987612d0'::uuid;
```

### Visibilità Documenti Emendamento nel Dossier Progetti

Modificato lo script `UPSERT_apl_mtd_doc_tipi_documento,sql` per garantire che tutti i tipi di documento emendamento siano visibili nel dossier progetti dopo l'invio della richiesta:

**Modifica apportata**:
- Tutti gli INSERT per `apl_mtd_doc_tipi_documento` ora includono `ON CONFLICT (id) DO UPDATE SET fl_doc_interno_an = 'NO'`
- Questo assicura che i documenti emendamento non siano marcati come interni all'Agenzia Nazionale e siano quindi visibili nel dossier progetti

### Campo "OID da mantenere" nella Sezione Cambio Denominazione

Aggiunto il campo "OID da mantenere" nella sezione "Cambio Denominazione" (codice sezione: `EME_RV_DATI_ORG_DENOMINAZIONE`):

**Caratteristiche del campo**:
- **Codice**: `EME_RV_CDO_CD_OID_DA_MANTENERE`
- **Tipo di dato**: `HIDDEN_TEXT` (nascosto di default)
- **Query valore**: Recupera l'OID dal progetto tramite `SELECT veop.oid FROM eplusop.vw_eu_organisation_project AS veop WHERE veop.project_code = '{project_code}' and veop.role_code = 'APP' AND veop.country_code in ('IT', 'SM')`
- **Visibilità condizionale**: Il campo diventa visibile (`TEXT`) solo quando il campo "Accorpamento di 2 enti" (`EME_RV_CDO_CO_ACCORPAMENTO_ENTI`) è impostato a `YES`
- **Regole di visibilità**: Gestite tramite `ops_chk_mtd_campo_rule` con priorità 2

### Campo "Accorpamento di 2 Enti valido" nella Checklist Variazione Denominazione

Aggiunto il campo "Accorpamento di 2 Enti valido" nella sezione della checklist "Variazione denominazione organizzazione" (codice sezione: `EME_CHK_VAR_DENOMINAZIONE`):

**Caratteristiche del campo**:
- **Codice**: `EME_CHK_DEN_ACCORPAMENTO_VALIDO`
- **Tipo di dato**: `SELECT_QUERY` (dropdown con opzioni predefinite)
- **Opzioni disponibili**: Si, No, Non richiesto
- **Obbligatorio**: YES
- **Ordine**: 25 (posizionato tra i campi esistenti della sezione)
- **Query opzioni**: `SELECT 'Si' AS label, 'Si' AS value UNION SELECT 'No', 'No' UNION SELECT 'Non richiesto', 'Non richiesto';`

## Correzioni Codice

### ChkEmendamentoWorkflowService.java

Correzioni apportate per risolvere errori SQL:
- **Nomi colonne**: Corretto `tpEntita` → `tp_entita` e `idEntita` → `id_entita` nella query nativa
- **JDBC type 1111**: Risolto usando `CAST(id AS TEXT)` invece di `id::text` per convertire UUID in stringa
- **Java 8+ compatibility**: Sostituito `.toList()` con `.collect(Collectors.toList())`
- **Enum usage**: Usato `TipoEntita.REGISTRO_EMENDAMENTI.toString()` invece di stringa hardcoded

### DossierProgettiService.java

- Sostituito stringa hardcoded `'REGISTRO_EMENDAMENTI'` con `TipoEntita.REGISTRO_EMENDAMENTI.toString()` nella query JPQL
- Modificata condizione per visualizzazione documenti emendamento: ora vengono mostrati anche in stato INVIATA (richiesta appena inviata), oltre a INCARIC, DAFIRM, EMEND e RIGETT. Esclusi solo gli emendamenti in stato BOZZA.

### ChkValutazioniService.java

Rimossi update errati:
- **statoEmendamento**: Campo inesistente su `OpsPrgEmeEmendamento`
- **statoCorrente**: Lo stato è gestito attraverso la tabella `ops_chk_mtd_stato` e la storicizzazione in `ops_chk_ist_stato`, non tramite update diretto su `OpsChkIst`

**Correzione filtro visualizzazione valutazioni**:
- Modificato il filtro nel metodo `getValutazioni` da `flDaConfermare.isYes()` a `flDaVisualizzare.isYes()`
- Questo permette di mostrare correttamente sezioni come `EME_RV_EMENDAMENTO_UCRAINA` che hanno `fl_da_visualizzare = YES` ma `fl_da_confermare = NO`
- La semantica corretta è: `fl_da_confermare` indica se il campo richiede conferma/validazione, `fl_da_visualizzare` indica se il campo deve essere mostrato all'utente

**Correzione logica conferma valutazioni**:
- Ristrutturato il metodo `confermaValutazioni` per recuperare sempre la checklist (anche quando `variazioni` è vuoto)
- Aggiunto controllo che blocca la conferma se `variazioni` è vuoto ma ci sono variazioni da confermare (campi con `fl_da_confermare = YES` e non `fl_minor_change = YES`)
- **Correzione critica**: Il controllo delle variazioni da confermare ora recupera l'istanza EMENDAMENTO (`OpsPrgEmeEmendamento.chkIst`) invece dell'istanza CHECKLIST (`OpsChkIstChecklist.chkIst`)
- Le variazioni `EME_RV_*` sono contenute nell'istanza EMENDAMENTO, non nella CHECKLIST
- L'istanza EMENDAMENTO e l'istanza CHECKLIST sono due entità `OpsChkIst` distinte con ID diversi
- Modificato aggiornamento stato checklist: ora viene eseguito anche quando `skipChecklist = true`, purché esista una checklist
- Questo risolve il problema per cui la checklist rimaneva in `IN_COMPILAZIONE` quando l'emendamento veniva confermato senza variazioni nella richiesta
- Aggiunto controllo che tutti i check obbligatori (EME_CHK_* con `fl_da_confermare = YES`) siano compilati prima di confermare le variazioni
- Il messaggio di errore mostra le descrizioni leggibili (`dl_label`) dei check mancanti
- Il flusso corretto è: 1) l'utente compila la checklist in stato `IN_COMPILAZIONE`, 2) conferma le variazioni, 3) la conferma verifica i check obbligatori e porta la checklist a `COMPLETATA`

**Supporto conferma parziale variazioni**:
- Implementata logica per confermare solo un sottoinsieme di variazioni
- Aggiunto controllo che tutte le variazioni EME_RV_* obbligatorie (`fl_obbligatorio = YES`) siano confermate
- Il messaggio di errore mostra le descrizioni leggibili (`dl_campo`) delle variazioni mancanti
- Implementato ricalcolo automatico del tipo emendamento in base alle sezioni confermate usando `ChkTipoService.resolveTipoChk()`
- Se il tipo ricalcolato è diverso da quello esistente, viene aggiornato prima della conferma
- Questo permette di adattare il tipo di emendamento (es. da BILAT_FIRMA_DG a UNILAT_PV_COORD) in base alle variazioni effettivamente confermate
- Correzione propagazioni: la lista delle propagazioni deve essere sempre fornita dalla richiesta API per i progetti da propagare
- Se `propagazioni: null` ma ci sono categorie propagabili, il sistema esegue la propagazione per gestire automaticamente i progetti rimanenti
- Se `propagazioni: null` e non ci sono categorie propagabili, viene validato solo il progetto corrente
- Il database viene usato solo per recuperare i progetti propagabili, non per selezionare automaticamente i progetti da propagare

**Correzione bug perdita emendamenti durante propagazione**:
- Quando un project code viene selezionato esplicitamente per la propagazione, gli altri project code propagabili non menzionati nella richiesta devono diventare automaticamente "rimanenti" (creando una nuova richiesta)
- Modificata la logica in `propagaVariazioniStandard` (righe 814-830) per garantire che tutti i progetti propagabili non selezionati vengano aggiunti a `progettiRimanenti`
- Aggiunto aggiornamento degli emendamenti esistenti per i progetti rimanenti (righe 1057-1070): se esiste un `OpsChkIst` ma l'`OpsPrgEmeEmendamento` è mancante o obsoleto, viene aggiornato con i dati corretti dal nuovo emendamento principale
- Questo risolve il problema per cui, confermando un emendamento con 1 project code propagato e 1 project code non menzionato, il sistema creava solo 1 emendamento invece di 2 emendamenti + 1 richiesta

**Rimozione codice non utilizzato**:
- Rimosso il metodo `propagaVariazioniUnilatPvCoord` che implementava una logica di accorpamento per UNILAT_PV_COORD ma non veniva mai chiamato
- Tutti i tipi di emendamento ora usano la logica standard `propagaVariazioniStandard`

**Modifica propagazione per UNILAT_PV_BONARIA**:
- Per UNILAT_PV_BONARIA, l'emendamento contiene già le variazioni per tutti i projectCode
- Non vengono create istanze `OpsChkIst` separate per i progetti selezionati
- Vengono inviate comunicazione ed email per i progetti selezionati (come UNILAT_PV_COORD)
- Vengono gestiti solo i progetti rimanenti (creazione di nuove richieste di variazione)
- Questo comportamento è specifico per UNILAT_PV_BONARIA, mentre UNILAT_PV_COORD continua a creare istanze separate

**Protocollazione e mail guidate da ops_chk_mtd_tipo**:
- La protocollazione automatica del documento emendamento in `salvaEmendamento` non è più hardcoded su UNILAT_PV_BONARIA: avviene solo se `fl_richiede_protocollo = YES` e `fl_richiede_emendamento = NO` nel tipo (`ops_chk_mtd_tipo`)
- Con la configurazione corrente UNILAT_PV_BONARIA ha `fl_richiede_protocollo = NO`: nessuna protocollazione URBI/PEC, solo generazione documento, comunicazione ed email
- `tp_invio_tipo_mail` viene copiato da `ops_chk_mtd_tipo` su `ops_prg_eme_emendamento` alla creazione dell'istanza (`ChkEmendamentoCreationService`) e propagato agli emendamenti collegati; non è più hardcoded (`"PEO"`/`"NESSUNA"`)
- La mail di esito emendamento positivo (`sendMailEmendamentoPositiva`) viene inviata al progetto principale e ai propagati solo se `tp_invio_tipo_mail` non è `NESSUNA` (helper `isMailEmendamentoAbilitata`) e `checkProgettoAttivo` è true
- La mail di richiesta di variazione (`sendMailRichiestaVariazione`) viene inviata sempre all'invio/submit, senza controllo `checkProgettoAttivo`

**Correzione caricamento relazione LAZY tipoEmendamento**:
- Modificato il metodo `getEmendamentoRegistroOrThrow` per usare una query JPQL con `LEFT JOIN FETCH e.tipoEmendamento`
- La relazione `tipoEmendamento` in `OpsPrgEmeEmendamento` è marcata come LAZY e non veniva caricata automaticamente
- Questo causava un `NullPointerException` quando `salvaEmendamento` tentava di accedere a `tipoEmendamento.getId()` alla linea 696
- Modificato anche il recupero di `emendamentoPrincipale` in `propagaVariazioniStandard` (linea 867) per usare la stessa query con LEFT JOIN FETCH
- Quando viene creato il nuovo emendamento propagato, ora viene impostato sia l'ID (`setIdTipoEmendamento`) che l'oggetto relazione (`setTipoEmendamento`)
- Questo garantisce che la relazione sia caricata e disponibile quando viene chiamato `salvaEmendamento` per i progetti propagati

**Propagazione saltata per IMPORTATO**:
- Gli emendamenti di tipo IMPORTATO non supportano la propagazione
- La propagazione viene saltata immediatamente per questo tipo

**Modifica propagazione per UNILAT_PV_COORD (firma coordinatrice)**:
- UNILAT_PV_COORD ora si comporta come UNILAT_PV_BONARIA: un unico emendamento con un unico documento di variazione multi-progetto
- Non vengono più create istanze `OpsChkIst` separate per i progetti selezionati (`propagaVariazioniStandard`: il blocco di creazione istanze separate viene saltato anche per coord)
- Il documento di variazione elenca tutti i projectCode selezionati (`generaEmendamento` usa `projectCodeSelezionati` per `firmaCoordinatore`, come per `bonaria`)
- Alla conferma l'emendamento transita sempre a **DAFIRM** (da firmare), forzato indipendentemente dal flag `flRichiedeProtocollo`
- Il documento **non viene protocollato** via URBI (`salvaEmendamento` protocolla solo se `fl_richiede_protocollo = YES` e `fl_richiede_emendamento = NO` in `ops_chk_mtd_tipo`; per coord `fl_richiede_emendamento = YES`); l'emendamento non entra in EMEND automaticamente, ma solo quando un protocollo firmato esiste su URBI (job `AGGIORNA_EMENDAMENTI_FIRMATI`) o con cambio stato manuale
- Rimosso il codice specifico coord dentro il blocco di propagazione (transizione DAFIRM manuale per istanza propagata, `tpInvioTipoMail="PEO"`, notifiche per emendamento propagato)
- Le notifiche (comunicazione + email esito emendamento positivo) per i progetti selezionati usano l'emendamento principale, come per bonaria

### Gestione Errori Mail

Aggiunto try-catch per evitare che errori di invio mail blocchino il processo di emendamento:
- **sendMailEmendamentoPositiva**: Cattura eccezioni e logga errore senza bloccare
- **sendMailEmendamentoNegativa**: Cattura eccezioni e logga errore senza bloccare

Gli errori di invio mail vengono loggati ma non interrompono il flusso dell'emendamento.

### Replica File SharePoint

Aggiunto metodo `replicaFileSharepoint` per replicare i file fisici su SharePoint durante la propagazione degli emendamenti:
- **mergeAllegati**: Quando viene creato un nuovo allegato per un progetto propagato, il file viene replicato su SharePoint
- **replicaFileSharepoint**: Scarica il file dal path sorgente, crea la cartella target con il project code corretto e carica il file
- Gli errori di replica vengono loggati ma non bloccano il processo di propagazione

Questo garantisce che gli allegati dei progetti propagati siano scaricabili dal path SharePoint corretto.

### Sostituzione File Allegati

Modificato `ChkDocumentService.uploadDocumento` per gestire correttamente la sostituzione di file allegati:
- Quando `addFile = false` e viene fornito un nuovo base64 per lo stesso `idAllegato`, il vecchio file viene eliminato da SharePoint prima di caricare quello nuovo
- Viene chiamato `sharepointService.deleteFile()` sul vecchio path prima dell'upload del nuovo file
- Gli errori di eliminazione vengono loggati ma non bloccano il processo

### ChkVariazioniService.java

**Correzione errore detached entity in propagaVariazioniBilatFirmaDg**:
- Durante la copia degli `OpsChkIstValore`, il campo `campo` (relazione `@ManyToOne` con `OpsChkMtdCampo`) veniva copiato dall'entità sorgente in stato detached
- Aggiunto `nuovo.setCampo(null)` prima del persist per evitare l'errore Hibernate "detached entity passed to persist"
- La relazione è marcata come `insertable = false, updatable = false` e serve solo per lettura

**Aggiunta replica file SharePoint in propagaVariazioniBilatFirmaDg**:
- Allineata la propagazione BILAT_FIRMA_DG con le altre propagazioni in `ChkValutazioniService`
- Aggiunta chiamata a `replicaFileSharepoint` quando l'allegato ha un registro documenti ed è presente
- Implementato metodo `replicaFileSharepoint` che scarica il file dal path sorgente, crea la cartella target con il project code corretto e carica il file
- Gli errori di replica vengono loggati ma non bloccano il processo di propagazione

**Aggiunta invio email in propagaVariazioniBilatFirmaDg**:
- Allineata la propagazione BILAT_FIRMA_DG con le altre propagazioni per l'invio delle notifiche
- Aggiunta chiamata a `comunicazioniService.sendComunicazioneRichiestaVariazione` per creare la comunicazione
- Aggiunta chiamata a `mailService.sendMailRichiestaVariazione` (sempre, senza controllo `checkProgettoAttivo`)
- Le email vengono inviate a tutti i progetti propagati

## Logica di Caricamento e Editabilità

### Regola Fondamentale: Una Sola Bozza per Progetto

Per ogni progetto può esistere al massimo una istanza in stato editabile (BOZZA o IN_INTEGRAZIONE). Il sistema implementa la seguente logica:

1. **Se esiste un'istanza in BOZZA**: Viene caricata e modificata
2. **Se esiste un'istanza in IN_INTEGRAZIONE**: Viene caricata e modificata (solo campi oggetto di integrazione)
3. **Se esistono solo istanze in stati finali (EMEND, RIGETT, DAFIRM, ecc.)**: Vengono ignorate e il sistema restituisce null per permettere la creazione di una nuova bozza
4. **Se non esiste alcuna istanza**: Il sistema restituisce null per permettere la creazione di una nuova bozza

### Implementazione in ChkIstService.loadIstanza

Il metodo `ChkIstService.loadIstanza(String projectCode, ChkType chkType)` implementa questa logica:

```java
// Cerco prima l'istanza in stati editabili (BOZZA, IN_INTEGRAZIONE)
OpsChkIst istanzaEditabile = OpsChkIst.find(
    "cdProjectCode = ?1 and tipo.tpTipo = ?2 and flAnnullata = 'NO' " +
    "and statoCorrente.cdStato IN ('BOZZA', 'IN_INTEGRAZIONE')",
    projectCode,
    chkType.name()
).firstResult();

if (istanzaEditabile != null) {
    return istanzaEditabile;
}

// Se non c'è istanza editabile, restituisco null per permettere la creazione di una nuova bozza
return null;
```

### Logica di Editabilità in ChkVariazioniService.isEditabile

Il metodo `ChkVariazioniService.isEditabile(OpsChkIst istanza, ChkType chkType)` determina se un'istanza è editabile in base al tipo e allo stato:

**Per EMENDAMENTO**:
- Editabile in: `BOZZA`, `IN_INTEGRAZIONE`
- Non editabile in: `INVIATA`, `INCARIC`, `DAFIRM`, `RIGETT`, `EMEND`

**Per CHECKLIST**:
- Editabile in: `IN_COMPILAZIONE`
- Non editabile in: `COMPLETATA`

**Per RIP (Report Intermedi)**:
- Editabile in: `DV`
- Non editabile in: altri stati

### Stati di Chiusura

Gli stati con `fl_stato_chiusura = 'YES'` sono considerati finali e non editabili. Tuttavia, la logica di editabilità non si basa direttamente su questo flag, ma su stati specifici per ogni tipo. Il flag `fl_stato_chiusura` viene usato solo per ignorare le istanze finali durante il caricamento.

## Checklist di Valutazione

### Scopo

La Checklist di valutazione supporta le attività istruttorie svolte dall'Agenzia Nazionale, consentendo di:
- Verificare in modo strutturato e tracciabile la correttezza formale e sostanziale delle Variazioni/Emendamenti
- Documentare le verifiche effettuate dagli utenti autorizzati
- Supportare le decisioni di accettazione, richiesta di integrazione o rigetto

La checklist non modifica i dati oggetto di verifica, ma certifica l'avvenuto controllo istruttorio ed è parte integrante del fascicolo procedurale.

### Principi Funzionali

- **Compilabile solo da utenti autorizzati** (es. Officer AN)
- **Persistente, salvabile e riprendibile** in più sessioni
- **Completamente configurata a metadati**
- **Contestualizzata** in base a Variazione specifica o ambito applicativo (KA, settore, call, round)
- **Sola lettura** dopo la conclusione del processo decisionale

### Ambiti di Applicazione

#### Checklist legata a Variazione/Emendamento
- Associata a uno specifico oggetto di processo (target funzionale)
- Per ciascun target esiste al massimo una checklist specifica applicabile
- Ha priorità assoluta su ogni checklist contestuale o globale

#### Checklist contestuali (periodiche/trasversali)
- Applicabili in base a parametri di contesto: KA, settore, anno di call, round
- I valori NULL fungono da wildcard ("valida per tutti")

### Regole di Selezione

Ordine di priorità per determinare la checklist applicabile:
1. Checklist specifica per target (id_variazione valorizzato)
2. Checklist contestuali (match su KA/settore/call/round con logica wildcard)
3. Checklist globale (nessun vincolo di contesto)

### Stati della Checklist

- **IN_COMPILAZIONE**: Checklist attiva e modificabile
- **COMPLETATA**: Checklist congelata e non più modificabile

### Inquadramento nel Ciclo di Vita

| Stato processo | Stato checklist | Comportamento |
|---------------|-----------------|---------------|
| BOZZA | non presente | checklist non visibile |
| IN_VALUTAZIONE | IN_COMPILAZIONE | checklist editabile |
| IN_INTEGRAZIONE | IN_COMPILAZIONE | checklist aggiornabile |
| ACCETTATO | COMPLETATA | checklist read-only |
| RIFIUTATO | COMPLETATA | checklist read-only |
| EMESSO | COMPLETATA | checklist consultabile |

### Regole di Coerenza con la Decisione

- ❌ Non è possibile concludere positivamente il processo se:
  - La checklist non esiste
  - La checklist non è COMPLETATA
  - Esiste almeno un item obbligatorio con esito KO
- ✅ In caso di richiesta integrazione: la checklist resta IN_COMPILAZIONE
- ❌ In caso di rigetto: la checklist viene congelata

### Audit e Tracciabilità

Ogni operazione sulla checklist è tracciata con utente, ruolo e timestamp. La checklist costituisce evidenza formale del processo istruttorio ai fini di audit interni, controlli esterni e ricostruzione del processo decisionale.

## Processo di Creazione

### Creazione Istanza Emendamento

Il servizio `ChkEmendamentoCreationService.createIstanzaEmendamento()` inizializza un emendamento con:

- **Dati istanza**: Collegamento all'istanza di checklist (OpsChkIst)
- **Project code**: Codice del progetto associato
- **Data richiesta**: Timestamp corrente
- **Utente richiesta**: Utente che crea l'emendamento
- **Ruolo richiesta**: Ruolo dell'utente al momento della creazione
- **Tipo emendamento**: Tipo selezionato (da OpsChkMtdTipo)
- **Programma EU**: Programma europeo associato
- **Flag iniziali**:
  - `flHasEmendamentiRelati`: NO
  - `flRichiedeAllegatiDestinatario`: NO

## Modello Dati

### Separazione tra Configurazione e Istanze Operative

Il sistema distingue in modo rigoroso tra:

**Metadati di configurazione**
- Definiscono la struttura e il comportamento delle richieste e degli strumenti istruttori
- Includono: tipologie di variazione ed emendamento, gruppi funzionali, sezioni logiche, campi dinamici, regole di validazione
- Sono versionabili, storicizzati e indipendenti dalle istanze operative

**Istanze operative runtime**
- Rappresentano le occorrenze concrete generate durante l'esecuzione dei processi
- Includono: richieste di variazione, emendamenti formalizzati, checklist compilate, valori dei campi e allegati
- Sono generate a partire dai metadati senza introdurre logica applicativa specifica

### Entità di Configurazione (Metadati)

#### Categoria di Variazione / Gruppo Funzionale
Primo livello di organizzazione logica delle variazioni e delle checklist.

**Attributi principali**:
- Codice gruppo
- Descrizione
- Contenuto informativo HTML
- Ordine di visualizzazione
- Flag di propagabilità multi-progetto
- Flag di attivazione
- Periodo di validità
- Eventuale associazione a tipologia di emendamento

### Gruppi di Checklist (Verifiche Istruttorie)

I gruppi di checklist organizzano le verifiche istruttorie per categoria tematica:

| Codice Gruppo | Descrizione | Ordine | Note |
|---------------|-------------|--------|-------|
| EME_CHK_FORM | Regolarità formale e procedurale | 10 | Verifiche formali e procedurali sull'emendamento |
| EME_CHK_ALLEGATI | Verifica documentale e allegati | 20 | Verifica completezza, coerenza e validità degli allegati |
| EME_CHK_FIN | Aspetti finanziari e budget | 30 | Verifiche su impatti finanziari e variazioni di budget |
| EME_CHK_ORG | Dati progetto e organizzazione | 40 | Verifiche su beneficiari, partner, struttura progetto |
| EME_CHK_REFERENTI_ORGANIZZAZIONE | Dati referenti organizzazione | 50 | Verifiche su referenti organizzazione progetto |
| EME_CHK_CRIT | Criticità istruttorie e richieste integrazione | 50 | Segnalazione criticità e richieste integrazioni documentali |
| EME_CHK_MEMBRO_CONSORZIO | Verifica dati membri consorzio e partner | 60 | Verifiche su membri e partner del progetto |
| EME_CHK_PARTNER_CHANGE | Cambio composizione partenariato | 60 | Checklist istruttoria per rinuncia o sostituzione partner KA210 |
| EME_CHK_ENTE_ESTERNO | Verifica dati enti esterni di supporto | 70 | Verifiche su dati enti esterni di supporto |
| EME_CHK_KA210 | Verifica dati Ridistribuzione attività KA210 | 80 | Ridistribuzione attività tra i partner e variazione importi KA210 |
| EME_CHK_KA220 | Verifica dati Ridistribuzione attività KA220 | 90 | Ridistribuzione attività tra i partner e variazione importi KA220 |
| EME_CHK_MODIFICHE_PROGETTO | Verifica dati modifiche al progetto | 100 | Verifiche su modifiche al progetto |
| EME_CHK_KA121_INTERIM_AMENDMENT | Verifica dati Proroga e Importo massimo KA121 | 110 | Proroga e importo massimo sovvenzione ridistribuzione fondi KA121 |
| EME_CHK_GRP_PARERE_FINALE | Parere finale sulla continuazione del Progetto | 199 | Parere finale sulla continuazione del Progetto |

### Gruppi di Variazione (Compilazione Beneficiario)

I gruppi di variazione organizzano le tipologie di variazione che il beneficiario può compilare:

| Codice Gruppo | Descrizione | Ordine | Propagabile | KA Specifico |
|---------------|-------------|--------|-------------|--------------|
| EME_RV_CAMBIO_DATI_ORGANIZZAZIONE | Cambio Dati Organizzazione | 10 | YES | - |
| EME_RV_CAMBIO_REFERENTI_ORGANIZZAZIONE | Cambio Referenti Organizzazione | 20 | YES | - |
| EME_RV_CAMBIO_MEMBRO_CONSORZIO | Cambio Membro Consorzio | 30 | NO | - |
| EME_RV_CAMBIO_ENTE_ESTERNO_SUPPORTO | Cambio Ente Esterno di Supporto | 40 | NO | - |
| EME_RV_KA210_RIDISTRIBUZIONE_ATTIVITA | KA210 – Ridistribuzione attività | 50 | NO | KA210 |
| EME_RV_KA220_VARIAZIONE_BUDGET | KA220 – Variazione Budget | 60 | NO | KA220 |
| EME_RV_MODIFICHE_PROGETTO | Modifiche al progetto | 70 | NO | - |
| EME_RV_KA121_INTERIM_AMENDMENT | KA121 Interim Amendment – Proroga e Importo | 80 | NO | KA121 |

### Dettaglio dei Gruppi

#### EME_CHK_FORM - Regolarità Formale e Procedurale
Verifiche formali e procedurali sull'emendamento, inclusi controlli su:
- Correttezza della compilazione
- Rispetto delle procedure previste
- Validità formale della richiesta

#### EME_CHK_ALLEGATI - Verifica Documentale e Allegati
Verifica completezza, coerenza e validità degli allegati caricati a supporto della richiesta di emendamento. Include controlli su:
- Firma digitale
- Corretto tipo documento
- Conformità ai requisiti della variazione

#### EME_CHK_FIN - Aspetti Finanziari e Budget
Verifiche su impatti finanziari e variazioni di budget:
- Coerenza delle variazioni di budget
- Impatto finanziario sul progetto
- Ripartizione dei fondi tra partner

#### EME_CHK_ORG - Dati Progetto e Organizzazione
Verifiche su beneficiari, partner, struttura progetto:
- Coerenza dei dati organizzativi
- Validità delle informazioni sui partner
- Struttura del partenariato

#### EME_CHK_REFERENTI_ORGANIZZAZIONE - Dati Referenti Organizzazione
Verifiche su referenti organizzazione progetto:
- Referente di Progetto
- Rappresentante Legale
- Persona di Contatto

#### EME_CHK_CRIT - Criticità Istruttorie e Richieste Integrazione
Segnalazione criticità e richieste integrazioni documentali:
- Identificazione di mancanze
- Richiesta di integrazioni
- Solleciti e ultimatum

#### EME_CHK_MEMBRO_CONSORZIO - Verifica Dati Membri Consorzio e Partner
Verifiche su membri e partner del progetto:
- Composizione del partenariato
- Ruoli e responsabilità
- Numero minimo di componenti

#### EME_CHK_PARTNER_CHANGE - Cambio Composizione Partenariato
Checklist istruttoria per emendamento relativo alla rinuncia o sostituzione di partner nel progetto KA210:
- Rinuncia partner
- Subentro partner
- Accorpamento enti

#### EME_CHK_ENTE_ESTERNO - Verifica Dati Enti Esterni di Supporto
Verifiche su dati enti esterni di supporto:
- Validità dei dati
- Coerenza con ORS
- Documentazione a supporto

#### EME_CHK_KA210 - Verifica Dati Ridistribuzione Attività KA210
Verifica dati Ridistribuzione attività tra i partner e variazione importi relativi alle attività KA210:
- Coerenza della ripartizione
- Accordi tra partner
- Documentazione di supporto

#### EME_CHK_KA220 - Verifica Dati Ridistribuzione Attività KA220
Verifica dati Ridistribuzione attività tra i partner e variazione importi relativi alle attività KA220:
- Coerenza della ripartizione
- Accordi tra partner
- Documentazione di supporto

#### EME_CHK_MODIFICHE_PROGETTO - Verifica Dati Modifiche al Progetto
Verifiche su modifiche al progetto:
- Variazioni di durata
- Variazioni di date
- Modifiche agli obiettivi

#### EME_CHK_KA121_INTERIM_AMENDMENT - Verifica Dati Proroga e Importo Massimo KA121
Verifica dati Proroga e Importo massimo della sovvenzione a seguito ridistribuzione dei fondi disponibili KA121:
- Proroga a 24 mesi
- Importo massimo della sovvenzione
- Ridistribuzione fondi

#### EME_CHK_GRP_PARERE_FINALE - Parere Finale
Parere finale sulla continuazione del Progetto:
- Valutazione complessiva
- Decisione finale
- Motivazione

#### EME_RV_CAMBIO_DATI_ORGANIZZAZIONE - Cambio Dati Organizzazione
Cambio Dati Organizzazione (propagabile multi-progetto):
- Cambio denominazione
- Cambio indirizzo sede
- Cambio coordinate bancarie
- Cambio PEC

**Contenuto informativo**: Include link a ORS e documentazione UE per Financial Identification and Legal Entity.

#### EME_RV_CAMBIO_REFERENTI_ORGANIZZAZIONE - Cambio Referenti Organizzazione
Cambio Referenti Organizzazione (propagabile multi-progetto):
- Cambio referente di progetto
- Cambio rappresentante legale
- Cambio persona di contatto

#### EME_RV_CAMBIO_MEMBRO_CONSORZIO - Cambio Membro Consorzio
Cambio Membro Consorzio (non propagabile):
- Rinuncia partner
- Subentro partner
- Accorpamento enti

#### EME_RV_CAMBIO_ENTE_ESTERNO_SUPPORTO - Cambio Ente Esterno di Supporto
Cambio Ente Esterno di Supporto (non propagabile):
- Cambio ente di supporto
- Variazioni correlate

#### EME_RV_KA210_RIDISTRIBUZIONE_ATTIVITA - KA210 Ridistribuzione Attività
KA210 – Ridistribuzione attività tra i partner e variazione importi relativi alle attività (KA specifico):
- Ridistribuzione attività
- Variazione importi
- Accordi tra partner

#### EME_RV_KA220_VARIAZIONE_BUDGET - KA220 Variazione Budget
KA220 – Importi categorie di budget a seguito di richiesta variazione di attività o variazioni importi relativi ai work-package (KA specifico):
- Variazione budget
- Work-package
- Categorie di budget

#### EME_RV_MODIFICHE_PROGETTO - Modifiche al Progetto
Modifiche al progetto (non propagabile):
- Variazione durata
- Variazione date
- Sospensione attività
- Ripresa attività

#### EME_RV_KA121_INTERIM_AMENDMENT - KA121 Interim Amendment
KA121 Interim Amendment – Proroga e Importo massimo della sovvenzione a seguito ridistribuzione dei fondi disponibili (KA specifico):
- Proroga a 24 mesi
- Importo massimo sovvenzione
- Ridistribuzione fondi

#### Tipologia di Variazione
Rappresenta una variazione funzionalmente distinta (es. Cambio IBAN, Cambio Rappresentante Legale).

**Attributi principali**:
- Codice variazione
- Descrizione funzionale
- Flag minor change
- Flag richiede emendamento
- Flag attiva
- Periodo di validità
- Note funzionali

#### Campo di Variazione / Sezione Istruttoria
Unità logica di raccolta dati o documentazione all'interno di un Gruppo funzionale.

**Tipi di sezione**:
- Compilazione dati
- Caricamento allegati
- Sezione mista

**Attributi principali**:
- Codice sezione
- Descrizione
- Tipo sezione
- Ordine di visualizzazione
- Flag obbligatoria
- Periodo di validità

### Sezioni per Gruppo Funzionale

#### Sezioni del Gruppo EME_CHK_FORM (Regolarità Formale e Procedurale)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento |
|----------------|-------------|--------|---------------------|
| EME_CHK_FORM_COMPLETEZZA | Completezza formale richiesta | 10 | NO |
| EME_CHK_FORM_FIRMA | Verifica firma digitale | 20 | NO |
| EME_CHK_FORM_PROTOCOLLO | Verifica protocollazione | 30 | NO |

#### Sezioni del Gruppo EME_CHK_ALLEGATI (Verifica Documentale e Allegati)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento |
|----------------|-------------|--------|---------------------|
| EME_CHK_ALLEGATI_COMPLETEZZA | Completezza allegati richiesti | 10 | NO |
| EME_CHK_ALLEGATI_CONFORMITA | Conformità tipo documento e contenuto | 20 | NO |
| EME_CHK_ALLEGATI_FIRMA | Verifica firma digitale allegati | 30 | NO |

#### Sezioni del Gruppo EME_CHK_FIN (Aspetti Finanziari e Budget)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento |
|----------------|-------------|--------|---------------------|
| EME_CHK_ELEGGIBILITA_BUDGET | Eleggibilità e coerenza variazione budget | 10 | NO |
| EME_CHK_IMPATTO_FINANZIARIO | Valutazione impatto finanziario complessivo | 20 | NO |

#### Sezioni del Gruppo EME_CHK_ORG (Dati Progetto e Organizzazione)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento |
|----------------|-------------|--------|---------------------|
| EME_CHK_DATI_PROGETTO | Coerenza dati progetto aggiornati | 10 | NO |
| EME_CHK_INDIRIZZO_SEDE | Variazione indirizzo sede | 30 | YES |
| EME_CHK_CAMBIO_ASSETTO | Variazione codice fiscale/ragione sociale/natura giuridica | 40 | YES |
| EME_CHK_IBAN | Variazione Iban/TU | 60 | YES |
| EME_CHK_PEC | Variazione indirizzo PEC | 50 | YES |
| EME_CHK_CUP | Variazione CUP | 70 | YES |
| EME_CHK_VAR_DENOMINAZIONE | Variazione denominazione organizzazione | 10 | YES |

#### Sezioni del Gruppo EME_CHK_REFERENTI_ORGANIZZAZIONE (Dati Referenti Organizzazione)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento |
|----------------|-------------|--------|---------------------|
| EME_CHK_RAPPRESENTANTE_LEGALE | Verifica dati rappresentante legale | 10 | YES |
| EME_CHK_PERSONA_DI_CONTATTO | Verifica dati persona di contatto | 20 | YES |
| EME_CHK_OLS_KA1 | Verifica dati persona di contatto OLS (KA1) | 30 | YES |

#### Sezioni del Gruppo EME_CHK_CRIT (Criticità Istruttorie e Richieste Integrazione)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento |
|----------------|-------------|--------|---------------------|
| EME_CHK_CRITICITA | Segnalazione criticità istruttorie | 10 | NO |
| EME_CHK_PARERE_FINALE | Parere finale istruttorio | 20 | NO |

#### Sezioni del Gruppo EME_CHK_MEMBRO_CONSORZIO (Verifica Dati Membri Consorzio e Partner)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento |
|----------------|-------------|--------|---------------------|
| EME_CHK_TIPO_RICHIESTA | Tipologia richiesta coordinatore | 10 | NO |
| EME_CHK_PARTNER_USCENTE | Verifica partner uscente | 20 | NO |
| EME_CHK_PARTNER_SUBENTRANTE | Verifica partner subentrante | 40 | NO |
| EME_CHK_MANDATE | Verifica mandate e dichiarazioni | 50 | NO |
| EME_CHK_COMUNICAZIONE_COORD | Verifica comunicazione coordinatore | 30 | NO |

#### Sezioni del Gruppo EME_CHK_PARTNER_CHANGE (Cambio Composizione Partenariato)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento |
|----------------|-------------|--------|---------------------|
| EME_CHK_PARTNER_USCENTE_CONSORZIO | Verifica dati partner uscente | 10 | YES |
| EME_CHK_PARTNER_ENTRANTE_CONSORZIO | Verifica dati partner subentrante | 20 | YES |

#### Sezioni del Gruppo EME_CHK_ENTE_ESTERNO (Verifica Dati Enti Esterni di Supporto)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento |
|----------------|-------------|--------|---------------------|
| EME_CHK_ORGANIZZAZIONE_USCENTE | Verifica dati organizzazione uscente | 10 | YES |
| EME_CHK_ORGANIZZAZIONE_SUBENTRANTE | Verifica dati organizzazione subentrante | 20 | YES |

#### Sezioni del Gruppo EME_CHK_KA210 (Verifica Dati Ridistribuzione Attività KA210)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento |
|----------------|-------------|--------|---------------------|
| EME_CHK_KA210 | Verifica dati KA210 | 10 | YES |

#### Sezioni del Gruppo EME_CHK_KA220 (Verifica Dati Ridistribuzione Attività KA220)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento |
|----------------|-------------|--------|---------------------|
| EME_CHK_KA220 | Verifica dati KA220 | 10 | YES |

#### Sezioni del Gruppo EME_CHK_MODIFICHE_PROGETTO (Verifica Dati Modifiche al Progetto)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento |
|----------------|-------------|--------|---------------------|
| EME_CHK_CAMBIO_DATA | Verifica dati cambio data inizio attività | 10 | YES |
| EME_CHK_PROROGA_PROGETTO | Verifica dati proroga progetto | 20 | YES |
| EME_CHK_SOSPENSIONE_PROGETTO | Verifica dati sospensione progetto | 30 | YES |
| EME_CHK_FORZA_MAGGIORE | Verifica dati causa di forza maggiore | 40 | YES |
| EME_CHK_EMENDAMENTO_UCRAINA | Verifica selezione progetto per Emendamento Ucraina | 50 | YES |

#### Sezioni del Gruppo EME_CHK_KA121_INTERIM_AMENDMENT (Verifica Dati Proroga e Importo Massimo KA121)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento |
|----------------|-------------|--------|---------------------|
| EME_CHK_KA121_INT_AMEND | Verifica dati KA121 Interim Amendment | 10 | YES |

#### Sezioni del Gruppo EME_CHK_GRP_PARERE_FINALE (Parere Finale sulla Continuazione del Progetto)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento |
|----------------|-------------|--------|---------------------|
| EME_CHK_SEZ_PARERE_FINALE | Parere finale | 99 | YES |

### Sezioni per Gruppo di Variazione (Compilazione Beneficiario)

#### Sezioni del Gruppo EME_RV_CAMBIO_DATI_ORGANIZZAZIONE (Cambio Dati Organizzazione)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento |
|----------------|-------------|--------|---------------------|
| EME_RV_DATI_ORG_DENOMINAZIONE | Cambio Denominazione | 10 | YES |
| EME_RV_DATI_ORG_INDIRIZZO_SEDE | Cambio Indirizzo sede legale | 30 | YES |
| EME_RV_DATI_ORG_ASSETTO_CF | Cambio Assetto (accorpamenti) | 40 | YES |
| EME_RV_DATI_ORG_PEC | Cambio indirizzo PEC | 50 | YES |
| EME_RV_DATI_ORG_IBAN | Cambio coordinate bancarie | 60 | YES |
| EME_RV_DATI_ORG_CUP | Cambio CUP progetto | 70 | YES |

#### Sezioni del Gruppo EME_RV_CAMBIO_REFERENTI_ORGANIZZAZIONE (Cambio Referenti Organizzazione)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento |
|----------------|-------------|--------|---------------------|
| EME_RV_REFERENTE_RL | Cambio Rappresentante Legale | 10 | YES |
| EME_RV_REFERENTE_OLS | Cambio referente OLS (KA1) | 30 | YES |
| EME_RV_REFERENTE_PC | Cambio persona di contatto | 20 | YES |

#### Sezioni del Gruppo EME_RV_CAMBIO_MEMBRO_CONSORZIO (Cambio Membro Consorzio)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento |
|----------------|-------------|--------|---------------------|
| EME_RV_PARTNER_USCENTE | Partner uscente | 10 | YES |
| EME_RV_PARTNER_ENTRANTE | Partner entrante | 40 | YES |

#### Sezioni del Gruppo EME_RV_CAMBIO_ENTE_ESTERNO_SUPPORTO (Cambio Ente Esterno di Supporto)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento |
|----------------|-------------|--------|---------------------|
| EME_RV_ENTE_USCENTE | Ente uscente | 10 | YES |
| EME_RV_ENTE_ENTRANTE | Ente entrante | 40 | YES |

#### Sezioni del Gruppo EME_RV_KA210_RIDISTRIBUZIONE_ATTIVITA (KA210 Ridistribuzione Attività)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento |
|----------------|-------------|--------|---------------------|
| EME_RV_KA210_MOTIVAZIONE | Motivazione conferma degli obiettivi previsti in candidatura | 10 | YES |
| EME_RV_KA210_ACCORDO | Accordo tra i partner | 20 | YES |

#### Sezioni del Gruppo EME_RV_KA220_VARIAZIONE_BUDGET (KA220 Variazione Budget)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento |
|----------------|-------------|--------|---------------------|
| EME_RV_KA220_MOTIVAZIONE | Motivazione conferma degli obiettivi previsti in candidatura | 10 | YES |
| EME_RV_KA220_ACCORDO | Accordo tra i partner | 20 | YES |
| EME_RV_KA220_RIP_BUDGET | Ripartizione budget tra work-package | 30 | YES |

#### Sezioni del Gruppo EME_RV_MODIFICHE_PROGETTO (Modifiche al Progetto)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento |
|----------------|-------------|--------|---------------------|
| EME_RV_DATA_INIZIO | Cambio data inizio attività | 10 | YES |
| EME_RV_SOSPENSIONE_DURATA_PROGETTO | Sospensione Durata Progetto | 30 | YES |
| EME_RV_FORZA_MAGGIORE | Forza maggiore | 40 | YES |
| EME_RV_EMENDAMENTO_UCRAINA | Emendamento Ucraina | 50 | YES |
| EME_RV_PROROGA_DURATA_PROGETTO | Proroga Durata Progetto | 80 | YES |

#### Sezioni del Gruppo EME_RV_KA121_INTERIM_AMENDMENT (KA121 Interim Amendment)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento |
|----------------|-------------|--------|---------------------|
| EME_RV_KA121_INT_AMEND_PROROGA | Proroga | 10 | YES |
| EME_RV_KA121_INT_RIDUZIONE_BUDGET | Richiesta Riduzione Budget Impact | 20 | YES |
| EME_RV_KA121_INT_AMEND_BUDGET | Richiesta Aumento Budget Impact | 30 | YES |
| EME_RV_KA121_INT_EXP_ADD_GRANT_PROL | Explanation for prolongation and additional grant | 40 | YES |
| EME_RV_KA121_INT_AMEND_OTHER_REQ | Other Requests | 50 | YES |
| EME_CHK_KA121_INT_AMEND | Verifica dati KA121 Interim Amendment | 10 | YES |

#### Sezioni del Gruppo EME_CHK_GRP_PARERE_FINALE (Parere Finale)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento |
|----------------|-------------|--------|---------------------|
| EME_CHK_SEZ_PARERE_FINALE | Parere finale | 99 | YES |

#### Sezioni del Gruppo EME_RV_CAMBIO_DATI_ORGANIZZAZIONE (Cambio Dati Organizzazione)

| Codice Sezione | Descrizione | Ordine | Minor Change | Richiede Emendamento | Duplicabile |
|----------------|-------------|--------|-------------|---------------------|-------------|
| EME_RV_DATI_ORG_DENOMINAZIONE | Cambio Denominazione | 10 | YES | YES | NO |
| EME_RV_DATI_ORG_INDIRIZZO_SEDE | Cambio Indirizzo sede | 30 | YES | YES | NO |
| EME_RV_DATI_ORG_ASSETTO_CF | Cambi Dati Organizzazione | 40 | YES | YES | NO |
| EME_RV_DATI_ORG_PEC | Cambio indirizzo PEC | 50 | YES | YES | NO |
| EME_RV_DATI_ORG_IBAN | Cambio coordinate bancarie | 60 | YES | YES | NO |
| EME_RV_DATI_ORG_CUP | Cambio CUP progetto | 70 | YES | YES | NO |

#### Sezioni del Gruppo EME_RV_CAMBIO_REFERENTI_ORGANIZZAZIONE (Cambio Referenti Organizzazione)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento | Duplicabile |
|----------------|-------------|--------|---------------------|-------------|
| EME_RV_REFERENTE_RL | Cambio Rappresentante Legale | 10 | YES | NO |
| EME_RV_REFERENTE_PC | Cambio persona di contatto | 20 | YES | NO |
| EME_RV_REFERENTE_OLS | Cambio referente OLS (KA1) | 30 | YES | NO |

#### Sezioni del Gruppo EME_RV_CAMBIO_MEMBRO_CONSORZIO (Cambio Membro Consorzio)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento | Duplicabile |
|----------------|-------------|--------|---------------------|-------------|
| EME_RV_PARTNER_USCENTE | Partner uscente | 10 | YES | YES |
| EME_RV_PARTNER_ENTRANTE | Partner entrante | 40 | YES | YES |

#### Sezioni del Gruppo EME_RV_CAMBIO_ENTE_ESTERNO_SUPPORTO (Cambio Ente Esterno di Supporto)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento | Duplicabile |
|----------------|-------------|--------|---------------------|-------------|
| EME_RV_ENTE_USCENTE | Ente uscente | 10 | YES | YES |
| EME_RV_ENTE_ENTRANTE | Ente entrante | 40 | YES | YES |

#### Sezioni del Gruppo EME_RV_KA210_RIDISTRIBUZIONE_ATTIVITA (KA210 Ridistribuzione Attività)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento | Abilita Reject |
|----------------|-------------|--------|---------------------|---------------|
| EME_RV_KA210_MOTIVAZIONE | Motivazione conferma degli obiettivi previsti in candidatura | 10 | YES | YES |
| EME_RV_KA210_ACCORDO | Accordo tra i partner | 20 | YES | YES |

#### Sezioni del Gruppo EME_RV_KA220_VARIAZIONE_BUDGET (KA220 Variazione Budget)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento | Abilita Reject |
|----------------|-------------|--------|---------------------|---------------|
| EME_RV_KA220_MOTIVAZIONE | Motivazione conferma degli obiettivi previsti in candidatura | 10 | YES | YES |
| EME_RV_KA220_ACCORDO | Accordo tra i partner | 20 | YES | YES |
| EME_RV_KA220_RIP_BUDGET | Ripartizione budget tra work-package | 30 | YES | YES |

#### Sezioni del Gruppo EME_RV_MODIFICHE_PROGETTO (Modifiche al Progetto)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento | Abilita Reject |
|----------------|-------------|--------|---------------------|---------------|
| EME_RV_DATA_INIZIO | Cambio data inizio attività | 10 | YES | YES |
| EME_RV_PROROGA_DURATA_PROGETTO | Proroga Durata Progetto | 20 | YES | YES |
| EME_RV_FORZA_MAGGIORE | Inserire informazioni riguardanti la richiesta di forza maggiore | 40 | YES | YES |
| EME_RV_SOSPENSIONE_DURATA_PROGETTO | Sospensione Durata Progetto | 30 | YES | YES |
| EME_RV_EMENDAMENTO_UCRAINA | Emendamento Ucraina | 50 | YES | NO |

#### Sezioni del Gruppo EME_RV_KA121_INTERIM_AMENDMENT (KA121 Interim Amendment)

| Codice Sezione | Descrizione | Ordine | Richiede Emendamento | Abilita Reject |
|----------------|-------------|--------|---------------------|---------------|
| EME_RV_KA121_INT_AMEND_PROROGA | Proroga | 10 | YES | YES |
| EME_RV_KA121_INT_AMEND_BUDGET | Richiesta Aumento Budget Impact | 30 | YES | YES |
| EME_RV_KA121_INT_RIDUZIONE_BUDGET | Richiesta Riduzione Budget Impact | 20 | YES | YES |
| EME_RV_KA121_INT_EXP_ADD_GRANT_PROL | Explanation for prolongation and additional grant | 40 | YES | YES |
| EME_RV_KA121_INT_AMEND_OTHER_REQ | Other Requests | 50 | YES | YES |

### Attributi delle Sezioni

**Attributi principali**:
- `fl_minor_change`: Indica se la sezione è considerata un minor change (non richiede emendamento formale)
- `fl_richiede_emendamento`: Indica se la sezione richiede la generazione di un emendamento
- `fl_duplicabile`: Indica se la sezione può essere duplicata (es. per più partner)
- `fl_abilita_reject`: Indica se la sezione abilita il rigetto dell'emendamento
- `id_tipo`: Identificativo del tipo di emendamento associato
- `nr_ordine`: Ordine di visualizzazione all'interno del gruppo

### Allegati per Sezione

Il sistema definisce quali tipi di documento sono richiesti per ogni sezione attraverso la tabella `ops_chk_mtd_sezione_allegato`.

#### Visualizzazione Allegato "Ripartizione Attività" in Base al Tipo di Progetto

L'allegato **"Ripartizione attività"** (codice tipo documento: `EME_RIPART_KA2`) viene visualizzato solo per i progetti di tipo **KA2*** (KA210, KA220, KA221, KA222, ecc.).

**Logica implementata** in `ChkFormService.generateFormAllegati()`:
- Il sistema verifica il codice KA del progetto tramite `ProjectCodeInfo.from(projectCode).getCdKa()`
- Per progetti **KA2***: tutti gli allegati vengono visualizzati, inclusa la "Ripartizione attività"
- Per progetti **non KA2*** (es. KA1*, KA3*, KA121, KA131): l'allegato "Ripartizione attività" viene escluso dalla form
- Tutti gli altri allegati (Richiesta di variazione, Delega, Altro, ecc.) vengono visualizzati normalmente per tutti i progetti

#### Allegati Standard per Tutte le Variazioni

**Tipo documento**: Richiesta di variazione (obbligatorio, richiede firma, sostituibile)

Applicato a tutte le sezioni di variazione:
- EME_RV_DATI_ORG_DENOMINAZIONE
- EME_RV_DATI_ORG_INDIRIZZO_SEDE
- EME_RV_DATI_ORG_ASSETTO_CF
- EME_RV_DATI_ORG_PEC
- EME_RV_DATI_ORG_IBAN
- EME_RV_REFERENTE_RL
- EME_RV_REFERENTE_PC
- EME_RV_REFERENTE_OLS
- EME_RV_PARTNER_USCENTE
- EME_RV_PARTNER_ENTRANTE
- EME_RV_ENTE_USCENTE
- EME_RV_ENTE_ENTRANTE
- EME_RV_KA210_MOTIVAZIONE
- EME_RV_KA210_ACCORDO
- EME_RV_KA220_MOTIVAZIONE
- EME_RV_KA220_ACCORDO
- EME_RV_DATA_INIZIO
- EME_RV_PROROGA_DURATA_PROGETTO
- EME_RV_FORZA_MAGGIORE
- EME_RV_SOSPENSIONE_DURATA_PROGETTO
- EME_RV_EMENDAMENTO_UCRAINA
- EME_RV_KA121_INT_AMEND_PROROGA
- EME_RV_KA121_INT_AMEND_BUDGET
- EME_RV_KA121_INT_RIDUZIONE_BUDGET
- EME_RV_KA121_INT_EXP_ADD_GRANT_PROL

**Tipo documento**: Delega (opzionale, non richiede firma, sostituibile)

Applicato a tutte le sezioni di variazione per la delega del rappresentante legale:
- Tutte le sezioni di variazione sopra elencate
- Note: "Delega PER TUTTE LE VARIAZIONI"

**Tipo documento**: Altri tipi di file (opzionale, non richiede firma, sostituibile)

Applicato a tutte le sezioni di variazione per allegati aggiuntivi:
- Tutte le sezioni di variazione sopra elencate
- Note: "Altri tipi di file PER TUTTE LE VARIAZIONI"

#### Allegati Specifici per Sezioni Particolari

**Sezione EME_RV_REFERENTE_RL (Cambio Rappresentante Legale)**
- Mandato rappresentante legale (obbligatorio, non richiede firma, sostituibile)
- Documento identità rappresentante legale (obbligatorio, non richiede firma, sostituibile)

**Sezione EME_RV_FORZA_MAGGIORE (Forza Maggiore)**
- Documento forza maggiore (obbligatorio, non richiede firma, sostituibile)

**Sezione EME_RV_KA220_RIP_BUDGET (Ripartizione Budget KA220)**
- Documento ripartizione budget (obbligatorio, non richiede firma, sostituibile)

**Sezione EME_RV_PARTNER_USCENTE (Partner Uscente)**
- Mandato partner uscente (obbligatorio, non richiede firma, sostituibile)
- Documento identità partner uscente (obbligatorio, non richiede firma, sostituibile)
- Documento rinuncia partner (obbligatorio, non richiede firma, sostituibile)
- Documento accordo partner (obbligatorio, non richiede firma, sostituibile)
- Documento dichiarazione partner (obbligatorio, non richiede firma, sostituibile)
- Altri documenti (opzionale, non richiede firma, sostituibile)

**Sezione EME_RV_PARTNER_ENTRANTE (Partner Entrante)**
- Mandato partner entrante (obbligatorio, non richiede firma, sostituibile)
- Documento identità partner entrante (obbligatorio, non richiede firma, sostituibile)
- Documento accordo partner (obbligatorio, non richiede firma, sostituibile)
- Documento dichiarazione partner (obbligatorio, non richiede firma, sostituibile)
- Altri documenti (opzionale, non richiede firma, sostituibile)

#### Allegati per Sezioni di Checklist

**Sezione EME_CHK_KA121_INT_AMEND (Checklist KA121)**
- Richiesta di variazione (obbligatorio, richiede firma, sostituibile)

**Sezione EME_CHK_SOSPENSIONE_DURATA_PROGETTO (Checklist Sospensione)**
- Richiesta di variazione (obbligatorio, richiede firma, sostituibile)
- Documento forza maggiore (obbligatorio, non richiede firma, sostituibile)

**Sezione EME_CHK_CAMBIO_ASSETTO (Checklist Cambio Assetto)**
- Richiesta di variazione (obbligatorio, richiede firma, sostituibile)
- Altri tipi di file (opzionale, non richiede firma, sostituibile)

### Calcoli Automatici dei Campi

Il sistema supporta calcoli automatici configurabili per i campi delle variazioni, eliminando la necessità di logica hardcoded nel codice.

#### Tabella di Configurazione: ops_chk_mtd_campo_calcolo

La tabella `ops_chk_mtd_campo_calcolo` definisce le configurazioni per i calcoli automatici dei campi.

**Colonne principali**:
- `id_campo_calcolato`: ID del campo che viene calcolato (FK a `ops_chk_mtd_campo`)
- `cd_campo_trigger`: Codice del campo che attiva il calcolo
- `tp_calcolo`: Tipo di calcolo (SQL_QUERY, JAVA_FORMULA)
- `ds_calcolo_sql`: Query SQL per il calcolo (con placeholder)
- `ds_formula_java`: Formula Java (per implementazione futura)
- `nr_priorita`: Priorità di esecuzione del calcolo
- `dt_inizio_validita` / `dt_fine_validita`: Periodo di validità della configurazione

**Placeholder supportati nelle query SQL**:
- `{project_code}`: Codice del progetto
- `{cd_ka}`: Codice KA
- `{cd_rond}`: Codice round
- `{cd_settore}`: Codice settore
- `{yr_call}`: Anno di call
- `{action_type}`: Tipo di azione
- `:NOME_CAMPO`: Valore dinamico di un campo (es. `:EME_RV_MAP_CDIA_DATA_INIZIO`)

#### Logica di Esecuzione

Il servizio `ChkCampoModelEvaluator` gestisce i calcoli automatici:

1. Carica le configurazioni di calcolo per la sezione corrente
2. Verifica se i campi trigger hanno valori
3. Esegue il calcolo configurato (SQL o Java)
4. Aggiorna il valore del campo calcolato
5. Restituisce l'elenco dei campi calcolati

#### Campo Non Editabile

I campi calcolati automaticamente vengono impostati come non editabili (`editable: false`) solo nell'API di valutazione:

**API `/api/emendamenti/variazioni/campi/evaluate`** (`ChkCampoModelEvaluator`):
- Esegue i calcoli automatici basati sulla configurazione
- Imposta `editabile(false)` per i campi calcolati

Questo garantisce che i campi calcolati automaticamente non possano essere modificati manualmente dall'utente durante la valutazione.

Nota: L'API `/api/emendamenti/variazioni/get/{projectCode}` carica i dati salvati senza eseguire calcoli automatici. Il flag `editable` per questa API è determinato dallo stato dell'emendamento (es. BOZZA) e non dalla logica di calcolo automatico.

#### Esempio di Configurazione

Calcolo automatico della durata in mesi (`EME_RV_MAP_CDIA_MESI`) basato sulla data di inizio (`EME_RV_MAP_CDIA_DATA_INIZIO`):

```sql
INSERT INTO eplusop.ops_chk_mtd_campo_calcolo (
    id_campo_calcolato,
    cd_campo_trigger,
    tp_calcolo,
    ds_calcolo_sql,
    nr_priorita,
    dt_inizio_validita
) VALUES (
    (SELECT id FROM eplusop.ops_chk_mtd_campo WHERE cd_campo = 'EME_RV_MAP_CDIA_MESI'),
    'EME_RV_MAP_CDIA_DATA_INIZIO',
    'SQL_QUERY',
    'SELECT CAST(CAST(DATE_PART(''year'', AGE(p.project_end_date, TO_DATE(:EME_RV_MAP_CDIA_DATA_INIZIO, ''YYYY-MM-DD''))) * 12 + DATE_PART(''month'', AGE(p.project_end_date, TO_DATE(:EME_RV_MAP_CDIA_DATA_INIZIO, ''YYYY-MM-DD''))) AS INTEGER) AS TEXT)
FROM eplusop.eu_project p 
WHERE p.project_code = {project_code}',
    10,
    CURRENT_TIMESTAMP
);
```

Questa configurazione:
- Si attiva quando `EME_RV_MAP_CDIA_DATA_INIZIO` ha un valore
- Calcola i mesi tra la data di inizio e la data di fine del progetto
- Imposta automaticamente `EME_RV_MAP_CDIA_MESI` come non editabile

### Attributi degli Allegati

**Attributi principali**:
- `fl_obbligatorio`: Indica se l'allegato è obbligatorio per la sezione
- `fl_richiede_firma`: Indica se l'allegato richiede firma digitale
- `fl_sostituibile`: Indica se l'allegato può essere sostituito dopo il caricamento
- `nr_ordine`: Ordine di visualizzazione dell'allegato all'interno della sezione
- `nt_note`: Note aggiuntive sull'allegato
- `dt_inizio_validita` / `dt_fine_validita`: Periodo di validità della configurazione

#### Query di Selezione Valori (SELECT_QUERY)
Definisce query per popolare campi di tipo select dinamici.

#### Checklist di Valutazione (Metadati)
Definisce la struttura delle checklist istruttorie.

**Attributi principali**:
- Ambito di applicazione (variazione o contesto)
- Categoria funzionale
- Ordinamento

#### Stati dell'Emendamento
Definisce gli stati del ciclo di vita degli emendamenti.

| Codice Stato | Descrizione | Ordine | Stato Chiusura | Disabilitato |
|--------------|-------------|--------|----------------|-------------|
| BOZZA | In stato Bozza | 10 | NO | NO |
| INVIATA | Inviata ad AN | 20 | NO | NO |
| INCARIC | Presa in carico da AN | 30 | NO | NO |
| DAFIRM | Da Firmare | 40 | NO | NO |
| RIGETT | Rigettato | 50 | YES | NO |
| EMEND | Emendato | 60 | YES | NO |

**Flusso degli stati**:
1. **BOZZA**: L'emendamento inizialmente viene creato in stato BOZZA dal beneficiario
2. **INVIATA**: Il beneficiario invia l'emendamento all'Agenzia Nazionale
3. **INCARIC**: L'Agenzia Nazionale prende in carico l'emendamento per la valutazione
4. **DAFIRM**: L'emendamento è pronto per essere firmato dopo la valutazione positiva
5. **RIGETT**: L'emendamento viene rigettato (stato finale di chiusura)
6. **EMEND**: L'emendamento viene approvato e firmato (stato finale di chiusura)

**Attributi principali**:
- `cd_stato`: Codice univoco dello stato
- `dl_stato`: Descrizione dello stato
- `tp_tipo`: Tipo di oggetto (EMENDAMENTO)
- `nr_ordine`: Ordine di visualizzazione
- `fl_stato_chiusura`: Indica se lo stato è uno stato finale di chiusura
- `fl_disabilitato`: Indica se lo stato è disabilitato

#### Tipi di Checklist ed Emendamenti
Definisce i tipi di checklist e di emendamenti supportati dal sistema.

**Tipi di Checklist (CHECKLIST)**

| Codice Tipo | Descrizione | Ordine | Richiede Allegati Destinatario | Richiede Protocollo | Minor Change | Richiede Emendamento | Tipo Invio Mail |
|-------------|-------------|--------|-------------------------------|---------------------|-------------|---------------------|----------------|
| CHECKLIST_EMENDAMENTO | Checklist istruttoria per Variazioni ed Emendamenti | 1000 | NO | NO | NO | NO | NESSUNA |
| FINAL_REPORT | Checklist di valutazione Final Report | 1100 | NO | NO | NO | NO | NESSUNA |
| PR_RIP_ACC_PROGRESS_REPORT | Accreditation progress report | 100 | NO | NO | NO | NO | NESSUNA |
| PRE_RIP_PERIODIC_REPORT | Periodic report | 100 | NO | NO | NO | NO | NESSUNA |
| PRO_RIP_PROGRESS_REPORT | Progress report | 100 | NO | NO | NO | NO | NESSUNA |

**Tipi di Emendamento (EMENDAMENTO)**

| Codice Tipo | Descrizione | Ordine | Richiede Allegati Destinatario | Richiede Protocollo | Minor Change | Richiede Emendamento | Tipo Invio Mail | Tipo Doc Principale |
|-------------|-------------|--------|-------------------------------|---------------------|-------------|---------------------|----------------|---------------------|
| UNILAT_PV_BONARIA | Unilaterale presa visione bonaria | 100 | NO | NO | YES | NO | NESSUNA | Presa visione bonaria |
| UNILAT_PV_COORD | Unilaterale con firma Coordinatrice | 200 | NO | YES | NO | YES | PEO | Unilaterale coordinatrice |
| BILAT_FIRMA_DG | Bilaterale con firma DG | 300 | NO | YES | NO | YES | PEC | Bilaterale firma DG |
| IMPORTATO | Importato da URBI | 400 | NO | NO | YES | NO | NESSUNA | Importato URBI |

**Descrizione dei Tipi di Emendamento**:

- **UNILAT_PV_BONARIA**: Unilaterale presa visione bonaria - Minor change che non richiede emendamento formale, invio mail non richiesto
- **UNILAT_PV_COORD**: Unilaterale con firma Coordinatrice - Richiede emendamento formale con firma della coordinatrice, invio via PEO
- **BILAT_FIRMA_DG**: Bilaterale con firma DG - Richiede emendamento formale con firma del Direttore Generale, invio via PEC
- **IMPORTATO**: Importato da URBI - Minor change importato dal sistema URBI, non richiede emendamento formale

**Attributi principali**:
- `cd_tipo`: Codice univoco del tipo
- `dl_descrizione`: Descrizione del tipo
- `tp_tipo`: Tipo di oggetto (CHECKLIST o EMENDAMENTO)
- `fl_richiede_allegati_destinatario`: Indica se richiede allegati destinatario
- `fl_richiede_protocollo`: Indica se richiede protocollazione
- `fl_minor_change`: Indica se è un minor change (non richiede emendamento formale)
- `fl_richiede_emendamento`: Indica se richiede generazione di emendamento
- `tp_invio_tipo_mail`: Tipo di invio mail (NESSUNA, PEC, PEO)
- `id_tipo_doc_principale`: Identificativo del tipo documento principale associato
- `nr_ordine_visualizzazione`: Ordine di visualizzazione
- `fl_disabilitato`: Indica se il tipo è disabilitato
- `task_name`: Nome del task associato (per checklist specifiche)

#### Workflow di Transizione Stati
Definisce le transizioni di stato consentite per ogni tipo di emendamento e checklist.

**Workflow per UNILAT_PV_BONARIA (Unilaterale Presa Visione Bonaria)**

| Da | A | Richiede Checklist | Richiede Firma | Ruolo | Priorità |
|----|---|-------------------|----------------|-------|----------|
| BOZZA | INVIATA | NO | NO | Beneficiario | 1 |
| INVIATA | INCARIC | NO | NO | Agenzia Nazionale | 1 |
| INCARIC | EMEND | YES | NO | Agenzia Nazionale | 1 |
| INCARIC | RIGETT | NO | NO | Agenzia Nazionale | 1 |

**Workflow per UNILAT_PV_COORD (Unilaterale con Firma Coordinatrice)**

| Da | A | Richiede Checklist | Richiede Firma | Ruolo | Priorità |
|----|---|-------------------|----------------|-------|----------|
| BOZZA | INVIATA | YES | NO | Beneficiario | 1 |
| INVIATA | INCARIC | NO | NO | Agenzia Nazionale | 1 |
| INCARIC | DAFIRM | YES | NO | Agenzia Nazionale | 1 |
| DAFIRM | EMEND | NO | YES | Agenzia Nazionale | 1 |
| INCARIC | RIGETT | NO | NO | Agenzia Nazionale | 1 |
| DAFIRM | RIGETT | NO | NO | Agenzia Nazionale | 1 |

**Workflow per BILAT_FIRMA_DG (Bilaterale con Firma DG)**

| Da | A | Richiede Checklist | Richiede Firma | Ruolo | Priorità |
|----|---|-------------------|----------------|-------|----------|
| BOZZA | INVIATA | YES | NO | Beneficiario | 1 |
| INVIATA | INCARIC | NO | NO | Agenzia Nazionale | 1 |
| INCARIC | DAFIRM | YES | NO | Agenzia Nazionale | 1 |
| DAFIRM | EMEND | NO | YES | Agenzia Nazionale | 1 |
| INCARIC | RIGETT | NO | NO | Agenzia Nazionale | 1 |
| DAFIRM | RIGETT | NO | NO | Agenzia Nazionale | 1 |

**Workflow per UNILAT_PV_BONARIA (Coordinatore)**

| Da | A | Richiede Checklist | Richiede Firma | Ruolo | Priorità |
|----|---|-------------------|----------------|-------|----------|
| BOZZA | INVIATA | NO | NO | Coordinatore | 1 |

**Workflow per UNILAT_PV_COORD (Coordinatore)**

| Da | A | Richiede Checklist | Richiede Firma | Ruolo | Priorità |
|----|---|-------------------|----------------|-------|----------|
| BOZZA | INVIATA | YES | NO | Coordinatore | 1 |

**Workflow per BILAT_FIRMA_DG (Coordinatore)**

| Da | A | Richiede Checklist | Richiede Firma | Ruolo | Priorità |
|----|---|-------------------|----------------|-------|----------|
| BOZZA | INVIATA | YES | NO | Coordinatore | 1 |

**Workflow per CHECKLIST_EMENDAMENTO**

| Da | A | Richiede Checklist | Richiede Firma | Ruolo | Priorità |
|----|---|-------------------|----------------|-------|----------|
| (Stato specifico) | (Stato specifico) | NO | NO | (Nessun ruolo specifico) | 1 |

**Attributi principali**:
- `id_tipo`: Identificativo del tipo di emendamento/checklist
- `id_stato_from`: Stato di partenza
- `id_stato_to`: Stato di arrivo
- `fl_richiede_checklist`: Indica se la transizione richiede la compilazione della checklist
- `fl_richiede_firma`: Indica se la transizione richiede la firma
- `id_ruolo`: Identificativo del ruolo che può eseguire la transizione
- `nr_priorita`: Priorità della transizione
- `fl_attiva`: Indica se la transizione è attiva
- `dt_inizio_validita` / `dt_fine_validita`: Periodo di validità della transizione

#### Abilitazioni delle Sezioni per Settore e KA
Definisce quali sezioni sono abilitate per ogni combinazione di settore e Key Action (KA).

**Settori**:
- ADU: Adult Education (Educazione degli Adulti)
- SCH: School Education (Istruzione Scolastica)
- HED: Higher Education (Istruzione Superiore)

**Key Actions (KA)**:
- KA120: Erasmus+ Mobility of Individuals (Mobilità Individuale)
- KA121: Erasmus+ Mobility of Individuals in School Education (Mobilità nell'Istruzione Scolastica)
- KA122: Erasmus+ Mobility of Individuals in Adult Education (Mobilità nell'Educazione degli Adulti)
- KA130: Erasmus+ Mobility of Individuals in Higher Education (Mobilità nell'Istruzione Superiore)
- KA131: Erasmus+ Mobility of Individuals in Higher Education (Mobilità nell'Istruzione Superiore - Short-term)
- KA171: Erasmus+ Mobility of Individuals in Higher Education (Mobilità nell'Istruzione Superiore - Staff)
- KA210: Erasmus+ Cooperation Partnerships (Partenariati di Cooperazione)
- KA220: Erasmus+ Cooperation Partnerships (Partenariati di Cooperazione - Centres of Vocational Excellence)

**Sezioni Abilitate per Tutti i Settori e KA**

Le seguenti sezioni sono abilitate (YES) per tutte le combinazioni di settore e KA:
- EME_RV_DATI_ORG_DENOMINAZIONE (Cambio Denominazione)
- EME_RV_DATI_ORG_INDIRIZZO_SEDE (Cambio Indirizzo Sede)
- EME_RV_DATI_ORG_ASSETTO_CF (Cambio Assetto CF)
- EME_RV_DATI_ORG_PEC (Cambio PEC)
- EME_RV_REFERENTE_RL (Cambio Rappresentante Legale)
- EME_RV_REFERENTE_PC (Cambio Referente Progetto/Coordinatore)
- EME_RV_MEMBRO_CONSORZIO (Cambio Membro Consorzio)
- EME_RV_ENTE_ESTERNO_SUPPORTO (Cambio Ente Esterno di Supporto)

**Sezioni Abilitate Selettivamente**

**EME_RV_DATI_ORG_IBAN (Cambio IBAN)**:
- Abilitato per: ADU/SCH/HED in KA120, KA121, KA122, KA130, KA131, KA171, KA210, KA220
- Disabilitato per: ADU/SCH/HED in KA220 (per alcune configurazioni)

**EME_RV_REFERENTE_OLS (Cambio Referente OLS)**:
- Abilitato per: ADU/SCH/HED in KA120, KA121, KA122, KA130, KA131, KA171
- Disabilitato per: ADU/SCH/HED in KA210, KA220

**EME_RV_PARTNER_USCENTE (Partner Uscente)**:
- Disabilitato per: ADU/SCH in KA120, KA122
- Abilitato per: HED in KA130, ADU/SCH in KA121, KA210, KA220

**EME_RV_PARTNER_ENTRANTE (Partner Entrante)**:
- Disabilitato per: ADU/SCH in KA120, KA122
- Abilitato per: HED in KA130, ADU/SCH in KA121, KA210, KA220

**EME_RV_KA210_MOTIVAZIONE (Motivazione KA210)**:
- Abilitato per: ADU/SCH in KA210
- Disabilitato per: ADU/SCH/HED in KA120, KA121, KA122, KA130, KA131, KA171, KA220 (eccetto KA210)

**EME_RV_KA220_MOTIVAZIONE (Motivazione KA220)**:
- Abilitato per: ADU/SCH/HED in KA220
- Disabilitato per: ADU/SCH in KA120, KA122

**EME_RV_KA121_INT_AMEND (KA121 Interim Amendment)**:
- Abilitato per: ADU/SCH in KA121
- Disabilitato per: ADU/SCH/HED in KA120, KA122, KA130, KA131, KA171, KA210, KA220

**EME_RV_KA121_INT_RIDUZIONE_BUDGET (KA121 Riduzione Budget)**:
- Abilitato per: HED in KA130, ADU/SCH in KA121
- Disabilitato per: ADU/SCH/HED in KA120, KA122, KA131, KA171, KA210, KA220

**EME_RV_KA121_INT_EXP_ADD_GRANT_PROL (KA121 Exp Additional Grant Prolongation)**:
- Abilitato per: ADU/SCH in KA121
- Disabilitato per: ADU/SCH/HED in KA120, KA122, KA130, KA131, KA171, KA210, KA220

**Attributi principali**:
- `id_sezione`: Identificativo della sezione
- `yr_call`: Anno di call (NULL per tutti gli anni)
- `cd_round`: Codice round (NULL per tutti i round)
- `cd_settore`: Codice settore (ADU, SCH, HED)
- `cd_ka`: Codice Key Action (KA120, KA121, KA122, KA130, KA131, KA171, KA210, KA220)
- `fl_abilitato`: Indica se la sezione è abilitata (YES/NO)
- `dt_inizio_validita` / `dt_fine_validita`: Periodo di validità della configurazione

#### Associazioni Tipo-Sezione
Definisce quali sezioni sono associate a ciascun tipo di checklist o emendamento.

**Associazioni Configurate**:

| Tipo | Sezione | Attiva |
|------|---------|--------|
| CHECKLIST_EMENDAMENTO | EME_CHK_DATI_PROGETTO (Dati Progetto) | YES |

**Attributi principali**:
- `id_tipo`: Identificativo del tipo di checklist o emendamento
- `id_sezione`: Identificativo della sezione associata
- `fl_attiva`: Indica se l'associazione è attiva

#### Associazioni Variazione-Sezione
Definisce quali sezioni sono associate a ciascun tipo di variazione.

**Struttura delle Associazioni**

Ogni tipo di variazione è associato a:
1. Una sezione specifica per il tipo di variazione (sezione dedicata)
2. Una sezione comune (sezione generica applicabile a tutte le variazioni)

**Sezione Comune**
La sezione con codice `23cf2c6a-328c-4646-a364-9d523866786d` è associata a tutti i tipi di variazione configurati, rappresentando una sezione di dati o allegati comune a tutte le variazioni.

**Associazioni Configurate (Esempi)**

| Tipo Variazione | Sezione Specifica | Sezione Comune |
|-----------------|-------------------|----------------|
| Cambio Denominazione | Dati Progetto | Sezione Comune |
| Cambio Referente RL | Referente Legale | Sezione Comune |
| Cambio Referente PC | Referente Progetto | Sezione Comune |
| Cambio Referente OLS | Referente OLS | Sezione Comune |
| Cambio Membro Consorzio | Membro Consorzio | Sezione Comune |
| Cambio Ente Esterno | Ente Esterne | Sezione Comune |
| Cambio Partner | Partner Change | Sezione Comune |
| Modifiche Progetto | Modifiche Progetto | Sezione Comune |
| KA210 Ridistribuzione | KA210 Motivazione | Sezione Comune |
| KA220 Variazione Budget | KA220 Motivazione | Sezione Comune |
| KA121 Interim Amendment | KA121 Interim | Sezione Comune |

**Attributi principali**:
- `id_variazione`: Identificativo del tipo di variazione
- `id_sezione`: Identificativo della sezione associata
- `fl_attiva`: Indica se l'associazione è attiva

#### Item di Checklist
Ogni checklist è composta da item ordinati e attivabili.

**Per ogni item è possibile configurare**:
- Tipo dato richiesto
- Obbligatorietà
- Obbligo di motivazione in caso di esito KO
- Possibilità di attivare richiesta integrazione

### Tipi di Dato dei Campi

Il sistema supporta i seguenti tipi di dato per i campi delle checklist:

- **BOOLEAN**: Campo booleano (Sì/No)
- **TEXT**: Campo di testo libero
- **DATE**: Campo data
- **NUMBER**: Campo numerico
- **SELECT_QUERY**: Campo select popolato da query SQL dinamica
- **HIDDEN_TEXT**: Campo di testo nascosto (per integrazioni KA121)

### Campi delle Checklist per Sezione

#### Sezione ASS - Cambio Rappresentante Legale
- `EME_CHK_ASS_ALLEGATO`: È presente un allegato valido (per organizzazioni non pubbliche)
- `EME_CHK_ASS_ASSETTO_ORS`: I dati risultano coerenti con il sistema ORS
- `EME_CHK_ASS_NUOVO_CF`: È riportato il nuovo codice fiscale o la nuova ragione sociale o la nuova natura giuridica
- `EME_CHK_DEN_FIRMA_RL_DELEGATO`: La richiesta è firmata dal Rappresentante Legale/Delegato (BOOLEAN)

#### Sezione CA - Cambio Partner (Rinuncia)
- `EME_CHK_CA_DENOM_PARTNER_USC`: È riportata la denominazione del partner uscente
- `EME_CHK_CA_DATA_RINUNCIA`: È riportata la data della rinuncia
- `EME_CHK_CA_RINUNCIA_FIRMATA`: La rinuncia è firmata dal rappresentante legale
- `EME_CHK_CA_RINUNCIA_MOTIVATA`: La rinuncia è motivata
- `EME_CHK_CA_FIRMA_COMUNICAZIONE`: La comunicazione è firmata digitalmente
- `EME_CHK_CA_SPESE_PARTNER_USC`: È indicato se il partner uscente ha sostenuto spese
- `EME_CHK_CA_INDICAZIONE_PARTNER`: Sono indicati i partner rinunciatari o subentranti (nome, città, Paese)
- `EME_CHK_CA_INDICAZIONE_DATE`: Sono indicate le date di rinuncia o subentro
- `EME_CHK_CA_COERENZA_DATE`: Le date risultano coerenti
- `EME_CHK_CA_RIPARTIZIONE_BUDGET`: È indicata la nuova ripartizione del budget
- `EME_CHK_CA_NUOVO_PARTNER`: È indicato che il nuovo partner prende in carico attività e finanziamenti
- `EME_CHK_CA_FL_ACCORDO_VALIDO`: Accordo tra i partner valido
- `EME_CHK_CA_FL_ALLEGATO_RINUNCIA`: Allegato rinuncia formale del partner uscente presente

#### Sezione CUP - Cambio CUP
- `EME_CHK_CUP_NUOVO_CUP`: È riportato il nuovo CUP
- `EME_CHK_CUP_ORS`: Il CUP risulta valido

#### Sezione DEN - Cambio Denominazione
- `EME_CHK_DEN_DENOMINAZIONE_PRESENTE`: È riportata la nuova denominazione
- `EME_CHK_DEN_DOCUMENTO_SUPPORTO`: È presente documentazione a supporto
- `EME_CHK_DEN_ORS_DENOMINAZIONE`: I dati risultano coerenti con il sistema ORS

#### Sezione EU - Eliminazione Organizzazione
- `EME_CHK_EU_MOTIVAZIONE`: È riportata una motivazione valida per l'eliminazione dell'organizzazione
- `EME_CHK_EU_DATI`: I dati dell'organizzazione uscente risultano validi

#### Sezione EUP - Presa Visione
- `EME_CHK_EU_PRESA_VISIONE`: La variazione è stata visionata

#### Sezione FM - Forza Maggiore
- `EME_CHK_FM_ALLEGATI`: Sono presenti eventuali allegati validi
- `EME_CHK_FM_MOTIVAZIONE_FORZA_MAGGIORE`: È riportata una motivazione valida

#### Sezione IBAN - Cambio Coordinate Bancarie
- `EME_CHK_IBAN_NUOVO_IBAN`: È riportato il nuovo IBAN commerciale o IBAN TU
- `EME_CHK_IBAN_ORS`: L'IBAN risulta valido

#### Sezione IS - Cambio Indirizzo Sede
- `EME_CHK_IS_NUOVO_INDIRIZZO`: È riportato il nuovo indirizzo completo
- `EME_CHK_IS_VALIDITA_INDIRIZZO`: L'indirizzo risulta valido
- `EME_CHK_IS_ORS_INDIRIZZO`: I dati risultano coerenti tra sistema MyErasmus e sistema ORS

#### Sezione KA210 - Variazione Budget KA210
- `EME_CHK_KA210_MOTIVAZIONE`: È riportata una motivazione valida
- `EME_CHK_KA210_ACCORDO`: Risulta presente l'accordo tra i partner
- `EME_CHK_KA210_ALLEGATO`: È incluso l'allegato di ripartizione

#### Sezione KA220 - Variazione Budget KA220
- `EME_CHK_KA220_MOTIVAZIONE`: È riportata una motivazione valida
- `EME_CHK_KA220_ACCORDO`: Risulta presente l'accordo tra i partner
- `EME_CHK_KA220_ALLEGATO`: È incluso l'allegato di ripartizione

#### Sezione MOD - Modifica Durata/Date Progetto
- `EME_CHK_MOD_DATA_INIZIO`: La nuova data di inizio progetto rientra nel periodo previsto dal calendario europeo
- `EME_CHK_MOD_DATA_FINE`: La nuova data di fine progetto rientra nella data limite prevista dal calendario europeo
- `EME_CHK_MOD_NUOVA_DURATA`: La nuova durata del progetto rispetta i limiti previsti dal programma
- `EME_CHK_MOD_MOTIVAZIONE`: La motivazione risulta valida
- `EME_CHK_MOD_OBIETTIVI`: Gli obiettivi del progetto risultano mantenuti o migliorati
- `EME_CHK_MOD_ACCORDO_PARTNER`: Risulta presente un accordo tra i partner

#### Sezione OLS - Cambio Persona di Contatto (Staff)
- `EME_CHK_OLS_KA1_NOME`: È riportato il nuovo nome
- `EME_CHK_OLS_KA1_COGNOME`: È riportato il nuovo cognome
- `EME_CHK_OLS_KA1_MAIL`: È riportata la nuova e-mail
- `EME_CHK_OLS_KA1_TELEFONO`: È riportato il nuovo numero di telefono
- `EME_CHK_OLS_KA1_DATA_SERVIZIO`: È riportata la nuova data di presa di servizio

#### Sezione PAR - Subentro Partner
- `EME_CHK_PAR_DENOM_PARTNER_SUB`: È riportata la denominazione del partner subentrante
- `EME_CHK_PAR_DATA_RICHIESTA`: È riportata la data della richiesta
- `EME_CHK_PAR_DATI_COMPLETI`: La richiesta è completa di tutti i dati dell'organizzazione
- `EME_CHK_PAR_FIRMA_RAPP`: La richiesta è firmata dal rappresentante legale
- `EME_CHK_PAR_FIRMA_CORD`: Il mandato è firmato dal coordinatore
- `EME_CHK_PAR_FIRMA_RL`: Il mandato è firmato dal rappresentante legale del partner subentrante
- `EME_CHK_PAR_COMPONENTI_PARTENARIATO`: È verificato il rispetto del numero minimo di componenti del partenariato
- `EME_CHK_PAR_BUDGET`: È indicato il budget assegnato
- `EME_CHK_PAR_BUDGET_ASSEGNATO`: Il budget del partner uscente è assegnato al nuovo partner
- `EME_CHK_PAR_BUDGET_RIDISTRIBUITO`: Il budget del partner uscente è ridistribuito tra i partner rimanenti

#### Sezione PEC - Cambio PEC
- `EME_CHK_PEC_NUOVA_PEC`: È riportato il nuovo indirizzo PEC
- `EME_CHK_PEC_VALIDA`: L'indirizzo PEC risulta valido
- `EME_CHK_PEC_ORS_PEC`: I dati risultano coerenti con il sistema ORS

#### Sezione PU - Rinuncia Partner
- `EME_CHK_PU_NOME_PARTNER_USCENTE`: Denominazione partner uscente
- `EME_CHK_PU_PAESE_PARTNER_USCENTE`: Paese partner uscente
- `EME_CHK_PU_DATA_RINUNCIA`: Data di rinuncia
- `EME_CHK_PU_FL_PARTNER_ESISTENTE`: Partner uscente presente nell'accordo originario
- `EME_CHK_PU_FL_RINUNCIA_MOTIVATA`: Motivazione della rinuncia adeguata

#### Sezione REF - Cambio Referente di Progetto
- `EME_CHK_REF_NOME`: Nome
- `EME_CHK_REF_COGNOME`: Cognome
- `EME_CHK_REF_EMAIL`: Email
- `EME_CHK_REF_TELEFONO`: Telefono
- `EME_CHK_REF_TITOLO`: Titolo
- `EME_CHK_REF_POSIZIONE`: Posizione
- `EME_CHK_REF_DATA_DI_SERVIZIO`: Data di presa servizio

#### Sezione PARERE - Parere Generale
- `EME_CHK_PARERE`: Parere (Positivo/Negativo)
- `EME_CHK_PARERE_MOTIVAZIONE`: Se negativo, indicare perché

#### Sezione RL - Cambio Rappresentante Legale
- `EME_CHK_RL_TELEFONO`: È riportato il nuovo numero di telefono

### Campi di Variazione (RV) per Tipologia

#### RV_CMC_PE - Subentro Partner (Compilazione)
- `EME_RV_CMC_PE_DENOMINAZIONE`: Denominazione partner subentrante
- `EME_RV_CMC_PE_PAESE`: Paese partner subentrante
- `EME_RV_CMC_PE_NOME_RL`: Nome Rappresentante Legale
- `EME_RV_CMC_PE_COGNOME_RL`: Cognome Rappresentante Legale
- `EME_RV_CMC_PE_MAIL_RL`: Mail Rappresentante Legale (con validazione regexp: `^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$`)
- `EME_RV_CMC_PE_TELEFONO_RL`: Telefono Rappresentante Legale (con validazione regexp: `^[+]?[0-9\s-]{8,20}$`)
- `EME_RV_CMC_PE_NOME_PC`: Nome Persona di contatto
- `EME_RV_CMC_PE_COGNOME_PC`: Cognome Persona di Contatto
- `EME_RV_CMC_PE_MAIL_PC`: Mail Persona di Contatto (con validazione regexp: `^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$`)
- `EME_RV_CMC_PE_TELEFONO_PC`: Telefono Persona di Contatto (con validazione regexp: `^[+]?[0-9\s-]{8,20}$`)
- `EME_RV_CMC_PE_DATA_DA`: Data del subentro
- `EME_RV_CMC_PE_MOTIVAZIONE`: Motivazione
- `EME_RV_CMC_PE_OBIETTIVI`: Obiettivi del progetto

#### RV_CMC_PU - Rinuncia Partner (Compilazione)
- `EME_RV_CMC_PU_DENOMINAZIONE`: Denominazione Partner uscente (SELECT_QUERY)
- `EME_RV_CMC_PU_PAESE`: Paese (SELECT_QUERY)
- `EME_RV_CMC_PU_DATA`: Data di rinuncia
- `EME_RV_CMC_PU_DATA_A`: Data del subentro
- `EME_RV_CMC_PU_MOTIVAZIONE`: Motivazione
- `EME_RV_CMC_PU_SPESE_SOSTENUTE`: Eventuali spese già sostenute
- `EME_RV_CMC_PU_RIPARTIZIONE_ATTIVITA`: Ripartizione attività (solo KA2)

#### RV_CRO_CRL - Cambio Rappresentante Legale (Compilazione)
- `EME_RV_CRO_CRL_NOME`: Nome
- `EME_RV_CRO_CRL_COGNOME`: Cognome
- `EME_RV_CRO_CRL_EMAIL`: Email
- `EME_RV_CRO_CRL_TELEFONO`: Telefono
- `EME_RV_CRO_CRL_DATA_PRESA_SERVIZIO`: Data presa servizio
- `EME_RV_CRO_CRL_TITOLO`: Titolo
- `EME_RV_CRO_CRL_POSIZIONE`: Posizione

#### RV_OLS - Cambio Persona di Contatto (Compilazione)
- `EME_RV_OLS_NOME`: Nome
- `EME_RV_OLS_COGNOME`: Cognome
- `EME_RV_OLS_EMAIL`: Email
- `EME_RV_OLS_TELEFONO`: Telefono
- `EME_RV_OLS_DATA_DI_SERVIZIO`: Data di presa servizio
- `EME_RV_OLS_TITOLO`: Titolo
- `EME_RV_OLS_POSIZIONE`: Posizione

#### RV_REF - Cambio Referente di Progetto (Compilazione)
- `EME_RV_REF_NOME`: Nome
- `EME_RV_REF_COGNOME`: Cognome
- `EME_RV_REF_EMAIL`: Email
- `EME_RV_REF_TELEFONO`: Telefono
- `EME_RV_REF_TITOLO`: Titolo
- `EME_RV_REF_POSIZIONE`: Posizione
- `EME_RV_REF_DATA_DI_SERVIZIO`: Data di presa servizio

#### RV_CDO_CAO - Cambio Assetto (Compilazione)
- `EME_RV_CDO_CAO_CODICE_FISCALE`: Codice Fiscale
- `EME_RV_CDO_CAO_NATURA_GIURIDICA`: Natura Giuridica
- `EME_RV_CDO_CAO_RAGIONE_SOCIALE`: Ragione Sociale
- `EME_RV_CDO_CIP_INDIRIZZO_PEC`: Nuovo Indirizzo PEC (TEXT, regex email)
- `EME_RV_CDO_CCB_IBAN_TU`: Codice IBAN TU (TEXT, regex IBAN TU)
- `EME_RV_CDO_CCB_IBAN_COMMERCIALE`: Nuovo codice IBAN commerciale (TEXT, regex IBAN)
- `EME_RV_CDO_CCB_INTESTATARIO`: Intestatario del conto coincidente con l'Ente beneficiario (BOOLEAN)
- `EME_RV_CDO_CCB_CC_INTESTATARIO`: c/c dell'Organizzazione (HIDDEN_TEXT)
- `EME_RV_CDO_CCB_ISTITUTO_BANCARIO`: Istituto Bancario (HIDDEN_TEXT)
- `EME_RV_CDO_CIS_NAZIONE`: Nazione (SELECT_QUERY)
- `EME_RV_CDO_CIS_PROVINCIA`: Provincia (SELECT_QUERY)
- `EME_RV_CDO_CIS_CITTA`: Città (TEXT)
- `EME_RV_CDO_CIS_VIA`: Indirizzo (TEXT)
- `EME_RV_CDO_CIS_CIVICO`: Civico (TEXT)
- `EME_RV_CDO_CIS_CAP`: CAP (TEXT)

#### RV_CDO_CD - Cambio Data Inizio Attività (Compilazione)
- `EME_RV_MAP_CDIA_DATA_INIZIO`: Nuova data inizio attività (DATE)
- `EME_RV_MAP_CDIA_MESI`: Durata in mesi del Progetto (TEXT, READ-ONLY, calcolato automaticamente)
- `EME_RV_MAP_CDIA_DATA_FINE`: Nuova data fine attività (DATE, READ-ONLY, calcolato automaticamente)

#### RV_CDO_CIS - Cambio Indirizzo Sede (Compilazione)
- `EME_RV_CDO_CIS_NAZIONE`: Nazione (SELECT_QUERY)
- `EME_RV_CDO_CIS_PROVINCIA`: Provincia (SELECT_QUERY)
- `EME_RV_CDO_CIS_CITTA`: Città (TEXT)
- `EME_RV_CDO_CIS_VIA`: Indirizzo (TEXT)
- `EME_RV_CDO_CIS_CIVICO`: Civico (TEXT)
- `EME_RV_CDO_CIS_CAP`: CAP (TEXT)
- `EME_RV_CDO_CIS_DICHIARO_ORS`: Dichiaro che i dati in ORS sono stati aggiornati (BOOLEAN, obbligatorio)

#### RV_CDO_CCB - Cambio Coordinate Bancarie (Compilazione)
- `EME_RV_CDO_CCB_IBAN_TU`: Codice IBAN TU (TEXT, regex IBAN TU)
- `EME_RV_CDO_CCB_IBAN_COMMERCIALE`: Nuovo codice IBAN commerciale (TEXT, regex IBAN)
- `EME_RV_CDO_CCB_INTESTATARIO`: Intestatario del conto coincidente con l'Ente beneficiario (BOOLEAN)
- `EME_RV_CDO_CCB_CC_INTESTATARIO`: c/c dell'Organizzazione (HIDDEN_TEXT)
- `EME_RV_CDO_CCB_ISTITUTO_BANCARIO`: Istituto Bancario (HIDDEN_TEXT)
- `EME_RV_CDO_CCB_DICHIARO_ORS`: Dichiaro che i dati in ORS sono stati aggiornati (BOOLEAN, obbligatorio)

#### RV_CDO_CIP - Cambio PEC (Compilazione)
- `EME_RV_CDO_CIP_INDIRIZZO_PEC`: Nuovo Indirizzo PEC (TEXT, regex email)
- `EME_RV_CDO_CIP_DICHIARO_ORS`: Dichiaro che i dati in ORS sono stati aggiornati (BOOLEAN, obbligatorio)

#### RV_CDO_CDIA - Cambio Data Inizio Attività (Compilazione)
- `EME_RV_MAP_CDIA_DATA_INIZIO`: Nuova data inizio attività (DATE)
- `EME_RV_MAP_CDIA_MESI`: Durata in mesi del Progetto (TEXT, READ-ONLY, calcolato automaticamente)
- `EME_RV_MAP_CDIA_DATA_FINE`: Nuova data fine attività (DATE, READ-ONLY, calcolato automaticamente)

#### RV_MAP_PDP - Proroga Durata Progetto (Compilazione)
- `EME_RV_MAP_PDP_DURATA_PROROGA`: Mesi in aggiunta (NUMBER, regex: `^[1-9]\d*$` - accetta solo numeri interi positivi maggiori di zero)
- `EME_RV_MAP_PDP_NUOVA_DURATA`: Nuova Durata (NUMBER, READ-ONLY, calcolato automaticamente)
- `EME_RV_MAP_PDP_DATA_FINE`: Nuova Data Fine Progetto (DATE, READ-ONLY, calcolato automaticamente)

#### RV_MAP - Modifica Date Progetto (Compilazione)
- `EME_RV_MAP_CDIA_DATA_INIZIO`: Nuova data inizio attività
- `EME_RV_MAP_CDIA_MESI`: Durata in mesi del Progetto
- `EME_RV_MAP_CDIA_MOTIVAZIONE`: Motivazione
- `EME_RV_MAP_CDIA_ACCORDO`: Accordo tra i partner
- `EME_RV_MAP_PDP_DURATA_PROROGA`: Mesi in aggiunta
- `EME_RV_MAP_PDP_NUOVA_DURATA`: Nuova Durata
- `EME_RV_MAP_PDP_MOTIVAZIONE`: Motivazione
- `EME_RV_MAP_SDP_DURATA_SOSPENSIONE`: Data inizio sospensione
- `EME_RV_MAP_SDP_MESI_SOSPESI`: Numero di mesi sospensione attività
- `EME_RV_MAP_SDP_RIPRESA_ATTIVITA`: Data ripresa attività
- `EME_RV_MAP_SDP_MOTIVAZIONE`: Motivazione
- `EME_RV_MAP_SDP_ACCORDO`: Accordo tra i partner
- `EME_RV_MAP_RFM_MOTIVAZIONE`: Motivazione

#### RV_KA210 - Variazione Budget KA210 (Compilazione)
- `EME_RV_KA210_MOTIVAZIONE`: Motivazione
- `EME_RV_KA210_ACCORDO`: Accordo tra i partner

#### RV_KA220 - Variazione Budget KA220 (Compilazione)
- `EME_RV_KA220_MOTIVAZIONE`: Motivazione
- `EME_RV_KA220_ACCORDO`: Accordo

#### RV_CUP - Cambio CUP (Compilazione)
- `EME_RV_CUP_NUOVO_CUP`: Nuovo Cup

#### RV_EU - Eliminazione Organizzazione (Compilazione)
- `EME_RV_EU_PROGETTI`: Seleziona i progetti (SELECT_QUERY)
- `EME_RV_EU_MOTIVAZIONE`: Motivazione

#### RV_CEES - Subentro/Rinuncia Partner (Compilazione)
- `EME_RV_CEES_EED_DATA_DA`: Data del subentro
- `EME_RV_CEES_EED_MOTIVAZIONE`: Motivazione
- `EME_RV_CEES_EU_MOTIVAZIONE`: Motivazione
- `EME_RV_CEES_EUA_DATA_A`: Data Entrante
- `EME_RV_CEES_EUD_DATA_DA`: Data Uscente

#### RV_KA121 - Integrazioni KA121 (Compilazione)
- `EME_RV_KA121_INT_AME_UNI_COST_ITEMS`: Additional grant requested for unit cost items (EUR) - HIDDEN_TEXT
- `EME_RV_KA121_INT_AME_REAL_COST_ITEMS`: Additional grant requested for real cost items (EUR) - HIDDEN_TEXT
- `EME_RV_KA121_AME_INT_REQ_PROL`: Requested prolongation to 24 months - HIDDEN_TEXT
- `EME_RV_KA121_AME_INT_EXP_GRANT_PROL`: Explanation for prolongation - HIDDEN_TEXT
- `EME_RV_KA121_AME_INT_OTH_REQ`: Other requests - HIDDEN_TEXT

### Regole di Condizionalità dei Campi

Il sistema supporta regole di condizionalità (tabella `ops_chk_mtd_campo_rule`) che permettono di modificare dinamicamente il comportamento dei campi in base al valore di altri campi. Le regole sono valutate in ordine di priorità (`nr_priorita`).

#### Regole per Parere e Motivazione

**Campo**: `EME_CHK_PARERE_MOTIVAZIONE` (motivazione del parere)

| Condizione | Campo Condizione | Valore | Tipo Risultato | Obbligatorio | Priorità |
|------------|------------------|--------|----------------|-------------|----------|
| Parere positivo | EME_CHK_PARERE | Positivo | HIDDEN_TEXT | NO | 1 |
| Parere negativo | EME_CHK_PARERE | Negativo | TEXT | YES | 2 |

**Comportamento**: Il campo motivazione è nascosto quando il parere è positivo, e diventa obbligatorio (TEXT) quando il parere è negativo.

#### Regole per Cambio Coordinate Bancarie

**Campo**: `EME_RV_CDO_CCB_INTESTATARIO` (intestatario conto)

| Condizione | Campo Condizione | Valore | Tipo Risultato | Obbligatorio | Priorità |
|------------|------------------|--------|----------------|-------------|----------|
| Non intestato all'ente | EME_RV_CDO_CCB_INTESTATARIO | NO | TEXT | YES | 1 |
| Intestato all'ente | EME_RV_CDO_CCB_INTESTATARIO | YES | HIDDEN_TEXT | NO | 2 |

**Comportamento**: Se il conto non è intestato all'ente, è richiesto di specificare l'intestatario. Se è intestato all'ente, il campo è nascosto.

#### Regole per Cambio Indirizzo Sede (Nazione)

**Campi**: `EME_RV_CDO_CIS_PROVINCIA`, `EME_RV_CDO_CIS_CITTA`, `EME_RV_CDO_CIS_CAP`

| Condizione | Campo Condizione | Valore | Tipo Risultato | Query SQL | Obbligatorio | Priorità |
|------------|------------------|--------|----------------|-----------|-------------|----------|
| Nazione Italia | EME_RV_CDO_CIS_NAZIONE | ITALIA | SELECT_QUERY | Query province | YES | 1 |
| Nazione estera | EME_RV_CDO_CIS_NAZIONE | !=ITALIA | TEXT | NULL | YES | 2 |

**Query SQL per provincia**:
```sql
SELECT amtp.cd_sigla as lable, amtp.nm_provincia as value
FROM eplusop.apl_mtd_trt_province amtp
ORDER BY lable
```

**Regola per Comune**:
| Condizione | Campo Condizione | Valore | Tipo Risultato | Query SQL | Obbligatorio | Priorità |
|------------|------------------|--------|----------------|-----------|-------------|----------|
| Nazione Italia | EME_RV_CDO_CIS_NAZIONE | ITALIA | SELECT_QUERY | Query comuni per provincia | YES | 1 |
| Nazione estera | EME_RV_CDO_CIS_NAZIONE | !=ITALIA | TEXT | NULL | YES | 2 |

**Query SQL per comune**:
```sql
SELECT amtc.nm_comune as lable, amtc.nm_comune as value
FROM eplusop.apl_mtd_trt_comuni amtc
WHERE amtc.cd_provincia = :EME_RV_CDO_CIS_PROVINCIA
ORDER BY value
```

**Regola per CAP**:
| Condizione | Campo Condizione | Valore | Tipo Risultato | Query SQL | Obbligatorio | Priorità |
|------------|------------------|--------|----------------|-----------|-------------|----------|
| Nazione Italia | EME_RV_CDO_CIS_NAZIONE | ITALIA | SELECT_QUERY | Query CAP per comune | YES | 1 |
| Nazione estera | EME_RV_CDO_CIS_NAZIONE | !=ITALIA | TEXT | NULL | YES | 2 |

**Query SQL per CAP**:
```sql
SELECT amtc.cd_cap as lable, amtc.cd_cap as value
FROM eplusop.apl_mtd_trt_comuni amtc
WHERE amtc.nm_comune = :EME_RV_CDO_CIS_CITTA
ORDER BY value
```

#### Campi Calcolati Automaticamente

Alcuni campi vengono calcolati automaticamente dal sistema in base ad altri valori inseriti, senza intervento manuale dell'utente.

**EME_RV_PROROGA_DURATA_PROGETTO (Proroga Durata Progetto)**

| Campo | Codice Campo | Tipo | Comportamento |
|-------|--------------|------|--------------|
| Mesi in aggiunta | EME_RV_MAP_PDP_DURATA_PROROGA | NUMBER | Campo modificabile dall'utente |
| Nuova Durata | EME_RV_MAP_PDP_NUOVA_DURATA | NUMBER | Campo READ-ONLY, calcolato automaticamente |
| Nuova Data Fine Progetto | EME_RV_MAP_PDP_DATA_FINE | DATE | Campo READ-ONLY, calcolato automaticamente |

**Logica di Calcolo per Nuova Durata**:
Il campo "Nuova Durata" (EME_RV_MAP_PDP_NUOVA_DURATA) viene calcolato automaticamente come somma di:
- Durata originale del progetto (da eu_project.duration_in_months)
- Mesi in aggiunta (EME_RV_MAP_PDP_DURATA_PROROGA - inseriti dall'utente)

Query SQL:
```sql
SELECT CAST(p.duration_in_months + CAST(:EME_RV_MAP_PDP_DURATA_PROROGA AS INTEGER) AS TEXT)
FROM eplusop.eu_project p
WHERE p.project_code = '{project_code}'
LIMIT 1
```

**Logica di Calcolo per Nuova Data Fine Progetto**:
Il campo "Nuova Data Fine Progetto" (EME_RV_MAP_PDP_DATA_FINE) viene calcolato automaticamente come:
- Data inizio progetto + (durata originale + mesi aggiuntivi) * 1 mese - 1 giorno

Query SQL:
```sql
SELECT TO_CHAR(p.project_start_date + (p.duration_in_months + CAST(:EME_RV_MAP_PDP_DURATA_PROROGA AS INTEGER)) * INTERVAL '1 month' - INTERVAL '1 day', 'YYYY-MM-DD')
FROM eplusop.eu_project p
WHERE p.project_code = '{project_code}'
LIMIT 1
```

**Validazioni**:
- Il campo "Mesi in aggiunta" non può essere negativo (condizione `>=0` configurata in `ops_chk_mtd_campo_rule`)

**Attributi principali**:
- Campo trigger: Mesi in aggiunta (EME_RV_MAP_PDP_DURATA_PROROGA)
- Campo calcolato: Nuova Durata (EME_RV_MAP_PDP_NUOVA_DURATA - READ-ONLY)
- Campo calcolato: Nuova Data Fine Progetto (EME_RV_MAP_PDP_DATA_FINE - READ-ONLY)
- Tipo di calcolo: SQL_QUERY
- Configurazione: `ops_chk_mtd_campo_calcolo`
- Validazione: `ops_chk_mtd_campo_rule` con condizione `>=0`

**EME_RV_SOSPENSIONE_DURATA_PROGETTO (Sospensione Durata Progetto)**

| Campo | Codice Campo | Tipo | Comportamento |
|-------|--------------|------|--------------|
| Data inizio sospensione | EME_RV_MAP_SDP_DURATA_SOSPENSIONE | DATE | Campo modificabile dall'utente |
| Data ripresa attività | EME_RV_MAP_SDP_RIPRESA_ATTIVITA | DATE | Campo modificabile dall'utente |
| Mesi sospesi | EME_RV_MAP_SDP_MESI_SOSPESI | NUMBER | Campo READ-ONLY, calcolato automaticamente |

**Logica di Calcolo**:
Il campo "Mesi sospesi" (EME_RV_MAP_SDP_MESI_SOSPESI) viene calcolato automaticamente come differenza tra:
- Data ripresa attività (EME_RV_MAP_SDP_RIPRESA_ATTIVITA - inserita dall'utente)
- Data inizio sospensione (EME_RV_MAP_SDP_DURATA_SOSPENSIONE - inserita dall'utente)

Il calcolo viene effettuato tramite la tabella `ops_chk_mtd_campo_calcolo` con tipo `SQL_QUERY`.
Il valore calcolato è un numero puro (senza la parola 'mesi').

**Validazioni**:
- Il campo "Mesi sospesi" non può essere negativo (condizione `>=0` configurata in `ops_chk_mtd_campo_rule`)

**Attributi principali**:
- Campo trigger: Data ripresa attività (EME_RV_MAP_SDP_RIPRESA_ATTIVITA)
- Campo calcolato: Mesi sospesi (EME_RV_MAP_SDP_MESI_SOSPESI - READ-ONLY)
- Tipo di calcolo: Differenza in mesi tra due date
- Configurazione: `ops_chk_mtd_campo_calcolo`
- Validazione: `ops_chk_mtd_campo_rule` con condizione `>=0`

**EME_RV_DATA_INIZIO (Cambio Data Inizio Attività)**

| Campo | Codice Campo | Tipo | Comportamento |
|-------|--------------|------|--------------|
| Nuova Data Inizio Attività | EME_RV_MAP_CDIA_DATA_INIZIO | DATE | Campo modificabile dall'utente |
| Mesi | EME_RV_MAP_CDIA_MESI | TEXT | Campo READ-ONLY, calcolato automaticamente |
| Nuova Data Fine Attività | EME_RV_MAP_CDIA_DATA_FINE | DATE | Campo READ-ONLY, calcolato automaticamente |

**Logica di Calcolo per Mesi**:
Il campo "Mesi" (EME_RV_MAP_CDIA_MESI) viene calcolato automaticamente come durata originale del progetto:
- Query: `SELECT CAST(p.duration_in_months AS TEXT) FROM eplusop.eu_project p WHERE p.project_code = '{project_code}'`
- Campo trigger: EME_RV_MAP_CDIA_DATA_INIZIO
- Tipo di calcolo: SQL_QUERY

**Logica di Calcolo per Data Fine Attività**:
Il campo "Nuova Data Fine Attività" (EME_RV_MAP_CDIA_DATA_FINE) viene calcolato automaticamente come:
- Nuova Data Inizio + Mesi - 1 giorno
- Query: `SELECT TO_CHAR(TO_DATE(:EME_RV_MAP_CDIA_DATA_INIZIO, 'YYYY-MM-DD') + (CAST(:EME_RV_MAP_CDIA_MESI AS INTEGER) * INTERVAL '1 month') - INTERVAL '1 day', 'YYYY-MM-DD')`
- Campo trigger: EME_RV_MAP_CDIA_MESI
- Tipo di calcolo: SQL_QUERY

**Attributi principali**:
- Campo trigger: Nuova Data Inizio Attività (EME_RV_MAP_CDIA_DATA_INIZIO)
- Campo calcolato: Mesi (EME_RV_MAP_CDIA_MESI - READ-ONLY)
- Campo calcolato: Nuova Data Fine Attività (EME_RV_MAP_CDIA_DATA_FINE - READ-ONLY)
- Tipo di calcolo: SQL_QUERY
- Configurazione: `ops_chk_mtd_campo_calcolo`

#### Regole di Validazione tra Date (Sospensione Attività)

**Campi**: `EME_RV_MAP_SDP_DURATA_SOSPENSIONE` (data inizio sospensione) e `EME_RV_MAP_SDP_RIPRESA_ATTIVITA` (data ripresa)

| Campo | Condizione | Campo Condizione | Operatore | Tipo Risultato | Obbligatorio | Priorità |
|-------|------------|------------------|-----------|----------------|-------------|----------|
| Data inizio sospensione | <=FIELD:EME_RV_MAP_SDP_RIPRESA_ATTIVITA | Data ripresa | <= | DATE | YES | 1 |
| Data ripresa attività | >=FIELD:EME_RV_MAP_SDP_DURATA_SOSPENSIONE | Data inizio sospensione | >= | DATE | YES | 1 |

**Comportamento**: La data di inizio sospensione deve essere precedente o uguale alla data di ripresa attività, e viceversa. Queste regole garantiscono la coerenza temporale delle date.

#### Controlli per Date Sospensione (Implementati nel Codice Java)

**Campi**: `EME_RV_MAP_SDP_DURATA_SOSPENSIONE` (data inizio sospensione) e `EME_RV_MAP_SDP_RIPRESA_ATTIVITA` (data ripresa)

**Implementazione**: I controlli sono implementati nel servizio Java `ChkIstValidationService.validateCampoConIndice` e non tramite regole del database.

**Logica di Validazione per Data Inizio Sospensione**:
- Verifica se la data inizio sospensione è precedente alla `project_start_date` del progetto
- Verifica se la data inizio sospensione è successiva alla `project_end_date` del progetto
- Se una delle condizioni è soddisfatta, viene generato un errore appropriato

**Logica di Validazione per Data Ripresa Attività**:
- Verifica se la data ripresa è precedente alla `project_start_date` del progetto
- Verifica se la data ripresa è successiva alla `project_end_date` del progetto
- Verifica se la data ripresa è precedente alla data inizio sospensione
- Se una delle condizioni è soddisfatta, viene generato un errore appropriato

**Codici Errore**:
- `DATA_PRECEDENTE_PROJECT_START_DATE`: La data non può essere precedente alla data inizio del progetto
- `DATA_MAGGIORE_PROJECT_END_DATE`: La data non può essere maggiore della data fine del progetto
- `DATA_RIPRESA_PRECEDENTE_INIZIO_SOSPENSIONE`: La data di ripresa attività non può essere precedente alla data inizio sospensione

#### Controllo per Data Inizio Attività (Implementato nel Codice Java)

**Campo**: `EME_RV_MAP_CDIA_DATA_INIZIO` (nuova data inizio attività)

**Implementazione**: Il controllo è implementato nel servizio Java `ChkIstValidationService.validateCampoConIndice` e non tramite regole del database.

**Logica di Validazione**:
- Verifica se la nuova data inizio attività è maggiore della `project_end_date` del progetto
- Se la condizione è soddisfatta, viene generato un errore con codice `DATA_MAGGIORE_PROJECT_END`
- Messaggio di errore: "La nuova data inizio non può essere maggiore della data fine del progetto ({project_end_date})."

**Comportamento**: Se la nuova data inizio attività è maggiore della data fine del progetto (projectEndDate), viene mostrato un errore all'utente. Questo controllo garantisce che la data inizio attività non possa superare la data fine del progetto.

#### Regola di Alert per Data Fine Attività

**Campo**: `EME_RV_MAP_CDIA_DATA_FINE` (nuova data fine attività)

| Condizione | Campo Condizione | Valore | Tipo Risultato | Query SQL | Obbligatorio | Priorità |
|------------|------------------|--------|----------------|-----------|-------------|----------|
| Alert superamento fine progetto | NULL | ALERT_IF_EXCEEDS_PROJECT_END | TEXT | Query di verifica | NO | 100 |

**Query SQL di verifica**:
```sql
CASE WHEN TO_DATE(:EME_RV_MAP_CDIA_DATA_FINE, 'YYYY-MM-DD') > p.project_end_date
THEN 'ATTENZIONE: La nuova data fine attività (' || TO_CHAR(TO_DATE(:EME_RV_MAP_CDIA_DATA_FINE, 'YYYY-MM-DD'), 'DD/MM/YYYY') || ') supera la data fine del progetto (' || TO_CHAR(p.project_end_date, 'DD/MM/YYYY') || '). La durata del progetto non può essere modificata.'
ELSE NULL END
```

**Comportamento**: Se la nuova data fine attività supera la data fine del progetto, viene mostrato un alert all'utente. Questa regola garantisce che non vengano richieste variazioni di durata del progetto attraverso il cambio data inizio attività.

#### Regola di Validazione per Cambio Assetto (Almeno un campo obbligatorio)

**Campo**: Validazione complessiva per Cambio Assetto

| Condizione | Campo Condizione | Valore | Tipo Risultato | Messaggio | Obbligatorio | Priorità |
|------------|------------------|--------|----------------|-----------|-------------|----------|
| Almeno un campo compilato | NULL | AT_LEAST_ONE_OF(EME_RV_CDO_CAO_CODICE_FISCALE,EME_RV_CDO_CAO_NATURA_GIURIDICA,EME_RV_CDO_CAO_RAGIONE_SOCIALE) | BOOLEAN | Compilare almeno uno tra: Codice Fiscale, Natura Giuridica o Ragione Sociale | NO | 10 |

**Comportamento**: Per la sezione Cambio Assetto, è obbligatorio compilare almeno uno tra i campi: Codice Fiscale, Natura Giuridica o Ragione Sociale.

### Principi di Configurazione delle Regole

1. **Priorità**: Le regole sono valutate in ordine crescente di `nr_priorita`. La prima regola che corrisponde alla condizione viene applicata.

2. **Operatori di condizione**:
   - `=`: Uguaglianza esatta
   - `!=`: Diverso da
   - `<=FIELD:`: Minore o uguale a un altro campo
   - `>=FIELD:`: Maggiore o uguale a un altro campo
   - `VALIDATE_NOT_EXCEEDS_PROJECT_END`: Validazione bloccante se il valore supera la data fine del progetto
   - `ALERT_IF_EXCEEDS_PROJECT_END`: Alert non bloccante se il valore supera la data fine del progetto
   - `AT_LEAST_ONE_OF(...)`: Almeno uno tra i campi specificati deve essere compilato

3. **Tipi di risultato**:
   - `TEXT`: Campo di testo libero
   - `HIDDEN_TEXT`: Campo nascosto
   - `SELECT_QUERY`: Campo select con query SQL dinamica
   - `DATE`: Campo data
   - `BOOLEAN`: Campo booleano

4. **Obbligatorietà dinamica**: Il flag `fl_obbligatorio_risultante` può modificare l'obbligatorietà del campo in base alla condizione.

5. **Query SQL con parametri**: Le SELECT_QUERY possono utilizzare parametri dinamici preceduti da `:` (es. `:EME_RV_CDO_CIS_PROVINCIA`) per popolare i valori in base ad altri campi.

6. **Regole di alert**: Alcune regole possono generare messaggi di alert senza bloccare il salvataggio, utilizzando il tipo di condizione `ALERT_IF_EXCEEDS_PROJECT_END` con priorità elevata (es. 100).

### Entità Operative (Istanze Runtime)

#### Registro Variazioni
Contenitore logico interno per le Richieste di Variazione in stato BOZZA.

#### Stato del Registro
Storicizza gli stati del Registro Variazioni (BOZZA, INVIATA).

#### Variazione Richiesta
Rappresenta una singola variazione all'interno del Registro.

#### Valore di Campo di Variazione
Contiene i valori compilati per i campi dinamici.

#### Allegato di Variazione
Gestisce gli allegati associati alle variazioni.

#### Emendamento
Entità principale che rappresenta l'emendamento (ops_prg_eme_emendamento).

**Collegamento**: PK/FK = id_chk_ist (1-1 con ops_chk_ist)

#### Istanza di Checklist
Rappresenta la checklist compilata ed è associata a:
- Checklist di metadati
- Entità oggetto di verifica
- Utente compilatore

#### Valore Item Checklist
Registra per ogni item:
- Esito: OK, KO, NA
- Eventuale motivazione
- Utente e timestamp dell'operazione

#### Stato di Processo della Variazione Richiesta
Storicizza gli stati dell'oggetto Variazione/Emendamento.

#### Modello di Audit e Tracciabilità Operativa
Ogni cambio stato viene registrato in ops_chk_ist_stato:
- id_ist: ID istanza
- id_stato: Nuovo stato
- id_utente: Utente che ha effettuato il cambio
- ts_stato: Timestamp del cambio

### Gerarchia e Risoluzione dei Metadati

Il sistema supporta:
- Composizione delle configurazioni
- Override di metadati a livelli diversi
- Risoluzione dinamica in base al contesto

### Compatibilità Retroattiva

Le configurazioni sono versionabili nel tempo per garantire compatibilità con istanze operative create con versioni precedenti.

## Gestione Documenti

### Upload Documenti

Il servizio `ChkEmendamentoDocumentService` gestisce:

1. **Upload documento principale**:
   - Accetta file .xlsx, .xls, .pdf
   - Carica su SharePoint nella path: `{basePath}/{projectCode}`
   - Registra in `OpsIstDocRegistroDocumenti`
   - Collega al progetto tramite macroarea MA_EMENDAMENTI

2. **Tipi di operazione documento**:
   - `ORIGINALE`: Documento originale caricato
   - `PROTOCOLLO`: Documento protocollato tramite URBI
   - `FIRMA`: Documento firmato

### Download Documenti

Il download varia in base allo stato dell'emendamento:

- **EMEND**: Scarica documento firmato/protocollato
- **DAFIRM/RIGETT**: Scarica documento emendamento
- **BOZZA**: Genera richiesta variazione on-the-fly
- **INVIATA/INCARIC**: Scarica richiesta variazione

### Integrazione URBI

Il sistema si integra con il sistema di protocollo URBI:

1. **Interrogazione protocollo**:
   - Costruisce filtro con: AOO, Anno, Oggetto (project code), Tipo doc
   - Recupera protocollo da URBI
   - Scarica documento protocollato

2. **Gestione firme P7M**:
   - Rileva file P7M
   - Estrae contenuto firmato per anteprima
   - Rimuove estensione .p7m per visualizzazione

3. **Fallback**:
   - Se URBI fallisce, scarica da SharePoint
   - In ambienti dev/test/local, skip interrogazione URBI

### Flag flDocDefinitivo

Il flag `flDocDefinitivo` nella tabella `ops_ist_doc_registro_documenti` indica se un documento è definitivo e deve essere mostrato nella lista dei documenti del progetto.

**Regole di gestione**:
- I documenti vengono creati con `flDocDefinitivo` impostato in base al tipo documento
- Quando l'emendamento passa allo stato **DAFIRM** (da firmare) o **EMEND** (emendato), il sistema imposta automaticamente `flDocDefinitivo = YES` su tutti i documenti associati all'emendamento
- Questo avviene tramite il metodo `ChkEmendamentoWorkflowService.setFlDocDefinitivoForEmendamento()` che:
  1. Recupera tutti i documenti con `tpEntita = 'REGISTRO_EMENDAMENTI'` associati all'emendamento
  2. Chiama `DocumentService.registroDocumentiSetFlDocDefinitivo()` per impostare il flag

**Filtro nella lista documenti progetto**:
- L'API `projectDocuments/find` in `DossierProgettiService` filtra i documenti per escludere quelli associati a richieste di variazione in stato BOZZA
- La query JPQL include un LEFT JOIN con `ops_chk_ist` e `ops_chk_mtd_stato` per verificare lo stato
- Condizione: `AND (oidrd.tpEntita != 'REGISTRO_EMENDAMENTI' OR statoCorrente.cdStato IS NULL OR statoCorrente.cdStato != 'BOZZA')`

Questo garantisce che:
- I documenti associati a richieste di variazione ancora in compilazione (BOZZA) non vengono mostrati nella lista dei documenti del progetto
- Quando l'emendamento viene confermato (DAFIRM/EMEND), i documenti vengono marcati come definitivi e diventano visibili

## Richieste di Integrazione

### Contesto

La gestione delle richieste di integrazione estende il sistema già utilizzato in myErasmus per la valutazione delle candidature, permettendo agli Officer AN di richiedere integrazioni dati e inviare solleciti relativi alle variazioni presentate dalle organizzazioni.

### Tipi di Richiesta

Il sistema gestisce tre tipi di richieste (enum `TipoRichiestaType`):

1. **VAR_TIPO_RICHIESTA**: Prima richiesta di integrazione (richiede allegati)
2. **VAR_TIPO_SOLLECITO**: Primo sollecito (non richiede allegati)
3. **VAR_TIPO_ULTIMATUM**: Secondo sollecito/ultimatum (non richiede allegati)

### Logica di Determinazione Tipo

Il servizio `ChkEmendamentoIntegrazioneService.determinaTipoRichiesta()`:

- Identifica l'ultima chiusura tra tutte le richieste VAR_ dell'emendamento
- Determina quali tipi sono già stati inviati nel ciclo corrente
- Restituisce il prossimo tipo disponibile (richiesta → sollecito → ultimatum)
- Se tutti i tipi sono stati inviati, lancia eccezione

**Regole di sequenza**:
- Primo sollecito selezionabile solo se è già stata inviata una richiesta di integrazione non ancora evasa
- Secondo sollecito selezionabile solo se è già stato inviato il primo sollecito e la richiesta non è ancora evasa

### Processo di Invio Richiesta (Officer AN)

#### Precondizioni
- Utente profilato come Officer AN – Progetti
- Variazione presa in carico e non ancora chiusa
- Checklist conclusa con segnalazione di mancanze/irregolarità

#### Validazione
- Stato emendamento deve essere INCARIC o IN_INTEGRAZIONE
- Per VAR_TIPO_RICHIESTA: parere checklist deve essere "Negativo" con motivazione compilata
- Se l'utente seleziona un'opzione non coerente con lo stato precedente, il sistema mostra errore

#### Creazione Richiesta
1. Crea record in `OpsPicRegistroRichieste` con:
   - Tipo richiesta (cd_tipologia_richiesta)
   - Data scadenza (preimpostata a 10 giorni, modificabile)
   - Eventuali note
   - Project code associato

2. Genera comunicazione associata in `com_ist_reg_registro_comunicazioni`
3. Crea stato iniziale della richiesta in `ops_pic_registro_richieste_stati`
4. Crea ruoli della richiesta in `ops_pic_registro_richieste_ruoli`

#### Documenti Obbligatori
- Crea slot allegati obbligatori selezionati dall'AN
- Crea slot allegato generico opzionale per l'organizzazione (solo per VAR_TIPO_RICHIESTA)
- Per solleciti/ultimatum: fl_richiede_allegati_destinatario = NO

#### Generazione PDF
- Utilizza JasperReports per generare lettera in formato PDF/A
- Template specifico per tipo richiesta:
  - VAR_PDF_RIC_RICHIEST: Richiesta integrazione
  - VAR_PDF_RIC_SOLLECIT: Primo/Secondo sollecito
  - VAR_PDF_RIC_ULTUMATM: Ultimatum
- Carica PDF su SharePoint
- Registra in `ops_ist_doc_registro_documenti`

#### Invio Notifiche
- Inserisce notifica in `com_ist_reg_registro_comunicazioni`
- Invia email di cortesia al Rappresentante Legale e Referente di Progetto
- Template email da `apl_mtd_eml_template`:
  - VAR_RICH_INT_CREATA
  - VAR_INVIO_SOLLECITO
  - VAR_RICH_INT_CHIUSA_OK
  - VAR_RICH_INT_CHIUSA_KO
  - VAR_RICH_INT_CHIUSA_RISERVA

**Nota**: Le richieste di integrazione e i solleciti non sono da protocollare. Tutti gli allegati a corredo sono invece da protocollare.

### Modelli di Lettera

#### Richiesta di Integrazione
**Oggetto**: Richiesta integrazione dati – Variazione del [gg/mm/aaaa] – Erasmus+
**Scadenza**: [gg/mm/aaaa]
**Codice progetto**: [project code]
**Corpo**: Egregio Rappresentante legale Organizzazione, In riferimento alla Variazione in Oggetto, trasmessa dal suo Istituto, la informiamo che, in sede di valutazione, è stato riscontrato quanto segue:
- Lista delle motivazioni (da checklist di valutazione)
- Se più variazioni: titolo con variazione di riferimento seguito da elenco motivazioni

**Parte finale**: Poiché si tratta di documentazione obbligatoria ai fini della valutazione delle variazioni inoltrate, le chiediamo di provvedere a rettificare e/o inviare quanto richiesto accedendo al link di accesso al sistema myErasmus https://myerasmus.indire.it/eplusop/ funzione Dossier Progetti, scheda Richieste entro e non oltre il [gg/mm/aaaa].

**Firma**: Distinti saluti, Dr.ssa Sara Pagliai Coordinatrice dell'Agenzia Nazionale ERASMUS+/INDIRE

#### Primo Sollecito
**Oggetto**: Primo sollecito richiesta integrazione dati – Variazione del [gg/mm/aaaa] – Erasmus+
**Corpo**: Con la presente si sollecita, con urgenza, un riscontro alla Richiesta integrazione dati del [gg/mm/aaaa] con termine di risposta fissato al [gg/mm/aaaa].

#### Secondo Sollecito
**Oggetto**: Secondo sollecito richiesta integrazione dati – Variazione del [gg/mm/aaaa] – Erasmus+
**Corpo**: Egregio Rappresentante legale Organizzazione, Con la presente si chiede di provvedere, entro dieci giorni dal ricevimento, alle integrazioni già richieste con nostra precedente comunicazione del [gg/mm/aaaa] e successivo sollecito. Si ricorda che, in assenza di evasione della richiesta di integrazione entro i termini previsti, le variazioni richieste non potranno essere approvate.

### Evasione Richiesta (Organizzazione)

#### Flusso Operativo
1. L'organizzazione accede a Dossier Progetti → scheda Richieste
2. Visualizza richiesta nella sottosezione "Da prendere in carico"
3. Prende in carico la richiesta (stato: "Presa in carico da organizzazione")
4. Carica gli allegati richiesti tramite "Aggiungi Allegati"
5. Conferma l'invio (finestra modale "Invio integrazione" con avviso: "Conferma l'invio solo se hai effettuato tutte le integrazioni presenti nella richiesta che hai ricevuto")
6. Sistema salva allegati associandoli a richiesta, variazione e progetto
7. Stato passa a "Evasa da organizzazione"

#### Note
- Se la richiesta non prevede allegati obbligatori, l'utente deve poter inserire almeno un documento facoltativo di tipologia "Altro"
- I solleciti vengono portati automaticamente in "Evase" al completamento della richiesta di integrazione corrispondente

### Lavorazione Richiesta (Officer AN)

#### Flusso Operativo
1. Officer AN accede a "Ricerca Richieste" o dal dossier progetto
2. Seleziona richiesta evasa e clicca "Esamina richiesta"
3. Stato passa a "In esame da AN"
4. Visualizza comunicazione e allegati caricati dall'organizzazione
5. Può aggiungere allegati (se documentazione ricevuta via email/PEC)
6. Chiude la richiesta assegnando stato finale:
   - Chiusa positivamente
   - Chiusa negativamente
   - Chiusa con riserva (verrà inviata nuova richiesta)

### Configurazione Tabelle

#### ops_pic_cfg_tipo_richieste
- VAR_TIPO_RICHIESTA – richiede allegati
- VAR_TIPO_SOLLECITO – non richiede allegati
- VAR_TIPO_ULTIMATUM – non richiede allegati

#### apl_mtd_doc_tipi_documento
- Richiesta integrazione (Variazione)
- Primo sollecito (Variazione)
- Secondo sollecito (Variazione)
- Statuto dell'Ente/Atto costitutivo
- Visura camerale
- Certificato di attribuzione del Codice Fiscale o Partita Iva
- Modello di cambio Rappresentante legale Organizzazione
- Rinuncia partner uscente
- Nuova ripartizione budget (KA2)
- Presentazione nuovo partner
- Richiesta di forza maggiore
- Delega
- Altro

### Audit

Operazioni registrate in `csi_log_audit`:

| Operazione | operazione | ogg_oper | key_oper |
|------------|------------|----------|----------|
| Invio richiesta integrazione | variazione | INS richiesta integrazione variazione | RICH = [id] PRJ = [project] |
| Invio primo sollecito | variazione | INS primo sollecito variazione | RICH = [id] PRJ = [project] |
| Invio secondo sollecito | variazione | INS secondo sollecito variazione | RICH = [id] PRJ = [project] |
| Aggiornamento stato richiesta | variazione | UPD status richiesta integrazione variazione | RICH = [id] STATO = [stato] PRJ = [project] |
| Inserimento comunicazione | variazione | INS comunicazione | ID = [id] COM = [com] PRJ = [project] |
| Inserimento documento | variazione | INS documento richiesta | ID = [id] DOC = [doc] RICH = [rich] |

### Documenti Richiesti

I documenti obbligatori configurabili includono:
- VAR_DOC_VISURA_CAM: Visura Camerale
- VAR_DOC_CERT_CF_PIVA: Certificato CF / Partita IVA
- VAR_DOC_DECRETO_RL: Decreto Rappresentante Legale
- VAR_DOC_VERB_NOMINA: Verbale di nomina
- VAR_DOC_RINUNCIA_PAR: Rinuncia Partner Uscente
- VAR_DOC_RIPART_BUD: Nuova Ripartizione Budget
- VAR_DOC_RIPART_KA2: Ripartizione KA2
- VAR_DOC_FORZA_MAGG: Allegati Forza Maggiore
- VAR_DOC_MANDATE: Allegare mandate
- VAR_DOC_PRES_NV_PART: Presentazione del nuovo partner
- VAR_DOC_RIPART_ATT: Ripartizione attività (KA2)
- VAR_DOC_ALTRO: Altro (generico opzionale)

## Attori e Profili Utente

### Profili Principal

| Attore | Descrizione | Funzionalità Principali |
|--------|-------------|------------------------|
| **Beneficiario - Rappresentante Legale** | Inserisce Variazioni, firma documenti | - Compilazione Richieste di Variazione<br>- Caricamento allegati<br>- Firma digitale lettera richiesta<br>- Evasione richieste integrazione |
| **Beneficiario - Referente di Progetto Organizzazione** | Inserisce Variazioni | - Compilazione Richieste di Variazione<br>- Caricamento allegati<br>- Evasione richieste integrazione |
| **Officer AN - Progetti** | Valuta Emendamenti | -presa in carico emendamenti<br>- Valutazione tramite checklist<br>- Invio richieste integrazione/solleciti<br>- Lavorazione richieste evase<br>- Cambio stato emendamenti |
| **Direttore Generale** | Firma Emendamenti Bilaterali | - Firma emendamenti bilaterali |
| **Coordinatrice AN** | Firma Emendamenti Unilaterali | - Firma emendamenti unilaterali |

### Matrice delle Funzionalità per Profilo

| Funzionalità | Rappresentante Legale | Referente Progetto | Officer AN | Direttore Generale | Coordinatrice AN |
|--------------|----------------------|-------------------|------------|-------------------|------------------|
| Compilazione Variazioni | ✅ | ✅ | ❌ | ❌ | ❌ |
| Invio Variazioni | ✅ | ❌ | ❌ | ❌ | ❌ |
| Firma Lettera Richiesta | ✅ | ❌ | ❌ | ❌ | ❌ |
| Consultazione Emendamenti | ✅ | ✅ | ✅ | ❌ | ❌ |
| Presa in carico Emendamenti | ❌ | ❌ | ✅ | ❌ | ❌ |
| Valutazione Checklist | ❌ | ❌ | ✅ | ❌ | ❌ |
| Invio Richieste Integrazione | ❌ | ❌ | ✅ | ❌ | ❌ |
| Evasione Richieste Integrazione | ✅ | ✅ | ❌ | ❌ | ❌ |
| Cambio Stato Emendamento | ❌ | ❌ | ✅ | ❌ | ❌ |
| Firma Emendamento Unilaterale | ❌ | ❌ | ❌ | ❌ | ✅ |
| Firma Emendamento Bilaterale | ❌ | ❌ | ❌ | ✅ | ❌ |

### Controllo degli Accessi

Il sistema applica controlli multilivello:
1. **Controllo per profilo**: Verifica del ruolo utente
2. **Controllo per stato**: Azioni consentite in base allo stato dell'oggetto
3. **Controllo per progetto**: Verifica visibilità sul progetto
4. **Controllo per assegnazione**: Solo l'utente assegnato può operare su emendamenti in carico

## Propagazione Variazioni

### Recupero ProjectCode Propagabili

Il sistema supporta la propagazione delle variazioni tra più progetti dello stesso beneficiario. I progetti su cui è possibile propagare una variazione vengono identificati tramite il servizio `ChkVariazioniPropagationService`.

**Metodo principale**: `getProjectCodePropagabili(categorie, ctx)`

**Logica di recupero**:
1. Verifica che le categorie non siano null/vuote
2. Verifica che l'organizzazione sia presente
3. Verifica che almeno una categoria abbia `flPropagabileMultiProgetto = YES`
4. Se le verifiche passano, esegue la query per recuperare i project code propagabili

**Query SQL per ruoli standard** (implementata in `findProjectCodePropagabili()`):
```sql
SELECT DISTINCT ep.project_code
FROM eu_project ep
LEFT JOIN vw_eu_organisation_project eo ON ep.project_code = eo.project_code
LEFT JOIN ops_lgn_visibilita_utenti_progetti vis ON ep.uuid = vis.id_progetto
WHERE eo.role_code = 'APP'
  AND eo.country_code IN ('IT', 'SM')
  AND vis.id_utente = :idUtente
  AND eo.oid = :oid
  AND ep.project_code <> :currentProjectCode
  AND (ep.STATUS_DESC IS NULL OR ep.STATUS_DESC NOT IN (:statiEsclusi))
```

**Query SQL per ruoli speciali** (ROLE_ADMIN_INDIRE, ROLE_OFF_AN_PRJ):
```sql
SELECT DISTINCT ep.project_code
FROM eu_project ep
LEFT JOIN vw_eu_organisation_project eo ON ep.project_code = eo.project_code
WHERE eo.role_code = 'APP'
  AND eo.country_code IN ('IT', 'SM')
  AND eo.oid = :oid
  AND ep.project_code <> :currentProjectCode
  AND (ep.STATUS_DESC IS NULL OR ep.STATUS_DESC NOT IN (:statiEsclusi))
```

**Differenza tra le query**: Per i ruoli speciali (Admin Indire e Officer AN Progetti), il filtro `vis.id_utente` viene rimosso, permettendo la propagazione su tutti i progetti dell'organizzazione applicant, indipendentemente dalla visibilità diretta dell'utente.

**Filtri applicati**:
- **Stato PMM**: Esclude solo gli stati dove "Inserimento Variazione" è NO (usando `ep.STATUS_DESC` che corrisponde alla descrizione dell'enum):
  - `CANCELLED` - Cancelled
  - `REJ_ELEGIBILITY` - Rejected (eligibility)
  - `REJ_DOUBLE_FUNDING` - Rejected (double funding)
  - `REJ_MULT_SUBMIS` - Rejected (multiple submission)
  - `REJ_RES_LIST` - Rejected (reserve list)
  - `REJECTED_RA` - Rejected (risk assessment)
  - `REJ_OP_CAPACITY` - Rejected (operational capacity)
  - `REJ_FIN_CAPACITY` - Rejected (financial capacity)
  - `REJ_INSUF_BUDGET` - Rejected (insufficient budget)
  - `REJ_BELOW_QUAL_THRESHOLDS` - Rejected (below quality thresholds)
  - `REJ_MAX_NUM_ACCR` - Rejected (maximum number of accreditations)
  - `NOT_ELIGIBLE` - Not eligible
  - Include anche progetti senza stato definito (NULL)

- **Visibilità**: Solo progetti visibili all'utente corrente (escluso per ruoli speciali)
- **Organizzazione**: Solo progetti della stessa organizzazione
- **Ruolo**: Solo progetti con role_code = 'APP'
- **Paese**: Solo progetti in Italia o San Marino
- **Esclusione**: Esclude il progetto corrente

**Servizi correlati**:
- `ChkVariazioniPropagationService`: Gestisce la logica di propagazione
- `ChkContextService`: Gestisce il contesto e recupera l'organisation applicant OID per ruoli speciali
- `ProjectVisibilityService`: Fornisce metodo equivalente con parametri diretti
- `ChkTipoService`: Fornisce gli enumerativi per stati PMM e convenzione

**Enumerativi utilizzati**:
- `StatoPMMProgettoType`: Stati PMM permessi per emendamenti
- `ConvenzioneStatoType`: Stati convenzione (CFE, PRO, CON per controfirmata)
- `RoleCodeType`: Ruoli utente (ROLE_ADMIN_INDIRE, ROLE_OFF_AN_PRJ)

### Gestione Propagazione per Ruoli Speciali

Per i ruoli `ROLE_ADMIN_INDIRE` e `ROLE_OFF_AN_PRJ`, il sistema implementa una logica speciale per abilitare la propagazione multi-progetto:

**Recupero Organisation Applicant OID**:
- Il metodo `ChkContextService.getOrganisationApplicantOid()` recupera l'OID dell'organizzazione applicant del progetto corrente interrogando la vista `vw_eu_organisation_project` con `role_code = 'APP'`
- Questo OID viene impostato nel context durante `buildContext()` per i ruoli speciali

**Risoluzione Org OID**:
- Il metodo `ChkContextService.resolveOrgOid()` è stato modificato per restituire l'`orgOid` anche per i ruoli speciali, ignorando il controllo su `unityType`
- Per i ruoli standard, il controllo su `UserUnityType.ORGANISATION` viene mantenuto

**Query senza filtro utente**:
- Per i ruoli speciali, la query di propagazione rimuove il filtro `vis.id_utente`, permettendo di recuperare tutti i progetti dell'organizzazione applicant
- Questo è necessario perché gli officer AN e gli admin indire non hanno necessariamente visibilità diretta su tutti i progetti dell'organizzazione

### Campo Editable nella Lista Progetti

Il servizio `ChkEmendamentoQueryService.findListaProgetti()` calcola il campo `editable` per ogni progetto per determinare se è possibile creare variazioni/emendamenti.

**Logica di calcolo**:
```java
Boolean editable = false;
String editableReason = "";

// Stati PMM dove Inserimento Variazione è NO (da escludere)
// Nota: ep.STATUS_DESC contiene la descrizione (value dell'enum)
List<String> statiEsclusi = List.of(
        StatoPMMProgettoType.CANCELLED.value,
        StatoPMMProgettoType.REJ_ELEGIBILITY.value,
        StatoPMMProgettoType.REJ_DOUBLE_FUNDING.value,
        StatoPMMProgettoType.REJ_MULT_SUBMIS.value,
        StatoPMMProgettoType.REJ_RES_LIST.value,
        StatoPMMProgettoType.REJECTED_RA.value,
        StatoPMMProgettoType.REJ_OP_CAPACITY.value,
        StatoPMMProgettoType.REJ_FIN_CAPACITY.value,
        StatoPMMProgettoType.REJ_INSUF_BUDGET.value,
        StatoPMMProgettoType.REJ_BELOW_QUAL_THRESHOLDS.value,
        StatoPMMProgettoType.REJ_MAX_NUM_ACCR.value,
        StatoPMMProgettoType.NOT_ELIGIBLE.value
);

if (statoPmm == null || !statiEsclusi.contains(statoPmm)) {
    editable = true;
    editableReason = "";
} else {
    editableReason = "Stato PMM non permette variazioni: " + statoPmm;
}
```

**Condizioni per editable = true**:
1. **Stato PMM non escluso**: Lo stato PMM non deve essere tra gli stati dove "Inserimento Variazione" è NO
2. **Stato NULL**: Progetti senza stato PMM definito sono considerati editable

**Stati PMM esclusi** (dove Inserimento Variazione è NO):
- CANCELLED - Cancelled
- REJ_ELEGIBILITY - Rejected (eligibility)
- REJ_DOUBLE_FUNDING - Rejected (double funding)
- REJ_MULT_SUBMIS - Rejected (multiple submission)
- REJ_RES_LIST - Rejected (reserve list)
- REJECTED_RA - Rejected (risk assessment)
- REJ_OP_CAPACITY - Rejected (operational capacity)
- REJ_FIN_CAPACITY - Rejected (financial capacity)
- REJ_INSUF_BUDGET - Rejected (insufficient budget)
- REJ_BELOW_QUAL_THRESHOLDS - Rejected (below quality thresholds)
- REJ_MAX_NUM_ACCR - Rejected (maximum number of accreditations)
- NOT_ELIGIBLE - Not eligible

**Motivi di non-editability**:
- "Stato PMM non permette variazioni: {stato}": Se lo stato PMM è tra quelli esclusi

Questa logica è coerente con quella usata per la propagazione delle variazioni in `ChkVariazioniPropagationService` e `ProjectVisibilityService`.

### Gestione Emendamenti Multi-Progetto per UNILAT_PV_COORD

Per il tipo di emendamento `UNILAT_PV_COORD` (firma coordinatrice), la gestione multi-progetto segue lo stesso flusso di `UNILAT_PV_BONARIA`: un unico emendamento con un unico documento di variazione multi-progetto.

**Comportamento specifico per UNILAT_PV_COORD**:

1. **Nessuna istanza separata**: Non vengono create istanze `OpsChkIst` separate per i progetti selezionati; l'emendamento principale contiene già le variazioni per tutti i projectCode
2. **Unico documento multi-progetto**: Il documento di variazione viene generato una sola volta con tutti i projectCode selezionati (`generaEmendamento` usa `projectCodeSelezionati` per `firmaCoordinatore`, come per `bonaria`)
3. **Stato DAFIRM**: Alla conferma l'emendamento transita sempre a DAFIRM (da firmare), indipendentemente dal flag `flRichiedeProtocollo`
4. **Nessuna protocollazione URBI**: `salvaEmendamento` protocolla solo se `fl_richiede_protocollo = YES` e `fl_richiede_emendamento = NO` in `ops_chk_mtd_tipo`; per coord `fl_richiede_emendamento = YES`, quindi il documento non viene protocollato e l'emendamento non entra in stato EMEND automaticamente
5. **Notifiche**: Per ogni progetto selezionato viene inviata comunicazione ed email di esito emendamento positivo usando l'emendamento principale (la mail solo se `tp_invio_tipo_mail` non è `NESSUNA`)
6. **Progetti rimanenti**: I progetti non selezionati diventano una nuova richiesta cumulativa in stato INVIATA

**Differenze con UNILAT_PV_BONARIA**:
- **UNILAT_PV_BONARIA**: con la configurazione corrente (`fl_richiede_protocollo = NO`, `tp_invio_tipo_mail = PEO`) il documento **non viene protocollato** via URBI e l'emendamento transita a EMEND con invio di comunicazione + mail; la protocollazione resterebbe attiva solo se `fl_richiede_protocollo = YES` e `fl_richiede_emendamento = NO`
- **UNILAT_PV_COORD**: il documento non viene protocollato; l'emendamento resta in DAFIRM e transita a EMEND solo quando un protocollo firmato esiste su URBI (job `AGGIORNA_EMENDAMENTI_FIRMATI`) o con cambio stato manuale

**Differenze con altri tipi di emendamento**:
- Per `BILAT_FIRMA_DG`: propagazione inibita durante la valutazione (endpoint valutazioni restituisce lista vuota)
- Per `UNILAT_PV_COORD`: unico emendamento multi-progetto, stato DAFIRM, nessuna protocollazione URBI
- Per `UNILAT_PV_BONARIA`: unico emendamento multi-progetto; protocollazione URBI solo se prevista da `ops_chk_mtd_tipo`

### Propagazione per BILAT_FIRMA_DG

Per il tipo di emendamento `BILAT_FIRMA_DG` (firma DG), la propagazione è **inibita** durante la fase di valutazione.

**Comportamento**:
- Quando la richiesta di variazione è di tipo BILAT_FIRMA_DG (firma DG), la propagazione deve essere inibita
- L'endpoint `/api/emendamenti/valutazioni/get/{idEmendamento}` restituisce una lista vuota di `projectCodePropagabili` per gli emendamenti BILAT_FIRMA_DG
- Questo impedisce che la variazione venga propagata ad altri progetti durante la validazione/conferma

**Motivazione**:
- BILAT_FIRMA_DG richiede una gestione individuale per ogni progetto
- Ogni progetto deve avere il proprio numero di emendamento e la propria procedura di firma DG
- La propagazione multi-progetto non è appropriata per questo tipo di emendamento

**Implementazione**:
- `ChkValutazioniService.getValutazioni()`: verifica il tipo di emendamento e restituisce `projectCodePropagabili` vuoto per BILAT_FIRMA_DG
- La logica di controllo è posizionata nell'endpoint di valutazioni, non nell'endpoint checklist

### Propagazione per UNILAT_PV_COORD

Per il tipo di emendamento `UNILAT_PV_COORD` (firma coordinatrice), la propagazione segue lo stesso flusso di `UNILAT_PV_BONARIA`: un unico emendamento con documento multi-progetto.

**Momento della propagazione**:
- La propagazione avviene **durante la validazione/conferma** (transizione a DAFIRM)

**Logica di propagazione**:
1. AN conferma la checklist dell'emendamento
2. Sistema propaga le variazioni sui progetti selezionati
3. Non vengono create istanze `OpsChkIst` separate: l'emendamento principale contiene le variazioni per tutti i projectCode
4. Il documento di variazione viene generato **una sola volta** con tutti i projectCode selezionati
5. Per ogni progetto selezionato viene inviata **comunicazione ed email** usando l'emendamento principale
6. I progetti rimanenti diventano una nuova richiesta cumulativa in stato INVIATA

**Caratteristiche**:
- Propagazione durante validazione
- Unico emendamento con documento multi-progetto (come UNILAT_PV_BONARIA)
- Stato finale **DAFIRM** (da firmare), forzato alla conferma
- **Nessuna protocollazione URBI** del documento (`salvaEmendamento` protocolla solo se `fl_richiede_protocollo = YES` e `fl_richiede_emendamento = NO` in `ops_chk_mtd_tipo`; per coord `fl_richiede_emendamento = YES`)
- Transizione a EMEND solo quando un protocollo firmato esiste su URBI (job `AGGIORNA_EMENDAMENTI_FIRMATI`) o con cambio stato manuale
- Invio comunicazione ed email per ogni progetto selezionato

### Propagazione per UNILAT_PV_BONARIA

Per il tipo di emendamento `UNILAT_PV_BONARIA` (presa visione bonaria), la propagazione segue il flusso a emendamento unico multi-progetto.

**Momento della propagazione**:
- La propagazione avviene **durante la validazione/conferma**

**Logica di propagazione**:
1. AN conferma la checklist dell'emendamento
2. Sistema propaga le variazioni sui progetti selezionati
3. Non vengono create istanze `OpsChkIst` separate: l'emendamento principale contiene le variazioni per tutti i projectCode
4. Il documento di variazione viene generato **una sola volta** con tutti i projectCode selezionati
5. Il documento viene **protocollato via URBI solo se** `fl_richiede_protocollo = YES` e `fl_richiede_emendamento = NO` in `ops_chk_mtd_tipo` (`salvaEmendamento` → `protocollaEmendamento`)
6. Per ogni progetto selezionato viene inviata **comunicazione ed email** usando l'emendamento principale (la mail solo se `tp_invio_tipo_mail` non è `NESSUNA`)
7. I progetti rimanenti diventano una nuova richiesta cumulativa in stato INVIATA

**Caratteristiche**:
- Propagazione durante validazione
- Unico emendamento con documento multi-progetto
- Protocollazione URBI solo se prevista da `ops_chk_mtd_tipo`
- Stato finale **EMEND** quando il protocollo viene rilevato (o direttamente se nessuna protocollazione è richiesta)
- Invio comunicazione ed email per ogni progetto selezionato

### Tabella Comparativa Propagazione

| Tipo | Momento Propagazione | Strategia | Numerazione |
|------|---------------------|-----------|-------------|
| BILAT_FIRMA_DG | Invio richiesta (BOZZA → INVIATA) | Richiesta separata per progetto | Individuale |
| UNILAT_PV_COORD | Validazione (→ DAFIRM) | Unico emendamento con documento multi-progetto, nessuna protocollazione URBI | Non richiesta |
| UNILAT_PV_BONARIA | Validazione (→ EMEND) | Unico emendamento con documento multi-progetto; protocollazione URBI solo se prevista da `ops_chk_mtd_tipo` | Non richiesta |

### Tracciamento Propagazione

Il sistema ora include un meccanismo di tracciamento per monitorare l'esito delle operazioni di propagazione, fornendo dettagli sui progetti elaborati con successo e quelli in errore.

**DTO PropagazioneResultDTO**:
- `progettiElaboratiConSuccesso`: Lista dei project code elaborati correttamente
- `progettiInErrore`: Lista dei project code con errori durante la propagazione
- `messaggioErrore`: Messaggio di errore (se presente)

**Response aggiornate**:
- `ChkConfermaResponseDTO`: Aggiunto campo `propagazione` di tipo `PropagazioneResultDTO`
- `SubmitVariazioniResponseModel`: Aggiunto campo `propagazione` di tipo `PropagazioneResultDTO`

**Implementazione**:
- `ChkValutazioniService.propagaVariazioniStandard()`: Gestisce la propagazione per tutti i tipi (incluso UNILAT_PV_BONARIA con emendamento unico multi-progetto) e restituisce `PropagazioneResultDTO` con tracciamento errori
- `ChkVariazioniService.propagaVariazioniBilatFirmaDg()`: Restituisce `PropagazioneResultDTO` con tracciamento errori
- `ChkVariazioniService.submitVariazioni()`: Cattura e include il risultato della propagazione per BILAT_FIRMA_DG nella response

**Comportamento per tipo di emendamento**:
- **BILAT_FIRMA_DG**: La propagazione avviene durante l'invio richiesta (submitVariazioni), il campo `propagazione` nella response contiene i dettagli
- **UNILAT_PV_COORD**: La propagazione avviene durante la conferma (confermaValutazioni), il campo `propagazione` nella response contiene i dettagli
- **UNILAT_PV_BONARIA**: La propagazione avviene durante la conferma (confermaValutazioni) con emendamento unico multi-progetto, il campo `propagazione` nella response contiene i dettagli
- **IMPORTATO**: Il campo `propagazione` è null (TODO per implementazione futura)

## Casi d'Uso Principali

### UC-02 – Inserire Richiesta di Variazione
**Attori**: Beneficiario (Rappresentante Legale / Persona di Contatto)

**Precondizioni**:
- Utente autenticato
- Esistenza di almeno un Progetto associato all'Organizzazione
- Presenza o creazione automatica di una Richiesta di Variazione in stato BOZZA

**Flusso principale**:
1. Il Beneficiario accede alla funzione "Variazioni e Emendamenti"
2. Seleziona una tipologia di Variazione disponibile
3. Il sistema presenta i campi configurati per la tipologia selezionata
4. Il Beneficiario compila i campi e carica gli eventuali allegati
5. Il sistema valida i dati inseriti
6. La Richiesta di Variazione è salvata in stato BOZZA all'interno del Registro

**Postcondizioni**: Richiesta di Variazione salvata e liberamente modificabile dal Beneficiario

### UC-07 – Inviare Richiesta di Variazione all'Agenzia Nazionale
**Attori**: Beneficiario

**Precondizioni**:
- Registro Variazioni in stato BOZZA
- Tutte le Richieste di Variazione complete dei dati obbligatori
- Lettera di Richiesta di Variazione firmata digitalmente, se prevista

**Flusso principale**:
1. Il Beneficiario avvia l'invio del Registro Variazioni
2. Il sistema verifica la completezza dei dati e degli allegati
3. Il sistema verifica la firma digitale della lettera, se prevista
4. Il sistema calcola dinamicamente gli allegati obbligatori e facoltativi
5. Il sistema genera una distinta documentale
6. Il sistema protocolla la documentazione tramite URBI, se previsto
7. Il sistema blocca il Registro Variazioni
8. Il sistema aggiorna lo stato delle Richieste di Variazione a INVIATA
9. Il sistema rende le richieste disponibili all'Agenzia Nazionale
10. Il sistema invia le notifiche previste

**Postcondizioni**: Le Richieste di Variazione non sono più modificabili dal Beneficiario

### UC-09 – Prendere in carico una Richiesta di Variazione
**Attori**: Officer AN – Progetti

**Precondizioni**: Richiesta di Variazione in stato INVIATA

**Flusso principale**:
1. L'utente AN consulta l'elenco delle Richieste di Variazione inviate
2. Prende in carico una richiesta
3. Il sistema aggiorna lo stato a IN_VALUTAZIONE
4. L'oggetto assume la denominazione funzionale di Emendamento
5. L'Emendamento viene assegnato all'utente AN

**Postcondizioni**: L'Emendamento è in carico all'utente AN assegnatario

### UC-10 – Valutare Emendamento
**Attori**: Officer AN – Progetti

**Precondizioni**: Emendamento in stato IN_VALUTAZIONE

**Flusso principale**:
1. L'utente AN verifica dati, allegati e documentazione
2. Il sistema rende disponibile la checklist applicabile
3. L'utente AN procede con la valutazione tramite checklist
4. Flussi alternativi: Richiesta integrazione → UC-11, Accettazione → UC-13, Rifiuto → UC-14

**Postcondizioni**: L'Emendamento è in carico all'utente AN assegnatario

### UC-13 – Accettare Emendamento
**Attori**: Utente AN – Officer Progetti EU

**Precondizioni**:
- Emendamento in stato IN_VALUTAZIONE
- Checklist compilata e completata con esito positivo

**Flusso principale**:
1. L'utente AN conclude la checklist di valutazione
2. Il sistema verifica la coerenza tra esito della checklist e decisione
3. L'utente AN accetta l'Emendamento
4. Il sistema aggiorna lo stato a ACCETTATO
5. Il sistema determina la tipologia di Emendamento e il percorso di emissione

**Postcondizioni**: Emendamento pronto per la fase di formalizzazione

### UC-14 – Rifiutare Emendamento
**Attori**: Utente AN – Officer Progetti EU

**Precondizioni**: Emendamento valutabile

**Flusso principale**:
1. L'utente AN seleziona il rifiuto dell'Emendamento
2. Inserisce la motivazione del rigetto
3. Il sistema congela la checklist
4. Il sistema aggiorna lo stato a RIFIUTATO
5. Il sistema invia la comunicazione formale al Beneficiario

**Postcondizioni**: Emendamento chiuso definitivamente

## Query e Ricerca

### Filtri Disponibili

Il servizio `ChkEmendamentoQueryService` supporta filtri per:

- **Progetti**: Anno call, Round, KA, Settore, Titolo, Stato progetto, Project code
- **Organizzazione**: Nome organizzazione, Natura giuridica
- **Emendamenti**: Tipo emendamento, Stato emendamento, Data ricezione (da/a)
- **Assegnazioni**: Utente assegnato, Progetti non assegnati
- **Decreti**: Codice decreto, ID decreto

### Viste Utilizzate

- `vw_ops_chk_emendamenti_an`: Vista per emendamenti visti da AN
- `VwEuOrganisationProject`: Vista organizzazioni progetti EU

### Controllo Accessi

- **Ruolo ORG**: Filtra per visibilità utente e organizzazione
- **Ruolo Officer AN**: Accesso completo con filtro per settori assegnati

## API REST

### Endpoint Principali (ChkEmendamentiResource)

**Query**:
- `GET /api/emendamenti/getStatiEmendamenti`: Lista stati abilitati
- `GET /api/emendamenti/getTipiEmendamenti`: Lista tipi emendamenti
- `POST /api/emendamenti/find`: Ricerca emendamenti (ORG)
- `POST /api/emendamenti/findAn`: Ricerca emendamenti (AN)
- `GET /api/emendamenti/get/{idEmendamento}`: Dettaglio emendamento

**Workflow**:
- `POST /api/emendamenti/take-in-charge/{idEmendamento}`: Presa in carico
- `POST /api/emendamenti/stato/{idEmendamento}`: Cambio stato

**Integrazioni**:
- `GET /api/emendamenti/request-integration/type/{idEmendamento}`: Tipo richiesta disponibile
- `POST /api/emendamenti/request-integration/{idEmendamento}`: Invia richiesta
- `POST /api/emendamenti/request-integration/preview/{idEmendamento}`: Anteprima PDF
- `POST /api/emendamenti/richieste/{idEmendamento}`: Lista richieste

**Documenti**:
- `GET /api/emendamenti/allegati/get/{idEmendamento}`: Lista allegati
- `GET /api/emendamenti/emendamentoFile/get/{idEmendamento}`: File emendamento
- `GET /api/emendamenti/downloadEmendamento/{idEmendamento}`: Download emendamento
- `GET /api/emendamenti/anteprimaPdf/{idEmendamento}`: Anteprima PDF

**Approvazione**:
- `POST /api/emendamenti/accept/{idEmendamento}`: Accetta emendamento (TODO)
- `POST /api/emendamenti/reject/{idEmendamento}`: Rifiuta emendamento (TODO)

## Struttura Database

### Tabella Principale: ops_prg_eme_emendamento

**PK/FK**: `id_chk_ist` (1-1 con ops_chk_ist)

**Numerazione**:
- `yr_anno_emendamento`: Anno emendamento
- `pg_progressivo_anno_emendamento`: Progressivo annuale
- `cd_project_code`: Codice progetto

**Dati richiesta**:
- `ts_data_richiesta`: Data/ora richiesta
- `id_utente_richiesta`: Utente richiedente
- `id_ruolo_utente_richiesta`: Ruolo utente richiedente
- `nt_note_richiesta`: Note richiesta

**Contesto funzionale**:
- `id_tipo_emendamento`: Tipo emendamento
- `id_programma_eu`: Programma europeo

**Collegamenti**:
- `id_record`: Record associato
- `id_comunicazione`: Comunicazione associata

**Protocollo**:
- `va_numero_protocollo`: Numero protocollo
- `ts_data_protocollo`: Data protocollo

**Invio**:
- `tp_invio_tipo_mail`: Tipo mail invio
- `dl_indirizzi_mail_destinatari`: Destinatari mail

**Presa in carico**:
- `id_utente_in_carico`: Utente responsabile
- `ts_presa_in_carico`: Data presa in carico

**Flag**:
- `fl_has_emendamenti_relati`: Ha emendamenti correlati
- `fl_richiede_allegati_destinatario`: Richiede allegati destinatario
- `fl_interim_variazione_budget`: Variazione budget interim

**Decreti**:
- `id_decreto`: Decreto associato

## Storico Stati

Ogni cambio stato viene registrato in `ops_chk_ist_stato`:
- `id_ist`: ID istanza
- `id_stato`: Nuovo stato
- `id_utente`: Utente che ha effettuato il cambio
- `ts_stato`: Timestamp del cambio

## Note Tecniche

### Transazioni
Tutti i servizi sono annotati con `@Transactional` per garantire atomicità delle operazioni.

### Lazy Loading
Le relazioni JPA usano `FetchType.LAZY` per ottimizzare le performance. Il caricamento esplicito viene effettuato quando necessario (es. `Hibernate.initialize()`).

### Validazioni
- Controllo ruoli tramite `OnboardingService.isRuoloEsternoOnBoarding()`
- Verifica permessi accesso progetti tramite `CommonService.iCanAccessToProject()`
- Validazione stati prima delle transizioni

### Regole Cross-Campo (AT_LEAST_ONE_OF, EXACTLY_ONE_OF, ALL_OF, AT_LEAST_N_OF)

Il sistema supporta regole di validazione cross-campo a livello di sezione tramite il servizio `ChkRulesEvaluationService`.

**Operatori supportati**:
- `AT_LEAST_ONE_OF(campo1,campo2)`: Almeno uno dei campi deve essere compilato
- `EXACTLY_ONE_OF(campo1,campo2)`: Esattamente uno dei campi deve essere compilato
- `ALL_OF(campo1,campo2,campo3)`: Tutti i campi devono essere compilati
- `AT_LEAST_N_OF(n,campo1,campo2)`: Almeno n campi devono essere compilati

**Configurazione**:
Le regole cross-campo sono configurate nella tabella `ops_chk_mtd_campo_rule` con:
- `id_campo`: NULL (regola a livello di sezione)
- `id_sezione`: ID della sezione contenente i campi
- `vl_condizione`: Stringa con l'operatore e i campi (es. `AT_LEAST_ONE_OF(EME_RV_CDO_CCB_IBAN_COMMERCIALE,EME_RV_CDO_CCB_INTESTATARIO)`)
- `ds_query_sql_risultante`: Messaggio di errore da mostrare

**Risposta errore**:
Quando una regola cross-campo fallisce, la risposta HTTP include:
- `cdVariazione`: Codice della sezione
- `cdCampo`: Primo campo della condizione (per identificare il campo da evidenziare nel frontend)
- `code`: "CROSS_FIELD_RULE" (codice standardizzato)
- `message`: Messaggio di errore configurato

**Metodo helper**:
Il metodo `extractFirstCampoFromCondition()` in `ChkRulesEvaluationService` estrae il primo campo dalla condizione per identificare il campo con errore nel frontend.

### Eccezioni
Uso di `BusinessException` con `ExceptionType` per gestire errori di business in modo strutturato.

## Integrazioni con Sistemi Esterni

### PMM / BM (Commissione Europea)
- Fonte ufficiale dei dati progettuali
- myErasmus non modifica direttamente i dati EU
- Integrazione per importazione dati KA121

### URBI (Protocollazione)
- Sistema di protocollo documentale
- Generazione numeri di protocollo
- Scaricamento documenti protocollati
- Gestione firme P7M

### SharePoint (Archiviazione Documentale)
- Archiviazione documenti emendamenti
- Archiviazione allegati variazioni
- Archiviazione lettere di richiesta integrazione
- Path configurabili per tipologia documento

## Regole di Business Trasversali

- Le Variazioni possono essere inserite in qualunque fase del ciclo di vita del Progetto
- La valutazione avviene solo sugli Emendamenti
- Le Variazioni possono essere propagate su più Progetti prima dell'invio
- Non tutte le Variazioni sono rifiutabili
- Una Richiesta di Variazione può generare un Emendamento anche in caso di presa d'atto bonaria
- Per ciascun Progetto può esistere al massimo una Richiesta di Variazione in stato BOZZA

## Struttura delle Tabelle di Configurazione e Script SQL

Il sistema di variazioni ed emendamenti utilizza tabelle di metadato per configurare il comportamento delle sezioni, campi, regole e calcoli. Queste configurazioni sono gestite attraverso script SQL organizzati nella cartella `Script Emendamenti`.

### Organizzazione degli Script SQL

Gli script di configurazione sono organizzati in due sottocartelle:

#### 01_ddl - Data Definition Language
Contiene gli script di creazione delle tabelle:
- `1 - emendamenti - DDL.sql`: DDL completo per tutte le tabelle del sistema emendamenti
- `-1 rollback.sql`: Script di rollback per le tabelle create

#### 02_dml - Data Manipulation Language
Contiene gli script di popolazione e configurazione delle tabelle:
- `5 - Gruppi.sql`: Configurazione `ops_chk_mtd_gruppo`
- `6 - Sezioni.sql`: Configurazione `ops_chk_mtd_sezione`
- `7 - Tipi Sezioni.sql`: Configurazione `ops_chk_cfg_tipo_sezione`
- `8 - sezione_allegato.sql`: Configurazione `ops_chk_mtd_sezione_allegato`
- `9 - stati_emendamenti.sql`: Configurazione stati workflow
- `10 - Campi.sql`: Configurazione `ops_chk_mtd_campo`
- `11 - Campi Rule.sql`: Configurazione `ops_chk_mtd_campo_rule`
- `12 - Abilitazioni sezioni.sql`: Configurazione `ops_chk_cfg_abilitazioni_sezione`
- `14 - Variazioni Sezioni.sql`: Configurazione `ops_chk_cfg_variazione_sezione`
- `87_CreateTable_ops_chk_mtd_campo_calcolo.sql`: DDL e configurazione `ops_chk_mtd_campo_calcolo`
- `88_Configurazioni_Fix.sql`: Fix e configurazioni aggiuntive
- `89_Configurazioni_Fix.sql`: Fix e configurazioni aggiuntive (secondo file)

### Tabelle di Metadato

#### ops_chk_mtd_gruppo
Definisce i gruppi di sezioni (es. gruppi di checklist, gruppi di variazione).

**Colonne principali**:
- `id`: UUID identificativo
- `cd_gruppo`: Codice del gruppo (es. EME_CHK_FORM, EME_RV_CAMBIO_DATI_ORGANIZZAZIONE)
- `dl_gruppo`: Descrizione del gruppo
- `nt_html_info`: Informazioni HTML aggiuntive (es. link a documentazione UE)
- `fl_propagabile_multi_progetto`: Flag YES/NO per propagabilità multi-progetto
- `nr_ordine`: Ordine di visualizzazione
- `fl_attiva`: Flag YES/NO per stato attivo
- `yr_call`, `cd_round`, `cd_settore`, `cd_ka`: Ambito applicativo (NULL = wildcard)
- `dt_inizio_validita`, `dt_fine_validita`: Periodo di validità
- Il gruppo non contiene un riferimento diretto al tipo: l'associazione al tipo è gestita dalla sezione tramite `ops_chk_mtd_sezione.id_tipo`.

#### ops_chk_mtd_sezione
Definisce le sezioni all'interno dei gruppi.

**Colonne principali**:
- `id`: UUID identificativo
- `id_gruppo`: FK a `ops_chk_mtd_gruppo`
- `id_tipo`: tipo di emendamento/checklist associato alla sezione (NULL quando non specificato)
- `cd_sezione`: Codice della sezione (es. EME_CHK_FORM_COMPLETEZZA, EME_RV_DATI_ORG_IBAN)
- `dl_descrizione`: Descrizione della sezione
- `nr_ordine`: Ordine di visualizzazione
- `fl_attiva`: Flag YES/NO per stato attivo
- `fl_duplicabile`: Flag YES/NO per duplicabilità
- `fl_minor_change`: Flag YES/NO per minor change
- `fl_abilita_reject`: Flag YES/NO per abilitazione reject
- `fl_richiede_emendamento`: Flag YES/NO per requisito emendamento
- `ts_disabilitazione`: Timestamp disabilitazione
- `nt_note`: Note aggiuntive
- `dt_inizio_validita`, `dt_fine_validita`: Periodo di validità

#### ops_chk_mtd_campo
Definisce i campi all'interno delle sezioni.

**Colonne principali**:
- `id`: UUID identificativo
- `id_sezione`: FK a `ops_chk_mtd_sezione`
- `cd_campo`: Codice del campo (es. EME_RV_CDO_CCB_IBAN_COMMERCIALE)
- `dl_label`: Etichetta del campo
- `dl_print_label`: Etichetta per stampa
- `tp_dato`: Tipo di dato (TEXT, SELECT_QUERY, HIDDEN_TEXT, DATE, NUMBER, etc.)
- `fl_obbligatorio`: Flag YES/NO per obbligatorietà
- `nr_ordine`: Ordine di visualizzazione
- `ds_query_sql`: Query SQL per SELECT_QUERY
- `ds_value_query_sql`: Query SQL per valori
- `vl_default`: Valore di default
- `vl_regex`: Regex di validazione
- `ds_error_message`: Messaggio di errore
- `fl_attivo`: Flag YES/NO per stato attivo
- `dt_inizio_validita`, `dt_fine_validita`: Periodo di validità
- `fl_richiesta_integrazione`: Flag YES/NO per richiesta integrazione
- `id_richiesta_integrazione`: FK a tipo richiesta integrazione
- `fl_da_confermare`: Flag YES/NO per conferma
- `fl_da_visualizzare`: Flag YES/NO per visualizzazione

#### ops_chk_cfg_variazione_sezione
Collega le variazioni (campi) alle sezioni.

**Colonne principali**:
- `id`: UUID identificativo
- `id_variazione`: FK a `ops_chk_mtd_campo` (campo che rappresenta la variazione)
- `id_sezione`: FK a `ops_chk_mtd_sezione`
- `fl_attiva`: Flag YES/NO per stato attivo

#### ops_chk_cfg_abilitazioni_sezione
Definisce le abilitazioni delle sezioni per ambito applicativo.

**Colonne principali**:
- `id`: UUID identificativo
- `id_sezione`: FK a `ops_chk_mtd_sezione`
- `yr_call`: Anno call (NULL = wildcard)
- `cd_round`: Round (NULL = wildcard)
- `cd_settore`: Settore (NULL = wildcard)
- `cd_ka`: Key Action (NULL = wildcard)
- `fl_abilitato`: Flag YES/NO per abilitazione
- `dt_inizio_validita`, `dt_fine_validita`: Periodo di validità

#### ops_chk_cfg_tipo_sezione
Collega i tipi di emendamento alle sezioni.

**Colonne principali**:
- `id`: UUID identificativo
- `id_tipo`: FK a tipo di emendamento
- `id_sezione`: FK a `ops_chk_mtd_sezione`
- `fl_attiva`: Flag YES/NO per stato attivo

#### ops_chk_mtd_campo_rule
Definisce le regole di validazione per i campi (incluso cross-field rules).

**Colonne principali**:
- `id`: UUID identificativo
- `id_campo`: riferimento al campo target (NULL per regole cross-campo)
- `id_sezione`: sezione di riferimento per regole cross-campo (NULL per regole a livello campo)
- `cd_campo_condizione`: codice del campo condizionante (NULL quando la condizione è definita a livello sezione)
- `vl_condizione`: Valore condizione o operatore (es. AT_LEAST_ONE_OF(...))
- `tp_dato_risultante`: Tipo dato risultante
- `ds_query_sql_risultante`: Query o messaggio errore
- `fl_obbligatorio_risultante`: Flag obbligatorietà risultante
- `nr_priorita`: Priorità di valutazione
- `dt_inizio_validita`, `dt_fine_validita`: Periodo di validità

#### ops_chk_mtd_campo_calcolo
Definisce i calcoli automatici per i campi.

**Colonne principali**:
- `id`: UUID identificativo
- `id_campo_calcolato`: FK a `ops_chk_mtd_campo` (campo calcolato)
- `cd_campo_trigger`: Codice campo trigger
- `tp_calcolo`: Tipo calcolo (SQL_QUERY, JAVA_FORMULA)
- `ds_calcolo_sql`: Query SQL con placeholder
- `cd_formula`: Codice formula Java
- `nr_priorita`: Priorità di esecuzione
- `dt_inizio_validita`, `dt_fine_validita`: Periodo di validità

#### ops_chk_mtd_sezione_allegato
Definisce gli allegati richiesti per ogni sezione.

**Colonne principali**:
- `id`: UUID identificativo
- `id_sezione`: FK a `ops_chk_mtd_sezione`
- `id_tipo_documento`: FK a tipo documento
- `fl_obbligatorio`: Flag YES/NO per obbligatorietà
- `fl_richiede_firma`: Flag YES/NO per firma
- `fl_sostituibile`: Flag YES/NO per sostituibilità
- `nr_ordine`: Ordine di visualizzazione
- `nt_note`: Note
- `dt_inizio_validita`, `dt_fine_validita`: Periodo di validità

### Pattern di Configurazione

#### Inserimento con Controllo Duplicati
Gli script DML utilizzano pattern con `WHERE NOT EXISTS` per evitare duplicati:

```sql
INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, ...)
VALUES('uuid'::uuid, 'uuid'::uuid, 'CODICE', ...)
WHERE NOT EXISTS (
    SELECT 1 FROM eplusop.ops_chk_mtd_campo
    WHERE id_sezione = 'uuid'::uuid
    AND cd_campo = 'CODICE'
);
```

#### Conflict Resolution per Chiavi Composite
Per tabelle con chiavi composite (es. `ops_chk_cfg_variazione_sezione`):

```sql
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES(...)
ON CONFLICT (id_variazione, id_sezione) DO NOTHING;
```

#### Generazione UUID
Gli script utilizzano UUID generati manualmente o tramite `gen_random_uuid()`:

```sql
gen_random_uuid()::uuid
```

### Modifica delle Configurazioni

Per modificare le configurazioni esistenti, si consiglia di creare script delta con:
- `UPDATE` per modificare record esistenti
- `INSERT` con `WHERE NOT EXISTS` per aggiungere nuovi record
- `DELETE` con condizioni specifiche per rimuovere record

Esempio di pattern per modifica agevolata:
```sql
-- Modifica descrizione gruppo
UPDATE eplusop.ops_chk_mtd_gruppo
SET dl_gruppo = 'Nuova descrizione'
WHERE cd_gruppo = 'EME_CHK_FORM';

-- Aggiunta nuovo campo a sezione
INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, ...)
SELECT gen_random_uuid(), (SELECT id FROM eplusop.ops_chk_mtd_sezione WHERE cd_sezione = 'EME_RV_DATI_ORG_IBAN'), 'NUOVO_CAMPO', 'Nuovo campo', ...
WHERE NOT EXISTS (
    SELECT 1 FROM eplusop.ops_chk_mtd_campo
    WHERE cd_campo = 'NUOVO_CAMPO'
);
```

---
*Ultimo aggiornamento: 17 Dicembre 2026*
