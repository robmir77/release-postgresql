# Documentazione Modulo Emendamenti

Questa documentazione è stata suddivisa in più file per migliorare la gestibilità e la navigazione.

## Indice dei File

### 1. [01-Emendamenti-Panoramica.md](./01-Emendamenti-Panoramica.md)
Riepilogo esecutivo, architettura del sistema, stack tecnologico e endpoint REST API.

**Contenuti:**
- Riepilogo Esecutivo
- Distinzione Funzionale: Variazione vs Emendamento
- Panoramica dell'Architettura
- Stack Tecnologico
- Struttura del Layer dei Servizi
- Endpoints REST API (Query, Workflow, Documenti, Richieste Integrazione)

---

### 2. [02-Emendamenti-ModelloDati.md](./02-Emendamenti-ModelloDati.md)
Modello dati, entità core e tabelle database del sistema.

**Contenuti:**
- Entità Core (OpsPrgEmeEmendamento, OpsChkIst, OpsChkIstChecklist, OpsChkIstValore, OpsChkIstPropagazione)
- Tabelle Metadati (OpsChkMtdGruppo, OpsChkMtdSezione, OpsChkMtdCampo, OpsChkMtdCampoRule, OpsChkMtdCampoCalcolo, OpsChkMtdStato)
- Architettura di Specializzazione Polimorfica

---

### 3. [03-Emendamenti-Workflow.md](./03-Emendamenti-Workflow.md)
Workflow, stati e flussi operativi del sistema.

**Contenuti:**
- Stati dell'Emendamento
- Logica delle Transizioni di Stato
- Stati della Checklist
- Flusso 1: Creazione e Invio Variazione (Organizzazione)
- Flusso 2: Valutazione Emendamento (Agenzia Nazionale)
- Flusso 3: Propagazione Multi-Progetto
- Protocollazione e Mail in base a ops_chk_mtd_tipo

---

### 4. [04-Emendamenti-Propagazione.md](./04-Emendamenti-Propagazione.md)
Logica di propagazione multi-progetto.

**Contenuti:**
- Criteri di Propagazione
- Stati PMM Esclusi
- Propagazione per Tipo di Emendamento
- Tracciamento della Propagazione
- Flusso di Propagazione Dettagliato

---

### 5. [05-Emendamenti-Integrazioni.md](./05-Emendamenti-Integrazioni.md)
Richieste di integrazione e punti di integrazione con sistemi esterni.

**Contenuti:**
- Tipi di Richiesta (RICHIESTA, SOLLECITO, ULTIMATUM)
- Logica delle Richieste
- Documenti Richiesti
- Integrazione PMM/BM
- Integrazione URBI
- Integrazione SharePoint
- Integrazione Email

---

### 6. [06-Emendamenti-Documenti.md](./06-Emendamenti-Documenti.md)
Gestione documenti e archiviazione.

**Contenuti:**
- Operazioni sui Documenti
- Flag Documenti
- Integrazione URBI
- Gestione P7M
- Tipi di Documenti
- Archiviazione (SharePoint, URBI)

---

### 7. [07-Emendamenti-Valutazione.md](./07-Emendamenti-Valutazione.md)
Processo di valutazione e checklist.

**Contenuti:**
- Processo di Valutazione
- Risultati della Valutazione (CONFERMATA, RIGETTATA, PRESA_VISIONE)
- Logica di Editabilità
- Checklist di Valutazione
- Workflow Checklist
- Struttura Checklist
- Tipi di Controlli Checklist
- Flag Speciali

---

### 8. [08-Emendamenti-Validazione.md](./08-Emendamenti-Validazione.md)
Validazione dei campi, regole e sicurezza.

**Contenuti:**
- Validazione dei Campi
- Tipi di Regola (VALIDAZIONE, ALERT, CALCOLO)
- Valutazione delle Regole
- Validazione Cross-Campo
- Campi Obbligatori Dinamici
- Campi Calcolati
- Controllo degli Accessi
- Visibilità dei Progetti
- Controlli di Editabilità
- Sicurezza (Validazione Input, Audit Trail)

---

### 9. [09-Emendamenti-Configurazioni.md](./09-Emendamenti-Configurazioni.md)
Pattern di configurazione basata su metadati e esempi SQL.

**Contenuti:**
- Architettura Basata su Metadati
- Script SQL (DDL, DML)
- Validità Temporale
- Flag di Attivazione
- Gerarchia delle Configurazioni (Gruppi, Sezioni, Campi)
- Esempi di Configurazione SQL
- Funzionalità Speciali (Emendamento Ucraina, Modifiche Minori, Sezioni Duplicabili)

**Nota:** Per le configurazioni SQL complete con tutti gli ID fissi, fare riferimento al file originale **Emendamenti Analisi.md**.

---

### 10. [10-Emendamenti-API.md](./10-Emendamenti-API.md)
Esempi completi di body API e endpoint REST.

**Contenuti:**
- Esempio 1: Creazione Variazione Cambio Denominazione
- Esempio 2: Submit Variazione con Propagazione
- Esempio 3: Valutazione Emendamento
- Esempio 4: Conferma Valutazioni con Propagazione
- Endpoint REST API (Query, Workflow, Documenti, Richieste Integrazione)

---

### 11. [11-Emendamenti-Tecnici.md](./11-Emendamenti-Tecnici.md)
Note tecniche, considerazioni sulle prestazioni e viste database.

**Contenuti:**
- Gestione delle Transazioni
- Lazy Loading
- Gestione delle Eccezioni
- Logging
- Viste Database (VwOpsChkValoriFull, VwOpsChkIstSezioniRichieste, VwEuOrganisationProject)
- Considerazioni sulle Prestazioni (Ottimizzazione Query, Caching, Paginazione)
- Considerazioni di Sicurezza
- Conclusione

---

### 12. [12-Emendamenti-Import.md](./12-Emendamenti-Import.md)
Import di emendamenti pregressi, import interim e aggiornamento da URBI.

**Contenuti:**
- Import Emendamenti Pregressi (flusso, mapping stati, considerazioni)
- Import Interim (tipi report, key actions, riconciliazione budget)
- Aggiornamento da URBI (polling, sincronizzazione stati, integrazione asincrona)
- Error Handling e Recovery
- Monitoraggio

---

## File Originale

Il file originale **Emendamenti Analisi.md** contiene:
- Tutta la documentazione completa in un unico file
- Le configurazioni SQL complete per ops_chk_mtd_gruppo, ops_chk_mtd_sezione, ops_chk_mtd_campo con ID fissi
- Descrizione dettagliata delle tabelle database

## Come Navigare

1. Per una panoramica generale del sistema, iniziare con **01-Emendamenti-Panoramica.md**
2. Per comprendere il modello dati, consultare **02-Emendamenti-ModelloDati.md**
3. Per seguire i processi operativi, consultare **03-Emendamenti-Workflow.md**
4. Per dettagli tecnici e prestazioni, consultare **11-Emendamenti-Tecnici.md**
5. Per esempi di utilizzo API, consultare **10-Emendamenti-API.md**
6. Per import di dati pregressi e sincronizzazione URBI, consultare **12-Emendamenti-Import.md**
7. Per configurazioni SQL complete, fare riferimento al file originale **Emendamenti Analisi.md**
