# Emendamenti - Workflow e Flussi Operativi

## Workflow e Gestione degli Stati

### Stati dell'Emendamento

Il workflow dell'emendamento segue queste transizioni di stato:

```
BOZZA (Bozza)
    ↓
INVIATA (Inviata)
    ↓
INCARIC (Assegnata a ufficiale AN)
    ↓
IN_INTEGRAZIONE (In Integrazione) [Opzionale]
    ↓
DAFIRM (Da firmare dal DG) OPPURE EMEND (Emendato) OPPURE RIGETT (Rifiutato)
```

**Descrizioni degli Stati:**

| Stato | Descrizione | Chi Può Transizionare |
|-------|-------------|-------------------|
| BOZZA | Stato bozza, modificabile dall'organizzazione | Organizzazione |
| INVIATA | Inviata all'AN, in attesa di assegnazione | Organizzazione |
| INCARIC | Assegnata a ufficiale AN per valutazione | Ufficiale AN |
| IN_INTEGRAZIONE | In attesa di integrazione dall'organizzazione | Ufficiale AN |
| DAFIRM | Approvata, in attesa di firma DG | Ufficiale AN |
| EMEND | Stato finale approvato | Ufficiale AN |
| RIGETT | Stato rifiutato | Ufficiale AN |

### Logica delle Transizioni di Stato

Il `ChkEmendamentoWorkflowService` gestisce le transizioni di stato:

**takeInCharge()**: Transizione da INVIATA a INCARIC
- Assegna l'emendamento all'ufficiale AN corrente
- Imposta `idUtenteInCarico` e `tsDataPresaInCarico`

**cambiaStato()**: Metodo generale di cambio stato
- Valida le transizioni consentite
- Assegna numero progressivo alla transizione DAFIRM o EMEND (solo per tipi non BILAT_FIRMA_DG)
- Aggiorna il flag `flDocDefinitivo` sui documenti quando si raggiunge DAFIRM o EMEND

**emendatoDaUrbi()**: Gestisce le modifiche di stato attivate dal sistema URBI

**acceptEmendamento()**: Transizione allo stato EMEND
- Valida lo stato corrente
- Aggiorna i flag dei documenti
- Attiva la propagazione se applicabile

**rejectEmendamento()**: Transizione allo stato RIGETT
- Registra il motivo del rifiuto
- Aggiorna i flag dei documenti

### Comportamento Specifico per UNILAT_PV_COORD (Firma Coordinatrice)

Alla conferma delle valutazioni (`ChkValutazioniService.confermaValutazioni`):
- L'emendamento transita sempre a **DAFIRM** (da firmare), indipendentemente dal flag `flRichiedeProtocollo` del tipo
- Il documento di variazione **non viene protocollato** via URBI: `salvaEmendamento` protocolla solo se `fl_richiede_protocollo = YES` **e** `fl_richiede_emendamento = NO` in `ops_chk_mtd_tipo` (per coord `fl_richiede_emendamento = YES`, quindi la protocollazione avviene dopo la firma)
- Non viene mai impostato lo stato EMEND automaticamente: la transizione a EMEND avviene solo quando un protocollo firmato esiste su URBI (job `AGGIORNA_EMENDAMENTI_FIRMATI`) o con cambio stato manuale (`cambiaStato` DAFIRM → EMEND)

### Protocollazione e Mail in base a ops_chk_mtd_tipo

La protocollazione automatica del documento emendamento e l'invio della mail di esito dipendono dalla configurazione del tipo in `ops_chk_mtd_tipo`:

