# Pacchetto di rilascio EPLUSOP

Target di compatibilità: PostgreSQL 12.4.

## Stato del pacchetto

È stata preparata una prima release candidate modulare, da eseguire e correggere sulla replica Docker prima di qualsiasi rilascio in produzione.

Entry point disponibili:
- `00_master_release.sql`: master per `psql`, con inclusioni `\\ir`.
- `00_release_dbeaver.sql`: script SQL unico consolidato per DBeaver.

## Moduli inclusi

- `01_ddl/`: DDL Emendamenti e Report, con `CREATE TABLE IF NOT EXISTS`, indici ripetibili e aggiunta condizionale dei vincoli.
- `02_configurazioni_condivise/`: configurazioni checklist Report, ambiti/macroambiti/testi e registro richieste.
- `03_emendamenti/`: rotta backend richiesta e INSERT di configurazione estratti dagli script REL10 102/103.
- `04_report/`: configurazioni Report, campi, regole, stati, configurazioni intermedie, giudizi e PMM.
- `05_documenti_template/`: tipi documento e percorsi SharePoint Report; template Report/email.
- `06_sicurezza_navigazione/`: funzioni, ruoli, menu e rotte Emendamenti/Report.
- `07_viste_funzioni/`: viste Emendamenti selezionate dalle definizioni più recenti disponibili.
- `99_verifiche/`: pre-flight e post-flight.

## Esclusioni intenzionali / attività da chiudere

1. Gli UPDATE e DELETE storici dei file REL10 102/103 e degli altri script non sono stati trasferiti automaticamente. Vanno classificati uno per uno, in particolare le cancellazioni da `ops_chk_ist_valore`.
2. I template Report REL11 sono inclusi con `ON CONFLICT DO NOTHING`. I template Emendamenti sono esclusi dal master finché non viene completato il confronto tra insert/update storici e MD5 della baseline Docker.
3. Alcune modifiche storiche a constraint condivisi nel DDL Report prevedevano DROP + ricreazione. Nel DDL conservativo il DROP è stato rimosso; occorre verificare sulla baseline Docker se le definizioni già presenti siano aggiornate e, se necessario, introdurre migrazioni esplicite.
4. Le migrazioni di dati pregressi non sono incluse nel master automatico.
5. Le verifiche post-flight sono diagnostiche: il confronto puntuale con la baseline Docker e il test di riesecuzione restano da eseguire.

### Regola vincolante sugli UUID

- **Non inventare, generare o sostituire UUID** per risolvere errori di chiave esterna o riferimenti mancanti.
- Prima di aggiungere o correggere un record, recuperare l'UUID già definito negli script SQL sorgente, nelle configurazioni originali o nella baseline di riferimento.
- Mantenere lo stesso UUID in tutti gli script modulari e nello script consolidato `00_release_dbeaver.sql`.
- Se l'UUID o il record padre non è rintracciabile nelle fonti disponibili, fermarsi e segnalare la mancanza: non introdurre identificativi arbitrari né modificare i riferimenti per aggirare il vincolo.
- Ogni correzione deve preservare l'identità e la coerenza dei dati tra script sorgenti, master e release DBeaver.

## Regole di sicurezza

- Nessun `DROP TABLE` viene eseguito dal nuovo DDL.
- Nessun DELETE storico è incluso nei moduli di configurazione.
- Gli INSERT senza clausola di conflitto nei sorgenti selezionati sono stati resi ripetibili con `ON CONFLICT DO NOTHING`.
- Gli UPDATE storici non sono stati convertiti automaticamente in UPSERT: prima va verificato il valore funzionale atteso.
- Il pacchetto non è ancora validato su PostgreSQL Docker e non deve essere considerato pronto per la produzione.

## Avanzamento collaudo Docker

- **FK `fk_ops_chk_mtd_sezione_gruppo` / gruppo `EME_CHK_PARTNER_CHANGE`:** corretta la release. Il gruppo `Cambio composizione partenariato` (UUID `932739b8-9c67-48ed-bc08-0acd81fed8b7`) è stato recuperato dallo script originale `REL10.0 - Emendamenti/02_dml/5 - Gruppi.sql`, aggiunto al modulo `03_emendamenti/02_configurazioni_emendamenti.sql` prima delle sezioni e sincronizzato in `00_release_dbeaver.sql`. Verificato che l'INSERT del gruppo preceda la sezione `EME_CHK_MANDATE` in entrambi i file.


- **FK `fk_ops_chk_mtd_sezione_gruppo` / gruppo `EME_CHK_FIN`:** corretta la release. Il gruppo `Aspetti finanziari e budget` (UUID `afc03d09-56d0-43fd-9ba4-9e180732aabe`) è stato recuperato dallo script originale `REL10.0 - Emendamenti/02_dml/5 - Gruppi.sql`, aggiunto al modulo `03_emendamenti/02_configurazioni_emendamenti.sql` prima delle sezioni e sincronizzato in `00_release_dbeaver.sql`. Verificato che l'INSERT del gruppo preceda la sezione `EME_CHK_IMPATTO_FINANZIARIO` in entrambi i file.


