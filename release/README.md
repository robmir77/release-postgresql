# Pacchetto di rilascio EPLUSOP

Target di compatibilità: PostgreSQL 12.4.

## Stato

Il pacchetto è in fase di consolidamento. Il repository contiene gli script storici REL10 Emendamenti e REL11 Report, la documentazione funzionale Emendamenti e la baseline tecnica della replica Docker.

Il master attuale è un **entry point iniziale**, non ancora il rilascio completo. Al momento richiama il pre-flight e la nuova rotta backend per l'eliminazione degli allegati delle variazioni.

## Struttura prevista

- `00_master_release.sql`: entry point per psql.
- `01_ddl/`: DDL incrementale e non distruttivo.
- `02_configurazioni_condivise/`: configurazioni realmente condivise.
- `03_emendamenti/`: configurazioni Emendamenti e rotte dedicate.
- `04_report/`: configurazioni Report.
- `05_documenti_template/`: documenti, percorsi SharePoint e template.
- `06_sicurezza_navigazione/`: ruoli, funzioni applicative, menu e rotte.
- `07_viste_funzioni/`: viste e funzioni.
- `08_migrazioni/`: migrazioni pregresse esplicite, non incluse automaticamente.
- `99_verifiche/`: pre-flight e verifiche post-rilascio.

## Regole di consolidamento

1. Non trasferire i `DROP TABLE` del DDL storico.
2. Non eseguire cancellazioni di dati operativi come parte della configurazione standard.
3. Preservare gli identificativi UUID e le chiavi funzionali.
4. Rendere ripetibili gli script, verificando i vincoli univoci effettivi prima di definire gli UPSERT.
5. Separare DDL, configurazioni, template e migrazioni dati.
6. Non considerare automaticamente idempotente un `CREATE TABLE IF NOT EXISTS`: le colonne, i vincoli e gli indici vanno verificati separatamente.
7. Testare il pacchetto sulla replica Docker prima di qualsiasi rilascio.

## Esecuzione

Il master usa i meta-comandi `\\ir` di psql e non è eseguibile come SQL puro da DBeaver. A consolidamento completato verrà generato anche un unico file SQL appiattito per DBeaver.

Il file `99_verifiche/01_preflight_postgresql_12.sql` è di sola lettura e verifica versione PostgreSQL, schema e presenza delle principali tabelle.
