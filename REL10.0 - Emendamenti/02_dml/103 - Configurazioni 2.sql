-- ============================================================
-- Riconfigurazione checklist EME_CHK_PARTNER_ENTRANTE_CONSORZIO
-- ============================================================
-- Sezione: Verifica dati partner entrante (5f31790e-8859-47ef-b8a6-b93f97dc8bfb)
-- Nuova configurazione: tutti i campi opzionali
-- ============================================================

-- DELETE campi vecchi non più necessari
DELETE FROM eplusop.ops_chk_ist_valore WHERE id_campo = 'd33b9bc1-b1bd-400d-b9eb-b7028bfeb4ae'::uuid; -- EME_CHK_PAR_DATA_RICHIESTA
DELETE FROM eplusop.ops_chk_cfg_variazione_sezione WHERE id_variazione = 'd33b9bc1-b1bd-400d-b9eb-b7028bfeb4ae'::uuid;
DELETE FROM eplusop.ops_chk_mtd_campo WHERE id = 'd33b9bc1-b1bd-400d-b9eb-b7028bfeb4ae'::uuid;

DELETE FROM eplusop.ops_chk_ist_valore WHERE id_campo = 'afd5bc9f-f51a-4a63-ac3d-4af875fc2194'::uuid; -- EME_CHK_PAR_DATI_COMPLETI
DELETE FROM eplusop.ops_chk_cfg_variazione_sezione WHERE id_variazione = 'afd5bc9f-f51a-4a63-ac3d-4af875fc2194'::uuid;
DELETE FROM eplusop.ops_chk_mtd_campo WHERE id = 'afd5bc9f-f51a-4a63-ac3d-4af875fc2194'::uuid;

DELETE FROM eplusop.ops_chk_ist_valore WHERE id_campo = '7d9f3798-1116-4609-bc54-da52d4c1ac12'::uuid; -- EME_CHK_PAR_BUDGET
DELETE FROM eplusop.ops_chk_cfg_variazione_sezione WHERE id_variazione = '7d9f3798-1116-4609-bc54-da52d4c1ac12'::uuid;
DELETE FROM eplusop.ops_chk_mtd_campo WHERE id = '7d9f3798-1116-4609-bc54-da52d4c1ac12'::uuid;

DELETE FROM eplusop.ops_chk_ist_valore WHERE id_campo = '6c653f26-58ed-4924-a2c2-a909b798daa7'::uuid; -- EME_CHK_PAR_COMPONENTI_PARTENARIATO
DELETE FROM eplusop.ops_chk_cfg_variazione_sezione WHERE id_variazione = '6c653f26-58ed-4924-a2c2-a909b798daa7'::uuid;
DELETE FROM eplusop.ops_chk_mtd_campo WHERE id = '6c653f26-58ed-4924-a2c2-a909b798daa7'::uuid;

DELETE FROM eplusop.ops_chk_ist_valore WHERE id_campo = 'ebdb6a9e-5a14-43ee-9de5-df45cc43287e'::uuid; -- EME_CHK_PAR_BUDGET_ASSEGNATO
DELETE FROM eplusop.ops_chk_cfg_variazione_sezione WHERE id_variazione = 'ebdb6a9e-5a14-43ee-9de5-df45cc43287e'::uuid;
DELETE FROM eplusop.ops_chk_mtd_campo WHERE id = 'ebdb6a9e-5a14-43ee-9de5-df45cc43287e'::uuid;

DELETE FROM eplusop.ops_chk_ist_valore WHERE id_campo = 'fdc08645-6ac4-4733-aae7-842056392290'::uuid; -- EME_CHK_PAR_BUDGET_RIDISTRIBUITO
DELETE FROM eplusop.ops_chk_cfg_variazione_sezione WHERE id_variazione = 'fdc08645-6ac4-4733-aae7-842056392290'::uuid;
DELETE FROM eplusop.ops_chk_mtd_campo WHERE id = 'fdc08645-6ac4-4733-aae7-842056392290'::uuid;

-- UPDATE campi esistenti (rendere opzionali e aggiornare label)
UPDATE eplusop.ops_chk_mtd_campo 
SET dl_label = 'Denominazione valida',
    fl_obbligatorio = 'NO',
    nr_ordine = 10
WHERE id = '9740402e-747a-4766-a927-6f382dc4d681'::uuid; -- EME_CHK_PAR_DENOM_PARTNER_SUB