- **FK `fk_ops_chk_mtd_gruppo_tipo` / tipo `CHECKLIST_EMENDAMENTO`:** corretta la release. Il tipo `CHECKLIST_EMENDAMENTO` (UUID `2f9c03c3-5744-4eb8-bd32-63a4164ed3be`) è ora inserito nel modulo `03_emendamenti/02_configurazioni_emendamenti.sql` prima dei gruppi `EME_CHK`; la stessa modifica è riportata nello script unico DBeaver.
- **Verifica ancora necessaria:** rieseguire `00_release_dbeaver.sql` sulla replica Docker e verificare il successivo eventuale errore. Il fix è verificato sul contenuto Git, non ancora sul database.

## Esecuzione di prova

Per `psql`:

```bash
psql -v ON_ERROR_STOP=1 -d <database> -f release/00_master_release.sql
```

Per DBeaver, aprire ed eseguire `release/00_release_dbeaver.sql` come script.

Eseguire prima su una copia Docker ripristinabile. Dopo il primo passaggio, rieseguire lo stesso pacchetto per verificare l'idempotenza e raccogliere eventuali errori. Il test di riesecuzione è indispensabile perché alcuni vincoli già esistenti potrebbero avere definizioni precedenti.


### Chiarimento sui DELETE di `ops_chk_ist_valore`
I DELETE presenti negli script storici REL10 102/103 su `ops_chk_ist_valore` erano pulizie di richieste create nell'ambiente TU durante le prove, seguite dalla rimozione delle relative configurazioni. Non rappresentano una migrazione funzionale da eseguire in produzione. Sono quindi esclusi dal pacchetto: non si ricreano le configurazioni temporanee e non si cancellano i relativi valori. In generale i dati operativi esistenti vengono preservati.


### Versioni PostgreSQL
La versione di produzione di riferimento resta PostgreSQL 12.4. Il pre-flight ammette anche PostgreSQL 17.x esclusivamente per consentire il collaudo sulla replica Docker. Il superamento del test su PostgreSQL 17 non certifica da solo la compatibilità con PostgreSQL 12.4: prima del rilascio va mantenuta la verifica sull'ambiente con la stessa major/minor di produzione.


- **Audit incrociato checklist Emendamenti/Report:** confrontati gli script modulari e il consolidato DBeaver. Il modulo Emendamenti contiene 22 gruppi e 67 sezioni (`EME_RV`/`EME_CHK`); il modulo Report contiene 28 gruppi e 28 sezioni `RIP`. Nel consolidato, dopo l'allineamento, sono presenti tutti i 50 gruppi e tutte le 95 sezioni dei due moduli. Verificato che ogni sezione abbia il relativo UUID padre definito nel consolidato e che gli UUID dei gruppi Emendamenti coincidano con quelli dello script storico `REL10.0 - Emendamenti/02_dml/5 - Gruppi.sql`.
- **FK `fk_ops_chk_mtd_sezione_gruppo` / gruppo `EME_CHK_CRIT`:** il gruppo `Criticità istruttorie e richieste integrazione` (UUID `bffd11f5-5a0e-474e-a1f9-4dd02a7473e9`) era già presente nel modulo Emendamenti, ma mancava nel consolidato DBeaver. Sincronizzato l'intero blocco Emendamenti dal modulo al consolidato; verificata la presenza del gruppo prima della sezione `EME_CHK_PARERE_FINALE`.
- **Commit consolidato DBeaver:** `363d099ec5b9bb4f1588a61bb20a3134b1c31c29`.
- **Verifica ancora necessaria:** eseguire nuovamente `release/00_release_dbeaver.sql` sulla replica Docker. L'audit conferma la coerenza statica tra gli script, ma non sostituisce il test effettivo sul database.


- **Errore SQL 42P01 / tabella `ops_chk_mtd_campo_calcolo`:** individuata l'origine nello script storico `REL10.0 - Emendamenti/02_dml/101 - ops_chk_mtd_campo_calcolo..sql`. La tabella era prevista nel rilascio Emendamenti ma il relativo DDL mancava dal pacchetto. Aggiunta la creazione idempotente (`CREATE TABLE IF NOT EXISTS`), i commenti originali e la FK `fk_campo_calcolato` con controllo di esistenza nel modulo `01_ddl/03_incrementali_emendamenti.sql`, dopo la creazione della tabella `ops_chk_mtd_campo` e prima delle configurazioni Emendamenti. Sincronizzato il modulo nel consolidato `00_release_dbeaver.sql`.
- **Verifica statica:** tabella creata una sola volta nel modulo incrementale e nel consolidato; la tabella padre `ops_chk_mtd_campo` viene creata prima; il DDL e la FK precedono gli INSERT di configurazione. Il test effettivo resta da eseguire su Docker.
- **Commit DDL modulare:** `4dae04b01dd78ffb81b004e6748e588243469326`.
- **Commit consolidato DBeaver:** `81a463e004305d6c74116177d6d2658d9ddd1dcf`.

