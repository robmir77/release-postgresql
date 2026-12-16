-- ============================================================
-- RELEASE EPLUSOP - SCRIPT UNICO PER DBEAVER
-- Target PostgreSQL 12.4
-- Candidato iniziale: include DDL Emendamenti/Report, alter incrementali,
-- rotta backend e verifiche. Testare sulla replica Docker.
-- Non contiene i DML storici di configurazione ancora in consolidamento.
-- ============================================================

BEGIN;


-- ============================================================
-- SEZIONE 1: release/99_verifiche/01_preflight_postgresql_12.sql
-- ============================================================

-- ============================================================
-- PRE-FLIGHT DEL RILASCIO EPLUSOP
-- Compatibile con PostgreSQL 12.4
-- Solo lettura: non modifica lo schema né i dati.
-- ============================================================

DO $$
DECLARE
    v_version_num integer;
    v_missing text;
BEGIN
    v_version_num := current_setting('server_version_num')::integer;

    IF v_version_num < 120000 OR v_version_num >= 130000 THEN
        RAISE EXCEPTION
            'Versione PostgreSQL non supportata: %. Attesa la serie 12.x.',
            current_setting('server_version');
    END IF;

    IF NOT EXISTS (
        SELECT 1
        FROM information_schema.schemata
        WHERE schema_name = 'eplusop'
    ) THEN
        RAISE EXCEPTION 'Schema eplusop non presente nel database corrente.';
    END IF;

    SELECT string_agg(t.table_name, ', ' ORDER BY t.table_name)
      INTO v_missing
      FROM (VALUES
        ('rol_mtd_pfl_routes'),
        ('ops_chk_mtd_tipo'),
        ('ops_chk_mtd_gruppo'),
        ('ops_chk_mtd_sezione'),
        ('ops_chk_mtd_campo'),
        ('ops_chk_mtd_campo_rule'),
        ('ops_chk_mtd_stato'),
        ('ops_chk_ist'),
        ('ops_chk_ist_stato'),
        ('ops_chk_ist_valore'),
        ('ops_chk_ist_checklist'),
        ('ops_chk_mtd_workflow'),
        ('ops_chk_mtd_sezione_allegato'),
        ('ops_chk_ist_allegato'),
        ('ops_chk_cfg_abilitazioni_sezione'),
        ('ops_chk_ist_propagazione'),
        ('ops_chk_cfg_tipo_sezione'),
        ('ops_chk_cfg_variazione_sezione'),
        ('ops_prg_rip_cfg_reports_intermedi'),
        ('ops_prg_rip_distinte'),
        ('ops_prg_rip_reports_intermedi')
      ) AS t(table_name)
     WHERE NOT EXISTS (
        SELECT 1
          FROM information_schema.tables x
         WHERE x.table_schema = 'eplusop'
           AND x.table_name = t.table_name
           AND x.table_type = 'BASE TABLE'
     );

    IF v_missing IS NOT NULL THEN
        RAISE WARNING 'Tabelle attese non trovate: %', v_missing;
    ELSE
        RAISE NOTICE 'Pre-flight: tabelle principali presenti.';
    END IF;

    RAISE NOTICE 'Pre-flight completato. Database: %, PostgreSQL: %.',
        current_database(), current_setting('server_version');
END
$$;


-- ============================================================
-- SEZIONE 2: release/01_ddl/01_emendamenti.sql
-- ============================================================

-- ============================================================
-- RELEASE CANDIDATE - DDL EMENDAMENTI
-- PostgreSQL 12.4. Nessun DROP TABLE/CONSTRAINT.
-- Tabelle e indici esistenti non vengono ricreati.
-- Verificare su Docker prima del rilascio.
-- ============================================================

--DROP TRIGGER IF exists trg_ops_chk_ist_stato_audit ON eplusop.ops_chk_ist;


-- eplusop.ops_chk_mtd_tipo definition

-- Drop table

-- DROP TABLE eplusop.ops_chk_mtd_tipo;

CREATE TABLE IF NOT EXISTS eplusop.ops_chk_mtd_tipo (
	id uuid NOT NULL,
	cd_tipo varchar(50) NOT NULL, -- Codice tecnico univoco del tipo
	dl_descrizione varchar(200) NOT NULL, -- Descrizione leggibile del tipo
	tp_tipo varchar(30) NOT NULL, -- Tipo logico della struttura: EMENDAMENTO, CHECKLIST
	fl_richiede_allegati_destinatario varchar(3) DEFAULT 'NO'::character varying NOT NULL, -- Indica se sono richiesti allegati dal destinatario
	fl_richiede_protocollo varchar(3) DEFAULT 'NO'::character varying NOT NULL, -- Indica se è richiesta protocollazione
	fl_minor_change varchar(3) DEFAULT 'NO'::character varying NOT NULL, -- Indica se la variazione è minor change
	fl_richiede_emendamento varchar(3) DEFAULT 'YES'::character varying NOT NULL, -- Valido solo per tp_tipo = EMENDAMENTO
	tp_invio_tipo_mail varchar(50) NULL, -- Tipo invio mail (PEC/PEO/NESSUNA)
	id_tipo_doc_principale uuid NULL, -- Tipo documento principale associato al tipo (es. documento base richiesto per checklist/emendamento).
	id_oggetto uuid NULL,
	id_route uuid NULL,
	nr_ordine_visualizzazione int4 NULL, -- Ordine di visualizzazione FE
	fl_disabilitato varchar(3) DEFAULT 'NO'::character varying NOT NULL, -- Flag di disabilitazione
	ts_disabilitato timestamp NULL, -- Timestamp di disabilitazione
	CONSTRAINT ops_chk_mtd_tipo_cd_uk UNIQUE (cd_tipo),
	CONSTRAINT ops_chk_mtd_tipo_emendamento_ck CHECK ((((tp_tipo)::text = 'EMENDAMENTO'::text) OR ((fl_richiede_emendamento)::text = 'NO'::text))),
	CONSTRAINT ops_chk_mtd_tipo_fl_ck CHECK ((((fl_richiede_allegati_destinatario)::text = ANY ((ARRAY['YES'::character varying, 'NO'::character varying])::text[])) AND ((fl_richiede_protocollo)::text = ANY ((ARRAY['YES'::character varying, 'NO'::character varying])::text[])) AND ((fl_minor_change)::text = ANY ((ARRAY['YES'::character varying, 'NO'::character varying])::text[])) AND ((fl_richiede_emendamento)::text = ANY ((ARRAY['YES'::character varying, 'NO'::character varying])::text[])) AND ((fl_disabilitato)::text = ANY ((ARRAY['YES'::character varying, 'NO'::character varying])::text[])))),
	CONSTRAINT ops_chk_mtd_tipo_mail_ck CHECK (((tp_invio_tipo_mail IS NULL) OR ((tp_invio_tipo_mail)::text = ANY ((ARRAY['PEC'::character varying, 'PEO'::character varying, 'NESSUNA'::character varying])::text[])))),
	CONSTRAINT ops_chk_mtd_tipo_pk PRIMARY KEY (id),
	CONSTRAINT ops_chk_mtd_tipo_tp_ck CHECK (((tp_tipo)::text = ANY ((ARRAY['EMENDAMENTO'::character varying, 'CHECKLIST'::character varying])::text[])))
);
CREATE INDEX IF NOT EXISTS ops_chk_tipo_tipo_doc_principale_idx ON eplusop.ops_chk_mtd_tipo USING btree (id_tipo_doc_principale);
COMMENT ON TABLE eplusop.ops_chk_mtd_tipo IS 'Definisce il tipo di struttura dinamica (emendamento, checklist), con attributi comuni e specifici per dominio.';

-- Column comments

COMMENT ON COLUMN eplusop.ops_chk_mtd_tipo.cd_tipo IS 'Codice tecnico univoco del tipo';
COMMENT ON COLUMN eplusop.ops_chk_mtd_tipo.dl_descrizione IS 'Descrizione leggibile del tipo';
COMMENT ON COLUMN eplusop.ops_chk_mtd_tipo.tp_tipo IS 'Tipo logico della struttura: EMENDAMENTO, CHECKLIST';
COMMENT ON COLUMN eplusop.ops_chk_mtd_tipo.fl_richiede_allegati_destinatario IS 'Indica se sono richiesti allegati dal destinatario';
COMMENT ON COLUMN eplusop.ops_chk_mtd_tipo.fl_richiede_protocollo IS 'Indica se è richiesta protocollazione';
COMMENT ON COLUMN eplusop.ops_chk_mtd_tipo.fl_minor_change IS 'Indica se la variazione è minor change';
COMMENT ON COLUMN eplusop.ops_chk_mtd_tipo.fl_richiede_emendamento IS 'Valido solo per tp_tipo = EMENDAMENTO';
COMMENT ON COLUMN eplusop.ops_chk_mtd_tipo.tp_invio_tipo_mail IS 'Tipo invio mail (PEC/PEO/NESSUNA)';
COMMENT ON COLUMN eplusop.ops_chk_mtd_tipo.id_tipo_doc_principale IS 'Tipo documento principale associato al tipo (es. documento base richiesto per checklist/emendamento).';
COMMENT ON COLUMN eplusop.ops_chk_mtd_tipo.nr_ordine_visualizzazione IS 'Ordine di visualizzazione FE';
COMMENT ON COLUMN eplusop.ops_chk_mtd_tipo.fl_disabilitato IS 'Flag di disabilitazione';
COMMENT ON COLUMN eplusop.ops_chk_mtd_tipo.ts_disabilitato IS 'Timestamp di disabilitazione';


-- eplusop.ops_chk_mtd_tipo foreign keys

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_ops_chk_tipo_tipo_doc_principale' AND conrelid = 'eplusop.ops_chk_mtd_tipo'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_mtd_tipo ADD CONSTRAINT fk_ops_chk_tipo_tipo_doc_principale FOREIGN KEY (id_tipo_doc_principale) REFERENCES eplusop.apl_mtd_doc_tipi_documento(id);$ddl$;
    END IF;
END
$release$;

-------------------------------------------

CREATE TABLE IF NOT EXISTS eplusop.ops_chk_mtd_gruppo (

    id uuid NOT NULL,

    cd_gruppo varchar(50) NOT NULL,
    dl_gruppo varchar(255) NOT NULL,
    nt_html_info text NULL,

    fl_propagabile_multi_progetto varchar(3) DEFAULT 'NO' NOT NULL,

    yr_call int4 NULL,
    cd_round varchar(3) NULL,
    cd_settore varchar(3) NULL,
    cd_ka varchar(5) NULL,

    nr_ordine int4 NOT NULL,
    fl_attiva varchar(3) DEFAULT 'YES' NOT NULL,

    dt_inizio_validita timestamp DEFAULT now() NOT NULL,
    dt_fine_validita timestamp NULL,

    id_tipo uuid NULL,

    CONSTRAINT ops_chk_mtd_gruppo_pk PRIMARY KEY (id),
    CONSTRAINT ops_chk_mtd_gruppo_cd_uk UNIQUE (cd_gruppo),

    CONSTRAINT ops_chk_mtd_gruppo_fl_ck CHECK (
        fl_attiva IN ('YES','NO')
        AND fl_propagabile_multi_progetto IN ('YES','NO')
    ),

    CONSTRAINT ops_chk_mtd_gruppo_validita_ck CHECK (
        dt_fine_validita IS NULL
        OR dt_fine_validita >= dt_inizio_validita
    )
);

CREATE INDEX IF NOT EXISTS ops_chk_mtd_gruppo_ambito_idx
    ON eplusop.ops_chk_mtd_gruppo (yr_call, cd_round, cd_settore, cd_ka);

CREATE INDEX IF NOT EXISTS ops_chk_mtd_gruppo_attive_ord_idx
    ON eplusop.ops_chk_mtd_gruppo (fl_attiva, nr_ordine);

CREATE INDEX IF NOT EXISTS ops_chk_mtd_gruppo_prop_idx
    ON eplusop.ops_chk_mtd_gruppo (fl_propagabile_multi_progetto)
    WHERE fl_attiva = 'YES';

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_ops_chk_mtd_gruppo_tipo' AND conrelid = 'eplusop.ops_chk_mtd_gruppo'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_mtd_gruppo ADD CONSTRAINT fk_ops_chk_mtd_gruppo_tipo FOREIGN KEY (id_tipo)
REFERENCES eplusop.ops_chk_mtd_tipo(id);$ddl$;
    END IF;
END
$release$;

COMMENT ON TABLE eplusop.ops_chk_mtd_gruppo
IS 'Categorie di variazione/checklist con ambito applicativo e regole di propagazione.';

COMMENT ON COLUMN eplusop.ops_chk_mtd_gruppo.cd_gruppo IS 'Codice tecnico univoco della categoria';
COMMENT ON COLUMN eplusop.ops_chk_mtd_gruppo.dl_gruppo IS 'Descrizione leggibile della categoria';
COMMENT ON COLUMN eplusop.ops_chk_mtd_gruppo.nt_html_info IS 'Contenuto informativo HTML per FE';
COMMENT ON COLUMN eplusop.ops_chk_mtd_gruppo.fl_propagabile_multi_progetto IS 'Abilita propagazione multi progetto';
COMMENT ON COLUMN eplusop.ops_chk_mtd_gruppo.yr_call IS 'Anno di call';
COMMENT ON COLUMN eplusop.ops_chk_mtd_gruppo.cd_round IS 'Round applicativo';
COMMENT ON COLUMN eplusop.ops_chk_mtd_gruppo.cd_settore IS 'Settore applicativo';
COMMENT ON COLUMN eplusop.ops_chk_mtd_gruppo.cd_ka IS 'Key Action';
COMMENT ON COLUMN eplusop.ops_chk_mtd_gruppo.nr_ordine IS 'Ordine visualizzazione';
COMMENT ON COLUMN eplusop.ops_chk_mtd_gruppo.fl_attiva IS 'Categoria attiva';
COMMENT ON COLUMN eplusop.ops_chk_mtd_gruppo.id_tipo IS 'Tipo associato (FK ops_chk_mtd_tipo)';

