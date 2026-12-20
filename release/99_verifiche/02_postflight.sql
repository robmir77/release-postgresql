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

-- 3-bis. Verifica puntuale del CHECK sui tipi di entità del registro documenti.
-- Devono essere presenti tutti e 10 i valori previsti dalla DDL di riferimento.
SELECT
    conname AS vincolo,
    pg_get_constraintdef(oid) AS definizione,
    CASE
        WHEN pg_get_constraintdef(oid) LIKE '%REGISTRO_REPORT_INTERMEDI%'
         AND pg_get_constraintdef(oid) LIKE '%REGISTRO_EMENDAMENTI%'
         AND pg_get_constraintdef(oid) LIKE '%DOCUMENTI_PROGETTO%'
            THEN 'OK - definizione aggiornata'
        ELSE 'ERROR - definizione assente o non aggiornata'
    END AS esito
FROM pg_constraint
WHERE conrelid = 'eplusop.ops_ist_doc_registro_documenti'::regclass
  AND conname = 'ops_ist_doc_registro_documenti_tp_entita_ck';

-- 3-ter. Verifica puntuale del CHECK sugli stati degli accordi/convenzioni.
-- Deve essere presente, validato e consentire anche lo stato DIS.
SELECT
    'ops_prg_cnt_accordi_convenzioni_stato_ck' AS vincolo,
    pg_get_constraintdef(con.oid) AS definizione,
    CASE
        WHEN con.oid IS NULL THEN 'ERROR - vincolo assente'
        WHEN NOT con.convalidated THEN 'ERROR - vincolo non validato'
        WHEN pg_get_constraintdef(con.oid) LIKE '%DIS%'
            THEN 'OK - stato DIS ammesso'
        ELSE 'ERROR - stato DIS non ammesso'
    END AS esito
FROM (VALUES (1)) AS atteso(dummy)
LEFT JOIN pg_constraint con
    ON con.conrelid = 'eplusop.ops_prg_cnt_accordi_convenzioni'::regclass
   AND con.conname = 'ops_prg_cnt_accordi_convenzioni_stato_ck';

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
      OR c.relname = 'apl_mtd_rpt_template'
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
      ('apl_mtd_rpt_template', 'Template report/email', 'CORE'),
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
        WHEN tp_route = 'BACKEND'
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

-- 8b. Verifica della struttura delle viste emendamenti.
SELECT
    'vw_ops_chk_valori_full' AS controllo,
    CASE WHEN
        (SELECT count(*) FROM information_schema.columns
         WHERE table_schema='eplusop' AND table_name='vw_ops_chk_valori_full') = 26
        AND EXISTS (
            SELECT 1 FROM information_schema.columns
            WHERE table_schema='eplusop'
              AND table_name='vw_ops_chk_valori_full'
              AND column_name='fl_da_visualizzare'
              AND ordinal_position=26
        )
    THEN 'OK - 26 COLONNE; fl_da_visualizzare IN POSIZIONE 26'
    ELSE 'ERROR - STRUTTURA VISTA NON COERENTE CON TEST'
    END AS esito;

SELECT
    'vw_ops_chk_emendamenti_an' AS controllo,
    CASE WHEN
        (SELECT count(*) FROM information_schema.columns
         WHERE table_schema='eplusop' AND table_name='vw_ops_chk_emendamenti_an') = 16
        AND NOT EXISTS (
            SELECT 1 FROM information_schema.columns
            WHERE table_schema='eplusop'
              AND table_name='vw_ops_chk_emendamenti_an'
              AND column_name IN ('id_creatore','id_autore_stato')
        )
    THEN 'OK - 16 COLONNE COME NEL TEST'
    ELSE 'ERROR - STRUTTURA VISTA NON COERENTE CON TEST'
    END AS esito;

-- 8c. Verifica che la vista sezioni richieste mantenga la logica del TEST.
SELECT
    'vw_ops_chk_ist_sezioni_richieste' AS controllo,
    CASE WHEN pg_get_viewdef(to_regclass('eplusop.vw_ops_chk_ist_sezioni_richieste'), true)
                   NOT ILIKE '%JOIN ops_chk_mtd_gruppo%'
    THEN 'OK - NESSUNA JOIN AGGIUNTIVA CON ops_chk_mtd_gruppo'
    ELSE 'ERROR - JOIN AGGIUNTIVA NON PRESENTE NEL TEST'
    END AS esito;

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