## Riallineamento configurazioni con estrazioni TEST (2026-12-17)

Confrontate le 17 tabelle distinte estratte dall'ambiente TEST (i file 06 e 15 rappresentano la stessa tabella `ops_chk_mtd_campo_calcolo`). Il confronto è stato effettuato su UUID e valori delle colonne, tenendo conto dei DEFAULT DDL dove una colonna non era esplicitata negli INSERT.

| Tabella | Record TEST |
|---|---:|
| `ops_chk_mtd_tipo` | 15 |
| `ops_chk_mtd_gruppo` | 50 |
| `ops_chk_mtd_sezione` | 95 |
| `ops_chk_mtd_campo` | 404 |
| `ops_chk_mtd_campo_rule` | 66 |
| `ops_chk_mtd_campo_calcolo` | 11 |
| `ops_chk_mtd_sezione_allegato` | 90 |
| `ops_chk_cfg_abilitazioni_sezione` | 365 |
| `ops_chk_mtd_stato` | 12 |
| `ops_chk_mtd_workflow` | 23 |
| `ops_chk_cfg_variazione_sezione` | 435 |
| `ops_chk_cfg_tipo_sezione` | 1 |
| `ops_prg_rip_cfg_reports_intermedi` | 33 |
| `ops_prg_rip_giudizio` | 6 |
| `ops_prg_rip_tipo_report` | 4 |
| `ops_prg_rip_stati_wp` | 5 |
| `ops_prg_mtd_tipologia_pagamento` | 2 |
| **Totale** | **1.617** |

Esito del riallineamento statico: per tutte le tabelle i record degli script corrispondono alle estrazioni TEST per UUID e valori; nessun record mancante, extra o duplicato. Verificati anche i riferimenti interni tra tipologie, gruppi, sezioni, campi, regole, calcoli, allegati, abilitazioni e tipi documento. La FK di `ops_prg_rip_cfg_reports_intermedi.id_tipo_report` punta a `ops_chk_mtd_tipo`.

Ulteriori configurazioni checklist recuperate dalle nuove estrazioni TEST:
- `ops_chk_mtd_workflow`: 23 record.
- `ops_chk_cfg_variazione_sezione`: 435 record.
- `ops_chk_cfg_tipo_sezione`: 1 record.
- I 459 record sono inclusi nel modulo `04_report/01_configurazioni_report.sql`, nel consolidato `00_release_dbeaver.sql` e nel confronto `99_verifiche/03_confronto_dati_test.sql`. Restano in `01_configurazioni_report.sql` perché vengono caricati dopo i tipi, le sezioni e gli stati referenziati dalle FK; non vanno anticipati nel modulo Emendamenti.
- Verifica delle sorgenti REL10: tutti i 20 INSERT di `13 - Workflow.sql` sono presenti, con gli stessi valori, nelle 23 righe TEST; 36 delle 38 associazioni di `14 - Variazioni Sezioni.sql` sono presenti in TEST; l'INSERT di `7 - Tipi Sezioni.sql` è presente. Le 2 associazioni REL10 assenti dall'estrazione TEST (`4ac53f80-7668-4bd1-8920-28f2bc97fe9b` e `da0bccbb-dff6-44b3-b4ab-cf2795951c2e`) sono intenzionalmente escluse: non si reintroducono dati storici assenti dalla fonte di verità TEST.
- Verifica delle dipendenze REL11: tutti i 9 UUID distinti presenti nei 12 INSERT di `50-RIP-ops_chk_mtd_tipo.sql` e tutti i 28 UUID di `56-RIP-ops_chk_mtd_sezione.sql` sono presenti nei moduli di rilascio; i valori sono coerenti con le configurazioni TEST. I 12 INSERT REL11 dei tipi contengono ripetizioni di UUID, perciò il controllo è stato eseguito sugli identificativi distinti.
- Le associazioni variazione-sezione e tipo-sezione referenziano sezioni e tipi già caricati. I 23 workflow referenziano i tipi e i 12 stati inclusi. I quattro UUID ruolo non sono creati dal rilascio: devono esistere in `rol_mtd_usr_roles` nel database di destinazione per soddisfare la FK `fk_wf_ruolo`.

File aggiornati su `main`:
- `03_emendamenti/02_configurazioni_emendamenti.sql`
- `04_report/00_checklist_report.sql`
- `04_report/01_configurazioni_report.sql`
- `00_release_dbeaver.sql` (script unico sincronizzato con i moduli)

Le estrazioni originali in `estrazioni_test/` non sono state modificate. La verifica è statica sui file Git: resta da eseguire il rilascio sulla replica Docker PostgreSQL 17.12, il post-flight e la verifica finale su PostgreSQL 12.4.