- **Protocollazione durante richiesta di variazione** (`invioRichiestaVariazione`, `submitVariazioni`): **DISABILITATA** - la protocollazione URBI non viene più effettuata durante il passaggio da BOZZA a INVIATA
- **Protocollazione in `salvaEmendamento`**: solo se `fl_richiede_protocollo = YES` e `fl_richiede_emendamento = NO` - per tipi che richiedono protocollo ma non emendamento formale
- **Protocollazione al passaggio in EMEND** (`protocollaSeConfigurato` in `ChkEmendamentoWorkflowService`): per tipi con `fl_richiede_protocollo = YES` e `fl_richiede_emendamento = YES` - la protocollazione avviene quando l'emendamento transita a EMEND (dopo firma URBI)
- **Mail esito emendamento** (`sendMailEmendamentoPositiva`): inviata una sola volta **al passaggio di stato in EMEND** (emendato), centralizzata in `ChkEmendamentoWorkflowService.cambioStato` / `emendatoDaUrbi` → `MailService.sendMailEsitoEmendamentoSeEmendato`; mai in DAFIRM. Solo se `tp_invio_tipo_mail = PEO` (copiato su `ops_prg_eme_emendamento`) e il progetto è attivo (`checkProgettoAttivo`). I progetti (principale + propagati) sono raggruppati per rappresentante legale: una mail per RL distinto con i destinatari dei propri progetti; `mail_audit_log.projectCode` riporta il progetto principale
- **Mail richiesta di variazione** (`sendMailRichiestaVariazione`): inviata sempre all'invio/submit, senza controllo `checkProgettoAttivo`

### Logica di Numerazione degli Emendamenti

Solo gli emendamenti di tipo **BILAT_FIRMA_DG** (Firma DG) hanno una numerazione progressiva assegnata manualmente dall'Agenzia Nazionale.

#### Assegnazione del Numero (BILAT_FIRMA_DG)

**Durante la valutazione AN:**
1. L'ufficiale AN compila il campo `EME_CHK_NUMERO_EMENDAMENTO` nella checklist di valutazione
2. Il sistema verifica che il numero inserito sia maggiore del massimo esistente per quel project code
3. Se valido, il numero viene salvato in `pgProgressivoAnnoEmendamento` e l'anno corrente in `yrAnnoEmendamento`
4. La validazione impedisce l'inserimento di numeri duplicati o inferiori al massimo esistente

**Validazione del numero:**
```sql
SELECT coalesce(max(e.pgProgressivoAnnoEmendamento), 0)
FROM OpsPrgEmeEmendamento e
WHERE e.cdProjectCode = :cdProjectCode
```
- Il numero inserito deve essere > max + 1
- Se non valido, viene restituito un errore di validazione

#### Sincronizzazione con URBI

**Import da URBI:**
- Durante l'import di emendamenti pregressi, il numero viene estratto dall'oggetto del protocollo URBI
- Pattern regex: `EMENDAMENTO\s+N\s*R?\.?\s*(\d+)`
- Esempio: "EMENDAMENTO N. 1 CONVENZIONE N. 2022-1-IT02-KA131-HED-000061178" → numero = 1
- Il numero estratto sovrascrive il valore in `pgProgressivoAnnoEmendamento`

**Aggiornamento da URBI:**
- Il job `AGGIORNA_EMENDAMENTI_FIRMATI` verifica su URBI se esiste un protocollo firmato
- Se trovato, estrae il numero dall'oggetto e aggiorna l'emendamento
- Se su URBI non ci sono protocolli, viene mantenuto il numero assegnato in myErasmus

#### Altri Tipi di Emendamento

Per gli altri tipi di emendamento (UNILAT_PV_COORD, UNILAT_PV_BONARIA):
- Non viene assegnato un numero progressivo manuale
- Se necessario, il sistema può assegnare automaticamente un progressivo durante la transizione a DAFIRM/EMEND
- La logica di calcolo automatico usa `max + 1` per project code

### Logica di Calcolo per SELCON_COMPLETE_AMND

Il tag `SELCON_COMPLETE_AMND` viene utilizzato per recuperare il progressivo degli emendamenti dal sistema PMM durante l'import o la sincronizzazione.

#### Algoritmo di Calcolo

**1. Filtro dei task PMM**

Il sistema cerca task che soddisfano i seguenti criteri:
```java
if ("SELCON_COMPLETE_AMND".equals(task.getTaskName())
    && "accept".equals(task.getOutcome())
    && projectCode.equals(task.getProjectCode()))
```

- `taskName` = 'SELCON_COMPLETE_AMND'
- `outcome` = 'accept'
- `projectCode` corrisponde al progetto specificato

**2. Estrazione versione dal taskTitle**

Dai task filtrati, viene estratto il numero di versione dal `taskTitle` usando un pattern regex:

```java
Pattern pattern = Pattern.compile("\\[\\s*v(\\d+)\\s*\\]");
```

- Pattern regex: `[ v{numero} ]`
- Esempio: "Create change or amendment - [ v3 ]" → versione = 3

