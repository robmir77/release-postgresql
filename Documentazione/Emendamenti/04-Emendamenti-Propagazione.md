# Emendamenti - Propagazione Multi-Progetto

## Logica di Propagazione

Il sistema supporta la propagazione delle variazioni su più progetti della stessa organizzazione. Questo è gestito da `ChkVariazioniPropagationService`.

### Criteri di Propagazione

- L'OID dell'organizzazione deve corrispondere
- I progetti target devono avere ruolo 'APP' (Applicant)
- Il paese deve essere IT o SM
- Il progetto non deve essere negli stati PMM esclusi (CANCELLED, REJ_ELEGIBILITY, ecc.)
- Per ruoli non-AN, l'utente deve avere visibilità sui progetti target

### Stati PMM Esclusi

- CANCELLED
- REJ_ELEGIBILITY
- REJ_DOUBLE_FUNDING
- REJ_MULT_SUBMIS
- REJ_RES_LIST
- REJECTED_RA
- REJ_OP_CAPACITY
- REJ_FIN_CAPACITY
- REJ_INSUF_BUDGET
- REJ_BELOW_QUAL_THRESHOLDS
- REJ_MAX_NUM_ACCR
- NOT_ELIGIBLE

## Propagazione per Tipo di Emendamento

| Tipo Emendamento | Comportamento Propagazione |
|------------------|---------------------|
| BILAT_FIRMA_DG | Inibita durante la valutazione |
| UNILAT_PV_COORD | Unico emendamento multi-progetto (come bonaria), stato DAFIRM, nessuna protocollazione URBI |
| UNILAT_PV_BONARIA | Unico emendamento multi-progetto; protocollazione URBI solo se `fl_richiede_protocollo = YES` e `fl_richiede_emendamento = NO` in `ops_chk_mtd_tipo` |

## Tracciamento della Propagazione

Il `PropagazioneResultDTO` traccia i risultati della propagazione:
- Lista dei successi
- Lista degli errori con motivi

## Flusso di Propagazione Dettagliato

**Criteri di Selezione Progetti Target:**
1. Stesso OID dell'organizzazione
2. Ruolo 'APP' (Applicant)
3. Paese IT o SM
4. Non in stati PMM esclusi
5. Utente ha visibilità sui progetti

**Tipi di Propagazione:**

| Tipo Emendamento | Comportamento |
|----------------|---------------|
| BILAT_FIRMA_DG | Propagazione inibita durante validazione |
| UNILAT_PV_COORD | Unico emendamento con documento multi-progetto (come bonaria), stato DAFIRM |
| UNILAT_PV_BONARIA | Unico emendamento con documento multi-progetto; protocollazione URBI solo se prevista dalla configurazione `ops_chk_mtd_tipo` |

**Flusso di Propagazione (BILAT_FIRMA_DG e altri tipi):**
1. Recupera i progetti propagabili dal database
2. Filtra in base ai project code selezionati dall'utente
3. Per ogni progetto target:
   - Crea nuova istanza `OpsChkIst`
   - Copia i valori delle variazioni
   - Crea una **nuova checklist** per l'istanza propagata (duplicazione, non condivisione) e ne copia i valori `EME_CHK_*` da `ops_chk_ist_valore` della checklist sorgente (`replicaChecklist` + `replicaValoriChecklist` in `ChkValutazioniService`), quindi la marca `COMPLETATA` (`passaChecklistACompletata`)
   - Crea record `OpsChkIstPropagazione`
   - Replica i file allegati su SharePoint
   - Genera il documento emendamento (`salvaEmendamento`)
4. Crea una **nuova richiesta cumulativa** per i progetti "rimanenti" non selezionati (in stato INVIATA): una sola istanza `OpsChkIst` per il primo progetto rimanente (progetto principale) e un solo `OpsPrgEmeEmendamento`; il documento emendamento viene generato con **tutti** i projectCode rimanenti (`salvaEmendamento(nuovaIstanza, progettiRimanenti)`) e per ciascun progetto rimanente viene registrata la tracciatura `OpsChkIstPropagazione`.

**Flusso di Propagazione (UNILAT_PV_BONARIA e UNILAT_PV_COORD):**
1. Non vengono create istanze `OpsChkIst` separate per i progetti selezionati: l'emendamento principale contiene già le variazioni per tutti i projectCode
2. Il documento di variazione viene generato **una sola volta** con tutti i projectCode selezionati (`salvaEmendamento(emendamentoFresh, progettiDocumento)` → `generaEmendamento` con `projectCodeSelezionati`)
3. Per ogni progetto selezionato viene inviata la comunicazione di **esito emendamento positivo** (`CFG_COMUNICAZIONE_EMENDAMENTO_OK`) usando l'emendamento principale; la **email** `EME_ESITO_EMENDAMENTO_POS` NON viene inviata qui, ma al passaggio di stato in **EMEND** (vedi "Notifiche durante la Propagazione")
4. I progetti "rimanenti" non selezionati diventano una **nuova richiesta cumulativa** in stato INVIATA (come sopra)

**Differenze tra UNILAT_PV_BONARIA e UNILAT_PV_COORD:**
- **UNILAT_PV_BONARIA**: la protocollazione del documento via URBI (`salvaEmendamento` → `protocollaEmendamento`) dipende dalla configurazione `ops_chk_mtd_tipo` (`fl_richiede_protocollo = YES` e `fl_richiede_emendamento = NO`); con la configurazione corrente (`fl_richiede_protocollo = NO`) il documento **non viene protocollato** e l'emendamento transita a EMEND senza protocollo URBI
- **UNILAT_PV_COORD**: il documento **non viene protocollato** dal sistema e l'emendamento resta in stato **DAFIRM** (da firmare); transita a EMEND solo quando un protocollo firmato esiste su URBI (job `AGGIORNA_EMENDAMENTI_FIRMATI`) o con cambio stato manuale