UPDATE eplusop.ops_chk_mtd_campo 
SET dl_label = 'Dati Rappresentante Legale validi',
    fl_obbligatorio = 'NO',
    nr_ordine = 40
WHERE id = 'd058b71f-7add-44ee-b7d8-837102c1896b'::uuid; -- EME_CHK_PAR_FIRMA_RAPP

UPDATE eplusop.ops_chk_mtd_campo 
SET dl_label = 'Accordo tra i partner valido',
    fl_obbligatorio = 'NO',
    nr_ordine = 80
WHERE id = '89f3e679-a73d-486f-8824-ed6e2c98cc5c'::uuid; -- EME_CHK_PAR_FIRMA_RL

UPDATE eplusop.ops_chk_mtd_campo 
SET dl_label = 'Allegato Mandate presente',
    fl_obbligatorio = 'NO',
    nr_ordine = 110
WHERE id = '08a2d963-35f6-4334-aa2c-427f43101ccd'::uuid; -- EME_CHK_PAR_FIRMA_CORD

-- INSERT nuovi campi
INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare)
VALUES('f29e8c44-0319-4b5b-9eba-7e03451dfe90'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_PAESE_VALIDO', 'Paese valido', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-21 12:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
ON CONFLICT (id) DO UPDATE SET
    id_sezione = EXCLUDED.id_sezione,
    cd_campo = EXCLUDED.cd_campo,
    dl_label = EXCLUDED.dl_label,
    dl_print_label = EXCLUDED.dl_print_label,
    tp_dato = EXCLUDED.tp_dato,
    fl_obbligatorio = EXCLUDED.fl_obbligatorio,
    nr_ordine = EXCLUDED.nr_ordine,
    ds_query_sql = EXCLUDED.ds_query_sql,
    ds_value_query_sql = EXCLUDED.ds_value_query_sql,
    vl_default = EXCLUDED.vl_default,
    vl_regex = EXCLUDED.vl_regex,
    ds_error_message = EXCLUDED.ds_error_message,
    fl_attivo = EXCLUDED.fl_attivo,
    dt_inizio_validita = EXCLUDED.dt_inizio_validita,
    dt_fine_validita = EXCLUDED.dt_fine_validita,
    fl_richiesta_integrazione = EXCLUDED.fl_richiesta_integrazione,
    id_richiesta_integrazione = EXCLUDED.id_richiesta_integrazione,
    fl_da_confermare = EXCLUDED.fl_da_confermare,
    fl_da_visualizzare = EXCLUDED.fl_da_visualizzare;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare)
VALUES('542d19fd-485e-4667-a925-76c2315e1feb'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_OID_VALIDO', 'OID valido', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-21 12:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
ON CONFLICT (id) DO UPDATE SET
    id_sezione = EXCLUDED.id_sezione,
    cd_campo = EXCLUDED.cd_campo,
    dl_label = EXCLUDED.dl_label,
    dl_print_label = EXCLUDED.dl_print_label,
    tp_dato = EXCLUDED.tp_dato,
    fl_obbligatorio = EXCLUDED.fl_obbligatorio,
    nr_ordine = EXCLUDED.nr_ordine,
    ds_query_sql = EXCLUDED.ds_query_sql,
    ds_value_query_sql = EXCLUDED.ds_value_query_sql,
    vl_default = EXCLUDED.vl_default,
    vl_regex = EXCLUDED.vl_regex,
    ds_error_message = EXCLUDED.ds_error_message,
    fl_attivo = EXCLUDED.fl_attivo,
    dt_inizio_validita = EXCLUDED.dt_inizio_validita,
    dt_fine_validita = EXCLUDED.dt_fine_validita,
    fl_richiesta_integrazione = EXCLUDED.fl_richiesta_integrazione,
    id_richiesta_integrazione = EXCLUDED.id_richiesta_integrazione,
    fl_da_confermare = EXCLUDED.fl_da_confermare,
    fl_da_visualizzare = EXCLUDED.fl_da_visualizzare;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare)
