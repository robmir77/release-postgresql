INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('aa4e9e6c-119d-4340-bf4f-e77d867c5754'::uuid, 'FN_ADMIN_IMPORT_VAR_EME_KA121_ACCESS', 'Funzione FE import variazioni interim amendment KA 121', 'd4ffed60-b672-4347-ae30-4d49a8e0a6f5'::uuid);
/* LUCA ESEGUITO NELLO SCRIPT N. 2 */
/*INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('1a881937-a048-4a23-8b44-a03a6ab8be31'::uuid, 'FN_ADMIN_IMPORT_VAR_EME_KA121_FULL_ACCESS', 'Funzione BE import variazioni interim amendment KA 121', 'd4ffed60-b672-4347-ae30-4d49a8e0a6f5'::uuid);*/


INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('aa4e9e6c-119d-4340-bf4f-e77d867c5754'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e017'::uuid);
INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('1a881937-a048-4a23-8b44-a03a6ab8be31'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e017'::uuid);


INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('d7b0e06d-cd00-4ce5-bc80-665ef018deac'::uuid, 'amministrazione/caricamento-dati-variazioniKa121', 'FRONTEND', 'YES', 'aa4e9e6c-119d-4340-bf4f-e77d867c5754'::uuid, 'NO', NULL, 'NO');
/* LUCA ESEGUITO NELLO SCRIPT N. 2 */
/*INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('d412d40e-42cf-44af-96b1-529c13a39ee4'::uuid, '/api/emendamenti/variazioni/importExcelInterimAmendmentKa121', 'BACKEND', 'NO', '1a881937-a048-4a23-8b44-a03a6ab8be31'::uuid, 'NO', NULL, 'NO');*/


INSERT INTO eplusop.rol_mtd_pfl_menu_items
(id, dl_item, id_function, id_parent, db_icon, fl_visible, pt_help, in_order)
VALUES('525763be-ab81-4844-91dd-594232a5a9dc'::uuid, 'Import interim amendment KA 121', 'aa4e9e6c-119d-4340-bf4f-e77d867c5754'::uuid, '2a069ca5-04e0-4989-86f2-df75d1a27207'::uuid, 'upload_file', 'YES', 'MANUALI', 10);