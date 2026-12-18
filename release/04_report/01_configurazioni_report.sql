-- CONFIGURAZIONI REPORT: CAMPI, REGOLE, STATI E DATI RIP
-- Sorgenti REL11: 65, 68, 71, 77, 89.
-- Sono inclusi solo gli INSERT. Gli UPDATE/DELETE storici sono esclusi.
-- INSERT resi ripetibili con ON CONFLICT DO NOTHING.

/* CONFIGURAZIONE CAMPI SEZIONE CHECKLIST */
INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('334c5aaa-2711-41fa-baa1-90f1e02f77ba'::uuid, '8ba27001-50db-439e-9acb-ba26d7d4bf77'::uuid, 'RIP_ACC_PRG_CHK_CAMBIO_TIPOLOGIA_ACCREDITAMENTO', 'La richiesta di cambio di tipologia di accreditamento è accettata ', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-05-20 12:08:15.602', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('e0cf7305-d1e7-417e-95d4-5a82b28c9b54'::uuid, '44c6d779-8fd8-4985-a531-523176ff1fbf'::uuid, 'RIP_ACC_PRG_CHK_ESITO_NOTE_INTERNE', 'Note interne', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:33:49.291', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('127a55af-56f9-400b-9578-386d8b8e75ca'::uuid, '44c6d779-8fd8-4985-a531-523176ff1fbf'::uuid, 'RIP_ACC_PRG_CHK_ESITO_VALORE', 'Esito', NULL, 'SELECT_QUERY', 'NO', 10, 'SELECT * FROM ( VALUES (''DV'', ''Da valutare''), (''POS'', ''Valutazione positiva''), (''NEG'', ''Valutazione negativa'') ) AS t(value, label);', NULL, 'DV', NULL, NULL, 'YES', '2026-04-24 17:33:49.291', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('9af72517-d7ca-467d-b44c-6e0ef5395a02'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-05-20 12:01:41.233', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('16624ae6-d0f3-47af-b180-c3a0dd2f2685'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_CORRISP_RAP_LEG', 'Il Rappresentante legale corrisponde a quello indicato nel PMM ', '<b>Il rappresentante legale non corrisponde a quello indicato nel PMM</b>', 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('035f0632-32ff-4b47-bc6c-d4bd9cbf2cc3'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_DOH', 'È stata allegata la Dichiarazione d’Onore', '<b>La Dichiarazione d’onore non è stata allegata:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 20, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('921d7b5c-e1e8-4485-9c3d-d6c9c2991088'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_DOH_FIRMA', 'La Dichiarazione d’Onore è stata firmata dal RL', '<b>Nella Dichiarazione d’onore manca la firma del Rappresentante Legale:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 21, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('8fa8a1f0-504a-4793-83fd-39a6511ca94b'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_DOH_FIRMA_COERENTE', 'La Dichiarazione d’onore inviata è stata firmata dal RL risultante nella nostra banca dati', '<b>La Dichiarazione d’onore inviata non è stata firmata dal Rappresentante Legale risultante nella nostra banca dati {{NOME_COGNOME_RL}} ma da altra persona.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una si prega di predisporre dichiarazione, firmata dal Legale Rappresentante, in cui indicate che il firmatario della Dichiarazione d’Onore del report è il nuovo Rappresentante Legale; in caso di persona delegata alla firma in sostituzione del Rappresentante Legale occorre allegare alla candidatura il relativo Decreto di Nomina.', 'BOOLEAN', 'NO', 25, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('4ba75799-8d03-48f5-a451-0250d03f7447'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_DOH_FIRMA_VALIDA', 'La firma digitale della Dichiarazione d’Onore è valida', '<b>La firma digitale della Dichiarazione d’onore non è valida:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 22, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('2a734bc8-0094-4265-8f9e-f27028d34e22'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_DOH_PROGETTO_COERENTE', 'Il codice progetto della Dichiarazione d’onore corrisponde al codice progetto', '<b>Il codice progetto della Dichiarazione d’onore non corrisponde al codice progetto:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 24, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('d160813b-6687-4a92-a54c-1bf8799f65cd'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_DOH_PROGETTO_LEGGIBILE', 'Il codice di progetto della Dichiarazione d’onore è leggibile', '<b>Il codice di progetto della Dichiarazione d’onore è illeggibile:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 23, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('e0b31c58-d672-4405-bd85-b12b7cd01468'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_REPORT_COMPLETO', 'L''Accreditation Progress Report è completo in tutte le sue parti', '<b>L''Accreditation Progress Report non è completo in tutte le sue parti.</b> Si prega di riaccedere al report in BM e compilarlo in tutte le sue parti e rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('f95a8d15-b7e6-443c-b9d5-3ca2557d2ae4'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_DESC_ELEM_POSITIVI', 'Descrizione elementi particolarmente positivi', NULL, 'HIDDEN_TEXT', 'NO', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('b5431210-2bbf-4236-9e20-afd51bdfdf63'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_DETTAGLIO', 'Dettaglio', NULL, 'TEXT', 'NO', 15, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-10-11 09:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 1000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('f76db585-e2ac-461f-87cb-86558eddb4c1'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_ELEMENTI_POSITIVI', 'Sono stati riscontrati elementi particolarmente positivi', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('9e3e7cf2-71dc-4ac7-8f35-0a853dd701cf'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_NOTE', 'Note', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('fd537248-796e-4707-bc6c-f3cc18954bf3'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_SITO_WEB', 'Sito web', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('d2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_URL_SITO_WEB', 'URL', NULL, 'HIDDEN_TEXT', 'NO', 60, NULL, NULL, NULL, '\b(?:https?:\/\/|www\.)\S+\b', 'L’indirizzo web inserito non è valido', 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('56237dc0-72e7-408f-8eb8-9bd81ea17999'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_VALORE', 'Giudizio', NULL, 'SELECT_QUERY', 'NO', 10, 'SELECT g.cd_giudizio AS value,
       g.db_label    AS label
FROM eplusop.ops_prg_rip_giudizio g
ORDER BY g.db_ordinamento;', NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('ca68112d-dce2-43f4-8662-944d3cb9832b'::uuid, '4516e7a8-362a-4d7c-9a0f-824a37656a0f'::uuid, 'RIP_ACC_PRG_CHK_NOTE_RICHIESTA_INTEGRAZIONE', 'Note da allegare alla richiesta integrazione', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('5a163c62-ec93-477c-99ba-9c446b781a6d'::uuid, 'a6163e15-b30c-4da7-a670-c113d163ea08'::uuid, 'RIP_ACC_PRG_CHK_REPORT_ASSENTE_FL_REPORT_ASSENTE', 'L''Accreditation Progress Report non è stato inviato', 'L''Accreditation Progress Report non è stato inviato', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('c246aaec-e366-40cd-9021-19954056a205'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 45, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-05-20 11:58:41.972', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('707779cd-1aba-4765-b160-b66e6de7531a'::uuid, 'e09ab244-f882-4707-af6f-43f655772653'::uuid, 'RIP_PER_CHK_ESITO_NOTE_INTERNE', 'Note interne', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-15 17:33:49.291', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('eda5e27d-e5aa-42be-8450-3453238a9a85'::uuid, 'e09ab244-f882-4707-af6f-43f655772653'::uuid, 'RIP_PER_CHK_ESITO_VALORE', 'Esito', NULL, 'SELECT_QUERY', 'NO', 10, 'SELECT * FROM ( VALUES (''DV'', ''Da valutare''), (''POS'', ''Valutazione positiva''), (''NEG'', ''Valutazione negativa'') ) AS t(value, label);', NULL, 'DV', NULL, NULL, 'YES', '2026-04-15 17:33:49.291', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('dd9e506b-f64a-43ce-a420-6e02d3a20a20'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_CORRISP_RAP_LEG', 'Il Rappresentante legale corrisponde a quello indicato nel PMM ', '<b>Il rappresentante legale non corrisponde a quello indicato nel PMM</b>', 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('4537db6a-10b7-4bbf-8e81-0cdb84788b81'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_DOH', 'È stata allegata la Dichiarazione d’Onore', '<b>La Dichiarazione d’onore non è stata allegata:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 20, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('43a946f3-1ed3-4607-9d07-769a2158fd97'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_DOH_FIRMA', 'La Dichiarazione d’Onore è stata firmata dal RL', '<b>Nella Dichiarazione d’onore manca la firma del Rappresentante Legale:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 21, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('e5567cd9-8ca2-494a-8bd8-c71131533226'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_DOH_FIRMA_COERENTE', 'La Dichiarazione d’onore inviata è stata firmata dal RL risultante nella nostra banca dati', '<b>La Dichiarazione d’onore inviata non è stata firmata dal Rappresentante Legale risultante nella nostra banca dati {{NOME_COGNOME_RL}} ma da altra persona.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una si prega di predisporre dichiarazione, firmata dal Legale Rappresentante, in cui indicate che il firmatario della Dichiarazione d’Onore del report è il nuovo Rappresentante Legale; in caso di persona delegata alla firma in sostituzione del Rappresentante Legale occorre allegare alla candidatura il relativo Decreto di Nomina.', 'BOOLEAN', 'NO', 25, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('b24c1104-d560-4173-a144-5a73e5ccf4d3'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_DOH_FIRMA_VALIDA', 'La firma digitale della Dichiarazione d’Onore è valida', '<b>La firma digitale della Dichiarazione d’onore non è valida:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 22, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('bbe6d7ae-5a22-42f2-b918-a048245b7ba2'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_DOH_PROGETTO_COERENTE', 'Il codice progetto della Dichiarazione d’onore corrisponde al codice progetto', '<b>Il codice progetto della Dichiarazione d’onore non corrisponde al codice progetto:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 24, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('d5851caf-3c5f-4beb-8bbc-a0be74b9e508'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_DOH_PROGETTO_LEGGIBILE', 'Il codice di progetto della Dichiarazione d’onore è leggibile', '<b>Il codice di progetto della Dichiarazione d’onore è illeggibile:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 23, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('ba7d34a2-f151-4062-bd76-6f37efa0ce60'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_REPORT_COMPLETO', 'Il Periodic Report è completo in tutte le sue parti', '<b>Il periodic report non è completo in tutte le sue parti.</b> Si prega di riaccedere al report in BM e compilarlo in tutte le sue parti e rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('537802b4-0850-40f9-8e76-c8bd4bae25a0'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, 'RIP_PER_CHK_GIUDIZIO_DETTAGLIO', 'Dettaglio', NULL, 'TEXT', 'NO', 15, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-10-11 09:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 1000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('931692b4-5826-49b9-9c64-e444ec86ee4f'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, 'RIP_PER_CHK_GIUDIZIO_VALORE', 'Giudizio', NULL, 'SELECT_QUERY', 'NO', 10, 'SELECT g.cd_giudizio AS value,
       g.db_label    AS label
FROM eplusop.ops_prg_rip_giudizio g
ORDER BY g.db_ordinamento;', NULL, NULL, NULL, NULL, 'YES', '2026-04-15 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('381ab161-ccdd-4175-bb26-b7daafb17e81'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_FL_ALTRO_IMPORTO', 'E'' richiesto un ulteriore pre-finanziamento a Rapporto Periodico', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('7bf5e3e1-07e4-443d-a61c-43ae94c43e13'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_IMPORTO_SPESO_PRIMO_PREF', 'Importo speso primo prefinanziamento', NULL, 'DECIMAL', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('41cf7e5f-2a24-4cc0-a74a-dbc83281c3e9'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_IMP_RICHIESTO_SEC_PREF', 'Importo richiesto secondo prefinanziamento', NULL, 'DECIMAL', 'NO', 60, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('7df5a48c-9738-4b5a-a2ec-f2ee1c72ec72'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_IMP_TOT_ACCORDATO', 'Importo totale accordato', NULL, 'DECIMAL', 'NO', 10, NULL, 'select ed.max_amount_of_total_budget_value || ''''  from eu_datasheet ed where ed.project_code = ''{project_code}'' and ed.payment_order_number = 0', NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('e819ffda-17e4-4a8d-b245-3d2ec589c3c8'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_PERC_SPESA_PRIMO_PREF', 'Percentuale spesa primo prefinanziamento', NULL, 'NUMBER', 'NO', 40, NULL, NULL, NULL, '^(?:100(?:[.,]0{1,2})?|[1-9]?[0-9](?:[.,][0-9]{1,2})?)$', 'Inserire un valore minore o uguale a 100', 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('445ad34e-4b08-428b-a603-133781c44842'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_PRIMO_PREF', 'Primo prefinanziamento', 'Primo prefinanziamento pagato', 'DECIMAL', 'NO', 20, NULL, 'select ed.prefinancing_payment_amount || '''' from eu_datasheet ed where ed.project_code = ''{project_code}'' and ed.payment_order_number = 0', NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('8e16625d-5bc2-4bf1-b3ff-23c526ebae06'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_SEC_PREF_DA_EROGARE', 'Secondo prefinanziamento da erogare', NULL, 'DECIMAL', 'NO', 80, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('ca87b795-d8b4-465a-b1cb-6cea674ccf00'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_SEC_PREF_MAX_IMP_SPETT', 'Secondo prefinanziamento spettante (importo massimo)', NULL, 'DECIMAL', 'NO', 70, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('bc9d1f07-06ef-4790-947b-03f8d9fb0e5d'::uuid, '946aae2e-deba-4be3-95c7-9344defef242'::uuid, 'RIP_PER_CHK_KA171_CHANGE_DURATION_GRANT', 'Shorten/prolong grant agreement duration to 24/36 months', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-05-20 13:15:17.291', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('1a6b4cd0-d5fa-4922-8524-cb49f23b1a9d'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-05-20 12:01:41.233', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('48a26056-2026-4feb-9c93-389411a93145'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_CORRISP_RAP_LEG', 'Il Rappresentante legale corrisponde a quello indicato nel PMM ', '<b>Il rappresentante legale non corrisponde a quello indicato nel PMM</b>', 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('9034ba84-04c3-4a6d-9d85-61b724c90761'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_DOH', 'È stata allegata la Dichiarazione d’Onore', '<b>La Dichiarazione d’onore non è stata allegata:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 20, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('aea90439-ca8a-4750-b466-71c78ca7f45e'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_DOH_FIRMA', 'La Dichiarazione d’Onore è stata firmata dal RL', '<b>Nella Dichiarazione d’onore manca la firma del Rappresentante Legale:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 21, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('af9dd312-9bd0-4368-94fd-80b3f2865740'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_DOH_FIRMA_COERENTE', 'La Dichiarazione d’onore inviata è stata firmata dal RL risultante nella nostra banca dati', '<b>La Dichiarazione d’onore inviata non è stata firmata dal Rappresentante Legale risultante nella nostra banca dati {{NOME_COGNOME_RL}} ma da altra persona.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una si prega di predisporre dichiarazione, firmata dal Legale Rappresentante, in cui indicate che il firmatario della Dichiarazione d’Onore del report è il nuovo Rappresentante Legale; in caso di persona delegata alla firma in sostituzione del Rappresentante Legale occorre allegare alla candidatura il relativo Decreto di Nomina.', 'BOOLEAN', 'NO', 25, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('cd920277-29ee-44d1-947e-4456ddbec565'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_DOH_FIRMA_VALIDA', 'La firma digitale della Dichiarazione d’Onore è valida', '<b>La firma digitale della Dichiarazione d’onore non è valida:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 22, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('d236c426-5c42-4c27-961b-45368b564594'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_DOH_PROGETTO_COERENTE', 'Il codice progetto della Dichiarazione d’onore corrisponde al codice progetto', '<b>Il codice progetto della Dichiarazione d’onore non corrisponde al codice progetto:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 24, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('54b0b5ef-ea32-478f-869d-d9fdfe254f2b'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_DOH_PROGETTO_LEGGIBILE', 'Il codice di progetto della Dichiarazione d’onore è leggibile', '<b>Il codice di progetto della Dichiarazione d’onore è illeggibile:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 23, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('f89794b3-2213-4a14-a299-31eef6826334'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_REPORT_COMPLETO', 'Il Periodic Report è completo in tutte le sue parti', '<b>Il Periodic Report non è completo in tutte le sue parti.</b> Si prega di riaccedere al report in BM e compilarlo in tutte le sue parti e rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('1193ce41-fed4-4cee-817a-6bfb59ecc630'::uuid, '946aae2e-deba-4be3-95c7-9344defef242'::uuid, 'RIP_PER_CHK_KA171_REQ_ADDITIONAL_FUNDING', 'Request additional funding for your project following a possible redistribution of funds', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-05-20 13:15:17.291', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('d227bfc7-d640-440b-a779-5cf9efed4d0b'::uuid, '946aae2e-deba-4be3-95c7-9344defef242'::uuid, 'RIP_PER_CHK_KA171_RETURN_FUNDS_AN', 'Return funds to the National Agency', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-05-20 13:15:17.291', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('c4809799-36de-4470-b2de-11f71ed87d57'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 45, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-05-20 11:58:41.972', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('2a434cf8-f290-4918-bbbe-d3f3f2268c4b'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_ALTRE_ATTIVITA', 'Sono descritte le attività svolte da altre organizzazioni eventualmente coinvolte e non formalmente partner del progetto?', NULL, 'BOOLEAN', 'NO', 60, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('c663e986-b47d-42a7-b50f-77775ab9a70b'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 80, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('44b80b70-740e-478d-bccd-4db29498e03a'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_ATTIVITA_MONITORAGGIO', 'Sono state svolte attività di monitoraggio?', 'Dal report si evince che <b>non sono state svolte attività di monitoraggio.</b> Si prega di riaccedere al report in BM, inserire indicazioni sulle attività di monitoraggio o le motivazioni per cui non sono state ancora effettuate e rinviare il report on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato.', 'BOOLEAN', 'NO', 50, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('fed60519-f604-4b88-8233-69ba8a17409d'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_COLLABORAZIONE_PARTNER', 'La collaborazione dei partner è soddisfacente', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('abdcf9e8-9cbd-4cd1-9b99-2d03a0c46194'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_CORRISP_OBIETTIVI', 'Il progetto si sta realizzando in linea con gli obiettivi posti', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli obiettivi indicati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('10d5a747-5440-46fe-914d-5148378aae1e'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_CRITICITA', 'Sono state riscontrate criticità', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('378a0b17-6822-40bc-b3ad-d255d7954cc2'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_MODIFICHE_PARTENARIATO', 'Ci sono state modifiche alla composizione originaria del partenariato ', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('09d6927a-38a1-4a74-9579-31003b8b1cb7'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_MOD_PARTENARIATO_COM_AN', 'Se sì, sono state comunicate all’AN', 'Dal report si evince che sono state fatte <b>modifiche alla composizione originaria del partenariato</b> che non sono state comunicate a questa agenzia. E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio di partenariato, se ci sono state rinunce, se questo cambio ha comportato una modifica della distribuzione del budget.', 'BOOLEAN', 'NO', 41, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('61dac7b3-ffca-4102-9183-f9620bc840d4'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_WP_AGGIORNATI', 'Nel BM i WP (descrizione WP, date attività, ecc.) sono aggiornati', '<b>I dati relativi ai WP (descrizione, date attività, ecc.) non sono stati aggiornati in BM.</b> Si prega di riaccedere al report in BM e aggiornare i Work packages secondo quanto realizzato fino ad ora, quindi rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 70, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('8228cc66-2893-40e2-a3f6-d35435c943cd'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 81, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('c4aa622f-4449-4104-85ee-4bc3f0ac2c15'::uuid, 'd2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, 'RIP_PER_CHK_KA220_BUDGET_IMP_RICHIESTO_SEC_PREF', 'Importo richiesto secondo prefinanziamento', NULL, 'DECIMAL', 'NO', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('b5919674-18a2-45d9-9e99-4273ce308ad6'::uuid, 'd2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, 'RIP_PER_CHK_KA220_BUDGET_IMP_TOT_ACCORDATO', 'Importo totale accordato', NULL, 'DECIMAL', 'NO', 10, NULL, 'select ed.max_amount_of_total_budget_value || ''''  from eu_datasheet ed where ed.project_code = ''{project_code}'' and ed.payment_order_number = 0', NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('3bf858bf-084e-4ca1-8483-0f9a25be72ee'::uuid, 'd2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, 'RIP_PER_CHK_KA220_BUDGET_PERC_SPESA_PRIMO_PREF', 'Percentuale spesa primo prefinanziamento', NULL, 'NUMBER', 'NO', 30, NULL, NULL, NULL, '^(?:100(?:[.,]0{1,2})?|[1-9]?[0-9](?:[.,][0-9]{1,2})?)$', 'Inserire un valore minore o uguale a 100', 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('f0adc86f-3669-4542-ab56-0a908c9ed93d'::uuid, 'd2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, 'RIP_PER_CHK_KA220_BUDGET_PRIMO_PREF', 'Primo prefinanziamento', 'Primo prefinanziamento pagato', 'DECIMAL', 'NO', 20, NULL, 'select ed.prefinancing_payment_amount || '''' from eu_datasheet ed where ed.project_code = ''{project_code}'' and ed.payment_order_number = 0', NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('3ec56722-68b2-4f86-88fe-20537541df21'::uuid, 'd2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, 'RIP_PER_CHK_KA220_BUDGET_SEC_PREF_DA_EROGARE', 'Secondo prefinanziamento da erogare', NULL, 'DECIMAL', 'NO', 60, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('c014132c-6c08-44c8-b770-b84cfce26d9b'::uuid, 'd2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, 'RIP_PER_CHK_KA220_BUDGET_SEC_PREF_MAX_IMP_SPETT', 'Secondo prefinanziamento spettante (importo massimo)', NULL, 'DECIMAL', 'NO', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('ce23502d-8914-499c-bcad-02ff1f946293'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_DESC_ELEMENTI_POSITIVI', 'Descrizione elementi particolarmente positivi', NULL, 'HIDDEN_TEXT', 'NO', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-15 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('d4b4b814-d80e-458e-b784-ff31a46878a6'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'Sono stati riscontrati elementi particolarmente positivi', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-15 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('1e6e0293-5548-40f7-8279-e1daecafa628'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_SITO_WEB', 'Sito web', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-15 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('e7f2cf6d-6909-484c-9aa0-80159738daff'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_URL_SITO_WEB', 'URL', NULL, 'HIDDEN_TEXT', 'NO', 60, NULL, NULL, NULL, '\b(?:https?:\/\/|www\.)\S+\b', 'L’indirizzo web inserito non è valido', 'YES', '2026-04-15 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('dc2c114e-5a80-46e1-b8f6-5cd3930c57c3'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_ALTRE_ATTIVITA', 'Sono descritte le attività svolte da altre organizzazioni eventualmente coinvolte e non formalmente partner del progetto ?', NULL, 'BOOLEAN', 'NO', 80, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('c2dd426c-5cc4-4996-a9e9-814f64ed7d1a'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 140, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('94c7ffd4-9cc6-4fce-a240-ef4a64111559'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_COLLABORAZIONE_PARTNER', 'La collaborazione dei partner è soddisfacente', NULL, 'BOOLEAN', 'NO', 60, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('734dd43e-eb99-47ad-9c02-a18bb96ef30b'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_CORRISP_OBIETTIVI', 'Il progetto si sta realizzando in linea con gli obiettivi posti', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli obiettivi indicati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('a957a8ac-ab14-4c6a-a893-641db5931cfb'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_CRITICITA', 'Sono state riscontrate criticità', NULL, 'BOOLEAN', 'NO', 90, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('e992abfd-b958-483b-93de-5922d85eaa9c'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_INDICATORI_PROG_OK', 'Il progetto si sta realizzando in linea con gli indicatori specificati in candidatura', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli indicatori specificati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 130, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('1b388b02-665a-457f-8cbc-292d92cd7ac5'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_MODIFICHE_PARTENARIATO', 'Ci sono state modifiche alla composizione originaria del partenariato ', NULL, 'BOOLEAN', 'NO', 70, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('c04843b0-c476-4f7f-b2c7-84e62927c49a'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_MOD_PARTENARIATO_COM_AN', 'Se sì, sono state comunicate all’AN', 'Dal report si evince che sono state fatte <b>modifiche alla composizione originaria del partenariato</b> che non sono state comunicate a questa agenzia. E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio di partenariato, se ci sono state rinunce, se questo cambio ha comportato una modifica della distribuzione del budget.', 'BOOLEAN', 'NO', 71, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('9d3dbd03-3096-42b0-b7c1-15765f257029'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_REALIZZAZ_ATT_MON_PARZ', 'La sezione relativa alle attività di monitoraggio è compilata parzialmente', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('adbcf978-4eb3-4d72-aa46-b6278cf73d26'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_REALIZZAZIONE_ATT_MON', 'La sezione relativa alle attività di monitoraggio è compilata ', '<b>La sezione relativa alle attività di monitoraggio non è compilata.</b> Si prega di riaccedere al report in BM e compilarlo in tutte le sue parti e rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 40, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('34227ddd-492c-408c-86ef-ec9d76a2dff1'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_REALIZZAZIONE_PROGETTO', 'La sezione relativa alla realizzazione del progetto è compilata ', '<b>La sezione relativa alla realizzazione del progetto non è compilata.</b> Si prega di riaccedere al report in BM e compilarlo in tutte le sue parti e rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 20, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('dcd5db45-4d31-4582-bfd5-40f779274ec0'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_REALIZZAZ_PROG_PARZIALE', 'La sezione relativa alla realizzazione del progetto è compilata parzialmente', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('64c3a5f8-6b08-42d4-9c97-b944368ef520'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_WP_OBIETTIVI_RAGGIUNTI', 'I WP si stanno realizzando in linea con quanto indicato in candidatura', 'Dal report si evince che <b>i WP e le relative attività non si stanno realizzando in linea con quanto indicato in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 110, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('ae6d6ce4-f857-4ddc-b297-eb7cadc79e75'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_WP_TARGET_AGGIORNATI', 'I target group delle attività dei WP dei risultati progettuali sono stati aggiornati in BM', '<b>I dati relativi  ai target group delle attività dei WP dei risultati progettuali non sono stati aggiornati in BM.</b> Si prega di riaccedere al report in BM e aggiornare i Work packages secondo quanto realizzato fino ad ora, quindi rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 120, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('920e4adc-5af3-497d-8786-39c49792c6af'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 141, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('6c6a107c-d885-4649-b984-f091b77f685d'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_ALTRE_ATTIVITA', 'Sono descritte le attività svolte da altre organizzazioni eventualmente coinvolte e non formalmente partner del progetto ?', NULL, 'BOOLEAN', 'NO', 60, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('cd1a6f69-4d57-425b-8e4a-5f7ede47c3cd'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 80, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('8d598fba-fd63-4ce5-adec-ff1c25c93f4d'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_ATTIVITA_MONITORAGGIO', 'Sono state svolte attività di monitoraggio?', 'Dal report si evince che <b>non sono state svolte attività di monitoraggio.</b> Si prega di riaccedere al report in BM, inserire indicazioni sulle attività di monitoraggio o le motivazioni per cui non sono state ancora effettuate e rinviare il report on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato.', 'BOOLEAN', 'NO', 50, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('35aad322-f790-42d8-a60e-a1a902c86f97'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_COLLABORAZIONE_PARTNER', 'La collaborazione dei partner è soddisfacente', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('de8a4ce1-eb10-45fa-a720-92686fb33ee9'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_CORRISP_OBIETTIVI', 'Il progetto si sta realizzando in linea con gli obiettivi posti', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli obiettivi indicati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('07d010c4-6106-46c8-8606-5e3cb7f37052'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_CRITICITA', 'Sono state riscontrate criticità', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('6ad1c361-b1d0-4900-869c-baf49d18dfdb'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_MODIFICHE_PARTENARIATO', 'Ci sono state modifiche alla composizione originaria del partenariato ', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('204a41a6-d535-4d98-b146-92d30f64e1bd'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_MOD_PARTENARIATO_COM_AN', 'Se sì, sono state comunicate all’AN', 'Dal report si evince che sono state fatte <b>modifiche alla composizione originaria del partenariato</b> che non sono state comunicate a questa agenzia. E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio di partenariato, se ci sono state rinunce, se questo cambio ha comportato una modifica della distribuzione del budget.', 'BOOLEAN', 'NO', 41, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('b417bda3-6110-4a52-b190-af7efbfd614c'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_WP_AGGIORNATI', 'Nel BM i WP (descrizione WP, date attività, ecc.) sono aggiornati', '<b>I dati relativi ai WP (descrizione, date attività, ecc.) non sono stati aggiornati in BM.</b> Si prega di riaccedere al report in BM e aggiornare i Work packages secondo quanto realizzato fino ad ora, quindi rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 70, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('abdc2730-06e2-4881-ad6a-9b8c9ad63ea6'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 81, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('225b2284-21d9-4dd3-ba24-71733e102835'::uuid, '4516e7a8-362a-4d7c-9a0f-824a37656a0f'::uuid, 'RIP_ACC_PRG_CHK_NOTE_CHECKLIST', 'Note da allegare alla checklist', NULL, 'TEXT', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-05-20 12:23:31.007', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('ee73971d-a051-4ec6-af7a-d7f701c8066f'::uuid, 'ac4426c4-4ada-43db-89fe-db1ace7b86f5'::uuid, 'RIP_PER_CHK_NOTE_CHECKLIST', 'Note da allegare alla checklist', NULL, 'TEXT', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('801081f5-4cda-447e-b4f1-43a3c5586221'::uuid, 'ac4426c4-4ada-43db-89fe-db1ace7b86f5'::uuid, 'RIP_PER_CHK_NOTE_RICHIESTA_INTEGRAZIONE', 'Note da allegare alla richiesta integrazione', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('93125426-07c1-41d4-8698-58cdfd788c84'::uuid, 'f8d1ac50-cae0-4f61-b0ad-352fdd89ba43'::uuid, 'RIP_PER_CHK_REPORT_ASSENTE_FL_REPORT_ASSENTE', 'Il Periodic Report non è stato inviato', 'Il Periodic Report non è stato inviato', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('ad67f105-7c8d-45be-a34a-d86b53446f03'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, 'RIP_PER_KA220_CHK_GIUDIZIO_NOTE', 'Note', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-15 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('4ad86b16-d793-451a-ac9c-b184df924157'::uuid, '98b85833-a03b-45c6-885e-6ccd1ec89e70'::uuid, 'RIP_PRO_CHK_ESITO_NOTE_INTERNE', 'Note interne', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:33:49.291', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('87527eb8-c8cc-4395-82ba-536f75ee0de4'::uuid, '98b85833-a03b-45c6-885e-6ccd1ec89e70'::uuid, 'RIP_PRO_CHK_ESITO_VALORE', 'Esito', NULL, 'SELECT_QUERY', 'NO', 10, 'SELECT * FROM ( VALUES (''DV'', ''Da valutare''), (''POS'', ''Valutazione positiva''), (''NEG'', ''Valutazione negativa'') ) AS t(value, label);', NULL, 'DV', NULL, NULL, 'YES', '2026-04-24 17:33:49.291', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('e4989dc7-fd66-4ff9-b60d-f5776a64c42a'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_CORRISP_RAP_LEG', 'Il Rappresentante legale corrisponde a quello indicato nel PMM ', '<b>Il rappresentante legale non corrisponde a quello indicato nel PMM</b>', 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('94233163-dea8-43a0-921d-38868bbde09d'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_DOH', 'È stata allegata la Dichiarazione d’Onore', '<b>La Dichiarazione d’onore non è stata allegata:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 20, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('d3161e9a-1c75-4351-be33-47da462d823e'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_DOH_FIRMA', 'La Dichiarazione d’Onore è stata firmata dal RL', '<b>Nella Dichiarazione d’onore manca la firma del Rappresentante Legale:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 21, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('09a4abfd-33e2-40cb-be29-78d87592f0f7'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_DOH_FIRMA_COERENTE', 'La Dichiarazione d’onore inviata è stata firmata dal RL risultante nella nostra banca dati', '<b>La Dichiarazione d’onore inviata non è stata firmata dal Rappresentante Legale risultante nella nostra banca dati {{NOME_COGNOME_RL}} ma da altra persona.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una si prega di predisporre dichiarazione, firmata dal Legale Rappresentante, in cui indicate che il firmatario della Dichiarazione d’Onore del report è il nuovo Rappresentante Legale; in caso di persona delegata alla firma in sostituzione del Rappresentante Legale occorre allegare alla candidatura il relativo Decreto di Nomina.', 'BOOLEAN', 'NO', 25, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('a19f416f-43b6-4d3b-abe3-b6419b2c2549'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_DOH_FIRMA_VALIDA', 'La firma digitale della Dichiarazione d’Onore è valida', '<b>La firma digitale della Dichiarazione d’onore non è valida:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 22, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('5d99ff79-9823-472f-b88c-081b195c728f'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_DOH_PROGETTO_COERENTE', 'Il codice progetto della Dichiarazione d’onore corrisponde al codice progetto', '<b>Il codice progetto della Dichiarazione d’onore non corrisponde al codice progetto:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 24, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('430fde6d-6f36-42ce-9f86-8721dd619221'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_DOH_PROGETTO_LEGGIBILE', 'Il codice di progetto della Dichiarazione d’onore è leggibile', '<b>Il codice di progetto della Dichiarazione d’onore è illeggibile:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 23, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('e3324501-bc86-4e7c-af89-0eaf8c11817d'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_REPORT_COMPLETO', 'Il Progress Report è completo in tutte le sue parti', '<b>Il progress report non è completo in tutte le sue parti.</b> Si prega di riaccedere al report in BM e compilarlo in tutte le sue parti e rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('6b5da912-c34b-4b3b-bb63-c71d1a8f3885'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'RIP_PRO_CHK_GIUDIZIO_DETTAGLIO', 'Dettaglio', NULL, 'TEXT', 'NO', 15, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-10-11 09:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 1000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('47aadfdc-3d69-4e71-b709-580aeb8b18bc'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'RIP_PRO_CHK_GIUDIZIO_VALORE', 'Giudizio', NULL, 'SELECT_QUERY', 'NO', 10, 'SELECT g.cd_giudizio AS value,
       g.db_label    AS label
FROM eplusop.ops_prg_rip_giudizio g
ORDER BY g.db_ordinamento;', NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('05abf254-f2ee-450d-bbcf-97ba0410c861'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_ALTRE_ATTIVITA', 'Sono descritte le attività svolte da altre organizzazioni eventualmente coinvolte e non formalmente partner del progetto?', NULL, 'BOOLEAN', 'NO', 60, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('94decee0-8766-44de-b93e-591589d139fe'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 80, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('385d9e74-5b53-4b68-9e29-dc9ba108744f'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_ATTIVITA_MONITORAGGIO', 'Sono state svolte attività di monitoraggio?', 'Dal report si evince che <b>non sono state svolte attività di monitoraggio.</b> Si prega di riaccedere al report in BM, inserire indicazioni sulle attività di monitoraggio o le motivazioni per cui non sono state ancora effettuate e rinviare il report on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato.', 'BOOLEAN', 'NO', 50, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('83824d79-fa04-4a50-a4f3-a0892323acc6'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_COLLABORAZIONE_PARTNER', 'La collaborazione dei partner è soddisfacente', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('82c39e26-6763-49df-bcda-3d96bb469df7'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_CORRISP_OBIETTIVI', 'Il progetto si sta realizzando in linea con gli obiettivi posti', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli obiettivi indicati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('6ff40e47-1ff1-4de2-8fd6-03ce4fca548b'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_CRITICITA', 'Sono state riscontrate criticità', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('7b620f58-7e02-417a-b9d4-c7d80cf6c993'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_MODIFICHE_PARTENARIATO', 'Ci sono state modifiche alla composizione originaria del partenariato ', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('839d83af-115c-476a-9fd2-4af5d2460bb9'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_MOD_PARTENARIATO_COM_AN', 'Se sì, sono state comunicate all’AN', 'Dal report si evince che sono state fatte <b>modifiche alla composizione originaria del partenariato</b> che non sono state comunicate a questa agenzia. E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio di partenariato, se ci sono state rinunce, se questo cambio ha comportato una modifica della distribuzione del budget.', 'BOOLEAN', 'NO', 41, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('f62f03ba-d12a-4ff6-9b4a-ba432cfd274d'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_WP_AGGIORNATI', 'Nel BM i WP (descrizione WP, date attività, ecc.) sono aggiornati', '<b>I dati relativi ai WP (descrizione, date attività, ecc.) non sono stati aggiornati in BM.</b> Si prega di riaccedere al report in BM e aggiornare i Work packages secondo quanto realizzato fino ad ora, quindi rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 70, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('0ab41f4b-a701-41b7-9427-7ea139d7386f'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 81, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('5fd55b0f-9168-4be6-8abf-1ac25cf062cd'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_DESC_ELEMENTI_POSITIVI', 'Descrizione elementi particolarmente positivi', NULL, 'HIDDEN_TEXT', 'NO', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('2f9b8eb6-f2d0-49ae-9f74-1a69d520cb03'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'Sono stati riscontrati elementi particolarmente positivi', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('02fda4e4-f232-4ee3-9e56-d473174041b1'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_SITO_WEB', 'Sito web', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('68bd6901-4746-42f2-afe7-24b2366b8d35'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_URL_SITO_WEB', 'URL', NULL, 'HIDDEN_TEXT', 'NO', 60, NULL, NULL, NULL, '\b(?:https?:\/\/|www\.)\S+\b', 'L’indirizzo web inserito non è valido', 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('19df26fb-3f06-4929-9d39-da4ae1d81900'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 100, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('2c30d851-71be-4deb-a56a-2338edec024c'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_ASSOCIATED_PARTNER', 'Sono previsti associated partner', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('b17be8ed-febf-4c27-8347-d518b24642fa'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_COLLABORAZIONE_PARTNER', 'La collaborazione tra i partner è soddisfacente', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('6b7e8688-af81-401f-8fdf-5fc3519dcd75'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_CORRISP_OBIETTIVI', 'Il progetto si sta realizzando in linea con gli obiettivi posti', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli obiettivi indicati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('b74a9fdc-301c-4a7b-9fd5-f450fe067c44'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_CRITICITA', 'Sono state riscontrate criticità', NULL, 'BOOLEAN', 'NO', 90, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('9e9d1911-fbee-4cf7-811e-0e707512be38'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_DESCRIZIONE_WP', 'Sono descritti tutti i work package e le relative attività come da candidatura', 'Dal report si evince che <b>i WP e le relative attività non si stanno realizzando in linea con quanto indicato in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 50, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('e9374601-1814-4f48-8110-f134608a05d7'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_MODIFICHE_PARTENARIATO', 'Ci sono state modifiche alla composizione originaria del partenariato ', NULL, 'BOOLEAN', 'NO', 80, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('c0699bc1-e83b-4e1f-844b-0b7c663602f3'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_MOD_PARTENARIATO_COM_AN', 'Se sì, sono state comunicate all’AN', 'Dal report si evince che sono state fatte <b>modifiche alla composizione originaria del partenariato</b> che non sono state comunicate a questa agenzia. E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio di partenariato, se ci sono state rinunce, se questo cambio ha comportato una modifica della distribuzione del budget.', 'BOOLEAN', 'NO', 81, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('c552121a-6b6b-4641-bdf7-66f6486503a3'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_MONITORAGGIO_PROGETTO', 'Il monitoraggio progettuale è in corso ed è implementato in modo soddisfacente', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('0cd3bb6b-620f-4d41-814f-2a2bf6310992'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_PROGETTI_PROMOSSI', 'I risultati progettuali sono promossi e disseminati (se applicabile)', NULL, 'BOOLEAN', 'NO', 82, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('774c02b9-f224-48d6-9c30-edde4715c9bc'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_RAGGIUNGIMENTO_INDICATORI', 'Sono presenti informazioni sul livello di raggiungimento degli indicatori', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli indicatori specificati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 70, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('7e12aac3-79d8-4e75-a782-2e59da966fd9'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_TARGET_GROUP_ATT_WP_RIS', 'Sono descritti i target group delle attività dei WP e dei risultati progettuali', '<b>I dati relativi  ai target group delle attività dei WP e dei risultati progettuali non sono stati aggiornati in BM.</b> Si prega di riaccedere al report in BM e aggiornare i Work packages secondo quanto realizzato fino ad ora, quindi rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 60, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('427df0c0-63e8-497b-a002-9471bf782581'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 101, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('f1f00d18-3acc-4a30-a98b-68bdb52bf548'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_ALTRE_ATTIVITA', 'Sono descritte le attività svolte da altre organizzazioni eventualmente coinvolte e non formalmente partner del progetto ?', NULL, 'BOOLEAN', 'NO', 60, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('241f2059-2b54-45d8-ace6-495906f6511c'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 80, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('3cfb65ba-d15c-4e16-be17-3522b16805f4'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_ATTIVITA_MONITORAGGIO', 'Sono state svolte attività di monitoraggio?', 'Dal report si evince che <b>non sono state svolte attività di monitoraggio.</b> Si prega di riaccedere al report in BM, inserire indicazioni sulle attività di monitoraggio o le motivazioni per cui non sono state ancora effettuate e rinviare il report on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato.', 'BOOLEAN', 'NO', 50, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('49a565e8-f242-4ebd-848c-1ebf2e5f1d80'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_COLLABORAZIONE_PARTNER', 'La collaborazione dei partner è soddisfacente', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('39281b60-06c8-4eb0-a434-809d829ee870'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_CORRISP_OBIETTIVI', 'Il progetto si sta realizzando in linea con gli obiettivi posti', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli obiettivi indicati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('74c033e2-4fc8-464f-975a-f3e7a2f800cd'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_CRITICITA', 'Sono state riscontrate criticità', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('5df13454-9a7b-4843-a0c2-a4dae50d823f'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_MODIFICHE_PARTENARIATO', 'Ci sono state modifiche alla composizione originaria del partenariato ', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('0ada48e2-6c9c-435b-b5b4-dc6fdb9c125c'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_MOD_PARTENARIATO_COM_AN', 'Se sì, sono state comunicate all’AN', 'Dal report si evince che sono state fatte <b>modifiche alla composizione originaria del partenariato</b> che non sono state comunicate a questa agenzia. E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio di partenariato, se ci sono state rinunce, se questo cambio ha comportato una modifica della distribuzione del budget.', 'BOOLEAN', 'NO', 41, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('e1d48870-5125-4a28-a0df-1ea7080b8956'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_WP_AGGIORNATI', 'Nel BM i WP (descrizione WP, date attività, ecc.) sono aggiornati', '<b>I dati relativi ai WP (descrizione, date attività, ecc.) non sono stati aggiornati in BM.</b> Si prega di riaccedere al report in BM e aggiornare i Work packages secondo quanto realizzato fino ad ora, quindi rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 70, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('a73db055-58b9-4dbd-8723-5fb6af69558b'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 81, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('0af21939-33ca-49bc-a6fc-2d0b1a702f01'::uuid, '4c6533d3-5b43-4d2e-8882-05fb95899e66'::uuid, 'RIP_PRO_CHK_NOTE_CHECKLIST', 'Note da allegare alla checklist', NULL, 'TEXT', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('9da0d7e9-3664-4c80-b8b1-920e87624a9e'::uuid, '4c6533d3-5b43-4d2e-8882-05fb95899e66'::uuid, 'RIP_PRO_CHK_NOTE_COMUNICAZIONE_ESITO', 'Note da inserire nella comunicazione di esito', NULL, 'TEXT', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('53ee4931-cf2d-4b80-8431-80c16b120a80'::uuid, '4c6533d3-5b43-4d2e-8882-05fb95899e66'::uuid, 'RIP_PRO_CHK_NOTE_RICHIESTA_INTEGRAZIONE', 'Note da allegare alla richiesta integrazione', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('6fa07d5f-bde1-4d7f-9104-edbbba0eb9a8'::uuid, 'a4908423-68fd-4952-be53-864648278a81'::uuid, 'RIP_PRO_CHK_REPORT_ASSENTE_FL_REPORT_ASSENTE', 'Il Progress Report non è stato inviato', 'Il Progress Report non è stato inviato', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES ('90d14c05-e7e5-4caf-b70d-ea230dcad649'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'RIP_PRO_KA220_CHK_GIUDIZIO_NOTE', 'Note', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

/* CONFIGURAZIONE RULE CAMPO CHECKLIST */
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('df0d964b-787d-45da-aec5-b55938f7f7c5'::uuid, 'abdc2730-06e2-4881-ad6a-9b8c9ad63ea6'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('3ef16252-252d-4bff-b2ac-3aed0db42528'::uuid, 'abdc2730-06e2-4881-ad6a-9b8c9ad63ea6'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('ea225b2a-6939-4b16-8a1d-7e09318b4650'::uuid, '5fd55b0f-9168-4be6-8abf-1ac25cf062cd'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('0acabce1-198d-43f2-ba18-f2e5fabb798c'::uuid, '8228cc66-2893-40e2-a3f6-d35435c943cd'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('6609e5ea-8b89-47a4-b98b-356cbc78e39a'::uuid, '8228cc66-2893-40e2-a3f6-d35435c943cd'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('9b4d5372-a8e3-4ba7-aa4e-ac6a34e6a1cf'::uuid, '920e4adc-5af3-497d-8786-39c49792c6af'::uuid, 'RIP_PER_CHK_KA220_HED_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('701d67cc-61db-4488-8b23-9988aa0bb625'::uuid, '920e4adc-5af3-497d-8786-39c49792c6af'::uuid, 'RIP_PER_CHK_KA220_HED_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('fc635797-739d-4c53-b0e7-9ca0e6035cbc'::uuid, 'ce23502d-8914-499c-bcad-02ff1f946293'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('15af7475-5650-486f-8095-840d0e8ab68f'::uuid, 'd2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, 'RIP_ACC_PRG_CHK_KA220_GIUDIZIO_SITO_WEB', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('1aafc878-757e-491d-9aeb-fb3404e10a1a'::uuid, 'e7f2cf6d-6909-484c-9aa0-80159738daff'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_SITO_WEB', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('4a19501e-ffa6-4f95-8851-222ddc637cf2'::uuid, '68bd6901-4746-42f2-afe7-24b2366b8d35'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_SITO_WEB', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('4f7cc22d-79bc-4eed-bb95-14dccf87d6f2'::uuid, 'f95a8d15-b7e6-443c-b9d5-3ca2557d2ae4'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_ELEMENTI_POSITIVI', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('b946b89c-efc6-4a2a-b388-7da33345e008'::uuid, 'f95a8d15-b7e6-443c-b9d5-3ca2557d2ae4'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_ELEMENTI_POSITIVI', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('abe2595d-ebb7-4ab1-a3be-e2cdd6623013'::uuid, 'c246aaec-e366-40cd-9021-19954056a205'::uuid, 'RIP_ACC_PRG_CHK_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('dcb70dfb-65ad-4547-8b65-23f93aec2718'::uuid, 'c246aaec-e366-40cd-9021-19954056a205'::uuid, 'RIP_ACC_PRG_CHK_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('371d481a-342f-464c-bfee-41cd37d7bb03'::uuid, 'd2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_SITO_WEB', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('5b4f40f7-db64-43b0-b9ce-6270bec5a658'::uuid, 'd2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_SITO_WEB', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('373417e0-bb94-401a-b6b2-df431900a99e'::uuid, '5fd55b0f-9168-4be6-8abf-1ac25cf062cd'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('e8af9cb7-ce9e-4f32-bc28-dd40e576ac89'::uuid, 'ce23502d-8914-499c-bcad-02ff1f946293'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('f09f40ec-66ae-4a30-a3bf-78cfb99246a9'::uuid, 'd2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, 'RIP_ACC_PRG_CHK_KA220_GIUDIZIO_SITO_WEB', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('38c2f211-a2d9-4502-92ac-faec6f809784'::uuid, 'e7f2cf6d-6909-484c-9aa0-80159738daff'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_SITO_WEB', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('f9a03686-5894-4a28-83a2-391aff62db1d'::uuid, '68bd6901-4746-42f2-afe7-24b2366b8d35'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_SITO_WEB', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('0badae38-1126-4bef-8b76-229f898c3b01'::uuid, 'a73db055-58b9-4dbd-8723-5fb6af69558b'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('af942098-3e3b-414b-8853-ec683a275d83'::uuid, 'a73db055-58b9-4dbd-8723-5fb6af69558b'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('4e88b200-623c-40d7-9dfa-ec491123e102'::uuid, '0ab41f4b-a701-41b7-9427-7ea139d7386f'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('61a41c4f-559a-4289-a41a-7178b4399c0b'::uuid, '0ab41f4b-a701-41b7-9427-7ea139d7386f'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('08582827-5608-4332-80bb-1b5b0f72979b'::uuid, '920e4adc-5af3-497d-8786-39c49792c6af'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('29bb71e1-04e5-4108-a944-7eb4a26a69d3'::uuid, '427df0c0-63e8-497b-a002-9471bf782581'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('595173c6-6453-496d-946d-18f3ec86d5d3'::uuid, 'c4809799-36de-4470-b2de-11f71ed87d57'::uuid, 'RIP_PER_CHK_KA171_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('055743f5-ae1b-41c0-9d06-c9e81ee90f2f'::uuid, 'c4809799-36de-4470-b2de-11f71ed87d57'::uuid, 'RIP_PER_CHK_KA171_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL) ON CONFLICT DO NOTHING;

-- Record TEST mancanti riallineati (ops_chk_mtd_campo_rule).
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('184c419c-cbd5-4a63-a05c-2a5b5f5c6b18'::uuid, '0e3b3281-c809-4f2c-b1b2-4f0ff4fa910f'::uuid, NULL, 'ALERT_IF_EXCEEDS_PROJECT_END', 'TEXT', 'CASE WHEN TO_DATE(:EME_RV_MAP_CDIA_DATA_FINE, ''YYYY-MM-DD'') > p.project_end_date THEN ''ATTENZIONE: La nuova data fine attività ('' || TO_CHAR(TO_DATE(:EME_RV_MAP_CDIA_DATA_FINE, ''YYYY-MM-DD''), ''DD/MM/YYYY'') || '') supera la data fine del progetto ('' || TO_CHAR(p.project_end_date, ''DD/MM/YYYY'') || ''). La durata del progetto non può essere modificata.'' ELSE NULL END', 'NO', 100, '2026-10-23 00:00:00.000', NULL, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('563de1b9-2f19-4777-9c73-6a06e58e785d'::uuid, '5f622b0a-1138-41c5-8181-c6cae0eb1124'::uuid, 'EME_CHK_PARERE', 'Negativo', 'HIDDEN_TEXT', NULL, 'NO', 2, '2026-03-17 10:55:05.996', NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('603951ca-c73c-4286-a987-343c72e1f5cd'::uuid, '97fe66ed-ac48-4da2-9e8c-64f90a902e86'::uuid, 'EME_RV_MAP_SDP_DURATA_SOSPENSIONE', '<=FIELD:EME_RV_MAP_SDP_RIPRESA_ATTIVITA', 'DATE', NULL, 'YES', 1, '2026-07-15 16:22:29.717', NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('d18e795e-dac7-43fb-8b08-0563bcaac380'::uuid, '191c2d16-e285-41a6-8730-03003df90c86'::uuid, 'EME_RV_MAP_SDP_RIPRESA_ATTIVITA', '>=FIELD:EME_RV_MAP_SDP_DURATA_SOSPENSIONE', 'DATE', NULL, 'YES', 1, '2026-07-15 16:22:29.717', NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('5adec96f-96d9-4bed-92f5-2e2637935174'::uuid, '5f622b0a-1138-41c5-8181-c6cae0eb1124'::uuid, 'EME_CHK_PARERE', 'Positivo', 'TEXT', NULL, 'YES', 1, '2026-03-17 10:55:05.977', NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('131fa343-df65-4e8f-a5ff-b56e86ecfad3'::uuid, 'db0d1f8a-6ae1-4698-a758-e8aaa9eaeaf6'::uuid, NULL, '>=0', 'BOOLEAN', 'I mesi di sospensione non possono essere negativi', 'NO', 5, '2026-10-15 18:10:54.234', NULL, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES ('6f3ebef4-6486-4f1c-81ba-9c098d810930'::uuid, NULL, NULL, 'AT_LEAST_ONE_OF(EME_RV_CDO_CAO_CODICE_FISCALE,EME_RV_CDO_CAO_NATURA_GIURIDICA,EME_RV_CDO_CAO_RAGIONE_SOCIALE,EME_RV_CDO_CO_NUOVO_OID)', 'BOOLEAN', 'Compilare almeno uno tra: Codice Fiscale, Natura Giuridica o Ragione Sociale, Nuovo OID', 'NO', 10, '2026-10-15 15:40:52.577', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid) ON CONFLICT DO NOTHING;


/* CONFIGURAZIONE STATO REPORT CHECKLIST */
INSERT INTO eplusop.ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES ('e3d27017-d595-4ff3-8b40-9014906241f7'::uuid, 'DV', 'Da valutare', 'RIP', 10, 'NO', 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES ('41cc0558-1887-4637-9a77-e2abf1049ad5'::uuid, 'VAL', 'Valutato positivamente', 'RIP', 20, 'YES', 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES ('c42883f7-99ce-4a40-ac46-963243422c64'::uuid, 'RIF', 'Rifiutato', 'RIP', 20, 'YES', 'NO') ON CONFLICT DO NOTHING;

-- Record TEST mancanti riallineati (ops_chk_mtd_stato).
INSERT INTO eplusop.ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES ('b37daafe-04ae-473b-aa09-b1fa392ee573'::uuid, 'BOZZA', 'In stato Bozza', 'EMENDAMENTO', 10, 'NO', 'NO') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES ('7ee1c97b-3a80-4231-9758-ccedb3774b87'::uuid, 'INVIATA', 'Inviata ad AN', 'EMENDAMENTO', 20, 'NO', 'NO') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES ('634e6f0c-b26f-4978-94cc-fcc0cf776d49'::uuid, 'INCARIC', 'Presa in carico da AN', 'EMENDAMENTO', 30, 'NO', 'NO') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES ('46ca9d0b-47f3-4275-960c-01284874d388'::uuid, 'RIGETT', 'Rigettato', 'EMENDAMENTO', 50, 'YES', 'NO') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES ('b5b05854-62e4-47f9-a89d-b23f6de29aeb'::uuid, 'EMEND', 'Emendato', 'EMENDAMENTO', 60, 'YES', 'NO') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES ('6d3fce54-e027-4349-ac9a-6710da993180'::uuid, 'IN_COMPILAZIONE', 'In compilazione', 'CHECKLIST', 10, 'NO', 'NO') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES ('c1ddde54-d367-44b3-bef3-dc1a5f646594'::uuid, 'COMPLETATA', 'Completata', 'CHECKLIST', 20, 'YES', 'NO') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES ('f19e8f5d-78a0-4f84-bed4-f659b74efee2'::uuid, 'IN_INTEGRAZIONE', 'In integrazione', 'EMENDAMENTO', 70, 'NO', 'NO') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES ('2260af1f-a700-4e2f-ab1d-69179b319136'::uuid, 'DAFIRM', 'Da Firmare', 'EMENDAMENTO', 40, 'NO', 'NO') ON CONFLICT DO NOTHING;


/* CONFIGURAZIONE PREGRESSO */
INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('475321c7-006f-495e-b133-201c1289c8c0'::uuid, 2022, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('05a15ba3-a37f-4826-9271-48ee08d833e7'::uuid, 2023, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('3745eab4-a602-4887-a45a-77e4594290b7'::uuid, 2024, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('6bc86116-829e-43f5-8dd0-a7527972ddbc'::uuid, 2025, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('d2002436-0a2c-419f-9240-449ebdd43037'::uuid, 2020, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('75b67620-13cc-4a06-80eb-8be54fccd4d9'::uuid, 2022, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('61a5fe15-54a4-4f7c-9fa8-2450e0f3b798'::uuid, 2023, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('e72a0400-5fa3-42d5-ae1e-ddd6551ae264'::uuid, 2024, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('87aa2c6b-415d-472d-b59a-aca193744c5c'::uuid, 2020, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('a7a67a65-13f7-413a-b71e-d41d05e11fac'::uuid, 2021, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('5701dff8-e632-4ae7-bf4c-d8b4d27a1c1d'::uuid, 2024, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('ab9ed2ab-4ba5-404e-adbb-15edfee8032f'::uuid, 2025, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('56269d24-41e0-4759-bd42-839cccfd1a5a'::uuid, 2024, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('04da2583-bb55-47a6-a4bc-d35b2bcb6512'::uuid, 2025, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('5b79ce0f-c81e-44f6-ad81-0b5f2d931ede'::uuid, 2024, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('171d543b-8f46-4338-82f9-50f0386679c9'::uuid, 2025, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('28df1860-4d6f-407f-bac0-fab190f4e9b0'::uuid, 2024, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '0f015950-2ac8-4a61-a1a3-5a6690fe4818'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('175ef256-09d7-4b24-942c-cad68996b405'::uuid, 2025, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '0f015950-2ac8-4a61-a1a3-5a6690fe4818'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('59015e78-cb84-4a39-a7c0-49dfca982581'::uuid, 2024, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('67f9babe-292c-4eab-9327-e4d8c62070f6'::uuid, 2025, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('a9e490d2-2c63-41ea-a26a-8c4dda271f95'::uuid, 2025, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('4c7bc2bc-e3c5-489e-aeb8-2726dece15d1'::uuid, 2024, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('734f8c61-106c-4ab1-b48a-ccd4377bc9e6'::uuid, 2025, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('41523bb8-9f59-41f3-8de6-18b4b36cf4f6'::uuid, 2024, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('396642da-733f-47c9-a1c4-5af7d16158f2'::uuid, 2021, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('2f4911ac-83bf-424a-b547-b6973bf5be45'::uuid, 2025, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

-- Record TEST mancanti riallineati (ops_prg_rip_cfg_reports_intermedi).
INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('f278a560-7619-4e5d-9d87-5874d25325bf'::uuid, 2023, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '0f015950-2ac8-4a61-a1a3-5a6690fe4818'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-07-17 15:51:17.340', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid, '2026-07-17 15:51:17.340', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('1a41a334-0ac0-4f0c-bcaa-a41db87dd294'::uuid, 2023, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-07-21 12:47:32.369', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid, '2026-07-21 12:47:32.369', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('b56c6071-360b-465d-a202-ebb62943db87'::uuid, 2023, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-07-21 12:52:47.455', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid, '2026-07-21 12:52:47.455', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('0028c990-363d-41a7-bee4-efc860a182e8'::uuid, 2023, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-07-21 12:53:52.430', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid, '2026-07-21 12:53:52.430', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('c722b74b-d1b2-4583-a3b9-68589d6e66f5'::uuid, 2023, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-07-21 12:54:05.211', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid, '2026-07-21 12:54:05.211', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('d82e57f4-6d62-4d19-a963-70960a38e432'::uuid, 2023, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-07-21 12:54:40.302', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid, '2026-07-21 12:54:40.302', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES ('1aa19725-9491-40d2-be16-00ed259409de'::uuid, 2023, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-07-21 13:18:54.569', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid, '2026-07-21 13:18:54.569', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid) ON CONFLICT DO NOTHING;


/* Giudizi report */

INSERT INTO eplusop.ops_prg_rip_giudizio
(id, cd_giudizio, db_label, db_descrizione, db_ordinamento)
VALUES('0e19742d-512a-4e22-88ae-51a25e521805'::uuid, 'SC', 'Scarso', '', 1) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_giudizio
(id, cd_giudizio, db_label, db_descrizione, db_ordinamento)
VALUES('ad5f33f0-a0ca-4122-8845-b89f2b6c0d75'::uuid, 'DE', 'Debole', 'Il Rapporto riporta le informazioni richieste e il quadro generale dello stato di avanzamento del progetto, che tuttavia risulta poco implementato e in ritardo rispetto alla candidatura approvata. Non sono indicate le motivazioni o, se indicate, non sono adeguate a motivare la scarsa implementazione del progetto. In generale le informazioni sono poco esaustive relativamente all’effettiva implementazione delle attività e dei risultati, anche parziali, raggiunti.', 2) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_giudizio
(id, cd_giudizio, db_label, db_descrizione, db_ordinamento)
VALUES('0342def1-ba28-4480-9ef6-a59cf2d1da39'::uuid, 'SU', 'Sufficiente', 'Il Rapporto riporta le informazioni richieste e il quadro generale dello stato di avanzamento del progetto. Tuttavia in alcune sezioni, queste vengono riportate in maniera estremamente succinta o imprecisa. Informazioni chiare sono descritte con riguardo alle azioni di monitoraggio nonché di disseminazione e promozione del progetto oltre che alla collaborazione dei partner.', 3) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_giudizio
(id, cd_giudizio, db_label, db_descrizione, db_ordinamento)
VALUES('4082166c-4b9e-4fa6-b7cc-2fcee5f19251'::uuid, 'BU', 'Buono', 'Il Rapporto riporta in maniera chiara e organizzata lo stato dell’arte del progetto e descrive in modo dettagliato tutti gli aspetti rilevanti del progetto nel periodo di riferimento. La procedura di monitoraggio è descritta in modo soddisfacente così come la parte relativa all’impatto e alla disseminazione ed informazione.', 4) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_giudizio
(id, cd_giudizio, db_label, db_descrizione, db_ordinamento)
VALUES('4e594414-0eb6-4f95-9b41-15a14894fff2'::uuid, 'MB', 'Molto buono', 'Il Rapporto descrive in modo più che soddisfacente le informazioni richieste giungendo ad un elevato grado di dettaglio. Il progetto è strutturato molto bene così come il sistema di monitoraggio e la sinergia tra i partner è elevata. Anche la parte sulla comunicazione e impatto è molto ben strutturata, dando una chiara evidenza delle attività realizzate e degli effetti intermedi del progetto.', 5) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_giudizio
(id, cd_giudizio, db_label, db_descrizione, db_ordinamento)
VALUES('51d8e448-eead-4fbd-8530-0a942a969009'::uuid, 'OT', 'Ottimo', 'Il Rapporto descrive in modo eccellente le informazioni richieste ed i risultati intermedi raggiunti grazie all’approccio estremamente logico e ben organizzato utilizzato. Il progetto è strutturato ottimamente, il sistema di monitoraggio è molto chiaro e realistico, così come la sinergia tra i partner, che è molto elevata. Allo stesso modo, la parte sulla comunicazione e impatto è molto ben strutturata, dando un’ottima descrizione delle attività realizzate e degli effetti intermedi del progetto.', 6) ON CONFLICT DO NOTHING;

-- WORKFLOW E ASSOCIAZIONI CHECKLIST EMENDAMENTI (REL10.0 / TEST).
-- Sorgenti storiche: REL10.0 - Emendamenti/02_dml/13 - Workflow.sql,
-- 14 - Variazioni Sezioni.sql e 7 - Tipi Sezioni.sql.
-- Dati finali assunti dalle estrazioni TEST 16, 17 e 18: 23 workflow,
-- 435 associazioni variazione-sezione e 1 associazione tipo-sezione.
-- Dipendenze: i tipi e le sezioni sono caricati dai moduli Emendamenti/Report;
-- gli stati sono caricati immediatamente prima in questo modulo. Il blocco
-- resta quindi dopo i record padre per rispettare tutte le FK.
-- Dei 20 workflow REL10, tutti e 20 sono presenti, con gli stessi valori,
-- nelle 23 righe TEST. Delle 38 associazioni REL10, 36 sono presenti in TEST;
-- le 2 assenti sono escluse perché TEST è la fonte di verità.
-- ON CONFLICT DO NOTHING rende il blocco ripetibile.

INSERT INTO eplusop.ops_chk_mtd_workflow
(id, id_tipo, id_stato_from, id_stato_to, fl_richiede_checklist, fl_richiede_firma, id_ruolo, nr_priorita, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('6fd9a89a-6858-403d-bb66-3619d228d719'::uuid, '2da82202-d59b-4bcf-84d4-7a78f5f57a64'::uuid, 'b37daafe-04ae-473b-aa09-b1fa392ee573'::uuid, '7ee1c97b-3a80-4231-9758-ccedb3774b87'::uuid, 'NO', 'NO', '6221827b-9b0c-49ff-8c20-a2772ae2e008'::uuid, 1, 'YES', '2026-02-17 14:46:07.776', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_workflow
(id, id_tipo, id_stato_from, id_stato_to, fl_richiede_checklist, fl_richiede_firma, id_ruolo, nr_priorita, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('1b6c0ee5-55d7-4a1f-8491-839eca99246a'::uuid, '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'b37daafe-04ae-473b-aa09-b1fa392ee573'::uuid, '7ee1c97b-3a80-4231-9758-ccedb3774b87'::uuid, 'YES', 'NO', '6221827b-9b0c-49ff-8c20-a2772ae2e008'::uuid, 1, 'YES', '2026-02-17 14:46:07.776', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_workflow
(id, id_tipo, id_stato_from, id_stato_to, fl_richiede_checklist, fl_richiede_firma, id_ruolo, nr_priorita, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('0f5d5a8e-fd28-4699-af4d-c22fc5f61fa7'::uuid, '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'b37daafe-04ae-473b-aa09-b1fa392ee573'::uuid, '7ee1c97b-3a80-4231-9758-ccedb3774b87'::uuid, 'YES', 'NO', '6221827b-9b0c-49ff-8c20-a2772ae2e008'::uuid, 1, 'YES', '2026-02-17 14:46:07.776', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_workflow
(id, id_tipo, id_stato_from, id_stato_to, fl_richiede_checklist, fl_richiede_firma, id_ruolo, nr_priorita, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('6628f0fb-3fb7-47a5-9839-36c1c1c33491'::uuid, '2da82202-d59b-4bcf-84d4-7a78f5f57a64'::uuid, 'b37daafe-04ae-473b-aa09-b1fa392ee573'::uuid, '7ee1c97b-3a80-4231-9758-ccedb3774b87'::uuid, 'NO', 'NO', '6221827b-9b0c-49ff-8c20-a2772ae2e009'::uuid, 1, 'YES', '2026-02-17 14:46:07.776', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_workflow
(id, id_tipo, id_stato_from, id_stato_to, fl_richiede_checklist, fl_richiede_firma, id_ruolo, nr_priorita, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('b347be46-b288-4557-aeb6-c452ee991f12'::uuid, '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'b37daafe-04ae-473b-aa09-b1fa392ee573'::uuid, '7ee1c97b-3a80-4231-9758-ccedb3774b87'::uuid, 'YES', 'NO', '6221827b-9b0c-49ff-8c20-a2772ae2e009'::uuid, 1, 'YES', '2026-02-17 14:46:07.776', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_workflow
(id, id_tipo, id_stato_from, id_stato_to, fl_richiede_checklist, fl_richiede_firma, id_ruolo, nr_priorita, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('4466f635-32fa-4108-acd3-d9e5516a095b'::uuid, '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'b37daafe-04ae-473b-aa09-b1fa392ee573'::uuid, '7ee1c97b-3a80-4231-9758-ccedb3774b87'::uuid, 'YES', 'NO', '6221827b-9b0c-49ff-8c20-a2772ae2e009'::uuid, 1, 'YES', '2026-02-17 14:46:07.776', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_workflow
(id, id_tipo, id_stato_from, id_stato_to, fl_richiede_checklist, fl_richiede_firma, id_ruolo, nr_priorita, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('626a183a-fcc8-4154-b862-28b6df91addf'::uuid, '2da82202-d59b-4bcf-84d4-7a78f5f57a64'::uuid, '7ee1c97b-3a80-4231-9758-ccedb3774b87'::uuid, '634e6f0c-b26f-4978-94cc-fcc0cf776d49'::uuid, 'NO', 'NO', 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, 1, 'YES', '2026-02-17 14:46:07.798', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_workflow
(id, id_tipo, id_stato_from, id_stato_to, fl_richiede_checklist, fl_richiede_firma, id_ruolo, nr_priorita, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('fd8067df-58e8-4475-92fd-1a1ea6fad26a'::uuid, '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, '7ee1c97b-3a80-4231-9758-ccedb3774b87'::uuid, '634e6f0c-b26f-4978-94cc-fcc0cf776d49'::uuid, 'NO', 'NO', 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, 1, 'YES', '2026-02-17 14:46:07.798', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_workflow
(id, id_tipo, id_stato_from, id_stato_to, fl_richiede_checklist, fl_richiede_firma, id_ruolo, nr_priorita, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('1ea730c9-4b30-4b2e-a94e-a4eaec988661'::uuid, '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, '7ee1c97b-3a80-4231-9758-ccedb3774b87'::uuid, '634e6f0c-b26f-4978-94cc-fcc0cf776d49'::uuid, 'NO', 'NO', 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, 1, 'YES', '2026-02-17 14:46:07.798', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_workflow
(id, id_tipo, id_stato_from, id_stato_to, fl_richiede_checklist, fl_richiede_firma, id_ruolo, nr_priorita, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('84773f55-dd1c-454d-a660-2e2b71a59094'::uuid, '2da82202-d59b-4bcf-84d4-7a78f5f57a64'::uuid, '634e6f0c-b26f-4978-94cc-fcc0cf776d49'::uuid, 'b5b05854-62e4-47f9-a89d-b23f6de29aeb'::uuid, 'YES', 'NO', 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, 1, 'YES', '2026-02-17 14:46:07.816', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_workflow
(id, id_tipo, id_stato_from, id_stato_to, fl_richiede_checklist, fl_richiede_firma, id_ruolo, nr_priorita, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('5e90b8d1-f561-4b9b-906d-d54bf8695be8'::uuid, '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, '634e6f0c-b26f-4978-94cc-fcc0cf776d49'::uuid, '2260af1f-a700-4e2f-ab1d-69179b319136'::uuid, 'YES', 'NO', 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, 1, 'YES', '2026-02-17 14:46:07.816', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_workflow
(id, id_tipo, id_stato_from, id_stato_to, fl_richiede_checklist, fl_richiede_firma, id_ruolo, nr_priorita, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('01f20d77-4a18-4794-b57d-4895b6b2964c'::uuid, '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, '634e6f0c-b26f-4978-94cc-fcc0cf776d49'::uuid, '2260af1f-a700-4e2f-ab1d-69179b319136'::uuid, 'YES', 'NO', 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, 1, 'YES', '2026-02-17 14:46:07.816', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_workflow
(id, id_tipo, id_stato_from, id_stato_to, fl_richiede_checklist, fl_richiede_firma, id_ruolo, nr_priorita, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('83630088-b911-4628-83ce-3a5353e76f88'::uuid, '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, '2260af1f-a700-4e2f-ab1d-69179b319136'::uuid, 'b5b05854-62e4-47f9-a89d-b23f6de29aeb'::uuid, 'NO', 'YES', 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, 1, 'YES', '2026-02-17 14:46:07.831', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_workflow
(id, id_tipo, id_stato_from, id_stato_to, fl_richiede_checklist, fl_richiede_firma, id_ruolo, nr_priorita, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('2f39a0bd-1cb6-4772-8b19-4299803cbae1'::uuid, '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, '2260af1f-a700-4e2f-ab1d-69179b319136'::uuid, 'b5b05854-62e4-47f9-a89d-b23f6de29aeb'::uuid, 'NO', 'YES', 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, 1, 'YES', '2026-02-17 14:46:07.831', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_workflow
(id, id_tipo, id_stato_from, id_stato_to, fl_richiede_checklist, fl_richiede_firma, id_ruolo, nr_priorita, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('517f9cf2-bb34-4195-8e12-8dc8122cd751'::uuid, '2da82202-d59b-4bcf-84d4-7a78f5f57a64'::uuid, '634e6f0c-b26f-4978-94cc-fcc0cf776d49'::uuid, '46ca9d0b-47f3-4275-960c-01284874d388'::uuid, 'NO', 'NO', 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, 1, 'YES', '2026-02-17 14:46:07.845', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_workflow
(id, id_tipo, id_stato_from, id_stato_to, fl_richiede_checklist, fl_richiede_firma, id_ruolo, nr_priorita, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('dcce2f72-eeff-49c4-ad77-ed1130d9482b'::uuid, '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, '634e6f0c-b26f-4978-94cc-fcc0cf776d49'::uuid, '46ca9d0b-47f3-4275-960c-01284874d388'::uuid, 'NO', 'NO', 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, 1, 'YES', '2026-02-17 14:46:07.845', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_workflow
(id, id_tipo, id_stato_from, id_stato_to, fl_richiede_checklist, fl_richiede_firma, id_ruolo, nr_priorita, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('8e537fb5-5440-4ffd-9c3d-3e53a5576140'::uuid, '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, '634e6f0c-b26f-4978-94cc-fcc0cf776d49'::uuid, '46ca9d0b-47f3-4275-960c-01284874d388'::uuid, 'NO', 'NO', 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, 1, 'YES', '2026-02-17 14:46:07.845', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_workflow
(id, id_tipo, id_stato_from, id_stato_to, fl_richiede_checklist, fl_richiede_firma, id_ruolo, nr_priorita, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('d914ea45-0e7a-4cde-8e4f-c093ecbee74e'::uuid, '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, '2260af1f-a700-4e2f-ab1d-69179b319136'::uuid, '46ca9d0b-47f3-4275-960c-01284874d388'::uuid, 'NO', 'NO', 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, 1, 'YES', '2026-02-17 14:46:07.862', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_workflow
(id, id_tipo, id_stato_from, id_stato_to, fl_richiede_checklist, fl_richiede_firma, id_ruolo, nr_priorita, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('c89baafb-3638-4cfd-8d71-36e8cabbfa09'::uuid, '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, '2260af1f-a700-4e2f-ab1d-69179b319136'::uuid, '46ca9d0b-47f3-4275-960c-01284874d388'::uuid, 'NO', 'NO', 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, 1, 'YES', '2026-02-17 14:46:07.862', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_workflow
(id, id_tipo, id_stato_from, id_stato_to, fl_richiede_checklist, fl_richiede_firma, id_ruolo, nr_priorita, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('6d75f9b0-222e-4417-b27c-ef7bcf106097'::uuid, '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, '6d3fce54-e027-4349-ac9a-6710da993180'::uuid, 'c1ddde54-d367-44b3-bef3-dc1a5f646594'::uuid, 'NO', 'NO', NULL, 1, 'YES', '2026-02-24 22:16:59.117', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_workflow
(id, id_tipo, id_stato_from, id_stato_to, fl_richiede_checklist, fl_richiede_firma, id_ruolo, nr_priorita, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('0f6e469c-63ab-4547-8c6a-620555d026b6'::uuid, '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'b37daafe-04ae-473b-aa09-b1fa392ee573'::uuid, '7ee1c97b-3a80-4231-9758-ccedb3774b87'::uuid, 'YES', 'NO', '6221827b-9b0c-49ff-8c20-a2772ae2e017'::uuid, 1, 'YES', '2026-02-17 14:46:07.776', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_workflow
(id, id_tipo, id_stato_from, id_stato_to, fl_richiede_checklist, fl_richiede_firma, id_ruolo, nr_priorita, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('48734cde-5b32-4dd0-a0c2-7b904c6088b3'::uuid, '2da82202-d59b-4bcf-84d4-7a78f5f57a64'::uuid, 'b37daafe-04ae-473b-aa09-b1fa392ee573'::uuid, '7ee1c97b-3a80-4231-9758-ccedb3774b87'::uuid, 'NO', 'NO', '6221827b-9b0c-49ff-8c20-a2772ae2e017'::uuid, 1, 'YES', '2026-04-08 16:59:59.969', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_workflow
(id, id_tipo, id_stato_from, id_stato_to, fl_richiede_checklist, fl_richiede_firma, id_ruolo, nr_priorita, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('89d7c67c-c7ec-43bd-9dab-ff1208206466'::uuid, '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'b37daafe-04ae-473b-aa09-b1fa392ee573'::uuid, '7ee1c97b-3a80-4231-9758-ccedb3774b87'::uuid, 'YES', 'NO', '6221827b-9b0c-49ff-8c20-a2772ae2e017'::uuid, 1, 'YES', '2026-02-17 14:46:07.776', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('37dd57d8-f365-40f9-bae9-490a87ecea20'::uuid, '09731f61-ef98-47f3-93ef-6ff3b57f9b39'::uuid, 'a4307430-1b06-4ccb-8786-94e449bbab16'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('a397dd9e-03cc-4d0a-8759-0dacacf27bb4'::uuid, '09731f61-ef98-47f3-93ef-6ff3b57f9b39'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('f4705b65-f099-4c4b-a05e-6a74b2b96c47'::uuid, '512906f1-c71d-4757-8d01-f5b627bbebd0'::uuid, '1fa6bf83-fddb-4336-bea4-cc8684fef747'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('e289f548-60b4-46d4-b8d0-b2d3b59b71ec'::uuid, '512906f1-c71d-4757-8d01-f5b627bbebd0'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('44054476-4af6-40c6-b89a-bbbe5183c892'::uuid, 'b1938559-0c20-4143-9871-d140782da6c9'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('b681828e-862f-4c48-8ed7-6a8d1585ba44'::uuid, 'b1938559-0c20-4143-9871-d140782da6c9'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('20eb6ec2-2582-4aee-9d45-b7ae145c9705'::uuid, '9bfbd0e1-a8ed-46eb-b460-2845c0c3363e'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('ba9da4fb-ee99-4b36-9d7d-513f5c6341f4'::uuid, '4282fb30-0873-46a3-ae2c-e144c94d7de2'::uuid, '7bf037d6-2c7a-4fc0-9fb5-0edee2c333c0'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('2d91e408-02cd-45de-baa2-796aa2c0def9'::uuid, '4282fb30-0873-46a3-ae2c-e144c94d7de2'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('64710962-78dd-4237-af4f-c02df46f63c1'::uuid, 'b02ee03a-295b-4272-b9c3-efb0bb5271d2'::uuid, '6b3a49aa-8b78-4faa-b3f4-7dfe5a2b4e13'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('24fe738f-9f07-414e-9ae9-e6112bbbf8d4'::uuid, 'b02ee03a-295b-4272-b9c3-efb0bb5271d2'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('2d169f2f-1d6c-4e1c-a0d1-b44420181790'::uuid, '61c2a8ad-0ca9-499c-9ed4-0121dcd6e6db'::uuid, '1974bf0b-58d9-4f28-9489-8e861480a866'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('ec29b947-8e07-4084-b57d-59aa463a448b'::uuid, '61c2a8ad-0ca9-499c-9ed4-0121dcd6e6db'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('76900f1a-641e-4ecf-bace-08c9811befcf'::uuid, '9bfbd0e1-a8ed-46eb-b460-2845c0c3363e'::uuid, 'eef53a64-6230-431d-a191-bd6c0e1a307c'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('ee2a1cd1-61ee-4ca6-98a4-6107a26f3d82'::uuid, '536816be-9a93-4868-87e1-b01f71557b02'::uuid, '7654523b-676f-415e-8608-4992a5362f3c'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('ff233733-a60c-4d37-9e97-e56003566505'::uuid, '536816be-9a93-4868-87e1-b01f71557b02'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('43504a0a-a9ae-4d65-b8ac-428be20ff362'::uuid, '7832cc8e-dc75-4381-af09-6f780fb92bf9'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('7f5e0449-8ee2-465b-b27c-c30c04cda121'::uuid, '7832cc8e-dc75-4381-af09-6f780fb92bf9'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('d71a57c6-883d-4c4f-9dd9-761f564528b7'::uuid, 'fa4bc992-200f-4d0e-9f27-bca6082d0af6'::uuid, 'ab37f546-282d-4251-810a-a0128e53a156'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('aab22595-c41b-48a6-93ce-ee4260f97c88'::uuid, 'fa4bc992-200f-4d0e-9f27-bca6082d0af6'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('dc85621f-2941-4669-b0b8-158b013cfe7f'::uuid, 'ace02817-8446-419e-9c37-0b5f6de6a33c'::uuid, '4c975136-e001-4256-b0ea-8294a7bd5d3f'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('d5589b5c-66b6-4079-9640-f507e6d8ede5'::uuid, 'ace02817-8446-419e-9c37-0b5f6de6a33c'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('f29c8703-7f3f-43fe-b949-83d1afebe20f'::uuid, '0d1379dd-eaa4-4a69-b195-0955ae728562'::uuid, 'b2e41fd7-6b6d-4663-b6e0-4977b33ecc8b'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('0991b59e-6eb0-4875-977f-52a4f5a0cc74'::uuid, '0d1379dd-eaa4-4a69-b195-0955ae728562'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('f23e51f4-bf74-48b2-a4dc-185beda03a66'::uuid, 'b93fdd93-45b8-42ab-899f-71f17b95595f'::uuid, 'dcd9ecf2-117d-430a-a64d-6d91b49bbfb9'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('75a4975e-7e65-4a9f-a9ef-2a3b2bd648ed'::uuid, 'b93fdd93-45b8-42ab-899f-71f17b95595f'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('df70b90c-c95f-4cbc-a911-109a5081e3e0'::uuid, 'd9e59bc4-4cd0-45d7-bf2a-55799f1718bc'::uuid, '7b8dadc0-115e-4360-b5b9-d9c2af5d8fb7'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('0c0a6e7e-b62c-4ce6-9c79-e5b417c81bf1'::uuid, 'd9e59bc4-4cd0-45d7-bf2a-55799f1718bc'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('89987616-1dae-4c67-abc2-be82f668904a'::uuid, '57cf7e53-c8d8-4afc-a850-6bef95570807'::uuid, '620ecf4b-b840-4b18-95d1-581419a0c7f0'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('33b19f19-d00e-4591-ab5f-0f20bbc1d156'::uuid, '57cf7e53-c8d8-4afc-a850-6bef95570807'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('05153fe8-41c8-40ac-a0a5-0f65fafd68e6'::uuid, '97fe66ed-ac48-4da2-9e8c-64f90a902e86'::uuid, '7a87e60c-b31e-4795-810f-ab18910e06a9'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('53b46695-deff-4e0e-b4ee-cbe6bb2309d7'::uuid, '97fe66ed-ac48-4da2-9e8c-64f90a902e86'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('5cfd53cf-fa70-43a0-b3e4-f1c67937764a'::uuid, '8a284f96-953f-4ca8-8227-75568f6537c0'::uuid, '1456dfdd-11d9-40e4-9809-54f9db6583e7'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('481702c2-48d9-4978-bb43-9d14d1559612'::uuid, '8a284f96-953f-4ca8-8227-75568f6537c0'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('b93e4887-c326-4e30-b861-a7ec2f59f087'::uuid, 'dba4d861-a352-4354-9b15-4b87a45e08eb'::uuid, '8580d4b5-e3ba-44d6-9a7a-3bebc770b5e0'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('95125faa-62c1-4d9a-aeff-fe53c9ba0cfa'::uuid, 'dba4d861-a352-4354-9b15-4b87a45e08eb'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('71be81ab-f0f4-4796-9c42-d5f58cf1df9c'::uuid, '537cf4f1-9352-41a8-92ce-776715dbe37c'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('ebb812f6-6f62-4ac3-8d46-59daadcfa56b'::uuid, '537cf4f1-9352-41a8-92ce-776715dbe37c'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('d6647351-0b8b-4a0b-b9e6-619849a4df4c'::uuid, '61cfbe7a-2e7d-400c-9f68-8e04833c1ca3'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('477dfb8f-9d7c-420e-b83d-ea0d14f46f3b'::uuid, '61cfbe7a-2e7d-400c-9f68-8e04833c1ca3'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('ba3219a5-40fb-4b1c-b562-957d3f1a68a1'::uuid, '7333ddf9-d8ca-426d-80b3-1bfdab47a6c0'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('11b2733d-f3e3-48df-a21f-019b0607116a'::uuid, '7333ddf9-d8ca-426d-80b3-1bfdab47a6c0'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('b348c2da-b24e-4c79-88a3-0f69775d74de'::uuid, '4971fd03-4a98-4eb6-985a-628eabf51538'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('873cc014-630f-4acc-9386-0209d11348fc'::uuid, '4971fd03-4a98-4eb6-985a-628eabf51538'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('0a2e9c5d-b1c7-42e8-8b03-0d6fac4d3d06'::uuid, '64fb5094-8970-482c-a499-9659bc8db6cf'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('5e2b8ba2-c80b-4877-bc6e-759e1b0de2f1'::uuid, '64fb5094-8970-482c-a499-9659bc8db6cf'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('be4621fe-b43a-4e6f-b868-d4170e62f43f'::uuid, 'c6dbf202-edb3-4d94-99d9-3113dc88497d'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('59906c65-479b-434d-b5b8-f046857075c9'::uuid, 'c6dbf202-edb3-4d94-99d9-3113dc88497d'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('9671b661-9a0e-46ea-ab25-6b3f5d069e0f'::uuid, '3bfbef4d-6287-4112-86ad-b915028967d9'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('32724555-586b-4209-b482-bc6329434d49'::uuid, '3bfbef4d-6287-4112-86ad-b915028967d9'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('7ff8aa9f-79c0-4443-b711-fdfcb6ecc824'::uuid, '127b0509-9f4f-4549-9e8e-50f76cc4634c'::uuid, '3182be25-0eb2-4eaf-8e67-acba9a952d60'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('2c83b89c-651d-404e-8702-c3e803c15fbb'::uuid, '8af422c3-1c89-4d5d-8085-860ee1b6ed3f'::uuid, '8a3cb782-96ec-4776-a393-e49af9799416'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('64572243-1196-4b1f-ae92-08f01118c7ef'::uuid, '104d3b62-52a0-462f-9c10-6c940a4bd6fb'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('36c21e6e-ab85-495f-8956-832343168277'::uuid, '08b63e36-5e2f-47fc-88a3-8017866efb2c'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('940f2d68-89eb-43d5-a262-1f4eea4719dc'::uuid, '08b63e36-5e2f-47fc-88a3-8017866efb2c'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('dbf4e890-fc23-491e-b029-c1206c95da8b'::uuid, '73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, 'ab37f546-282d-4251-810a-a0128e53a156'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('08cb943e-33dc-42e0-8538-7ed6615f5054'::uuid, '73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('5aea4aba-e1c5-4940-a99a-817a903730aa'::uuid, '73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('959d47f9-8d51-4293-a77d-947ad4470d29'::uuid, '73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, '7bf037d6-2c7a-4fc0-9fb5-0edee2c333c0'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('7ea5c356-a97b-47f0-b968-11099b04418e'::uuid, '73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, '7654523b-676f-415e-8608-4992a5362f3c'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('7692831a-3ba7-4ee3-8e1c-4160dc44f609'::uuid, '73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, 'a4307430-1b06-4ccb-8786-94e449bbab16'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('dbe301d5-d8b9-40c4-8d99-6b6a070601f2'::uuid, '73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, '6b3a49aa-8b78-4faa-b3f4-7dfe5a2b4e13'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('d365da91-6234-4b0b-b0d5-12f7c86b23b2'::uuid, '73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, '8a3cb782-96ec-4776-a393-e49af9799416'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('73ee942b-c996-4399-b04b-9249f710462f'::uuid, '73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, '7a87e60c-b31e-4795-810f-ab18910e06a9'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('9b59328d-fdb3-45da-8ce1-f1dd7e8c983d'::uuid, '73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, 'b2e41fd7-6b6d-4663-b6e0-4977b33ecc8b'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('71534a50-55ed-4c88-b11d-dc80042dbdac'::uuid, '73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, 'dcd9ecf2-117d-430a-a64d-6d91b49bbfb9'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('03df9caf-4b06-4468-af6a-a3298523fbaf'::uuid, '73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, '1fa6bf83-fddb-4336-bea4-cc8684fef747'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('9d40ee70-ced7-46ab-bb4c-35e15d08c44e'::uuid, '73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, '620ecf4b-b840-4b18-95d1-581419a0c7f0'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('96ef7dcd-41db-4a22-86d4-7749703968bb'::uuid, '73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, '4c975136-e001-4256-b0ea-8294a7bd5d3f'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('290db59a-2ddb-499f-b276-efc4c02519f8'::uuid, '73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, '1974bf0b-58d9-4f28-9489-8e861480a866'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('656d6e17-ba14-489c-900b-1ba786bbe328'::uuid, '73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('3b418fe2-8669-4dde-88b1-2dfd44954983'::uuid, '73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, 'eef53a64-6230-431d-a191-bd6c0e1a307c'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('9ffd33d8-62a7-438b-96b3-aec679dd9e4b'::uuid, '73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, '7b8dadc0-115e-4360-b5b9-d9c2af5d8fb7'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('8d07c133-cd28-41dd-bb62-ce13ae862a67'::uuid, '73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, '1456dfdd-11d9-40e4-9809-54f9db6583e7'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('66585ec4-1d81-429a-ad7c-af9194082dfb'::uuid, '73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, '8580d4b5-e3ba-44d6-9a7a-3bebc770b5e0'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('f37c75cf-0b53-4743-98be-8ef21912548f'::uuid, '73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, '3182be25-0eb2-4eaf-8e67-acba9a952d60'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('523efd86-4882-4b46-a70a-a3a5de45e0a0'::uuid, '73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('b7f2de76-bddd-496f-a186-db1477ba3a55'::uuid, '73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, '30120099-1cec-4772-a71e-2c95d26dcd72'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('98b173a5-3723-47d0-9ce0-3886d9ef9fe6'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, '1456dfdd-11d9-40e4-9809-54f9db6583e7'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('43cf828e-3362-40c4-a0eb-992026897e9f'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('465dd5f8-2892-4f47-a478-9864aecb88d9'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('3532313f-b24e-4c7e-a22a-d9afb38651ad'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, '7bf037d6-2c7a-4fc0-9fb5-0edee2c333c0'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('d89a3fd4-08ec-4a28-8c92-17186470875f'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, 'a4307430-1b06-4ccb-8786-94e449bbab16'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('f2553356-d4f0-4759-8491-67064800aed5'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, '8580d4b5-e3ba-44d6-9a7a-3bebc770b5e0'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('a1523fd2-49ec-4a95-97d3-ad545c2818eb'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, '7a87e60c-b31e-4795-810f-ab18910e06a9'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('105d700f-0766-45fb-8156-ed66fa858db8'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, 'b2e41fd7-6b6d-4663-b6e0-4977b33ecc8b'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('d3828f94-9c44-4c2a-9864-000cd909672f'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, 'ab37f546-282d-4251-810a-a0128e53a156'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('f05e9c20-4515-45ff-acc8-6d71be2842ec'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, 'dcd9ecf2-117d-430a-a64d-6d91b49bbfb9'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('6b86b594-5328-40fa-93e4-ae4b62ee400a'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, '1974bf0b-58d9-4f28-9489-8e861480a866'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('afb215dc-ab14-42b4-8960-e7e157307c20'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('d023a865-220b-447e-9960-93b0b0a30a75'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, '7b8dadc0-115e-4360-b5b9-d9c2af5d8fb7'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('d35ac3d2-e379-456c-ae48-0080af28597c'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, '7654523b-676f-415e-8608-4992a5362f3c'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('f563a396-43b5-4766-8148-d55df58dc1fe'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, 'eef53a64-6230-431d-a191-bd6c0e1a307c'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('35b95241-ef96-49f5-9140-4fc7246dd085'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, '620ecf4b-b840-4b18-95d1-581419a0c7f0'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('487816b7-0c9a-441e-ba50-75b13f7a31de'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('80f84919-1b91-41da-a123-2ce9d2db6f98'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, '3182be25-0eb2-4eaf-8e67-acba9a952d60'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('22f6a57a-0cbe-4b69-b93d-7771de5544eb'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, '30120099-1cec-4772-a71e-2c95d26dcd72'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('3950e9f6-6be7-4ee7-a580-d4dba865b7ac'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, '4c975136-e001-4256-b0ea-8294a7bd5d3f'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('54f1cf65-d0c4-4a68-99f3-a0fe4560cf8f'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, '8a3cb782-96ec-4776-a393-e49af9799416'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('5dbda9cb-056d-4303-a7bf-2c8b880b3e1b'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, '6b3a49aa-8b78-4faa-b3f4-7dfe5a2b4e13'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('cbe1ef28-5dee-4c4c-bda9-b8bae666c6d5'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, '1fa6bf83-fddb-4336-bea4-cc8684fef747'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('660216e2-8048-411f-a942-f7d064b81497'::uuid, 'd3161e9a-1c75-4351-be33-47da462d823e'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('923d38ae-70f2-42b2-b96b-1be167103901'::uuid, 'c667f875-d0a2-4b6b-a7cb-1d3f2ec2a61b'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('6c316b74-16a5-4f7e-bdb3-b75b1bead0e4'::uuid, '703a4bf2-3633-4fbd-a050-3fb12ac75fa1'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('1ddbc864-11a7-46d5-a7d0-242f47d6239d'::uuid, 'caadce6c-5c16-45a4-97ad-bfe788ff3d24'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('3d6785a9-2518-4dd1-9011-d5119ac20a03'::uuid, '41cf7e5f-2a24-4cc0-a74a-dbc83281c3e9'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('d98a8d5f-acab-4ef8-9c48-3bf4ccb01afb'::uuid, '8d473d8d-81bc-4f08-97e3-8d58a4958edb'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('37a72bf2-2fa8-4be5-801d-68f17ef0cd4e'::uuid, '7d1ba3ba-379f-4949-ba0d-40a3d1d3b326'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('a59a571b-263d-42f8-b1be-a61fa14e2816'::uuid, '56237dc0-72e7-408f-8eb8-9bd81ea17999'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('e474e025-2eeb-4c65-80ba-b3d0aad93b3c'::uuid, '89f3e679-a73d-486f-8824-ed6e2c98cc5c'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('4f975be9-7198-4073-9308-4c2e90e9aae7'::uuid, '3f1a97b4-7b1e-487e-974e-f5eed1b8fb3e'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('7a60c754-ca02-4e71-b89a-3dfda41423a3'::uuid, 'f1f00d18-3acc-4a30-a98b-68bdb52bf548'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('43ea02ab-322c-4549-9e13-569a71bf91b4'::uuid, '3b90cb7e-7a5e-4ee8-a6fb-8d90be6cf3d4'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('27205614-1c25-46bf-b56a-c5ea427dc439'::uuid, '94c7ffd4-9cc6-4fce-a240-ef4a64111559'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('02e1983e-6009-429b-b68a-ec8f1cb52f07'::uuid, '23ed0013-b684-41b0-b4ec-79ed9891d508'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('8bf0d375-0216-4eb4-892d-287cab4ac7e8'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff0a'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('a82461da-3dea-4d0d-a08b-b542ae526922'::uuid, '4cff3bfc-20fc-4b25-91fa-f20919c176a9'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('c8a04c90-4b8f-4c42-856f-08bd27085084'::uuid, '1f12ecc8-4849-494e-9c60-499edefaea8e'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('7801b5f5-09ce-42a2-a926-7d9b479ec70d'::uuid, '83824d79-fa04-4a50-a4f3-a0892323acc6'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('bf5a95dc-e6a5-496e-9459-ac8df4f61a35'::uuid, 'e7f2cf6d-6909-484c-9aa0-80159738daff'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('a3d10328-f020-409e-8c95-6bceceda9e5c'::uuid, '3001c25f-606b-4290-bd4c-e319184c34ba'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('8b41267c-59f5-4239-80b1-08fc9499217c'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff05'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('735f3ad1-10ff-4a59-9731-fd20055d1ce4'::uuid, '1a4bc703-03e0-44d8-ad8e-a1c7bc5991c8'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('30d85153-4f18-4ea2-9d93-23e72b2b784b'::uuid, 'bbe6d7ae-5a22-42f2-b918-a048245b7ba2'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('3257b252-4111-4a86-a946-5ad45bd7bbe0'::uuid, 'af33754f-64ae-4ea3-afc9-a23caa422e32'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('b3c35115-427c-4d17-b0a4-6a8a4767ceaf'::uuid, '921d7b5c-e1e8-4485-9c3d-d6c9c2991088'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('1479cdd5-cee7-4f00-8273-5e46e209fe57'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff0c'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('961de4f3-efff-412c-8a34-e3940fa04465'::uuid, '9e9d1911-fbee-4cf7-811e-0e707512be38'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('2b48db40-d385-43e1-949e-e4d9a5c85488'::uuid, '430fde6d-6f36-42ce-9f86-8721dd619221'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('4232849f-b314-4308-b5c8-02b432d47807'::uuid, '9da0d7e9-3664-4c80-b8b1-920e87624a9e'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('a87082de-2d60-443b-93d9-0d7edfb41aa1'::uuid, '2f9b8eb6-f2d0-49ae-9f74-1a69d520cb03'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('e39cdee3-9ed2-49cd-80d6-be4a9c322dfd'::uuid, 'd4b4b814-d80e-458e-b784-ff31a46878a6'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('c7c5ac43-46e0-44fe-a923-cc12aa3fadc8'::uuid, '2a69bfd3-ea26-4693-bd12-d10e99d6e1ea'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('6be46cf4-08ed-4a74-8d51-a7f033ff7c18'::uuid, '9034ba84-04c3-4a6d-9d85-61b724c90761'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('a2511547-0562-47c5-9482-b044b542959b'::uuid, '2915b302-4ff4-4ced-872c-eef2268dd36a'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('911f859d-c2dd-4a6a-b305-c290f10c1009'::uuid, '94decee0-8766-44de-b93e-591589d139fe'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('f9d24a1b-b32b-4202-bb4f-3ac4fad5b993'::uuid, 'a6637a82-d83a-4603-ab94-066eb14ae775'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('59a0cbeb-2e3e-4101-bd59-a89ca0423de5'::uuid, 'e9374601-1814-4f48-8110-f134608a05d7'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('cd659da7-3954-4d5b-8199-0bbfa6f5a4c5'::uuid, 'c04843b0-c476-4f7f-b2c7-84e62927c49a'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('2ddeed9d-7ff9-4a22-b26b-1c51e895920f'::uuid, 'cd920277-29ee-44d1-947e-4456ddbec565'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('ecfff21e-8662-4c38-a682-a3d63a1f06f9'::uuid, '53ee4931-cf2d-4b80-8431-80c16b120a80'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('8dbc4c93-4a94-4bfe-a38b-b6f0c2aae498'::uuid, 'a957a8ac-ab14-4c6a-a893-641db5931cfb'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('01eb60a4-249a-4a66-90f7-4fa9c0126795'::uuid, '16624ae6-d0f3-47af-b180-c3a0dd2f2685'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('f79647b9-1dc0-4ca5-b516-4010dddeeb05'::uuid, '97ce8d86-6780-4aae-b2a4-7a5fac8f43d4'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('05f9f74f-5571-4006-96c8-3004c8191d55'::uuid, '7e12aac3-79d8-4e75-a782-2e59da966fd9'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('8c817495-67bf-41ee-843c-820ed215781d'::uuid, '7f744a7b-08b0-4ea8-ae11-564df6195df1'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('e0b2b0ee-1b09-4359-864f-62a28f3c7ed2'::uuid, '61dac7b3-ffca-4102-9183-f9620bc840d4'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('7d41cbe3-a189-4202-8197-d3611856a719'::uuid, 'ad67f105-7c8d-45be-a34a-d86b53446f03'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('fed86294-1b97-45de-9b38-7352a1d386f5'::uuid, 'd52cd161-aed5-48e4-86c2-d3c900a0f69c'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('c95265bf-8bb9-4684-b616-ded9bef26566'::uuid, 'e0b31c58-d672-4405-bd85-b12b7cd01468'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('20098523-9af2-423b-b857-fb3dc79b8bc8'::uuid, 'c6c6c55e-6412-49d4-84c7-c86b8da8edf0'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('699eea41-f4e0-46db-bc45-3edf17566651'::uuid, '498494fe-a5a6-4bcc-be95-3913c346c783'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('5210473f-4a9d-4b15-9691-ce13bdf32341'::uuid, 'a19f416f-43b6-4d3b-abe3-b6419b2c2549'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('1e717dc9-a1d9-4ae5-b600-576987f04711'::uuid, '3cfb65ba-d15c-4e16-be17-3522b16805f4'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('f51e5b60-4859-4791-92e0-b9a28f1a71f2'::uuid, '2d98541c-5bc1-40ad-99ce-7b9d41c19f81'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('dbebbd64-2b2d-4f5c-b09c-ecc2ba40c729'::uuid, 'cacfc9bf-fbfe-45bb-89cc-cb04ef9fa6f1'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('d0b150a9-058e-4605-af2b-9a0042c3dcb0'::uuid, '16fb7b46-aad0-4c5f-ae77-af2ef91d6a25'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('ae423e8c-2e30-4a36-9cbd-2dce6b66b08e'::uuid, '2a734bc8-0094-4265-8f9e-f27028d34e22'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('feb0c086-1d2e-46ae-a169-71cb4aaf8e4b'::uuid, '241f2059-2b54-45d8-ace6-495906f6511c'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('932886f3-1061-48b0-8f51-a8770a9dcaef'::uuid, '191c2d16-e285-41a6-8730-03003df90c86'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('b5059be4-4e18-4acf-b450-204f4b6f43d5'::uuid, 'c30a0c6f-8511-48c9-aebf-aee3375972e4'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('61bc5e34-1dc6-479a-90d7-ea4a7bdcfde2'::uuid, '046d1e55-69e9-4a61-893c-739a9f6dcb1b'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('46138f37-5152-4294-b25a-a3bb3f60b7df'::uuid, '801081f5-4cda-447e-b4f1-43a3c5586221'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('08c802f6-ce96-4ca5-9bd0-ac5b0387ba1a'::uuid, '1752c9f7-5bdd-404c-9160-5c5e9e24cc43'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('96e25535-e792-4466-812e-ba07af4c2db7'::uuid, 'e0cf7305-d1e7-417e-95d4-5a82b28c9b54'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('45ce7a98-f262-44c0-b9e4-59474df35385'::uuid, '69a893c8-fabb-4155-887b-1e87897a5b53'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('c616dc5d-2d18-4bbd-849e-1a93df2a2337'::uuid, 'e992abfd-b958-483b-93de-5922d85eaa9c'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('8a6b2d1f-dec9-4688-82c5-76fad7396bcd'::uuid, '931692b4-5826-49b9-9c64-e444ec86ee4f'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('7cde73b9-c288-42fb-94da-f059514020ae'::uuid, 'd142e8e2-5ff5-4ef0-8a70-8443b7b2a356'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('0ed952de-8aec-4aaa-ac99-7a6c04c130a0'::uuid, '37677353-e6a9-4172-8a3b-ed31f2ae47ac'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('d10b3ed8-0ca1-4fa3-8597-78b1020b84be'::uuid, 'a483a439-5671-434f-9658-36670fab6f41'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('00facbd0-46ec-4709-97e5-bfd3ac57fd93'::uuid, 'bef1e5e8-800f-4928-855f-c230e2735058'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('197ae0ce-cbb7-4a22-9109-485ee0ccf91a'::uuid, 'e3324501-bc86-4e7c-af89-0eaf8c11817d'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('b2d75a98-cee4-4b1a-bf96-c15de9588984'::uuid, '1a0c4533-fd26-4dad-a120-573571d09ede'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('e35cb387-01cb-4a70-8398-0ca47e0eadfb'::uuid, '1853585a-1ab0-42a4-a4ee-a7c4d130c385'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('6e4a2a69-746e-47bd-94c4-28959635c44e'::uuid, '9ffdbd08-2b23-4308-a575-3bbc4cf0b161'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('dcabd9d7-b623-44fb-8792-ce937f635023'::uuid, '90d14c05-e7e5-4caf-b70d-ea230dcad649'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('d50a2e72-3e3c-4894-a050-db002689f640'::uuid, '43a946f3-1ed3-4607-9d07-769a2158fd97'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('c4404b89-0850-464d-bfb6-f3b01e8c9894'::uuid, '12210b15-f712-48a3-987d-4df724dfdd0c'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('9d21adfd-25ad-4484-bfb4-834db7308d72'::uuid, '127a55af-56f9-400b-9578-386d8b8e75ca'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('ee5449a0-6ddf-4a39-a723-c24010245012'::uuid, 'c552121a-6b6b-4641-bdf7-66f6486503a3'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('5e0e9ef2-6132-4044-a3ad-cee8b494f76d'::uuid, '29a29de9-c9c4-45f5-a56d-dd13b48428a3'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('c7ed1607-7db5-43c3-ba48-925fc74b700c'::uuid, '427df0c0-63e8-497b-a002-9471bf782581'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('5c2ac345-76e6-4549-9460-159bbce4cffd'::uuid, '94233163-dea8-43a0-921d-38868bbde09d'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('1d478c40-f8e0-48e2-a2c8-435b3134bcb5'::uuid, '9288edd0-7892-4831-8572-15bd5290dff5'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('62eab5eb-98e5-4d1b-bac8-89ef88f8c111'::uuid, 'bc9d1f07-06ef-4790-947b-03f8d9fb0e5d'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('0bf6d6bb-0fef-4c19-aba8-6530b510d864'::uuid, '8ca662c5-f0b3-47d1-a5ae-bd48ec9d5be7'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('970d4e80-779e-4ca8-a83a-63d6ad8c0fd2'::uuid, '8b0b385e-adb8-4c18-abb2-44754310a5a0'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('aa18d6ce-45fe-4b62-9dd9-56128b9f9581'::uuid, '49a565e8-f242-4ebd-848c-1ebf2e5f1d80'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('2883976a-65ec-45b2-a14d-d5d0dff57954'::uuid, '6b7e8688-af81-401f-8fdf-5fc3519dcd75'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('32a3f94c-02c6-4d6a-ac3e-193be5ddde41'::uuid, '3bf858bf-084e-4ca1-8483-0f9a25be72ee'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('cd659a4e-8d73-483c-a541-ae3d0f653565'::uuid, '62f9e287-b16e-47ab-ac95-1af0686d73cd'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('a9d668a4-4002-47f0-a7b8-68cbdc3e6b2b'::uuid, 'f89794b3-2213-4a14-a299-31eef6826334'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('bd35ce75-7841-4f6e-8295-c4061a1d6c7d'::uuid, '19df26fb-3f06-4929-9d39-da4ae1d81900'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('6c7d9138-7ae1-4d78-a2c0-85b373eaa955'::uuid, '707779cd-1aba-4765-b160-b66e6de7531a'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('e9ff336c-9348-4c60-a231-f24990d323d8'::uuid, 'c246aaec-e366-40cd-9021-19954056a205'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('25a703f2-87d4-4ce0-b280-c3d0234a6137'::uuid, '8fa8a1f0-504a-4793-83fd-39a6511ca94b'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('409ce03f-c253-4d7b-a8dc-cea4612dd82e'::uuid, '42ebc6fb-8719-4b28-9ff5-876adcf79392'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('63465cf7-597a-48bc-84ca-23d4658d40c2'::uuid, '63153a3d-70dd-4854-b53c-5ca0cb7f636f'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('b087fae9-56de-4925-aa14-2125be970c8f'::uuid, 'f76db585-e2ac-461f-87cb-86558eddb4c1'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('95a9b0d9-45ca-4b61-a870-c37b72a1e5ba'::uuid, 'ee73971d-a051-4ec6-af7a-d7f701c8066f'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('ffd8f3b2-2f1c-47a4-bd9c-0d568963ab89'::uuid, '5b7587a5-8806-4922-b49d-3d06c58853b3'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('d0811754-934a-4006-abf0-e3435cc7f8e6'::uuid, 'ef7f3738-8ba4-4ec9-85cd-3fc9773a4f7a'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('181059b6-6c27-4e63-a7fb-5b5f1d2f183d'::uuid, 'ff945fc9-1a3e-4785-88e6-5f6673c57614'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('13d690ce-591c-402a-b36c-574006210c28'::uuid, '7e55f3ce-4aa5-4285-b343-697b532d802b'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('eb472b3c-ed72-45f4-a0f1-61fa376acaf2'::uuid, '5b0930a4-1cd7-4fed-ba92-7f27ebc26717'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('5280e456-fc4f-4c18-9fa3-548d6d3b6881'::uuid, '569e45ce-d54c-4c68-aec4-a5298638f7ba'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('b2e60192-c8e8-4388-b2dd-f9677260f136'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff04'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('73eb7b86-f97b-4300-87e5-82ffe0df4236'::uuid, '8228cc66-2893-40e2-a3f6-d35435c943cd'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('c64f2d50-1aa6-49a3-94fb-0a6cbca66e9c'::uuid, 'f8f50912-94ba-4f0c-b28f-5ff82116ff27'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('57b40055-af27-4577-bb70-22cbd8a3ac76'::uuid, '0cd3bb6b-620f-4d41-814f-2a2bf6310992'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('ddb7883b-20b5-433b-8d51-487c0db6c63f'::uuid, '19b0de19-40f4-42dd-84fc-0ba0e85a1ceb'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('6aae3260-dac6-46be-9daf-d5cafbeb9c5f'::uuid, '9b6c8201-8109-4685-9599-b6c114659c91'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('b601c900-1fda-41ab-a354-bcc072b165e9'::uuid, '609e97f1-a381-4dbf-81c9-c76a3c927c73'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('6677e6c1-5f9c-4524-8461-306d36d3487d'::uuid, '39281b60-06c8-4eb0-a434-809d829ee870'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('82ad020f-6730-470b-bf4f-35fc22ecdd87'::uuid, '64c3a5f8-6b08-42d4-9c97-b944368ef520'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('e751b425-a933-4dbf-a4cc-25d7993b9b3b'::uuid, '4537db6a-10b7-4bbf-8e81-0cdb84788b81'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('3bae3648-43df-4f77-8a4f-35383a397c86'::uuid, '10d5a747-5440-46fe-914d-5148378aae1e'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('dcd740ca-541b-4efb-84c9-cb4c2abd6a64'::uuid, '2c30d851-71be-4deb-a56a-2338edec024c'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('32703d3e-06f4-4ccf-a7ed-122d1b020ab6'::uuid, '5a163c62-ec93-477c-99ba-9c446b781a6d'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('c7190872-3edf-4899-8585-19007a860cd6'::uuid, '09d6927a-38a1-4a74-9579-31003b8b1cb7'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('172128bc-6135-49c2-bae8-e5fd7c2b3060'::uuid, '82c39e26-6763-49df-bcda-3d96bb469df7'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('20be6efd-1015-4761-9baf-735a91506bba'::uuid, '3ba32a51-8b91-4866-846b-8805c1495258'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('41520ce9-dfbe-4d9c-80d6-4b0a4f26166f'::uuid, '8c047efb-7066-4069-87e9-3027f3804abd'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('96cb5779-3529-44e5-b3ea-4222a41d25e2'::uuid, '4bac71ef-b54c-4413-a98f-5493be03ba7a'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('5dad225b-76f0-402c-855f-6e80c38e8c0d'::uuid, '07d010c4-6106-46c8-8606-5e3cb7f37052'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('7723b578-32c7-4475-b655-54cfa10dec03'::uuid, '2b84b824-f0ec-43f4-a9d7-aca2831fb786'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('49f4514a-e183-4864-8e7d-c9963eae2aec'::uuid, '93125426-07c1-41d4-8698-58cdfd788c84'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('6997bbc5-7c41-43ee-9bdd-cdd817926fab'::uuid, '67e0ecca-aada-4dda-8c05-9afbee9ccbc5'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('1436c53c-b57f-4a91-ab97-3f364648534d'::uuid, '81cfc47d-af37-472a-a78d-1d119e4d8474'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('d779edff-65e8-4127-be13-1d922c31cc2d'::uuid, 'a73db055-58b9-4dbd-8723-5fb6af69558b'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('31fabd4f-c02f-4d4f-a814-6a2475f26867'::uuid, '4ad86b16-d793-451a-ac9c-b184df924157'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('a3556f45-b657-4cd5-acbc-8c0b3fd2cdc1'::uuid, 'f2a34e6f-569c-47fc-a61f-0ccf5b7150bf'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('f8fd8830-8cfa-42e8-9876-58b58888907e'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff02'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('c3bd59f1-fd4d-4aa6-a03e-13393e438078'::uuid, 'd9a63f7b-a54a-4854-83d8-a59fc650a123'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('0c0b96cc-7be9-46fe-a624-5118ae387487'::uuid, 'fd9ce48d-ffd5-4b12-a092-6cb02f038bdb'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('c580dadb-8151-4f8a-af9f-2a0a017e823b'::uuid, 'eb5ce367-3a5d-46fb-b171-d0bf6cf09bcb'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('e079abde-3e1d-4abf-8aa1-8be8dea18473'::uuid, 'cbcca5f1-5ce9-4aa6-a8cf-2f23f2eff692'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('977d9d67-40df-42bc-af57-64843cf98584'::uuid, 'b417bda3-6110-4a52-b190-af7efbfd614c'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('f8f39cce-2aa7-43a3-96e4-0f5fcd271116'::uuid, 'cdc6c30e-d588-4608-9069-1082b7a5089c'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('4454224c-a19c-4a3b-a6af-34f4750c76c0'::uuid, '1b388b02-665a-457f-8cbc-292d92cd7ac5'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('49d74df3-8b75-4ffb-bd61-e4ae0ea7587d'::uuid, 'd927e59c-2b46-4053-a254-2b68b3576170'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('7ddd1277-cb80-44ed-9dad-5cc5a8c8776a'::uuid, '229a4664-a37f-4aa4-a87e-837120bdb737'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('036c4512-b858-4aba-8544-8ec4fef563db'::uuid, '5df13454-9a7b-4843-a0c2-a4dae50d823f'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('17ec81f2-58a0-41b6-b7f5-806e27b6cfd5'::uuid, '774c02b9-f224-48d6-9c30-edde4715c9bc'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('87800128-4bde-45d3-936f-8ac58a110b6f'::uuid, '9e3e7cf2-71dc-4ac7-8f35-0a853dd701cf'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('3f77ef2d-e824-4135-b124-cf0781017a23'::uuid, 'ade6a48f-3e1f-4912-b7cc-faa547db553f'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('6636eca4-2e42-4d48-a264-23359201f5a8'::uuid, '7be60717-08e2-44c3-be4a-5489b690d028'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('8ff62503-0824-4224-9262-07d11ed3edd3'::uuid, 'fa4dc381-b834-4d5c-b7cc-443741d82d5b'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('6b0b907f-b9c2-467b-bb09-00ee9828e060'::uuid, 'f975b6d3-d90a-47a9-bb31-c177d8b52bb9'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('6bc4f6ec-07a9-4aba-ae79-d8c0cbdb50b8'::uuid, 'c4aa622f-4449-4104-85ee-4bc3f0ac2c15'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('f5251efb-85c5-4903-93ad-a3f4d4561c8f'::uuid, '6c6a107c-d885-4649-b984-f091b77f685d'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('7ec2af25-1f4f-4ad4-91a9-035dc284b966'::uuid, '2019f227-5ed6-4df7-86b4-ebc8ec5a7079'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('fefd819f-33f2-4664-95c5-fe37207f8a70'::uuid, '6fa07d5f-bde1-4d7f-9104-edbbba0eb9a8'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('6d6dc20f-13e1-41d3-a9b8-2c3de823bf45'::uuid, 'c2ae889c-1f25-40db-a49a-bae13fb96071'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('b729d17e-8737-49c7-b004-65521e9695d3'::uuid, '34227ddd-492c-408c-86ef-ec9d76a2dff1'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('eef89bfe-098b-4eb4-9a6b-97bf6aea6f5b'::uuid, 'b17be8ed-febf-4c27-8347-d518b24642fa'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('ff0705b4-6982-4900-a3ca-d465ef2c14e8'::uuid, '7a010a1b-7f3d-488e-8ffa-1814c687c9f8'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('75cad211-7638-48c8-994f-99c7fc552c4c'::uuid, 'b81362e7-bbd8-45f1-9591-7e9934e0129f'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('0ab9efa9-0adc-4d2d-8029-97d8a6b62bf1'::uuid, '2a434cf8-f290-4918-bbbe-d3f3f2268c4b'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('a6488078-5680-462e-a995-5e2fcc0f78b2'::uuid, 'b2c3d4e5-f6a7-4b5c-9d0e-1f2a3b4c5d6e'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('9f4601f7-059d-429f-8492-a7ac6a72e30d'::uuid, 'ba7d34a2-f151-4062-bd76-6f37efa0ce60'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('5ff00c05-783b-40c8-bc28-0e3688bb0aa8'::uuid, '31a69c81-f5e0-4f7c-8da3-37cc4109d47b'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('61755661-bdf9-445f-9eab-89214b7054db'::uuid, '6b6810e0-8d74-4535-9615-74ddb18e1cbe'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('22021b29-c890-42ed-ac97-ff5ed115c443'::uuid, 'f0adc86f-3669-4542-ab56-0a908c9ed93d'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('143d21f5-7763-4b1a-a705-e30e50cd9917'::uuid, '8270a389-954d-4a8f-b748-5222064a7e43'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('db6196e0-7525-4ffc-95f7-3cae69cbfece'::uuid, '8249d65d-9738-4d6f-bc5e-7fa4ee1093fb'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('ac0eb560-3656-4261-9c83-4ccc466faf22'::uuid, 'ae6d6ce4-f857-4ddc-b297-eb7cadc79e75'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('c9239749-9cd9-4a10-a743-d1720cf424ec'::uuid, 'cfcd240b-7a16-4b84-b880-bfd98e4a5e42'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('a4229fc8-dec7-4e93-9e9e-a700cd4fbeb6'::uuid, '445ad34e-4b08-428b-a603-133781c44842'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('6bc48a37-8d02-43d7-bc05-7b0bbfa1ae51'::uuid, 'e5cf9ce5-8b98-46b8-a5fe-fb55f3ca2599'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('0383578d-29ba-475a-a9d4-88211d5d508b'::uuid, '127b0509-9f4f-4549-9e8e-50f76cc4634c'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('26ad683a-4526-4481-8681-c3266ab38c29'::uuid, '1f430b64-8f01-487e-90dc-d13d31222369'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('a6aebe40-512e-4bf9-82f1-7c542528a8fe'::uuid, '0b47e588-14d9-4689-a691-2cc0d8adc55a'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('7127bba8-535e-4c8b-904b-4204dead4ecb'::uuid, '9047f918-22e8-40b2-a071-3d6305402f76'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('68e22ea1-c110-4869-b6cd-88e0fd9d6241'::uuid, '1e6e0293-5548-40f7-8279-e1daecafa628'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('25707474-6069-4dad-a93f-6809c6a7e9ef'::uuid, '8d879c30-6a42-41df-a2a3-ff4c778299b0'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('aca7b31f-6adf-4f72-aaf2-3b52e31eb025'::uuid, '2b0bcff4-cd87-4448-8a20-f164d31934e6'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('2355de19-d4d3-4cb4-9edf-a7f3f14aa773'::uuid, '5695dcae-982f-49b5-9816-e7126b3939e0'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('6f4ce125-303b-41c9-88b8-c21dc050ef89'::uuid, '255971f8-4f93-44fc-8b57-03667157ce49'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('4bb2f4f2-3045-460a-bb62-32466d72c5d3'::uuid, '7662ca3d-5c28-4bd4-a1e9-dc2dfce23033'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('9c7d7737-ae3c-4fb3-a9f5-e472ed191343'::uuid, '30721eef-8d11-4084-a1a9-0450e31d58f8'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('8cbd52f8-5095-4e04-80ae-86022b7f71f1'::uuid, 'fa5cedb2-270d-40d3-b083-860b9e47fb9d'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('a5c17c2b-258d-4faa-9f7e-a40cafbbc7c5'::uuid, 'abdc2730-06e2-4881-ad6a-9b8c9ad63ea6'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('4e1a4e16-dfc8-484c-bce6-0b5392894981'::uuid, 'b74a9fdc-301c-4a7b-9fd5-f450fe067c44'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('d4faa8a5-cb83-465f-a7fd-840c1612e7c7'::uuid, '6ff40e47-1ff1-4de2-8fd6-03ce4fca548b'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('941ba26b-0952-4789-a0d2-c922b758b785'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff0d'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('b4817ef2-fb98-4e3c-b527-10dab98b1808'::uuid, 'b24c1104-d560-4173-a144-5a73e5ccf4d3'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('abdae00b-2f24-4868-9a8a-5787cdcdf73d'::uuid, 'c2dd426c-5cc4-4996-a9e9-814f64ed7d1a'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('e969f90e-5561-47cf-863c-443d143f0c61'::uuid, '82c7e5ef-1ab7-4981-badc-f6f59608304d'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('00300cf4-d3bb-4d65-93c3-e484bdfb69f8'::uuid, '0a026fb0-673b-4712-a41e-23f5112ba5ed'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('a2e1a1fb-cee6-4cac-ba42-b6f1053e23af'::uuid, '2f18e353-78c3-4559-aa9b-ccfd893c49ab'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('20d011f5-2850-405a-958f-cd1473527346'::uuid, '979ed9db-6ed3-4557-aedb-c4d3d180942a'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('0f54e27a-2915-4d6f-81bf-6a3b33c94996'::uuid, 'd236c426-5c42-4c27-961b-45368b564594'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('79fe17e5-c724-4941-9b2b-75f7859eda39'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff08'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('84ceb222-7fab-408c-9954-647a903e002a'::uuid, '68363f64-435e-47aa-9375-810360ba3648'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('6fb4ae7d-5089-4b59-b51c-7bdf5317285a'::uuid, '60e4cba1-ed81-4798-a2c6-23febe813378'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('cf17097b-a2e3-421c-b078-9004730f277e'::uuid, '0261ab46-8158-4491-b20a-d5af58fd0b7e'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('84b67a0b-d8c0-4ffa-a572-68f68654cf77'::uuid, '256d0647-c5af-4f78-8429-35ca8af46366'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('4a82a400-4814-455a-acf0-eaaa3ce0794a'::uuid, '18494022-6bf6-4f8b-8c22-d639537ce879'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('5085f85b-fac7-4167-b402-c7d09852aec2'::uuid, '32b80db6-1daa-4243-bb22-3c5d15245d12'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('59bf52ce-0392-4d9b-89c1-c6194f195bd1'::uuid, 'd058b71f-7add-44ee-b7d8-837102c1896b'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('58edb0a2-f6e5-4ef5-9af5-0e351401acf1'::uuid, '02fda4e4-f232-4ee3-9e56-d473174041b1'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('6fa24748-f8ce-4830-b68f-a96c3267f014'::uuid, '400b8e4c-9168-41b2-b64c-79e45dcabcc7'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('60facb75-f549-4082-857e-61aa422b6ce4'::uuid, '839d83af-115c-476a-9fd2-4af5d2460bb9'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('3f8b66c9-a9b3-40c2-9fe8-5bf97e14f77f'::uuid, '90b243a2-93a4-4b84-9fea-fd5cd78a1d5f'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('4a20f0ba-bdd3-42b8-9f81-d74284b61dc8'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff09'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('4fab55c5-04ce-47bc-8ed5-9ac4defdf536'::uuid, '1193ce41-fed4-4cee-817a-6bfb59ecc630'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('75983502-b122-4120-9b26-f82f806033db'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff06'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('ac6d6270-1af1-4320-a8c9-c01a1c02a018'::uuid, 'ce23502d-8914-499c-bcad-02ff1f946293'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('080ea51e-24af-4e29-9916-26cf8e16e4ed'::uuid, '55f32625-fe78-4747-9e20-22f0a234dad3'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('da7fdffe-dbf7-4527-a3ed-51e1ef6e7635'::uuid, '46d36921-ad0a-42e2-8532-5408a9b87789'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('63440507-87a8-4819-a86e-3a3bd800950e'::uuid, 'adbcf978-4eb3-4d72-aa46-b6278cf73d26'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('364dd28e-7772-49c5-8206-630487d40033'::uuid, '2f137740-522a-4dba-a92d-930422e923a8'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('a68fd254-0d70-46bb-b0d7-86760d21262c'::uuid, '5fd55b0f-9168-4be6-8abf-1ac25cf062cd'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('0ba7ed6f-3232-4204-955e-39c7fa0343c5'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff03'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('c6b5dd90-ddf7-44ad-81b7-b44aca0175c8'::uuid, 'dc2c114e-5a80-46e1-b8f6-5cd3930c57c3'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('fa6f466c-4ead-41f3-b90f-439957fb1bf6'::uuid, 'e4989dc7-fd66-4ff9-b60d-f5776a64c42a'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('aacfa5ed-ebff-44b4-b60c-ea49297038f8'::uuid, 'd2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('c9e2e4c1-b067-40c5-a5cd-9c6eb2bfdb54'::uuid, '48979aa1-0f96-4c35-901e-7311530fd0bf'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('2c52bbbe-582c-48f2-9201-c833a451f60b'::uuid, '104d3b62-52a0-462f-9c10-6c940a4bd6fb'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('eddfd974-d53b-41f6-9a0c-bda0ab3367c0'::uuid, '35aad322-f790-42d8-a60e-a1a902c86f97'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('76e7ef1e-a6f7-43e5-94fc-84cf44d70c3e'::uuid, 'ecd5ee3d-353c-4bc3-99de-b696efdb3349'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('b762d44b-cfa2-4ec4-a7e4-aa9aaee2d3c4'::uuid, 'eda5e27d-e5aa-42be-8450-3453238a9a85'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('e1d28ae1-72b5-4478-98b8-e8b21f1b8eaf'::uuid, '03ded740-1763-45ca-8fb6-03d78ab09e4f'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('fc04810c-793b-488a-a116-92d5bc796e8d'::uuid, 'de8a4ce1-eb10-45fa-a720-92686fb33ee9'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('27f487ea-0818-44c7-8557-0dfa3f025a34'::uuid, 'e5567cd9-8ca2-494a-8bd8-c71131533226'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('e544e18b-c554-476e-8b18-d4b7da99a36b'::uuid, 'f95a8d15-b7e6-443c-b9d5-3ca2557d2ae4'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('ac6dd52c-9ee0-4deb-b0c5-8624e7c45357'::uuid, 'd5851caf-3c5f-4beb-8bbc-a0be74b9e508'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('aacf97fa-84ff-45ba-a0cf-118adff9d51a'::uuid, 'e1d48870-5125-4a28-a0df-1ea7080b8956'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('04dcc6d0-1eac-48a1-88f9-1c2f65fa6a8c'::uuid, '444812fe-af38-41ee-89c1-6ec73e6b5e84'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('ed72dae5-1ef5-4841-8945-b864145177c6'::uuid, '1a6b4cd0-d5fa-4922-8524-cb49f23b1a9d'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('8729666e-cc71-4dcd-9f5f-5f37a2e9cf07'::uuid, '67620291-94ed-49ea-94e6-c245ea93ca4a'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('c5ce141e-cb50-4e9b-b6f5-4a8484791908'::uuid, '09a4abfd-33e2-40cb-be29-78d87592f0f7'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('65a722f1-0855-46e1-9c84-0eeb794bc0d7'::uuid, 'c4809799-36de-4470-b2de-11f71ed87d57'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('c1f90592-9607-4add-8c6c-b683550deaff'::uuid, 'fc475b1b-270b-4526-911f-cfb726eebb09'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('160f5222-f4d0-4a9f-ab34-8ba9ea29b1c2'::uuid, '16475596-7299-47cf-bbae-8aed587e0c13'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('45599fc5-65a5-412a-9809-e59dc7b31fea'::uuid, '44b80b70-740e-478d-bccd-4db29498e03a'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('9455180b-1077-4707-84b6-1353b0d1007a'::uuid, '7fd2e3fb-e292-455e-aed8-d916d5b1c70e'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('63ba3556-1d61-44db-b2fc-f4bbf57ad721'::uuid, 'aea90439-ca8a-4750-b466-71c78ca7f45e'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('d9cef9c0-26ad-4ab1-8b63-0fdfec645b4c'::uuid, 'e819ffda-17e4-4a8d-b245-3d2ec589c3c8'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('f3f5f852-4fdd-4847-80e6-d46a884638b9'::uuid, 'c9e95a77-88e1-4ff7-8ffc-b467055d6da3'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('5fe9c20c-ef12-41e3-ad86-16338c08e38f'::uuid, '3ec56722-68b2-4f86-88fe-20537541df21'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('87c62efa-3503-4f0a-b976-b5b7db9d1757'::uuid, '0b5389e4-76b4-4d72-b98b-e7db4375a7b5'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('54a471e2-8828-495f-b661-bf8611c66d63'::uuid, '385d9e74-5b53-4b68-9e29-dc9ba108744f'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('f52a6691-c78d-4847-9893-ac23db93bce4'::uuid, '74c033e2-4fc8-464f-975a-f3e7a2f800cd'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('d8b6c317-5418-49a2-a9ee-ea7bd4a81960'::uuid, '68bd6901-4746-42f2-afe7-24b2366b8d35'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('220e11e8-703b-4853-9297-1440ff09cb6c'::uuid, '920e4adc-5af3-497d-8786-39c49792c6af'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('f14e928a-6629-4371-a7bd-e08d5e5ddb21'::uuid, '8d598fba-fd63-4ce5-adec-ff1c25c93f4d'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('1ad4537d-0d8b-4401-98f5-cddf64518a52'::uuid, '84c08501-52ee-4657-bfbf-e55a2970ae2d'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('14514235-4667-46a1-9d74-26d0a6bc560c'::uuid, 'cd1a6f69-4d57-425b-8e4a-5f7ede47c3cd'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('855517b7-2908-4d49-997e-41d5c8954594'::uuid, 'e189b319-c41d-421f-b588-1ab83097f3c2'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('a1ee64b1-c456-4b1b-b2b5-40465a51b41a'::uuid, '00ff8bf4-ceb9-4037-98a1-afe2858000da'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('11bd96e2-ec0d-4129-a214-550d88d0bcca'::uuid, 'aaca9bb0-93f9-43f7-846b-16c39e0ba637'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('e3118a5b-f9d9-41af-a8db-e1617d2e6754'::uuid, 'c0699bc1-e83b-4e1f-844b-0b7c663602f3'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('cf8f6806-d820-46e5-b636-3c599521668b'::uuid, '0ab41f4b-a701-41b7-9427-7ea139d7386f'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('15a79fe6-7cee-4267-b657-c81c200b6b17'::uuid, '225b2284-21d9-4dd3-ba24-71733e102835'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('1a5bb01b-43b4-40de-a667-a8798566f078'::uuid, 'c663e986-b47d-42a7-b50f-77775ab9a70b'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('1936ea01-b732-4ea5-9a0f-8c1310ff5df4'::uuid, '54b0b5ef-ea32-478f-869d-d9fdfe254f2b'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('bbdf1d37-b08d-4e2c-92c5-d07c4a002c8d'::uuid, 'c9501d45-6976-45c1-b9cb-a4ac256f6e99'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('1f7e64e4-d94b-4f7b-801e-2120727258f0'::uuid, 'd9cc1184-c2b4-495d-a2ca-80a12162a732'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('6d256bae-1a94-4c85-8ef8-ce4e8c642e01'::uuid, '334c5aaa-2711-41fa-baa1-90f1e02f77ba'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('fabf7896-bad7-4663-b9fa-740635d6f067'::uuid, '48a26056-2026-4feb-9c93-389411a93145'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('1cf986a8-2eab-49ea-add2-aa4371742ea0'::uuid, 'bb39fb24-588b-41a0-aad0-293d3e037b08'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('d663fb30-08b6-4e6d-a7b1-5400edbc004c'::uuid, 'c014132c-6c08-44c8-b770-b84cfce26d9b'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('6db461f3-2bfd-42a1-9a25-383ef54690c1'::uuid, '05abf254-f2ee-450d-bbcf-97ba0410c861'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('78c81ac6-88b3-48d1-b36b-822b28067c30'::uuid, 'af9dd312-9bd0-4368-94fd-80b3f2865740'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('b837fd07-8fdb-4366-9c5c-07f8bef3c896'::uuid, 'dcd5db45-4d31-4582-bfd5-40f779274ec0'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('a96a0306-23b0-42dd-8c51-e7592d7512ee'::uuid, 'd256915c-c438-4575-894c-20661c940373'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('afcc9629-470f-4deb-b23d-67ad71b70926'::uuid, '0e3b3281-c809-4f2c-b1b2-4f0ff4fa910f'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('5154b23c-352a-4473-a32f-f4411db76e54'::uuid, '6e8e342c-2f1b-49d2-a765-98bca42303ae'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('3ac52611-bf2b-469b-9d90-49600bf2fcab'::uuid, '0d230580-5f70-4a9f-8062-02b14ad25daf'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('13ac11fe-63ca-4dda-80a3-679d4cd3ed1d'::uuid, 'fed60519-f604-4b88-8233-69ba8a17409d'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('e6fb45e3-ff2d-43ef-a73d-6c3fbed1b7b1'::uuid, '7df5a48c-9738-4b5a-a2ec-f2ee1c72ec72'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('fd6ed687-f83d-451b-b038-adab0989d1b2'::uuid, '802d79b3-6d70-4294-9b81-74de56bfcf37'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('492443f4-a1d0-40bf-85b0-2511d1ee7000'::uuid, '378a0b17-6822-40bc-b3ad-d255d7954cc2'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('e4d25f69-dd44-4f6b-8182-9589118591a9'::uuid, '734dd43e-eb99-47ad-9c02-a18bb96ef30b'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('3c856a1f-6d53-47ee-a2db-eaf56ab1c27b'::uuid, 'd227bfc7-d640-440b-a779-5cf9efed4d0b'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('0822fe6a-aa20-417a-8c45-a7d6e0345ba3'::uuid, 'ec94b884-b918-4acf-9c03-f3d657902ecb'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('699dcb5d-3d40-420a-a7fe-76535d5bbd85'::uuid, '8af422c3-1c89-4d5d-8085-860ee1b6ed3f'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('8da82073-6192-4ed6-8149-19206a26dd8f'::uuid, '7b620f58-7e02-417a-b9d4-c7d80cf6c993'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('b5684ef8-fe8a-472c-8be7-cbaea0523ccb'::uuid, '28cce7fd-ac8d-405f-adb5-35a29dc9df19'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('ce0c0f74-23d8-4141-a41b-40c6b67890ef'::uuid, '0af21939-33ca-49bc-a6fc-2d0b1a702f01'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('4bd63cfd-89db-4ffd-a624-15db83bd7e2b'::uuid, '47aadfdc-3d69-4e71-b709-580aeb8b18bc'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('fbb12b1b-500f-4266-b3e4-9ca8dbc46789'::uuid, '08a2d963-35f6-4334-aa2c-427f43101ccd'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('d47e9ee0-7d34-4e43-9f0a-f1a24295a9a9'::uuid, 'd68c90e4-2684-4ed7-bc6c-c7f8b52193ba'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('76a93c07-9f09-4b77-820d-f1249cbf2584'::uuid, '7d7bcbb9-8e74-467d-91c2-91613bb9d184'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('f88a6c23-4d40-4731-8cf6-544a4bdb51b0'::uuid, '3619079f-2ed2-4ce7-b4ec-962cfd76f914'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('2b4f91be-2e7e-4349-9f5c-032505769807'::uuid, '6ad1c361-b1d0-4900-869c-baf49d18dfdb'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('2ad0fdb0-387c-4275-a162-5fef0af7e17a'::uuid, '8216e095-b329-416d-9b65-685441d8b037'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('85471d9c-974f-4635-9c32-c51d2ba7de2d'::uuid, '8e16625d-5bc2-4bf1-b3ff-23c526ebae06'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('fcab5d38-9f6d-4fa3-b10d-9141f92534d9'::uuid, 'b3529a6a-d381-4930-9f35-7a804504799b'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('730d01fb-a49b-4724-a549-6b6ea765913b'::uuid, 'b5f594d2-115e-476b-82b0-403d870e3f10'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('aa60e2c2-34cf-4a3a-a59d-2df676f87068'::uuid, 'f62f03ba-d12a-4ff6-9b4a-ba432cfd274d'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('91370951-8fb3-4355-b0e9-5b123c8da011'::uuid, 'cff0aa98-4d4f-4a47-bd72-959a06ebe2a0'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('292fbeb3-cd3f-4600-b8e1-37d3ce5cf903'::uuid, '7c45ae13-3330-44fa-a2dc-6562a0e9fdb8'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('e1b787a1-0c07-42c2-9be0-55d050ff0d9c'::uuid, 'f98c86c9-4df5-4b4a-8ea6-4ac16f776333'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('5e9d04ff-ec91-41b9-bbb2-89aeaa0436f6'::uuid, 'a42b9408-ab2a-4cf1-8075-d7d3c939dd40'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('417acd23-130f-4cdd-974d-e87a99163294'::uuid, 'db0d1f8a-6ae1-4698-a758-e8aaa9eaeaf6'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('b7a613d6-1850-474e-8435-3797652de426'::uuid, '204a41a6-d535-4d98-b146-92d30f64e1bd'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('1a67d9a7-447d-402d-b286-e3840091184d'::uuid, '8d3e1e12-23ff-46b5-a7cd-02b191128093'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('ad4e1426-eb7a-4f5e-9a93-7156ed873d3e'::uuid, '30fefd77-6b51-4cbf-8472-47058c37baf6'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('bb8e425d-c9aa-49b0-9a56-b75d00c12a5a'::uuid, '04d6e52c-f896-4961-971d-f261bdaf60d8'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('f6b83c1d-6288-476d-8378-933a7a7be1d4'::uuid, '0121198e-ebde-4488-aa0f-caba9d872145'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('b2ec1002-d3b9-4213-845b-ab9639181842'::uuid, '9af72517-d7ca-467d-b44c-6e0ef5395a02'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('30024cbc-30ec-433c-89b9-3b554d7473bc'::uuid, '9d3dbd03-3096-42b0-b7c1-15765f257029'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('180b9774-1952-4e08-9908-fe1a1bb15430'::uuid, '381ab161-ccdd-4175-bb26-b7daafb17e81'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('88814137-5ea9-49c6-9ddf-406de9c1fb72'::uuid, '37f8b20a-d23b-48a6-80d7-9d7ad51c12b5'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('8840e508-5a31-40d3-b9b1-f6daeb8a40c5'::uuid, '6986898c-87df-4d4a-bb56-26adf1f5f079'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('8f9b2420-a8b7-43e5-81d6-7629089caa3b'::uuid, 'fd537248-796e-4707-bc6c-f3cc18954bf3'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('aa857366-efd1-4a7e-85b5-d7afe6bb21f4'::uuid, '035f0632-32ff-4b47-bc6c-d4bd9cbf2cc3'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('b3f29fb0-dd4c-4b97-8a83-3da1f6d00634'::uuid, '9740402e-747a-4766-a927-6f382dc4d681'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('fe0476f5-e7e3-47e4-8b16-bf039e460494'::uuid, '2a2958f6-27b2-4062-ae48-bf0a7c42318a'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('8cb7f8b3-96f5-4cec-a7d4-5b652b6e44f1'::uuid, '0ada48e2-6c9c-435b-b5b4-dc6fdb9c125c'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('fe17a804-d098-42f8-af11-975d5ec9017b'::uuid, '6436a698-6b89-4846-b0bb-07e55cd49069'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('1b82d644-7d12-4ade-a8da-3740ccb75e17'::uuid, '4ba75799-8d03-48f5-a451-0250d03f7447'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('656a697d-8978-4196-9ff7-f88f4778f351'::uuid, '697b4d35-5888-4b48-8b63-ba0e463e71a0'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('d3ddb409-e0d8-4bdd-a72b-85ea7ffacafb'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff0b'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('1542b3d9-8cd1-4551-8f65-90b0cf8cb0f2'::uuid, '5b55b3fb-fca0-4fab-9d70-a34d20ea1185'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('2cc01d7d-beef-4da8-8eae-4bf494d7debf'::uuid, 'ca68112d-dce2-43f4-8662-944d3cb9832b'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('5a59e32b-b6c8-411a-accb-6f80ad7fed28'::uuid, 'b5919674-18a2-45d9-9e99-4273ce308ad6'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('dbceaaae-4630-4f01-afe2-4937cc9475cc'::uuid, 'd160813b-6687-4a92-a54c-1bf8799f65cd'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('a898cb98-c925-4f63-92ab-eb947d603d84'::uuid, 'abdcf9e8-9cbd-4cd1-9b99-2d03a0c46194'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('10f86a9f-71bb-4138-94a1-8bd2d71c4871'::uuid, '2d313b2c-ffb9-4d9c-9c2d-ec21e96ddc35'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('6dfe6db8-1057-49ea-93dc-06dd58718259'::uuid, '7bf5e3e1-07e4-443d-a61c-43ae94c43e13'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('b833d3e6-cd81-4dbb-8ac0-9fc58b6076f8'::uuid, 'dd9e506b-f64a-43ce-a420-6e02d3a20a20'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('b0298943-2cf8-4114-ae94-2f3ecf249623'::uuid, '87527eb8-c8cc-4395-82ba-536f75ee0de4'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('9915f93a-5751-4c95-ab7c-ca73fc47bdd2'::uuid, 'a152beed-0d70-4c13-9754-181b7353f52c'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('507350df-b5fd-4df7-94c0-8087bbb7bd46'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff01'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('507e4ea1-da7d-476d-91f7-9eefb332995a'::uuid, '7fa4cdd8-347d-418f-8c0b-a66b4baa1b5d'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('c6834790-9a98-42f8-988f-288e8164b040'::uuid, '7a8466c6-1169-46f7-8872-de5be594c187'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('b5f5f0bb-74f7-4723-8a9e-fe1466c7837e'::uuid, '5d99ff79-9823-472f-b88c-081b195c728f'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('5a7aa521-dcb4-43a7-af0c-330238f2479f'::uuid, '2fee2d6f-61f2-4917-b7b5-a9e8416b86dc'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('9a045a4b-57fd-4359-9816-3794789d6912'::uuid, '023fafcb-429e-4ef3-bc13-12617b05eec4'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('8ce9d45d-ad9f-4bd7-b2f3-dae070d2e694'::uuid, 'ca87b795-d8b4-465a-b1cb-6cea674ccf00'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_tipo_sezione
(id, id_tipo, id_sezione, fl_attiva)
VALUES('974d3b39-d7e4-4a1e-85eb-d1c663c39051'::uuid, '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, '30120099-1cec-4772-a71e-2c95d26dcd72'::uuid, 'YES') ON CONFLICT DO NOTHING;


-- UPDATE template richiesta variazione/emendamenti (REL10/REL11)
-- Inserimento del template EM_VAR (record non presente nel DB di riferimento).
INSERT INTO eplusop.apl_mtd_rpt_template
(id, cd_code, db_desc, xm_template, dt_inizio_validita, dt_fine_validita, id_tipo_documento)
VALUES('ff4475ac-0b7d-4775-a6b9-045eb3bd26de'::uuid, 'EM_VAR', 'Template richiesta variazione/emendamenti', '
<!-- Created with Jaspersoft Studio version 6.18.1.final utlizzo versione della libreria JasperReports6.18.1-9d75d1969e774d4f179fb3be8401e98a0e6d1611  -->
<jasperReport xmlns="http://jasperreports.sourceforge.net/jasperreports" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports http://jasperreports.sourceforge.net/xsd/jasperreport.xsd" name="Richiesta_Variazione.docx" pageWidth="595" pageHeight="841" whenNoDataType="NoDataSection" columnWidth="595" leftMargin="0" rightMargin="0" topMargin="0" bottomMargin="0" uuid="dabb10f9-8dfe-45aa-a466-c991e5081733">
	<property name="com.jaspersoft.studio.unit." value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageHeight" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.topMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.bottomMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.leftMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.rightMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnSpacing" value="pixel"/>
	<property name="net.sf.jasperreports.export.pdfa.conformance" value="PDF_A_1A"/>
	<property name="net.sf.jasperreports.export.pdf.tagged" value="true"/>
	<property name="net.sf.jasperreports.export.pdf.creationDate" value="true"/>
	<property name="net.sf.jasperreports.export.pdf.metadata.author" value="IlTuoNome"/>
	<property name="net.sf.jasperreports.export.pdf.metadata.title" value="TitoloDelDocumento"/>
	<property name="com.jaspersoft.studio.data.defaultdataadapter" value="One Empty Record"/>
	<property name="net.sf.jasperreports.print.create.bookmarks" value="true"/>
	<style name="Table_TH" mode="Opaque" backcolor="#DCDCDC">
		<box>
			<pen lineWidth="0.5" lineColor="#848484"/>
			<topPen lineWidth="0.5" lineColor="#848484"/>
			<leftPen lineWidth="0.5" lineColor="#848484"/>
			<bottomPen lineWidth="0.5" lineColor="#848484"/>
			<rightPen lineWidth="0.5" lineColor="#848484"/>
		</box>
	</style>
	<style name="Table_CH" mode="Opaque" backcolor="#DCDCDC">
		<box>
			<pen lineWidth="0.5" lineColor="#848484"/>
			<topPen lineWidth="0.5" lineColor="#848484"/>
			<leftPen lineWidth="0.5" lineColor="#848484"/>
			<bottomPen lineWidth="0.5" lineColor="#848484"/>
			<rightPen lineWidth="0.5" lineColor="#848484"/>
		</box>
	</style>
	<style name="Table_TD" mode="Opaque" backcolor="#FFFFFF">
		<box>
			<pen lineWidth="0.5" lineColor="#848484"/>
			<topPen lineWidth="0.5" lineColor="#848484"/>
			<leftPen lineWidth="0.5" lineColor="#848484"/>
			<bottomPen lineWidth="0.5" lineColor="#848484"/>
			<rightPen lineWidth="0.5" lineColor="#848484"/>
		</box>
	</style>
	<subDataset name="Dataset1" uuid="41d447a5-e4fd-4c31-b768-9292fda6615c">
		<queryString>
			<![CDATA[]]>
		</queryString>
		<field name="tipo" class="java.lang.String"/>
		<field name="variazioneHtml" class="java.lang.String"/>
		<field name="categoria" class="java.lang.String"/>
		<group name="grpCategoria">
			<groupExpression><![CDATA[$F{categoria}]]></groupExpression>
		</group>
	</subDataset>
	<parameter name="isBozza" class="java.lang.Boolean">
		<defaultValueExpression><![CDATA[true]]></defaultValueExpression>
	</parameter>
	<parameter name="projectCodes" class="java.lang.String"/>
	<parameter name="legalName" class="java.lang.String"/>
	<parameter name="citta" class="java.lang.String"/>
	<parameter name="dataInvio" class="java.lang.String"/>
	<parameter name="variazioniRows" class="net.sf.jasperreports.engine.data.JRBeanCollectionDataSource"/>
	<parameter name="rappresentanteLegale" class="java.lang.String">
		<defaultValueExpression><![CDATA["Rappresentante Legale"]]></defaultValueExpression>
	</parameter>
	<parameter name="showProjectCodes" class="java.lang.Boolean">
		<defaultValueExpression><![CDATA[true]]></defaultValueExpression>
	</parameter>
	<queryString>
		<![CDATA[]]>
	</queryString>
	<background>
		<band height="810">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<image>
				<reportElement mode="Transparent" x="100" y="0" width="400" height="400" uuid="96a6a5a9-5f59-487e-b10c-8a3170c7df66">
					<printWhenExpression><![CDATA[$P{isBozza}]]></printWhenExpression>
				</reportElement>
				<imageExpression><![CDATA["images/filigrana.png"]]></imageExpression>
			</image>
			<image>
				<reportElement mode="Transparent" x="100" y="400" width="400" height="400" uuid="0f985cdb-829e-4ff0-9c92-dd884bf96c29">
					<printWhenExpression><![CDATA[$P{isBozza}]]></printWhenExpression>
				</reportElement>
				<imageExpression><![CDATA["images/filigrana.png"]]></imageExpression>
			</image>
		</band>
	</background>
	<pageHeader>
		<band height="120" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<image>
				<reportElement x="10" y="20" width="160" height="40" uuid="97e74663-f946-40b3-bb0b-2a4ac7a5a01a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
				</reportElement>
				<imageExpression><![CDATA["images/header_logo_richiesta_variaz.png"]]></imageExpression>
			</image>
		</band>
	</pageHeader>
	<detail>
		<band height="21" splitType="Stretch">
			<textField>
				<reportElement x="53" y="0" width="107" height="13" uuid="9ac786f1-9e8b-4ba4-b64b-26305b1ee269">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{dataInvio}]]></textFieldExpression>
			</textField>
		</band>
		<band height="18">
			<textField>
				<reportElement x="58" y="1" width="495" height="13" uuid="a60725b2-642c-4fa5-93d5-be04a4acc3c7">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Richiesta Variazioni"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="65">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{legalName}!=null && !$P{legalName}.isBlank()]]></printWhenExpression>
			<textField>
				<reportElement x="53" y="0" width="95" height="13" uuid="c46ddb1f-393f-4efd-9866-b3b8a1c032be">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Organizzazione: "]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="54" y="22" width="494" height="13" uuid="21c5a605-8692-4a37-a989-0c256d05ca3b">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Denominazione: " + $P{legalName}]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="52" y="41" width="495" height="13" uuid="306935a0-2832-48fd-8077-ad77ba72999e"/>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Città: " + $P{citta}.strip()]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{showProjectCodes}]]></printWhenExpression>
			<textField>
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Vengono richieste le seguenti variazioni ai progetti sotto elencati:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{showProjectCodes}]]></printWhenExpression>
		</band>
		<band height="15" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{projectCodes} != null && $P{showProjectCodes}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="html">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{projectCodes}]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="90">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<componentElement>
				<reportElement x="53" y="0" width="495" height="90" uuid="1e9d17d8-0c7c-47f1-a08f-aa0939d344c4">
					<property name="com.jaspersoft.studio.layout" value="com.jaspersoft.studio.editor.layout.VerticalRowLayout"/>
					<property name="com.jaspersoft.studio.table.style.table_header" value="Table_TH"/>
					<property name="com.jaspersoft.studio.table.style.column_header" value="Table_CH"/>
					<property name="com.jaspersoft.studio.table.style.detail" value="Table_TD"/>
				</reportElement>
				<jr:table xmlns:jr="http://jasperreports.sourceforge.net/jasperreports/components" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports/components http://jasperreports.sourceforge.net/xsd/components.xsd" whenNoDataType="NoDataCell">
					<datasetRun subDataset="Dataset1" uuid="a359cba4-6276-4d13-b97d-c765490efcf4">
						<dataSourceExpression><![CDATA[$P{variazioniRows}]]></dataSourceExpression>
					</datasetRun>
					<jr:column width="247" uuid="4890ea2d-427b-4e26-a4d9-e306d3b2c354">
						<property name="com.jaspersoft.studio.components.table.model.column.name" value="Colonna1"/>
						<jr:groupHeader groupName="grpCategoria">
							<jr:cell style="Table_CH" height="30" rowSpan="1">
								<box>
									<rightPen lineWidth="0.0"/>
								</box>
								<textField isBlankWhenNull="true">
									<reportElement positionType="Float" x="0" y="0" width="247" height="30" uuid="a05eb986-138c-4b69-8022-1aaeb8da193b">
										<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
									</reportElement>
									<box topPadding="3" bottomPadding="3"/>
									<textElement verticalAlignment="Middle" markup="none">
										<font isBold="true"/>
										<paragraph leftIndent="5"/>
									</textElement>
									<textFieldExpression><![CDATA[$F{categoria}]]></textFieldExpression>
								</textField>
							</jr:cell>
						</jr:groupHeader>
						<jr:columnHeader style="Table_CH" height="30" rowSpan="1">
							<staticText>
								<reportElement x="0" y="0" width="247" height="30" uuid="b042065e-b3bb-4572-8886-18a84650f2c8">
									<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
								</reportElement>
								<textElement verticalAlignment="Middle">
									<font isBold="true"/>
									<paragraph leftIndent="5"/>
								</textElement>
								<text><![CDATA[TIPO]]></text>
							</staticText>
						</jr:columnHeader>
						<jr:detailCell style="Table_TD" height="30">
							<textField>
								<reportElement x="0" y="0" width="247" height="30" uuid="af9f3fc7-120f-4905-b66c-7a6447c5c5bd">
									<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
								</reportElement>
								<box topPadding="3" bottomPadding="3"/>
								<textElement verticalAlignment="Middle">
									<paragraph leftIndent="10"/>
								</textElement>
								<textFieldExpression><![CDATA[$F{tipo}]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
					<jr:column width="248" uuid="f44d2dd4-34bd-44d8-9dc7-a331a1bcf16e">
						<property name="com.jaspersoft.studio.components.table.model.column.name" value="Colonna2"/>
						<jr:groupHeader groupName="grpCategoria">
							<jr:cell style="Table_CH" height="30" rowSpan="1">
								<box>
									<pen lineWidth="0.5"/>
									<topPen lineWidth="0.5" lineStyle="Solid" lineColor="#848484"/>
									<leftPen lineWidth="0.0" lineStyle="Solid" lineColor="#000000"/>
									<bottomPen lineWidth="0.5" lineStyle="Solid" lineColor="#848484"/>
									<rightPen lineWidth="0.5" lineStyle="Solid" lineColor="#848484"/>
								</box>
							</jr:cell>
						</jr:groupHeader>
						<jr:columnHeader style="Table_CH" height="30" rowSpan="1">
							<staticText>
								<reportElement x="0" y="0" width="248" height="30" uuid="cf6fd509-daff-4aaf-b8d8-d252819aab13">
									<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
								</reportElement>
								<textElement verticalAlignment="Middle">
									<font isBold="true"/>
									<paragraph leftIndent="5"/>
								</textElement>
								<text><![CDATA[VARIAZIONE]]></text>
							</staticText>
						</jr:columnHeader>
						<jr:detailCell style="Table_TD" height="30">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="248" height="30" uuid="7c6edbb7-3825-479e-ba99-edd4b39360b3">
									<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
								</reportElement>
								<box topPadding="3" bottomPadding="3"/>
								<textElement verticalAlignment="Middle" markup="html">
									<paragraph leftIndent="10"/>
								</textElement>
								<textFieldExpression><![CDATA[$F{variazioneHtml}]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
					<jr:noData height="50">
						<textField>
							<reportElement x="0" y="0" width="495" height="30" uuid="8c4a6b7f-123f-45cc-ba2e-cc204060b5fd">
								<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
							</reportElement>
							<textElement verticalAlignment="Middle">
								<paragraph leftIndent="5"/>
							</textElement>
							<textFieldExpression><![CDATA["Nessuna variazione"]]></textFieldExpression>
						</textField>
					</jr:noData>
				</jr:table>
			</componentElement>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="53">
			<textField textAdjust="StretchHeight">
				<reportElement x="400" y="11" width="147" height="30" uuid="afdb8fe5-17db-4caa-9531-3a7a0cb520c0"/>
				<textElement markup="styled"/>
				<textFieldExpression><![CDATA["<b>Il Rappresentante Legale</b>\n" + $P{rappresentanteLegale}]]></textFieldExpression>
			</textField>
		</band>
		<band height="50"/>
	</detail>
	<pageFooter>
		<band height="80" splitType="Stretch">
			<textField>
				<reportElement x="462" y="0" width="100" height="20" forecolor="#006FFF" uuid="cba44747-8d27-4a69-bea4-ae63c0affa87"/>
				<textElement textAlignment="Right"/>
				<textFieldExpression><![CDATA[$V{PAGE_NUMBER}]]></textFieldExpression>
			</textField>
		</band>
	</pageFooter>
</jasperReport>
', '2023-10-27', '2444-12-31', 'c45c7e49-98ca-4723-9d98-3f6ff49f6a10'::uuid) ON CONFLICT (id) DO NOTHING;
