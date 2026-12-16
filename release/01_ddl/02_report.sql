-- ============================================================
-- RELEASE CANDIDATE - DDL REPORT
-- PostgreSQL 12.4. Nessun DROP TABLE/CONSTRAINT.
-- Tabelle e indici esistenti non vengono ricreati.
-- Verificare su Docker prima del rilascio.
-- ============================================================

-- eplusop.ops_prg_rip_cfg_reports_intermedi definition

-- Drop table

-- DROP TABLE eplusop.ops_prg_rip_cfg_reports_intermedi;

CREATE TABLE IF NOT EXISTS eplusop.ops_prg_rip_cfg_reports_intermedi (
	id uuid NOT NULL, -- E' la chiave primaria tecnica del record
	yr_call int4 NOT NULL, -- indica l'anno del progetto
	in_round int4 NOT NULL, -- Indica il round del progetto
	id_settore uuid NOT NULL, -- Indica il settore del progetto
	id_ka uuid NOT NULL, -- indica la ka del progetto
	id_tipo_report uuid NOT NULL, -- Indica il tipo di report atteso per la quadrupla
	fl_distinta varchar(3) DEFAULT 'NO'::character varying NOT NULL, -- Indica se il report atteso per la quadrupla avrà anche la distinta
	ts_creazione timestamp DEFAULT now() NOT NULL, -- timestamp di creazione del record
	id_utente_creazione uuid NULL, -- utente che ha creato il record
	ts_ultimo_aggiornamento timestamp DEFAULT now() NOT NULL, -- timestamp di aggiornamento del record
	id_utente_ultimo_aggiornamento uuid NULL, -- utente che ha effettuato l'ultimo aggiornamento al record
	CONSTRAINT ops_prg_rip_cfg_reports_intermedi_fl_distinta_check CHECK (((fl_distinta)::text = ANY (ARRAY[('YES'::character varying)::text, ('NO'::character varying)::text]))),
	CONSTRAINT ops_prg_rip_cfg_reports_intermedi_pk PRIMARY KEY (id),
	CONSTRAINT ops_prg_rip_cfg_reports_intermedi_unique UNIQUE (yr_call, in_round, id_settore, id_ka, id_tipo_report)
);
COMMENT ON TABLE eplusop.ops_prg_rip_cfg_reports_intermedi IS 'Censisce le tipologie di report previste per le specifiche call/round/ka/settore. E se è richiesta la generazione della distinta. E'' utilizzata nel confronto con la pmm_project_tasks  per  capire quali siano i report che il Sistema deve aspettarsi di ricevere e gestire .';

-- Column comments

COMMENT ON COLUMN eplusop.ops_prg_rip_cfg_reports_intermedi.id IS 'E'' la chiave primaria tecnica del record';
COMMENT ON COLUMN eplusop.ops_prg_rip_cfg_reports_intermedi.yr_call IS 'indica l''anno del progetto';
COMMENT ON COLUMN eplusop.ops_prg_rip_cfg_reports_intermedi.in_round IS 'Indica il round del progetto';
COMMENT ON COLUMN eplusop.ops_prg_rip_cfg_reports_intermedi.id_settore IS 'Indica il settore del progetto';
COMMENT ON COLUMN eplusop.ops_prg_rip_cfg_reports_intermedi.id_ka IS 'indica la ka del progetto';
COMMENT ON COLUMN eplusop.ops_prg_rip_cfg_reports_intermedi.id_tipo_report IS 'Indica il tipo di report atteso per la quadrupla';
COMMENT ON COLUMN eplusop.ops_prg_rip_cfg_reports_intermedi.fl_distinta IS 'Indica se il report atteso per la quadrupla avrà anche la distinta';
COMMENT ON COLUMN eplusop.ops_prg_rip_cfg_reports_intermedi.ts_creazione IS 'timestamp di creazione del record';
COMMENT ON COLUMN eplusop.ops_prg_rip_cfg_reports_intermedi.id_utente_creazione IS 'utente che ha creato il record';
COMMENT ON COLUMN eplusop.ops_prg_rip_cfg_reports_intermedi.ts_ultimo_aggiornamento IS 'timestamp di aggiornamento del record';
COMMENT ON COLUMN eplusop.ops_prg_rip_cfg_reports_intermedi.id_utente_ultimo_aggiornamento IS 'utente che ha effettuato l''ultimo aggiornamento al record';


