ALTER TABLE eplusop.apl_mtd_doc_tipi_documento ADD COLUMN in_num_firme_richieste_sup int4 NULL;

ALTER TABLE eplusop.ops_chk_mtd_campo_rule ADD COLUMN id_sezione uuid NULL;

ALTER TABLE eplusop.ops_chk_mtd_campo_rule ADD CONSTRAINT fk_campo_rule_sezione FOREIGN KEY (id_sezione) REFERENCES eplusop.ops_chk_mtd_sezione(id);

ALTER TABLE eplusop.ops_chk_mtd_campo_rule ALTER COLUMN id_campo DROP NOT NULL;

ALTER TABLE eplusop.ops_chk_mtd_campo_rule ALTER COLUMN cd_campo_condizione DROP NOT NULL;

CREATE INDEX idx_campo_rule_sezione ON eplusop.ops_chk_mtd_campo_rule (id_sezione);

ALTER TABLE eplusop.ops_chk_mtd_tipo ADD COLUMN task_name varchar(50) NULL;

ALTER TABLE eplusop.ops_prg_asi_job_status ADD COLUMN IF NOT EXISTS progress_message TEXT;

ALTER TABLE eplusop.ops_prg_eme_emendamento
ADD COLUMN fl_interim_variazione_budget varchar(3)
    DEFAULT 'NO'::character varying
    NOT NULL;
	
ALTER TABLE eplusop.ops_prg_eme_emendamento
ADD CONSTRAINT ops_prg_eme_emendamento_interim_budget_ck
CHECK (fl_interim_variazione_budget IN ('YES', 'NO'));

COMMENT ON COLUMN eplusop.ops_prg_eme_emendamento.fl_interim_variazione_budget
IS 'YES/NO: indica se esistono variazioni di budget associate alle KA121 Interim';	