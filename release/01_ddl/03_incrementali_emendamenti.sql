-- RELEASE CANDIDATE - ALTER INCREMENTALI EMENDAMENTI
-- Derivato da REL10.0/02_dml/100 - Alters.sql.
-- Add column e indici ripetibili; vincoli aggiunti solo se assenti.

ALTER TABLE eplusop.apl_mtd_doc_tipi_documento ADD COLUMN IF NOT EXISTS in_num_firme_richieste_sup int4 NULL;
ALTER TABLE eplusop.ops_chk_mtd_campo ADD COLUMN IF NOT EXISTS fl_da_visualizzare varchar(3) DEFAULT 'YES'::character varying NOT NULL;
ALTER TABLE eplusop.ops_chk_mtd_campo ADD COLUMN IF NOT EXISTS fl_multiriga varchar(3) DEFAULT 'NO'::character varying NOT NULL;
ALTER TABLE eplusop.ops_chk_mtd_campo ADD COLUMN IF NOT EXISTS nr_max_caratteri int4 NULL;
ALTER TABLE eplusop.ops_chk_mtd_campo_rule ADD COLUMN IF NOT EXISTS id_sezione uuid NULL;

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_campo_rule_sezione' AND conrelid = 'eplusop.ops_chk_mtd_campo_rule'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_mtd_campo_rule ADD CONSTRAINT fk_campo_rule_sezione FOREIGN KEY (id_sezione) REFERENCES eplusop.ops_chk_mtd_sezione(id);$ddl$;
    END IF;
END
$release$;

ALTER TABLE eplusop.ops_chk_mtd_campo_rule ALTER COLUMN id_campo DROP NOT NULL;

ALTER TABLE eplusop.ops_chk_mtd_campo_rule ALTER COLUMN cd_campo_condizione DROP NOT NULL;
CREATE INDEX IF NOT EXISTS idx_campo_rule_sezione ON eplusop.ops_chk_mtd_campo_rule (id_sezione);
ALTER TABLE eplusop.ops_chk_mtd_tipo ADD COLUMN IF NOT EXISTS task_name varchar(50) NULL;

ALTER TABLE eplusop.ops_prg_asi_job_status ADD COLUMN IF NOT EXISTS progress_message TEXT;
ALTER TABLE eplusop.ops_prg_eme_emendamento ADD COLUMN IF NOT EXISTS fl_interim_variazione_budget varchar(3)
    DEFAULT 'NO'::character varying
    NOT NULL;
	
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_eme_emendamento_interim_budget_ck' AND conrelid = 'eplusop.ops_prg_eme_emendamento'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_eme_emendamento ADD CONSTRAINT ops_prg_eme_emendamento_interim_budget_ck CHECK (fl_interim_variazione_budget IN ('YES', 'NO'));$ddl$;
    END IF;
END
$release$;

COMMENT ON COLUMN eplusop.ops_prg_eme_emendamento.fl_interim_variazione_budget
IS 'YES/NO: indica se esistono variazioni di budget associate alle KA121 Interim';


-- Tabella di configurazione dei calcoli automatici dei campi EME_RV.
-- DDL recuperato da REL10.0 - Emendamenti/02_dml/101 - ops_chk_mtd_campo_calcolo..sql.
-- La tabella ops_chk_mtd_campo è creata dal DDL Emendamenti principale, eseguito prima di questo modulo.
CREATE TABLE IF NOT EXISTS eplusop.ops_chk_mtd_campo_calcolo (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    id_campo_calcolato uuid NOT NULL,
    cd_campo_trigger varchar(50) NOT NULL,
    tp_calcolo varchar(20) NOT NULL,
    ds_calcolo_sql text NULL,
    cd_formula varchar(100) NULL,
    nr_priorita int4 DEFAULT 1 NOT NULL,
    dt_inizio_validita timestamp NOT NULL,
    dt_fine_validita timestamp NULL,
    CONSTRAINT ops_chk_mtd_campo_calcolo_pkey PRIMARY KEY (id)
);

