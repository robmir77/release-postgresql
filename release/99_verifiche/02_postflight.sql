-- ============================================================
-- POST-FLIGHT DEL RILASCIO EPLUSOP
-- Target produzione: PostgreSQL 12.4
-- Test Docker ammesso: PostgreSQL 17.x
-- Eseguire DOPO il completamento di 00_release_dbeaver.sql.
--
-- SCRIPT DI SOLA LETTURA:
--   * non crea oggetti;
--   * non modifica dati o configurazioni;
--   * non esegue ANALYZE/VACUUM;
--   * segnala le anomalie da approfondire.
--
-- Le tabelle opzionali (ad es. istanze generate da configurazioni)
-- non sono considerate obbligatorie: la loro assenza non è un errore
-- automatico. I risultati vanno letti insieme alle fonti REL11 e
-- alle specifiche funzionali del rilascio.
-- Compatibile con PostgreSQL 12.4.
-- ============================================================

-- 0. Contesto database/versione.
SELECT
    current_database() AS database,
    current_schema() AS current_schema,
    current_setting('server_version') AS versione_postgresql,
    CASE
        WHEN current_setting('server_version_num')::integer BETWEEN 120000 AND 129999
            THEN 'OK - versione di produzione attesa'
        WHEN current_setting('server_version_num')::integer BETWEEN 170000 AND 179999
            THEN 'WARNING - test Docker; ripetere su PostgreSQL 12.4'
        ELSE 'ERROR - versione fuori dal perimetro previsto'
    END AS esito_versione,
    EXISTS (
        SELECT 1
        FROM information_schema.schemata
        WHERE schema_name = 'eplusop'
    ) AS schema_eplusop_presente;

-- 1. Inventario degli oggetti applicativi nello schema.
SELECT
    c.relkind AS tipo_oggetto,
    CASE c.relkind
        WHEN 'r' THEN 'TABELLA'
        WHEN 'p' THEN 'TABELLA PARTIZIONATA'
        WHEN 'v' THEN 'VISTA'
        WHEN 'm' THEN 'VISTA MATERIALIZZATA'
        WHEN 'S' THEN 'SEQUENZA'
        WHEN 'f' THEN 'TABELLA FOREIGN'
        ELSE c.relkind::text
    END AS descrizione,
    COUNT(*) AS totale
FROM pg_class c
JOIN pg_namespace n ON n.oid = c.relnamespace
WHERE n.nspname = 'eplusop'
GROUP BY c.relkind
ORDER BY c.relkind;

-- 2. Riepilogo dei vincoli.
SELECT
    CASE con.contype
        WHEN 'c' THEN 'CHECK'
        WHEN 'f' THEN 'FOREIGN KEY'
        WHEN 'p' THEN 'PRIMARY KEY'
        WHEN 'u' THEN 'UNIQUE'
        WHEN 'x' THEN 'EXCLUSION'
        ELSE con.contype::text
    END AS tipo_vincolo,
    COUNT(*) AS totale,
    COUNT(*) FILTER (WHERE NOT con.convalidated) AS non_validati
FROM pg_constraint con
JOIN pg_namespace n ON n.oid = con.connamespace
WHERE n.nspname = 'eplusop'
GROUP BY con.contype
ORDER BY con.contype;

-- 3. Vincoli non validati: il risultato atteso è zero righe.
SELECT
    conrelid::regclass AS tabella,
    conname AS vincolo,
    CASE contype
        WHEN 'f' THEN 'FOREIGN KEY'
        WHEN 'c' THEN 'CHECK'
        ELSE contype::text
    END AS tipo,
    pg_get_constraintdef(oid) AS definizione
FROM pg_constraint
WHERE connamespace = 'eplusop'::regnamespace
  AND NOT convalidated
ORDER BY conrelid::regclass::text, conname;

-- 4. Tabelle applicative principali e stima delle righe.
-- La stima reltuples è aggiornata dall'ultimo ANALYZE e non è un conteggio esatto.
SELECT
    c.relname AS tabella,
    c.reltuples::bigint AS stima_righe,
    CASE
        WHEN c.reltuples < 0 THEN 'STATISTICHE NON DISPONIBILI'
        ELSE 'STIMA'
    END AS tipo_valore
