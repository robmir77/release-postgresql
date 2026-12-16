# Report Intermedi — Gestione File Report e Documenti

## Tipologie Documento

`TipoDocumentoType` per RIP:

| Enum | Uso |
|---|---|
| `RIP_FILE_REPORT` | File report acquisito da PMM o caricato manualmente |
| `RIP_CHKLIST_FILE` | PDF checklist di valutazione generato |
| `RIP_COM_ESITO` | PDF comunicazione esito (progress report KA220) |
| `RIP_DISTINTA` | ZIP distinta 2° prefinanziamento |
| `RIP_DISTZIP`, `RIP_DISTXLS` | Componenti distinta (zip/xls) |
| `RIP_FILE_DATA_SHEET` | Data sheet report |
| `RIP_DOC_ALTRO` | Allegato generico richiesta integrazione |
| `RIP_RET_PROG_RPT`, `RIP_RET_PER_RPT`, `RIP_RET_ACC_PROG_RPT` | Richieste integrazione rettifica |
| `RIP_SOLL_INV_RPT`, `RIP_ULTIM_INV_RPT` | Sollecito/ultimatum invio report |
| `RIP_SOLL_ULTIM`, `RIP_SOLL_RPT` | Altri solleciti |

## Acquisizione File da PMM

### `verificaEsistenzaReportInPMM(idPmmProjectTask)`

- Input: UUID task PMM.
- Output: `PMMFileAttachmentModel` con metadati allegato (se presente).

### `downloadFileReportDaPMM(PMMDownloadFileModel)`

- Input: `attachmentId`, `documentId`.
- Output: `FileModel` con file base64.

### `acquisciFileReportDaPMM(PMMAcquisisciFileModel)`

- Input: `attachmentId`, `documentId`, `idReport`.
- Flusso:
  1. `restClientService.getProjectFileDownloadAttachment` scarica da PMM.
  2. `uploadFileReportPMM` carica su SharePoint e registra documento.
  3. Aggiorna `OpsPrgRipReportsIntermedi.documentoReport`.
- Output: `EsitoUploadModel` con `idAllegato`, `idRegistroDocumenti`, `nomeFile`.

## Upload Manuale

### `uploadFileReportPMM(ReportUploadModel)`

- Input: `idReport`, `nomeFile`, `base64`, `tipoDocumento`, `addProjectCodeAsSubdir`, `sostituisciFileEsistente`.
- Validazioni:
  - File non archivio/eseguibile (`fileService.isArchiveOrExecutableByFileName/Base64`).
  - `idReport`, `tipoDocumento`, `nomeFile`, `base64` obbligatori.
  - Nome file ≤ 220 caratteri.
- Flusso:
  1. Recupera `OpsPrgRipReportsIntermedi` e `OpsChkIst`.
  2. Risolve `AplMtdDocTipodocPath` e `AplMtdDocPathSharepoint`.
  3. Genera nome file univoco (se non `sostituisciFileEsistente`).
  4. Crea cartella progetto su SharePoint se `addProjectCodeAsSubdir`.
  5. Upload file.
  6. `insertRegistroDocumenti` con `TipoEntita.REGISTRO_REPORT_INTERMEDI`.
  7. Crea/aggiorna `OpsChkIstAllegato` con `flPresente=YES`, `flValido=YES`.
  8. `insertDocumentiProgetto` con `MacroAreaCodeType.MA_RPT_INTERMEDI`.
  9. Aggiorna `OpsPrgRipReportsIntermedi.documentoReport`.
- Output: `EsitoUploadModel`.

## Download File Report

### `downloadFileReport(idDocumento)`

- Input: UUID `OpsIstDocRegistroDocumenti`.
- Output: `FileModel` con file base64 dal path SharePoint.

## Eliminazione File Report

### `eliminaFileReport(idRegistroDocumenti)`

- Blocca se documento protocollato o `flDocDefinitivo=YES`.
- Elimina file SharePoint.
- Se `OpsChkIstAllegato` associato: se più allegati stesso tipo → rimuove riga; altrimenti svuota (`registroDocumenti=null`, `flPresente=NO`, `flValido=YES`).
- Se `OpsPrgRipReportsIntermedi.documentoReport` corrisponde → azzera.
- Rimuove `OpsIstDocRegistroDocumenti`.

## Checklist PDF

### `generateAndUploadRIPCheckListFile(idReport)`

- Genera PDF checklist via `reportIntermediJasperService.downloadChecklist`.
- Upload come `RIP_CHKLIST_FILE` con `sostituisciFileEsistente` implicito.
- Aggiorna `OpsPrgRipReportsIntermedi.idDocChecklist`.

### `regenerateAndReplaceRIPCheckListFile(idChkIst)`

- Se `idDocChecklist` presente, tenta `deleteRIPCheckListFile` (warning se fallisce).
- Genera e carica nuovo PDF, aggiorna `idDocChecklist`.

### `deleteRIPCheckListFile(report)`

- Elimina file SharePoint, allegato checklist, azzera `idDocChecklist`, rimuove registro documenti.
- Blocca se protocollato o definitivo.

## Comunicazione Esito (Progress Report KA220)

### `generaECaricaPdfComunicazioneEsito(...)`

- Genera PDF via `jasperService.createPDFRipComunicazioneEsito`.
- Upload come `RIP_COM_ESITO` in SharePoint.
- Registra documento con `TipoEntita.REGISTRO_REPORT_INTERMEDI`.
- Inserisce in `ops_prg_documenti_progetto` con `MacroAreaCodeType.MA_RPT_INTERMEDI`.
- Chiamato solo per esito positivo (o negativo in `chiudiValutazioneReportIntermedio` per KA220).

## Distinta

### `RptIntPrgDistinteService`

- Genera ZIP con Excel + checklist PDF/A + periodic PDF.
- Upload ZIP come `RIP_DISTINTA` in SharePoint.
- `downloadDistinta(idDistinta)` restituisce `FileModel`.

## Archiviazione SharePoint

- Path base da `AplMtdDocPathSharepoint` per tipo documento.
- Sottocartella progetto se `addProjectCodeAsSubdir=true`.
- Nome file univoco con suffisso timestamp se non sostituzione.
- Macro area `MA_RPT_INTERMEDI` per dossier progetti.