-- ============================================================
-- 12. REPORT UNICO COPIABILE
-- Restituisce un solo result set con una sola colonna testuale.
-- In DBeaver: copiare il contenuto della cella "report_testuale".
-- Le sezioni precedenti restano disponibili come result set analitici.
-- ============================================================
WITH template_attesi(id, cd_code) AS (
    VALUES
      ('57d61bf3-665a-488d-b8e1-acf8772da298'::uuid, 'EME_BILAT_FIRMA_DG'),
      ('cb3aea0f-1316-49ac-a966-aee4222e6987'::uuid, 'EME_DECRETO'),
      ('070af1ef-c41f-4b82-9121-f7296ea9877c'::uuid, 'EME_LETTERA_RIFIUTO'),
      ('6230bb2b-f4a7-4ecf-8256-34ab8273e398'::uuid, 'EME_UNILAT_PV_BONARIA'),
      ('bfda0a11-05c1-4501-8ae2-3f9ef46b199d'::uuid, 'EME_UNILAT_PV_COORD'),
      ('25fd5f9d-6c96-4a06-a3cf-1358c628c5e9'::uuid, 'RIP_CHECKLIST'),
      ('aa7d41ae-4f21-4424-a805-2595cdb7c5d2'::uuid, 'RIP_COMUNICAZIONE_ESITO_PROGRESS'),
      ('c7d960e7-ae3b-431a-9e2d-ea72ef3ce3f8'::uuid, 'RIP_RIC_INT'),
      ('bb955592-65bc-4157-a174-cc383d60b8c9'::uuid, 'RIP_SOLL_INV_RPT'),
      ('45bca277-7b81-48c6-88e0-7602b9658c31'::uuid, 'RIP_SOLL_RETT_RPT'),
      ('b9d93d08-3289-4c65-9a4e-6b6218fb661d'::uuid, 'RIP_SOLL_ULTIM_INV_RPT'),
      ('f428f17d-2cc6-4a53-ac49-423220acb341'::uuid, 'RIP_SOLL_ULTIM_RPT'),
      ('ff4475ac-0b7d-4775-a6b9-045eb3bd26de'::uuid, 'EM_VAR')
),
email_template_atteso AS (
    SELECT
      '4acc8bc3-b468-4ffd-ac0e-462392dd1f66'::uuid AS id,
      'EME_RICH_VAR_SOTTOMESSA'::text AS cd_codice,
      'Email notifica RICHIESTA VARIAZIONE sottomessa - allegati richiesti disponibili'::text AS dl_descrizione,
      'select ''Richiesta di Variazione Sottomessa'''::text AS qr_oggetto_query,
      NULL::text AS qr_messaggio_query,
      NULL::text AS qr_cc_query,
      NULL::text AS qr_ccn_query,
      'E’ stata inoltrata la richiesta di <br /><br />{{data_invio_richiesta}} relativa al progetto <br /><br />{{projectcode}} <br /><br />Organizzazione: {{legalName}}<br /><br />Rappresentante Legale: {{rappresentanteLegale}}<br /><br />Progetti coinvolti: {{projectCodes}}<br /><br />Variazioni richieste:<br /><br />{{variazioniHtml}}<br /><br />Gli allegati richiesti sono stati inviati e disponibili nella sezione MyErasmus a Voi riservata'::text AS ht_template,
      'NO '::character varying AS fl_allegati,
      DATE '2026-03-17' AS dt_inizio_validita,
      DATE '2444-12-31' AS dt_fine_validita
),
email_esito_template_attesi AS (
    SELECT *
    FROM (VALUES
      ('e8682547-a71a-4509-8de4-25f600719138'::uuid,
       'EME_ESITO_EMENDAMENTO_POS'::text,
       'Email notifica creazione emendamento positivamente'::text,
       'select ''MAIL DI TU - Programma Erasmus+ {{tipiVariazione}}'''::text,
       NULL::text, NULL::text, NULL::text,
       'MAIL DI TU - <p>Alla c.a. Rappresentante Legale<br/>{{legalName}}<br/>{{citta}}<br/>PEC: {{pec}}<br/>{{personeContatto}}<br/>Oggetto: Programma Erasmus+ {{tipiVariazione}}<br/><br/>Gentile Rappresentante Legale,<br/><br/>A seguito della Vs. comunicazione, ricevuta in data {{data_invio_richiesta}}, l''Agenzia Nazionale Erasmus+ INDIRE prende atto della variazione dei seguenti dati del Vs. Organizzazione:<br/><br/>{{variazioniHtml}}Le variazioni sopra elencate sono state accettate per i seguenti progetti:<br/>{{projectCodes}}<br/><br/>Cordiali saluti,<br/>Agenzia Nazionale Erasmus+ INDIRE</p>'::text,
       'NO '::varchar, DATE '2026-03-17', DATE '2444-12-31'),
      ('9eb22ba2-f6c0-4b56-ba23-37c72187624a'::uuid,
       'EME_ESITO_EMENDAMENTO_NEG'::text,
       'Email notifica creazione emendamento negativamente'::text,
       'select ''MAIL DI TU - Emendamento Rifiutato'''::text,
       NULL::text, NULL::text, NULL::text,
       'MAIL DI TU L''emendamento per il progetto {{projectcode}} <br /> richiesto in data {{data_invio_richiesta}}<br /><br /> &egrave stato respinto.'::text,
       'NO '::varchar, DATE '2026-03-17', DATE '2444-12-31')
    ) AS v(id, cd_codice, dl_descrizione, qr_oggetto_query, qr_messaggio_query,
           qr_cc_query, qr_ccn_query, ht_template, fl_allegati,
           dt_inizio_validita, dt_fine_validita)
),
righe AS (
    SELECT 0 AS sezione, 0 AS ordinamento,
           'POST-FLIGHT EPLUSOP'::text AS riga
    UNION ALL
    SELECT 0, 1, 'Database: ' || current_database()
    UNION ALL
    SELECT 0, 2, 'Schema eplusop: ' ||
           CASE WHEN EXISTS (SELECT 1 FROM information_schema.schemata WHERE schema_name='eplusop')
                THEN 'PRESENTE' ELSE 'ASSENTE' END
    UNION ALL
    SELECT 0, 3, 'Versione PostgreSQL: ' || current_setting('server_version')
    UNION ALL
    SELECT 0, 4, '------------------------------------------------------------'

    UNION ALL
    SELECT 1, 0, '[1] INVENTARIO OGGETTI'
    UNION ALL
    SELECT 1, 1, format('tipo=%s | descrizione=%s | totale=%s',
           c.relkind,
           CASE c.relkind WHEN 'r' THEN 'TABELLA' WHEN 'p' THEN 'TABELLA PARTIZIONATA'
             WHEN 'v' THEN 'VISTA' WHEN 'm' THEN 'VISTA MATERIALIZZATA'
             WHEN 'S' THEN 'SEQUENZA' WHEN 'f' THEN 'TABELLA FOREIGN'
             ELSE c.relkind::text END,
           count(*))
    FROM pg_class c JOIN pg_namespace n ON n.oid=c.relnamespace
    WHERE n.nspname='eplusop'
    GROUP BY c.relkind

    UNION ALL
    SELECT 2, 0, '[2] RIEPILOGO VINCOLI'
    UNION ALL
    SELECT 2, 1, format('tipo=%s | totale=%s | non_validati=%s',
           CASE con.contype WHEN 'c' THEN 'CHECK' WHEN 'f' THEN 'FOREIGN KEY'
             WHEN 'p' THEN 'PRIMARY KEY' WHEN 'u' THEN 'UNIQUE'
             WHEN 'x' THEN 'EXCLUSION' ELSE con.contype::text END,
           count(*), count(*) FILTER (WHERE NOT con.convalidated))
    FROM pg_constraint con JOIN pg_namespace n ON n.oid=con.connamespace
    WHERE n.nspname='eplusop'
    GROUP BY con.contype

    UNION ALL
    SELECT 3, 0, '[3] VINCOLI NON VALIDATI'
    UNION ALL
    SELECT 3, 1, format('tabella=%s | vincolo=%s | definizione=%s',
           con.conrelid::regclass, con.conname, pg_get_constraintdef(con.oid))
    FROM pg_constraint con
    WHERE con.connamespace='eplusop'::regnamespace AND NOT con.convalidated
    UNION ALL
    SELECT 3, 2, 'Nessun vincolo non validato.'
    WHERE NOT EXISTS (SELECT 1 FROM pg_constraint
      WHERE connamespace='eplusop'::regnamespace AND NOT convalidated)

    UNION ALL
    SELECT 4, 0, '[4] TABELLE APPLICATIVE - STIMA RIGHE'
    UNION ALL
    SELECT 4, 1, format('%s | stima_righe=%s',
           c.relname, CASE WHEN c.reltuples < 0 THEN 'NON DISPONIBILE'
                           ELSE c.reltuples::bigint::text END)
    FROM pg_class c JOIN pg_namespace n ON n.oid=c.relnamespace
    WHERE n.nspname='eplusop' AND c.relkind IN ('r','p')
      AND (c.relname LIKE 'ops_chk_%' OR c.relname LIKE 'ops_prg_rip_%'
        OR c.relname LIKE 'rol_mtd_pfl_%' OR c.relname LIKE 'apl_mtd_doc_%'
        OR c.relname='ops_pic_cfg_tipo_richieste')

    UNION ALL
    SELECT 5, 0, '[5] OGGETTI ATTESI'
    UNION ALL
    SELECT 5, 1, format('%s | famiglia=%s | obbligatorieta=%s | esito=%s',
           a.nome, a.famiglia, a.obbligatorieta,
           CASE WHEN to_regclass('eplusop.'||a.nome) IS NOT NULL THEN 'PRESENTE'
             WHEN a.obbligatorieta='CORE' THEN 'ERROR - ASSENTE'
             ELSE 'WARNING - ASSENTE/CONDIZIONALE' END)
    FROM (VALUES
      ('rol_mtd_pfl_functions','Sicurezza e navigazione','CORE'),
      ('rol_mtd_pfl_routes','Sicurezza e navigazione','CORE'),
      ('ops_chk_mtd_tipo','Metadati checklist/emendamenti','CORE'),
      ('ops_chk_mtd_gruppo','Metadati checklist/emendamenti','CORE'),
      ('ops_chk_mtd_sezione','Metadati checklist/emendamenti','CORE'),
      ('ops_chk_mtd_campo','Metadati checklist/emendamenti','CORE'),
      ('ops_chk_mtd_campo_rule','Metadati checklist/emendamenti','CORE'),
      ('ops_chk_mtd_campo_calcolo','Metadati checklist/emendamenti','CORE'),
      ('ops_prg_eme_emendamento','Emendamenti','CORE'),
      ('ops_chk_mtd_stato','Metadati checklist/emendamenti','CORE'),
      ('ops_chk_mtd_workflow','Metadati checklist/emendamenti','CORE'),
      ('ops_chk_mtd_sezione_allegato','Metadati checklist/emendamenti','CORE'),
      ('ops_chk_ist','Istanze checklist/emendamenti','CONDIZIONALE'),
      ('ops_chk_ist_stato','Istanze checklist/emendamenti','CONDIZIONALE'),
      ('ops_chk_ist_valore','Istanze checklist/emendamenti','CONDIZIONALE'),
      ('ops_chk_ist_checklist','Istanze checklist/emendamenti','CONDIZIONALE'),
      ('ops_chk_ist_allegato','Istanze checklist/emendamenti','CONDIZIONALE'),
      ('ops_chk_ist_propagazione','Istanze checklist/emendamenti','CONDIZIONALE'),
      ('ops_chk_cfg_abilitazioni_sezione','Configurazioni checklist/emendamenti','CONDIZIONALE'),
      ('ops_chk_cfg_tipo_sezione','Configurazioni checklist/emendamenti','CONDIZIONALE'),
      ('ops_chk_cfg_variazione_sezione','Configurazioni checklist/emendamenti','CONDIZIONALE'),
      ('ops_prg_rip_cfg_reports_intermedi','Report intermedi RIP','CORE'),
      ('ops_prg_rip_distinte','Report intermedi RIP','CONDIZIONALE'),
      ('ops_prg_rip_reports_intermedi','Report intermedi RIP','CONDIZIONALE'),
      ('apl_mtd_doc_tipi_documento','Documenti','CORE'),
      ('apl_mtd_doc_path_sharepoint','Documenti e SharePoint','CORE'),
      ('apl_mtd_doc_tipidoc_path','Documenti e SharePoint','CORE'),
      ('ops_pic_cfg_tipo_richieste','Registro richieste','CORE')
    ) AS a(nome,famiglia,obbligatorieta)

    UNION ALL
    SELECT 6, 0, '[6] ROTTA BACKEND CANCELLAZIONE ALLEGATI'
    UNION ALL
    SELECT 6, 1, format('id=%s | route=%s | tipo=%s | entry_point=%s | function=%s | logical_deletion=%s | unprotected=%s | esito=%s',
           id, pt_route, tp_route, tp_is_entry_point, id_function,
           tp_logical_deletion, fl_unprotected,
           CASE WHEN tp_route='BACKEND' AND tp_is_entry_point='NO'
             AND tp_logical_deletion='NO' AND fl_unprotected='NO' THEN 'OK'
             ELSE 'WARNING - VERIFICARE ATTRIBUTI' END)
    FROM eplusop.rol_mtd_pfl_routes
    WHERE pt_route LIKE '/api/emendamenti/variazioni/attachments/delete/%'
    UNION ALL
    SELECT 6, 2, 'ERROR - ROTTA NON TROVATA.'
    WHERE NOT EXISTS (SELECT 1 FROM eplusop.rol_mtd_pfl_routes
      WHERE pt_route LIKE '/api/emendamenti/variazioni/attachments/delete/%')

    UNION ALL
    SELECT 7, 0, '[7] ROTTE CON FUNZIONI MANCANTI'
    UNION ALL
    SELECT 7, 1, format('id_rotta=%s | route=%s | id_function=%s',
           r.id, r.pt_route, r.id_function)
    FROM eplusop.rol_mtd_pfl_routes r
    LEFT JOIN eplusop.rol_mtd_pfl_functions f ON f.id=r.id_function
    WHERE r.id_function IS NOT NULL AND f.id IS NULL
    UNION ALL
    SELECT 7, 2, 'Nessuna rotta con funzione mancante.'
    WHERE NOT EXISTS (SELECT 1 FROM eplusop.rol_mtd_pfl_routes r
      LEFT JOIN eplusop.rol_mtd_pfl_functions f ON f.id=r.id_function
      WHERE r.id_function IS NOT NULL AND f.id IS NULL)

    UNION ALL
    SELECT 8, 0, '[8] VISTE APPLICATIVE'
    UNION ALL
    SELECT 8, 1, table_name FROM information_schema.views
    WHERE table_schema='eplusop'
    UNION ALL
    SELECT 8, 2, 'Nessuna vista presente.'
    WHERE NOT EXISTS (SELECT 1 FROM information_schema.views WHERE table_schema='eplusop')
    UNION ALL
    SELECT 8, 3,
      CASE WHEN
        (SELECT count(*) FROM information_schema.columns
         WHERE table_schema='eplusop' AND table_name='vw_ops_chk_valori_full') = 26
        AND EXISTS (SELECT 1 FROM information_schema.columns
          WHERE table_schema='eplusop' AND table_name='vw_ops_chk_valori_full'
            AND column_name='fl_da_visualizzare' AND ordinal_position=26)
      THEN 'OK - vw_ops_chk_valori_full: 26 colonne; fl_da_visualizzare in posizione 26'
      ELSE 'ERROR - vw_ops_chk_valori_full non coerente con TEST' END
    UNION ALL
    SELECT 8, 4,
      CASE WHEN
        (SELECT count(*) FROM information_schema.columns
         WHERE table_schema='eplusop' AND table_name='vw_ops_chk_emendamenti_an') = 16
        AND NOT EXISTS (SELECT 1 FROM information_schema.columns
          WHERE table_schema='eplusop' AND table_name='vw_ops_chk_emendamenti_an'
            AND column_name IN ('id_creatore','id_autore_stato'))
      THEN 'OK - vw_ops_chk_emendamenti_an: 16 colonne come nel TEST'
      ELSE 'ERROR - vw_ops_chk_emendamenti_an non coerente con TEST' END
    UNION ALL
    SELECT 8, 5,
      CASE WHEN pg_get_viewdef(to_regclass('eplusop.vw_ops_chk_ist_sezioni_richieste'), true)
                    NOT ILIKE '%JOIN ops_chk_mtd_gruppo%'
      THEN 'OK - vw_ops_chk_ist_sezioni_richieste coerente con TEST'
      ELSE 'ERROR - JOIN aggiuntiva in vw_ops_chk_ist_sezioni_richieste' END

    UNION ALL
    SELECT 9, 0, '[9] FUNZIONI E PROCEDURE'
    UNION ALL
    SELECT 9, 1, format('%s | tipo=%s | ritorno=%s', routine_name, routine_type, data_type)
    FROM information_schema.routines WHERE routine_schema='eplusop'
    UNION ALL
    SELECT 9, 2, 'Nessuna funzione/procedura presente.'
    WHERE NOT EXISTS (SELECT 1 FROM information_schema.routines WHERE routine_schema='eplusop')

    UNION ALL
    SELECT 10, 0, '[10] INDICI NON VALIDI'
    UNION ALL
    SELECT 10, 1, format('tabella=%s | indice=%s | definizione=%s',
           t.relname, ci.relname, pg_get_indexdef(i.indexrelid))
    FROM pg_index i
    JOIN pg_class ci ON ci.oid=i.indexrelid
    JOIN pg_class t ON t.oid=i.indrelid
    JOIN pg_namespace n ON n.oid=t.relnamespace
    WHERE n.nspname='eplusop' AND (NOT i.indisvalid OR NOT i.indisready)
    UNION ALL
    SELECT 10, 2, 'Nessun indice non valido.'
    WHERE NOT EXISTS (
      SELECT 1 FROM pg_index i JOIN pg_class t ON t.oid=i.indrelid
      JOIN pg_namespace n ON n.oid=t.relnamespace
      WHERE n.nspname='eplusop' AND (NOT i.indisvalid OR NOT i.indisready))

    UNION ALL
    SELECT 11, 0, '[11] VERIFICA TEMPLATE REPORT/EMAIL'
    UNION ALL
    SELECT 11, 1, format('attesi=%s | presenti=%s | codici_coerenti=%s | UUID_distinti=%s | totale_tabella=%s | esito=%s',
      (SELECT count(*) FROM template_attesi),
      (SELECT count(*) FROM template_attesi a JOIN eplusop.apl_mtd_rpt_template t ON t.id=a.id),
      (SELECT count(*) FROM template_attesi a JOIN eplusop.apl_mtd_rpt_template t ON t.id=a.id AND t.cd_code=a.cd_code),
      (SELECT count(DISTINCT t.id) FROM template_attesi a JOIN eplusop.apl_mtd_rpt_template t ON t.id=a.id),
      (SELECT count(*) FROM eplusop.apl_mtd_rpt_template),
      CASE WHEN (SELECT count(*) FROM template_attesi)=13
             AND (SELECT count(*) FROM template_attesi a JOIN eplusop.apl_mtd_rpt_template t ON t.id=a.id)=13
             AND (SELECT count(*) FROM template_attesi a JOIN eplusop.apl_mtd_rpt_template t ON t.id=a.id AND t.cd_code=a.cd_code)=13
             AND (SELECT count(DISTINCT t.id) FROM template_attesi a JOIN eplusop.apl_mtd_rpt_template t ON t.id=a.id)=13
           THEN 'OK - 13 template estratti presenti; gli altri sono ammessi'
           ELSE 'WARNING - verificare i 13 template estratti' END)
    UNION ALL
    SELECT 11, 2, '[11-bis] VERIFICA TEMPLATE EMAIL EME_RICH_VAR_SOTTOMESSA'
    UNION ALL
    SELECT 11, 3, format('atteso=1 | presente=%s | campi_coerenti=%s | contenuto_senza_MAIL_DI_TU=%s | esito=%s',
      (SELECT count(*) FROM email_template_atteso),
      (SELECT count(*) FROM eplusop.apl_mtd_eml_template t
       JOIN email_template_atteso a ON t.id=a.id
       WHERE t.cd_codice IS NOT DISTINCT FROM a.cd_codice
         AND t.dl_descrizione IS NOT DISTINCT FROM a.dl_descrizione
         AND t.qr_oggetto_query IS NOT DISTINCT FROM a.qr_oggetto_query
         AND t.qr_messaggio_query IS NOT DISTINCT FROM a.qr_messaggio_query
         AND t.qr_cc_query IS NOT DISTINCT FROM a.qr_cc_query
         AND t.qr_ccn_query IS NOT DISTINCT FROM a.qr_ccn_query
         AND t.ht_template IS NOT DISTINCT FROM a.ht_template
         AND t.fl_allegati IS NOT DISTINCT FROM a.fl_allegati
         AND t.dt_inizio_validita IS NOT DISTINCT FROM a.dt_inizio_validita
         AND t.dt_fine_validita IS NOT DISTINCT FROM a.dt_fine_validita),
      (SELECT count(*) FROM eplusop.apl_mtd_eml_template t
       JOIN email_template_atteso a ON t.id=a.id
       WHERE t.qr_oggetto_query=a.qr_oggetto_query
         AND t.dl_descrizione NOT ILIKE '%MAIL DI TU%'
         AND t.ht_template NOT ILIKE '%MAIL DI TU%'),
      CASE WHEN (SELECT count(*) FROM eplusop.apl_mtd_eml_template t
                  JOIN email_template_atteso a ON t.id=a.id
                  WHERE t.cd_codice IS NOT DISTINCT FROM a.cd_codice
                    AND t.dl_descrizione IS NOT DISTINCT FROM a.dl_descrizione
                    AND t.qr_oggetto_query IS NOT DISTINCT FROM a.qr_oggetto_query
                    AND t.qr_messaggio_query IS NOT DISTINCT FROM a.qr_messaggio_query
                    AND t.qr_cc_query IS NOT DISTINCT FROM a.qr_cc_query
                    AND t.qr_ccn_query IS NOT DISTINCT FROM a.qr_ccn_query
                    AND t.ht_template IS NOT DISTINCT FROM a.ht_template
                    AND t.fl_allegati IS NOT DISTINCT FROM a.fl_allegati
                    AND t.dt_inizio_validita IS NOT DISTINCT FROM a.dt_inizio_validita
                    AND t.dt_fine_validita IS NOT DISTINCT FROM a.dt_fine_validita)=1
             THEN 'OK - template email presente e completo'
             ELSE 'ERROR - template email assente o non coerente' END)
    
    UNION ALL
    SELECT 11, 4, '[11-ter] VERIFICA TEMPLATE EMAIL ESITO EMENDAMENTO POS/NEG'
    UNION ALL
    SELECT 11, 5, format('attesi=%s | presenti=%s | campi_coerenti=%s | esito=%s',
      (SELECT count(*) FROM email_esito_template_attesi),
      (SELECT count(*) FROM email_esito_template_attesi a
       JOIN eplusop.apl_mtd_eml_template t ON t.id=a.id),
      (SELECT count(*) FROM email_esito_template_attesi a
       JOIN eplusop.apl_mtd_eml_template t ON t.id=a.id
       WHERE t.cd_codice IS NOT DISTINCT FROM a.cd_codice
         AND t.dl_descrizione IS NOT DISTINCT FROM a.dl_descrizione
         AND t.qr_oggetto_query IS NOT DISTINCT FROM a.qr_oggetto_query
         AND t.qr_messaggio_query IS NOT DISTINCT FROM a.qr_messaggio_query
         AND t.qr_cc_query IS NOT DISTINCT FROM a.qr_cc_query
         AND t.qr_ccn_query IS NOT DISTINCT FROM a.qr_ccn_query
         AND t.ht_template IS NOT DISTINCT FROM a.ht_template
         AND t.fl_allegati IS NOT DISTINCT FROM a.fl_allegati
         AND t.dt_inizio_validita IS NOT DISTINCT FROM a.dt_inizio_validita
         AND t.dt_fine_validita IS NOT DISTINCT FROM a.dt_fine_validita),
      CASE WHEN (SELECT count(*) FROM email_esito_template_attesi)=2
             AND (SELECT count(*) FROM email_esito_template_attesi a
                  JOIN eplusop.apl_mtd_eml_template t ON t.id=a.id)=2
             AND (SELECT count(*) FROM email_esito_template_attesi a
                  JOIN eplusop.apl_mtd_eml_template t ON t.id=a.id
                  WHERE t.cd_codice IS NOT DISTINCT FROM a.cd_codice
                    AND t.dl_descrizione IS NOT DISTINCT FROM a.dl_descrizione
                    AND t.qr_oggetto_query IS NOT DISTINCT FROM a.qr_oggetto_query
                    AND t.qr_messaggio_query IS NOT DISTINCT FROM a.qr_messaggio_query
                    AND t.qr_cc_query IS NOT DISTINCT FROM a.qr_cc_query
                    AND t.qr_ccn_query IS NOT DISTINCT FROM a.qr_ccn_query
                    AND t.ht_template IS NOT DISTINCT FROM a.ht_template
                    AND t.fl_allegati IS NOT DISTINCT FROM a.fl_allegati
                    AND t.dt_inizio_validita IS NOT DISTINCT FROM a.dt_inizio_validita
                    AND t.dt_fine_validita IS NOT DISTINCT FROM a.dt_fine_validita)=2
           THEN 'OK - entrambi i template email presenti e completi'
           ELSE 'ERROR - template email POS/NEG assente o non coerente' END)
    

    UNION ALL
    SELECT 11, 6, '[11-quater] VERIFICA MIGRAZIONI REL10'
    UNION ALL
    SELECT 11, 7, format(
      'ops_chk_ist_allegato.progressivo=%s | vincolo_progressivo=%s',
      CASE WHEN EXISTS (
        SELECT 1 FROM information_schema.columns
        WHERE table_schema='eplusop' AND table_name='ops_chk_ist_allegato'
          AND column_name='progressivo' AND is_nullable='NO' AND column_default LIKE '1%'
      ) THEN 'OK' ELSE 'ERROR' END,
      CASE WHEN EXISTS (
        SELECT 1 FROM pg_constraint con
        WHERE con.conrelid=to_regclass('eplusop.ops_chk_ist_allegato')
          AND con.conname='ops_chk_ist_allegato_uk' AND con.contype='u'
          AND con.convalidated AND pg_get_constraintdef(con.oid) ILIKE '%id_chk_ist, id_sezione, id_tipo_documento, progressivo%'
      ) THEN 'OK' ELSE 'ERROR' END)
    UNION ALL
    SELECT 11, 8, format(
      'ops_prg_eme_emendamento colonne_nullable=%s | vecchio_vincolo_assente=%s | indice_univoco_parziale=%s | indice_lookup=%s',
      CASE WHEN (SELECT count(*) FROM information_schema.columns
        WHERE table_schema='eplusop' AND table_name='ops_prg_eme_emendamento'
          AND column_name IN ('yr_anno_emendamento','pg_progressivo_anno_emendamento')
          AND is_nullable='YES')=2 THEN 'OK' ELSE 'ERROR' END,
      CASE WHEN NOT EXISTS (
        SELECT 1 FROM pg_constraint
        WHERE conrelid=to_regclass('eplusop.ops_prg_eme_emendamento')
          AND conname='ops_prg_eme_emendamento_ak'
      ) THEN 'OK' ELSE 'ERROR' END,
      CASE WHEN EXISTS (
        SELECT 1 FROM pg_index i
        JOIN pg_class idx ON idx.oid=i.indexrelid
        JOIN pg_namespace n ON n.oid=idx.relnamespace
        WHERE n.nspname='eplusop' AND idx.relname='ux_eme_progressivo_annuale'
          AND i.indrelid=to_regclass('eplusop.ops_prg_eme_emendamento')
          AND i.indisvalid AND i.indisready AND i.indisunique
          AND pg_get_indexdef(i.indexrelid) ILIKE '%yr_anno_emendamento, cd_project_code, pg_progressivo_anno_emendamento%'
          AND pg_get_indexdef(i.indexrelid) ILIKE '%pg_progressivo_anno_emendamento IS NOT NULL%'
      ) THEN 'OK' ELSE 'ERROR' END,
      CASE WHEN EXISTS (
        SELECT 1 FROM pg_index i
        JOIN pg_class idx ON idx.oid=i.indexrelid
        JOIN pg_namespace n ON n.oid=idx.relnamespace
        WHERE n.nspname='eplusop' AND idx.relname='ix_eme_progressivo_lookup'
          AND i.indrelid=to_regclass('eplusop.ops_prg_eme_emendamento')
          AND i.indisvalid AND i.indisready
          AND pg_get_indexdef(i.indexrelid) ILIKE '%yr_anno_emendamento, pg_progressivo_anno_emendamento%'
      ) THEN 'OK' ELSE 'ERROR' END)
    UNION ALL
    SELECT 11, 9, format(
      'ops_prg_eme_emendamento record_da_pulire=%s | esito=%s',
      (SELECT count(*) FROM eplusop.ops_prg_eme_emendamento eme
       JOIN eplusop.ops_chk_ist chk ON chk.id=eme.id_chk_ist
       JOIN eplusop.ops_chk_mtd_stato stato ON stato.id=chk.id_stato_corrente
       WHERE stato.cd_stato NOT IN ('DAFIRM','EMEND')
         AND eme.pg_progressivo_anno_emendamento IS NOT NULL),
      CASE WHEN (SELECT count(*) FROM eplusop.ops_prg_eme_emendamento eme
       JOIN eplusop.ops_chk_ist chk ON chk.id=eme.id_chk_ist
       JOIN eplusop.ops_chk_mtd_stato stato ON stato.id=chk.id_stato_corrente
       WHERE stato.cd_stato NOT IN ('DAFIRM','EMEND')
         AND eme.pg_progressivo_anno_emendamento IS NOT NULL)=0
      THEN 'OK' ELSE 'ERROR' END)
    UNION ALL
    SELECT 12, 0, '[12] RIEPILOGO FINALE'
    UNION ALL
    SELECT 12, 1, format('tabelle=%s | viste=%s | foreign_key=%s | vincoli_non_validati=%s | indici_non_validi=%s',
      (SELECT count(*) FROM pg_class c JOIN pg_namespace n ON n.oid=c.relnamespace WHERE n.nspname='eplusop' AND c.relkind IN ('r','p')),
      (SELECT count(*) FROM pg_class c JOIN pg_namespace n ON n.oid=c.relnamespace WHERE n.nspname='eplusop' AND c.relkind='v'),
      (SELECT count(*) FROM pg_constraint con JOIN pg_namespace n ON n.oid=con.connamespace WHERE n.nspname='eplusop' AND con.contype='f'),
      (SELECT count(*) FROM pg_constraint con JOIN pg_namespace n ON n.oid=con.connamespace WHERE n.nspname='eplusop' AND NOT con.convalidated),
      (SELECT count(*) FROM pg_index i JOIN pg_class ci ON ci.oid=i.indexrelid JOIN pg_namespace ni ON ni.oid=ci.relnamespace WHERE ni.nspname='eplusop' AND (NOT i.indisvalid OR NOT i.indisready)))
    UNION ALL
    SELECT 12, 2, 'Esito ambiente: ' ||
      CASE WHEN current_setting('server_version_num')::integer BETWEEN 120000 AND 129999
        THEN 'OK - PostgreSQL 12.x'
        WHEN current_setting('server_version_num')::integer BETWEEN 170000 AND 179999
        THEN 'WARNING - test PostgreSQL 17.x; resta da verificare PostgreSQL 12.4'
        ELSE 'ERROR - versione fuori perimetro' END
)
SELECT string_agg(riga, E'\n' ORDER BY sezione, ordinamento, riga) AS report_testuale
FROM righe;



