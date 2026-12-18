-- SICUREZZA E NAVIGAZIONE - CONFIGURAZIONI REPORT
-- Sorgenti REL11: funzioni, associazioni funzioni/ruoli, menu e rotte.
-- Sono inclusi solo gli INSERT, resi ripetibili con ON CONFLICT DO NOTHING.

/* PREREQUISITO: macroarea referenziata dalle funzioni Report Intermedi.
   Ripetuto anche nel modulo condiviso; qui viene anticipato per rispettare la FK. */
INSERT INTO eplusop.rol_mtd_pfl_macroareas
(id, cd_macroarea, db_macroarea)
VALUES('92e0cb5b-36bc-4095-ada6-1c81a9806580'::uuid, 'MA_RPT_INTERMEDI', 'Report Intermedi')
ON CONFLICT DO NOTHING;

/* FUNCTIONS */
INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'FN_RPT_INTERMEDI_FULL_ACCESS', 'Funzione di accesso BE ai report Intermedi', '92e0cb5b-36bc-4095-ada6-1c81a9806580'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('dc219d29-c30b-4840-bf69-986d08baf6ee'::uuid, 'FN_RPT_INTERMEDI_ACCESS', 'Funzione di accesso FE ai report Intermedi', '92e0cb5b-36bc-4095-ada6-1c81a9806580'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('ead87c42-059d-4b13-82a1-882c7abf2536'::uuid, 'FN_RPT_INTERMEDI_ACCESS_VIEW', 'Funzione di accesso FE a report Intermedio', '92e0cb5b-36bc-4095-ada6-1c81a9806580'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('9ad68e6e-201d-4f1c-ab73-8102122143e4'::uuid, 'FN_RPT_INTERMEDI_ACCESS_EDIT', 'Funzione di modifica FE report Intermedio', '92e0cb5b-36bc-4095-ada6-1c81a9806580'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('3e4d56fc-9124-452a-acf6-0e4b4bccba3c'::uuid, 'FN_RPT_INTERMEDI_COMMON_ACCESS', 'Funzione di accesso BE ai report Intermedi (common)', '92e0cb5b-36bc-4095-ada6-1c81a9806580'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('7d8e9efd-31ff-4b3a-9e08-d7b2bd09d867'::uuid, 'FN_ADMIN_RIP_CONFERIMENTO_REPORT_ACCESS', 'Funzione FE per la configurazione del conferimento dei report intermedi', 'd4ffed60-b672-4347-ae30-4d49a8e0a6f5'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('ddb9dd8a-2da5-4801-9407-866c6725ca88'::uuid, 'FN_ADMIN_RIP_CONFERIMENTO_REPORT_FULL_ACCESS', 'Funzione BE per la configurazione del conferimento dei report intermedi', 'd4ffed60-b672-4347-ae30-4d49a8e0a6f5'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('49fcdc3d-6440-4518-bb72-5be383c8bdfd'::uuid, 'FN_RPT_INTERMEDI_FILTRO_TIPOLOGIA_RICHIESTE', 'Funzione per la selezione delle Tipologie della macroarea associata', '92e0cb5b-36bc-4095-ada6-1c81a9806580'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('919fb063-3730-4fc8-8f79-fea3dfeef1a6'::uuid, 'FN_RPT_INTERMEDI_UPLOAD_GEST_RICHIESTE', 'Funzione di accesso BE per allegare il file di risposta ad una richiesta', '92e0cb5b-36bc-4095-ada6-1c81a9806580'::uuid) ON CONFLICT DO NOTHING;

/* FUNZIONI RUOLI */
INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('ddb9dd8a-2da5-4801-9407-866c6725ca88'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e017'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('7d8e9efd-31ff-4b3a-9e08-d7b2bd09d867'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e017'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('3e4d56fc-9124-452a-acf6-0e4b4bccba3c'::uuid, 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('3e4d56fc-9124-452a-acf6-0e4b4bccba3c'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e017'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('dc219d29-c30b-4840-bf69-986d08baf6ee'::uuid, 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('ead87c42-059d-4b13-82a1-882c7abf2536'::uuid, 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('9ad68e6e-201d-4f1c-ab73-8102122143e4'::uuid, 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('49fcdc3d-6440-4518-bb72-5be383c8bdfd'::uuid, 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('919fb063-3730-4fc8-8f79-fea3dfeef1a6'::uuid, 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('919fb063-3730-4fc8-8f79-fea3dfeef1a6'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e008'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('919fb063-3730-4fc8-8f79-fea3dfeef1a6'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e009'::uuid) ON CONFLICT DO NOTHING;

/* MENU' */
INSERT INTO eplusop.rol_mtd_pfl_menu_items
(id, dl_item, id_function, id_parent, db_icon, fl_visible, pt_help, in_order)
VALUES('50a68185-7ae1-437a-81af-9a71f2cfaddb'::uuid, 'Configurazione report intermedi', '7d8e9efd-31ff-4b3a-9e08-d7b2bd09d867'::uuid, '2a069ca5-04e0-4989-86f2-df75d1a27207'::uuid, 'list_alt', 'YES', 'MANUALI', 12) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_menu_items
(id, dl_item, id_function, id_parent, db_icon, fl_visible, pt_help, in_order)
VALUES('50cc06f4-928b-4930-8b3c-4819f4150bbe'::uuid, 'Report Intermedi', 'dc219d29-c30b-4840-bf69-986d08baf6ee'::uuid, 'dfeda83b-d61e-4c9a-a88d-a3b13d4a6449'::uuid, 'fact_check', 'YES', 'MANUALI', 11) ON CONFLICT DO NOTHING;

/* MENU' EMENDAMENTI / VARIAZIONI - CREA, ESAMINA, CREA_AN */

-- CREA (Officer AN) ed ESAMINA (Referente): inserimento/aggiornamento completo.
INSERT INTO eplusop.rol_mtd_pfl_menu_items
(id, dl_item, id_function, id_parent, db_icon, fl_visible, pt_help, in_order)
VALUES
('d4c85c09-28fd-427d-924b-a97dfa770b9c'::uuid, 'Emendamenti/Variazioni', '162b9551-0759-4380-a405-37b8294d41c4'::uuid, 'dfeda83b-d61e-4c9a-a88d-a3b13d4a6449'::uuid, 'note_alt', 'YES', 'MANUALI', 9)
ON CONFLICT (id) DO UPDATE SET dl_item=EXCLUDED.dl_item, id_function=EXCLUDED.id_function, id_parent=EXCLUDED.id_parent, db_icon=EXCLUDED.db_icon, fl_visible=EXCLUDED.fl_visible, pt_help=EXCLUDED.pt_help, in_order=EXCLUDED.in_order;

INSERT INTO eplusop.rol_mtd_pfl_menu_items
(id, dl_item, id_function, id_parent, db_icon, fl_visible, pt_help, in_order)
VALUES
('66f0876e-8271-44d4-85de-79ff27d9d2a1'::uuid, 'Emendamenti/Variazioni', '8862b1b0-8933-4d73-8ee0-7d9278683329'::uuid, 'dfeda83b-d61e-4c9a-a88d-a3b13d4a6449'::uuid, 'note_alt', 'YES', 'MANUALI', 9)
ON CONFLICT (id) DO UPDATE SET dl_item=EXCLUDED.dl_item, id_function=EXCLUDED.id_function, id_parent=EXCLUDED.id_parent, db_icon=EXCLUDED.db_icon, fl_visible=EXCLUDED.fl_visible, pt_help=EXCLUDED.pt_help, in_order=EXCLUDED.in_order;

-- CREA_AN (Admin Indire): inserimento/aggiornamento completo.
INSERT INTO eplusop.rol_mtd_pfl_menu_items
(id, dl_item, id_function, id_parent, db_icon, fl_visible, pt_help, in_order)
VALUES('ac68d235-a185-450f-8846-8a3c57c322c4'::uuid, 'Emendamenti/Variazioni', 'c1090b24-35fd-477f-8245-962d1acfb05b'::uuid, 'dfeda83b-d61e-4c9a-a88d-a3b13d4a6449'::uuid, 'note_alt', 'YES', 'MANUALI', 10)
ON CONFLICT (id) DO UPDATE SET dl_item=EXCLUDED.dl_item, id_function=EXCLUDED.id_function, id_parent=EXCLUDED.id_parent, db_icon=EXCLUDED.db_icon, fl_visible=EXCLUDED.fl_visible, pt_help=EXCLUDED.pt_help, in_order=EXCLUDED.in_order;

/* ROTTE */
INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('4353a886-43b3-44af-a473-45d016511338'::uuid, 'fpa/report-intermedi/elenco', 'FRONTEND', 'YES', 'dc219d29-c30b-4840-bf69-986d08baf6ee'::uuid, 'NO', 'FE report intermedi - elenco', 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('de7c8165-a0f0-4a22-8102-dc9fd1821326'::uuid, 'fpa/report-intermedi/report/view', 'FRONTEND', 'NO', 'ead87c42-059d-4b13-82a1-882c7abf2536'::uuid, 'NO', 'FE report intermedi - edit report', 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('67461e0a-e688-4e82-b090-d78d88071ea0'::uuid, 'fpa/report-intermedi/report/edit', 'FRONTEND', 'NO', '9ad68e6e-201d-4f1c-ab73-8102122143e4'::uuid, 'NO', 'FE report intermedi - dettaglio', 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('add2c36e-ae11-4ddc-994e-2f30fa699e62'::uuid, '/api/report-intermedi/fasceDurataProgetto', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('4881974c-1995-4a5e-83a3-2571f7077dd4'::uuid, '/api/report-intermedi/getAllNaturaGiuridica', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('aba15f98-4ac8-4b19-867f-990b47e32261'::uuid, '/api/report-intermedi/getAllEsitoValutazioneReport', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('0a158aab-4b13-4e59-b156-2d047164931c'::uuid, '/api/report-intermedi/getAllStatiPMM', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('13d35965-57d7-4193-9f2f-6836d7eaee4e'::uuid, '/api/report-intermedi/getAllStatiReport', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('ea7f67a7-9204-439e-85e5-92b9ee0458ad'::uuid, '/api/report-intermedi/report/find', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('881f14c5-c0d0-4eed-8b8e-024cb0a5f43d'::uuid, '/api/report-intermedi/getAllStatiWP', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('0c50cdd8-9e08-4b97-a745-b0187b2280fa'::uuid, '/api/report-intermedi/report/valutazione/get', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('2d9a8569-8d15-43ae-aa0a-7fa0ee6b4771'::uuid, '/api/report-intermedi/getConfProjectCallYear', 'BACKEND', 'NO', '3e4d56fc-9124-452a-acf6-0e4b4bccba3c'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('97c95968-cda7-482b-8423-1f9db558b587'::uuid, '/api/report-intermedi/getConfProjectRounds', 'BACKEND', 'NO', '3e4d56fc-9124-452a-acf6-0e4b4bccba3c'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('78b61f0b-fd33-4aa2-afbd-c104797fc5ee'::uuid, '/api/report-intermedi/getAllTipoReport', 'BACKEND', 'NO', '3e4d56fc-9124-452a-acf6-0e4b4bccba3c'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('2b1d349a-a1b7-4db2-9aad-edf64d625deb'::uuid, '/api/report-intermedi/report/attachments/pmm/verificaPresenza/*', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('acf32e9e-0acd-4cda-a9b4-985ad055bc76'::uuid, '/api/report-intermedi/report/attachments/pmm/acquisisci', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('e016bc58-4bf0-4a73-8981-9f75eaf6b1ad'::uuid, '/api/report-intermedi/report/attachments/upload', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('2e47b8dc-ad4f-4729-a233-6964583a6a20'::uuid, '/api/report-intermedi/report/attachments/download/*', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('0e7fed3d-8911-41c6-b3c8-db5bfb35d220'::uuid, '/api/report-intermedi/report/attachments/pmm/download', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('78b6aa75-9007-050c-7950-f295c1634ad1'::uuid, '/api/report-intermedi/report/richieste-integrazione/insert/*', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('ecaeb1d1-2e58-9a45-984d-c267e2582f96'::uuid, '/api/report-intermedi/report/richieste-integrazione/tipo/*', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('5d62be61-97c0-3295-57a3-0606dbc3c74c'::uuid, '/api/report-intermedi/report/richieste-integrazione/get/*', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('c58d1fca-25b6-5bd9-428a-598bbad0e56f'::uuid, '/api/report-intermedi/report/richieste-integrazione/anteprima/*', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('31704135-81e4-9c3c-013d-ed7fc6ded2fc'::uuid, '/api/report-intermedi/report/richieste-integrazione/download/*', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('7b71fbb2-3a25-4a46-9c7d-28779b33676e'::uuid, '/api/report-intermedi/report/attachments/elimina/*', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('27c021f6-db68-5de5-8f1a-9a00d54ce30a'::uuid, '/api/report-intermedi/report/richieste-integrazione/allTipoRichieste/*', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('654fe7b8-93ec-407f-b46a-871aae72278c'::uuid, '/api/report-intermedi/report/valutazione/campi/evaluate', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('7cb724ea-0363-4ffa-a4a8-7b816811aa2e'::uuid, '/api/report-intermedi/report/valutazione/save', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('d3669075-0326-4084-8eca-077042d046ad'::uuid, '/api/report-intermedi/report/valutazione/validate', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('d045dbbd-555e-472a-8a9b-bef19913b698'::uuid, 'amministrazione/rip-conf-conferimento', 'FRONTEND', 'YES', '7d8e9efd-31ff-4b3a-9e08-d7b2bd09d867'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('4a629ba6-883a-492b-bf87-48d518f4ffb3'::uuid, '/api/report-intermedi/getConfProjectKAs', 'BACKEND', 'NO', '3e4d56fc-9124-452a-acf6-0e4b4bccba3c'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('be2abfa6-8ccb-4791-a1ef-b96b9e655fef'::uuid, '/api/report-intermedi/getConfProjectSettoriUtente', 'BACKEND', 'NO', '3e4d56fc-9124-452a-acf6-0e4b4bccba3c'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('fc60031f-834f-e42d-bd28-c9abe62ae31f'::uuid, '/api/report-intermedi/report/chiusuraEsitoMassiva', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('2cb7cc92-3f99-4505-a741-6e88cd67d47e'::uuid, '/api/report-intermedi/report/download/checklist/*', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('db65ba7c-17f4-406a-8589-5f278d840933'::uuid, '/api/report-intermedi/conferimento/find', 'BACKEND', 'NO', 'ddb9dd8a-2da5-4801-9407-866c6725ca88'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('07474bcc-dadd-4f79-b767-12e409f26ee7'::uuid, '/api/report-intermedi/report/download/richiesta-integrazione/*', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('2dc94c84-ff91-411a-9fa6-0d8ae15200e9'::uuid, '/api/report-intermedi/conferimento/insert', 'BACKEND', 'NO', 'ddb9dd8a-2da5-4801-9407-866c6725ca88'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('1bc3fa30-db03-46ab-a565-12c8e0a59ec5'::uuid, '/api/report-intermedi/conferimento/update', 'BACKEND', 'NO', 'ddb9dd8a-2da5-4801-9407-866c6725ca88'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('7d4923fe-137b-4d90-94f9-3319f88a4877'::uuid, '/api/report-intermedi/conferimento/delete/*', 'BACKEND', 'NO', 'ddb9dd8a-2da5-4801-9407-866c6725ca88'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('3fce7573-3c4e-447c-ac66-b79a24e8c38b'::uuid, '/api/report-intermedi/report/distinta/genera', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('c60595af-ec40-454e-ab68-bce3d7a5dc3c'::uuid, '/api/report-intermedi/report/distinta/rimuovi/progetto/*', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('6c2eb9cf-3505-4252-9ea2-f7db9c349208'::uuid, '/api/report-intermedi/report/impostaStatoReportDaValutare/*', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('4408c23d-1ef0-4c23-a5d2-a98c164dfcc2'::uuid, '/api/report-intermedi/request_attachments/uploadRichiesta', 'BACKEND', 'NO', '919fb063-3730-4fc8-8f79-fea3dfeef1a6'::uuid, 'NO', 'Upload file allegati richiesta integrazione per report intermedi', 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('e492243f-8ab9-4054-963b-710b70bd5a68'::uuid, '/api/report-intermedi/getAllProjectCallYear', 'BACKEND', 'NO', '3e4d56fc-9124-452a-acf6-0e4b4bccba3c'::uuid, 'NO', 'Recupera l''elenco anni di tutti i progetti', 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('35025753-3f8a-40cf-9a47-5d7291260387'::uuid, '/api/report-intermedi/getAllProjectRounds', 'BACKEND', 'NO', '3e4d56fc-9124-452a-acf6-0e4b4bccba3c'::uuid, 'NO', 'Recupera l''elenco di tutti i possibili round progetto', 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('d8a6bd73-70bf-4a8d-84ce-01b96b60d8b4'::uuid, '/api/dossier-progetti/report-intermedi/elenco/valutazione/get/*', 'BACKEND', 'NO', 'a801e655-52c1-42cd-af2c-0150a172bac7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('7785d92d-4194-4899-92f4-8d893700bad4'::uuid, '/api/report-intermedi/report/exportElenco', 'BACKEND', 'NO', '3e4d56fc-9124-452a-acf6-0e4b4bccba3c'::uuid, 'NO', 'Genera l''elenco in formato excel dei report filtrati', 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('acd7e23a-61b8-40c8-8090-08c7f4029167'::uuid, '/api/report-intermedi/download/distinta/*', 'BACKEND', 'NO', 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

/* ROTTE ACCORDO DISMESSO */
INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('8019a33e-20f3-4725-8da7-9068d6365a06'::uuid, '/api/contrattualizzazione/accordo/dismettiAccordoPerCambioConsorzio', 'BACKEND', 'NO', '360e0ab7-c853-4355-a647-8ffacc1f3e0d'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('dacb2d8c-1a25-4c7c-9a1e-1827efe3dd11'::uuid, '/api/contrattualizzazione/accordo/riassegnaModelloPerAccordoDismessoPerCambioConsorzio', 'BACKEND', 'NO', '360e0ab7-c853-4355-a647-8ffacc1f3e0d'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;