VALUES('5f21625e-0dd1-4a6a-9566-cc3ea85740bb'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_DATI_CONTATTO_VALIDI', 'Dati Persona di Contatto validi', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-21 12:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
ON CONFLICT (id) DO UPDATE SET
    id_sezione = EXCLUDED.id_sezione,
    cd_campo = EXCLUDED.cd_campo,
    dl_label = EXCLUDED.dl_label,
    dl_print_label = EXCLUDED.dl_print_label,
    tp_dato = EXCLUDED.tp_dato,
    fl_obbligatorio = EXCLUDED.fl_obbligatorio,
    nr_ordine = EXCLUDED.nr_ordine,
    ds_query_sql = EXCLUDED.ds_query_sql,
    ds_value_query_sql = EXCLUDED.ds_value_query_sql,
    vl_default = EXCLUDED.vl_default,
    vl_regex = EXCLUDED.vl_regex,
    ds_error_message = EXCLUDED.ds_error_message,
    fl_attivo = EXCLUDED.fl_attivo,
    dt_inizio_validita = EXCLUDED.dt_inizio_validita,
    dt_fine_validita = EXCLUDED.dt_fine_validita,
    fl_richiesta_integrazione = EXCLUDED.fl_richiesta_integrazione,
    id_richiesta_integrazione = EXCLUDED.id_richiesta_integrazione,
    fl_da_confermare = EXCLUDED.fl_da_confermare,
    fl_da_visualizzare = EXCLUDED.fl_da_visualizzare;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare)
VALUES('0b50d9e5-344d-4bf5-a45b-affcd6fd9fe9'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_DATA_SUBENTRO_VALIDA', 'Data del subentro valida', NULL, 'BOOLEAN', 'NO', 60, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-21 12:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
ON CONFLICT (id) DO UPDATE SET
    id_sezione = EXCLUDED.id_sezione,
    cd_campo = EXCLUDED.cd_campo,
    dl_label = EXCLUDED.dl_label,
    dl_print_label = EXCLUDED.dl_print_label,
    tp_dato = EXCLUDED.tp_dato,
    fl_obbligatorio = EXCLUDED.fl_obbligatorio,
    nr_ordine = EXCLUDED.nr_ordine,
    ds_query_sql = EXCLUDED.ds_query_sql,
    ds_value_query_sql = EXCLUDED.ds_value_query_sql,
    vl_default = EXCLUDED.vl_default,
    vl_regex = EXCLUDED.vl_regex,
    ds_error_message = EXCLUDED.ds_error_message,
    fl_attivo = EXCLUDED.fl_attivo,
    dt_inizio_validita = EXCLUDED.dt_inizio_validita,
    dt_fine_validita = EXCLUDED.dt_fine_validita,
    fl_richiesta_integrazione = EXCLUDED.fl_richiesta_integrazione,
    id_richiesta_integrazione = EXCLUDED.id_richiesta_integrazione,
    fl_da_confermare = EXCLUDED.fl_da_confermare,
    fl_da_visualizzare = EXCLUDED.fl_da_visualizzare;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare)
VALUES('03f9dea0-8a84-4b2b-b3d3-0fc3fc19aaab'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_MOTIVAZIONE_VALIDA', 'Motivazione valida', NULL, 'BOOLEAN', 'NO', 70, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-21 12:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
ON CONFLICT (id) DO UPDATE SET
    id_sezione = EXCLUDED.id_sezione,
    cd_campo = EXCLUDED.cd_campo,
    dl_label = EXCLUDED.dl_label,
    dl_print_label = EXCLUDED.dl_print_label,
    tp_dato = EXCLUDED.tp_dato,
    fl_obbligatorio = EXCLUDED.fl_obbligatorio,
    nr_ordine = EXCLUDED.nr_ordine,
    ds_query_sql = EXCLUDED.ds_query_sql,
    ds_value_query_sql = EXCLUDED.ds_value_query_sql,
    vl_default = EXCLUDED.vl_default,
    vl_regex = EXCLUDED.vl_regex,
    ds_error_message = EXCLUDED.ds_error_message,
    fl_attivo = EXCLUDED.fl_attivo,
    dt_inizio_validita = EXCLUDED.dt_inizio_validita,
    dt_fine_validita = EXCLUDED.dt_fine_validita,
    fl_richiesta_integrazione = EXCLUDED.fl_richiesta_integrazione,
    id_richiesta_integrazione = EXCLUDED.id_richiesta_integrazione,
    fl_da_confermare = EXCLUDED.fl_da_confermare,
    fl_da_visualizzare = EXCLUDED.fl_da_visualizzare;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare)
