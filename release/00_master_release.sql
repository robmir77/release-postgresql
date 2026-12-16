-- ============================================================
-- MASTER RELEASE EPLUSOP
-- Target: PostgreSQL 12.4
-- Esecuzione: psql -v ON_ERROR_STOP=1 -d <database> -f release/00_master_release.sql
--
-- ATTENZIONE:
-- Questo master è il punto di ingresso del pacchetto in costruzione.
-- Include soltanto i moduli già consolidati e non sostituisce ancora
-- il rilascio completo REL10/REL11.
-- Non eseguire in produzione finché il consolidamento non è completato
-- e il pacchetto non è stato provato sulla replica Docker.
-- ============================================================

\set ON_ERROR_STOP on

\ir 99_verifiche/01_preflight_postgresql_12.sql
\ir 01_ddl/01_emendamenti.sql
\ir 01_ddl/03_incrementali_emendamenti.sql
\ir 01_ddl/02_report.sql
\ir 06_sicurezza_navigazione/02_emendamenti_funzioni_menu_rotte.sql
\ir 07_viste_funzioni/01_viste_emendamenti.sql
\ir 03_emendamenti/01_rotte_backend.sql

-- FASE EMENDAMENTI: documenti, allegati, job, tipi, gruppi, sezioni e campi.
\ir 05_documenti_template/03_configurazione_allegati_emendamenti.sql
\ir 05_documenti_template/04_job_path_emendamenti.sql
\ir 03_emendamenti/02_configurazioni_emendamenti.sql

-- FASE REPORT: funzioni, documenti, checklist, ambiti e configurazioni.
\ir 06_sicurezza_navigazione/01_report_funzioni_menu_rotte.sql
\ir 05_documenti_template/01_documenti_percorsi_report.sql
\ir 05_documenti_template/02_template_report_email.sql
\ir 02_configurazioni_condivise/01_checklist_report.sql
\ir 02_configurazioni_condivise/02_ambiti_macroambiti_testi.sql
\ir 02_configurazioni_condivise/03_registro_richieste.sql
\ir 04_report/01_configurazioni_report.sql
\ir 04_report/02_configurazioni_pmm.sql
\ir 99_verifiche/02_postflight.sql

-- Moduli da integrare dopo il consolidamento e la verifica:
-- 01_ddl/
-- 02_configurazioni_condivise/
-- 03_emendamenti/
-- 04_report/
-- 05_documenti_template/
-- 06_sicurezza_navigazione/
-- 07_viste_funzioni/
-- 08_migrazioni/
-- 99_verifiche/
