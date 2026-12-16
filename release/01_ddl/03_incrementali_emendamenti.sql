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