COMMENT ON TABLE eplusop.ops_chk_mtd_campo_calcolo IS 'Configurazione dei calcoli automatici per i campi delle variazioni';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_calcolo.id IS 'Identificativo univoco del calcolo';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_calcolo.id_campo_calcolato IS 'ID del campo target su cui applicare il calcolo (es. EME_RV_MAP_CDIA_MESI)';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_calcolo.cd_campo_trigger IS 'Codice del campo che triggera il calcolo quando viene modificato (es. EME_RV_MAP_CDIA_DATA_INIZIO)';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_calcolo.tp_calcolo IS 'Tipo di calcolo: SQL_QUERY (query SQL con placeholder) o JAVA_FORMULA (formula Java predefinita)';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_calcolo.ds_calcolo_sql IS 'Query SQL per il calcolo, supporta placeholder come :projectCode, :nuovaDataInizio, ecc.';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_calcolo.cd_formula IS 'Codice della formula Java da eseguire (se tp_calcolo = JAVA_FORMULA)';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_calcolo.nr_priorita IS 'Priorità di esecuzione del calcolo (minore = prima esecuzione)';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_calcolo.dt_inizio_validita IS 'Data di inizio validità della configurazione';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_calcolo.dt_fine_validita IS 'Data di fine validità della configurazione (null = sempre valida)';

DO $release$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM pg_constraint
        WHERE conname = 'fk_campo_calcolato'
          AND conrelid = 'eplusop.ops_chk_mtd_campo_calcolo'::regclass
    ) THEN
        ALTER TABLE eplusop.ops_chk_mtd_campo_calcolo
            ADD CONSTRAINT fk_campo_calcolato
            FOREIGN KEY (id_campo_calcolato)
            REFERENCES eplusop.ops_chk_mtd_campo(id);
    END IF;
END
$release$;


-- ============================================================
-- MIGRAZIONI REL10: allegati con progressivo e numerazione emendamenti.
-- Necessarie anche quando le tabelle esistono già (CREATE TABLE IF NOT EXISTS
-- non aggiorna le strutture preesistenti).
-- ============================================================
BEGIN;

-- REL10/02_dml/47: aggiunge il progressivo agli allegati esistenti.
ALTER TABLE eplusop.ops_chk_ist_allegato
    ADD COLUMN IF NOT EXISTS progressivo int4 DEFAULT 1 NOT NULL;

UPDATE eplusop.ops_chk_ist_allegato
SET progressivo = 1
WHERE progressivo IS NULL;

ALTER TABLE eplusop.ops_chk_ist_allegato
    ALTER COLUMN progressivo SET DEFAULT 1;

ALTER TABLE eplusop.ops_chk_ist_allegato
    ALTER COLUMN progressivo SET NOT NULL;

ALTER TABLE eplusop.ops_chk_ist_allegato
    DROP CONSTRAINT IF EXISTS ops_chk_ist_allegato_uk;

ALTER TABLE eplusop.ops_chk_ist_allegato
    ADD CONSTRAINT ops_chk_ist_allegato_uk
    UNIQUE (id_chk_ist, id_sezione, id_tipo_documento, progressivo);

-- REL10/02_dml/32: rimuove il vecchio UNIQUE e rende nullable i campi
-- della numerazione progressiva per gli stati diversi da DAFIRM/EMEND.
ALTER TABLE eplusop.ops_prg_eme_emendamento
    DROP CONSTRAINT IF EXISTS ops_prg_eme_emendamento_ak;

ALTER TABLE eplusop.ops_prg_eme_emendamento
    ALTER COLUMN pg_progressivo_anno_emendamento DROP NOT NULL;

ALTER TABLE eplusop.ops_prg_eme_emendamento
    ALTER COLUMN yr_anno_emendamento DROP NOT NULL;

UPDATE eplusop.ops_prg_eme_emendamento eme
SET
    pg_progressivo_anno_emendamento = NULL,
    yr_anno_emendamento = NULL
FROM eplusop.ops_chk_ist chk
JOIN eplusop.ops_chk_mtd_stato stato
    ON stato.id = chk.id_stato_corrente
WHERE chk.id = eme.id_chk_ist
  AND stato.cd_stato NOT IN ('DAFIRM', 'EMEND')
  AND eme.pg_progressivo_anno_emendamento IS NOT NULL;

-- Gli indici vengono creati solo dopo la pulizia dei dati.
CREATE UNIQUE INDEX IF NOT EXISTS ux_eme_progressivo_annuale
    ON eplusop.ops_prg_eme_emendamento
       (yr_anno_emendamento, cd_project_code, pg_progressivo_anno_emendamento)
    WHERE pg_progressivo_anno_emendamento IS NOT NULL;

CREATE INDEX IF NOT EXISTS ix_eme_progressivo_lookup
    ON eplusop.ops_prg_eme_emendamento
       (yr_anno_emendamento, pg_progressivo_anno_emendamento);

COMMIT;
