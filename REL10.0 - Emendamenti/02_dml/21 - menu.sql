INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('c1090b24-35fd-477f-8245-962d1acfb05b'::uuid, 'FN_EMENDAMENTI_CREA_AN', 'Funzione di accesso FE alle richieste di vriazioni per ruolo AN', 'd4ffed60-b672-4347-ae30-4d49a8e0a6f5'::uuid);

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('c1090b24-35fd-477f-8245-962d1acfb05b'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e017'::uuid);
----
INSERT INTO eplusop.rol_mtd_pfl_menu_items
(id, dl_item, id_function, id_parent, db_icon, fl_visible, pt_help, in_order)
VALUES('ac68d235-a185-450f-8846-8a3c57c322c4'::uuid, 'Emendamenti/Variazioni', 'c1090b24-35fd-477f-8245-962d1acfb05b'::uuid, 'dfeda83b-d61e-4c9a-a88d-a3b13d4a6449'::uuid, 'note_alt', 'YES', 'MANUALI', 10);

/* LUCA ESISTENTI IN TU */
/*INSERT INTO eplusop.rol_mtd_pfl_menu_items
(id, dl_item, id_function, id_parent, db_icon, fl_visible, pt_help, in_order)
VALUES('d4c85c09-28fd-427d-924b-a97dfa770b9c'::uuid, 'Emendamenti/Variazioni', '162b9551-0759-4380-a405-37b8294d41c4'::uuid, 'dfeda83b-d61e-4c9a-a88d-a3b13d4a6449'::uuid, 'note_alt', 'YES', 'MANUALI', 9);

INSERT INTO eplusop.rol_mtd_pfl_menu_items
(id, dl_item, id_function, id_parent, db_icon, fl_visible, pt_help, in_order)
VALUES('66f0876e-8271-44d4-85de-79ff27d9d2a1'::uuid, 'Emendamenti/Variazioni', '8862b1b0-8933-4d73-8ee0-7d9278683329'::uuid, 'dfeda83b-d61e-4c9a-a88d-a3b13d4a6449'::uuid, 'note_alt', 'YES', 'MANUALI', 9);*/
----
INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('af80d12c-0e9f-9990-eff7-bfb34b82e0d2'::uuid, 'emendamenti-variazioni/crea-an', 'FRONTEND', 'YES', 'c1090b24-35fd-477f-8245-962d1acfb05b'::uuid, 'NO', 'FE emendamenti crea variazione ruolo AN', 'NO');

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('d505a2d4-8802-d3e9-6c6f-c61768535360'::uuid, '/api/emendamenti/variazioni/variazioneAn/*', 'BACKEND', 'NO', 'a801e655-52c1-42cd-af2c-0150a172bac7'::uuid, 'NO', NULL, 'NO');

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e017'::uuid);

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e017'::uuid);

UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/variazioni/downloadRichiesta/*', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='ccf21e9e-2391-459f-976c-fbcc4d71aade'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/getAllDecretiRounds', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='8276345e-2738-a07d-ac80-600bab6ba974'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/getAllKAs', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='f4fe27a6-3fb4-4ee3-bc4f-c0cf37b1a89f'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/getAllNatureGiuridiche', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='a2bb8ea1-e8f3-3c7b-846d-4eea2551b1f6'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/getAllProjectCallYear', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='9fd1e205-4e9c-4314-adba-4ff0db9f978c'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/getAllRounds', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='4f69ae08-e255-4ecf-bb58-76c760ec7eef'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/getAllSettori', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes='', fl_unprotected='NO'
WHERE id='3f2392bf-e261-4965-af4d-aaacb97407e4'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/getAllStatiProgetto', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='108fabaa-5f91-433f-88d1-e435fe120e01'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/getAllUtentiAN', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='ef0eaddf-3227-4055-b77d-d25195339689'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/request-integration/**', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='e3bfa9d5-48d5-4faa-98d9-d07e5d71c0d8'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/variazioni/anteprimaEmendamento/*', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='2054c10a-450e-4d44-a04a-801be4cfd710'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/variazioni/anteprimaRichiesta/*', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='b659ed2d-3db2-4585-b06a-690debe27327'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/variazioni/downloadAllegato', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='9ef49df9-9aea-9eba-a73f-a897eb35d956'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/progetti/find', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='3658871f-d861-526f-b22c-50cbea7f53d4'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/valutazioni/get/*', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='f8140d44-2e9c-4d40-b691-195150556956'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/valutazioni/reject', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='544c0086-e99c-4d5c-80ad-30223d14f1b7'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/checklist/get/*', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='d9aed370-2ff9-4dfc-97f8-c2e0fb1dd857'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/checklist/save/*', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='06728511-51cc-d186-8a6c-79c68e99a2a9'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/valutazioni/save', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='377617c7-2f1c-419c-a40d-14ebec975679'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/progetto/get/*', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='b6f63d5e-0972-4441-820e-e35a1c013ec2'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/variazioni/progetti/find', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='7def6f45-f5d3-4697-acd0-d787df395aee'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/valutazioni/conferma', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='348f7de9-a987-36da-baef-4c21a8a3493e'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/variazioni/save', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='cd089ac3-2e35-4f0d-becd-5c90fe2394c1'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/variazioni/variazioneAn/*', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='d505a2d4-8802-d3e9-6c6f-c61768535360'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/variazioni/get/*', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='cb4eda25-ac9a-4129-a7de-73a108d3bf55'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/downloadEmendamento/*', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='26c9184c-1153-4fc0-a427-dccbdecd430f'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/downloadAllegato', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='1232b0fb-2f43-af5e-8691-3f4d58fbe682'::uuid;
UPDATE eplusop.rol_mtd_pfl_routes
SET pt_route='/api/emendamenti/getAllDecretiCalls', tp_route='BACKEND', tp_is_entry_point='NO', id_function='2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, tp_logical_deletion='NO', nt_notes=NULL, fl_unprotected='NO'
WHERE id='71f54ad7-0b85-bd83-7a66-25671908dfb8'::uuid;


