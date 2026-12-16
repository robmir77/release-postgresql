-- eplusop.ops_chk_mtd_campo_calcolo definition

-- Drop table

-- DROP TABLE eplusop.ops_chk_mtd_campo_calcolo;

CREATE TABLE eplusop.ops_chk_mtd_campo_calcolo (
	id uuid DEFAULT gen_random_uuid() NOT NULL, -- Identificativo univoco del calcolo
	id_campo_calcolato uuid NOT NULL, -- ID del campo target su cui applicare il calcolo (es. EME_RV_MAP_CDIA_MESI)
	cd_campo_trigger varchar(50) NOT NULL, -- Codice del campo che triggera il calcolo quando viene modificato (es. EME_RV_MAP_CDIA_DATA_INIZIO)
	tp_calcolo varchar(20) NOT NULL, -- Tipo di calcolo: SQL_QUERY (query SQL con placeholder) o JAVA_FORMULA (formula Java predefinita)
	ds_calcolo_sql text NULL, -- Query SQL per il calcolo, supporta placeholder come :projectCode, :nuovaDataInizio, ecc.
	cd_formula varchar(100) NULL, -- Codice della formula Java da eseguire (se tp_calcolo = JAVA_FORMULA)
	nr_priorita int4 DEFAULT 1 NOT NULL, -- Priorità di esecuzione del calcolo (minore = prima esecuzione)
	dt_inizio_validita timestamp NOT NULL, -- Data di inizio validità della configurazione
	dt_fine_validita timestamp NULL, -- Data di fine validità della configurazione (null = sempre valida)
	CONSTRAINT ops_chk_mtd_campo_calcolo_pkey PRIMARY KEY (id)
);
COMMENT ON TABLE eplusop.ops_chk_mtd_campo_calcolo IS 'Configurazione dei calcoli automatici per i campi delle variazioni';

-- Column comments

COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_calcolo.id IS 'Identificativo univoco del calcolo';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_calcolo.id_campo_calcolato IS 'ID del campo target su cui applicare il calcolo (es. EME_RV_MAP_CDIA_MESI)';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_calcolo.cd_campo_trigger IS 'Codice del campo che triggera il calcolo quando viene modificato (es. EME_RV_MAP_CDIA_DATA_INIZIO)';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_calcolo.tp_calcolo IS 'Tipo di calcolo: SQL_QUERY (query SQL con placeholder) o JAVA_FORMULA (formula Java predefinita)';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_calcolo.ds_calcolo_sql IS 'Query SQL per il calcolo, supporta placeholder come :projectCode, :nuovaDataInizio, ecc.';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_calcolo.cd_formula IS 'Codice della formula Java da eseguire (se tp_calcolo = JAVA_FORMULA)';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_calcolo.nr_priorita IS 'Priorità di esecuzione del calcolo (minore = prima esecuzione)';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_calcolo.dt_inizio_validita IS 'Data di inizio validità della configurazione';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_calcolo.dt_fine_validita IS 'Data di fine validità della configurazione (null = sempre valida)';


-- eplusop.ops_chk_mtd_campo_calcolo foreign keys

ALTER TABLE eplusop.ops_chk_mtd_campo_calcolo ADD CONSTRAINT fk_campo_calcolato FOREIGN KEY (id_campo_calcolato) REFERENCES eplusop.ops_chk_mtd_campo(id);