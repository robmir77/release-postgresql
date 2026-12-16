--Nuova sezione riduzione budget
INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo)
VALUES('60650797-a202-401e-8357-96a2d1c80f97'::uuid, '22697717-3770-4d36-b3ce-637b2c704e51'::uuid, 'EME_RV_KA121_INT_RIDUZIONE_BUDGET', 'Richiesta Riduzione Budget Impact', 15, 'YES', 'NO', 'YES', NULL, '2026-04-03 11:04:08.805', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid);

--Aggiornamento sezione variazione budget in variazione positiva
UPDATE eplusop.ops_chk_mtd_sezione
SET id_gruppo='22697717-3770-4d36-b3ce-637b2c704e51'::uuid, cd_sezione='EME_RV_KA121_INT_AMEND_BUDGET', dl_descrizione='Richiesta Aumento Budget Impact', nr_ordine=10, fl_attiva='YES', fl_minor_change='NO', fl_richiede_emendamento='YES', nt_note=NULL, dt_inizio_validita='2026-04-03 11:04:08.805', dt_fine_validita=NULL, ts_disabilitazione=NULL, fl_duplicabile='NO', id_tipo='5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid
WHERE id='f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid;

/* LUCA NON ESEGUITO, PRESENTE IN TU */
--Insert configurazione sezione allegato per loa nuova sezione riduzione budget 
/*INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('d5ef269d-b121-4d44-a7ff-290f3e780477'::uuid, 'f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid, 'eba7493c-6868-4ff6-86c0-d98d1b806b07'::uuid, 'YES', 'NO', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);*/

--CONFIGURAZIONE abilitazione sezione
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('3868d49a-c994-4619-ad86-6756c04c2772'::uuid, '60650797-a202-401e-8357-96a2d1c80f97'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('34c5cba3-2304-4c35-820c-a00c40357558'::uuid, '60650797-a202-401e-8357-96a2d1c80f97'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL);

--Aggiornamento spostato da sezione other requests a proroga
UPDATE eplusop.ops_chk_mtd_campo
SET id_sezione='fb81e64d-b1e0-4569-bc27-856612fa99d2'::uuid, cd_campo='EME_RV_KA121_AME_INT_EXP_GRANT_PROL', dl_label='Explanation for additional grant and prolongation', dl_print_label=NULL, tp_dato='HIDDEN_TEXT', fl_obbligatorio='NO', nr_ordine=10, ds_query_sql=NULL, ds_value_query_sql=NULL, vl_default=NULL, vl_regex=NULL, ds_error_message=NULL, fl_attivo='YES', dt_inizio_validita='2026-04-03 11:11:11.241', dt_fine_validita=NULL, fl_richiesta_integrazione='NO', id_richiesta_integrazione=NULL, fl_da_confermare='YES'
WHERE id='7333ddf9-d8ca-426d-80b3-1bfdab47a6c0'::uuid;

--Spostamento in sezione riduzione budget U e V dei campi esistenti in aumento
UPDATE eplusop.ops_chk_mtd_campo
SET id_sezione='60650797-a202-401e-8357-96a2d1c80f97'::uuid, cd_campo='EME_RV_KA121_INT_AME_REDU_AMOUNTS', dl_label='Requested reduction amount (EUR)', dl_print_label=NULL, tp_dato='HIDDEN_TEXT', fl_obbligatorio='NO', nr_ordine=30, ds_query_sql=NULL, ds_value_query_sql=NULL, vl_default=NULL, vl_regex=NULL, ds_error_message=NULL, fl_attivo='YES', dt_inizio_validita='2026-04-03 11:24:25.714', dt_fine_validita=NULL, fl_richiesta_integrazione='NO', id_richiesta_integrazione=NULL, fl_da_confermare='YES'
WHERE id='c6dbf202-edb3-4d94-99d9-3113dc88497d'::uuid;
UPDATE eplusop.ops_chk_mtd_campo
SET id_sezione='60650797-a202-401e-8357-96a2d1c80f97'::uuid, cd_campo='EME_RV_KA121_INT_AME_REQ_EXPL', dl_label='Reduction request explanation', dl_print_label=NULL, tp_dato='HIDDEN_TEXT', fl_obbligatorio='NO', nr_ordine=40, ds_query_sql=NULL, ds_value_query_sql=NULL, vl_default=NULL, vl_regex=NULL, ds_error_message=NULL, fl_attivo='YES', dt_inizio_validita='2026-04-03 11:24:25.731', dt_fine_validita=NULL, fl_richiesta_integrazione='NO', id_richiesta_integrazione=NULL, fl_da_confermare='YES'
WHERE id='64fb5094-8970-482c-a499-9659bc8db6cf'::uuid;


--Aggiunta campo per nota richiesta di incremento budget
INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare)
VALUES('2a2958f6-27b2-4062-ae48-bf0a7c42318a'::uuid, 'f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid, 'EME_RV_KA121_AME_INT_EXP_GRANT_ADDITIONAL_GRANT', 'Explanation for additional grant', NULL, 'HIDDEN_TEXT', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:11:11.241', NULL, 'NO', NULL, 'YES');
--Aggiornamento descrizione nota di prolungamento per proroga
UPDATE eplusop.ops_chk_mtd_campo
SET id_sezione='fb81e64d-b1e0-4569-bc27-856612fa99d2'::uuid, cd_campo='EME_RV_KA121_AME_INT_EXP_GRANT_PROL', dl_label='Explanation for prolongation', dl_print_label=NULL, tp_dato='HIDDEN_TEXT', fl_obbligatorio='NO', nr_ordine=10, ds_query_sql=NULL, ds_value_query_sql=NULL, vl_default=NULL, vl_regex=NULL, ds_error_message=NULL, fl_attivo='YES', dt_inizio_validita='2026-04-03 11:11:11.241', dt_fine_validita=NULL, fl_richiesta_integrazione='NO', id_richiesta_integrazione=NULL, fl_da_confermare='YES'
WHERE id='7333ddf9-d8ca-426d-80b3-1bfdab47a6c0'::uuid;

