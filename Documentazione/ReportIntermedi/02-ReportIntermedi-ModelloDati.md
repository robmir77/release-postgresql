# Report Intermedi — Modello Dati

## Entità Core

### `OpsPrgRipReportsIntermedi` (`ops_prg_rip_reports_intermedi`)

Estende `OpsChkIst` (checklist instance) con i dati specifici del report. La PK è `id_chk_ist` (FK a `ops_chk_ist.id`).

| Campo | Tipo | Descrizione |
|---|---|---|
| `id_chk_ist` | UUID | PK e FK a `ops_chk_ist.id` |
| `cd_project_code` | varchar(50) | Codice progetto |
| `cd_stato_report` | varchar(3) | Stato report: `NF`, `DV`, `VAL`, `RIF` |
| `cd_esito` | varchar(3) | Esito valutazione: `DV`, `POS`, `NEG` |
| `ts_data_chiusura` | timestamp | Data chiusura valutazione |
| `data_lavorazione` | timestamp | Data lavorazione indicata dall'operatore |
| `im_primo_finanziamento_speso_importo` | numeric(18,2) | Importo speso primo prefinanziamento |
| `im_primo_finanziamento_speso_percentuale` | numeric(18,2) | Percentuale spesa primo prefinanziamento |
| `im_secondo_finanziamento_richiesto_importo` | numeric(18,2) | Secondo prefinanziamento richiesto |
| `fl_richiesto_finanziamento_ulteriore` | varchar(3) | Flag richiesta finanziamento ulteriore |
| `fl_dismissione_accordo` | varchar(3) | Flag dismissione accordo (KA120) |
| `id_distinta` | UUID | FK a `ops_prg_rip_distinte.id` |
| `id_doc_report` | UUID | FK a `ops_ist_doc_registro_documenti.id` (file report) |
| `id_doc_checklist` | UUID | UUID del documento checklist PDF |

Metodi helper: `getTipoReport()` (da `chkIst.tipo`), `getIdProjectTask()` (da `chkIst.idEntita` = PMM task id), `isPeriodicReport()`.

### `OpsChkIst` (`ops_chk_ist`)

Istanza checklist condivisa. Per RIP:
- `tp_tipo = 'RIP'` (via `ops_chk_mtd_tipo.tp_tipo`)
- `id_entita` = UUID del `PmmProjectTasks` (task PMM)
- `cd_project_code`, `cd_ka`, `yr_call`, `cd_round`, `cd_settore` denormalizzati dal progetto
- `stato_corrente` → `ops_chk_mtd_stato` con `tp_tipo='RIP'`

### `OpsChkIstValore` (`ops_chk_ist_valore`)

Valori dei campi checklist. Usati per esito (`RIP_*_ESITO_VALORE`), giudizio (`RIP_*_GIUDIZIO_VALORE`), budget (`RIP_*_BUDGET_*`).

### `OpsChkIstStato` (`ops_chk_ist_stato`)

Storico transizioni stato checklist.

### `OpsChkIstAllegato` (`ops_chk_ist_allegato`)

Allegati checklist. Per RIP usato per documenti uploadati (es. `RIP_CHKLIST_FILE`, `RIP_FILE_REPORT`).

## Tabelle di Configurazione RIP

### `OpsPrgRipCfgReportsIntermedi` (`ops_prg_rip_cfg_reports_intermedi`)

Configurazione dei report attesi per call/round/settore/KA/tipo.

| Campo | Tipo | Descrizione |
|---|---|---|
| `id` | UUID | PK |
| `yr_call` | int | Anno call |
| `in_round` | int | Round call |
| `fl_distinta` | varchar(3) | `YES` se eleggibile per distinta |
| `id_settore` | UUID | FK `rol_mtd_settori` |
| `id_ka` | UUID | FK `ops_prg_mtd_ka` |
| `id_tipo_report` | UUID | FK `ops_chk_mtd_tipo` |
| `ts_creazione`, `id_utente_creazione`, `ts_ultimo_aggiornamento`, `id_utente_ultimo_aggiornamento` | audit | Audit |

Vincolo di unicità logica: `(yr_call, in_round, id_settore, id_ka, id_tipo_report)`.

### `OpsPrgRipTipoReport` (`ops_prg_rip_tipo_report`)