-- eplusop.ops_prg_rip_cfg_reports_intermedi foreign keys

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_rip_cfg_reports_intermedi_ops_chk_mtd_tipo_fk' AND conrelid = 'eplusop.ops_prg_rip_cfg_reports_intermedi'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_rip_cfg_reports_intermedi ADD CONSTRAINT ops_prg_rip_cfg_reports_intermedi_ops_chk_mtd_tipo_fk FOREIGN KEY (id_tipo_report) REFERENCES eplusop.ops_chk_mtd_tipo(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_rip_cfg_reports_intermedi_ops_prg_mtd_ka_fk' AND conrelid = 'eplusop.ops_prg_rip_cfg_reports_intermedi'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_rip_cfg_reports_intermedi ADD CONSTRAINT ops_prg_rip_cfg_reports_intermedi_ops_prg_mtd_ka_fk FOREIGN KEY (id_ka) REFERENCES eplusop.ops_prg_mtd_ka(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_rip_cfg_reports_intermedi_rol_mtd_settori_fk' AND conrelid = 'eplusop.ops_prg_rip_cfg_reports_intermedi'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_rip_cfg_reports_intermedi ADD CONSTRAINT ops_prg_rip_cfg_reports_intermedi_rol_mtd_settori_fk FOREIGN KEY (id_settore) REFERENCES eplusop.rol_mtd_settori(id);$ddl$;
    END IF;
END
$release$;


/* TABELLA ops_prg_mtd_tipologia_pagamento */
CREATE TABLE IF NOT EXISTS eplusop.ops_prg_mtd_tipologia_pagamento (
	id uuid NOT NULL,
	db_descrizione_pagamento varchar(100) NOT NULL,
	fl_attivo bool DEFAULT true NOT NULL,
	CONSTRAINT ops_prg_mtd_tipologia_pagamento_pk PRIMARY KEY (id),
	CONSTRAINT ops_prg_mtd_tipologia_pagamento_unique UNIQUE (db_descrizione_pagamento)
);

-- Permissions
--ALTER TABLE eplusop.ops_prg_mtd_tipologia_pagamento OWNER TO eplusop;
--GRANT ALL ON TABLE eplusop.ops_prg_mtd_tipologia_pagamento TO eplusop;
--GRANT DELETE, UPDATE, INSERT, SELECT ON TABLE eplusop.ops_prg_mtd_tipologia_pagamento TO eplusop_rw;
--GRANT SELECT ON TABLE eplusop.ops_prg_mtd_tipologia_pagamento TO eplusop_ro;


INSERT INTO eplusop.ops_prg_mtd_tipologia_pagamento
(id, db_descrizione_pagamento, fl_attivo)
VALUES('d05597b2-e4d4-4f7f-8a55-397fbca80379'::uuid, 'Bonifico', true) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_prg_mtd_tipologia_pagamento
(id, db_descrizione_pagamento, fl_attivo)
VALUES('bd08c99f-88d4-4fd9-893b-33a71b3628b8'::uuid, 'Giroconto', true) ON CONFLICT DO NOTHING;


-- eplusop.ops_prg_rip_distinte definition

-- Drop table

-- DROP TABLE eplusop.ops_prg_rip_distinte;

CREATE TABLE IF NOT EXISTS eplusop.ops_prg_rip_distinte (
	id uuid NOT NULL,
	yr_call int4 NOT NULL,
	in_round int4 NOT NULL,
	id_settore uuid NOT NULL,
	id_ka uuid NOT NULL,
	id_tipo_report uuid NOT NULL,
	in_progressivo int4 NOT NULL,
	ts_data_creazione timestamp NOT NULL,
	id_utente_creazione uuid NOT NULL,
	ts_data_modifica timestamp NOT NULL,
	id_utente_modifica uuid NOT NULL,
	id_doc_distinta uuid NULL,
	CONSTRAINT ops_prg_rip_distinte_pk PRIMARY KEY (id),
	CONSTRAINT ops_prg_rip_distinte_unique UNIQUE (yr_call, in_round, id_settore, id_ka, id_tipo_report, in_progressivo)
);


-- eplusop.ops_prg_rip_distinte foreign keys

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_rip_distinte_lgn_ist_usr_users_ins_fk' AND conrelid = 'eplusop.ops_prg_rip_distinte'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_rip_distinte ADD CONSTRAINT ops_prg_rip_distinte_lgn_ist_usr_users_ins_fk FOREIGN KEY (id_utente_creazione) REFERENCES eplusop.lgn_ist_usr_users(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_rip_distinte_lgn_ist_usr_users_mod_fk' AND conrelid = 'eplusop.ops_prg_rip_distinte'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_rip_distinte ADD CONSTRAINT ops_prg_rip_distinte_lgn_ist_usr_users_mod_fk FOREIGN KEY (id_utente_modifica) REFERENCES eplusop.lgn_ist_usr_users(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_rip_distinte_ops_chk_mtd_tipo_fk' AND conrelid = 'eplusop.ops_prg_rip_distinte'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_rip_distinte ADD CONSTRAINT ops_prg_rip_distinte_ops_chk_mtd_tipo_fk FOREIGN KEY (id_tipo_report) REFERENCES eplusop.ops_chk_mtd_tipo(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_rip_distinte_ops_ist_doc_registro_documenti_fk' AND conrelid = 'eplusop.ops_prg_rip_distinte'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_rip_distinte ADD CONSTRAINT ops_prg_rip_distinte_ops_ist_doc_registro_documenti_fk FOREIGN KEY (id_doc_distinta) REFERENCES eplusop.ops_ist_doc_registro_documenti(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_rip_distinte_ops_prg_mtd_ka_fk' AND conrelid = 'eplusop.ops_prg_rip_distinte'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_rip_distinte ADD CONSTRAINT ops_prg_rip_distinte_ops_prg_mtd_ka_fk FOREIGN KEY (id_ka) REFERENCES eplusop.ops_prg_mtd_ka(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_rip_distinte_rol_mtd_settori_fk' AND conrelid = 'eplusop.ops_prg_rip_distinte'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_rip_distinte ADD CONSTRAINT ops_prg_rip_distinte_rol_mtd_settori_fk FOREIGN KEY (id_settore) REFERENCES eplusop.rol_mtd_settori(id);$ddl$;
    END IF;
END
$release$;


-- eplusop.ops_prg_rip_dati_report_pregressi definition

-- Drop table

-- DROP TABLE eplusop.ops_prg_rip_dati_report_pregressi;

CREATE TABLE IF NOT EXISTS eplusop.ops_prg_rip_dati_report_pregressi (
	id uuid NOT NULL, -- E' la PK tecnica del record
	cd_codice_soggetto_urbi int4 NOT NULL, -- Indica il codice soggetto urbi dell'organizzazione
	dl_legal_name varchar NOT NULL, -- Indica il legal name dell'organizzazione
	project_code varchar NOT NULL, -- Indica il codice progetto
	cd_cup varchar NOT NULL, -- Indica il CUP
	cd_cf_piva varchar(50) NOT NULL, -- Indica la partita iva del beneficiario
	id_natura_giuridica uuid NOT NULL, -- Indica la natura giuridica del beneficiario
	imp_total_budget_approved numeric(15, 2) NOT NULL, -- Indica il budget totale approvato
	imp_secondo_prefinanziamento numeric(15, 2) DEFAULT 0 NOT NULL, -- Indica l'importo del secondo finanziamento
	id_tipologia_pagamento uuid NOT NULL, -- FK che Indica la tipologia di pagamento
	cd_iban varchar(50) NOT NULL, -- Codice IBAN dell'organizzazione
	cd_cf_piva_quietanzante varchar(50) NOT NULL, -- p.iva del quietanzante
	dl_denominazione_quietanzante varchar NOT NULL, -- denominazione del quietanzante
	cd_codice_soggetto_urbi_quietanzante int4 NULL, -- Codice soggetto urbi del quietanzante
	dt_data_caricamento timestamp DEFAULT now() NOT NULL, -- Indica la data del caricamento del record
	id_distinta uuid NULL, -- Fk alla distinta che include il progetto/report
	imp_primo_prefinanziamento numeric(15, 2) NULL, -- Indica l'importo del primo finanziamento
	dl_banca varchar(255) NULL, -- E' la  denominazione della banca
	CONSTRAINT ops_prg_rip_dati_report_pregressi_pk PRIMARY KEY (id)
);
COMMENT ON TABLE eplusop.ops_prg_rip_dati_report_pregressi IS 'E'' la tabella dei dati dei report pregressi . I report pregressi sono report che sono stati gestiti esternamente a myErasmus ma di cui si richiede il caricamento per la generazione delle distinte. Il caricamento avviene manualmente con bonifica dati a partire da un foglio excel fornito da INDIRE';

-- Column comments

COMMENT ON COLUMN eplusop.ops_prg_rip_dati_report_pregressi.id IS 'E'' la PK tecnica del record';
COMMENT ON COLUMN eplusop.ops_prg_rip_dati_report_pregressi.cd_codice_soggetto_urbi IS 'Indica il codice soggetto urbi dell''organizzazione';
COMMENT ON COLUMN eplusop.ops_prg_rip_dati_report_pregressi.dl_legal_name IS 'Indica il legal name dell''organizzazione';
COMMENT ON COLUMN eplusop.ops_prg_rip_dati_report_pregressi.project_code IS 'Indica il codice progetto';
COMMENT ON COLUMN eplusop.ops_prg_rip_dati_report_pregressi.cd_cup IS 'Indica il CUP';
COMMENT ON COLUMN eplusop.ops_prg_rip_dati_report_pregressi.cd_cf_piva IS 'Indica la partita iva del beneficiario';
COMMENT ON COLUMN eplusop.ops_prg_rip_dati_report_pregressi.id_natura_giuridica IS 'Indica la natura giuridica del beneficiario';
COMMENT ON COLUMN eplusop.ops_prg_rip_dati_report_pregressi.imp_total_budget_approved IS 'Indica il budget totale approvato';
COMMENT ON COLUMN eplusop.ops_prg_rip_dati_report_pregressi.imp_secondo_prefinanziamento IS 'Indica l''importo del secondo finanziamento';
COMMENT ON COLUMN eplusop.ops_prg_rip_dati_report_pregressi.id_tipologia_pagamento IS 'FK che Indica la tipologia di pagamento';
COMMENT ON COLUMN eplusop.ops_prg_rip_dati_report_pregressi.cd_iban IS 'Codice IBAN dell''organizzazione';
COMMENT ON COLUMN eplusop.ops_prg_rip_dati_report_pregressi.cd_cf_piva_quietanzante IS 'p.iva del quietanzante';
COMMENT ON COLUMN eplusop.ops_prg_rip_dati_report_pregressi.dl_denominazione_quietanzante IS 'denominazione del quietanzante';
COMMENT ON COLUMN eplusop.ops_prg_rip_dati_report_pregressi.cd_codice_soggetto_urbi_quietanzante IS 'Codice soggetto urbi del quietanzante';
COMMENT ON COLUMN eplusop.ops_prg_rip_dati_report_pregressi.dt_data_caricamento IS 'Indica la data del caricamento del record';
COMMENT ON COLUMN eplusop.ops_prg_rip_dati_report_pregressi.id_distinta IS 'Fk alla distinta che include il progetto/report';
COMMENT ON COLUMN eplusop.ops_prg_rip_dati_report_pregressi.imp_primo_prefinanziamento IS 'Indica l''importo del primo finanziamento';
COMMENT ON COLUMN eplusop.ops_prg_rip_dati_report_pregressi.dl_banca IS 'E'' la  denominazione della banca';


-- eplusop.ops_prg_rip_dati_report_pregressi foreign keys

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_rip_dati_report_pregressi_ops_prg_rip_distinte_fk' AND conrelid = 'eplusop.ops_prg_rip_dati_report_pregressi'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_rip_dati_report_pregressi ADD CONSTRAINT ops_prg_rip_dati_report_pregressi_ops_prg_rip_distinte_fk FOREIGN KEY (id_distinta) REFERENCES eplusop.ops_prg_rip_distinte(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_rip_rep_pregr_nat_giuridica_fk' AND conrelid = 'eplusop.ops_prg_rip_dati_report_pregressi'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_rip_dati_report_pregressi ADD CONSTRAINT ops_prg_rip_rep_pregr_nat_giuridica_fk FOREIGN KEY (id_natura_giuridica) REFERENCES eplusop.apl_mtd_natura_giuridica(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_rip_rep_pregr_tipo_pagamen_fk' AND conrelid = 'eplusop.ops_prg_rip_dati_report_pregressi'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_rip_dati_report_pregressi ADD CONSTRAINT ops_prg_rip_rep_pregr_tipo_pagamen_fk FOREIGN KEY (id_tipologia_pagamento) REFERENCES eplusop.ops_prg_mtd_tipologia_pagamento(id);$ddl$;
    END IF;
END
$release$;


-- eplusop.ops_prg_rip_stati_wp definition

-- Drop table

-- DROP TABLE eplusop.ops_prg_rip_stati_wp;

CREATE TABLE IF NOT EXISTS eplusop.ops_prg_rip_stati_wp (
	id uuid NOT NULL, -- E' la PK tecnica del record
	cd_stato varchar(10) NOT NULL, -- E' il codice degli stati previsti per i work package
	db_descrizione varchar(128) NOT NULL, -- E' la descrizione dello stato visulaizzata nel menu a tendina
	ordinamento int4 NULL, -- E' l'ordinamento delle selezioni visualizzate nel menu a tendina
	CONSTRAINT ops_prg_rip_stati_wp_pk PRIMARY KEY (id),
	CONSTRAINT ops_prg_rip_stati_wp_unique UNIQUE (cd_stato)
);
COMMENT ON TABLE eplusop.ops_prg_rip_stati_wp IS 'E'' la tabella che censisce gli stati possibili dei work package';

-- Column comments

COMMENT ON COLUMN eplusop.ops_prg_rip_stati_wp.id IS 'E'' la PK tecnica del record';
COMMENT ON COLUMN eplusop.ops_prg_rip_stati_wp.cd_stato IS 'E'' il codice degli stati previsti per i work package';
COMMENT ON COLUMN eplusop.ops_prg_rip_stati_wp.db_descrizione IS 'E'' la descrizione dello stato visulaizzata nel menu a tendina';
COMMENT ON COLUMN eplusop.ops_prg_rip_stati_wp.ordinamento IS 'E'' l''ordinamento delle selezioni visualizzate nel menu a tendina';

INSERT INTO eplusop.ops_prg_rip_stati_wp
(id, cd_stato, db_descrizione, ordinamento)
VALUES('646aff99-14f6-401b-ba54-55db41bbe68f'::uuid, 'DA_AVVIARE', 'Da avviare', 1) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_prg_rip_stati_wp
(id, cd_stato, db_descrizione, ordinamento)
VALUES('4d3c9905-63b2-4d23-b77b-16e14a0063c3'::uuid, 'IN_CORSO', 'In corso', 2) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_prg_rip_stati_wp
(id, cd_stato, db_descrizione, ordinamento)
VALUES('b31624d0-1401-46c2-9154-991f4833cc90'::uuid, 'COMPLETATO', 'Completato', 3) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_prg_rip_stati_wp
(id, cd_stato, db_descrizione, ordinamento)
VALUES('65339375-8607-4572-b5a9-14b523fbbba8'::uuid, 'SOSPESO', 'Sospeso', 4) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_prg_rip_stati_wp
(id, cd_stato, db_descrizione, ordinamento)
VALUES('3687cc79-7948-4bae-b3b1-355eb5c98be4'::uuid, 'ANNULLATO', 'Annullato', 5) ON CONFLICT DO NOTHING;

/* TIPOLOGIA REPORT */
-- eplusop.ops_prg_rip_tipo_report definition

-- Drop table

-- DROP TABLE eplusop.ops_prg_rip_tipo_report;

CREATE TABLE IF NOT EXISTS eplusop.ops_prg_rip_tipo_report (
	id uuid NOT NULL, -- E' la pk tecnica del record
	cd_codice varchar(50) NOT NULL, -- E' il codice parlante del record
	dl_descrizione varchar(512) NOT NULL, -- E' la descrizione del report
	task_name varchar(50) NULL, -- E' il valore della colonna eu:omm_project:_tasks.task_name
	CONSTRAINT ops_prg_rip_tipo_report_pk PRIMARY KEY (id)
);
COMMENT ON TABLE eplusop.ops_prg_rip_tipo_report IS 'Censisce le tipologie di report previste da myerasmus';

-- Column comments

COMMENT ON COLUMN eplusop.ops_prg_rip_tipo_report.id IS 'E'' la pk tecnica del record';
COMMENT ON COLUMN eplusop.ops_prg_rip_tipo_report.cd_codice IS 'E'' il codice parlante del record';
COMMENT ON COLUMN eplusop.ops_prg_rip_tipo_report.dl_descrizione IS 'E'' la descrizione del report';
COMMENT ON COLUMN eplusop.ops_prg_rip_tipo_report.task_name IS 'E'' il valore della colonna eu:omm_project:_tasks.task_name';

INSERT INTO eplusop.ops_prg_rip_tipo_report
(id, cd_codice, dl_descrizione, task_name)
VALUES('00e075d0-980d-4371-9868-b3af737c9161'::uuid, 'PR_CHECK_ACC_PROGRESS_REPORT', 'Accreditation progress report', 'PR_CHECK_ACC_PROGRESS_REPORT') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_prg_rip_tipo_report
(id, cd_codice, dl_descrizione, task_name)
VALUES('a9ba7652-5e63-4682-83fe-1bbb6a469aa3'::uuid, 'PRE_CHECK_PERIODIC_REPORT', 'Periodic report', 'PRE_CHECK_PERIODIC_REPORT') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_prg_rip_tipo_report
(id, cd_codice, dl_descrizione, task_name)
VALUES('febdd8e3-a71f-4380-aecf-55f9ea44e023'::uuid, 'PRO_CHECK_PROGRESS_REPORT', 'Progress report', 'PRO_CHECK_PROGRESS_REPORT') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_prg_rip_tipo_report
(id, cd_codice, dl_descrizione, task_name)
VALUES('28e4301c-21b6-49ad-927d-92c2529b082a'::uuid, 'PR_RIP_SOLL_ULTIM_REPORT', 'Sollecito ultimatum report', 'PR_RIP_SOLL_ULTIM_REPORT') ON CONFLICT DO NOTHING;


/* REPORT INTERMEDI */
-- eplusop.ops_prg_rip_reports_intermedi definition

-- Drop table

-- DROP TABLE eplusop.ops_prg_rip_reports_intermedi;

CREATE TABLE IF NOT EXISTS eplusop.ops_prg_rip_reports_intermedi (
	cd_project_code varchar(50) NOT NULL, -- E' il codice del progetto di cui si descrive il report
	cd_stato_report varchar(3) NOT NULL, -- E' lo stato del report in myErasmus e può assumere i seguenti valori:¶'VAL' Valuatato¶'DV' da valutare¶'RIF' Rifiutato
	id_distinta uuid NULL, -- E' la FK alla distinta in cui è inserito il progetto/report
	cd_esito varchar(3) NULL, -- Indica l'esito della valutazioone del report. Può assumere i seguenti valori:¶'DV':Da valutare¶'POS': positivo¶'NEG': negativo
	ts_data_chiusura timestamp NULL, -- E' la data di chiusura della checklist (della valutazione del report) valorizzata dal sistema myErasmus come timestamp  al "salva e chiudi". Non presente in interfaccia
	id_doc_report uuid NULL, -- E' la fk al documento del report (solo per i periodic) che recuperiamo da PMM ed allegato alla distinta
	im_primo_finanziamento_speso_importo numeric(18, 2) NULL, -- Indica l'importo speso del primo finanziamento  inserito dall'officer An da interfaccia
	im_primo_finanziamento_speso_percentuale numeric(18, 2) NULL, -- Indica la percentuale relativa all'importo speso del primo finanziamento  inserito dall'officer An da interfaccia oppure calcolato dal sistema a seconda della tipologia del report (es. nella ka220 viene inserita manualemnte)
	im_secondo_finanziamento_richiesto_importo numeric(18, 2) NULL, -- Indica l'importo speso del secondo  finanziamento  inserito dall'officer An da interfaccia
	fl_richiesto_finanziamento_ulteriore varchar(3) NULL, -- Indica se c'è un ulteriore finanziamento. Inserito manualmente da interfaccia dall'utente officer AN. SOLO per KA171
	id_doc_checklist uuid NULL, -- E' la fk al documento generato per la checklist
	data_lavorazione timestamp NULL, -- E' la data di lavorazione del report intesa come data di ultimo aggiornamento del record inserita manualmente da interfaccia dall'utente. La data è prevalorizzata dal Sistema ma modificabile
	id_chk_ist uuid NOT NULL, -- Indica la FK alla checklist del report.
	fl_dismissione_accordo varchar(3) DEFAULT 'NO'::character varying NULL, -- Indica se, nel caso di variazione dell'assetto per cambio accreditamento, viene dismesso l'accordo precedentemente stipulato
	CONSTRAINT ops_prg_rip_reports_intermedi_check CHECK (((fl_richiesto_finanziamento_ulteriore)::text = ANY (ARRAY[('YES'::character varying)::text, ('NO'::character varying)::text]))),
	CONSTRAINT ops_prg_rip_reports_intermedi_esito_check CHECK (((cd_esito)::text = ANY (ARRAY[('DV'::character varying)::text, ('POS'::character varying)::text, ('NEG'::character varying)::text]))),
	CONSTRAINT ops_prg_rip_reports_intermedi_fl_dismissione_accordo CHECK (((fl_dismissione_accordo)::text = ANY (ARRAY[('YES'::character varying)::text, ('NO'::character varying)::text]))),
	CONSTRAINT ops_prg_rip_reports_intermedi_pk PRIMARY KEY (id_chk_ist),
	CONSTRAINT ops_prg_rip_reports_intermedi_stato_check CHECK (((cd_stato_report)::text = ANY (ARRAY[('VAL'::character varying)::text, ('DV'::character varying)::text, ('RIF'::character varying)::text])))
);
COMMENT ON TABLE eplusop.ops_prg_rip_reports_intermedi IS 'E'' la tabella che censisce i dati  dei Report sulla base della lettura della tabella eu_pmm_project_task  che indica la prsenza di un determinato report. Dalla tabella eu_datasheet si ricavano le informazioni relative agli importi della sezione del budget';

-- Column comments

COMMENT ON COLUMN eplusop.ops_prg_rip_reports_intermedi.cd_project_code IS 'E'' il codice del progetto di cui si descrive il report';
COMMENT ON COLUMN eplusop.ops_prg_rip_reports_intermedi.cd_stato_report IS 'E'' lo stato del report in myErasmus e può assumere i seguenti valori:
''VAL'' Valuatato
''DV'' da valutare
''RIF'' Rifiutato';
COMMENT ON COLUMN eplusop.ops_prg_rip_reports_intermedi.id_distinta IS 'E'' la FK alla distinta in cui è inserito il progetto/report';
COMMENT ON COLUMN eplusop.ops_prg_rip_reports_intermedi.cd_esito IS 'Indica l''esito della valutazioone del report. Può assumere i seguenti valori:
''DV'':Da valutare
''POS'': positivo
''NEG'': negativo';
COMMENT ON COLUMN eplusop.ops_prg_rip_reports_intermedi.ts_data_chiusura IS 'E'' la data di chiusura della checklist (della valutazione del report) valorizzata dal sistema myErasmus come timestamp  al "salva e chiudi". Non presente in interfaccia';
COMMENT ON COLUMN eplusop.ops_prg_rip_reports_intermedi.id_doc_report IS 'E'' la fk al documento del report (solo per i periodic) che recuperiamo da PMM ed allegato alla distinta';
COMMENT ON COLUMN eplusop.ops_prg_rip_reports_intermedi.im_primo_finanziamento_speso_importo IS 'Indica l''importo speso del primo finanziamento  inserito dall''officer An da interfaccia';
COMMENT ON COLUMN eplusop.ops_prg_rip_reports_intermedi.im_primo_finanziamento_speso_percentuale IS 'Indica la percentuale relativa all''importo speso del primo finanziamento  inserito dall''officer An da interfaccia oppure calcolato dal sistema a seconda della tipologia del report (es. nella ka220 viene inserita manualemnte)';
COMMENT ON COLUMN eplusop.ops_prg_rip_reports_intermedi.im_secondo_finanziamento_richiesto_importo IS 'Indica l''importo speso del secondo  finanziamento  inserito dall''officer An da interfaccia';
COMMENT ON COLUMN eplusop.ops_prg_rip_reports_intermedi.fl_richiesto_finanziamento_ulteriore IS 'Indica se c''è un ulteriore finanziamento. Inserito manualmente da interfaccia dall''utente officer AN. SOLO per KA171';
COMMENT ON COLUMN eplusop.ops_prg_rip_reports_intermedi.id_doc_checklist IS 'E'' la fk al documento generato per la checklist';
COMMENT ON COLUMN eplusop.ops_prg_rip_reports_intermedi.data_lavorazione IS 'E'' la data di lavorazione del report intesa come data di ultimo aggiornamento del record inserita manualmente da interfaccia dall''utente. La data è prevalorizzata dal Sistema ma modificabile';
COMMENT ON COLUMN eplusop.ops_prg_rip_reports_intermedi.id_chk_ist IS 'Indica la FK alla checklist del report.';
COMMENT ON COLUMN eplusop.ops_prg_rip_reports_intermedi.fl_dismissione_accordo IS 'Indica se, nel caso di variazione dell''assetto per cambio accreditamento, viene dismesso l''accordo precedentemente stipulato';


-- eplusop.ops_prg_rip_reports_intermedi foreign keys

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_rip_chk_ist' AND conrelid = 'eplusop.ops_prg_rip_reports_intermedi'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_rip_reports_intermedi ADD CONSTRAINT fk_rip_chk_ist FOREIGN KEY (id_chk_ist) REFERENCES eplusop.ops_chk_ist(id) ON DELETE CASCADE;$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_rip_reports_intermedi_ops_ist_doc_registro_documenti_fk' AND conrelid = 'eplusop.ops_prg_rip_reports_intermedi'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_rip_reports_intermedi ADD CONSTRAINT ops_prg_rip_reports_intermedi_ops_ist_doc_registro_documenti_fk FOREIGN KEY (id_doc_report) REFERENCES eplusop.ops_ist_doc_registro_documenti(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_rip_reports_intermedi_ops_prg_rip_distinte_fk' AND conrelid = 'eplusop.ops_prg_rip_reports_intermedi'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_rip_reports_intermedi ADD CONSTRAINT ops_prg_rip_reports_intermedi_ops_prg_rip_distinte_fk FOREIGN KEY (id_distinta) REFERENCES eplusop.ops_prg_rip_distinte(id);$ddl$;
    END IF;
END
$release$;

/* WP REPORT */
-- eplusop.ops_prg_rip_work_packages definition

-- Drop table

-- DROP TABLE eplusop.ops_prg_rip_work_packages;

CREATE TABLE IF NOT EXISTS eplusop.ops_prg_rip_work_packages (
	id uuid NOT NULL, -- E' la PK tecnica del record
	nr_numero_wp int4 NOT NULL, -- Indica il numero del wp
	id_stato_wp uuid NOT NULL, -- E' la fk allo stato del wp
	id_report_intermedio uuid NULL, -- E' la fk al documento del report
	titolo varchar(500) NOT NULL, -- E' il titolo del wp
	CONSTRAINT ops_prg_rip_work_packages_pk PRIMARY KEY (id)
);
COMMENT ON TABLE eplusop.ops_prg_rip_work_packages IS 'Tabella che istanzia i work package recuperati da PMM e creati in myErasmus. I dati possono essere modificati /inseirutu di nuovi/ cancellati da interfaccia myErasmus a cura dell''officer An';

-- Column comments

COMMENT ON COLUMN eplusop.ops_prg_rip_work_packages.id IS 'E'' la PK tecnica del record';
COMMENT ON COLUMN eplusop.ops_prg_rip_work_packages.nr_numero_wp IS 'Indica il numero del wp';
COMMENT ON COLUMN eplusop.ops_prg_rip_work_packages.id_stato_wp IS 'E'' la fk allo stato del wp';
COMMENT ON COLUMN eplusop.ops_prg_rip_work_packages.id_report_intermedio IS 'E'' la fk al documento del report';
COMMENT ON COLUMN eplusop.ops_prg_rip_work_packages.titolo IS 'E'' il titolo del wp';


-- eplusop.ops_prg_rip_work_packages foreign keys

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_rip_work_packages_ops_prg_rip_reports_intermedi_fk' AND conrelid = 'eplusop.ops_prg_rip_work_packages'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_rip_work_packages ADD CONSTRAINT ops_prg_rip_work_packages_ops_prg_rip_reports_intermedi_fk FOREIGN KEY (id_report_intermedio) REFERENCES eplusop.ops_prg_rip_reports_intermedi(id_chk_ist);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_rip_work_packages_ops_prg_rip_stati_wp_fk' AND conrelid = 'eplusop.ops_prg_rip_work_packages'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_rip_work_packages ADD CONSTRAINT ops_prg_rip_work_packages_ops_prg_rip_stati_wp_fk FOREIGN KEY (id_stato_wp) REFERENCES eplusop.ops_prg_rip_stati_wp(id);$ddl$;
    END IF;
END
$release$;

/* NUOVO TIPO ENTITA DOCUMENTO */
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_ist_doc_registro_documenti_tp_entita_ck' AND conrelid = 'eplusop.ops_ist_doc_registro_documenti'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_ist_doc_registro_documenti ADD CONSTRAINT ops_ist_doc_registro_documenti_tp_entita_ck CHECK (((tp_entita)::text = ANY ((ARRAY['REGISTRO_CANDIDATURE'::character varying, 'ALLEGATI_RICHIESTA'::character varying, 'DOCUMENTI_PROGETTO'::character varying, 'REGISTRO_ANOMALIE'::character varying, 'DOCUMENTI_GAD'::character varying, 'ALLEGATI_MODELLI'::character varying, 'ALLEGATI_ACCORDI'::character varying, 'DECRETI'::character varying, 'REGISTRO_EMENDAMENTI'::character varying, 'REGISTRO_REPORT_INTERMEDI'::character varying])::text[])));$ddl$;
    END IF;
END
$release$;

/* TABELLA ops_chk_mtd_tipo AGGIUNTA COLONNA task_name */
--ALTER TABLE eplusop.ops_chk_mtd_tipo ADD task_name varchar(50) NULL;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_chk_mtd_tipo_tp_ck' AND conrelid = 'eplusop.ops_chk_mtd_tipo'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_mtd_tipo ADD CONSTRAINT ops_chk_mtd_tipo_tp_ck CHECK (((tp_tipo)::text = ANY ((ARRAY['EMENDAMENTO'::character varying, 'CHECKLIST'::character varying, 'RIP'::character varying])::text[])));$ddl$;
    END IF;
END
$release$;

/* TABELLA ops_chk_mtd_campo COLONNA dl_print_label */
ALTER TABLE eplusop.ops_chk_mtd_campo ALTER COLUMN dl_print_label TYPE varchar(2000) USING dl_print_label::varchar(2000);

/* TABELLA ops_chk_mtd_stato CONSTRAINT ops_chk_mtd_stato_tp_ck */ 
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_chk_mtd_stato_tp_ck' AND conrelid = 'eplusop.ops_chk_mtd_stato'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_mtd_stato ADD CONSTRAINT ops_chk_mtd_stato_tp_ck CHECK (((tp_tipo IS NULL) OR ((tp_tipo)::text = ANY ((ARRAY['EMENDAMENTO'::character varying, 'CHECKLIST'::character varying, 'RIP'::character varying])::text[]))));$ddl$;
    END IF;
END
$release$;

/* NUOVO STATO ACCORDO DISMESSO */
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_cnt_accordi_convenzioni_stato_ck' AND conrelid = 'eplusop.ops_prg_cnt_accordi_convenzioni'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_cnt_accordi_convenzioni ADD CONSTRAINT ops_prg_cnt_accordi_convenzioni_stato_ck CHECK (((cd_stato)::text = ANY ((ARRAY['GEN'::character varying, 'PUB'::character varying, 'CFE'::character varying, 'RES'::character varying, 'INV'::character varying, 'CON'::character varying, 'RIA'::character varying, 'ERR'::character varying, 'QUE'::character varying, 'PRO'::character varying, 'DIS'::character varying])::text[])));$ddl$;
    END IF;
END
$release$;

/* Tabella giudizi report */
-- eplusop.ops_prg_rip_giudizio definition

-- Drop table

-- DROP TABLE eplusop.ops_prg_rip_giudizio;

CREATE TABLE IF NOT EXISTS eplusop.ops_prg_rip_giudizio (
	id uuid NOT NULL, -- E' la PK tecnica del record
	cd_giudizio varchar(10) NOT NULL, -- Codice univoco identificativo del giudizio
	db_label varchar(50) NOT NULL, -- E' la descrizione breve inserita nel menu a tendina di selezione e nelle mail di notifica  e nei documenti
	db_descrizione varchar(1000) NOT NULL, -- E' la descrizione estesa di specifica della laber
	db_ordinamento int4 NULL, -- E'  l'ordinamento in elenco nella menu a tendina di selezione
	CONSTRAINT ops_prg_rip_giudizio_pk PRIMARY KEY (id),
	CONSTRAINT ops_prg_rip_giudizio_unique UNIQUE (cd_giudizio)
);
COMMENT ON TABLE eplusop.ops_prg_rip_giudizio IS 'E'' la tabella di decodifica dei giudizi espressi nella valutazione del report';

-- Column comments

COMMENT ON COLUMN eplusop.ops_prg_rip_giudizio.id IS 'E'' la PK tecnica del record';
COMMENT ON COLUMN eplusop.ops_prg_rip_giudizio.cd_giudizio IS 'Codice univoco identificativo del giudizio';
COMMENT ON COLUMN eplusop.ops_prg_rip_giudizio.db_label IS 'E'' la descrizione breve inserita nel menu a tendina di selezione e nelle mail di notifica  e nei documenti';
COMMENT ON COLUMN eplusop.ops_prg_rip_giudizio.db_descrizione IS 'E'' la descrizione estesa di specifica della laber';
COMMENT ON COLUMN eplusop.ops_prg_rip_giudizio.db_ordinamento IS 'E''  l''ordinamento in elenco nella menu a tendina di selezione';