VALUES('835ce599-4f86-48ec-8924-906ccf928bcf'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_DICHIARAZIONE_OBIETTIVI', 'Dichiarazione obiettivi del progetto valida', NULL, 'BOOLEAN', 'NO', 90, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-21 12:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
ON CONFLICT (id) DO UPDATE SET
    id_sezione = EXCLUDED.id_sezione,
    cd_campo = EXCLUDED.cd_campo,
    dl_label = EXCLUDED.dl_label,
    dl_print_label = EXCLUDED.dl_print_label,
    tp_dato = EXCLUDED.tp_dato,
    fl_obbligatorio = EXCLUDED.fl_obbligatorio,
    nr_ordine = EXCLUDED.nr_ordine,
    ds_query_sql = EXCLUDED.ds_query_sql,
    ds_value_query_sql = EXCLUDED.ds_value_query_sql,
    vl_default = EXCLUDED.vl_default,
    vl_regex = EXCLUDED.vl_regex,
    ds_error_message = EXCLUDED.ds_error_message,
    fl_attivo = EXCLUDED.fl_attivo,
    dt_inizio_validita = EXCLUDED.dt_inizio_validita,
    dt_fine_validita = EXCLUDED.dt_fine_validita,
    fl_richiesta_integrazione = EXCLUDED.fl_richiesta_integrazione,
    id_richiesta_integrazione = EXCLUDED.id_richiesta_integrazione,
    fl_da_confermare = EXCLUDED.fl_da_confermare,
    fl_da_visualizzare = EXCLUDED.fl_da_visualizzare;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare)
VALUES('9bf6ee1d-6a31-4701-a98e-f871d9093d5a'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_ALLEGATO_RIPARTIZIONE', 'Allegato ripartizione attività presente', NULL, 'BOOLEAN', 'NO', 100, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-21 12:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
ON CONFLICT (id) DO UPDATE SET
    id_sezione = EXCLUDED.id_sezione,
    cd_campo = EXCLUDED.cd_campo,
    dl_label = EXCLUDED.dl_label,
    dl_print_label = EXCLUDED.dl_print_label,
    tp_dato = EXCLUDED.tp_dato,
    fl_obbligatorio = EXCLUDED.fl_obbligatorio,
    nr_ordine = EXCLUDED.nr_ordine,
    ds_query_sql = EXCLUDED.ds_query_sql,
    ds_value_query_sql = EXCLUDED.ds_value_query_sql,
    vl_default = EXCLUDED.vl_default,
    vl_regex = EXCLUDED.vl_regex,
    ds_error_message = EXCLUDED.ds_error_message,
    fl_attivo = EXCLUDED.fl_attivo,
    dt_inizio_validita = EXCLUDED.dt_inizio_validita,
    dt_fine_validita = EXCLUDED.dt_fine_validita,
    fl_richiesta_integrazione = EXCLUDED.fl_richiesta_integrazione,
    id_richiesta_integrazione = EXCLUDED.id_richiesta_integrazione,
    fl_da_confermare = EXCLUDED.fl_da_confermare,
    fl_da_visualizzare = EXCLUDED.fl_da_visualizzare;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare)