FROM pg_class c
JOIN pg_namespace n ON n.oid = c.relnamespace
WHERE n.nspname = 'eplusop'
  AND c.relkind IN ('r', 'p')
  AND (
      c.relname LIKE 'ops_chk_%'
      OR c.relname LIKE 'ops_prg_rip_%'
      OR c.relname LIKE 'rol_mtd_pfl_%'
      OR c.relname LIKE 'apl_mtd_doc_%'
      OR c.relname = 'ops_pic_cfg_tipo_richieste'
  )
ORDER BY c.relname;

-- 5. Oggetti mancanti rispetto alle famiglie attese.
-- NOTA: la lista è orientativa; alcune tabelle di istanza/configurazione
-- possono essere legittimamente assenti se la relativa funzionalità non
-- viene configurata o utilizzata nell'ambiente.
WITH attesi(nome, famiglia, obbligatorieta) AS (
    VALUES
      ('rol_mtd_pfl_functions', 'Sicurezza e navigazione', 'CORE'),
      ('rol_mtd_pfl_routes', 'Sicurezza e navigazione', 'CORE'),
      ('ops_chk_mtd_tipo', 'Metadati checklist/emendamenti', 'CORE'),
      ('ops_chk_mtd_gruppo', 'Metadati checklist/emendamenti', 'CORE'),
      ('ops_chk_mtd_sezione', 'Metadati checklist/emendamenti', 'CORE'),
      ('ops_chk_mtd_campo', 'Metadati checklist/emendamenti', 'CORE'),
      ('ops_chk_mtd_campo_rule', 'Metadati checklist/emendamenti', 'CORE'),
      ('ops_chk_mtd_stato', 'Metadati checklist/emendamenti', 'CORE'),
      ('ops_chk_mtd_workflow', 'Metadati checklist/emendamenti', 'CORE'),
      ('ops_chk_mtd_sezione_allegato', 'Metadati checklist/emendamenti', 'CORE'),
      ('ops_chk_ist', 'Istanze checklist/emendamenti', 'CONDIZIONALE'),
      ('ops_chk_ist_stato', 'Istanze checklist/emendamenti', 'CONDIZIONALE'),
      ('ops_chk_ist_valore', 'Istanze checklist/emendamenti', 'CONDIZIONALE'),
      ('ops_chk_ist_checklist', 'Istanze checklist/emendamenti', 'CONDIZIONALE'),
      ('ops_chk_ist_allegato', 'Istanze checklist/emendamenti', 'CONDIZIONALE'),
      ('ops_chk_ist_propagazione', 'Istanze checklist/emendamenti', 'CONDIZIONALE'),
      ('ops_chk_cfg_abilitazioni_sezione', 'Configurazioni checklist/emendamenti', 'CONDIZIONALE'),
      ('ops_chk_cfg_tipo_sezione', 'Configurazioni checklist/emendamenti', 'CONDIZIONALE'),
      ('ops_chk_cfg_variazione_sezione', 'Configurazioni checklist/emendamenti', 'CONDIZIONALE'),
      ('ops_prg_rip_cfg_reports_intermedi', 'Report intermedi RIP', 'CORE'),
      ('ops_prg_rip_distinte', 'Report intermedi RIP', 'CONDIZIONALE'),
      ('ops_prg_rip_reports_intermedi', 'Report intermedi RIP', 'CONDIZIONALE'),
      ('apl_mtd_doc_tipi_documento', 'Documenti', 'CORE'),
      ('apl_mtd_doc_path_sharepoint', 'Documenti e SharePoint', 'CORE'),
      ('apl_mtd_doc_tipidoc_path', 'Documenti e SharePoint', 'CORE'),
      ('ops_pic_cfg_tipo_richieste', 'Registro richieste', 'CORE')
)
SELECT
    a.famiglia,
    a.nome AS oggetto_atteso,
    a.obbligatorieta,
    CASE
        WHEN to_regclass('eplusop.' || a.nome) IS NOT NULL THEN 'PRESENTE'
        WHEN a.obbligatorieta = 'CORE' THEN 'ERROR - ASSENTE'
        ELSE 'WARNING - ASSENTE/CONDIZIONALE'
    END AS esito
FROM attesi a
ORDER BY
    CASE a.obbligatorieta WHEN 'CORE' THEN 1 ELSE 2 END,
    a.famiglia,
    a.nome;