-------------------------------------------

-- eplusop.ops_chk_mtd_sezione definition

-- Drop table

-- DROP TABLE eplusop.ops_chk_mtd_sezione;

CREATE TABLE IF NOT EXISTS eplusop.ops_chk_mtd_sezione (
	id uuid DEFAULT gen_random_uuid() NOT NULL, -- Identificativo univoco della sezione (UUID)
	id_gruppo uuid NOT NULL, -- Riferimento al gruppo di appartenenza della sezione
	cd_sezione varchar(50) NOT NULL, -- Codice funzionale univoco della sezione
	dl_descrizione varchar(200) NOT NULL, -- Descrizione leggibile della sezione
	nr_ordine int4 NOT NULL, -- Ordine visualizzazione
	fl_attiva varchar(3) DEFAULT 'YES'::character varying NOT NULL, -- YES/NO: indica se la sezione è attiva
	fl_minor_change varchar(3) DEFAULT 'NO'::character varying NOT NULL, -- YES/NO: indica se la sezione rappresenta una minor change
	fl_richiede_emendamento varchar(3) DEFAULT 'YES'::character varying NOT NULL, -- YES/NO: indica se la sezione richiede emendamento formale
	nt_note text NULL, -- Note descrittive o operative sulla sezione
	dt_inizio_validita timestamp DEFAULT now() NOT NULL, -- Data di inizio validità della sezione
	dt_fine_validita timestamp NULL, -- Data di fine validità della sezione
	ts_disabilitazione timestamp NULL, -- Timestamp di disabilitazione logica
	fl_duplicabile varchar(3) DEFAULT 'NO'::character varying NOT NULL, -- YES/NO: indica se la sezione è duplicabile
	CONSTRAINT ops_chk_mtd_sezione_cd_uk UNIQUE (cd_sezione),
	CONSTRAINT ops_chk_mtd_sezione_fl_attiva_ck CHECK (((fl_attiva)::text = ANY ((ARRAY['YES'::character varying, 'NO'::character varying])::text[]))),
	CONSTRAINT ops_chk_mtd_sezione_fl_dup_ck CHECK (((fl_duplicabile)::text = ANY (ARRAY[('YES'::character varying)::text, ('NO'::character varying)::text]))),
	CONSTRAINT ops_chk_mtd_sezione_fl_em_ck CHECK (((fl_richiede_emendamento)::text = ANY ((ARRAY['YES'::character varying, 'NO'::character varying])::text[]))),
	CONSTRAINT ops_chk_mtd_sezione_fl_minor_ck CHECK (((fl_minor_change)::text = ANY ((ARRAY['YES'::character varying, 'NO'::character varying])::text[]))),
	CONSTRAINT ops_chk_mtd_sezione_pk PRIMARY KEY (id),
	CONSTRAINT ops_chk_mtd_sezione_validita_ck CHECK (((dt_fine_validita IS NULL) OR (dt_fine_validita >= dt_inizio_validita)))
);
CREATE INDEX IF NOT EXISTS ops_chk_mtd_sezione_attive_ord_idx ON eplusop.ops_chk_mtd_sezione USING btree (fl_attiva, nr_ordine);
CREATE INDEX IF NOT EXISTS ops_chk_mtd_sezione_fl_attiva_idx ON eplusop.ops_chk_mtd_sezione USING btree (fl_attiva);
CREATE INDEX IF NOT EXISTS ops_chk_mtd_sezione_fl_minor_change_idx ON eplusop.ops_chk_mtd_sezione USING btree (fl_minor_change);
CREATE INDEX IF NOT EXISTS ops_chk_mtd_sezione_gruppo_idx ON eplusop.ops_chk_mtd_sezione USING btree (id_gruppo);
COMMENT ON TABLE eplusop.ops_chk_mtd_sezione IS 'Definisce le sezioni (variazioni) appartenenti a un gruppo di checklist/emendamento. Ogni sezione governa campi, allegati e regole di istruttoria.';

-- Column comments

COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione.id IS 'Identificativo univoco della sezione (UUID)';
COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione.id_gruppo IS 'Riferimento al gruppo di appartenenza della sezione';
COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione.cd_sezione IS 'Codice funzionale univoco della sezione';
COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione.dl_descrizione IS 'Descrizione leggibile della sezione';
COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione.nr_ordine IS 'Ordine visualizzazione';
COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione.fl_attiva IS 'YES/NO: indica se la sezione è attiva';
COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione.fl_minor_change IS 'YES/NO: indica se la sezione rappresenta una minor change';
COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione.fl_richiede_emendamento IS 'YES/NO: indica se la sezione richiede emendamento formale';
COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione.nt_note IS 'Note descrittive o operative sulla sezione';
COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione.dt_inizio_validita IS 'Data di inizio validità della sezione';
COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione.dt_fine_validita IS 'Data di fine validità della sezione';
COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione.ts_disabilitazione IS 'Timestamp di disabilitazione logica';
COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione.fl_duplicabile IS 'YES/NO: indica se la sezione è duplicabile';


-- eplusop.ops_chk_mtd_sezione foreign keys

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_ops_chk_mtd_sezione_gruppo' AND conrelid = 'eplusop.ops_chk_mtd_sezione'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_mtd_sezione ADD CONSTRAINT fk_ops_chk_mtd_sezione_gruppo FOREIGN KEY (id_gruppo) REFERENCES eplusop.ops_chk_mtd_gruppo(id);$ddl$;
    END IF;
END
$release$;
-------------------------------------------

-- eplusop.ops_chk_mtd_campo definition

-- Drop table

-- DROP TABLE eplusop.ops_chk_mtd_campo;

CREATE TABLE IF NOT EXISTS eplusop.ops_chk_mtd_campo (
	id uuid DEFAULT gen_random_uuid() NOT NULL, -- Identificativo univoco del campo metadato
	id_sezione uuid NOT NULL, -- Sezione di appartenenza
	cd_campo varchar(50) NOT NULL, -- Codice logico del campo (univoco nella sezione)
	dl_label varchar(255) NOT NULL,
	dl_print_label varchar(255) NULL,
	tp_dato varchar(20) NOT NULL, -- Tipo dato del campo: TEXT, BOOLEAN, DATE, NUMBER, DECIMAL, SELECT_QUERY
	fl_obbligatorio varchar(3) DEFAULT 'NO'::character varying NOT NULL, -- YES/NO: campo obbligatorio
	nr_ordine int4 NOT NULL, -- Ordine di visualizzazione nella sezione
	ds_query_sql text NULL, -- Query SQL per popolare valori selezionabili (SELECT_QUERY)
	ds_value_query_sql text NULL, -- Query SQL per recuperare valore iniziale del campo
	vl_default text NULL, -- Valore di default del campo
	vl_regex varchar(500) NULL, -- Espressione regolare per validazione
	ds_error_message varchar(255) NULL, -- Messaggio di errore in caso di validazione fallita
	fl_attivo varchar(3) DEFAULT 'YES'::character varying NOT NULL, -- YES/NO: campo attivo
	dt_inizio_validita timestamp DEFAULT now() NOT NULL, -- Data inizio validità del campo
	dt_fine_validita timestamp NULL, -- Data fine validità del campo
	fl_richiesta_integrazione varchar(3) DEFAULT 'NO'::character varying NOT NULL, -- Flag richiesta di integrazione (YES/NO)
	id_richiesta_integrazione uuid NULL, -- Riferimento alla tipologia di richiesta di integrazione (ops_pic_cfg_tipo_richieste)
	fl_da_confermare varchar(3) DEFAULT 'NO'::character varying NOT NULL, -- YES/NO: indica se il campo deve essere confermato esplicitamente
	CONSTRAINT ops_chk_mtd_campo_fl_attivo_ck CHECK (((fl_attivo)::text = ANY ((ARRAY['YES'::character varying, 'NO'::character varying])::text[]))),
	CONSTRAINT ops_chk_mtd_campo_fl_da_conf_ck CHECK (((fl_da_confermare)::text = ANY (ARRAY[('YES'::character varying)::text, ('NO'::character varying)::text]))),
	CONSTRAINT ops_chk_mtd_campo_fl_obbl_ck CHECK (((fl_obbligatorio)::text = ANY ((ARRAY['YES'::character varying, 'NO'::character varying])::text[]))),
	CONSTRAINT ops_chk_mtd_campo_fl_rich_int_ck CHECK (((fl_richiesta_integrazione)::text = ANY ((ARRAY['YES'::character varying, 'NO'::character varying])::text[]))),
	CONSTRAINT ops_chk_mtd_campo_pk PRIMARY KEY (id),
	CONSTRAINT ops_chk_mtd_campo_tp_dato_ck CHECK (((tp_dato)::text = ANY (ARRAY[('TEXT'::character varying)::text, ('BOOLEAN'::character varying)::text, ('DATE'::character varying)::text, ('NUMBER'::character varying)::text, ('DECIMAL'::character varying)::text, ('SELECT_QUERY'::character varying)::text, ('HIDDEN_TEXT'::character varying)::text]))),
	CONSTRAINT ops_chk_mtd_campo_uk UNIQUE (id_sezione, cd_campo),
	CONSTRAINT ops_chk_mtd_campo_validita_ck CHECK (((dt_fine_validita IS NULL) OR (dt_fine_validita >= dt_inizio_validita)))
);
CREATE INDEX IF NOT EXISTS ops_chk_mtd_campo_attivo_idx ON eplusop.ops_chk_mtd_campo USING btree (fl_attivo);
CREATE INDEX IF NOT EXISTS ops_chk_mtd_campo_obbl_idx ON eplusop.ops_chk_mtd_campo USING btree (fl_obbligatorio);
CREATE INDEX IF NOT EXISTS ops_chk_mtd_campo_ordine_idx ON eplusop.ops_chk_mtd_campo USING btree (id_sezione, nr_ordine);
CREATE INDEX IF NOT EXISTS ops_chk_mtd_campo_rich_int_idx ON eplusop.ops_chk_mtd_campo USING btree (id_richiesta_integrazione);
CREATE INDEX IF NOT EXISTS ops_chk_mtd_campo_sezione_idx ON eplusop.ops_chk_mtd_campo USING btree (id_sezione);
COMMENT ON TABLE eplusop.ops_chk_mtd_campo IS 'Metadati dei campi associati alle sezioni di checklist/emendamento. Unifica campi e checklist item.';

-- Column comments

COMMENT ON COLUMN eplusop.ops_chk_mtd_campo.id IS 'Identificativo univoco del campo metadato';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo.id_sezione IS 'Sezione di appartenenza';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo.cd_campo IS 'Codice logico del campo (univoco nella sezione)';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo.tp_dato IS 'Tipo dato del campo: TEXT, BOOLEAN, DATE, NUMBER, DECIMAL, SELECT_QUERY';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo.fl_obbligatorio IS 'YES/NO: campo obbligatorio';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo.nr_ordine IS 'Ordine di visualizzazione nella sezione';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo.ds_query_sql IS 'Query SQL per popolare valori selezionabili (SELECT_QUERY)';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo.ds_value_query_sql IS 'Query SQL per recuperare valore iniziale del campo';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo.vl_default IS 'Valore di default del campo';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo.vl_regex IS 'Espressione regolare per validazione';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo.ds_error_message IS 'Messaggio di errore in caso di validazione fallita';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo.fl_attivo IS 'YES/NO: campo attivo';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo.dt_inizio_validita IS 'Data inizio validità del campo';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo.dt_fine_validita IS 'Data fine validità del campo';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo.fl_richiesta_integrazione IS 'Flag richiesta di integrazione (YES/NO)';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo.id_richiesta_integrazione IS 'Riferimento alla tipologia di richiesta di integrazione (ops_pic_cfg_tipo_richieste)';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo.fl_da_confermare IS 'YES/NO: indica se il campo deve essere confermato esplicitamente';


-- eplusop.ops_chk_mtd_campo foreign keys

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_ops_chk_mtd_campo_richiesta_integrazione' AND conrelid = 'eplusop.ops_chk_mtd_campo'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_mtd_campo ADD CONSTRAINT fk_ops_chk_mtd_campo_richiesta_integrazione FOREIGN KEY (id_richiesta_integrazione) REFERENCES eplusop.ops_pic_cfg_tipo_richieste(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_ops_chk_mtd_campo_sezione' AND conrelid = 'eplusop.ops_chk_mtd_campo'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_mtd_campo ADD CONSTRAINT fk_ops_chk_mtd_campo_sezione FOREIGN KEY (id_sezione) REFERENCES eplusop.ops_chk_mtd_sezione(id);$ddl$;
    END IF;
END
$release$;

-------------------------------------------

CREATE TABLE IF NOT EXISTS eplusop.ops_chk_mtd_campo_rule (

    id uuid DEFAULT gen_random_uuid() NOT NULL,
    id_campo uuid NOT NULL,

    /* =========================================
       Condizione di attivazione
       ========================================= */
    cd_campo_condizione varchar(50) NOT NULL,
    vl_condizione varchar(255) NOT NULL,

    /* =========================================
       Effetto risultante
       ========================================= */
    tp_dato_risultante varchar(20) NOT NULL,
    ds_query_sql_risultante text NULL,
    fl_obbligatorio_risultante varchar(3) DEFAULT 'NO' NOT NULL,

    /* =========================================
       Gestione priorità e validità
       ========================================= */
    nr_priorita int4 NOT NULL,
    dt_inizio_validita timestamp DEFAULT now() NOT NULL,
    dt_fine_validita timestamp NULL,

    /* =========================================
       Vincoli
       ========================================= */
    CONSTRAINT ops_chk_mtd_campo_rule_pk
        PRIMARY KEY (id),

    CONSTRAINT ops_chk_mtd_campo_rule_tp_dato_ck
        CHECK (tp_dato_risultante IN (
            'TEXT',
            'BOOLEAN',
            'DATE',
            'NUMBER',
            'DECIMAL',
			'HIDDEN_TEXT',
            'SELECT_QUERY'
        )),

    CONSTRAINT ops_chk_mtd_campo_rule_fl_obbl_ck
        CHECK (fl_obbligatorio_risultante IN ('YES','NO')),

    CONSTRAINT ops_chk_mtd_campo_rule_validita_ck
        CHECK (dt_fine_validita IS NULL OR dt_fine_validita >= dt_inizio_validita),

    CONSTRAINT fk_ops_chk_mtd_campo_rule_campo
        FOREIGN KEY (id_campo)
        REFERENCES eplusop.ops_chk_mtd_campo(id)
);