**3. Calcolo del progressivo**

Il progressivo finale viene calcolato come:

```java
Integer result = Math.max(maxVersion != null ? maxVersion : 0, rowCount);
```

- `maxVersion`: versione più alta trovata nei taskTitle
- `rowCount`: numero totale di task che soddisfano il filtro
- Il risultato è il massimo tra i due valori

#### Fonte dei Dati

Il sistema utilizza due fonti dati con priorità:

1. **API PMM (prima scelta)**: `restClientService.getPmmProjectTasksByProjectCodeOnly()`
2. **DB locale (fallback)**: query su tabella `PmmProjectTasks` (tabella `eu_pmm_project_tasks`)

Il DB locale viene interrogato **solo se l'API PMM non è raggiungibile** (errore di rete o timeout). Se l'API risponde correttamente ma senza task corrispondenti, il sistema considera assenti i pregressi e non ricorre al DB.

I task name PMM sono centralizzati nell'enum `PmmTaskNameType` (`it.csi.eoperationsBE.enums`), che contiene tutti i valori ufficiali del task PMM.

#### Esempio Pratico

Per un project code con 3 task SELCON_COMPLETE_AMND con outcome='accept':

- Task 1: "Create change or amendment - [ v1 ]"
- Task 2: "Create change or amendment - [ v2 ]"
- Task 3: "Create change or amendment - [ v5 ]"

Risultato:
- `maxVersion` = 5
- `rowCount` = 3
- `result` = max(5, 3) = 5

Questo valore viene utilizzato come progressivo per l'emendamento durante l'import o la sincronizzazione con PMM.

#### Numero suggerito dall'API `/numero-emendamento`

Per gli emendamenti `BILAT_FIRMA_DG`, l'endpoint `GET /api/emendamenti/numero-emendamento/{idEmendamento}` suggerisce il numero da inserire nella checklist. Il numero restituito è:

```
max(pmmProgressivo, maxMyErasmus) + 1
```

dove:
- `pmmProgressivo` = `max(maxVersion, rowCount)` calcolato dai task PMM (se presenti)
- `maxMyErasmus` = massimo `pg_progressivo_anno_emendamento` già presente su myErasmus per il project code

In questo modo il numero suggerito è sempre maggiore sia dei pregressi PMM sia delle numerazioni già assegnate su myErasmus, e supera la validazione checklist (`numero > max`).

### Stati della Checklist

Le checklist hanno il proprio workflow:

```
IN_COMPILAZIONE (In Compilazione)
    ↓
COMPLETATA (Completata)
```

La checklist viene creata quando un emendamento raggiunge lo stato di valutazione (INCARIC).

## Flussi Operativi Dettagliati

### Flusso 1: Creazione e Invio Variazione (Organizzazione)

**Attore**: Organizzazione/Beneficiario

**Passo 1: Recupero Form Variazioni**
```
GET /api/emendamenti/variazioni/get/{projectCode}
```
- Il sistema verifica se esiste già una bozza per il progetto
- Se esiste una bozza in stato BOZZA o IN_INTEGRAZIONE, viene caricata
- Altrimenti viene creata una form vuota
- Restituisce le categorie/gruppi di variazioni disponibili

**Passo 2: Compilazione Variazioni**
```
POST /api/emendamenti/variazioni/save
```
- L'utente compila i campi delle variazioni richieste
- Il sistema salva i valori in `ops_chk_ist_valore`
- Lo stato rimane BOZZA (modificabile)

**Passo 3: Validazione**
```
POST /api/emendamenti/variazioni/validate
```
- Il sistema valida tutti i campi compilati
- Applica le regole di validazione dai metadati
- Restituisce errori e warnings
- Nessuna persistenza dei dati

**Passo 4: Upload Allegati**
```
POST /api/emendamenti/variazioni/attachments/upload
```
- L'utente carica i documenti richiesti
- I file vengono salvati su SharePoint
- Viene creato un record in `ops_chk_ist_allegato`

**Passo 5: Submit Variazione**
```
POST /api/emendamenti/variazioni/submit
```
- Il sistema valida tutti i dati
- Transita lo stato da BOZZA a INVIATA
- Crea l'entità `OpsPrgEmeEmendamento`
- Assegna il tipo di emendamento (BILAT_FIRMA_DG, UNILAT_PV_COORD, UNILAT_PV_BONARIA)
- Se selezionati, configura la propagazione multi-progetto

