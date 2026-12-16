# Report Intermedi — Workflow e Stati

## Stati del Report

Definiti in `RipStatoReportIntermedioType` e `ops_chk_mtd_stato` con `tp_tipo='RIP'`:

| Codice | Descrizione | Significato |
|---|---|---|
| `NF` | Report assente | Task PMM non presente o report non caricato |
| `DV` | Da valutare | Report presente, in attesa di valutazione AN |
| `VAL` | Valutazione positiva | Report approvato |
| `RIF` | Respinto | Report rifiutato |

## Esito Valutazione

Definito in `RipEsitoValutazioneReportType`:

| Codice | Descrizione |
|---|---|
| `DV` | Da valutare |
| `POS` | Valutazione positiva |
| `NEG` | Valutazione negativa |

## Stati PMM (Task Outcome)

`RipTaskOutcomeStatoType` mappa l'outcome PMM:

| PMM outcome | Stato report | Descrizione |
|---|---|---|
| `null` | `DV` | Da valutare |
| `accept` | `VAL` | Approvato |
| `request-update` | `RIF` | Rifiutato |
| `NF` | `NF` | Assente |

## Stati Work Package

`RipStatoWpType` / `ops_prg_rip_stati_wp`:

| Codice | Descrizione |
|---|---|
| `DA_AVVIARE` | Da avviare |
| `IN_CORSO` | In corso |
| `COMPLETATO` | Completato |
| `SOSPESO` | Sospeso |
| `ANNULLATO` | Annullato |

## Flusso 1: Creazione Report (da PMM o manuale)

1. `findElencoReport` cerca progetti con task PMM corrispondenti ai tipi report configurati.
2. Per ogni progetto/task, `reportIntermedioGetOrCreateNew`:
   - Se esiste `OpsChkIst` con `tipo.id`, `cdProjectCode`, `idEntita=task.uuid` → riusa.
   - Altrimenti crea `OpsChkIst` via `chkIstService.createIstanza` e `OpsPrgRipReportsIntermedi` via `createIstanzaReportIntermedio`.
   - Stato iniziale: `DV`, esito `DV`, `dataLavorazione=now`.
   - Se task PMM presente, scarica WP da PMM (`getWPByProjectId`) e li persiste.
3. Il file report viene acquisito da PMM (`acquisciFileReportDaPMM`) o caricato manualmente (`uploadFileReportPMM`).

## Flusso 2: Valutazione AN

1. `getDettaglioValutazione` recupera checklist, WP, dati progetto, documento report.
2. `saveValutazioneFormale` salva i valori checklist (`chkIstService.save`) e aggiorna `OpsPrgRipReportsIntermedi` (esito, budget, WP).
3. `evaluateReportGiudizio` e `evaluateReportBudget` calcolano campi derivati (giudizio dettaglio, secondo prefinanziamento).
4. Se `chiudiValutazione=true`, `chiudiValutazioneReportIntermedio`:
   - Verifica stato `DV` o `NF`, `dataLavorazione`, esito, giudizio, richieste pendenti, file report (se periodic).
   - Imposta `statoReport` = `VAL` (esito POS) o `RIF` (esito NEG).
   - Aggiorna `chkIst.statoCorrente` e `tsChiusura`.
   - Genera e carica PDF checklist (`generateAndUploadRIPCheckListFile`).
   - Per progress report KA220 (settori SCH/ADU/HED): genera PDF comunicazione esito e invia mail.

## Flusso 3: Chiusura Esito Massiva

`chiusuraEsitoMassiva` elabora una lista di report:
- Istanze report mancanti (`idReport=null`, `pmmTaskId` presente).
- Valida: report esistente, tipo `PRO_CHECK_PROGRESS_REPORT`, stato `DV`, nessuna richiesta pendente, giudizio assegnato.
- Imposta esito `POS`, stato `VAL`, genera checklist PDF, comunicazione esito e mail per KA220.

## Flusso 4: Reimpostazione a "Da valutare"

`impostaStatoReportDaValutare`:
- Blocca se PMM outcome è `accept` o `request-update`.
- Blocca se già `DV` o se report in distinta.
- Reimposta `statoReport=DV`, `esito=null`, `dataChiusura=null`, `dataLavorazione=now`.
- Aggiorna `chkIst.statoCorrente` e campo esito checklist.
- Elimina file checklist (`deleteRIPCheckListFile`).

## Flusso 5: Distinta 2° Prefinanziamento

`RptIntPrgDistinteService.generaDistinta2Prefinanziamento`:
- Valida KA/settore (KA171→HED, KA220→SCH/ADU/HED).
- Precheck progetti (report VAL, checklist PDF/A, periodic PDF, dati bancari).
- Crea `OpsPrgRipDistinte`, collega progetti, genera Excel, ZIP (Excel + checklist PDF/A + periodic PDF), upload SharePoint, email notifica.
- `rimuoviProgettoDaDistinta` scollega un progetto.
- `downloadDistinta` scarica lo ZIP.

## Protocollazione e Mail

- La protocollazione non è gestita direttamente dal modulo RIP; i documenti generati (checklist, comunicazione esito, distinta) sono registrati in `ops_ist_doc_registro_documenti` e `ops_prg_documenti_progetto`.
- Mail inviate:
  - `sendMailComunicazioneEsitoProgressReport` per progress report KA220.
  - `sendMailRichiestaIntegrazioneReportIntermedi` per richieste integrazione.
  - Notifica distinta (`inviaEmailNotificaDistinta`).

## Integrazione PMM

- `PmmProjectTasks` fornisce `uuid`, `taskName`, `projectCode`, `projectId`, `outcome`, `createdOn`.
- `getWPByProjectId` chiama `restClientService.getBudgetDetails` per WP.
- `verificaEsistenzaReportInPMM`, `downloadFileReportDaPMM`, `acquisciFileReportDaPMM` gestiscono allegati PMM.