Tipologie report con `codice`, `descrizione`, `task_name` (task PMM).

### `OpsPrgRipStatiWp` (`ops_prg_rip_stati_wp`)

Stati work package: `cd_stato`, `db_descrizione`, `ordinamento`. Codici: `DA_AVVIARE`, `IN_CORSO`, `COMPLETATO`, `SOSPESO`, `ANNULLATO`.

### `OpsPrgRipGiudizio` (`ops_prg_rip_giudizio`)

Giudizi qualitativi per progress report KA220: `cd_giudizio` (es. `BU`, `OT`, `MB`, `SU`, `DE`, `SC`), `db_label`, `db_descrizione`, `db_ordinamento`.

### `OpsPrgRipWorkPackages` (`ops_prg_rip_work_packages`)

Work package del report: `nr_numero_wp`, `id_report_intermedio` (FK logica a `ops_prg_rip_reports_intermedi.id_chk_ist`), `titolo`, `id_stato_wp`.

## Tabelle Dati

### `OpsPrgRipDistinte` (`ops_prg_rip_distinte`)

Distinta 2° prefinanziamento.

| Campo | Tipo | Descrizione |
|---|---|---|
| `id` | UUID | PK |
| `yr_call`, `in_round`, `in_progressivo` | int | Chiave distinta |
| `ts_data_creazione`, `ts_data_modifica` | timestamp | Audit |
| `id_settore`, `id_ka`, `id_tipo_report` | UUID | FK configurazione |
| `id_utente_creazione`, `id_utente_modifica` | UUID | FK utenti |
| `id_doc_distinta` | UUID | FK documento ZIP distinta |

### `OpsPrgRipDatiReportPregressi` (`ops_prg_rip_dati_report_pregressi`)

Dati report pregressi (importati): `cd_codice_soggetto_urbi`, `dl_legal_name`, `project_code`, `cd_cup`, `cd_cf_piva`, `id_natura_giuridica`, `imp_total_budget_approved`, `imp_secondo_prefinanziamento`, `imp_primo_prefinanziamento`, `dl_banca`, `id_tipologia_pagamento`, `cd_iban`, `cd_cf_piva_quietanzante`, `dl_denominazione_quietanzante`, `cd_codice_soggetto_urbi_quietanzante`, `dt_data_caricamento`, `id_distinta`.

## Tabelle Condivise

- `ops_ist_doc_registro_documenti`: registro documenti (file report, checklist, distinta, comunicazione esito)
- `ops_prg_documenti_progetto`: collegamento documento-progetto
- `pmm_project_tasks`: task PMM (report)
- `ops_pic_registro_richieste`: richieste di integrazione
- `ops_pic_registro_richieste_allegati_destinatario`: allegati richieste
- `apl_mtd_doc_tipi_documento`, `apl_mtd_doc_tipodoc_path`, `apl_mtd_doc_path_sharepoint`: configurazione documenti
- `ops_chk_mtd_tipo`, `ops_chk_mtd_stato`, `ops_chk_mtd_gruppo`, `ops_chk_mtd_sezione`, `ops_chk_mtd_campo`, `ops_chk_mtd_campo_rule`, `ops_chk_mtd_campo_calcolo`: metadati checklist
- `ops_chk_mtd_sezione_allegato`: configurazione allegati checklist

## Relazioni Chiave

```
ops_prg_rip_cfg_reports_intermedi ──┐
   (yr_call, in_round, settore, ka, tipo_report)
                                    │
                                    ▼
ops_chk_mtd_tipo (tp_tipo='RIP', task_name) ──▶ pmm_project_tasks.task_name
                                    │
                                    ▼
ops_chk_ist (id_entita = pmm_task.uuid)
   │
   ├──▶ ops_prg_rip_reports_intermedi (id_chk_ist)
   │        ├──▶ ops_prg_rip_distinte (id_distinta)
   │        ├──▶ ops_ist_doc_registro_documenti (id_doc_report, id_doc_checklist)
   │        └──▶ ops_prg_rip_work_packages (id_report_intermedio)
   │
   ├──▶ ops_chk_ist_valore (campi checklist)
   ├──▶ ops_chk_ist_stato (storico)
   └──▶ ops_chk_ist_allegato (allegati)
```