### Flusso 2: Valutazione Emendamento (Agenzia Nazionale)

**Attore**: Ufficiale AN

**Passo 1: Presa in Carico**
```
POST /api/emendamenti/take-in-charge/{idEmendamento}
```
- L'ufficiale AN prende in carico l'emendamento
- Transita lo stato da INVIATA a INCARIC
- Imposta `idUtenteInCarico` e `tsPresaInCarico`
- Viene creata la checklist di valutazione

**Passo 2: Recupero Valutazioni**
```
GET /api/emendamenti/valutazioni/get/{idEmendamento}
```
- Il sistema recupera i valori delle variazioni EME_RV_*
- Recupera i campi della checklist EME_CHK_*
- Determina i progetti propagabili
- Restituisce la form di valutazione

**Passo 3: Salvataggio Valutazioni Parziali**
```
POST /api/emendamenti/valutazioni/save
```
- L'ufficiale AN salva le valutazioni dei singoli campi
- Imposta l'esito (CONFERMATA, RIGETTATA, PRESA_VISIONE)
- Aggiinge note di valutazione
- Lo stato della checklist rimane IN_COMPILAZIONE

**Passo 4: Richiesta Integrazione (Opzionale)**
```
GET /api/emendamenti/request-integration/type/{idEmendamento}
POST /api/emendamenti/request-integration/{idEmendamento}
```
- Se la valutazione è negativa, l'AN può richiedere integrazioni
- Determina il tipo (RICHIESTA, SOLLECITO, ULTIMATUM)
- Genera il PDF della richiesta
- Invia notifica email all'organizzazione
- Transita lo stato a IN_INTEGRAZIONE

**Passo 5: Conferma Valutazioni**
```
POST /api/emendamenti/valutazioni/conferma
```
- L'ufficiale AN conferma tutte le valutazioni
- Il sistema valida che tutti i campi obbligatori siano confermati
- Transita la checklist a COMPLETATA
- Se accettato, transita l'emendamento a DAFIRM o EMEND
- Se rifiutato, transita a RIGETT
- Esegue la propagazione multi-progetto se configurata

### Flusso 3: Propagazione Multi-Progetto

**Logica di Propagazione**

Il sistema supporta la propagazione automatica delle variazioni su più progetti della stessa organizzazione:

**Criteri di Selezione Progetti Target:**
1. Stesso OID dell'organizzazione
2. Ruolo 'APP' (Applicant)
3. Paese IT o SM
4. Non in stati PMM esclusi
5. Utente ha visibilità sui progetti

**Tipi di Propagazione:**

| Tipo Emendamento | Comportamento |
|----------------|---------------|
| BILAT_FIRMA_DG | Propagazione inibita durante valutazione |
| UNILAT_PV_COORD | Unico emendamento con documento multi-progetto (come bonaria), stato DAFIRM, nessuna protocollazione URBI |
| UNILAT_PV_BONARIA | Unico emendamento con documento multi-progetto; protocollazione URBI solo se `fl_richiede_protocollo = YES` e `fl_richiede_emendamento = NO` in `ops_chk_mtd_tipo` |

**Flusso di Propagazione:**
1. Recupera i progetti propagabili dal database
2. Filtra in base ai project code selezionati dall'utente
3. Per BILAT_FIRMA_DG e altri tipi: per ogni progetto target crea nuova istanza `OpsChkIst`, copia i valori, crea record `OpsChkIstPropagazione`, replica gli allegati su SharePoint, genera il documento emendamento e invia comunicazione/email di esito emendamento positivo
4. Per UNILAT_PV_BONARIA e UNILAT_PV_COORD: nessuna istanza separata; il documento di variazione viene generato una sola volta con tutti i projectCode selezionati e per ogni progetto selezionato viene inviata comunicazione/email di esito emendamento positivo usando l'emendamento principale
5. Crea una nuova richiesta cumulativa per i progetti "rimanenti" non selezionati

Per i dettagli sulle notifiche e la gestione degli errori durante la propagazione, vedere [04-Emendamenti-Propagazione.md](./04-Emendamenti-Propagazione.md).
