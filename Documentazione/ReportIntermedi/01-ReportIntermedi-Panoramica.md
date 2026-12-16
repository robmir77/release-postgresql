# Report Intermedi (RIP) — Panoramica

## Riepilogo Esecutivo

Il modulo **Report Intermedi** gestisce i report intermedi (progress report, periodic report e accreditation progress report) dei progetti Erasmus+. I report vengono generati in PMM come task e, una volta disponibili, vengono importati in piattaforma come istanze di checklist (`OpsChkIst` con `tp_tipo = 'RIP'`) estese dalla tabella `ops_prg_rip_reports_intermedi`.

L'Agenzia Nazionale (AN) valuta il report compilando una checklist formale, esprimendo un esito (positivo/negativo) e, per i progress report KA220, un giudizio qualitativo. Al termine della valutazione il report può essere inserito in una **distinta** per il secondo prefinanziamento.

## Attori e Ruoli

- **Beneficiario / Organizzazione**: carica o acquisisce il file del report (da PMM o manualmente), visualizza lo stato e le richieste di integrazione.
- **Agenzia Nazionale (AN)**: valuta il report, compila la checklist, esprime esito/giudizio, chiude la valutazione, genera distinte.
- **Sistema PMM**: fornisce i task report (`PmmProjectTasks`) e gli allegati file.
- **SharePoint**: archiviazione dei file (report, checklist, distinte, comunicazioni esito).
- **Jasper**: generazione PDF (checklist, richiesta integrazione, comunicazione esito, distinta).

## Tipologie di Report

Le tipologie sono definite in `ops_chk_mtd_tipo` con `tp_tipo = 'RIP'` e `task_name` corrispondente al task PMM:

| `cd_tipo` | Task PMM | Descrizione |
|---|---|---|
| `PRO_RIP_PROGRESS_REPORT` | `PRO_CHECK_PROGRESS_REPORT` | Progress report |
| `PRO_RIP_PROGRESS_REPORT_ASSENTE` | `PRO_CHECK_PROGRESS_REPORT` | Progress report assente |
| `PRE_RIP_PERIODIC_REPORT` | `PRE_CHECK_PERIODIC_REPORT` | Periodic report |
| `PRE_RIP_PERIODIC_REPORT_ASSENTE` | `PRE_CHECK_PERIODIC_REPORT` | Periodic report assente |
| `PR_RIP_ACC_PROGRESS_REPORT` | `PR_CHECK_ACC_PROGRESS_REPORT` | Accreditation progress report |
| `PR_RIP_ACC_PROGRESS_REPORT_ASSENTE` | `PR_CHECK_ACC_PROGRESS_REPORT` | Accreditation progress report assente |

La configurazione `ops_prg_rip_cfg_reports_intermedi` associa a ogni combinazione **call (anno) + round + settore + KA + tipo report** un flag `fl_distinta` che indica se il report è eleggibile per la distinta.

## Architettura

```
┌─────────────┐     ┌──────────────────┐     ┌─────────────┐
│   Frontend  │────▶│  REST Resources  │────▶│  Services   │
└─────────────┘     └──────────────────┘     └──────┬──────┘
                                                   │
        ┌──────────────────────────────────────────┼──────────────────────────┐
        │                                          │                          │
        ▼                                          ▼                          ▼
┌───────────────┐  ┌────────────────────┐  ┌─────────────────┐  ┌──────────────────┐
│ PostgreSQL    │  │ Checklist Engine   │  │ PMM (REST)      │  │ SharePoint/Jasper│
│ (Panache)     │  │ (OpsChkIst*)       │  │ (task/allegati) │  │ (file/PDF)       │
└───────────────┘  └────────────────────┘  └─────────────────┘  └──────────────────┘
```

## Stack Tecnologico

- **Quarkus** (Java, CDI, JAX-RS)
- **Hibernate ORM Panache** per l'accesso ai dati
- **JasperReports** per la generazione PDF
- **SharePoint** per l'archiviazione file
- **PMM** (Project Management Module) per task e allegati report
- **PostgreSQL** come database

## Layer dei Servizi

| Servizio | Responsabilità |
|---|---|
| `ReportIntermediService` | Logica principale: elenco, valutazione, chiusura, upload/download file, checklist PDF, calcoli budget |
| `ReportIntermediCommonService` | Dati di configurazione per filtri (call, round, KA, settori, tipi report) |
| `ReportIntermediConferimentoService` | CRUD configurazione conferimento report |
| `ReportIntermediJasperService` | Generazione PDF checklist e richiesta integrazione |
| `ChkReportIntegrazioneService` | Richieste di integrazione per report |
| `RptIntPrgDistinteService` | Generazione distinte 2° prefinanziamento |
| `RptIntPrgDistintaExcelService` | Generazione Excel distinta |
| `ChkIstService` | Creazione/gestione istanze checklist (riusata per RIP) |
| `ChkVariazioniService` | Recupero variazioni checklist per report |

## Endpoint REST API

Base path: `/api/report-intermedi`

- **Common** (`ReportIntermediCommonResource`): filtri e configurazione
- **Report** (`ReportIntermediResource`): elenco, valutazione, allegati, richieste integrazione
- **Conferimento** (`ReportIntermediConferimentoResource`): CRUD configurazione
- **Distinte** (`RptIntPrgDistinteResource`): generazione/download distinte

Per l'elenco completo degli endpoint vedere **09-ReportIntermedi-API.md**.

## Differenze rispetto agli Emendamenti

- Gli emendamenti sono istanze di checklist con workflow di proposta/valutazione/propagazione.
- I report intermedi sono istanze di checklist con `tp_tipo='RIP'` che rappresentano un **report da valutare**, non una variazione.
- Lo stato del report è duplicato in `ops_prg_rip_reports_intermedi.cd_stato_report` e sincronizzato con `ops_chk_ist.stato_corrente`.
- Il file del report non è un allegato checklist qualsiasi: è un documento dedicato (`id_doc_report`) acquisito da PMM o caricato manualmente.
- La checklist di valutazione è generata in PDF e archiviata per la distinta.