-- Verifica puntuale delle tre voci menu Emendamenti/Variazioni
SELECT
    a.id AS id_atteso,
    a.dl_item,
    a.id_function,
    a.in_order,
    CASE
      WHEN t.id IS NULL THEN 'ERROR - VOCE MENU ASSENTE'
      WHEN t.dl_item IS DISTINCT FROM a.dl_item
        OR t.id_function IS DISTINCT FROM a.id_function
        OR t.id_parent IS DISTINCT FROM a.id_parent
        OR t.db_icon IS DISTINCT FROM a.db_icon
        OR t.fl_visible IS DISTINCT FROM a.fl_visible
        OR t.pt_help IS DISTINCT FROM a.pt_help
        OR t.in_order IS DISTINCT FROM a.in_order
      THEN 'ERROR - VOCE MENU NON COERENTE'
      ELSE 'OK'
    END AS esito
FROM (VALUES
  ('d4c85c09-28fd-427d-924b-a97dfa770b9c'::uuid, 'Emendamenti/Variazioni'::text, '162b9551-0759-4380-a405-37b8294d41c4'::uuid, 'dfeda83b-d61e-4c9a-a88d-a3b13d4a6449'::uuid, 'note_alt'::text, 'YES'::text, 'MANUALI'::text, 9),
  ('66f0876e-8271-44d4-85de-79ff27d9d2a1'::uuid, 'Emendamenti/Variazioni'::text, '8862b1b0-8933-4d73-8ee0-7d9278683329'::uuid, 'dfeda83b-d61e-4c9a-a88d-a3b13d4a6449'::uuid, 'note_alt'::text, 'YES'::text, 'MANUALI'::text, 9),
  ('ac68d235-a185-450f-8846-8a3c57c322c4'::uuid, 'Emendamenti/Variazioni'::text, 'c1090b24-35fd-477f-8245-962d1acfb05b'::uuid, 'dfeda83b-d61e-4c9a-a88d-a3b13d4a6449'::uuid, 'note_alt'::text, 'YES'::text, 'MANUALI'::text, 10)
) AS a(id, dl_item, id_function, id_parent, db_icon, fl_visible, pt_help, in_order)
LEFT JOIN eplusop.rol_mtd_pfl_menu_items t ON t.id=a.id
ORDER BY a.in_order, a.id;

-- 14. Verifica della FK tra regole campo e metadati campo
SELECT
    'fk_ops_chk_mtd_campo_rule_campo' AS vincolo_atteso,
    CASE
        WHEN c.oid IS NULL THEN 'ERROR - VINCOLO ASSENTE'
        WHEN NOT c.convalidated THEN 'ERROR - VINCOLO NON VALIDATO'
        ELSE 'OK - VINCOLO PRESENTE E VALIDATO'
    END AS esito
FROM (SELECT 1) x
LEFT JOIN pg_constraint c
  ON c.conname = 'fk_ops_chk_mtd_campo_rule_campo'
 AND c.conrelid = to_regclass('eplusop.ops_chk_mtd_campo_rule')
 AND c.contype = 'f';
