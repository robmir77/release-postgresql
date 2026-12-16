# Emendamenti - Note Tecniche e Prestazioni

## Note Tecniche

### Gestione delle Transazioni

Tutti i servizi usano l'annotazione `@Transactional`:
- Garantisce la coerenza dei dati
- Rollback automatico in caso di eccezioni
- Injection di EntityManager per le operazioni database

### Lazy Loading

Le relazioni JPA usano il lazy loading:
- Attenzione ai problemi di query N+1
- Viste (`VwOpsChkValoriFull`) usate per query ottimizzate

### Gestione delle Eccezioni

Eccezioni personalizzate tramite `BusinessException`:
- `ExceptionType.RESOURCE_NOT_FOUND`
- `ExceptionType.MALFORMED_REQUEST`
- `ExceptionType.ILLEGAL_STATE`
- `ExceptionType.GENERIC_ERROR`

`ExceptionHandler` (ExceptionMapper globale) mappa `BusinessException`/`CustomBodyException` a risposte HTTP con messaggio leggibile; le eccezioni non gestite restituiscono `INTERNAL_SERVER_ERROR` con "Errore inatteso".

Nella conferma valutazioni (`ChkValutazioniService.confermaValutazioni`), gli errori durante la propagazione multi-progetto vengono convertiti in `BusinessException` con messaggio `"Errore durante la propagazione delle variazioni: <dettaglio>"`, così il client riceve la causa reale anziché il generico "Errore inatteso". Errori a livello di singolo progetto target restano nel `PropagazioneResultDTO` (`progettiInErrore`, `messaggioErrore`) senza far fallire l'intera operazione.

### Logging

Tutti i servizi usano `@CommonsLog` da Lombok:
- Livello Debug per flussi dettagliati
- Livello Info per eventi importanti
- Livello Warn per condizioni impreviste
- Livello Error per eccezioni

## Viste Database

### VwOpsChkValoriFull

Vista completa dei valori dei campi con metadati:
- Unisce valori con metadati di campo, sezione e gruppo
- Include risultati di valutazione
- Utilizzata per query ottimizzate

### VwOpsChkIstSezioniRichieste

Vista delle sezioni richieste da un emendamento:
- Collega le sezioni alle istanze emendamento
- Utilizzata per la generazione dinamica della checklist

### VwEuOrganisationProject

Vista delle relazioni organizzazione-progetto:
- Utilizzata per la logica di propagazione
- Fornisce dettagli organizzazione e progetto
- Utilizzata per filtrare rappresentante legale e persona di contatto solo per organizzazione applicant (roleCode='APP') in entrambi gli endpoint `/progetto/get/{projectCode}` e `/progetto/getAN/{idEmendamento}`

## Considerazioni sulle Prestazioni

### Ottimizzazione Query

- Uso di viste per evitare join complessi
- SQL nativo per query complesse (es. lista emendamenti AN)
- Operazioni batch per aggiornamenti massivi
- Indicizzazione su chiavi esterne e campi frequentemente interrogati

### Caching

- Metadati caricati una volta per richiesta
- Context service cache le informazioni progetto
- Opzioni select cache dove appropriato

### Paginazione

- Set di risultati grandi supportano la paginazione
- Parametri di filtro riducono la dimensione del dataset
- Query native con LIMIT/OFFSET

## Considerazioni di Sicurezza

### Validazione degli Input

- Tutti gli input validati prima del processing
- Prevenzione SQL injection tramite query parametrizzate
- Controllo del tipo su tutti i parametri

### Controllo degli Accessi

- Accesso basato sui ruoli applicato a livello di servizio
- Controlli visibilità progetto
- Autenticazione utente richiesta

### Audit Trail

- Timestamp di creazione e aggiornamento su tutte le entità
- Tracciamento utente (idUtenteCreazione, idUtenteAggiornamento)
- Tracciamento storia degli stati

## Conclusione

Il modulo Emendamenti è un sistema sofisticato e basato su metadati per la gestione delle variazioni di progetto nella piattaforma Erasmus+. I suoi punti di forza includono:

1. **Configurazione Flessibile**: L'architettura basata su metadati permette una facile adattazione a nuovi requisiti
2. **Supporto Multi-Progetto**: La logica di propagazione gestisce efficientemente le modifiche su progetti correlati
3. **Gestione Workflow**: Chiare transizioni di stato con validazione a ogni passo
4. **Integrazione**: Integrazione senza soluzione di continuità con sistemi esterni (URBI, SharePoint, PMM/BM)
5. **Processo di Valutazione**: Valutazione strutturata da parte degli ufficiali AN con supporto checklist
6. **Gestione Documenti**: Gestione completa dei documenti con supporto firme digitali

Il sistema è ben architettato con chiara separazione delle responsabilità, rendendolo manutenibile ed estensibile. L'uso di metadati per la configurazione riduce la necessità di modifiche al codice quando le regole business evolvono.
