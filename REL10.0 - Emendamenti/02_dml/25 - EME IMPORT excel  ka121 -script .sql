--script CONFIGURAZIONE import excel variazioni ka 121
--Nuove rotte
INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('e63f685e-5964-4d41-9c87-7659140ee067'::uuid, '/api/emendamenti/variazioni/importExcelInterimAmendmentKa121/status', 'BACKEND', 'NO', '1a881937-a048-4a23-8b44-a03a6ab8be31'::uuid, 'NO', 'Verifica stato import file excel variazioni ka 121', 'NO');

--CONFIGURAZIONE abilitazione sezione
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('4125f139-23e2-4784-af5d-1e3340fdaeaa'::uuid, '328371c7-4171-4c05-bc2c-87f1384f3a55'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a8ad6058-4bde-4e08-a3b7-08d1be8b4254'::uuid, '328371c7-4171-4c05-bc2c-87f1384f3a55'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('e71cc0be-6660-49ee-9a1a-63b54fbea9bd'::uuid, 'fb81e64d-b1e0-4569-bc27-856612fa99d2'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('ca73092c-bbcb-424d-a1ef-67f7e7cef600'::uuid, 'fb81e64d-b1e0-4569-bc27-856612fa99d2'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a7e7dada-4970-4c35-848f-9a5a57e06ebd'::uuid, 'f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('077ba272-564c-4b02-8ad0-d4368f6fe685'::uuid, 'f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL);


-- NUOVA TIPOLOGIA DI DOCUEMNTO PER IL DOC RICHIESTA NON FIRMATA
INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning)
VALUES('eba7493c-6868-4ff6-86c0-d98d1b806b07'::uuid, 'EME_RICH_VAR_PDF', 'EME - Richiesta Variazione Non Firmata', 'Richiesta di variazione non firmata', 'NO', 'YES', 'NO', 'NO', 'NO', 0, 'NO', NULL, NULL);