VALUES('7fc3bcef-9eb9-46ed-bedd-5e1ef74d3447'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_ALLEGATO_PRESENTAZIONE', 'Allegato presentazione nuovo partner presente', NULL, 'BOOLEAN', 'NO', 120, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-21 12:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
ON CONFLICT (id) DO UPDATE SET
    id_sezione = EXCLUDED.id_sezione,
    cd_campo = EXCLUDED.cd_campo,
    dl_label = EXCLUDED.dl_label,
    dl_print_label = EXCLUDED.dl_print_label,
    tp_dato = EXCLUDED.tp_dato,
    fl_obbligatorio = EXCLUDED.fl_obbligatorio,
    nr_ordine = EXCLUDED.nr_ordine,
    ds_query_sql = EXCLUDED.ds_query_sql,
    ds_value_query_sql = EXCLUDED.ds_value_query_sql,
    vl_default = EXCLUDED.vl_default,
    vl_regex = EXCLUDED.vl_regex,
    ds_error_message = EXCLUDED.ds_error_message,
    fl_attivo = EXCLUDED.fl_attivo,
    dt_inizio_validita = EXCLUDED.dt_inizio_validita,
    dt_fine_validita = EXCLUDED.dt_fine_validita,
    fl_richiesta_integrazione = EXCLUDED.fl_richiesta_integrazione,
    id_richiesta_integrazione = EXCLUDED.id_richiesta_integrazione,
    fl_da_confermare = EXCLUDED.fl_da_confermare,
    fl_da_visualizzare = EXCLUDED.fl_da_visualizzare;

-- ============================================================
-- Nuovi campi booleani per sezioni KA210 e KA220
-- ============================================================

-- Campo per sezione Verifica dati KA210
INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare)
VALUES('bf606f86-f984-4451-8a5b-e364d9157eb3'::uuid, 'b2e41fd7-6b6d-4663-b6e0-4977b33ecc8b'::uuid, 'EME_CHK_KA210_VALUTAZIONE_QUALITATIVA_ACCETTATA', 'Valutazione Qualitativa Accettata', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-22 12:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
ON CONFLICT (id) DO UPDATE SET
    id_sezione = EXCLUDED.id_sezione,
    cd_campo = EXCLUDED.cd_campo,
    dl_label = EXCLUDED.dl_label,
    dl_print_label = EXCLUDED.dl_print_label,
    tp_dato = EXCLUDED.tp_dato,
    fl_obbligatorio = EXCLUDED.fl_obbligatorio,
    nr_ordine = EXCLUDED.nr_ordine,
    ds_query_sql = EXCLUDED.ds_query_sql,
    ds_value_query_sql = EXCLUDED.ds_value_query_sql,
    vl_default = EXCLUDED.vl_default,
    vl_regex = EXCLUDED.vl_regex,
    ds_error_message = EXCLUDED.ds_error_message,
    fl_attivo = EXCLUDED.fl_attivo,
    dt_inizio_validita = EXCLUDED.dt_inizio_validita,
    dt_fine_validita = EXCLUDED.dt_fine_validita,
    fl_richiesta_integrazione = EXCLUDED.fl_richiesta_integrazione,
    id_richiesta_integrazione = EXCLUDED.id_richiesta_integrazione,
    fl_da_confermare = EXCLUDED.fl_da_confermare,
    fl_da_visualizzare = EXCLUDED.fl_da_visualizzare;

-- Campo per sezione Verifica dati KA220
INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare)
VALUES('4901b277-a5a7-4f7b-a1b0-48ab570640b3'::uuid, 'dcd9ecf2-117d-430a-a64d-6d91b49bbfb9'::uuid, 'EME_CHK_KA220_VALUTAZIONE_QUALITATIVA_ACCETTATA', 'Valutazione Qualitativa Accettata', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-22 12:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
ON CONFLICT (id) DO UPDATE SET
    id_sezione = EXCLUDED.id_sezione,
    cd_campo = EXCLUDED.cd_campo,
    dl_label = EXCLUDED.dl_label,
    dl_print_label = EXCLUDED.dl_print_label,
    tp_dato = EXCLUDED.tp_dato,
    fl_obbligatorio = EXCLUDED.fl_obbligatorio,
    nr_ordine = EXCLUDED.nr_ordine,
    ds_query_sql = EXCLUDED.ds_query_sql,
    ds_value_query_sql = EXCLUDED.ds_value_query_sql,
    vl_default = EXCLUDED.vl_default,
    vl_regex = EXCLUDED.vl_regex,
    ds_error_message = EXCLUDED.ds_error_message,
    fl_attivo = EXCLUDED.fl_attivo,
    dt_inizio_validita = EXCLUDED.dt_inizio_validita,
    dt_fine_validita = EXCLUDED.dt_fine_validita,
    fl_richiesta_integrazione = EXCLUDED.fl_richiesta_integrazione,
    id_richiesta_integrazione = EXCLUDED.id_richiesta_integrazione,
    fl_da_confermare = EXCLUDED.fl_da_confermare,
    fl_da_visualizzare = EXCLUDED.fl_da_visualizzare;

-- Correzione per EME_DECRETO_RL
UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET fl_obbligatorio = 'NO'
WHERE id = '37c5e688-ab83-4e5b-9a4f-c04ea51754c2';

-- Correzione per EME_VERB_NOMINA
UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET fl_obbligatorio = 'NO'
WHERE id = '76442d33-2875-4a71-b52d-b3099602bb43';

-- ============================================================
-- Rimozione duplicati campo EME_CHK_PARERE_MOTIVAZIONE
-- Il campo deve esistere solo nella sezione EME_CHK_SEZ_PARERE_FINALE
-- ============================================================

-- DELETE duplicato da sezione EME_CHK_RAPPRESENTANTE_LEGALE
DELETE FROM eplusop.ops_chk_mtd_campo_rule WHERE id_campo = '44444444-4444-4444-4444-444444444444'::uuid;
DELETE FROM eplusop.ops_chk_ist_valore WHERE id_campo = '44444444-4444-4444-4444-444444444444'::uuid;
DELETE FROM eplusop.ops_chk_cfg_variazione_sezione WHERE id_variazione = '44444444-4444-4444-4444-444444444444'::uuid;
DELETE FROM eplusop.ops_chk_mtd_campo WHERE id = '44444444-4444-4444-4444-444444444444'::uuid;

-- DELETE duplicato da sezione EME_CHK_OLS_KA1
DELETE FROM eplusop.ops_chk_mtd_campo_rule WHERE id_campo = '66666666-6666-6666-6666-666666666666'::uuid;
DELETE FROM eplusop.ops_chk_ist_valore WHERE id_campo = '66666666-6666-6666-6666-666666666666'::uuid;
DELETE FROM eplusop.ops_chk_cfg_variazione_sezione WHERE id_variazione = '66666666-6666-6666-6666-666666666666'::uuid;
DELETE FROM eplusop.ops_chk_mtd_campo WHERE id = '66666666-6666-6666-6666-666666666666'::uuid;

-- ============================================================
-- INSERT rol_mtd_pfl_routes per endpoint metadati emendamenti
-- ============================================================

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('7c3f9a2e-4b1d-4e8f-9a6c-2d5e8f1b3a47'::uuid, '/api/emendamenti/getAllGruppi', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('2e8b4d6f-1a9c-4f3e-b7d5-9c0a2e4f6b18'::uuid, '/api/emendamenti/getAllSezioni', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('5d1f8a3c-7e2b-4c9d-a4f6-1b8e3d5c7a92'::uuid, '/api/emendamenti/getAllCampi', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

-- ============================================================
-- Rettifica descrizioni tipologie emendamento (ops_chk_mtd_tipo)
-- ============================================================

UPDATE eplusop.ops_chk_mtd_tipo
SET cd_tipo='IMPORTATO', dl_descrizione='Importato da URBI', tp_tipo='EMENDAMENTO', fl_richiede_allegati_destinatario='NO', fl_richiede_protocollo='NO', fl_minor_change='YES', fl_richiede_emendamento='NO', tp_invio_tipo_mail='NESSUNA', id_tipo_doc_principale='1cde0f71-649f-4777-a339-6b2d0753ede0'::uuid, id_oggetto=NULL, id_route=NULL, nr_ordine_visualizzazione=400, fl_disabilitato='NO', ts_disabilitato=NULL, task_name=NULL
WHERE id='153947b7-d211-4412-8c68-c1e28c952822'::uuid;

UPDATE eplusop.ops_chk_mtd_tipo
SET cd_tipo='UNILAT_PV_BONARIA', dl_descrizione='Presa visione bonaria', tp_tipo='EMENDAMENTO', fl_richiede_allegati_destinatario='NO', fl_richiede_protocollo='NO', fl_minor_change='YES', fl_richiede_emendamento='NO', tp_invio_tipo_mail='PEO', id_tipo_doc_principale='e8a564fa-f322-44bf-a1dc-3ef03a7d738b'::uuid, id_oggetto=NULL, id_route=NULL, nr_ordine_visualizzazione=100, fl_disabilitato='NO', ts_disabilitato=NULL, task_name=NULL
WHERE id='2da82202-d59b-4bcf-84d4-7a78f5f57a64'::uuid;

UPDATE eplusop.ops_chk_mtd_tipo
SET cd_tipo='UNILAT_PV_COORD', dl_descrizione='Firma Coordinatrice', tp_tipo='EMENDAMENTO', fl_richiede_allegati_destinatario='NO', fl_richiede_protocollo='YES', fl_minor_change='NO', fl_richiede_emendamento='YES', tp_invio_tipo_mail='NESSUNA', id_tipo_doc_principale='dccdba7c-1718-44cb-b81f-b9d16f90a079'::uuid, id_oggetto=NULL, id_route=NULL, nr_ordine_visualizzazione=200, fl_disabilitato='NO', ts_disabilitato=NULL, task_name=NULL
WHERE id='21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid;

UPDATE eplusop.ops_chk_mtd_tipo
SET cd_tipo='BILAT_FIRMA_DG', dl_descrizione='Firma DG', tp_tipo='EMENDAMENTO', fl_richiede_allegati_destinatario='NO', fl_richiede_protocollo='YES', fl_minor_change='NO', fl_richiede_emendamento='YES', tp_invio_tipo_mail='NESSUNA', id_tipo_doc_principale='88fe70c6-b008-4ff7-9d63-9b31ea9a47b8'::uuid, id_oggetto=NULL, id_route=NULL, nr_ordine_visualizzazione=300, fl_disabilitato='NO', ts_disabilitato=NULL, task_name=NULL
WHERE id='5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid;

UPDATE eplusop.apl_mtd_eml_template
SET cd_codice='EME_ESITO_EMENDAMENTO_POS', dl_descrizione='Email notifica creazione emendamento positivamente', qr_oggetto_query='select ''Programma Erasmus+ {{tipiVariazione}}''', qr_messaggio_query=NULL, qr_cc_query=NULL, qr_ccn_query=NULL, ht_template='<p>Alla c.a. Rappresentante Legale<br/>{{legalName}}<br/>{{citta}}<br/>PEC: {{pec}}<br/>{{personeContatto}}<br/>Oggetto: Programma Erasmus+ {{tipiVariazione}}<br/><br/>Gentile Rappresentante Legale,<br/><br/>A seguito della Vs. comunicazione, ricevuta in data {{data_invio_richiesta}}, l''Agenzia Nazionale Erasmus+ INDIRE prende atto della variazione dei seguenti dati del Vs. Organizzazione:<br/><br/>{{variazioniHtml}}Le variazioni sopra elencate sono state accettate per i seguenti progetti:<br/>{{projectCodes}}<br/><br/>Cordiali saluti,<br/>Agenzia Nazionale Erasmus+ INDIRE</p>', fl_allegati='NO ', dt_inizio_validita='2026-03-17', dt_fine_validita='2444-12-31'
WHERE id='e8682547-a71a-4509-8de4-25f600719138'::uuid;

UPDATE eplusop.apl_mtd_eml_template
SET cd_codice='EME_ESITO_EMENDAMENTO_NEG', dl_descrizione='Email notifica creazione emendamento negativamente', qr_oggetto_query='select ''Emendamento Rifiutato''', qr_messaggio_query=NULL, qr_cc_query=NULL, qr_ccn_query=NULL, ht_template='L''emendamento per il progetto {{projectcode}} <br /> richiesto in data {{data_invio_richiesta}}<br /><br /> &egrave stato respinto.', fl_allegati='NO ', dt_inizio_validita='2026-03-17', dt_fine_validita='2444-12-31'
WHERE id='9eb22ba2-f6c0-4b56-ba23-37c72187624a'::uuid;

UPDATE eplusop.apl_mtd_doc_tipi_documento
SET cd_tipo_documento='EME_DECRETO_RL', db_tipo_documento='EME - Decreto Rappresentante Legale', nt_notes='Documento di decreto del rappresentante legale', fl_doc_interno_an='NO', fl_doc_definitivo='YES', fl_richiede_firma_digitale='YES', fl_cades='YES', fl_pades='NO', in_num_firme_richieste=1, fl_check_rapresentante_legale='YES', in_gg_validita_firma_error=20, in_gg_validita_firma_warning=60, in_num_firme_richieste_sup=NULL
WHERE id='cc9295bb-aeac-422b-aff2-dca82089fc1d'::uuid;

UPDATE eplusop.apl_mtd_doc_tipi_documento
SET cd_tipo_documento='EME_RICH_VAR', db_tipo_documento='EME - Richiesta Variazione', nt_notes='Richiesta di variazione', fl_doc_interno_an='NO', fl_doc_definitivo='YES', fl_richiede_firma_digitale='YES', fl_cades='YES', fl_pades='NO', in_num_firme_richieste=1, fl_check_rapresentante_legale='YES', in_gg_validita_firma_error=20, in_gg_validita_firma_warning=60, in_num_firme_richieste_sup=NULL
WHERE id='a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid;