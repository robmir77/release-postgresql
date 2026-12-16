# Emendamenti - Configurazioni e Metadati

## Architettura Basata su Metadati

Il sistema è fortemente basato su metadati:

1. **Gruppi**: Categorie di primo livello
2. **Sezioni**: Sottocategorie all'interno dei gruppi
3. **Campi**: Singoli campi dati all'interno delle sezioni
4. **Regole**: Regole di validazione e calcolo
5. **Calcoli**: Calcoli automatici dei campi

## Script SQL

La configurazione è gestita attraverso script SQL:

**01_ddl**: Script Data Definition Language
- Creazione tabelle
- Creazione indici
- Definizione vincoli

**02_dml**: Script Data Manipulation Language
- Inserimento metadati
- Valori predefiniti
- Dati di configurazione

## Validità Temporale

I metadati supportano la validità temporale:
- `dtInizioValidita`: Data inizio
- `dtFineValidita`: Data fine (nullable)
- Le query filtrano per data corrente

## Flag di Attivazione

- `flAttiva`: Flag attivo per le sezioni
- `flObbligatorio`: Flag obbligatorio per i campi
- `flPropagabileMultiProgetto`: Flag propagazione per i gruppi

## Gerarchia delle Configurazioni

### Livello 1: Gruppi (ops_chk_mtd_gruppo)

I gruppi rappresentano le categorie principali di variazioni:
- **EME_CHK_***: Gruppi per checklist di valutazione
- **EME_RV_***: Gruppi per variazioni richieste
- **RIP_***: Gruppi per report intermedi

Esempi di gruppi:
- `EME_CHK_FORM`: Regolarità formale e procedurale
- `EME_CHK_ALLEGATI`: Verifica documentale e allegati
- `EME_CHK_FIN`: Aspetti finanziari e budget
- `EME_RV_CAMBIO_DATI_ORGANIZZAZIONE`: Cambio Dati Organizzazione
- `EME_RV_KA210_RIDISTRIBUZIONE_ATTIVITA`: KA210 – Ridistribuzione attività

### Livello 2: Sezioni (ops_chk_mtd_sezione)

Le sezioni raggruppano campi correlati all'interno dei gruppi:
- `EME_CHK_FORM_COMPLETEZZA`: Completezza formale richiesta
- `EME_CHK_FORM_FIRMA`: Verifica firma digitale
- `EME_RV_DATI_ORG_DENOMINAZIONE`: Dati Organizzazione - Denominazione

### Livello 3: Campi (ops_chk_mtd_campo)

I campi sono i singoli elementi dati:
- `EME_RV_CDO_NUOVA_DENOMINAZIONE`: Nuova denominazione
- `EME_RV_CDO_CO_ACCORPAMENTO_ENTI`: Accorpamento di 2 enti
- `EME_CHK_FORM_COMPLETEZZA_REQ`: Richiesta completa

## Esempi di Configurazione SQL

### Esempio 1: Inserimento Gruppo

```sql
INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES
(
    '33c46d56-011c-4c9b-8870-c5d8efa14e85'::uuid,  -- id: ID FISSO
    'EME_CHK_FORM',                            -- cd_gruppo
    'Regolarità formale e procedurale',        -- dl_gruppo
    '<p>Verifiche formali e procedurali sull''emendamento.</p>', -- nt_html_info
    'NO',                                      -- fl_propagabile_multi_progetto
    NULL,                                      -- yr_call (wildcard)
    NULL,                                      -- cd_round (wildcard)
    NULL,                                      -- cd_settore (wildcard)
    NULL,                                      -- cd_ka (wildcard)
    10,                                        -- nr_ordine
    'YES',                                     -- fl_attiva
    '2026-02-20 14:24:22.189',                -- dt_inizio_validita
    NULL                                       -- dt_fine_validita
)
ON CONFLICT (id) DO UPDATE SET
    cd_gruppo = EXCLUDED.cd_gruppo,
    dl_gruppo = EXCLUDED.dl_gruppo,
    fl_propagabile_multi_progetto = EXCLUDED.fl_propagabile_multi_progetto,
    nr_ordine = EXCLUDED.nr_ordine,
    fl_attiva = EXCLUDED.fl_attiva;
```

