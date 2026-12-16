-- CONFIGURAZIONI REPORT: CAMPI, REGOLE, STATI E DATI RIP
-- Sorgenti REL11: 65, 68, 71, 77, 89.
-- Sono inclusi solo gli INSERT. Gli UPDATE/DELETE storici sono esclusi.
-- INSERT resi ripetibili con ON CONFLICT DO NOTHING.

/* CONFIGURAZIONE CAMPI SEZIONE CHECKLIST */
INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('334c5aaa-2711-41fa-baa1-90f1e02f77ba'::uuid, '8ba27001-50db-439e-9acb-ba26d7d4bf77'::uuid, 'RIP_ACC_PRG_CHK_CAMBIO_TIPOLOGIA_ACCREDITAMENTO', 'La richiesta di cambio di tipologia di accreditamento è accettata ', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-05-20 12:08:15.602', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e0cf7305-d1e7-417e-95d4-5a82b28c9b54'::uuid, '44c6d779-8fd8-4985-a531-523176ff1fbf'::uuid, 'RIP_ACC_PRG_CHK_ESITO_NOTE_INTERNE', 'Note interne', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:33:49.291', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('127a55af-56f9-400b-9578-386d8b8e75ca'::uuid, '44c6d779-8fd8-4985-a531-523176ff1fbf'::uuid, 'RIP_ACC_PRG_CHK_ESITO_VALORE', 'Esito', NULL, 'SELECT_QUERY', 'NO', 10, 'SELECT * FROM ( VALUES (''DV'', ''Da valutare''), (''POS'', ''Valutazione positiva''), (''NEG'', ''Valutazione negativa'') ) AS t(value, label);', NULL, 'DV', NULL, NULL, 'YES', '2026-04-24 17:33:49.291', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('9af72517-d7ca-467d-b44c-6e0ef5395a02'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-05-20 12:01:41.233', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('16624ae6-d0f3-47af-b180-c3a0dd2f2685'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_CORRISP_RAP_LEG', 'Il Rappresentante legale corrisponde a quello indicato nel PMM ', '<b>Il rappresentante legale non corrisponde a quello indicato nel PMM</b>', 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('035f0632-32ff-4b47-bc6c-d4bd9cbf2cc3'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_DOH', 'È stata allegata la Dichiarazione d’Onore', '<b>La Dichiarazione d’onore non è stata allegata:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 20, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('921d7b5c-e1e8-4485-9c3d-d6c9c2991088'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_DOH_FIRMA', 'La Dichiarazione d’Onore è stata firmata dal RL', '<b>Nella Dichiarazione d’onore manca la firma del Rappresentante Legale:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 21, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('8fa8a1f0-504a-4793-83fd-39a6511ca94b'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_DOH_FIRMA_COERENTE', 'La Dichiarazione d’onore inviata è stata firmata dal RL risultante nella nostra banca dati', '<b>La Dichiarazione d’onore inviata non è stata firmata dal Rappresentante Legale risultante nella nostra banca dati {{NOME_COGNOME_RL}} ma da altra persona.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una si prega di predisporre dichiarazione, firmata dal Legale Rappresentante, in cui indicate che il firmatario della Dichiarazione d’Onore del report è il nuovo Rappresentante Legale; in caso di persona delegata alla firma in sostituzione del Rappresentante Legale occorre allegare alla candidatura il relativo Decreto di Nomina.', 'BOOLEAN', 'NO', 25, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('4ba75799-8d03-48f5-a451-0250d03f7447'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_DOH_FIRMA_VALIDA', 'La firma digitale della Dichiarazione d’Onore è valida', '<b>La firma digitale della Dichiarazione d’onore non è valida:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 22, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('2a734bc8-0094-4265-8f9e-f27028d34e22'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_DOH_PROGETTO_COERENTE', 'Il codice progetto della Dichiarazione d’onore corrisponde al codice progetto', '<b>Il codice progetto della Dichiarazione d’onore non corrisponde al codice progetto:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 24, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d160813b-6687-4a92-a54c-1bf8799f65cd'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_DOH_PROGETTO_LEGGIBILE', 'Il codice di progetto della Dichiarazione d’onore è leggibile', '<b>Il codice di progetto della Dichiarazione d’onore è illeggibile:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 23, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e0b31c58-d672-4405-bd85-b12b7cd01468'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_REPORT_COMPLETO', 'L''Accreditation Progress Report è completo in tutte le sue parti', '<b>L''Accreditation Progress Report non è completo in tutte le sue parti.</b> Si prega di riaccedere al report in BM e compilarlo in tutte le sue parti e rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('f95a8d15-b7e6-443c-b9d5-3ca2557d2ae4'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_DESC_ELEM_POSITIVI', 'Descrizione elementi particolarmente positivi', NULL, 'HIDDEN_TEXT', 'NO', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('b5431210-2bbf-4236-9e20-afd51bdfdf63'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_DETTAGLIO', 'Dettaglio', NULL, 'TEXT', 'NO', 15, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-10-11 09:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 1000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('f76db585-e2ac-461f-87cb-86558eddb4c1'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_ELEMENTI_POSITIVI', 'Sono stati riscontrati elementi particolarmente positivi', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('9e3e7cf2-71dc-4ac7-8f35-0a853dd701cf'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_NOTE', 'Note', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('fd537248-796e-4707-bc6c-f3cc18954bf3'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_SITO_WEB', 'Sito web', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_URL_SITO_WEB', 'URL', NULL, 'HIDDEN_TEXT', 'NO', 60, NULL, NULL, NULL, '\b(?:https?:\/\/|www\.)\S+\b', 'L’indirizzo web inserito non è valido', 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('56237dc0-72e7-408f-8eb8-9bd81ea17999'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_VALORE', 'Giudizio', NULL, 'SELECT_QUERY', 'NO', 10, 'SELECT g.cd_giudizio AS value,
       g.db_label    AS label
FROM eplusop.ops_prg_rip_giudizio g
ORDER BY g.db_ordinamento;', NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('ca68112d-dce2-43f4-8662-944d3cb9832b'::uuid, '4516e7a8-362a-4d7c-9a0f-824a37656a0f'::uuid, 'RIP_ACC_PRG_CHK_NOTE_RICHIESTA_INTEGRAZIONE', 'Note da allegare alla richiesta integrazione', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('5a163c62-ec93-477c-99ba-9c446b781a6d'::uuid, 'a6163e15-b30c-4da7-a670-c113d163ea08'::uuid, 'RIP_ACC_PRG_CHK_REPORT_ASSENTE_FL_REPORT_ASSENTE', 'L''Accreditation Progress Report non è stato inviato', 'L''Accreditation Progress Report non è stato inviato', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c246aaec-e366-40cd-9021-19954056a205'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 45, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-05-20 11:58:41.972', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('707779cd-1aba-4765-b160-b66e6de7531a'::uuid, 'e09ab244-f882-4707-af6f-43f655772653'::uuid, 'RIP_PER_CHK_ESITO_NOTE_INTERNE', 'Note interne', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-15 17:33:49.291', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('eda5e27d-e5aa-42be-8450-3453238a9a85'::uuid, 'e09ab244-f882-4707-af6f-43f655772653'::uuid, 'RIP_PER_CHK_ESITO_VALORE', 'Esito', NULL, 'SELECT_QUERY', 'NO', 10, 'SELECT * FROM ( VALUES (''DV'', ''Da valutare''), (''POS'', ''Valutazione positiva''), (''NEG'', ''Valutazione negativa'') ) AS t(value, label);', NULL, 'DV', NULL, NULL, 'YES', '2026-04-15 17:33:49.291', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('dd9e506b-f64a-43ce-a420-6e02d3a20a20'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_CORRISP_RAP_LEG', 'Il Rappresentante legale corrisponde a quello indicato nel PMM ', '<b>Il rappresentante legale non corrisponde a quello indicato nel PMM</b>', 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('4537db6a-10b7-4bbf-8e81-0cdb84788b81'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_DOH', 'È stata allegata la Dichiarazione d’Onore', '<b>La Dichiarazione d’onore non è stata allegata:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 20, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('43a946f3-1ed3-4607-9d07-769a2158fd97'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_DOH_FIRMA', 'La Dichiarazione d’Onore è stata firmata dal RL', '<b>Nella Dichiarazione d’onore manca la firma del Rappresentante Legale:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 21, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e5567cd9-8ca2-494a-8bd8-c71131533226'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_DOH_FIRMA_COERENTE', 'La Dichiarazione d’onore inviata è stata firmata dal RL risultante nella nostra banca dati', '<b>La Dichiarazione d’onore inviata non è stata firmata dal Rappresentante Legale risultante nella nostra banca dati {{NOME_COGNOME_RL}} ma da altra persona.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una si prega di predisporre dichiarazione, firmata dal Legale Rappresentante, in cui indicate che il firmatario della Dichiarazione d’Onore del report è il nuovo Rappresentante Legale; in caso di persona delegata alla firma in sostituzione del Rappresentante Legale occorre allegare alla candidatura il relativo Decreto di Nomina.', 'BOOLEAN', 'NO', 25, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('b24c1104-d560-4173-a144-5a73e5ccf4d3'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_DOH_FIRMA_VALIDA', 'La firma digitale della Dichiarazione d’Onore è valida', '<b>La firma digitale della Dichiarazione d’onore non è valida:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 22, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('bbe6d7ae-5a22-42f2-b918-a048245b7ba2'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_DOH_PROGETTO_COERENTE', 'Il codice progetto della Dichiarazione d’onore corrisponde al codice progetto', '<b>Il codice progetto della Dichiarazione d’onore non corrisponde al codice progetto:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 24, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d5851caf-3c5f-4beb-8bbc-a0be74b9e508'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_DOH_PROGETTO_LEGGIBILE', 'Il codice di progetto della Dichiarazione d’onore è leggibile', '<b>Il codice di progetto della Dichiarazione d’onore è illeggibile:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 23, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('ba7d34a2-f151-4062-bd76-6f37efa0ce60'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_REPORT_COMPLETO', 'Il Periodic Report è completo in tutte le sue parti', '<b>Il periodic report non è completo in tutte le sue parti.</b> Si prega di riaccedere al report in BM e compilarlo in tutte le sue parti e rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('537802b4-0850-40f9-8e76-c8bd4bae25a0'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, 'RIP_PER_CHK_GIUDIZIO_DETTAGLIO', 'Dettaglio', NULL, 'TEXT', 'NO', 15, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-10-11 09:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 1000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('931692b4-5826-49b9-9c64-e444ec86ee4f'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, 'RIP_PER_CHK_GIUDIZIO_VALORE', 'Giudizio', NULL, 'SELECT_QUERY', 'NO', 10, 'SELECT g.cd_giudizio AS value,
       g.db_label    AS label
FROM eplusop.ops_prg_rip_giudizio g
ORDER BY g.db_ordinamento;', NULL, NULL, NULL, NULL, 'YES', '2026-04-15 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('381ab161-ccdd-4175-bb26-b7daafb17e81'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_FL_ALTRO_IMPORTO', 'E'' richiesto un ulteriore pre-finanziamento a Rapporto Periodico', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('7bf5e3e1-07e4-443d-a61c-43ae94c43e13'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_IMPORTO_SPESO_PRIMO_PREF', 'Importo speso primo prefinanziamento', NULL, 'DECIMAL', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('41cf7e5f-2a24-4cc0-a74a-dbc83281c3e9'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_IMP_RICHIESTO_SEC_PREF', 'Importo richiesto secondo prefinanziamento', NULL, 'DECIMAL', 'NO', 60, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('7df5a48c-9738-4b5a-a2ec-f2ee1c72ec72'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_IMP_TOT_ACCORDATO', 'Importo totale accordato', NULL, 'DECIMAL', 'NO', 10, NULL, 'select ed.max_amount_of_total_budget_value || ''''  from eu_datasheet ed where ed.project_code = ''{project_code}'' and ed.payment_order_number = 0', NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e819ffda-17e4-4a8d-b245-3d2ec589c3c8'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_PERC_SPESA_PRIMO_PREF', 'Percentuale spesa primo prefinanziamento', NULL, 'NUMBER', 'NO', 40, NULL, NULL, NULL, '^(?:100(?:[.,]0{1,2})?|[1-9]?[0-9](?:[.,][0-9]{1,2})?)$', 'Inserire un valore minore o uguale a 100', 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('445ad34e-4b08-428b-a603-133781c44842'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_PRIMO_PREF', 'Primo prefinanziamento', 'Primo prefinanziamento pagato', 'DECIMAL', 'NO', 20, NULL, 'select ed.prefinancing_payment_amount || '''' from eu_datasheet ed where ed.project_code = ''{project_code}'' and ed.payment_order_number = 0', NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('8e16625d-5bc2-4bf1-b3ff-23c526ebae06'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_SEC_PREF_DA_EROGARE', 'Secondo prefinanziamento da erogare', NULL, 'DECIMAL', 'NO', 80, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('ca87b795-d8b4-465a-b1cb-6cea674ccf00'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_SEC_PREF_MAX_IMP_SPETT', 'Secondo prefinanziamento spettante (importo massimo)', NULL, 'DECIMAL', 'NO', 70, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('bc9d1f07-06ef-4790-947b-03f8d9fb0e5d'::uuid, '946aae2e-deba-4be3-95c7-9344defef242'::uuid, 'RIP_PER_CHK_KA171_CHANGE_DURATION_GRANT', 'Shorten/prolong grant agreement duration to 24/36 months', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-05-20 13:15:17.291', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('1a6b4cd0-d5fa-4922-8524-cb49f23b1a9d'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-05-20 12:01:41.233', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('48a26056-2026-4feb-9c93-389411a93145'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_CORRISP_RAP_LEG', 'Il Rappresentante legale corrisponde a quello indicato nel PMM ', '<b>Il rappresentante legale non corrisponde a quello indicato nel PMM</b>', 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('9034ba84-04c3-4a6d-9d85-61b724c90761'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_DOH', 'È stata allegata la Dichiarazione d’Onore', '<b>La Dichiarazione d’onore non è stata allegata:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 20, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('aea90439-ca8a-4750-b466-71c78ca7f45e'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_DOH_FIRMA', 'La Dichiarazione d’Onore è stata firmata dal RL', '<b>Nella Dichiarazione d’onore manca la firma del Rappresentante Legale:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 21, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('af9dd312-9bd0-4368-94fd-80b3f2865740'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_DOH_FIRMA_COERENTE', 'La Dichiarazione d’onore inviata è stata firmata dal RL risultante nella nostra banca dati', '<b>La Dichiarazione d’onore inviata non è stata firmata dal Rappresentante Legale risultante nella nostra banca dati {{NOME_COGNOME_RL}} ma da altra persona.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una si prega di predisporre dichiarazione, firmata dal Legale Rappresentante, in cui indicate che il firmatario della Dichiarazione d’Onore del report è il nuovo Rappresentante Legale; in caso di persona delegata alla firma in sostituzione del Rappresentante Legale occorre allegare alla candidatura il relativo Decreto di Nomina.', 'BOOLEAN', 'NO', 25, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('cd920277-29ee-44d1-947e-4456ddbec565'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_DOH_FIRMA_VALIDA', 'La firma digitale della Dichiarazione d’Onore è valida', '<b>La firma digitale della Dichiarazione d’onore non è valida:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 22, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d236c426-5c42-4c27-961b-45368b564594'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_DOH_PROGETTO_COERENTE', 'Il codice progetto della Dichiarazione d’onore corrisponde al codice progetto', '<b>Il codice progetto della Dichiarazione d’onore non corrisponde al codice progetto:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 24, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('54b0b5ef-ea32-478f-869d-d9fdfe254f2b'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_DOH_PROGETTO_LEGGIBILE', 'Il codice di progetto della Dichiarazione d’onore è leggibile', '<b>Il codice di progetto della Dichiarazione d’onore è illeggibile:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 23, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('f89794b3-2213-4a14-a299-31eef6826334'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_REPORT_COMPLETO', 'Il Periodic Report è completo in tutte le sue parti', '<b>Il Periodic Report non è completo in tutte le sue parti.</b> Si prega di riaccedere al report in BM e compilarlo in tutte le sue parti e rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('1193ce41-fed4-4cee-817a-6bfb59ecc630'::uuid, '946aae2e-deba-4be3-95c7-9344defef242'::uuid, 'RIP_PER_CHK_KA171_REQ_ADDITIONAL_FUNDING', 'Request additional funding for your project following a possible redistribution of funds', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-05-20 13:15:17.291', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d227bfc7-d640-440b-a779-5cf9efed4d0b'::uuid, '946aae2e-deba-4be3-95c7-9344defef242'::uuid, 'RIP_PER_CHK_KA171_RETURN_FUNDS_AN', 'Return funds to the National Agency', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-05-20 13:15:17.291', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c4809799-36de-4470-b2de-11f71ed87d57'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 45, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-05-20 11:58:41.972', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('2a434cf8-f290-4918-bbbe-d3f3f2268c4b'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_ALTRE_ATTIVITA', 'Sono descritte le attività svolte da altre organizzazioni eventualmente coinvolte e non formalmente partner del progetto?', NULL, 'BOOLEAN', 'NO', 60, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c663e986-b47d-42a7-b50f-77775ab9a70b'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 80, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('44b80b70-740e-478d-bccd-4db29498e03a'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_ATTIVITA_MONITORAGGIO', 'Sono state svolte attività di monitoraggio?', 'Dal report si evince che <b>non sono state svolte attività di monitoraggio.</b> Si prega di riaccedere al report in BM, inserire indicazioni sulle attività di monitoraggio o le motivazioni per cui non sono state ancora effettuate e rinviare il report on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato.', 'BOOLEAN', 'NO', 50, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('fed60519-f604-4b88-8233-69ba8a17409d'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_COLLABORAZIONE_PARTNER', 'La collaborazione dei partner è soddisfacente', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('abdcf9e8-9cbd-4cd1-9b99-2d03a0c46194'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_CORRISP_OBIETTIVI', 'Il progetto si sta realizzando in linea con gli obiettivi posti', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli obiettivi indicati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('10d5a747-5440-46fe-914d-5148378aae1e'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_CRITICITA', 'Sono state riscontrate criticità', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('378a0b17-6822-40bc-b3ad-d255d7954cc2'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_MODIFICHE_PARTENARIATO', 'Ci sono state modifiche alla composizione originaria del partenariato ', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('09d6927a-38a1-4a74-9579-31003b8b1cb7'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_MOD_PARTENARIATO_COM_AN', 'Se sì, sono state comunicate all’AN', 'Dal report si evince che sono state fatte <b>modifiche alla composizione originaria del partenariato</b> che non sono state comunicate a questa agenzia. E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio di partenariato, se ci sono state rinunce, se questo cambio ha comportato una modifica della distribuzione del budget.', 'BOOLEAN', 'NO', 41, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('61dac7b3-ffca-4102-9183-f9620bc840d4'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_WP_AGGIORNATI', 'Nel BM i WP (descrizione WP, date attività, ecc.) sono aggiornati', '<b>I dati relativi ai WP (descrizione, date attività, ecc.) non sono stati aggiornati in BM.</b> Si prega di riaccedere al report in BM e aggiornare i Work packages secondo quanto realizzato fino ad ora, quindi rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 70, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('8228cc66-2893-40e2-a3f6-d35435c943cd'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 81, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c4aa622f-4449-4104-85ee-4bc3f0ac2c15'::uuid, 'd2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, 'RIP_PER_CHK_KA220_BUDGET_IMP_RICHIESTO_SEC_PREF', 'Importo richiesto secondo prefinanziamento', NULL, 'DECIMAL', 'NO', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('b5919674-18a2-45d9-9e99-4273ce308ad6'::uuid, 'd2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, 'RIP_PER_CHK_KA220_BUDGET_IMP_TOT_ACCORDATO', 'Importo totale accordato', NULL, 'DECIMAL', 'NO', 10, NULL, 'select ed.max_amount_of_total_budget_value || ''''  from eu_datasheet ed where ed.project_code = ''{project_code}'' and ed.payment_order_number = 0', NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('3bf858bf-084e-4ca1-8483-0f9a25be72ee'::uuid, 'd2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, 'RIP_PER_CHK_KA220_BUDGET_PERC_SPESA_PRIMO_PREF', 'Percentuale spesa primo prefinanziamento', NULL, 'NUMBER', 'NO', 30, NULL, NULL, NULL, '^(?:100(?:[.,]0{1,2})?|[1-9]?[0-9](?:[.,][0-9]{1,2})?)$', 'Inserire un valore minore o uguale a 100', 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('f0adc86f-3669-4542-ab56-0a908c9ed93d'::uuid, 'd2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, 'RIP_PER_CHK_KA220_BUDGET_PRIMO_PREF', 'Primo prefinanziamento', 'Primo prefinanziamento pagato', 'DECIMAL', 'NO', 20, NULL, 'select ed.prefinancing_payment_amount || '''' from eu_datasheet ed where ed.project_code = ''{project_code}'' and ed.payment_order_number = 0', NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('3ec56722-68b2-4f86-88fe-20537541df21'::uuid, 'd2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, 'RIP_PER_CHK_KA220_BUDGET_SEC_PREF_DA_EROGARE', 'Secondo prefinanziamento da erogare', NULL, 'DECIMAL', 'NO', 60, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c014132c-6c08-44c8-b770-b84cfce26d9b'::uuid, 'd2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, 'RIP_PER_CHK_KA220_BUDGET_SEC_PREF_MAX_IMP_SPETT', 'Secondo prefinanziamento spettante (importo massimo)', NULL, 'DECIMAL', 'NO', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('ce23502d-8914-499c-bcad-02ff1f946293'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_DESC_ELEMENTI_POSITIVI', 'Descrizione elementi particolarmente positivi', NULL, 'HIDDEN_TEXT', 'NO', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-15 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d4b4b814-d80e-458e-b784-ff31a46878a6'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'Sono stati riscontrati elementi particolarmente positivi', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-15 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('1e6e0293-5548-40f7-8279-e1daecafa628'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_SITO_WEB', 'Sito web', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-15 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e7f2cf6d-6909-484c-9aa0-80159738daff'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_URL_SITO_WEB', 'URL', NULL, 'HIDDEN_TEXT', 'NO', 60, NULL, NULL, NULL, '\b(?:https?:\/\/|www\.)\S+\b', 'L’indirizzo web inserito non è valido', 'YES', '2026-04-15 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('dc2c114e-5a80-46e1-b8f6-5cd3930c57c3'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_ALTRE_ATTIVITA', 'Sono descritte le attività svolte da altre organizzazioni eventualmente coinvolte e non formalmente partner del progetto ?', NULL, 'BOOLEAN', 'NO', 80, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c2dd426c-5cc4-4996-a9e9-814f64ed7d1a'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 140, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('94c7ffd4-9cc6-4fce-a240-ef4a64111559'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_COLLABORAZIONE_PARTNER', 'La collaborazione dei partner è soddisfacente', NULL, 'BOOLEAN', 'NO', 60, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('734dd43e-eb99-47ad-9c02-a18bb96ef30b'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_CORRISP_OBIETTIVI', 'Il progetto si sta realizzando in linea con gli obiettivi posti', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli obiettivi indicati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('a957a8ac-ab14-4c6a-a893-641db5931cfb'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_CRITICITA', 'Sono state riscontrate criticità', NULL, 'BOOLEAN', 'NO', 90, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e992abfd-b958-483b-93de-5922d85eaa9c'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_INDICATORI_PROG_OK', 'Il progetto si sta realizzando in linea con gli indicatori specificati in candidatura', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli indicatori specificati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 130, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('1b388b02-665a-457f-8cbc-292d92cd7ac5'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_MODIFICHE_PARTENARIATO', 'Ci sono state modifiche alla composizione originaria del partenariato ', NULL, 'BOOLEAN', 'NO', 70, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c04843b0-c476-4f7f-b2c7-84e62927c49a'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_MOD_PARTENARIATO_COM_AN', 'Se sì, sono state comunicate all’AN', 'Dal report si evince che sono state fatte <b>modifiche alla composizione originaria del partenariato</b> che non sono state comunicate a questa agenzia. E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio di partenariato, se ci sono state rinunce, se questo cambio ha comportato una modifica della distribuzione del budget.', 'BOOLEAN', 'NO', 71, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('9d3dbd03-3096-42b0-b7c1-15765f257029'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_REALIZZAZ_ATT_MON_PARZ', 'La sezione relativa alle attività di monitoraggio è compilata parzialmente', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('adbcf978-4eb3-4d72-aa46-b6278cf73d26'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_REALIZZAZIONE_ATT_MON', 'La sezione relativa alle attività di monitoraggio è compilata ', '<b>La sezione relativa alle attività di monitoraggio non è compilata.</b> Si prega di riaccedere al report in BM e compilarlo in tutte le sue parti e rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 40, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('34227ddd-492c-408c-86ef-ec9d76a2dff1'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_REALIZZAZIONE_PROGETTO', 'La sezione relativa alla realizzazione del progetto è compilata ', '<b>La sezione relativa alla realizzazione del progetto non è compilata.</b> Si prega di riaccedere al report in BM e compilarlo in tutte le sue parti e rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 20, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('dcd5db45-4d31-4582-bfd5-40f779274ec0'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_REALIZZAZ_PROG_PARZIALE', 'La sezione relativa alla realizzazione del progetto è compilata parzialmente', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('64c3a5f8-6b08-42d4-9c97-b944368ef520'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_WP_OBIETTIVI_RAGGIUNTI', 'I WP si stanno realizzando in linea con quanto indicato in candidatura', 'Dal report si evince che <b>i WP e le relative attività non si stanno realizzando in linea con quanto indicato in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 110, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('ae6d6ce4-f857-4ddc-b297-eb7cadc79e75'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_WP_TARGET_AGGIORNATI', 'I target group delle attività dei WP dei risultati progettuali sono stati aggiornati in BM', '<b>I dati relativi  ai target group delle attività dei WP dei risultati progettuali non sono stati aggiornati in BM.</b> Si prega di riaccedere al report in BM e aggiornare i Work packages secondo quanto realizzato fino ad ora, quindi rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 120, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('920e4adc-5af3-497d-8786-39c49792c6af'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 141, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('6c6a107c-d885-4649-b984-f091b77f685d'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_ALTRE_ATTIVITA', 'Sono descritte le attività svolte da altre organizzazioni eventualmente coinvolte e non formalmente partner del progetto ?', NULL, 'BOOLEAN', 'NO', 60, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('cd1a6f69-4d57-425b-8e4a-5f7ede47c3cd'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 80, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('8d598fba-fd63-4ce5-adec-ff1c25c93f4d'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_ATTIVITA_MONITORAGGIO', 'Sono state svolte attività di monitoraggio?', 'Dal report si evince che <b>non sono state svolte attività di monitoraggio.</b> Si prega di riaccedere al report in BM, inserire indicazioni sulle attività di monitoraggio o le motivazioni per cui non sono state ancora effettuate e rinviare il report on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato.', 'BOOLEAN', 'NO', 50, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('35aad322-f790-42d8-a60e-a1a902c86f97'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_COLLABORAZIONE_PARTNER', 'La collaborazione dei partner è soddisfacente', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('de8a4ce1-eb10-45fa-a720-92686fb33ee9'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_CORRISP_OBIETTIVI', 'Il progetto si sta realizzando in linea con gli obiettivi posti', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli obiettivi indicati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('07d010c4-6106-46c8-8606-5e3cb7f37052'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_CRITICITA', 'Sono state riscontrate criticità', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('6ad1c361-b1d0-4900-869c-baf49d18dfdb'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_MODIFICHE_PARTENARIATO', 'Ci sono state modifiche alla composizione originaria del partenariato ', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('204a41a6-d535-4d98-b146-92d30f64e1bd'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_MOD_PARTENARIATO_COM_AN', 'Se sì, sono state comunicate all’AN', 'Dal report si evince che sono state fatte <b>modifiche alla composizione originaria del partenariato</b> che non sono state comunicate a questa agenzia. E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio di partenariato, se ci sono state rinunce, se questo cambio ha comportato una modifica della distribuzione del budget.', 'BOOLEAN', 'NO', 41, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('b417bda3-6110-4a52-b190-af7efbfd614c'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_WP_AGGIORNATI', 'Nel BM i WP (descrizione WP, date attività, ecc.) sono aggiornati', '<b>I dati relativi ai WP (descrizione, date attività, ecc.) non sono stati aggiornati in BM.</b> Si prega di riaccedere al report in BM e aggiornare i Work packages secondo quanto realizzato fino ad ora, quindi rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 70, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('abdc2730-06e2-4881-ad6a-9b8c9ad63ea6'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 81, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('225b2284-21d9-4dd3-ba24-71733e102835'::uuid, '4516e7a8-362a-4d7c-9a0f-824a37656a0f'::uuid, 'RIP_ACC_PRG_CHK_NOTE_CHECKLIST', 'Note da allegare alla checklist', NULL, 'TEXT', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-05-20 12:23:31.007', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('ee73971d-a051-4ec6-af7a-d7f701c8066f'::uuid, 'ac4426c4-4ada-43db-89fe-db1ace7b86f5'::uuid, 'RIP_PER_CHK_NOTE_CHECKLIST', 'Note da allegare alla checklist', NULL, 'TEXT', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('801081f5-4cda-447e-b4f1-43a3c5586221'::uuid, 'ac4426c4-4ada-43db-89fe-db1ace7b86f5'::uuid, 'RIP_PER_CHK_NOTE_RICHIESTA_INTEGRAZIONE', 'Note da allegare alla richiesta integrazione', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('93125426-07c1-41d4-8698-58cdfd788c84'::uuid, 'f8d1ac50-cae0-4f61-b0ad-352fdd89ba43'::uuid, 'RIP_PER_CHK_REPORT_ASSENTE_FL_REPORT_ASSENTE', 'Il Periodic Report non è stato inviato', 'Il Periodic Report non è stato inviato', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('ad67f105-7c8d-45be-a34a-d86b53446f03'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, 'RIP_PER_KA220_CHK_GIUDIZIO_NOTE', 'Note', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-15 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('4ad86b16-d793-451a-ac9c-b184df924157'::uuid, '98b85833-a03b-45c6-885e-6ccd1ec89e70'::uuid, 'RIP_PRO_CHK_ESITO_NOTE_INTERNE', 'Note interne', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:33:49.291', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('87527eb8-c8cc-4395-82ba-536f75ee0de4'::uuid, '98b85833-a03b-45c6-885e-6ccd1ec89e70'::uuid, 'RIP_PRO_CHK_ESITO_VALORE', 'Esito', NULL, 'SELECT_QUERY', 'NO', 10, 'SELECT * FROM ( VALUES (''DV'', ''Da valutare''), (''POS'', ''Valutazione positiva''), (''NEG'', ''Valutazione negativa'') ) AS t(value, label);', NULL, 'DV', NULL, NULL, 'YES', '2026-04-24 17:33:49.291', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e4989dc7-fd66-4ff9-b60d-f5776a64c42a'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_CORRISP_RAP_LEG', 'Il Rappresentante legale corrisponde a quello indicato nel PMM ', '<b>Il rappresentante legale non corrisponde a quello indicato nel PMM</b>', 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('94233163-dea8-43a0-921d-38868bbde09d'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_DOH', 'È stata allegata la Dichiarazione d’Onore', '<b>La Dichiarazione d’onore non è stata allegata:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 20, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d3161e9a-1c75-4351-be33-47da462d823e'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_DOH_FIRMA', 'La Dichiarazione d’Onore è stata firmata dal RL', '<b>Nella Dichiarazione d’onore manca la firma del Rappresentante Legale:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 21, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('09a4abfd-33e2-40cb-be29-78d87592f0f7'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_DOH_FIRMA_COERENTE', 'La Dichiarazione d’onore inviata è stata firmata dal RL risultante nella nostra banca dati', '<b>La Dichiarazione d’onore inviata non è stata firmata dal Rappresentante Legale risultante nella nostra banca dati {{NOME_COGNOME_RL}} ma da altra persona.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una si prega di predisporre dichiarazione, firmata dal Legale Rappresentante, in cui indicate che il firmatario della Dichiarazione d’Onore del report è il nuovo Rappresentante Legale; in caso di persona delegata alla firma in sostituzione del Rappresentante Legale occorre allegare alla candidatura il relativo Decreto di Nomina.', 'BOOLEAN', 'NO', 25, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('a19f416f-43b6-4d3b-abe3-b6419b2c2549'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_DOH_FIRMA_VALIDA', 'La firma digitale della Dichiarazione d’Onore è valida', '<b>La firma digitale della Dichiarazione d’onore non è valida:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 22, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('5d99ff79-9823-472f-b88c-081b195c728f'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_DOH_PROGETTO_COERENTE', 'Il codice progetto della Dichiarazione d’onore corrisponde al codice progetto', '<b>Il codice progetto della Dichiarazione d’onore non corrisponde al codice progetto:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 24, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('430fde6d-6f36-42ce-9f86-8721dd619221'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_DOH_PROGETTO_LEGGIBILE', 'Il codice di progetto della Dichiarazione d’onore è leggibile', '<b>Il codice di progetto della Dichiarazione d’onore è illeggibile:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 23, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e3324501-bc86-4e7c-af89-0eaf8c11817d'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_REPORT_COMPLETO', 'Il Progress Report è completo in tutte le sue parti', '<b>Il progress report non è completo in tutte le sue parti.</b> Si prega di riaccedere al report in BM e compilarlo in tutte le sue parti e rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('6b5da912-c34b-4b3b-bb63-c71d1a8f3885'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'RIP_PRO_CHK_GIUDIZIO_DETTAGLIO', 'Dettaglio', NULL, 'TEXT', 'NO', 15, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-10-11 09:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 1000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('47aadfdc-3d69-4e71-b709-580aeb8b18bc'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'RIP_PRO_CHK_GIUDIZIO_VALORE', 'Giudizio', NULL, 'SELECT_QUERY', 'NO', 10, 'SELECT g.cd_giudizio AS value,
       g.db_label    AS label
FROM eplusop.ops_prg_rip_giudizio g
ORDER BY g.db_ordinamento;', NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('05abf254-f2ee-450d-bbcf-97ba0410c861'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_ALTRE_ATTIVITA', 'Sono descritte le attività svolte da altre organizzazioni eventualmente coinvolte e non formalmente partner del progetto?', NULL, 'BOOLEAN', 'NO', 60, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('94decee0-8766-44de-b93e-591589d139fe'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 80, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('385d9e74-5b53-4b68-9e29-dc9ba108744f'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_ATTIVITA_MONITORAGGIO', 'Sono state svolte attività di monitoraggio?', 'Dal report si evince che <b>non sono state svolte attività di monitoraggio.</b> Si prega di riaccedere al report in BM, inserire indicazioni sulle attività di monitoraggio o le motivazioni per cui non sono state ancora effettuate e rinviare il report on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato.', 'BOOLEAN', 'NO', 50, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('83824d79-fa04-4a50-a4f3-a0892323acc6'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_COLLABORAZIONE_PARTNER', 'La collaborazione dei partner è soddisfacente', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('82c39e26-6763-49df-bcda-3d96bb469df7'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_CORRISP_OBIETTIVI', 'Il progetto si sta realizzando in linea con gli obiettivi posti', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli obiettivi indicati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('6ff40e47-1ff1-4de2-8fd6-03ce4fca548b'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_CRITICITA', 'Sono state riscontrate criticità', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('7b620f58-7e02-417a-b9d4-c7d80cf6c993'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_MODIFICHE_PARTENARIATO', 'Ci sono state modifiche alla composizione originaria del partenariato ', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('839d83af-115c-476a-9fd2-4af5d2460bb9'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_MOD_PARTENARIATO_COM_AN', 'Se sì, sono state comunicate all’AN', 'Dal report si evince che sono state fatte <b>modifiche alla composizione originaria del partenariato</b> che non sono state comunicate a questa agenzia. E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio di partenariato, se ci sono state rinunce, se questo cambio ha comportato una modifica della distribuzione del budget.', 'BOOLEAN', 'NO', 41, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('f62f03ba-d12a-4ff6-9b4a-ba432cfd274d'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_WP_AGGIORNATI', 'Nel BM i WP (descrizione WP, date attività, ecc.) sono aggiornati', '<b>I dati relativi ai WP (descrizione, date attività, ecc.) non sono stati aggiornati in BM.</b> Si prega di riaccedere al report in BM e aggiornare i Work packages secondo quanto realizzato fino ad ora, quindi rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 70, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('0ab41f4b-a701-41b7-9427-7ea139d7386f'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 81, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('5fd55b0f-9168-4be6-8abf-1ac25cf062cd'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_DESC_ELEMENTI_POSITIVI', 'Descrizione elementi particolarmente positivi', NULL, 'HIDDEN_TEXT', 'NO', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('2f9b8eb6-f2d0-49ae-9f74-1a69d520cb03'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'Sono stati riscontrati elementi particolarmente positivi', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('02fda4e4-f232-4ee3-9e56-d473174041b1'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_SITO_WEB', 'Sito web', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('68bd6901-4746-42f2-afe7-24b2366b8d35'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_URL_SITO_WEB', 'URL', NULL, 'HIDDEN_TEXT', 'NO', 60, NULL, NULL, NULL, '\b(?:https?:\/\/|www\.)\S+\b', 'L’indirizzo web inserito non è valido', 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('19df26fb-3f06-4929-9d39-da4ae1d81900'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 100, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('2c30d851-71be-4deb-a56a-2338edec024c'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_ASSOCIATED_PARTNER', 'Sono previsti associated partner', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('b17be8ed-febf-4c27-8347-d518b24642fa'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_COLLABORAZIONE_PARTNER', 'La collaborazione tra i partner è soddisfacente', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('6b7e8688-af81-401f-8fdf-5fc3519dcd75'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_CORRISP_OBIETTIVI', 'Il progetto si sta realizzando in linea con gli obiettivi posti', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli obiettivi indicati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('b74a9fdc-301c-4a7b-9fd5-f450fe067c44'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_CRITICITA', 'Sono state riscontrate criticità', NULL, 'BOOLEAN', 'NO', 90, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('9e9d1911-fbee-4cf7-811e-0e707512be38'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_DESCRIZIONE_WP', 'Sono descritti tutti i work package e le relative attività come da candidatura', 'Dal report si evince che <b>i WP e le relative attività non si stanno realizzando in linea con quanto indicato in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 50, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e9374601-1814-4f48-8110-f134608a05d7'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_MODIFICHE_PARTENARIATO', 'Ci sono state modifiche alla composizione originaria del partenariato ', NULL, 'BOOLEAN', 'NO', 80, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c0699bc1-e83b-4e1f-844b-0b7c663602f3'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_MOD_PARTENARIATO_COM_AN', 'Se sì, sono state comunicate all’AN', 'Dal report si evince che sono state fatte <b>modifiche alla composizione originaria del partenariato</b> che non sono state comunicate a questa agenzia. E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio di partenariato, se ci sono state rinunce, se questo cambio ha comportato una modifica della distribuzione del budget.', 'BOOLEAN', 'NO', 81, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c552121a-6b6b-4641-bdf7-66f6486503a3'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_MONITORAGGIO_PROGETTO', 'Il monitoraggio progettuale è in corso ed è implementato in modo soddisfacente', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('0cd3bb6b-620f-4d41-814f-2a2bf6310992'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_PROGETTI_PROMOSSI', 'I risultati progettuali sono promossi e disseminati (se applicabile)', NULL, 'BOOLEAN', 'NO', 82, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('774c02b9-f224-48d6-9c30-edde4715c9bc'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_RAGGIUNGIMENTO_INDICATORI', 'Sono presenti informazioni sul livello di raggiungimento degli indicatori', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli indicatori specificati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 70, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('7e12aac3-79d8-4e75-a782-2e59da966fd9'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_TARGET_GROUP_ATT_WP_RIS', 'Sono descritti i target group delle attività dei WP e dei risultati progettuali', '<b>I dati relativi  ai target group delle attività dei WP e dei risultati progettuali non sono stati aggiornati in BM.</b> Si prega di riaccedere al report in BM e aggiornare i Work packages secondo quanto realizzato fino ad ora, quindi rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 60, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('427df0c0-63e8-497b-a002-9471bf782581'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 101, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('f1f00d18-3acc-4a30-a98b-68bdb52bf548'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_ALTRE_ATTIVITA', 'Sono descritte le attività svolte da altre organizzazioni eventualmente coinvolte e non formalmente partner del progetto ?', NULL, 'BOOLEAN', 'NO', 60, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('241f2059-2b54-45d8-ace6-495906f6511c'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 80, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('3cfb65ba-d15c-4e16-be17-3522b16805f4'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_ATTIVITA_MONITORAGGIO', 'Sono state svolte attività di monitoraggio?', 'Dal report si evince che <b>non sono state svolte attività di monitoraggio.</b> Si prega di riaccedere al report in BM, inserire indicazioni sulle attività di monitoraggio o le motivazioni per cui non sono state ancora effettuate e rinviare il report on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato.', 'BOOLEAN', 'NO', 50, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('49a565e8-f242-4ebd-848c-1ebf2e5f1d80'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_COLLABORAZIONE_PARTNER', 'La collaborazione dei partner è soddisfacente', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('39281b60-06c8-4eb0-a434-809d829ee870'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_CORRISP_OBIETTIVI', 'Il progetto si sta realizzando in linea con gli obiettivi posti', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli obiettivi indicati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('74c033e2-4fc8-464f-975a-f3e7a2f800cd'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_CRITICITA', 'Sono state riscontrate criticità', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('5df13454-9a7b-4843-a0c2-a4dae50d823f'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_MODIFICHE_PARTENARIATO', 'Ci sono state modifiche alla composizione originaria del partenariato ', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('0ada48e2-6c9c-435b-b5b4-dc6fdb9c125c'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_MOD_PARTENARIATO_COM_AN', 'Se sì, sono state comunicate all’AN', 'Dal report si evince che sono state fatte <b>modifiche alla composizione originaria del partenariato</b> che non sono state comunicate a questa agenzia. E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio di partenariato, se ci sono state rinunce, se questo cambio ha comportato una modifica della distribuzione del budget.', 'BOOLEAN', 'NO', 41, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e1d48870-5125-4a28-a0df-1ea7080b8956'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_WP_AGGIORNATI', 'Nel BM i WP (descrizione WP, date attività, ecc.) sono aggiornati', '<b>I dati relativi ai WP (descrizione, date attività, ecc.) non sono stati aggiornati in BM.</b> Si prega di riaccedere al report in BM e aggiornare i Work packages secondo quanto realizzato fino ad ora, quindi rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 70, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('a73db055-58b9-4dbd-8723-5fb6af69558b'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 81, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('0af21939-33ca-49bc-a6fc-2d0b1a702f01'::uuid, '4c6533d3-5b43-4d2e-8882-05fb95899e66'::uuid, 'RIP_PRO_CHK_NOTE_CHECKLIST', 'Note da allegare alla checklist', NULL, 'TEXT', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('9da0d7e9-3664-4c80-b8b1-920e87624a9e'::uuid, '4c6533d3-5b43-4d2e-8882-05fb95899e66'::uuid, 'RIP_PRO_CHK_NOTE_COMUNICAZIONE_ESITO', 'Note da inserire nella comunicazione di esito', NULL, 'TEXT', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('53ee4931-cf2d-4b80-8431-80c16b120a80'::uuid, '4c6533d3-5b43-4d2e-8882-05fb95899e66'::uuid, 'RIP_PRO_CHK_NOTE_RICHIESTA_INTEGRAZIONE', 'Note da allegare alla richiesta integrazione', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('6fa07d5f-bde1-4d7f-9104-edbbba0eb9a8'::uuid, 'a4908423-68fd-4952-be53-864648278a81'::uuid, 'RIP_PRO_CHK_REPORT_ASSENTE_FL_REPORT_ASSENTE', 'Il Progress Report non è stato inviato', 'Il Progress Report non è stato inviato', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('90d14c05-e7e5-4caf-b70d-ea230dcad649'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'RIP_PRO_KA220_CHK_GIUDIZIO_NOTE', 'Note', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000) ON CONFLICT DO NOTHING;

/* CONFIGURAZIONE RULE CAMPO CHECKLIST */
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('df0d964b-787d-45da-aec5-b55938f7f7c5'::uuid, 'abdc2730-06e2-4881-ad6a-9b8c9ad63ea6'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('3ef16252-252d-4bff-b2ac-3aed0db42528'::uuid, 'abdc2730-06e2-4881-ad6a-9b8c9ad63ea6'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('ea225b2a-6939-4b16-8a1d-7e09318b4650'::uuid, '5fd55b0f-9168-4be6-8abf-1ac25cf062cd'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('0acabce1-198d-43f2-ba18-f2e5fabb798c'::uuid, '8228cc66-2893-40e2-a3f6-d35435c943cd'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('6609e5ea-8b89-47a4-b98b-356cbc78e39a'::uuid, '8228cc66-2893-40e2-a3f6-d35435c943cd'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('9b4d5372-a8e3-4ba7-aa4e-ac6a34e6a1cf'::uuid, '920e4adc-5af3-497d-8786-39c49792c6af'::uuid, 'RIP_PER_CHK_KA220_HED_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('701d67cc-61db-4488-8b23-9988aa0bb625'::uuid, '920e4adc-5af3-497d-8786-39c49792c6af'::uuid, 'RIP_PER_CHK_KA220_HED_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('fc635797-739d-4c53-b0e7-9ca0e6035cbc'::uuid, 'ce23502d-8914-499c-bcad-02ff1f946293'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('15af7475-5650-486f-8095-840d0e8ab68f'::uuid, 'd2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, 'RIP_ACC_PRG_CHK_KA220_GIUDIZIO_SITO_WEB', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('1aafc878-757e-491d-9aeb-fb3404e10a1a'::uuid, 'e7f2cf6d-6909-484c-9aa0-80159738daff'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_SITO_WEB', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('4a19501e-ffa6-4f95-8851-222ddc637cf2'::uuid, '68bd6901-4746-42f2-afe7-24b2366b8d35'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_SITO_WEB', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('4f7cc22d-79bc-4eed-bb95-14dccf87d6f2'::uuid, 'f95a8d15-b7e6-443c-b9d5-3ca2557d2ae4'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_ELEMENTI_POSITIVI', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('b946b89c-efc6-4a2a-b388-7da33345e008'::uuid, 'f95a8d15-b7e6-443c-b9d5-3ca2557d2ae4'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_ELEMENTI_POSITIVI', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('abe2595d-ebb7-4ab1-a3be-e2cdd6623013'::uuid, 'c246aaec-e366-40cd-9021-19954056a205'::uuid, 'RIP_ACC_PRG_CHK_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('dcb70dfb-65ad-4547-8b65-23f93aec2718'::uuid, 'c246aaec-e366-40cd-9021-19954056a205'::uuid, 'RIP_ACC_PRG_CHK_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('371d481a-342f-464c-bfee-41cd37d7bb03'::uuid, 'd2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_SITO_WEB', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('5b4f40f7-db64-43b0-b9ce-6270bec5a658'::uuid, 'd2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_SITO_WEB', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('373417e0-bb94-401a-b6b2-df431900a99e'::uuid, '5fd55b0f-9168-4be6-8abf-1ac25cf062cd'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('e8af9cb7-ce9e-4f32-bc28-dd40e576ac89'::uuid, 'ce23502d-8914-499c-bcad-02ff1f946293'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('f09f40ec-66ae-4a30-a3bf-78cfb99246a9'::uuid, 'd2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, 'RIP_ACC_PRG_CHK_KA220_GIUDIZIO_SITO_WEB', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('38c2f211-a2d9-4502-92ac-faec6f809784'::uuid, 'e7f2cf6d-6909-484c-9aa0-80159738daff'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_SITO_WEB', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('f9a03686-5894-4a28-83a2-391aff62db1d'::uuid, '68bd6901-4746-42f2-afe7-24b2366b8d35'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_SITO_WEB', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('0badae38-1126-4bef-8b76-229f898c3b01'::uuid, 'a73db055-58b9-4dbd-8723-5fb6af69558b'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('af942098-3e3b-414b-8853-ec683a275d83'::uuid, 'a73db055-58b9-4dbd-8723-5fb6af69558b'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('4e88b200-623c-40d7-9dfa-ec491123e102'::uuid, '0ab41f4b-a701-41b7-9427-7ea139d7386f'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('61a41c4f-559a-4289-a41a-7178b4399c0b'::uuid, '0ab41f4b-a701-41b7-9427-7ea139d7386f'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('08582827-5608-4332-80bb-1b5b0f72979b'::uuid, '920e4adc-5af3-497d-8786-39c49792c6af'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('29bb71e1-04e5-4108-a944-7eb4a26a69d3'::uuid, '427df0c0-63e8-497b-a002-9471bf782581'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('595173c6-6453-496d-946d-18f3ec86d5d3'::uuid, 'c4809799-36de-4470-b2de-11f71ed87d57'::uuid, 'RIP_PER_CHK_KA171_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('055743f5-ae1b-41c0-9d06-c9e81ee90f2f'::uuid, 'c4809799-36de-4470-b2de-11f71ed87d57'::uuid, 'RIP_PER_CHK_KA171_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

/* CONFIGURAZIONE STATO REPORT CHECKLIST */
INSERT INTO eplusop.ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES('e3d27017-d595-4ff3-8b40-9014906241f7'::uuid, 'DV', 'Da valutare', 'RIP', 10, 'NO', 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES('41cc0558-1887-4637-9a77-e2abf1049ad5'::uuid, 'VAL', 'Valutato positivamente', 'RIP', 20, 'YES', 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES('c42883f7-99ce-4a40-ac46-963243422c64'::uuid, 'RIF', 'Rifiutato', 'RIP', 20, 'YES', 'NO') ON CONFLICT DO NOTHING;

/* CONFIGURAZIONE PREGRESSO */
INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('475321c7-006f-495e-b133-201c1289c8c0'::uuid, 2022, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('05a15ba3-a37f-4826-9271-48ee08d833e7'::uuid, 2023, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('3745eab4-a602-4887-a45a-77e4594290b7'::uuid, 2024, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('6bc86116-829e-43f5-8dd0-a7527972ddbc'::uuid, 2025, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('d2002436-0a2c-419f-9240-449ebdd43037'::uuid, 2020, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('75b67620-13cc-4a06-80eb-8be54fccd4d9'::uuid, 2022, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('61a5fe15-54a4-4f7c-9fa8-2450e0f3b798'::uuid, 2023, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('e72a0400-5fa3-42d5-ae1e-ddd6551ae264'::uuid, 2024, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('87aa2c6b-415d-472d-b59a-aca193744c5c'::uuid, 2020, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('a7a67a65-13f7-413a-b71e-d41d05e11fac'::uuid, 2021, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('5701dff8-e632-4ae7-bf4c-d8b4d27a1c1d'::uuid, 2024, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('ab9ed2ab-4ba5-404e-adbb-15edfee8032f'::uuid, 2025, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('56269d24-41e0-4759-bd42-839cccfd1a5a'::uuid, 2024, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('04da2583-bb55-47a6-a4bc-d35b2bcb6512'::uuid, 2025, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('5b79ce0f-c81e-44f6-ad81-0b5f2d931ede'::uuid, 2024, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('171d543b-8f46-4338-82f9-50f0386679c9'::uuid, 2025, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('28df1860-4d6f-407f-bac0-fab190f4e9b0'::uuid, 2024, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '0f015950-2ac8-4a61-a1a3-5a6690fe4818'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('175ef256-09d7-4b24-942c-cad68996b405'::uuid, 2025, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '0f015950-2ac8-4a61-a1a3-5a6690fe4818'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('59015e78-cb84-4a39-a7c0-49dfca982581'::uuid, 2024, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('67f9babe-292c-4eab-9327-e4d8c62070f6'::uuid, 2025, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('a9e490d2-2c63-41ea-a26a-8c4dda271f95'::uuid, 2025, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('4c7bc2bc-e3c5-489e-aeb8-2726dece15d1'::uuid, 2024, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('734f8c61-106c-4ab1-b48a-ccd4377bc9e6'::uuid, 2025, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('41523bb8-9f59-41f3-8de6-18b4b36cf4f6'::uuid, 2024, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('396642da-733f-47c9-a1c4-5af7d16158f2'::uuid, 2021, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('2f4911ac-83bf-424a-b547-b6973bf5be45'::uuid, 2025, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL) ON CONFLICT DO NOTHING;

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
