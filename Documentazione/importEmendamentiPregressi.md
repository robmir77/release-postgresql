# Import Emendamenti Pregressi

Questo documento descrive la logica dell'import degli emendamenti pregressi dal sistema URBI.

## Panoramica

Il job **IMPORT_EMENDAMENTI_PREGRESSI** permette di importare emendamenti pregressi (già formalizzati e protocollati su URBI) nel sistema myErasmus. Gli emendamenti vengono importati direttamente in stato **EMEND** (emesso), bypassando il workflow standard di compilazione e istruttoria.

## Endpoint REST

### Avvio Import

**POST** `/api/emendamenti/import/emendamentiPregressi`

**Request Body**:
```json
{
  "anno": 2024,
  "cdKa": "121",
  "cdSettore": "EDU"
}
```

**Parametri**:
- `anno`: Anno di riferimento degli emendamenti (es. 2024)
- `cdKa`: Codice azione chiave (es. "121")
- `cdSettore`: Settore (opzionale)

**Response**: `202 Accepted` se il lock è acquisito, `409 Conflict` se il job è già in esecuzione.

### Polling Stato

**GET** `/api/emendamenti/import/emendamentiPregressi/status`

Restituisce lo stato corrente del job (in esecuzione, completato, errore).

## Logica del Job

### 1. Recupero Protocolli da URBI

Il job interroga URBI per recuperare tutti i protocolli di tipo **EMENDAMENTO** di sezione **PARTENZA** che soddisfano i criteri di ricerca.

**Filtro URBI**:
- `idAOO`: "1"
- `sezione`: PARTENZA
- `anno`: dall'anno specificato fino all'anno corrente (ciclo per ogni anno)
- `tipoDoc`: EMENDAMENTO
- `oggetto`: "KA{cdKa}" o "KA{cdKa}-{cdSettore}" (se settore specificato)

**Paginazione**:
- PAGE_SIZE: 50
- Il job itera su tutte le pagine finché non recupera tutti i protocolli

### 2. Processamento Singolo Protocollo

Per ogni protocollo trovato, il job esegue i seguenti passi in una transazione indipendente (`REQUIRES_NEW`):

#### 2.1 Estrazione Project Code e Numero Emendamento

Dall'oggetto del protocollo viene estratto il project code e il numero di emendamento usando il pattern:
```
EMENDAMENTO N R. {numero} {projectCode}
```

Se il project code non è presente o non parsabile, il protocollo viene saltato.

#### 2.2 Parsing Project Code

Il project code viene parsato usando `ProjectCodeInfo.from()` per estrarre:
- Anno di call
- Codice KA
- Settore

#### 2.3 Filtri

Il protocollo viene accettato solo se:
- L'anno di call coincide con `req.getAnno()`
- Il codice KA coincide con `req.getCdKa()` (se specificato)
- Il settore coincide con `req.getCdSettore()` (se specificato)

#### 2.4 Download File da URBI

Il file viene scaricato da URBI tramite `downloadFileFromUrbi(protocollo)`.

Se il download fallisce o il file è vuoto, il protocollo viene saltato.

#### 2.5 Controllo File già Presente (Filtro myErasmus)

Viene verificato se il nome del file è già presente nella tabella `ops_ist_doc_registro_documenti`:
- Se il file su URBI ha estensione `.p7m`, viene verificato anche il nome senza estensione `.p7m`
- Questo perché myErasmus ha un processo di import separato (in `ChkEmendamentoDocumentService`) che estrae il contenuto firmato dai file P7M quando gli emendamenti vengono protocollati tramite myErasmus
- Tale processo salva solo il PDF estratto, quindi il nome file nel registro documenti potrebbe essere senza estensione `.p7m`
- Se esiste un record con lo stesso `nfNomefile` (con o senza .p7m), il protocollo viene scartato
- Questo evita di importare duplicati di emendamenti già creati su myErasmus che sono stati protocollati

#### 2.6 Controllo Idempotenza

Viene verificato se esiste già un protocollo documento con lo stesso `idProto`:
- Se esiste → il protocollo viene saltato (già importato)

#### 2.7 Estrazione P7M

Se il file è firmato digitalmente (P7M):
- Viene estratto il contenuto firmato
- Se è una copia, viene rimosso l'estensione .p7m dal nome file