### Esempio 2: Inserimento Sezione

```sql
INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES
(
    '3bc091f8-7602-417d-9648-c7d1460b19e8'::uuid,
    '33c46d56-011c-4c9b-8870-c5d8efa14e85'::uuid,
    'EME_CHK_FORM_COMPLETEZZA',
    'Completezza formale richiesta',
    10,
    'YES',
    'NO',
    'NO',
    NULL,
    '2026-02-24 22:16:59.150',
    NULL,
    NULL,
    'NO',
    '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid,
    'NO'
)
ON CONFLICT (id) DO UPDATE SET
    cd_sezione = EXCLUDED.cd_sezione,
    dl_descrizione = EXCLUDED.dl_descrizione,
    nr_ordine = EXCLUDED.nr_ordine,
    fl_attiva = EXCLUDED.fl_attiva,
    fl_minor_change = EXCLUDED.fl_minor_change,
    fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
    fl_duplicabile = EXCLUDED.fl_duplicabile,
    id_tipo = EXCLUDED.id_tipo,
    fl_abilita_reject = EXCLUDED.fl_abilita_reject;
```

### Esempio 3: Inserimento Campo

```sql
INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES
(
    'a6637a82-d83a-4603-ab94-066eb14ae775'::uuid,
    'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid,
    'EME_RV_REF_POSIZIONE',
    'Posizione',
    NULL,
    'TEXT',
    'NO',
    90,
    NULL,
    'SELECT eoi.position FROM eplusop.eu_organisation_individual eoi WHERE eoi.project_code = ''{project_code}'' AND eoi.organisation_id = (SELECT veop.organisation_id FROM eplusop.vw_eu_organisation_project veop WHERE veop.oid = ''{oid}'' AND veop.project_code = ''{project_code}'' LIMIT 1) AND (eoi.is_primary_contact_person = ''Y'' OR eoi.erasmus_coordinator_code IS NOT NULL) AND (eoi.is_deleted IS NULL OR eoi.is_deleted = 0) LIMIT 1',
    NULL,
    NULL,
    NULL,
    'YES',
    '2026-02-18 10:47:31.708',
    NULL,
    'NO',
    NULL,
    'YES',
    'YES',
    'NO',
    NULL
)
ON CONFLICT (id) DO UPDATE SET
    dl_label = EXCLUDED.dl_label,
    fl_attivo = EXCLUDED.fl_attivo;
```

## Tipologie Emendamento (ops_chk_mtd_tipo)

Le tipologie di emendamento sono configurate in `ops_chk_mtd_tipo` con `tp_tipo = 'EMENDAMENTO'`:

| cd_tipo | dl_descrizione | fl_richiede_protocollo | fl_richiede_emendamento | tp_invio_tipo_mail | Note |
|---|---|---|---|---|---|
| `UNILAT_PV_BONARIA` | Presa visione bonaria | `NO` | `NO` | `PEO` | `fl_minor_change = YES`; nessuna protocollazione URBI, solo comunicazione + mail |
| `UNILAT_PV_COORD` | Firma Coordinatrice | `NO` | `YES` | `NESSUNA` | documento non protocollato, stato DAFIRM |
| `BILAT_FIRMA_DG` | Firma DG | `YES` | `YES` | `NESSUNA` | abilitata propagazione multi-progetto; protocollazione dopo firma |
| `IMPORTATO` | Importato da URBI | `NO` | `NO` | `NESSUNA` | emendamenti importati da sistemi pregressi |

Le rettifiche delle descrizioni sono applicate da `sql/91.1_Configurazioni.sql` (UPDATE su `dl_descrizione` per `cd_tipo`).

### Flag di comportamento (ops_chk_mtd_tipo)

Le seguenti colonne della tabella `ops_chk_mtd_tipo` governano il comportamento dell'emendamento e **non sono più hardcoded** nel codice:

- **`fl_richiede_protocollo`** (`YES`/`NO`): indica se il tipo richiede la protocollazione URBI del documento emendamento.
- **`fl_richiede_emendamento`** (`YES`/`NO`): indica se il tipo richiede un emendamento formale (firma). Se `NO`, la variazione è gestita con comunicazione bonaria.
- **`tp_invio_tipo_mail`** (`PEC`/`PEO`/`NESSUNA`): tipo di invio mail per l'esito emendamento. Viene copiato su `ops_prg_eme_emendamento.tp_invio_tipo_mail` alla creazione dell'istanza e propagato agli emendamenti collegati.

**Protocollazione automatica** (`ChkValutazioniService.salvaEmendamento`): il documento emendamento viene protocollato via URBI alla generazione **solo se** `fl_richiede_protocollo = YES` **e** `fl_richiede_emendamento = NO`. I tipi con emendamento formale (`fl_richiede_emendamento = YES`) vengono protocollati in una fase successiva (firma/URBI).

**Invio mail esito emendamento** (`sendMailEmendamentoPositiva`): inviata una sola volta **al passaggio di stato in EMEND** (emendato), centralizzata in `ChkEmendamentoWorkflowService.cambioStato` / `emendatoDaUrbi` → `MailService.sendMailEsitoEmendamentoSeEmendato`; mai in DAFIRM. Solo se `tp_invio_tipo_mail = PEO` (helper `isMailEmendamentoAbilitata`) **e** `onboardingService.checkProgettoAttivo(projectCode)` è true. Se `tp_invio_tipo_mail` è diverso da `PEO` (`PEC`/`NESSUNA`) la mail viene saltata con log informativo (la notifica PEC è demandata a URBI in fase di protocollazione). I progetti (principale + propagati) sono raggruppati per rappresentante legale (`OrganisationIndividual.isLegalRepresentative = 'Y'`): una mail per RL distinto con i destinatari (`getEmailsByVisibilitaProgetto`) dei propri progetti; se tutti i progetti hanno lo stesso RL viene inviata una sola mail. Il template `EME_ESITO_EMENDAMENTO_POS` supporta i placeholder `{{legalName}}`, `{{citta}}`, `{{pec}}`, `{{personeContatto}}` (per ogni projectCode solo la persona di contatto con `updatedOn` più recente, filtrata per l'organizzazione APP), `{{tipiVariazione}}` (usato anche nell'oggetto), `{{variazioniHtml}}`, `{{projectCodes}}`, `{{data_invio_richiesta}}`; `mail_audit_log.projectCode` riporta il progetto principale.

**Invio mail richiesta di variazione** (`sendMailRichiestaVariazione`): inviata **sempre** all'invio/submit della richiesta, senza controllo `checkProgettoAttivo`, perché la richiesta può essere presentata da un operatore AN senza onboarding.

## Configurazioni Complete

Per le configurazioni SQL complete di tutte le tabelle metadati (ops_chk_mtd_gruppo, ops_chk_mtd_sezione, ops_chk_mtd_campo) con gli ID fissi utilizzati nel sistema, fare riferimento al file originale **Emendamenti Analisi.md** che contiene:
- 37 INSERT statements per ops_chk_mtd_gruppo
- 107 INSERT statements per ops_chk_mtd_sezione
- 200+ INSERT statements per ops_chk_mtd_campo

## Funzionalità Speciali

### Emendamento Ucraina (EME_RV_EMENDAMENTO_UCRAINA)

Gestione speciale per emendamenti relativi all'Ucraina:
- Sezione `EME_RV_EMENDAMENTO_UCRAINA` con campo `EME_RV_EU_PROGETTI`
- Il primo elemento (indice 0) non è modificabile e ha come default il codice progetto corrente
- Elementi aggiuntivi permettono di selezionare altri progetti per la propagazione

### Modifiche Minori

Il sistema supporta modifiche minori:
- Flag `flMinorChange` sulle sezioni
- Le modifiche minori vengono impostate automaticamente a PRESA_VISIONE nella valutazione
- Non sono considerate variazioni significative

### Sezioni Duplicabili

Le sezioni possono essere duplicate:
- Flag `flDuplicabile` sulle sezioni
- `nrIndiceSezione` distingue i duplicati
- Utilizzato per liste multi-item (es. partner multipli)
