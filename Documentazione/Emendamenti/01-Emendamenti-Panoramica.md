# Emendamenti - Panoramica

## Riepilogo Esecutivo

Il modulo Emendamenti è un sistema completo per la gestione delle variazioni di progetto nella piattaforma Erasmus+. Permette alle organizzazioni di richiedere modifiche ai propri progetti, agli ufficiali dell'Agenzia Nazionale (AN) di valutare queste richieste, e supporta la propagazione multi-progetto delle modifiche. Il sistema si integra con sistemi esterni (URBI, SharePoint, PMM/BM) e fornisce un flusso di lavoro completo dalla creazione della bozza all'approvazione o rifiuto finale.

### Distinzione Funzionale: Variazione vs Emendamento

Il sistema gestisce un unico oggetto applicativo che assume ruoli diversi in base allo stato:

- **Richiesta di Variazione**: Fase di compilazione e invio da parte del Beneficiario (stati BOZZA, INVIATA)
- **Emendamento**: Fase istruttoria dell'Agenzia Nazionale (stati INCARIC, IN_INTEGRAZIONE, DAFIRM, EMEND, RIGETT)

Il passaggio da Variazione a Emendamento è determinato esclusivamente dal cambio di stato dell'oggetto e non comporta la creazione di una nuova entità né la duplicazione dei dati.

## Panoramica dell'Architettura

### Stack Tecnologico
- **Backend Framework**: Quarkus (Java)
- **ORM**: JPA/Hibernate con Panache
- **Database**: PostgreSQL
- **Integrazioni Esterne**: URBI (protocollo documenti), SharePoint (archiviazione documenti), PMM/BM (gestione progetti)
- **Elaborazione Documenti**: JasperReports (generazione PDF), P7M (gestione firme digitali)

### Struttura del Layer dei Servizi

Il modulo è organizzato in diversi servizi chiave:

| Servizio | Responsabilità |
|---------|---------------|
| `ChkEmendamentoQueryService` | Operazioni di query per emendamenti e progetti |
| `ChkEmendamentoWorkflowService` | Transizioni di stato e gestione del workflow |
| `ChkEmendamentoCreationService` | Creazione di nuove istanze di emendamento |
| `ChkEmendamentoDocumentService` | Upload/download documenti e integrazione URBI |
| `ChkEmendamentoIntegrazioneService` | Richieste di integrazione (richiesta, sollecito, ultimatum) |
| `ChkVariazioniService` | Gestione core delle variazioni e propagazione |
| `ChkVariazioniPropagationService` | Logica di propagazione multi-progetto |
| `ChkValutazioniService` | Valutazione da parte degli ufficiali AN |
| `ChkChecklistService` | Gestione checklist per la valutazione |
| `ChkVariazioniMappingService` | Mapping da metadati a DTO |
| `ChkIstService` | Gestione del ciclo di vita delle istanze |

### Endpoints REST API

L'API REST è esposta attraverso `ChkEmendamentiResource` a `/api/emendamenti`:

**Endpoint di Query:**
- `GET /getAllProjectCallYear` - Ottieni gli anni di call dei progetti
- `GET /getAllRounds` - Ottieni i round
- `GET /getAllKAs` - Ottieni le Key Actions
- `GET /getAllSettori` - Ottieni i settori
- `GET /getSettoriUtente` - Ottieni i settori dell'utente
- `GET /getAllDecretiCalls` - Ottieni i decreti delle call
- `GET /getAllDecretiRounds` - Ottieni i decreti dei round
- `GET /getAllNatureGiuridiche` - Ottieni i tipi di natura giuridica
- `GET /getAllUtentiAN` - Ottieni gli utenti AN
- `GET /getAllStatiProgetto` - Ottieni gli stati dei progetti
- `GET /getStatiEmendamenti` - Ottieni gli stati degli emendamenti
- `GET /getTipiEmendamenti` - Ottieni i tipi di emendamento
- `POST /progetti/find` - Trova lista progetti
- `POST /find` - Trova lista emendamenti
- `POST /findAn` - Trova emendamenti per AN
- `GET /progetto/getAN/{idEmendamento}` - Ottieni dettagli progetto per AN
- `GET /progetto/get/{projectCode}` - Ottieni dettagli progetto
- `GET /get/{idEmendamento}` - Ottieni dettagli emendamento

**Endpoint di Workflow:**
- `POST /take-in-charge/{idEmendamento}` - Prendi in carico l'emendamento
- `POST /stato/{idEmendamento}` - Cambia stato dell'emendamento
- `POST /accept/{idEmendamento}` - Accetta emendamento
- `POST /reject/{idEmendamento}` - Rifiuta emendamento

**Endpoint Documenti:**
- `POST /downloadAllegato` - Scarica allegato
- `POST /anteprimaAllegato` - Anteprima allegato
- `GET /downloadEmendamento/{idEmendamento}` - Scarica emendamento
- `GET /allegati/get/{idEmendamento}` - Ottieni lista allegati
- `GET /emendamentoFile/get/{idEmendamento}` - Ottieni file emendamento
- `GET /anteprimaPdf/{idEmendamento}` - Anteprima PDF

**Endpoint Richieste di Integrazione:**
- `GET /request-integration/type/{idEmendamento}` - Ottieni tipo richiesta di integrazione
- `POST /request-integration/{idEmendamento}` - Invia richiesta di integrazione
- `POST /request-integration/preview/{idEmendamento}` - Anteprima richiesta di integrazione
- `POST /richieste/{idEmendamento}` - Ottieni richieste di integrazione
