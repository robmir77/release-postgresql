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