-- 6. Verifica della rotta backend per la cancellazione degli allegati
-- delle variazioni emendamenti. Il controllo usa il path, non un UUID
-- statico, perché l'identificativo può variare tra ambienti.
SELECT
    id,
    pt_route,
    tp_route,
    tp_is_entry_point,
    id_function,
    tp_logical_deletion,
    fl_unprotected,
    CASE
        WHEN id IS NULL THEN 'ERROR - ROTTA NON TROVATA'
        WHEN tp_route = 'backend'
         AND tp_is_entry_point = 'NO'
         AND tp_logical_deletion = 'NO'
         AND fl_unprotected = 'NO'
            THEN 'OK'
        ELSE 'WARNING - VERIFICARE ATTRIBUTI ROTTA'
    END AS esito
FROM eplusop.rol_mtd_pfl_routes
WHERE pt_route LIKE '/api/emendamenti/variazioni/attachments/delete/%'
ORDER BY pt_route;

-- 7. Eventuali funzioni/rotte con riferimenti mancanti.
-- Le FK valide impediscono normalmente questi casi; la query rende
-- comunque visibile la completezza dei collegamenti dichiarati.
SELECT
    r.id AS id_rotta,
    r.pt_route,
    r.id_function,
    CASE
        WHEN r.id_function IS NULL THEN 'NESSUNA FUNZIONE ASSOCIATA'
        WHEN f.id IS NULL THEN 'ERROR - FUNZIONE NON PRESENTE'
        ELSE 'OK'
    END AS esito
FROM eplusop.rol_mtd_pfl_routes r
LEFT JOIN eplusop.rol_mtd_pfl_functions f ON f.id = r.id_function
WHERE r.id_function IS NOT NULL
  AND f.id IS NULL
ORDER BY r.pt_route;

-- 8. Viste applicative presenti.
SELECT
    table_name AS nome_vista
FROM information_schema.views
WHERE table_schema = 'eplusop'
ORDER BY table_name;

-- 9. Funzioni e procedure applicative presenti.
SELECT
    routine_name AS nome,
    routine_type AS tipo,
    data_type AS tipo_ritorno
FROM information_schema.routines
WHERE routine_schema = 'eplusop'
ORDER BY routine_name, routine_type;

-- 10. Indici non validi: il risultato atteso è zero righe.
SELECT
    schemaname,
    tablename,
    indexname,
    indexdef
FROM pg_indexes
WHERE schemaname = 'eplusop'
  AND indexname IN (
      SELECT ci.relname
      FROM pg_index i
      JOIN pg_class ci ON ci.oid = i.indexrelid
      JOIN pg_namespace ni ON ni.oid = ci.relnamespace
      WHERE ni.nspname = 'eplusop'
        AND (NOT i.indisvalid OR NOT i.indisready)
  )
ORDER BY tablename, indexname;

-- 11. Riepilogo finale sintetico.
SELECT
    (SELECT COUNT(*) FROM pg_class c
      JOIN pg_namespace n ON n.oid = c.relnamespace
      WHERE n.nspname = 'eplusop' AND c.relkind IN ('r','p')) AS tabelle,
    (SELECT COUNT(*) FROM pg_class c
      JOIN pg_namespace n ON n.oid = c.relnamespace
      WHERE n.nspname = 'eplusop' AND c.relkind = 'v') AS viste,
    (SELECT COUNT(*) FROM pg_constraint con
      JOIN pg_namespace n ON n.oid = con.connamespace
      WHERE n.nspname = 'eplusop' AND con.contype = 'f') AS foreign_key,
    (SELECT COUNT(*) FROM pg_constraint con
      JOIN pg_namespace n ON n.oid = con.connamespace
      WHERE n.nspname = 'eplusop' AND NOT con.convalidated) AS vincoli_non_validati,
    (SELECT COUNT(*) FROM pg_index i
      JOIN pg_class ci ON ci.oid = i.indexrelid
      JOIN pg_namespace ni ON ni.oid = ci.relnamespace
      WHERE ni.nspname = 'eplusop'
        AND (NOT i.indisvalid OR NOT i.indisready)) AS indici_non_validi,
    CASE
        WHEN current_setting('server_version_num')::integer BETWEEN 120000 AND 129999
            THEN 'OK - ambiente PostgreSQL 12.x'
        WHEN current_setting('server_version_num')::integer BETWEEN 170000 AND 179999
            THEN 'WARNING - test PostgreSQL 17.x; resta da verificare PostgreSQL 12.4'
        ELSE 'ERROR - versione PostgreSQL fuori perimetro'
    END AS esito_ambiente;