## Notifiche durante la Propagazione

Durante la conferma della valutazione, per gli emendamenti propagati viene inviata la notifica di **esito emendamento positivo**, non quella di "richiesta di variazione sottomessa":

- Comunicazione in-app: `ComunicazioniService.sendComunicazioneEmendamentoPositiva` (configurazione `CFG_COMUNICAZIONE_EMENDAMENTO_OK`); per `UNILAT_PV_BONARIA`/`UNILAT_PV_COORD` inviata per ogni progetto selezionato in `propagaVariazioniStandard`, per gli altri tipi in `confermaValutazioni`
- Email: `MailService.sendMailEmendamentoPositiva` (template `EME_ESITO_EMENDAMENTO_POS`), inviata **una sola volta al passaggio di stato in EMEND** (emendato), centralizzata in `ChkEmendamentoWorkflowService.cambioStato` / `emendatoDaUrbi` → `MailService.sendMailEsitoEmendamentoSeEmendato`. **Non viene mai inviata in DAFIRM** (es. UNILAT_PV_COORD prima della firma). Condizioni: stato corrente = `EMEND` **e** `tp_invio_tipo_mail = PEO` (da `ops_chk_mtd_tipo`) **e** `onboardingService.checkProgettoAttivo(projectCode)` è true

**Destinatari della mail esito (UNILAT_PV_BONARIA):** i progetti coinvolti (principale + propagati, da `ChkVariazioneModel.getProjectCodePropagabiliSaved()`) vengono raggruppati per **rappresentante legale** (`OrganisationIndividual` con `isLegalRepresentative = 'Y'` e `isDeleted = 0`, chiave = nome completo). Viene inviata **una mail per RL distinto**, con i destinatari (`getEmailsByVisibilitaProgetto`) dei progetti di sua competenza (deduplicati). Se tutti i progetti hanno lo stesso RL (o nessun RL), viene inviata una sola mail con i destinatari di tutti i progetti.

**Contenuto del template `EME_ESITO_EMENDAMENTO_POS`:**
- `{{legalName}}`: legal name organizzazione (`Organisation` via `ctx.orgOid`)
- `{{citta}}`: città organizzazione (`VwEuOrganisationProject`, ruolo `APP`)
- `{{pec}}`: PEC organizzazione (`EuAngExtOrganizzazione.mlPec`)
- `{{personeContatto}}`: persone di contatto dei progetti (`OrganisationIndividual.isPrimaryContactPerson = 'Y'`, `isDeleted = 0`), filtrate per la sola organizzazione **APP** di ogni projectCode (`VwEuOrganisationProject` con `roleCode = 'APP'` → `organisationId`); **per ogni projectCode viene selezionata solo la persona di contatto con `updatedOn` più recente** (`ORDER BY updatedOn DESC NULLS LAST`); una riga `P.C. NOME COGNOME` per persona, deduplicate per nome tra progetti
- `{{tipiVariazione}}`: tipi di variazione confermati (distinti, da `ChkVariazioneRow.getTipo()`); usato **anche nell'oggetto** (`qr_oggetto_query`), es. `Programma Erasmus+ {{tipiVariazione}}`
- `{{variazioniHtml}}`: dettaglio variazioni; `{{projectCodes}}`: elenco progetti (principale + propagati); `{{data_invio_richiesta}}`, `{{projectcode}}`, `{{rappresentanteLegale}}`, `{{tipoEmendamento}}`
- Frase progetti: "Le variazioni sopra elencate sono state accettate per i seguenti progetti:"

**Audit:** `mail_audit_log.projectCode` riporta il **progetto principale** (`nuovoEmendamento.getCdProjectCode()`), passato all'overload `sendMail(..., projectCode)`.

Questo vale per `UNILAT_PV_BONARIA` e `UNILAT_PV_COORD` (entrambi propagano con emendamento cumulativo unico; per COORD lo stato finale è DAFIRM e la mail parte solo quando transita a EMEND). Per `BILAT_FIRMA_DG` la propagazione avviene in fase di submit (`ChkVariazioniService.propagaVariazioniBilatFirmaDg`) e usa ancora la notifica di richiesta di variazione.

**Nota**: la mail di **richiesta di variazione** (`sendMailRichiestaVariazione`) viene invece inviata sempre all'invio/submit, senza controllo `checkProgettoAttivo`, perché la richiesta può essere presentata da un operatore AN senza onboarding.

## Gestione degli Errori

- Errori per singolo progetto target: catturati nel loop, il projectCode viene aggiunto a `progettiInErrore` e il primo messaggio in `messaggioErrore` del `PropagazioneResultDTO`; la propagazione continua con gli altri progetti.
- Errori non gestiti in `propagaVariazioni`: `confermaValutazioni` li converte in `BusinessException` con messaggio `"Errore durante la propagazione delle variazioni: <dettaglio>"`, visibile al client nel campo `error` della risposta (invece del generico "Errore inatteso").
- Controlli espliciti (BusinessException con messaggio chiaro) per: stato `BOZZA`/`INVIATA` non configurato in `ops_chk_mtd_stato`, emendamento non trovato per l'istanza.
- La tracciatura `OpsChkIstPropagazione` è eseguita solo se l'istanza propagata (`propagabile`) è stata creata correttamente (guard `propagabile != null`).