-- ============================
-- Indici
-- ============================
CREATE INDEX IF NOT EXISTS ops_chk_mtd_campo_rule_campo_idx
    ON eplusop.ops_chk_mtd_campo_rule (id_campo);

CREATE INDEX IF NOT EXISTS ops_chk_mtd_campo_rule_priorita_idx
    ON eplusop.ops_chk_mtd_campo_rule (id_campo, nr_priorita);

-- ============================
-- Commenti
-- ============================
COMMENT ON TABLE eplusop.ops_chk_mtd_campo_rule
IS 'Regole di abilitazione e trasformazione dinamica dei campi di checklist/emendamento. Permette di modificare tipo dato, obbligatorietà o sorgente valori in base al valore di un altro campo.';

COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_rule.id IS 'Identificativo univoco della regola';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_rule.id_campo IS 'Campo target a cui si applica la regola';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_rule.cd_campo_condizione IS 'Codice del campo che funge da condizione';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_rule.vl_condizione IS 'Valore che attiva la regola (match testuale)';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_rule.tp_dato_risultante IS 'Tipo dato risultante del campo quando la regola è attiva';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_rule.ds_query_sql_risultante IS 'Query SQL alternativa per popolare i valori del campo';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_rule.fl_obbligatorio_risultante IS 'YES/NO: obbligatorietà del campo quando la regola è attiva';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_rule.nr_priorita IS 'Priorità di applicazione della regola (valore più basso = precedenza)';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_rule.dt_inizio_validita IS 'Data di inizio validità della regola';
COMMENT ON COLUMN eplusop.ops_chk_mtd_campo_rule.dt_fine_validita IS 'Data di fine validità della regola';

-------------------------------------------

CREATE TABLE IF NOT EXISTS eplusop.ops_chk_mtd_stato (

    id uuid NOT NULL,

    cd_stato varchar(30) NOT NULL,
    dl_stato varchar(100) NOT NULL,

    tp_tipo varchar(30) NULL,
    -- EMENDAMENTO | CHECKLIST | NULL (= valido per tutti)

    nr_ordine int4 NOT NULL,

    fl_stato_chiusura varchar(3) DEFAULT 'NO' NOT NULL,
    fl_disabilitato varchar(3) DEFAULT 'NO' NOT NULL,

    CONSTRAINT ops_chk_mtd_stato_pk
        PRIMARY KEY (id),

    CONSTRAINT ops_chk_mtd_stato_cd_uk
        UNIQUE (cd_stato),

    CONSTRAINT ops_chk_mtd_stato_fl_ck
        CHECK (
            fl_disabilitato IN ('YES','NO')
            AND fl_stato_chiusura IN ('YES','NO')
        ),

    CONSTRAINT ops_chk_mtd_stato_tp_ck
        CHECK (
            tp_tipo IS NULL
            OR tp_tipo IN ('EMENDAMENTO','CHECKLIST')
        )
);

-- ============================
-- Indici
-- ============================

CREATE INDEX IF NOT EXISTS ops_chk_mtd_stato_tipo_ord_idx
    ON eplusop.ops_chk_mtd_stato (tp_tipo, nr_ordine);

CREATE INDEX IF NOT EXISTS ops_chk_mtd_stato_attivi_idx
    ON eplusop.ops_chk_mtd_stato (fl_disabilitato)
    WHERE fl_disabilitato = 'NO';

-- ============================
-- Commenti
-- ============================

COMMENT ON TABLE eplusop.ops_chk_mtd_stato
IS 'Metadati degli stati possibili per istanze di emendamento, checklist. Utilizzato per workflow e stato corrente.';

COMMENT ON COLUMN eplusop.ops_chk_mtd_stato.cd_stato IS 'Codice tecnico univoco dello stato';
COMMENT ON COLUMN eplusop.ops_chk_mtd_stato.dl_stato IS 'Descrizione leggibile dello stato';
COMMENT ON COLUMN eplusop.ops_chk_mtd_stato.tp_tipo IS 'Tipo struttura a cui lo stato si applica (NULL = valido per tutti)';
COMMENT ON COLUMN eplusop.ops_chk_mtd_stato.nr_ordine IS 'Ordine logico dello stato nel flusso';
COMMENT ON COLUMN eplusop.ops_chk_mtd_stato.fl_stato_chiusura IS 'YES/NO: indica se lo stato è finale';
COMMENT ON COLUMN eplusop.ops_chk_mtd_stato.fl_disabilitato IS 'YES/NO: stato disabilitato';

-------------------------------------------

-- eplusop.ops_chk_ist definition

-- Drop table

-- DROP TABLE eplusop.ops_chk_ist;

CREATE TABLE IF NOT EXISTS eplusop.ops_chk_ist (
	id uuid DEFAULT gen_random_uuid() NOT NULL, -- Identificativo univoco dell’istanza
	id_tipo uuid NOT NULL, -- Tipo di struttura (FK ops_chk_mtd_tipo: CHECKLIST, EMENDAMENTO, ecc.)
	id_entita uuid NULL, -- Identificativo dell’entità di contesto a cui l’istanza è associata (può riferirsi a eu_project, ops_chk_ist o altre entità). Può essere NULL.
	cd_project_code varchar(50) NULL, -- Project Code associato all’entità, se applicabile. Può essere NULL.
	yr_call int4 NULL,
	cd_round varchar(3) NULL,
	cd_settore varchar(3) NULL,
	cd_ka varchar(5) NULL,
	ts_creazione timestamp DEFAULT now() NOT NULL, -- Timestamp di creazione dell’istanza
	id_utente_creazione uuid NOT NULL, -- Utente che ha creato l’istanza
	ts_ultimo_aggiornamento timestamp DEFAULT now() NOT NULL, -- Timestamp dell’ultimo aggiornamento dell’istanza
	id_utente_ultimo_aggiornamento uuid NOT NULL, -- Utente che ha effettuato l’ultimo aggiornamento
	ts_chiusura timestamp NULL, -- Timestamp di chiusura logica dell’istanza
	fl_annullata varchar(3) DEFAULT 'NO'::character varying NOT NULL, -- YES/NO: indica se l’istanza è annullata logicamente
	nt_note text NULL, -- Note libere associate all’istanza
	id_stato_corrente uuid NOT NULL, -- Stato corrente dell’istanza (FK ops_chk_mtd_stato). Ogni variazione genera una riga storico in ops_chk_ist_stato.
	CONSTRAINT ops_chk_ist_fl_annullata_ck CHECK (((fl_annullata)::text = ANY ((ARRAY['YES'::character varying, 'NO'::character varying])::text[]))),
	CONSTRAINT ops_chk_ist_pk PRIMARY KEY (id)
);
CREATE INDEX IF NOT EXISTS ops_chk_ist_attive_idx ON eplusop.ops_chk_ist USING btree (fl_annullata) WHERE ((fl_annullata)::text = 'NO'::text);
CREATE INDEX IF NOT EXISTS ops_chk_ist_progetto_idx ON eplusop.ops_chk_ist USING btree (id_entita);
CREATE INDEX IF NOT EXISTS ops_chk_ist_project_code_idx ON eplusop.ops_chk_ist USING btree (cd_project_code);
CREATE INDEX IF NOT EXISTS ops_chk_ist_stato_corr_idx ON eplusop.ops_chk_ist USING btree (id_stato_corrente);
CREATE INDEX IF NOT EXISTS ops_chk_ist_tipo_idx ON eplusop.ops_chk_ist USING btree (id_tipo);
COMMENT ON TABLE eplusop.ops_chk_ist IS 'Istanza generica di checklist/emendamento. Contiene il lifecycle comune, il riferimento all’entità di contesto (id_entita) e lo stato corrente. Lo storico degli stati è gestito nella tabella ops_chk_ist_stato tramite trigger.';

-- Column comments

COMMENT ON COLUMN eplusop.ops_chk_ist.id IS 'Identificativo univoco dell’istanza';
COMMENT ON COLUMN eplusop.ops_chk_ist.id_tipo IS 'Tipo di struttura (FK ops_chk_mtd_tipo: CHECKLIST, EMENDAMENTO, ecc.)';
COMMENT ON COLUMN eplusop.ops_chk_ist.id_entita IS 'Identificativo dell’entità di contesto a cui l’istanza è associata (può riferirsi a eu_project, ops_chk_ist o altre entità). Può essere NULL.';
COMMENT ON COLUMN eplusop.ops_chk_ist.cd_project_code IS 'Project Code associato all’entità, se applicabile. Può essere NULL.';
COMMENT ON COLUMN eplusop.ops_chk_ist.ts_creazione IS 'Timestamp di creazione dell’istanza';
COMMENT ON COLUMN eplusop.ops_chk_ist.id_utente_creazione IS 'Utente che ha creato l’istanza';
COMMENT ON COLUMN eplusop.ops_chk_ist.ts_ultimo_aggiornamento IS 'Timestamp dell’ultimo aggiornamento dell’istanza';
COMMENT ON COLUMN eplusop.ops_chk_ist.id_utente_ultimo_aggiornamento IS 'Utente che ha effettuato l’ultimo aggiornamento';
COMMENT ON COLUMN eplusop.ops_chk_ist.ts_chiusura IS 'Timestamp di chiusura logica dell’istanza';
COMMENT ON COLUMN eplusop.ops_chk_ist.fl_annullata IS 'YES/NO: indica se l’istanza è annullata logicamente';
COMMENT ON COLUMN eplusop.ops_chk_ist.nt_note IS 'Note libere associate all’istanza';
COMMENT ON COLUMN eplusop.ops_chk_ist.id_stato_corrente IS 'Stato corrente dell’istanza (FK ops_chk_mtd_stato). Ogni variazione genera una riga storico in ops_chk_ist_stato.';