--CONFIGURAZIONE allegati sezione
INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('b0e75bdd-cac1-4767-8bf2-9bd4b365024f'::uuid, '328371c7-4171-4c05-bc2c-87f1384f3a55'::uuid, 'eba7493c-6868-4ff6-86c0-d98d1b806b07'::uuid, 'YES', 'NO', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('0530ee51-091a-4778-b2ed-ba479bcb5795'::uuid, 'fb81e64d-b1e0-4569-bc27-856612fa99d2'::uuid, 'eba7493c-6868-4ff6-86c0-d98d1b806b07'::uuid, 'YES', 'NO', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('d5ef269d-b121-4d44-a7ff-290f3e780477'::uuid, 'f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid, 'eba7493c-6868-4ff6-86c0-d98d1b806b07'::uuid, 'YES', 'NO', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);


--DOC PATH UPLOAD
INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('efc51626-afb6-46b3-b98b-6ac725c221ec'::uuid, 'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid, 'eba7493c-6868-4ff6-86c0-d98d1b806b07'::uuid);


-- MTD Campi update
UPDATE eplusop.ops_chk_mtd_campo
SET id_sezione='328371c7-4171-4c05-bc2c-87f1384f3a55'::uuid, cd_campo='EME_RV_KA121_AME_INT_OTH_REQ', dl_label='Other requests', dl_print_label=NULL, tp_dato='HIDDEN_TEXT', fl_obbligatorio='NO', nr_ordine=20, ds_query_sql=NULL, ds_value_query_sql=NULL, vl_default=NULL, vl_regex=NULL, ds_error_message=NULL, fl_attivo='YES', dt_inizio_validita='2026-04-03 11:11:11.266', dt_fine_validita=NULL, fl_richiesta_integrazione='NO', id_richiesta_integrazione=NULL, fl_da_confermare='YES'
WHERE id='537cf4f1-9352-41a8-92ce-776715dbe37c'::uuid;
UPDATE eplusop.ops_chk_mtd_campo
SET id_sezione='328371c7-4171-4c05-bc2c-87f1384f3a55'::uuid, cd_campo='EME_RV_KA121_AME_INT_EXP_GRANT_PROL', dl_label='Explanation for additional grant and prolongation', dl_print_label=NULL, tp_dato='HIDDEN_TEXT', fl_obbligatorio='NO', nr_ordine=10, ds_query_sql=NULL, ds_value_query_sql=NULL, vl_default=NULL, vl_regex=NULL, ds_error_message=NULL, fl_attivo='YES', dt_inizio_validita='2026-04-03 11:11:11.241', dt_fine_validita=NULL, fl_richiesta_integrazione='NO', id_richiesta_integrazione=NULL, fl_da_confermare='YES'
WHERE id='7333ddf9-d8ca-426d-80b3-1bfdab47a6c0'::uuid;
UPDATE eplusop.ops_chk_mtd_campo
SET id_sezione='fb81e64d-b1e0-4569-bc27-856612fa99d2'::uuid, cd_campo='EME_RV_KA121_AME_INT_REQ_PROL', dl_label='Requested prolongation to 24 months ', dl_print_label=NULL, tp_dato='HIDDEN_TEXT', fl_obbligatorio='NO', nr_ordine=10, ds_query_sql=NULL, ds_value_query_sql=NULL, vl_default=NULL, vl_regex=NULL, ds_error_message=NULL, fl_attivo='YES', dt_inizio_validita='2026-04-03 11:19:57.867', dt_fine_validita=NULL, fl_richiesta_integrazione='NO', id_richiesta_integrazione=NULL, fl_da_confermare='YES'
WHERE id='61cfbe7a-2e7d-400c-9f68-8e04833c1ca3'::uuid;
UPDATE eplusop.ops_chk_mtd_campo
SET id_sezione='f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid, cd_campo='EME_RV_KA121_INT_AME_REAL_COST_ITEMS', dl_label='Additional grant requested for real cost items (EUR)', dl_print_label=NULL, tp_dato='HIDDEN_TEXT', fl_obbligatorio='NO', nr_ordine=20, ds_query_sql=NULL, ds_value_query_sql=NULL, vl_default=NULL, vl_regex=NULL, ds_error_message=NULL, fl_attivo='YES', dt_inizio_validita='2026-04-03 11:24:25.482', dt_fine_validita=NULL, fl_richiesta_integrazione='NO', id_richiesta_integrazione=NULL, fl_da_confermare='YES'
WHERE id='4971fd03-4a98-4eb6-985a-628eabf51538'::uuid;
UPDATE eplusop.ops_chk_mtd_campo
SET id_sezione='f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid, cd_campo='EME_RV_KA121_INT_AME_REDU_AMOUNTS', dl_label='Requested reduction amount (EUR)', dl_print_label=NULL, tp_dato='HIDDEN_TEXT', fl_obbligatorio='NO', nr_ordine=30, ds_query_sql=NULL, ds_value_query_sql=NULL, vl_default=NULL, vl_regex=NULL, ds_error_message=NULL, fl_attivo='YES', dt_inizio_validita='2026-04-03 11:24:25.714', dt_fine_validita=NULL, fl_richiesta_integrazione='NO', id_richiesta_integrazione=NULL, fl_da_confermare='YES'
WHERE id='c6dbf202-edb3-4d94-99d9-3113dc88497d'::uuid;
UPDATE eplusop.ops_chk_mtd_campo
SET id_sezione='f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid, cd_campo='EME_RV_KA121_INT_AME_REQ_EXPL', dl_label='Reduction request explanation', dl_print_label=NULL, tp_dato='HIDDEN_TEXT', fl_obbligatorio='NO', nr_ordine=40, ds_query_sql=NULL, ds_value_query_sql=NULL, vl_default=NULL, vl_regex=NULL, ds_error_message=NULL, fl_attivo='YES', dt_inizio_validita='2026-04-03 11:24:25.731', dt_fine_validita=NULL, fl_richiesta_integrazione='NO', id_richiesta_integrazione=NULL, fl_da_confermare='YES'
WHERE id='64fb5094-8970-482c-a499-9659bc8db6cf'::uuid;
UPDATE eplusop.ops_chk_mtd_campo
SET id_sezione='9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, cd_campo='EME_CHK_KA121_INT_AME_UNIT_COST_ITEMS', dl_label='Verifica dati additional grant requested for unit cost items (EUR)', dl_print_label=NULL, tp_dato='BOOLEAN', fl_obbligatorio='NO', nr_ordine=10, ds_query_sql=NULL, ds_value_query_sql=NULL, vl_default=NULL, vl_regex=NULL, ds_error_message=NULL, fl_attivo='YES', dt_inizio_validita='2026-04-03 11:53:32.908', dt_fine_validita=NULL, fl_richiesta_integrazione='NO', id_richiesta_integrazione=NULL, fl_da_confermare='YES'
WHERE id='703a4bf2-3633-4fbd-a050-3fb12ac75fa1'::uuid;
UPDATE eplusop.ops_chk_mtd_campo
SET id_sezione='9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, cd_campo='EME_CHK_KA121_INT_AME_REAL_COST_ITEMS', dl_label='Verifica dati additional grant requested for real cost items (EUR)', dl_print_label=NULL, tp_dato='BOOLEAN', fl_obbligatorio='NO', nr_ordine=20, ds_query_sql=NULL, ds_value_query_sql=NULL, vl_default=NULL, vl_regex=NULL, ds_error_message=NULL, fl_attivo='YES', dt_inizio_validita='2026-04-03 11:53:32.926', dt_fine_validita=NULL, fl_richiesta_integrazione='NO', id_richiesta_integrazione=NULL, fl_da_confermare='YES'
WHERE id='3b90cb7e-7a5e-4ee8-a6fb-8d90be6cf3d4'::uuid;
UPDATE eplusop.ops_chk_mtd_campo
SET id_sezione='9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, cd_campo='EME_CHK_KA121_INT_AME_REDU_AMOUNT', dl_label='Verifica dati requested reduction amount (EUR)', dl_print_label=NULL, tp_dato='BOOLEAN', fl_obbligatorio='NO', nr_ordine=30, ds_query_sql=NULL, ds_value_query_sql=NULL, vl_default=NULL, vl_regex=NULL, ds_error_message=NULL, fl_attivo='YES', dt_inizio_validita='2026-04-03 11:53:32.941', dt_fine_validita=NULL, fl_richiesta_integrazione='NO', id_richiesta_integrazione=NULL, fl_da_confermare='YES'
WHERE id='1a0c4533-fd26-4dad-a120-573571d09ede'::uuid;
UPDATE eplusop.ops_chk_mtd_campo
SET id_sezione='9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, cd_campo='EME_CHK_KA121_INT_AME_REDU_AMOUNT_PROP', dl_label='Verifica dati requested reduction propagation amount (EUR)', dl_print_label=NULL, tp_dato='BOOLEAN', fl_obbligatorio='NO', nr_ordine=40, ds_query_sql=NULL, ds_value_query_sql=NULL, vl_default=NULL, vl_regex=NULL, ds_error_message=NULL, fl_attivo='YES', dt_inizio_validita='2026-04-03 11:54:50.307', dt_fine_validita=NULL, fl_richiesta_integrazione='NO', id_richiesta_integrazione=NULL, fl_da_confermare='YES'
WHERE id='5b7587a5-8806-4922-b49d-3d06c58853b3'::uuid;
UPDATE eplusop.ops_chk_mtd_campo
SET id_sezione='f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid, cd_campo='EME_RV_KA121_INT_AME_UNI_COST_ITEMS', dl_label='Additional grant requested for unit cost items (EUR)', dl_print_label=NULL, tp_dato='HIDDEN_TEXT', fl_obbligatorio='NO', nr_ordine=10, ds_query_sql=NULL, ds_value_query_sql=NULL, vl_default=NULL, vl_regex=NULL, ds_error_message=NULL, fl_attivo='YES', dt_inizio_validita='2026-04-03 11:24:25.462', dt_fine_validita=NULL, fl_richiesta_integrazione='NO', id_richiesta_integrazione=NULL, fl_da_confermare='YES'
WHERE id='3bfbef4d-6287-4112-86ad-b915028967d9'::uuid;


