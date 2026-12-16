# Emendamenti - Import e Aggiornamento

## Import Emendamenti Pregressi

### Descrizione

L'import degli emendamenti pregressi permette di migrare nel sistema E+OPS gli emendamenti creati nel sistema precedente (PMM/BM). Questa funzionalità è essenziale per garantire la continuità operativa durante la transizione tra i sistemi.

### Flusso di Import

**Passo 1: Recupero Dati da PMM/BM**
- Query al sistema PMM/BM per recuperare gli emendamenti esistenti
- Filtraggio per stato (solo emendamenti non completati o in corso)
- Recupero di tutti i dati correlati (progetto, organizzazione, variazioni)

**Passo 2: Creazione Istanze in E+OPS**
- Creazione dell'entità `OpsPrgEmeEmendamento`
- Creazione dell'istanza `OpsChkIst` con tipo EMENDAMENTO
- Mapping dello stato dal sistema precedente al nuovo workflow

**Passo 3: Import Variazioni**
- Recupero delle variazioni dal sistema precedente
- Creazione dei record in `OpsChkIstValore` per ogni variazione
- Mapping dei codici variazione ai metadati EME_RV_*

**Passo 4: Import Documenti**
- Recupero dei documenti associati dall'archivio precedente
- Upload dei documenti su SharePoint
- Creazione dei record in `OpsChkIstAllegato`
- Collegamento all'emendamento importato

**Passo 5: Validazione e Riconciliazione**
- Validazione dei dati importati
- Riconciliazione con i dati progetto correnti
- Generazione report di import

### Mapping degli Stati

| Stato PMM/BM | Stato E+OPS | Note |
|--------------|-------------|------|
| BOZZA | BOZZA | Emendamento in compilazione |
| INVIATA | INVIATA | Emendamento inviato all'AN |
| ASSEGNATO | INCARIC | Assegnato a ufficiale AN |
| INTEGRAZIONE | IN_INTEGRAZIONE | In attesa di integrazione |
| APPROVATO | EMEND | Emendamento approvato |
| RIFIUTATO | RIGETT | Emendamento rifiutato |

### Considerazioni

- Gli ID originali vengono conservati in campi di riferimento
- Le date vengono mantenute secondo il formato originale
- I documenti protocollati vengono riconciliati con URBI
- Gli emendamenti completati vengono importati solo per consultazione

---

## Import Interim

### Descrizione

L'import dei report intermedi (Interim) permette di migrare nel sistema E+OPS i report periodici e progressivi creati nel sistema precedente. Questa funzionalità supporta sia i report periodici che i report progressivi per diverse Key Actions.

### Flusso di Import

**Passo 1: Identificazione Report**
- Recupero dei report intermedi da PMM/BM
- Identificazione del tipo (Periodic, Progress, Accreditation)
- Filtraggio per stato e anno di call

**Passo 2: Creazione Istanze**
- Creazione dell'istanza `OpsChkIst` con tipo RIP
- Impostazione del sottotipo appropriato (PER, PRO, ACC)
- Mapping dello stato del report

**Passo 3: Import Checklist**
- Recupero delle checklist di valutazione dal sistema precedente
- Creazione dei valori in `OpsChkIstValore`
- Mapping dei codici checklist ai metadati RIP_*

**Passo 4: Import Allegati**
- Recupero dei file allegati al report
- Upload su SharePoint
- Creazione dei record allegato
- Collegamento all'istanza report

**Passo 5: Riconciliazione Budget**
- Import dei dati budget dal sistema precedente
- Riconciliazione con i dati correnti
- Calcolo delle variazioni

### Tipi di Report

| Tipo Report | Codice Tipo | Descrizione |
|-------------|-------------|-------------|
| Periodic | RIP_PER | Report periodico |
| Progress | RIP_PRO | Report progressivo |
| Accreditation Progress | RIP_ACC_PRG | Report progressivo accreditamento |

### Key Actions Supportate

- KA120 - Accreditation
- KA171 - Higher Education
- KA210 - Schools
- KA220 - Higher Education

### Considerazioni

- I report completi vengono importati con stato finale
- I report in bozza vengono importati come modificabili
- Le valutazioni AN vengono preservate
- I documenti firmati vengono validati

---

## Aggiornamento da URBI

### Descrizione

L'aggiornamento da URBI permette di sincronizzare lo stato degli emendamenti con il sistema di protocollazione URBI. Questo è necessario quando i documenti vengono protocollati o quando lo stato viene modificato tramite URBI.

### Flusso di Aggiornamento

**Passo 1: Polling URBI**
- Query periodica a URBI per verificare aggiornamenti
- Filtraggio per tipo documento EMENDAMENTO
- Recupero dei documenti con stato aggiornato

**Passo 2: Identificazione Emendamenti**
- Matching tra protocollo URBI e emendamenti E+OPS
- Utilizzo del numero protocollo come chiave di ricerca
- Verifica della coerenza dei dati

**Passo 3: Aggiornamento Stato**
- Aggiornamento dello stato dell'emendamento in base a URBI
- Impostazione del numero protocollo
- Aggiornamento della data di protocollo

**Passo 4: Aggiornamento Documenti**
- Download del documento protocollato da URBI
- Upload su SharePoint
- Aggiornamento del flag `flDocDefinitivo`
- Impostazione del documento come definitivo

**Passo 5: Notifiche**
- Invio notifica all'utente dell'aggiornamento
- Aggiornamento della dashboard
- Tracciamento dell'operazione

### Stati URBI

| Stato URBI | Azione E+OPS | Descrizione |
|-------------|-------------|-------------|
| PROTOCOLLATO | Aggiorna a DAFIRM | Documento protocollato |
| FIRMATO | Aggiorna a EMEND | Documento firmato dal DG |
| RIFIUTATO | Aggiorna a RIGETT | Documento rifiutato |

### Integrazione Asincrona

- Utilizzo di code di messaggistica per gli aggiornamenti
- Retry automatico in caso di fallimento URBI
- Logging dettagliato di tutte le operazioni
- Monitoraggio dello stato di sincronizzazione

### Considerazioni

- Gli aggiornamenti sono idempotenti
- In caso di conflitto, prevale lo stato URBI
- I documenti protocollati non possono essere modificati
- La sincronizzazione è unidirezionale (URBI → E+OPS)

---

## Error Handling e Recovery

### Errori Comuni

- **Connessione PMM/BM fallita**: Retry con backoff esponenziale
- **Documento non trovato**: Log errore e continuo con prossimo
- **Mapping stato non valido**: Usa stato default BOZZA
- **Protocollo URBI duplicato**: Log warning e skip

### Recovery

- Log dettagliato di tutti gli errori
- Report di import con statistiche
- Possibilità di re-import selettivo
- Rollback parziale in caso di errore critico

### Monitoraggio

- Dashboard per monitorare stato import
- Alert per import falliti
- Metriche di performance
- Audit trail completo
