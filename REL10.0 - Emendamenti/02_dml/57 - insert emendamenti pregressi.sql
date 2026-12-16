INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('92de95a7-f86f-4e19-bec6-4dc7c155bab3'::uuid, '/api/emendamenti/aggiornaEmendamentiFirmati', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', '', 'NO');

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('254ffc76-e281-4199-8f36-3c1169176884'::uuid, '/api/emendamenti/aggiornaEmendamentiFirmati/status', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', '', 'NO');

/* LUCA NON ESEGUITE PRESENTI IN TU */
/*INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('1a881937-a048-4a23-8b44-a03a6ab8be31'::uuid, 'FN_ADMIN_IMPORT_VAR_EME_KA121_FULL_ACCESS', 'Funzione BE import variazioni interim amendment KA 121', 'd4ffed60-b672-4347-ae30-4d49a8e0a6f5'::uuid);
INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('aa4e9e6c-119d-4340-bf4f-e77d867c5754'::uuid, 'FN_ADMIN_IMPORT_VAR_EME_KA121_ACCESS', 'Funzione FE import variazioni interim amendment KA 121', 'd4ffed60-b672-4347-ae30-4d49a8e0a6f5'::uuid);*/
INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('7e8785df-d106-4c45-a4ef-41e086c87e59'::uuid, 'FN_ADMIN_IMPORT_EME_PREGRESSI_FULL_ACCESS', 'Funzione BE import emendamenti pregressi', 'd4ffed60-b672-4347-ae30-4d49a8e0a6f5'::uuid);
INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('7f72eb6a-8859-4f5c-a652-0bd103e82618'::uuid, 'FN_ADMIN_IMPORT_EME_PREGRESSI_ACCESS', 'Funzione FE import emendamenti pregressi', 'd4ffed60-b672-4347-ae30-4d49a8e0a6f5'::uuid);

/* LUCA NON ESEGUITE PRESENTI IN TU */
/*INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('aa4e9e6c-119d-4340-bf4f-e77d867c5754'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e017'::uuid);
INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('1a881937-a048-4a23-8b44-a03a6ab8be31'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e017'::uuid);*/
INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('7f72eb6a-8859-4f5c-a652-0bd103e82618'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e017'::uuid);
INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('7e8785df-d106-4c45-a4ef-41e086c87e59'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e017'::uuid);

/* LUCA NON ESEGUITE PRESENTI IN TU */
/*INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('d7b0e06d-cd00-4ce5-bc80-665ef018deac'::uuid, 'amministrazione/caricamento-dati-variazioniKa121', 'FRONTEND', 'YES', 'aa4e9e6c-119d-4340-bf4f-e77d867c5754'::uuid, 'NO', NULL, 'NO');*/
INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('0486ab59-b3ea-4ae0-bbcf-9d3099b8db50'::uuid, 'amministrazione/import-emendamenti-pregressi', 'FRONTEND', 'YES', '7f72eb6a-8859-4f5c-a652-0bd103e82618'::uuid, 'NO', NULL, 'NO');
INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('9e09a587-8d0f-43fa-bc9c-0a4b2f0f44b0'::uuid, '/api/emendamenti/import/emendamentiPregressi', 'BACKEND', 'NO', '7e8785df-d106-4c45-a4ef-41e086c87e59'::uuid, 'NO', NULL, 'NO');
INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('295a6fea-7a19-4bbb-89ba-834c067b4b7d'::uuid, '/api/emendamenti/import/emendamentiPregressi/status', 'BACKEND', 'NO', '7e8785df-d106-4c45-a4ef-41e086c87e59'::uuid, 'NO', 'Verifica stato import emendamenti pregressi', 'NO');
/* LUCA NON ESEGUITE PRESENTI IN TU */
/*INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('d412d40e-42cf-44af-96b1-529c13a39ee4'::uuid, '/api/emendamenti/variazioni/importExcelInterimAmendmentKa121', 'BACKEND', 'NO', '1a881937-a048-4a23-8b44-a03a6ab8be31'::uuid, 'NO', NULL, 'NO');
INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('e63f685e-5964-4d41-9c87-7659140ee067'::uuid, '/api/emendamenti/variazioni/importExcelInterimAmendmentKa121/status', 'BACKEND', 'NO', '1a881937-a048-4a23-8b44-a03a6ab8be31'::uuid, 'NO', 'Verifica stato import file excel variazioni ka 121', 'NO');*/

INSERT INTO eplusop.apl_mtd_doc_path_sharepoint
(id, id_unsr, pt_path, db_path, id_settore)
VALUES('1c7f506d-d98a-4792-af36-8b1c935af52a'::uuid, NULL, '/ERASMUS/EMENDAMENTI/IMPORTATI', 'Path emendamenti importati', NULL);

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning)
VALUES('1cde0f71-649f-4777-a339-6b2d0753ede0'::uuid, 'EME_IMPORTATO', 'EME - Emendamento Importato', 'Emendamento importato da URBI', 'NO', 'NO', 'YES', 'YES', 'YES', 0, 'NO', NULL, NULL);

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('6b9b436e-0f3d-4606-b97b-b12277194d2e'::uuid, '1c7f506d-d98a-4792-af36-8b1c935af52a'::uuid, '1cde0f71-649f-4777-a339-6b2d0753ede0'::uuid);

INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato)
VALUES('153947b7-d211-4412-8c68-c1e28c952822'::uuid, 'IMPORTATO', 'Importato da URBI', 'EMENDAMENTO', 'NO', 'NO', 'YES', 'NO', 'NESSUNA', '1cde0f71-649f-4777-a339-6b2d0753ede0'::uuid, NULL, NULL, 400, 'NO', NULL);

INSERT INTO eplusop.rol_mtd_pfl_menu_items
(id, dl_item, id_function, id_parent, db_icon, fl_visible, pt_help, in_order)
VALUES('c7538c15-aeba-4c2f-9831-a0c678cf18f5'::uuid, 'Import emendamenti pregressi', '7f72eb6a-8859-4f5c-a652-0bd103e82618'::uuid, '2a069ca5-04e0-4989-86f2-df75d1a27207'::uuid, 'cloud_download', 'YES', 'MANUALI', 11);