#### 2.8 Creazione Istanza Emendamento

Viene creata una nuova istanza di emendamento tramite `chkIstService.createImportedInstance()`:
- Project code estratto dal protocollo
- Valori vuoti (nessuna variazione compilata)
- Contesto costruito tramite `buildContextProjectImport()`

#### 2.9 Upload su SharePoint

Il file viene caricato su SharePoint nel path:
```
{basePath}/{projectCode}/{idProto}/{nomeFile}
```

Viene creata la struttura di cartelle se non esiste.

#### 2.10 Registrazione Protocollo Documento

Viene creato/aggiornato il record `OpsIstDocProtocolloDocumento` con i dati del protocollo URBI.

#### 2.11 Inserimento Registro Documenti

Viene inserito un record nel registro documenti:
- Tipo documento: `EME_IMPORTATO`
- Operazione: `PROTOCOLLO`
- Entità: `REGISTRO_EMENDAMENTI`
- Path SharePoint

#### 2.12 Collegamento Documento al Progetto

Viene creato un record in `OpsPrgDocumentiProgetto` per collegare il documento al progetto:
- Recupera il progetto EU tramite `Project.find("projectCode = ?1", projectCode)`
- Chiama `documentService.insertDocumentiProgetto(projectUuid, registroDocId, "MA_EMENDAMENTI")`
- Questo passaggio è necessario per rendere il documento visibile nel dossier progetti

Se il progetto non viene trovato, viene loggato un warning ma il processo continua.

#### 2.13 Aggiornamento Dati Emendamento

L'entità `OpsPrgEmeEmendamento` viene aggiornata con:
- `idRecord`: ID del documento nel registro
- `yrAnnoEmendamento`: Anno del protocollo (se parsabile)
- `pgProgressivoAnnoEmendamento`: Numero emendamento estratto dall'oggetto (se parsabile)

#### 2.14 Cambio Stato

L'emendamento viene portato in stato **EMEND** tramite `emendamentoWorkflowService.emendatoDaUrbi()`.

## Gestione Errori

### Resilienza

- Ogni protocollo viene processato in una transazione indipendente
- Un errore su un protocollo non blocca il processamento degli altri
- I protocolli con errori vengono contati come "saltati" e loggati

### Log

Il job logga:
- Protocolli recuperati per ogni anno
- Protocolli importati con successo
- Protocolli saltati (con motivo)
- Errori di parsing, download, o URBI

### Progress Tracking

Il job aggiorna il progresso tramite `jobLockService.aggiornaProgress()`:
- Percentuale di completamento
- Numero di protocolli processati
- Messaggio di stato

## Stati Finali

Al termine del job:
- **Importati**: Numero di emendamenti importati con successo
- **Saltati**: Numero di protocolli saltati (già importati, errori, filtri non soddisfatti)

## Note Importanti

1. **Idempotenza**: Se un protocollo è già stato importato (esiste `OpsIstDocProtocolloDocumento` con lo stesso `idProto`), viene saltato senza duplicare i dati.

2. **Stato EMEND**: Gli emendamenti importati vengono direttamente in stato EMEND, bypassando BOZZA, INVIATA, INCARIC, DAFIRM.

3. **Nessuna Variazione Compilata**: Gli emendamenti importati non hanno variazioni compilate (valori vuoti), sono solo documenti protocollati.

4. **Anno di Ricerca**: La ricerca URBI parte dall'anno specificato e arriva fino all'anno corrente, per coprire tutti gli emendamenti pregressi possibili.

5. **Tipo Documento**: Gli emendamenti importati usano il tipo documento `EME_IMPORTATO`, distinto dagli emendamenti creati normalmente.

## Servizi Coinvolti

- `EmendamentiJobService`: Logica principale del job
- `UrbiService`: Interrogazione e download da URBI
- `ChkIstService`: Creazione istanza emendamento
- `DocumentService`: Gestione documenti e protocollo
- `SharepointService`: Upload file su SharePoint
- `SignatureService`: Estrazione contenuto P7M
- `ChkEmendamentoWorkflowService`: Gestione stato emendamento
- `JobLockService`: Gestione lock e progresso job
- `LockedAsyncJobExecutor`: Esecuzione asincrona con lock
