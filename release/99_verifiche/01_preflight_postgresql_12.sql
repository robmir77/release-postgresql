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