-- eplusop.ops_chk_ist foreign keys

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_ops_chk_ist_stato_corrente' AND conrelid = 'eplusop.ops_chk_ist'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_ist ADD CONSTRAINT fk_ops_chk_ist_stato_corrente FOREIGN KEY (id_stato_corrente) REFERENCES eplusop.ops_chk_mtd_stato(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_ops_chk_ist_tipo' AND conrelid = 'eplusop.ops_chk_ist'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_ist ADD CONSTRAINT fk_ops_chk_ist_tipo FOREIGN KEY (id_tipo) REFERENCES eplusop.ops_chk_mtd_tipo(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_ops_chk_ist_usr_creazione' AND conrelid = 'eplusop.ops_chk_ist'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_ist ADD CONSTRAINT fk_ops_chk_ist_usr_creazione FOREIGN KEY (id_utente_creazione) REFERENCES eplusop.lgn_ist_usr_users(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_ops_chk_ist_usr_update' AND conrelid = 'eplusop.ops_chk_ist'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_ist ADD CONSTRAINT fk_ops_chk_ist_usr_update FOREIGN KEY (id_utente_ultimo_aggiornamento) REFERENCES eplusop.lgn_ist_usr_users(id);$ddl$;
    END IF;
END
$release$;

------------------------------------------

CREATE TABLE IF NOT EXISTS eplusop.ops_chk_ist_stato (

    id uuid DEFAULT gen_random_uuid() NOT NULL,

    -- ============================
    -- Relazioni
    -- ============================
    id_ist uuid NOT NULL,        -- Istanza checklist/emendamento
    id_stato uuid NOT NULL,      -- Stato (metadato)

    -- ============================
    -- Audit stato
    -- ============================
    ts_stato timestamp NOT NULL DEFAULT now(), -- Quando lo stato è stato assunto
    id_utente uuid NOT NULL,                   -- Utente che ha effettuato il cambio
    id_ruolo uuid NULL,                        -- Ruolo dell’utente (se rilevante)
    nt_note text NULL,                         -- Note opzionali

    -- ============================
    -- Vincoli
    -- ============================
    CONSTRAINT ops_chk_ist_stato_pk
        PRIMARY KEY (id),

    CONSTRAINT fk_ops_chk_ist_stato_ist
        FOREIGN KEY (id_ist)
        REFERENCES eplusop.ops_chk_ist(id),

    CONSTRAINT fk_ops_chk_ist_stato_mtd
        FOREIGN KEY (id_stato)
        REFERENCES eplusop.ops_chk_mtd_stato(id)
);


-- Recupero rapido stato corrente
CREATE INDEX IF NOT EXISTS ops_chk_ist_stato_corrente_idx
    ON eplusop.ops_chk_ist_stato (id_ist, ts_stato DESC);

-- Filtri per stato
CREATE INDEX IF NOT EXISTS ops_chk_ist_stato_stato_idx
    ON eplusop.ops_chk_ist_stato (id_stato);

-- Audit per utente
CREATE INDEX IF NOT EXISTS ops_chk_ist_stato_utente_idx
    ON eplusop.ops_chk_ist_stato (id_utente);


COMMENT ON TABLE eplusop.ops_chk_ist_stato
IS 'Storico degli stati assunti da una istanza di checklist/emendamento. Ogni cambio di stato genera una nuova riga.';

COMMENT ON COLUMN eplusop.ops_chk_ist_stato.id_ist IS 'Riferimento all’istanza di checklist/emendamento';
COMMENT ON COLUMN eplusop.ops_chk_ist_stato.id_stato IS 'Stato assunto (metadato)';
COMMENT ON COLUMN eplusop.ops_chk_ist_stato.ts_stato IS 'Timestamp di assunzione dello stato';
COMMENT ON COLUMN eplusop.ops_chk_ist_stato.id_utente IS 'Utente che ha effettuato il cambio di stato';
COMMENT ON COLUMN eplusop.ops_chk_ist_stato.id_ruolo IS 'Ruolo dell’utente al momento del cambio stato';
COMMENT ON COLUMN eplusop.ops_chk_ist_stato.nt_note IS 'Note associate al cambio di stato';

--------------------------------------------------------

-- eplusop.ops_chk_ist_valore definition

-- Drop table

-- DROP TABLE eplusop.ops_chk_ist_valore;

-- eplusop.ops_chk_ist_valore definition

-- Drop table

-- DROP TABLE eplusop.ops_chk_ist_valore;

CREATE TABLE IF NOT EXISTS eplusop.ops_chk_ist_valore (
	id uuid DEFAULT gen_random_uuid() NOT NULL,
	id_ist uuid NOT NULL, -- FK verso ops_chk_ist: istanza a cui appartiene il valore
	id_campo uuid NULL, -- FK verso ops_chk_mtd_campo: definizione del campo (mutualmente esclusivo con id_checklist_item)
	id_checklist_item uuid NULL, -- FK verso ops_chk_mtd_checklist_item: definizione del check (mutualmente esclusivo con id_campo)
	vl_valore_iniziale text NULL, -- Valore iniziale del campo/check al momento della creazione dell’istanza
	vl_valore text NULL, -- Valore corrente del campo o esito del check
	ts_aggiornamento timestamp DEFAULT now() NOT NULL, -- Timestamp ultimo aggiornamento del valore
	id_utente_aggiornamento uuid NOT NULL, -- Utente che ha effettuato l’ultimo aggiornamento del valore
	esito_an varchar(20) NULL,
	note_an varchar(500) NULL,
	nr_indice_sezione int4 DEFAULT 0 NOT NULL,
	CONSTRAINT chk_esito_an CHECK (((esito_an)::text = ANY ((ARRAY['CONFERMATA'::character varying, 'PRESA_VISIONE'::character varying, 'RIFIUTATA'::character varying])::text[]))),
	CONSTRAINT chk_ist_valore_xor CHECK ((((id_campo IS NOT NULL) AND (id_checklist_item IS NULL)) OR ((id_campo IS NULL) AND (id_checklist_item IS NOT NULL)))),
	CONSTRAINT ops_chk_ist_valore_pkey PRIMARY KEY (id),
	CONSTRAINT ops_chk_ist_valore_un_campo_idx UNIQUE (id_ist, id_campo, nr_indice_sezione),
	CONSTRAINT ops_chk_ist_valore_un_check_idx UNIQUE (id_ist, id_checklist_item, nr_indice_sezione)
);
CREATE INDEX IF NOT EXISTS idx_chk_valore_check_lookup ON eplusop.ops_chk_ist_valore USING btree (id_ist, id_checklist_item, nr_indice_sezione);
CREATE INDEX IF NOT EXISTS idx_chk_valore_lookup ON eplusop.ops_chk_ist_valore USING btree (id_ist, id_campo, nr_indice_sezione);
COMMENT ON TABLE eplusop.ops_chk_ist_valore IS 'Valori runtime associati a un’istanza di checklist/emendamento. Può contenere valore di campo o esito di checklist item.';

-- Column comments

COMMENT ON COLUMN eplusop.ops_chk_ist_valore.id_ist IS 'FK verso ops_chk_ist: istanza a cui appartiene il valore';
COMMENT ON COLUMN eplusop.ops_chk_ist_valore.id_campo IS 'FK verso ops_chk_mtd_campo: definizione del campo (mutualmente esclusivo con id_checklist_item)';
COMMENT ON COLUMN eplusop.ops_chk_ist_valore.id_checklist_item IS 'FK verso ops_chk_mtd_checklist_item: definizione del check (mutualmente esclusivo con id_campo)';
COMMENT ON COLUMN eplusop.ops_chk_ist_valore.vl_valore_iniziale IS 'Valore iniziale del campo/check al momento della creazione dell’istanza';
COMMENT ON COLUMN eplusop.ops_chk_ist_valore.vl_valore IS 'Valore corrente del campo o esito del check';
COMMENT ON COLUMN eplusop.ops_chk_ist_valore.ts_aggiornamento IS 'Timestamp ultimo aggiornamento del valore';
COMMENT ON COLUMN eplusop.ops_chk_ist_valore.id_utente_aggiornamento IS 'Utente che ha effettuato l’ultimo aggiornamento del valore';


-- eplusop.ops_chk_ist_valore foreign keys

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_chk_ist_valore_campo' AND conrelid = 'eplusop.ops_chk_ist_valore'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_ist_valore ADD CONSTRAINT fk_chk_ist_valore_campo FOREIGN KEY (id_campo) REFERENCES eplusop.ops_chk_mtd_campo(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_chk_ist_valore_ist' AND conrelid = 'eplusop.ops_chk_ist_valore'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_ist_valore ADD CONSTRAINT fk_chk_ist_valore_ist FOREIGN KEY (id_ist) REFERENCES eplusop.ops_chk_ist(id) ON DELETE CASCADE;$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_chk_ist_valore_utente' AND conrelid = 'eplusop.ops_chk_ist_valore'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_ist_valore ADD CONSTRAINT fk_chk_ist_valore_utente FOREIGN KEY (id_utente_aggiornamento) REFERENCES eplusop.lgn_ist_usr_users(id);$ddl$;
    END IF;
END
$release$;

----------------------------------------------

-- eplusop.ops_prg_eme_decreti definition

-- Drop table

-- DROP TABLE eplusop.ops_prg_eme_decreti;

CREATE TABLE IF NOT EXISTS eplusop.ops_prg_eme_decreti (
	id uuid NOT NULL,
	yr_call int4 NOT NULL,
	in_round int4 NOT NULL,
	id_settore uuid NOT NULL,
	id_ka uuid NOT NULL,
	id_natura_giuridica uuid NOT NULL,
	in_progressivo int4 NOT NULL,
	ts_data_creazione timestamp NOT NULL,
	id_utente_creazione uuid NOT NULL,
	ts_data_modifica timestamp NOT NULL,
	id_utente_modifica uuid NOT NULL,
	CONSTRAINT ops_prg_eme_decreti_pk PRIMARY KEY (id),
	CONSTRAINT ops_prg_eme_decreti_unique UNIQUE (yr_call, in_round, id_settore, id_ka, id_natura_giuridica, in_progressivo)
);
CREATE INDEX IF NOT EXISTS ops_prg_eme_decreti_id_ka_idx ON eplusop.ops_prg_eme_decreti USING btree (id_ka);
CREATE INDEX IF NOT EXISTS ops_prg_eme_decreti_id_natura_giuridica_idx ON eplusop.ops_prg_eme_decreti USING btree (id_natura_giuridica);
CREATE INDEX IF NOT EXISTS ops_prg_eme_decreti_id_settore_idx ON eplusop.ops_prg_eme_decreti USING btree (id_settore);
CREATE INDEX IF NOT EXISTS ops_prg_eme_decreti_id_utente_creazione_idx ON eplusop.ops_prg_eme_decreti USING btree (id_utente_creazione);
CREATE INDEX IF NOT EXISTS ops_prg_eme_decreti_id_utente_modifica_idx ON eplusop.ops_prg_eme_decreti USING btree (id_utente_modifica);


-- eplusop.ops_prg_eme_decreti foreign keys

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_eme_decreti_apl_mtd_natura_giuridica_fk' AND conrelid = 'eplusop.ops_prg_eme_decreti'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_eme_decreti ADD CONSTRAINT ops_prg_eme_decreti_apl_mtd_natura_giuridica_fk FOREIGN KEY (id_natura_giuridica) REFERENCES eplusop.apl_mtd_natura_giuridica(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_eme_decreti_lgn_ist_usr_users_ins_fk' AND conrelid = 'eplusop.ops_prg_eme_decreti'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_eme_decreti ADD CONSTRAINT ops_prg_eme_decreti_lgn_ist_usr_users_ins_fk FOREIGN KEY (id_utente_creazione) REFERENCES eplusop.lgn_ist_usr_users(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_eme_decreti_lgn_ist_usr_users_mod_fk' AND conrelid = 'eplusop.ops_prg_eme_decreti'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_eme_decreti ADD CONSTRAINT ops_prg_eme_decreti_lgn_ist_usr_users_mod_fk FOREIGN KEY (id_utente_modifica) REFERENCES eplusop.lgn_ist_usr_users(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_eme_decreti_ops_prg_mtd_ka_fk' AND conrelid = 'eplusop.ops_prg_eme_decreti'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_eme_decreti ADD CONSTRAINT ops_prg_eme_decreti_ops_prg_mtd_ka_fk FOREIGN KEY (id_ka) REFERENCES eplusop.ops_prg_mtd_ka(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_eme_decreti_rol_mtd_settori_fk' AND conrelid = 'eplusop.ops_prg_eme_decreti'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_eme_decreti ADD CONSTRAINT ops_prg_eme_decreti_rol_mtd_settori_fk FOREIGN KEY (id_settore) REFERENCES eplusop.rol_mtd_settori(id);$ddl$;
    END IF;
END
$release$;

----------------------------------------------

-- eplusop.ops_prg_eme_decreto_documenti definition

-- Drop table

-- DROP TABLE eplusop.ops_prg_eme_decreto_documenti;

CREATE TABLE IF NOT EXISTS eplusop.ops_prg_eme_decreto_documenti (
	id uuid NOT NULL,
	id_decreto uuid NOT NULL,
	cd_tipo varchar(3) NOT NULL,
	id_registro_documenti uuid NULL,
	fl_dinamico varchar(3) NOT NULL,
	db_descrizione varchar(100) NOT NULL,
	xm_template xml NULL,
	fl_richiesto varchar(3) DEFAULT 'YES'::character varying NOT NULL,
	CONSTRAINT ops_prg_eme_decreto_documenti_dinamico_ck CHECK (((fl_dinamico)::text = ANY (ARRAY[('YES'::character varying)::text, ('NO'::character varying)::text]))),
	CONSTRAINT ops_prg_eme_decreto_documenti_pk PRIMARY KEY (id),
	CONSTRAINT ops_prg_eme_decreto_documenti_richiesto_ck CHECK (((fl_richiesto)::text = ANY (ARRAY[('YES'::character varying)::text, ('NO'::character varying)::text]))),
	CONSTRAINT ops_prg_eme_decreto_documenti_tipo_ck CHECK (((cd_tipo)::text = ANY (ARRAY[('MOD'::character varying)::text, ('COP'::character varying)::text, ('ALL'::character varying)::text, ('MAC'::character varying)::text, ('DIS'::character varying)::text])))
);
CREATE INDEX IF NOT EXISTS ops_prg_eme_decreto_documenti_id_decreto_idx ON eplusop.ops_prg_eme_decreto_documenti USING btree (id_decreto);


-- eplusop.ops_prg_eme_decreto_documenti foreign keys

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_eme_decreto_documenti_ops_ist_doc_registro_documenti_fk' AND conrelid = 'eplusop.ops_prg_eme_decreto_documenti'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_eme_decreto_documenti ADD CONSTRAINT ops_prg_eme_decreto_documenti_ops_ist_doc_registro_documenti_fk FOREIGN KEY (id_registro_documenti) REFERENCES eplusop.ops_ist_doc_registro_documenti(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_prg_eme_decreto_documenti_ops_prg_eme_decreti_fk' AND conrelid = 'eplusop.ops_prg_eme_decreto_documenti'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_eme_decreto_documenti ADD CONSTRAINT ops_prg_eme_decreto_documenti_ops_prg_eme_decreti_fk FOREIGN KEY (id_decreto) REFERENCES eplusop.ops_prg_eme_decreti(id);$ddl$;
    END IF;
END
$release$;

----------------------------------------------

-- eplusop.ops_prg_eme_emendamento definition

-- Drop table

-- DROP TABLE eplusop.ops_prg_eme_emendamento;

CREATE TABLE IF NOT EXISTS eplusop.ops_prg_eme_emendamento (
	id_chk_ist uuid NOT NULL, -- Identificativo dell’istanza di emendamento. Coincide con la PK di ops_chk_ist (relazione 1–1).
	yr_anno_emendamento int4 NOT NULL, -- Anno di riferimento dell’emendamento, utilizzato per la numerazione progressiva.
	pg_progressivo_anno_emendamento int4 NOT NULL, -- Numero progressivo dell’emendamento all’interno dell’anno.
	ts_data_richiesta timestamp NOT NULL, -- Timestamp di invio della richiesta di emendamento da parte del beneficiario.
	id_utente_richiesta uuid NOT NULL, -- Utente che ha inviato la richiesta di emendamento (beneficiario).
	id_ruolo_utente_richiesta uuid NOT NULL, -- Ruolo dell’utente che ha inviato la richiesta di emendamento.
	nt_note_richiesta text NULL, -- Note opzionali inserite dall’utente al momento dell’invio della richiesta.
	id_tipo_emendamento uuid NOT NULL, -- Tipo di emendamento applicato (FK ops_chk_mtd_tipo, solo tp_tipo = EMENDAMENTO).
	id_programma_eu uuid NOT NULL, -- Programma europeo di riferimento dell’emendamento.
	cd_project_code varchar(50) NOT NULL, -- Project Code AN associato all’emendamento. Ridondato rispetto a ops_chk_ist per ottimizzare query e reporting.
	id_record uuid NULL, -- Riferimento opzionale a un record esterno o dominio applicativo collegato all’emendamento.
	id_comunicazione uuid NULL, -- Riferimento alla comunicazione associata alla richiesta di emendamento.
	va_numero_protocollo varchar NULL, -- Numero di protocollo assegnato all’emendamento, se protocollato.
	ts_data_protocollo timestamp NULL, -- Timestamp di protocollazione dell’emendamento.
	tp_invio_tipo_mail varchar(20) NOT NULL, -- Tipo di invio della comunicazione di emendamento (PEC, PEO, NESSUNA).
	dl_indirizzi_mail_destinatari varchar(500) NULL, -- Elenco degli indirizzi email destinatari dell’invio, separati da virgola.
	id_utente_in_carico uuid NULL, -- Utente dell’amministrazione che ha preso in carico l’emendamento.
	ts_presa_in_carico timestamp NULL, -- Timestamp di presa in carico dell’emendamento.
	fl_has_emendamenti_relati varchar(3) DEFAULT 'NO'::character varying NOT NULL, -- YES/NO: indica se esistono altri emendamenti collegati alla presente richiesta.
	fl_richiede_allegati_destinatario varchar(3) DEFAULT 'NO'::character varying NOT NULL, -- YES/NO: indica se sono richiesti allegati ai destinatari dell’emendamento.
	id_decreto uuid NULL,
	CONSTRAINT ops_prg_eme_emendamento_ak UNIQUE (yr_anno_emendamento, pg_progressivo_anno_emendamento),
	CONSTRAINT ops_prg_eme_emendamento_all_dest_ck CHECK (((fl_richiede_allegati_destinatario)::text = ANY ((ARRAY['YES'::character varying, 'NO'::character varying])::text[]))),
	CONSTRAINT ops_prg_eme_emendamento_mail_ck CHECK (((tp_invio_tipo_mail)::text = ANY ((ARRAY['PEC'::character varying, 'PEO'::character varying, 'NESSUNA'::character varying])::text[]))),
	CONSTRAINT ops_prg_eme_emendamento_pk PRIMARY KEY (id_chk_ist),
	CONSTRAINT ops_prg_eme_emendamento_relati_ck CHECK (((fl_has_emendamenti_relati)::text = ANY ((ARRAY['YES'::character varying, 'NO'::character varying])::text[])))
);
CREATE INDEX IF NOT EXISTS ops_prg_eme_emendamento_anno_idx ON eplusop.ops_prg_eme_emendamento USING btree (yr_anno_emendamento);
CREATE INDEX IF NOT EXISTS ops_prg_eme_emendamento_project_code_idx ON eplusop.ops_prg_eme_emendamento USING btree (cd_project_code);
CREATE INDEX IF NOT EXISTS ops_prg_eme_emendamento_protocollo_idx ON eplusop.ops_prg_eme_emendamento USING btree (va_numero_protocollo);
CREATE INDEX IF NOT EXISTS ops_prg_eme_emendamento_tipo_idx ON eplusop.ops_prg_eme_emendamento USING btree (id_tipo_emendamento);
CREATE INDEX IF NOT EXISTS ops_prg_eme_emendamento_usr_carico_idx ON eplusop.ops_prg_eme_emendamento USING btree (id_utente_in_carico);
COMMENT ON TABLE eplusop.ops_prg_eme_emendamento IS 'Specializzazione di ops_chk_ist per il dominio emendamento. Contiene i dati specifici della richiesta di emendamento (numerazione, invio, protocollazione, presa in carico), separati dal lifecycle generico e dalla gestione degli stati.';

-- Column comments

COMMENT ON COLUMN eplusop.ops_prg_eme_emendamento.id_chk_ist IS 'Identificativo dell’istanza di emendamento. Coincide con la PK di ops_chk_ist (relazione 1–1).';
COMMENT ON COLUMN eplusop.ops_prg_eme_emendamento.yr_anno_emendamento IS 'Anno di riferimento dell’emendamento, utilizzato per la numerazione progressiva.';
COMMENT ON COLUMN eplusop.ops_prg_eme_emendamento.pg_progressivo_anno_emendamento IS 'Numero progressivo dell’emendamento all’interno dell’anno.';
COMMENT ON COLUMN eplusop.ops_prg_eme_emendamento.ts_data_richiesta IS 'Timestamp di invio della richiesta di emendamento da parte del beneficiario.';
COMMENT ON COLUMN eplusop.ops_prg_eme_emendamento.id_utente_richiesta IS 'Utente che ha inviato la richiesta di emendamento (beneficiario).';
COMMENT ON COLUMN eplusop.ops_prg_eme_emendamento.id_ruolo_utente_richiesta IS 'Ruolo dell’utente che ha inviato la richiesta di emendamento.';
COMMENT ON COLUMN eplusop.ops_prg_eme_emendamento.nt_note_richiesta IS 'Note opzionali inserite dall’utente al momento dell’invio della richiesta.';
COMMENT ON COLUMN eplusop.ops_prg_eme_emendamento.id_tipo_emendamento IS 'Tipo di emendamento applicato (FK ops_chk_mtd_tipo, solo tp_tipo = EMENDAMENTO).';
COMMENT ON COLUMN eplusop.ops_prg_eme_emendamento.id_programma_eu IS 'Programma europeo di riferimento dell’emendamento.';
COMMENT ON COLUMN eplusop.ops_prg_eme_emendamento.cd_project_code IS 'Project Code AN associato all’emendamento. Ridondato rispetto a ops_chk_ist per ottimizzare query e reporting.';
COMMENT ON COLUMN eplusop.ops_prg_eme_emendamento.id_record IS 'Riferimento opzionale a un record esterno o dominio applicativo collegato all’emendamento.';
COMMENT ON COLUMN eplusop.ops_prg_eme_emendamento.id_comunicazione IS 'Riferimento alla comunicazione associata alla richiesta di emendamento.';
COMMENT ON COLUMN eplusop.ops_prg_eme_emendamento.va_numero_protocollo IS 'Numero di protocollo assegnato all’emendamento, se protocollato.';
COMMENT ON COLUMN eplusop.ops_prg_eme_emendamento.ts_data_protocollo IS 'Timestamp di protocollazione dell’emendamento.';
COMMENT ON COLUMN eplusop.ops_prg_eme_emendamento.tp_invio_tipo_mail IS 'Tipo di invio della comunicazione di emendamento (PEC, PEO, NESSUNA).';
COMMENT ON COLUMN eplusop.ops_prg_eme_emendamento.dl_indirizzi_mail_destinatari IS 'Elenco degli indirizzi email destinatari dell’invio, separati da virgola.';
COMMENT ON COLUMN eplusop.ops_prg_eme_emendamento.id_utente_in_carico IS 'Utente dell’amministrazione che ha preso in carico l’emendamento.';
COMMENT ON COLUMN eplusop.ops_prg_eme_emendamento.ts_presa_in_carico IS 'Timestamp di presa in carico dell’emendamento.';
COMMENT ON COLUMN eplusop.ops_prg_eme_emendamento.fl_has_emendamenti_relati IS 'YES/NO: indica se esistono altri emendamenti collegati alla presente richiesta.';
COMMENT ON COLUMN eplusop.ops_prg_eme_emendamento.fl_richiede_allegati_destinatario IS 'YES/NO: indica se sono richiesti allegati ai destinatari dell’emendamento.';


-- eplusop.ops_prg_eme_emendamento foreign keys

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_eme_chk_ist' AND conrelid = 'eplusop.ops_prg_eme_emendamento'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_eme_emendamento ADD CONSTRAINT fk_eme_chk_ist FOREIGN KEY (id_chk_ist) REFERENCES eplusop.ops_chk_ist(id) ON DELETE CASCADE;$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_eme_comunicazione' AND conrelid = 'eplusop.ops_prg_eme_emendamento'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_eme_emendamento ADD CONSTRAINT fk_eme_comunicazione FOREIGN KEY (id_comunicazione) REFERENCES eplusop.com_ist_reg_registro_comunicazioni(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_eme_decreto' AND conrelid = 'eplusop.ops_prg_eme_emendamento'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_eme_emendamento ADD CONSTRAINT fk_eme_decreto FOREIGN KEY (id_decreto) REFERENCES eplusop.ops_prg_eme_decreti(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_eme_programma' AND conrelid = 'eplusop.ops_prg_eme_emendamento'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_eme_emendamento ADD CONSTRAINT fk_eme_programma FOREIGN KEY (id_programma_eu) REFERENCES eplusop.ops_mtd_cfg_programma_europeo(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_eme_ruolo_richiesta' AND conrelid = 'eplusop.ops_prg_eme_emendamento'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_eme_emendamento ADD CONSTRAINT fk_eme_ruolo_richiesta FOREIGN KEY (id_ruolo_utente_richiesta) REFERENCES eplusop.rol_mtd_usr_roles(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_eme_tipo' AND conrelid = 'eplusop.ops_prg_eme_emendamento'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_eme_emendamento ADD CONSTRAINT fk_eme_tipo FOREIGN KEY (id_tipo_emendamento) REFERENCES eplusop.ops_chk_mtd_tipo(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_eme_usr_carico' AND conrelid = 'eplusop.ops_prg_eme_emendamento'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_eme_emendamento ADD CONSTRAINT fk_eme_usr_carico FOREIGN KEY (id_utente_in_carico) REFERENCES eplusop.lgn_ist_usr_users(id);$ddl$;
    END IF;
END
$release$;
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_eme_usr_richiesta' AND conrelid = 'eplusop.ops_prg_eme_emendamento'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_prg_eme_emendamento ADD CONSTRAINT fk_eme_usr_richiesta FOREIGN KEY (id_utente_richiesta) REFERENCES eplusop.lgn_ist_usr_users(id);$ddl$;
    END IF;
END
$release$;

------------------------------------------

CREATE TABLE IF NOT EXISTS eplusop.ops_chk_ist_checklist (

    -- ============================
    -- Identità (1–1 con ops_chk_ist)
    -- ============================
    id_chk_ist uuid NOT NULL,

    -- ============================
    -- Progetto (denormalizzato)
    -- ============================
    cd_project_code varchar(50) NOT NULL,

    -- ============================
    -- Entità / oggetto target
    -- ============================
    cd_entita_riferimento varchar(50) NOT NULL,
    id_entita_riferimento uuid NOT NULL,

    dl_entita_riferimento varchar(200) NULL,

    -- ============================
    -- Ambito applicativo (wildcard)
    -- ============================
    yr_call int4 NULL,
    cd_round varchar(3) NULL,
    cd_settore varchar(3) NULL,
    cd_ka varchar(5) NULL,

    -- ============================
    -- Stato funzionale checklist
    -- ============================
    fl_completata varchar(3) DEFAULT 'NO' NOT NULL,
    ts_completamento timestamp NULL,

    id_utente_completamento uuid NULL,

    nt_note text NULL,

    -- ============================
    -- Vincoli
    -- ============================
    CONSTRAINT ops_chk_ist_checklist_pk
        PRIMARY KEY (id_chk_ist),

    CONSTRAINT ops_chk_ist_checklist_fl_ck
        CHECK (fl_completata IN ('YES','NO'))
);

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_chklist_chk_ist' AND conrelid = 'eplusop.ops_chk_ist_checklist'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_ist_checklist ADD CONSTRAINT fk_chklist_chk_ist FOREIGN KEY (id_chk_ist)
REFERENCES eplusop.ops_chk_ist(id)
ON DELETE CASCADE;$ddl$;
    END IF;
END
$release$;

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_chklist_usr_comp' AND conrelid = 'eplusop.ops_chk_ist_checklist'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_ist_checklist ADD CONSTRAINT fk_chklist_usr_comp FOREIGN KEY (id_utente_completamento)
REFERENCES eplusop.lgn_ist_usr_users(id);$ddl$;
    END IF;
END
$release$;


CREATE INDEX IF NOT EXISTS ops_chk_ist_checklist_project_code_idx
    ON eplusop.ops_chk_ist_checklist (cd_project_code);

CREATE INDEX IF NOT EXISTS ops_chk_ist_checklist_entita_idx
    ON eplusop.ops_chk_ist_checklist (cd_entita_riferimento, id_entita_riferimento);

CREATE INDEX IF NOT EXISTS ops_chk_ist_checklist_ambito_idx
    ON eplusop.ops_chk_ist_checklist (yr_call, cd_round, cd_settore, cd_ka);

CREATE INDEX IF NOT EXISTS ops_chk_ist_checklist_completata_idx
    ON eplusop.ops_chk_ist_checklist (fl_completata);


COMMENT ON TABLE eplusop.ops_chk_ist_checklist
IS 'Specializzazione di ops_chk_ist per checklist generiche. Supporta associazione a entità esterne, ambiti wildcard (call/round/settore/KA) e stato di completamento. Utilizzabile sia in contesto progetto che trasversale.';

COMMENT ON COLUMN eplusop.ops_chk_ist_checklist.id_chk_ist
IS 'Identificativo dell’istanza checklist (1–1 con ops_chk_ist).';

COMMENT ON COLUMN eplusop.ops_chk_ist_checklist.cd_project_code
IS 'Project Code AN associato alla checklist. Denormalizzato per query e reporting.';

COMMENT ON COLUMN eplusop.ops_chk_ist_checklist.cd_entita_riferimento
IS 'Codice dell’entità applicativa a cui la checklist è associata (es. PROJECT, CONTRACT, REPORT).';

COMMENT ON COLUMN eplusop.ops_chk_ist_checklist.id_entita_riferimento
IS 'Identificativo dell’entità applicativa a cui la checklist è associata.';

COMMENT ON COLUMN eplusop.ops_chk_ist_checklist.dl_entita_riferimento
IS 'Descrizione denormalizzata dell’entità di riferimento.';

COMMENT ON COLUMN eplusop.ops_chk_ist_checklist.fl_completata
IS 'YES/NO: indica se la checklist è stata completata.';

COMMENT ON COLUMN eplusop.ops_chk_ist_checklist.ts_completamento
IS 'Timestamp di completamento della checklist.';

COMMENT ON COLUMN eplusop.ops_chk_ist_checklist.id_utente_completamento
IS 'Utente che ha completato la checklist.';

COMMENT ON COLUMN eplusop.ops_chk_ist_checklist.nt_note
IS 'Note libere associate alla checklist.';

------------------------------------

CREATE TABLE IF NOT EXISTS eplusop.ops_chk_mtd_workflow (

    id uuid NOT NULL DEFAULT gen_random_uuid(),

    -- ============================
    -- Ambito applicativo
    -- ============================
    id_tipo uuid NOT NULL,
    -- FK verso ops_chk_mtd_tipo (EMENDAMENTO | CHECKLIST)

    -- ============================
    -- Stati della transizione
    -- ============================
    id_stato_from uuid NOT NULL,
    id_stato_to uuid NOT NULL,

    -- ============================
    -- Vincoli funzionali
    -- ============================
    fl_richiede_checklist varchar(3) DEFAULT 'NO' NOT NULL,
    fl_richiede_firma varchar(3) DEFAULT 'NO' NOT NULL,

    -- ============================
    -- Sicurezza / ruoli
    -- ============================
    id_ruolo uuid NULL,
    -- NULL = valido per tutti i ruoli abilitati sul contesto

    -- ============================
    -- Gestione configurazione
    -- ============================
    nr_priorita int4 NOT NULL DEFAULT 1,
    fl_attiva varchar(3) DEFAULT 'YES' NOT NULL,

    dt_inizio_validita timestamp DEFAULT now() NOT NULL,
    dt_fine_validita timestamp NULL,

    -- ============================
    -- Vincoli
    -- ============================
    CONSTRAINT ops_chk_mtd_workflow_pk
        PRIMARY KEY (id),

    CONSTRAINT ops_chk_mtd_workflow_fl_ck
        CHECK (
            fl_richiede_checklist IN ('YES','NO')
            AND fl_richiede_firma IN ('YES','NO')
            AND fl_attiva IN ('YES','NO')
        ),

    CONSTRAINT ops_chk_mtd_workflow_validita_ck
        CHECK (
            dt_fine_validita IS NULL
            OR dt_fine_validita >= dt_inizio_validita
        )
);

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_wf_tipo' AND conrelid = 'eplusop.ops_chk_mtd_workflow'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_mtd_workflow ADD CONSTRAINT fk_wf_tipo FOREIGN KEY (id_tipo)
REFERENCES eplusop.ops_chk_mtd_tipo(id);$ddl$;
    END IF;
END
$release$;

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_wf_stato_from' AND conrelid = 'eplusop.ops_chk_mtd_workflow'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_mtd_workflow ADD CONSTRAINT fk_wf_stato_from FOREIGN KEY (id_stato_from)
REFERENCES eplusop.ops_chk_mtd_stato(id);$ddl$;
    END IF;
END
$release$;

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_wf_stato_to' AND conrelid = 'eplusop.ops_chk_mtd_workflow'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_mtd_workflow ADD CONSTRAINT fk_wf_stato_to FOREIGN KEY (id_stato_to)
REFERENCES eplusop.ops_chk_mtd_stato(id);$ddl$;
    END IF;
END
$release$;

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_wf_ruolo' AND conrelid = 'eplusop.ops_chk_mtd_workflow'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_mtd_workflow ADD CONSTRAINT fk_wf_ruolo FOREIGN KEY (id_ruolo)
REFERENCES eplusop.rol_mtd_usr_roles(id);$ddl$;
    END IF;
END
$release$;

CREATE INDEX IF NOT EXISTS ops_chk_mtd_workflow_tipo_idx
    ON eplusop.ops_chk_mtd_workflow (id_tipo);

CREATE INDEX IF NOT EXISTS ops_chk_mtd_workflow_from_to_idx
    ON eplusop.ops_chk_mtd_workflow (id_stato_from, id_stato_to);

CREATE INDEX IF NOT EXISTS ops_chk_mtd_workflow_attive_idx
    ON eplusop.ops_chk_mtd_workflow (fl_attiva)
    WHERE fl_attiva = 'YES';

CREATE INDEX IF NOT EXISTS ops_chk_mtd_workflow_ruolo_idx
    ON eplusop.ops_chk_mtd_workflow (id_ruolo);

COMMENT ON TABLE eplusop.ops_chk_mtd_workflow
IS 'Definisce le transizioni configurabili tra stati per emendamenti, checklist. Ogni riga rappresenta una transizione ammessa con vincoli su checklist, firma e ruolo.';

COMMENT ON COLUMN eplusop.ops_chk_mtd_workflow.id
IS 'Identificativo univoco della transizione di workflow.';

COMMENT ON COLUMN eplusop.ops_chk_mtd_workflow.id_tipo
IS 'Tipo di struttura a cui la transizione si applica (FK ops_chk_mtd_tipo: EMENDAMENTO, CHECKLIST).';

COMMENT ON COLUMN eplusop.ops_chk_mtd_workflow.id_stato_from
IS 'Stato di partenza della transizione (FK ops_chk_mtd_stato).';

COMMENT ON COLUMN eplusop.ops_chk_mtd_workflow.id_stato_to
IS 'Stato di arrivo della transizione (FK ops_chk_mtd_stato).';

COMMENT ON COLUMN eplusop.ops_chk_mtd_workflow.fl_richiede_checklist
IS 'YES/NO: indica se la transizione è consentita solo in presenza di checklist esistente e completata.';

COMMENT ON COLUMN eplusop.ops_chk_mtd_workflow.fl_richiede_firma
IS 'YES/NO: indica se la transizione richiede la formalizzazione e firma dell’atto associato.';

COMMENT ON COLUMN eplusop.ops_chk_mtd_workflow.id_ruolo
IS 'Ruolo autorizzato a eseguire la transizione. Se NULL, la transizione è valida per tutti i ruoli ammessi dal contesto applicativo.';

COMMENT ON COLUMN eplusop.ops_chk_mtd_workflow.nr_priorita
IS 'Priorità di applicazione della transizione in caso di più regole valide (valore più basso = maggiore priorità).';

COMMENT ON COLUMN eplusop.ops_chk_mtd_workflow.fl_attiva
IS 'YES/NO: indica se la transizione è attualmente attiva e utilizzabile dal motore di workflow.';

COMMENT ON COLUMN eplusop.ops_chk_mtd_workflow.dt_inizio_validita
IS 'Data di inizio validità della regola di transizione.';

COMMENT ON COLUMN eplusop.ops_chk_mtd_workflow.dt_fine_validita
IS 'Data di fine validità della regola di transizione.';

-------------------------------------------

CREATE TABLE IF NOT EXISTS eplusop.ops_chk_mtd_sezione_allegato (

    -- ============================
    -- Identità
    -- ============================
    id uuid DEFAULT gen_random_uuid() NOT NULL,

    -- ============================
    -- Relazioni metadato
    -- ============================
    id_sezione uuid NOT NULL,            -- Sezione (variazione/checklist)
    id_tipo_documento uuid NOT NULL,     -- Tipo documento richiesto

    -- ============================
    -- Regole funzionali
    -- ============================
    fl_obbligatorio varchar(3) DEFAULT 'YES' NOT NULL,
    fl_richiede_firma varchar(3) DEFAULT 'NO' NOT NULL,
    fl_sostituibile varchar(3) DEFAULT 'YES' NOT NULL,

    -- ============================
    -- Ordinamento / UI
    -- ============================
    nr_ordine int4 NOT NULL,

    nt_note text NULL,                   -- Note descrittive per FE / istruttoria

    -- ============================
    -- Validità temporale
    -- ============================
    dt_inizio_validita timestamp DEFAULT now() NOT NULL,
    dt_fine_validita timestamp NULL,

    -- ============================
    -- Vincoli
    -- ============================
    CONSTRAINT ops_chk_mtd_sez_all_pk
        PRIMARY KEY (id),

    CONSTRAINT ops_chk_mtd_sez_all_uk
        UNIQUE (id_sezione, id_tipo_documento),

    CONSTRAINT ops_chk_mtd_sez_all_fl_ck
        CHECK (
            fl_obbligatorio IN ('YES','NO')
            AND fl_richiede_firma IN ('YES','NO')
            AND fl_sostituibile IN ('YES','NO')
        ),

    CONSTRAINT ops_chk_mtd_sez_all_validita_ck
        CHECK (
            dt_fine_validita IS NULL
            OR dt_fine_validita >= dt_inizio_validita
        )
);

-- ============================
-- Foreign keys
-- ============================

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_chk_mtd_sez_all_sezione' AND conrelid = 'eplusop.ops_chk_mtd_sezione_allegato'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_mtd_sezione_allegato ADD CONSTRAINT fk_chk_mtd_sez_all_sezione FOREIGN KEY (id_sezione)
REFERENCES eplusop.ops_chk_mtd_sezione(id)
ON DELETE CASCADE;$ddl$;
    END IF;
END
$release$;

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_chk_mtd_sez_all_tipo_doc' AND conrelid = 'eplusop.ops_chk_mtd_sezione_allegato'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_mtd_sezione_allegato ADD CONSTRAINT fk_chk_mtd_sez_all_tipo_doc FOREIGN KEY (id_tipo_documento)
REFERENCES eplusop.apl_mtd_doc_tipi_documento(id);$ddl$;
    END IF;
END
$release$;

-- ============================
-- Indici
-- ============================

CREATE INDEX IF NOT EXISTS ops_chk_mtd_sez_all_sezione_idx
    ON eplusop.ops_chk_mtd_sezione_allegato (id_sezione);

CREATE INDEX IF NOT EXISTS ops_chk_mtd_sez_all_tipo_doc_idx
    ON eplusop.ops_chk_mtd_sezione_allegato (id_tipo_documento);

CREATE INDEX IF NOT EXISTS ops_chk_mtd_sez_all_obbl_idx
    ON eplusop.ops_chk_mtd_sezione_allegato (fl_obbligatorio)
    WHERE fl_obbligatorio = 'YES';

CREATE INDEX IF NOT EXISTS ops_chk_mtd_sez_all_validi_idx
    ON eplusop.ops_chk_mtd_sezione_allegato (dt_inizio_validita, dt_fine_validita);

-- ============================
-- Commenti tabella
-- ============================

COMMENT ON TABLE eplusop.ops_chk_mtd_sezione_allegato
IS 'Metadati degli allegati richiesti per una sezione di checklist/emendamento. Definisce quali tipi documento sono attesi, se obbligatori, se richiedono firma e il loro ordine di presentazione. Utilizzata per la generazione preventiva delle istanze di allegato a runtime.';

-- ============================
-- Commenti colonne
-- ============================

COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione_allegato.id
IS 'Identificativo univoco del metadato di allegato di sezione.';

COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione_allegato.id_sezione
IS 'Riferimento alla sezione (variazione/checklist) a cui l’allegato è associato.';

COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione_allegato.id_tipo_documento
IS 'Tipo documento richiesto, definito nei metadati generici dei documenti di progetto.';

COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione_allegato.fl_obbligatorio
IS 'YES/NO: indica se l’allegato è obbligatorio per la sezione. La mancanza blocca il completamento o le transizioni di stato.';

COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione_allegato.fl_richiede_firma
IS 'YES/NO: indica se il documento deve essere firmato digitalmente per essere considerato valido.';

COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione_allegato.fl_sostituibile
IS 'YES/NO: indica se il documento può essere sostituito dopo il primo upload.';

COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione_allegato.nr_ordine
IS 'Ordine di visualizzazione dell’allegato all’interno della sezione.';

COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione_allegato.nt_note
IS 'Note descrittive o operative sull’allegato, utilizzabili dal frontend o dall’istruttoria.';

COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione_allegato.dt_inizio_validita
IS 'Data di inizio validità della richiesta di allegato.';

COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione_allegato.dt_fine_validita
IS 'Data di fine validità della richiesta di allegato.';

----------------------------------------------------------------

CREATE TABLE IF NOT EXISTS eplusop.ops_chk_ist_allegato (

    -- ============================
    -- Identità
    -- ============================
    id uuid DEFAULT gen_random_uuid() NOT NULL,

    -- ============================
    -- Relazioni strutturali
    -- ============================
    id_chk_ist uuid NOT NULL,              -- Istanza checklist / emendamento
    id_sezione uuid NOT NULL,               -- Sezione funzionale
    id_tipo_documento uuid NOT NULL,        -- Tipo documento (metadato)

    -- ============================
    -- Documento caricato
    -- ============================
    id_registro_documenti uuid NULL,        -- Documento effettivamente caricato (NULL finché non caricato)

    -- ============================
    -- Stato allegato
    -- ============================
    fl_obbligatorio varchar(3) DEFAULT 'YES' NOT NULL,
    fl_presente varchar(3) DEFAULT 'NO' NOT NULL,
    fl_valido varchar(3) DEFAULT 'NO' NOT NULL,

    -- ============================
    -- Audit
    -- ============================
    ts_creazione timestamp DEFAULT now() NOT NULL,
    ts_ultimo_aggiornamento timestamp DEFAULT now() NOT NULL,
    id_utente_ultimo_aggiornamento uuid NULL,

    -- ============================
    -- Vincoli
    -- ============================
    CONSTRAINT ops_chk_ist_allegato_pk
        PRIMARY KEY (id),

    CONSTRAINT ops_chk_ist_allegato_uk
        UNIQUE (id_chk_ist, id_sezione, id_tipo_documento),

    CONSTRAINT ops_chk_ist_allegato_fl_ck
        CHECK (
            fl_obbligatorio IN ('YES','NO')
            AND fl_presente IN ('YES','NO')
            AND fl_valido IN ('YES','NO')
        )
);

-- ============================
-- Foreign keys
-- ============================

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_chk_ist_allegato_ist' AND conrelid = 'eplusop.ops_chk_ist_allegato'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_ist_allegato ADD CONSTRAINT fk_chk_ist_allegato_ist FOREIGN KEY (id_chk_ist)
REFERENCES eplusop.ops_chk_ist(id)
ON DELETE CASCADE;$ddl$;
    END IF;
END
$release$;

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_chk_ist_allegato_sezione' AND conrelid = 'eplusop.ops_chk_ist_allegato'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_ist_allegato ADD CONSTRAINT fk_chk_ist_allegato_sezione FOREIGN KEY (id_sezione)
REFERENCES eplusop.ops_chk_mtd_sezione(id);$ddl$;
    END IF;
END
$release$;

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_chk_ist_allegato_tipo_doc' AND conrelid = 'eplusop.ops_chk_ist_allegato'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_ist_allegato ADD CONSTRAINT fk_chk_ist_allegato_tipo_doc FOREIGN KEY (id_tipo_documento)
REFERENCES eplusop.apl_mtd_doc_tipi_documento(id);$ddl$;
    END IF;
END
$release$;

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_chk_ist_allegato_documento' AND conrelid = 'eplusop.ops_chk_ist_allegato'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_ist_allegato ADD CONSTRAINT fk_chk_ist_allegato_documento FOREIGN KEY (id_registro_documenti)
REFERENCES eplusop.ops_ist_doc_registro_documenti(id);$ddl$;
    END IF;
END
$release$;

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_chk_ist_allegato_usr_upd' AND conrelid = 'eplusop.ops_chk_ist_allegato'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_ist_allegato ADD CONSTRAINT fk_chk_ist_allegato_usr_upd FOREIGN KEY (id_utente_ultimo_aggiornamento)
REFERENCES eplusop.lgn_ist_usr_users(id);$ddl$;
    END IF;
END
$release$;

-- ============================
-- Indici
-- ============================

CREATE INDEX IF NOT EXISTS ops_chk_ist_allegato_ist_idx
    ON eplusop.ops_chk_ist_allegato (id_chk_ist);

CREATE INDEX IF NOT EXISTS ops_chk_ist_allegato_sezione_idx
    ON eplusop.ops_chk_ist_allegato (id_sezione);

CREATE INDEX IF NOT EXISTS ops_chk_ist_allegato_tipo_doc_idx
    ON eplusop.ops_chk_ist_allegato (id_tipo_documento);

CREATE INDEX IF NOT EXISTS ops_chk_ist_allegato_doc_idx
    ON eplusop.ops_chk_ist_allegato (id_registro_documenti);

CREATE INDEX IF NOT EXISTS ops_chk_ist_allegato_obbl_idx
    ON eplusop.ops_chk_ist_allegato (fl_obbligatorio)
    WHERE fl_obbligatorio = 'YES';

-- ============================
-- Commenti tabella
-- ============================

COMMENT ON TABLE eplusop.ops_chk_ist_allegato
IS 'Istanze operative degli allegati richiesti per una checklist o un emendamento. Le righe sono create preventivamente sulla base dei metadati di sezione e tipo documento; il documento effettivo viene associato successivamente tramite upload. Utilizzata per validazioni di workflow, firma e audit.';

-- ============================
-- Commenti colonne
-- ============================

COMMENT ON COLUMN eplusop.ops_chk_ist_allegato.id
IS 'Identificativo univoco dell’istanza di allegato.';

COMMENT ON COLUMN eplusop.ops_chk_ist_allegato.id_chk_ist
IS 'Riferimento all’istanza di checklist/emendamento a cui l’allegato appartiene.';

COMMENT ON COLUMN eplusop.ops_chk_ist_allegato.id_sezione
IS 'Sezione funzionale della checklist/emendamento che richiede l’allegato.';

COMMENT ON COLUMN eplusop.ops_chk_ist_allegato.id_tipo_documento
IS 'Tipo documento richiesto, definito nei metadati generici dei documenti (apl_mtd_doc_tipi_documento).';

COMMENT ON COLUMN eplusop.ops_chk_ist_allegato.id_registro_documenti
IS 'Documento caricato dall’utente. NULL finché il file non viene effettivamente caricato.';

COMMENT ON COLUMN eplusop.ops_chk_ist_allegato.fl_obbligatorio
IS 'YES/NO: indica se l’allegato è obbligatorio per la sezione e per il workflow corrente.';

COMMENT ON COLUMN eplusop.ops_chk_ist_allegato.fl_presente
IS 'YES/NO: indica se il documento è stato caricato (id_registro_documenti valorizzato).';

COMMENT ON COLUMN eplusop.ops_chk_ist_allegato.fl_valido
IS 'YES/NO: indica se il documento caricato ha superato i controlli di validità (firma, formato, regole di tipo documento).';

COMMENT ON COLUMN eplusop.ops_chk_ist_allegato.ts_creazione
IS 'Timestamp di creazione dell’istanza di allegato.';

COMMENT ON COLUMN eplusop.ops_chk_ist_allegato.ts_ultimo_aggiornamento
IS 'Timestamp dell’ultimo aggiornamento dell’istanza di allegato.';

COMMENT ON COLUMN eplusop.ops_chk_ist_allegato.id_utente_ultimo_aggiornamento
IS 'Utente che ha effettuato l’ultima operazione sull’allegato (upload, sostituzione, validazione).';

------------------------------------------

CREATE TABLE IF NOT EXISTS eplusop.ops_chk_cfg_abilitazioni_sezione (

    -- ============================
    -- Identità
    -- ============================
    id uuid NOT NULL,

    -- ============================
    -- Sezione (variazione FE)
    -- ============================
    id_sezione uuid NOT NULL,
    -- FK verso ops_chk_mtd_sezione

    -- ============================
    -- Contesto progetto
    -- ============================
    yr_call int4 NULL,
    cd_round varchar(3) NULL,
    cd_settore varchar(3) NULL,
    cd_ka varchar(5) NULL,

    -- ============================
    -- Stato abilitazione
    -- ============================
    fl_abilitato varchar(3) NOT NULL DEFAULT 'YES',

    -- ============================
    -- Validità temporale
    -- ============================
    dt_inizio_validita timestamp NOT NULL,
    dt_fine_validita timestamp NULL,

    -- ============================
    -- Vincoli
    -- ============================
    CONSTRAINT ops_chk_cfg_abil_sezione_pk
        PRIMARY KEY (id),

    CONSTRAINT ops_chk_cfg_abil_sezione_fl_ck
        CHECK (fl_abilitato IN ('YES','NO'))
);

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_chk_cfg_abil_sezione' AND conrelid = 'eplusop.ops_chk_cfg_abilitazioni_sezione'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_cfg_abilitazioni_sezione ADD CONSTRAINT fk_chk_cfg_abil_sezione FOREIGN KEY (id_sezione)
REFERENCES eplusop.ops_chk_mtd_sezione(id)
ON DELETE CASCADE;$ddl$;
    END IF;
END
$release$;

CREATE INDEX IF NOT EXISTS ops_chk_cfg_abil_sezione_sezione_idx
    ON eplusop.ops_chk_cfg_abilitazioni_sezione (id_sezione);

CREATE INDEX IF NOT EXISTS ops_chk_cfg_abil_sezione_contesto_idx
    ON eplusop.ops_chk_cfg_abilitazioni_sezione (
        id_sezione,
        fl_abilitato,
        yr_call,
        cd_round,
        cd_settore,
        cd_ka
    );

CREATE INDEX IF NOT EXISTS ops_chk_cfg_abil_sezione_validita_idx
    ON eplusop.ops_chk_cfg_abilitazioni_sezione (
        dt_inizio_validita,
        dt_fine_validita
    );

COMMENT ON TABLE eplusop.ops_chk_cfg_abilitazioni_sezione
IS 'Configurazione di abilitazione FE delle sezioni (variazioni). Definisce se una sezione è visualizzabile in base al contesto progetto (call, round, settore, KA) e al periodo di validità.';

COMMENT ON COLUMN eplusop.ops_chk_cfg_abilitazioni_sezione.id_sezione
IS 'Sezione (OpsChkMtdSezione) a cui si applica la regola di abilitazione FE.';

COMMENT ON COLUMN eplusop.ops_chk_cfg_abilitazioni_sezione.yr_call
IS 'Call di riferimento. Se NULL la regola è valida per tutte le call.';

COMMENT ON COLUMN eplusop.ops_chk_cfg_abilitazioni_sezione.cd_round
IS 'Round di riferimento. Se NULL la regola è valida per tutti i round.';

COMMENT ON COLUMN eplusop.ops_chk_cfg_abilitazioni_sezione.cd_settore
IS 'Settore di riferimento. Se NULL la regola è valida per tutti i settori.';

COMMENT ON COLUMN eplusop.ops_chk_cfg_abilitazioni_sezione.cd_ka
IS 'Key Action (KA) di riferimento. Se NULL la regola è valida per tutte le KA.';

COMMENT ON COLUMN eplusop.ops_chk_cfg_abilitazioni_sezione.fl_abilitato
IS 'YES/NO: indica se la sezione è abilitata alla visualizzazione FE nel contesto specificato.';

COMMENT ON COLUMN eplusop.ops_chk_cfg_abilitazioni_sezione.dt_inizio_validita
IS 'Data di inizio validità della regola di abilitazione.';

COMMENT ON COLUMN eplusop.ops_chk_cfg_abilitazioni_sezione.dt_fine_validita
IS 'Data di fine validità della regola di abilitazione. Se NULL la regola è valida senza scadenza.';

-----------------------------------------------------

/* ============================================================
   Tabella: ops_chk_ist_propagazione
   ============================================================ */

CREATE TABLE IF NOT EXISTS eplusop.ops_chk_ist_propagazione (

    /* ============================
       Identità
       ============================ */
    id uuid NOT NULL DEFAULT gen_random_uuid(),

    /* ============================
       Riferimento istanza
       ============================ */
    id_chk_ist uuid NOT NULL,
    -- FK verso ops_chk_ist(id)
    -- Identifica l’istanza (emendamento in BOZZA) da cui nasce la propagazione

    /* ============================
       Target propagazione
       ============================ */
    cd_project_code_target varchar(50) NOT NULL,
    -- Project Code del progetto target su cui la variazione viene propagata

    /* ============================
       Audit
       ============================ */
    ts_creazione timestamp NOT NULL DEFAULT now(),
    id_utente uuid NOT NULL,

    /* ============================
       Vincoli
       ============================ */
    CONSTRAINT ops_chk_ist_propagazione_pk
        PRIMARY KEY (id),

    CONSTRAINT ops_chk_ist_propagazione_uk
        UNIQUE (id_chk_ist, cd_project_code_target)
);

----------------------------------------------------------------
-- Foreign keys
----------------------------------------------------------------

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_chk_ist_propagazione_chk_ist' AND conrelid = 'eplusop.ops_chk_ist_propagazione'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_ist_propagazione ADD CONSTRAINT fk_chk_ist_propagazione_chk_ist FOREIGN KEY (id_chk_ist)
REFERENCES eplusop.ops_chk_ist(id)
ON DELETE CASCADE;$ddl$;
    END IF;
END
$release$;

DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_chk_ist_propagazione_usr' AND conrelid = 'eplusop.ops_chk_ist_propagazione'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_chk_ist_propagazione ADD CONSTRAINT fk_chk_ist_propagazione_usr FOREIGN KEY (id_utente)
REFERENCES eplusop.lgn_ist_usr_users(id);$ddl$;
    END IF;
END
$release$;

----------------------------------------------------------------
-- Indici
----------------------------------------------------------------

CREATE INDEX IF NOT EXISTS ops_chk_ist_prop_chk_ist_idx
    ON eplusop.ops_chk_ist_propagazione (id_chk_ist);

CREATE INDEX IF NOT EXISTS ops_chk_ist_prop_project_code_idx
    ON eplusop.ops_chk_ist_propagazione (cd_project_code_target);

----------------------------------------------------------------
-- Commenti
----------------------------------------------------------------

COMMENT ON TABLE eplusop.ops_chk_ist_propagazione
IS 'Propagazioni operative di un’istanza ops_chk_ist verso altri Project Code target. La propagazione è configurata in fase di lavorazione (BOZZA) e applicata prima dell’invio definitivo. Non rappresenta uno storico di dominio.';

COMMENT ON COLUMN eplusop.ops_chk_ist_propagazione.id
IS 'Identificativo univoco della propagazione di istanza.';

COMMENT ON COLUMN eplusop.ops_chk_ist_propagazione.id_chk_ist
IS 'Identificativo dell’istanza ops_chk_ist da cui ha origine la propagazione.';

COMMENT ON COLUMN eplusop.ops_chk_ist_propagazione.cd_project_code_target
IS 'Project Code del progetto target su cui la variazione/emendamento viene propagata.';

COMMENT ON COLUMN eplusop.ops_chk_ist_propagazione.ts_creazione
IS 'Timestamp di creazione della propagazione.';

COMMENT ON COLUMN eplusop.ops_chk_ist_propagazione.id_utente
IS 'Identificativo dell’utente che ha configurato la propagazione.';

------------------------------------------

CREATE OR REPLACE VIEW eplusop.vw_ops_chk_ist_stato_corrente AS
SELECT DISTINCT ON (s.id_ist)
    s.id_ist,
    s.id_stato,
    m.cd_stato,
    m.dl_stato,
    m.fl_stato_chiusura,
    s.ts_stato,
    s.id_utente,
    s.id_ruolo,
    s.nt_note
FROM eplusop.ops_chk_ist_stato s
JOIN eplusop.ops_chk_mtd_stato m ON m.id = s.id_stato
ORDER BY s.id_ist, s.ts_stato DESC;

-------------------------------------------------

-- eplusop.vw_ops_chk_valori_full source

CREATE OR REPLACE VIEW eplusop.vw_ops_chk_valori_full
AS SELECT v.id AS id_valore,
    v.id_ist,
    v.id_campo,
    c.cd_campo,
    c.dl_label,
    c.fl_obbligatorio,
    c.fl_da_confermare,
    s.fl_minor_change,
    c.tp_dato,
    c.nr_ordine,
    s.id AS id_sezione,
    s.cd_sezione,
    g.id AS id_gruppo,
    g.cd_gruppo,
    t.id AS id_tipo,
    t.cd_tipo,
    v.vl_valore,
    v.vl_valore_iniziale,
    v.esito_an,
    v.note_an,
    v.nr_indice_sezione,
    v.ts_aggiornamento,
    v.id_utente_aggiornamento
   FROM ops_chk_ist_valore v
     JOIN ops_chk_mtd_campo c ON c.id = v.id_campo AND v.id_campo IS NOT NULL AND c.fl_attivo::text = 'YES'::text AND (c.dt_fine_validita IS NULL OR c.dt_fine_validita >= now())
     JOIN ops_chk_mtd_sezione s ON s.id = c.id_sezione
     JOIN ops_chk_mtd_gruppo g ON g.id = s.id_gruppo
     JOIN ops_chk_mtd_tipo t ON t.id = g.id_tipo;

-----------------------------------------


----------------------------------------------
DO $release$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ops_ist_doc_registro_documenti_tp_entita_ck' AND conrelid = 'eplusop.ops_ist_doc_registro_documenti'::regclass) THEN
        EXECUTE $ddl$ALTER TABLE eplusop.ops_ist_doc_registro_documenti ADD CONSTRAINT ops_ist_doc_registro_documenti_tp_entita_ck CHECK (
    tp_entita::text = ANY (ARRAY[
        'REGISTRO_CANDIDATURE',
        'ALLEGATI_RICHIESTA',
        'DOCUMENTI_PROGETTO',
        'REGISTRO_ANOMALIE',
        'DOCUMENTI_GAD',
        'ALLEGATI_MODELLI',
        'ALLEGATI_ACCORDI',
        'DECRETI',
        'REGISTRO_EMENDAMENTI'
    ]::text[])
);$ddl$;
    END IF;
END
$release$;

---------------------------------------

CREATE OR REPLACE FUNCTION eplusop.fn_ops_chk_ist_stato_audit()
RETURNS trigger AS
$$
BEGIN

    -- Caso INSERT → crea prima riga storico
    IF TG_OP = 'INSERT' THEN

        INSERT INTO eplusop.ops_chk_ist_stato (
            id_ist,
            id_stato,
            ts_stato,
            id_utente
        )
        VALUES (
            NEW.id,
            NEW.id_stato_corrente,
            now(),
            NEW.id_utente_creazione
        ) ON CONFLICT DO NOTHING;

        RETURN NEW;
    END IF;

    -- Caso UPDATE stato
    IF TG_OP = 'UPDATE' THEN

        IF NEW.id_stato_corrente IS DISTINCT FROM OLD.id_stato_corrente THEN

            INSERT INTO eplusop.ops_chk_ist_stato (
                id_ist,
                id_stato,
                ts_stato,
                id_utente
            )
            VALUES (
                NEW.id,
                NEW.id_stato_corrente,
                now(),
                NEW.id_utente_ultimo_aggiornamento
            ) ON CONFLICT DO NOTHING;

        END IF;

        RETURN NEW;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-------------------------------------------------

CREATE TRIGGER trg_ops_chk_ist_stato_audit
AFTER INSERT OR UPDATE
ON eplusop.ops_chk_ist
FOR EACH ROW
EXECUTE FUNCTION eplusop.fn_ops_chk_ist_stato_audit();

/* ======================================================================
   TABELLA: OPS_CHK_CFG_TIPO_SEZIONE
   SCOPO:
   Tabella di configurazione che associa le sezioni di checklist
   ai tipi di variazione.

   Permette di costruire dinamicamente la checklist da presentare
   all'utente in base al tipo di variazione selezionato.

   STRUTTURA LOGICA:

   TIPO VARIAZIONE (ops_chk_mtd_tipo)
            ↓
   CONFIGURAZIONE SEZIONI (ops_chk_cfg_tipo_sezione)
            ↓
   SEZIONI CHECKLIST (ops_chk_mtd_sezione)
            ↓
   ITEM CHECKLIST (ops_chk_mtd_campo)
            ↓
   VRIAZIONE SEZIONE (ops_chk_cfg_variazione_sezione)

   ESEMPIO:

   Tipo variazione: CAMBIO_DATI_ORGANIZZAZIONE
      → sezione: VARIAZIONI PER INTEGRAZIONI DI DENOMINAZIONE
      → sezione: VARIAZIONI PER INTEGRAZIONI DI CAMBIO OID
      → sezione: VARIAZIONI PER INTEGRAZIONI DI CAMBIO INDIRIZZO

   NOTE:
   - una sezione può essere associata a più tipi di variazione
   - un tipo di variazione può avere più sezioni
   - il flag fl_attiva consente di disattivare una configurazione
     senza eliminare il record
   ====================================================================== */

CREATE TABLE IF NOT EXISTS eplusop.ops_chk_cfg_tipo_sezione (

    /* Identificativo univoco della configurazione */
    id uuid PRIMARY KEY,

    /* Identificativo del tipo di checklist / tipo variazione */
    id_tipo uuid NOT NULL,

    /* Identificativo della sezione di checklist */
    id_sezione uuid NOT NULL,

    /* Flag di attivazione configurazione */
    fl_attiva varchar(3) DEFAULT 'YES' NOT NULL,

    /* ==================================================================
       VINCOLI
       ================================================================== */

    /* Associazione con il tipo di checklist / variazione */
    CONSTRAINT fk_ops_chk_cfg_tipo_sezione_tipo
        FOREIGN KEY (id_tipo)
        REFERENCES eplusop.ops_chk_mtd_tipo(id),

    /* Associazione con la sezione di checklist */
    CONSTRAINT fk_ops_chk_cfg_tipo_sezione_sezione
        FOREIGN KEY (id_sezione)
        REFERENCES eplusop.ops_chk_mtd_sezione(id),

    /* Valori ammessi per il flag di attivazione */
    CONSTRAINT chk_ops_chk_cfg_tipo_sezione_fl_attiva
        CHECK (fl_attiva IN ('YES','NO')),

    /* Evita duplicazioni della stessa configurazione */
    CONSTRAINT uk_ops_chk_cfg_tipo_sezione
        UNIQUE (id_tipo, id_sezione)

);


/* ======================================================================
   COMMENTI TABELLA
   ====================================================================== */

COMMENT ON TABLE eplusop.ops_chk_cfg_tipo_sezione IS
'Configurazione delle sezioni di checklist attive per ciascun tipo di variazione.';


COMMENT ON COLUMN eplusop.ops_chk_cfg_tipo_sezione.id IS
'Identificativo univoco della configurazione';


COMMENT ON COLUMN eplusop.ops_chk_cfg_tipo_sezione.id_tipo IS
'Riferimento al tipo di checklist / tipo variazione (ops_chk_mtd_tipo)';


COMMENT ON COLUMN eplusop.ops_chk_cfg_tipo_sezione.id_sezione IS
'Riferimento alla sezione della checklist (ops_chk_mtd_sezione)';


COMMENT ON COLUMN eplusop.ops_chk_cfg_tipo_sezione.fl_attiva IS
'Flag che indica se la configurazione è attiva (YES/NO)';


/* ======================================================================
   INDICE PER OTTIMIZZARE LA COSTRUZIONE DINAMICA DELLA CHECKLIST
   ====================================================================== */

CREATE INDEX IF NOT EXISTS idx_ops_chk_cfg_tipo_sezione_tipo
ON eplusop.ops_chk_cfg_tipo_sezione (id_tipo);


CREATE TABLE IF NOT EXISTS eplusop.ops_chk_cfg_variazione_sezione
(
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    id_variazione uuid NOT NULL,
    id_sezione uuid NOT NULL,
    fl_attiva varchar(3) NOT NULL DEFAULT 'YES',

    CONSTRAINT pk_ops_chk_cfg_variazione_sezione
        PRIMARY KEY (id),

    CONSTRAINT fk_cfg_var_sezione_variazione
        FOREIGN KEY (id_variazione)
        REFERENCES eplusop.ops_chk_mtd_campo(id),

    CONSTRAINT fk_cfg_var_sezione_sezione
        FOREIGN KEY (id_sezione)
        REFERENCES eplusop.ops_chk_mtd_sezione(id),

    CONSTRAINT uk_cfg_variazione_sezione
        UNIQUE (id_variazione, id_sezione)
);

COMMENT ON TABLE eplusop.ops_chk_cfg_variazione_sezione IS
'Configurazione delle sezioni checklist attivate in funzione della variazione selezionata';

COMMENT ON COLUMN eplusop.ops_chk_cfg_variazione_sezione.id IS
'Identificativo univoco della configurazione';

COMMENT ON COLUMN eplusop.ops_chk_cfg_variazione_sezione.id_variazione IS
'Riferimento al campo della checklist che rappresenta la variazione selezionata';

COMMENT ON COLUMN eplusop.ops_chk_cfg_variazione_sezione.id_sezione IS
'Sezione della checklist da attivare quando viene selezionata la variazione';

COMMENT ON COLUMN eplusop.ops_chk_cfg_variazione_sezione.fl_attiva IS
'Flag di attivazione della configurazione (YES/NO)';

------------------------------


CREATE OR REPLACE VIEW eplusop.vw_ops_chk_ist_sezioni_richieste AS
SELECT DISTINCT
    chk_checklist.id AS id_ist,
    s.id AS id_sezione,
    s.cd_sezione,
    s.fl_minor_change,
    s.fl_richiede_emendamento,
    s.id_gruppo
FROM eplusop.ops_chk_ist chk_emendamento
JOIN eplusop.ops_chk_ist_valore v
    ON v.id_ist = chk_emendamento.id
JOIN eplusop.ops_chk_cfg_variazione_sezione vs
    ON vs.id_variazione = v.id_campo
   AND vs.fl_attiva = 'YES'
JOIN eplusop.ops_chk_mtd_sezione s
    ON s.id = vs.id_sezione
-- recupero checklist della stessa entità
JOIN eplusop.ops_chk_ist chk_checklist
    ON chk_checklist.id_entita = chk_emendamento.id_entita
-- filtro tipo checklist
JOIN eplusop.ops_chk_mtd_tipo t
    ON t.id = chk_checklist.id_tipo
   AND t.tp_tipo = 'CHECKLIST';

------------------------------------------------

CREATE OR REPLACE VIEW eplusop.vw_ops_chk_ist_checklist_items AS
SELECT 
    i.id_ist,
    i.id_sezione,
    i.cd_sezione,
    c.id AS id_campo,
    c.cd_campo,
    c.dl_label,
    c.fl_obbligatorio,
    i.fl_minor_change,
    c.nr_ordine,
    c.tp_dato
FROM vw_ops_chk_ist_sezioni_richieste i
JOIN ops_chk_mtd_campo c 
    ON c.id_sezione = i.id_sezione 
    AND c.fl_attivo::text = 'YES'::text 
    AND (c.dt_fine_validita IS NULL OR c.dt_fine_validita >= now());


-- ============================================================
-- SEZIONE 3: release/01_ddl/03_incrementali_emendamenti.sql
-- ============================================================

-- RELEASE CANDIDATE - ALTER INCREMENTALI EMENDAMENTI
-- Derivato da REL10.0/02_dml/100 - Alters.sql.
-- Add column e indici ripetibili; vincoli aggiunti solo se assenti.

ALTER TABLE eplusop.apl_mtd_doc_tipi_documento ADD COLUMN IF NOT EXISTS in_num_firme_richieste_sup int4 NULL;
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


-- ============================================================
-- SEZIONE 4: release/01_ddl/02_report.sql
-- ============================================================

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


-- ============================================================
-- SEZIONE 5: release/03_emendamenti/01_rotte_backend.sql
-- ============================================================

-- ============================================================
-- Release SQL - Emendamenti
-- Rotte backend
-- Compatibile con PostgreSQL 12.4
-- ============================================================

-- Eliminazione allegati delle variazioni Emendamenti
INSERT INTO eplusop.rol_mtd_pfl_routes
(
    id,
    pt_route,
    tp_route,
    tp_is_entry_point,
    id_function,
    tp_logical_deletion,
    nt_notes,
    fl_unprotected
)
VALUES
(
    'b8f2a1c4-6d3e-4f5a-9c7b-1e2d3f4a5b6c'::uuid,
    '/api/emendamenti/variazioni/attachments/delete/*',
    'BACKEND',
    'NO',
    'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid,
    'NO',
    NULL,
    'NO'
)
ON CONFLICT (id) DO NOTHING;


-- ============================================================
-- SEZIONE 6: release/99_verifiche/02_postflight.sql
-- ============================================================

-- ============================================================
-- POST-FLIGHT DEL RILASCIO EPLUSOP
-- Compatibile con PostgreSQL 12.4
-- Solo lettura.
-- ============================================================

-- Tabelle principali e numero di righe visibili.
SELECT
    c.relname AS tabella,
    c.reltuples::bigint AS stima_righe
FROM pg_class c
JOIN pg_namespace n ON n.oid = c.relnamespace
WHERE n.nspname = 'eplusop'
  AND c.relkind = 'r'
  AND c.relname IN (
      'rol_mtd_pfl_routes',
      'ops_chk_mtd_tipo',
      'ops_chk_mtd_gruppo',
      'ops_chk_mtd_sezione',
      'ops_chk_mtd_campo',
      'ops_chk_mtd_campo_rule',
      'ops_chk_mtd_stato',
      'ops_chk_ist',
      'ops_chk_ist_stato',
      'ops_chk_ist_valore',
      'ops_chk_ist_checklist',
      'ops_chk_mtd_workflow',
      'ops_chk_mtd_sezione_allegato',
      'ops_chk_ist_allegato',
      'ops_chk_cfg_abilitazioni_sezione',
      'ops_chk_ist_propagazione',
      'ops_chk_cfg_tipo_sezione',
      'ops_chk_cfg_variazione_sezione',
      'ops_prg_rip_cfg_reports_intermedi',
      'ops_prg_rip_distinte',
      'ops_prg_rip_reports_intermedi'
  )
ORDER BY c.relname;

-- Verifica della rotta introdotta per la cancellazione allegati variazioni.
SELECT
    id,
    pt_route,
    tp_route,
    tp_is_entry_point,
    id_function,
    tp_logical_deletion,
    fl_unprotected
FROM eplusop.rol_mtd_pfl_routes
WHERE id = 'b8f2a1c4-6d3e-4f5a-9c7b-1e2d3f4a5b6c'::uuid;

-- Verifica oggetti applicativi: viste e funzioni presenti nello schema.
SELECT table_name AS nome, 'VIEW' AS tipo
FROM information_schema.views
WHERE table_schema = 'eplusop'
  AND table_name LIKE 'vw_ops_chk_%'
ORDER BY table_name;

SELECT routine_name AS nome, routine_type AS tipo
FROM information_schema.routines
WHERE routine_schema = 'eplusop'
ORDER BY routine_name;


COMMIT;
