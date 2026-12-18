-- SICUREZZA E NAVIGAZIONE EMENDAMENTI
-- Sorgenti REL10: DML rotte/funzioni/ruoli/menu e integrazione menu.
-- Sono inclusi solo gli INSERT. Gli UPDATE storici sono esclusi.
-- INSERT resi ripetibili con ON CONFLICT DO NOTHING.

INSERT INTO eplusop.rol_mtd_pfl_macroareas
(id, cd_macroarea, db_macroarea)
VALUES('729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid, 'MA_EMENDAMENTI', 'Emendamenti e Variazioni') ON CONFLICT DO NOTHING;

----
INSERT INTO eplusop.com_mtd_cfg_macroambiti (id,id_macroarea,db_descrizione)
                VALUES ('15c93776-b76a-4f89-b3ac-31125510b02e'::uuid,'729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid,'Emendamenti e Variazioni') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'FN_EMENDAMENTI_FULL_ACCESS', 'Funzione di accesso BE agli Emendamenti', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.com_mtd_cfg_ambiti (id,db_descrizione,id_macroambito,id_function)
                VALUES ('31a5a9f4-6446-4c54-92b6-ff0bdd84333b'::uuid,'Emendamenti e Variazioni','15c93776-b76a-4f89-b3ac-31125510b02e'::uuid,'2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.com_mtd_cfg_oggetti_testi (id,dl_oggetto,de_messaggio,id_ambito,tp_comunicazione,fl_email_cortesia,fl_attiva,cd_oggetto,qr_destinatari,tp_destinatario,de_sintesi,fl_richiesta,tp_visibilita)
                VALUES ('36bb4d9e-82ae-423e-927a-8de5c59be212'::uuid,'Richiesta Variazione Sottomessa','La richiesta di variazione del <br /><br />{{data_invio_richiesta}} relativa al progetto <br /><br />{{projectcode}}  è stata sottomessa. Gli allegati richiesti sono stati inviati.','31a5a9f4-6446-4c54-92b6-ff0bdd84333b'::uuid,'Automatica','NO','YES','EMERICHVARIAZIONE','','AN Erasmus+','richiesta variazione sottomessa allegati {{projectcode}}','YES','FULL') ON CONFLICT DO NOTHING;

-- Auto-generated SQL script #202603200931

INSERT INTO eplusop.com_mtd_cfg_oggetti_testi (id,dl_oggetto,de_messaggio,id_ambito,tp_comunicazione,fl_email_cortesia,fl_attiva,cd_oggetto,qr_destinatari,tp_destinatario,de_sintesi,fl_richiesta,tp_visibilita)
VALUES ('a4735345-7e7c-4fb0-8111-8653601c057f'::uuid,'Esito Emendamento positivo','L''emendamento per il progetto {{projectCode}} <br /> richiesto in data {{data_invio_richiesta}} e tipo {{tipoEmendamento}} <br /><br /> è stato approvato.','31a5a9f4-6446-4c54-92b6-ff0bdd84333b'::uuid,'Automatica','NO','YES','EMEESITOPOS','','Organizzazione','L''emendamento per il progetto {{projectcode}} è stato approvato','NO','FULL') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.com_mtd_cfg_oggetti_testi (id,dl_oggetto,de_messaggio,id_ambito,tp_comunicazione,fl_email_cortesia,fl_attiva,cd_oggetto,qr_destinatari,tp_destinatario,de_sintesi,fl_richiesta,tp_visibilita)
VALUES ('b7072cf5-108b-4fe2-995f-b1677b42109f'::uuid,'Esito Emendamento negativo','L''emendamento per il progetto {{projectCode}} <br /> richiesto in data {{data_invio_richiesta}} e tipo {{tipoEmendamento}} <br /><br /> è stato respinto.','31a5a9f4-6446-4c54-92b6-ff0bdd84333b'::uuid,'Automatica','NO','YES','EMEESITONEG','','Organizzazione','L''emendamento per il progetto {{projectcode}} non è stato approvato','NO','FULL') ON CONFLICT DO NOTHING;

-- Auto-generated SQL script #202603200942

INSERT INTO eplusop.apl_mtd_eml_template (id,cd_codice,dl_descrizione,ht_template,fl_allegati,dt_inizio_validita,dt_fine_validita)
VALUES ('e8682547-a71a-4509-8de4-25f600719138'::uuid,'EME_ESITO_EMENDAMENTO_POS','Email notifica creazione emendamento positivamente','L''emendamento per il progetto {{projectCode}} <br /> richiesto in data {{data_invio_richiesta}} e tipo {{tipoEmendamento}} <br /><br /> &egrave stato approvato.','NO ','2026-03-17','2444-12-31') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_eml_template (id,cd_codice,dl_descrizione,ht_template,fl_allegati,dt_inizio_validita,dt_fine_validita)
VALUES ('9eb22ba2-f6c0-4b56-ba23-37c72187624a'::uuid,'EME_ESITO_EMENDAMENTO_NEG','Email notifica creazione emendamento negativamente','L''emendamento per il progetto {{projectCode}} <br /> richiesto in data {{data_invio_richiesta}} e tipo {{tipoEmendamento}} <br /><br /> &egrave stato respinto.','NO ','2026-03-17','2444-12-31') ON CONFLICT DO NOTHING;

--INSERT INTO eplusop.rol_mtd_pfl_macroareas
--(id, cd_macroarea, db_macroarea)
--VALUES('729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid, 'MA_EMENDAMENTI', 'Emendamenti e Variazioni');

--INSERT INTO eplusop.rol_mtd_pfl_functions
--(id, dl_function, nt_notes, id_macroarea)
--VALUES('2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'FN_EMENDAMENTI_FULL_ACCESS', 'Funzione di accesso BE agli Emendamenti', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid);

INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'FN_EMENDAMENTI_ACCESS', 'Funzione di accesso FE agli Emendamenti', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid) ON CONFLICT DO NOTHING;

/* LUCA aggiunto FN_ADMIN_IMPORT_VAR_EME_KA121_FULL_ACCESS */
INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('1a881937-a048-4a23-8b44-a03a6ab8be31'::uuid, 'FN_ADMIN_IMPORT_VAR_EME_KA121_FULL_ACCESS', 'Funzione BE import variazioni interim amendment KA 121', 'd4ffed60-b672-4347-ae30-4d49a8e0a6f5'::uuid) ON CONFLICT DO NOTHING;

/* LUCA spostati da sotto */
INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('8862b1b0-8933-4d73-8ee0-7d9278683329'::uuid, 'FN_EMENDAMENTI_ESAMINA', 'Funzione di accesso FE agli Emendamenti per ruolo AN', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('162b9551-0759-4380-a405-37b8294d41c4'::uuid, 'FN_EMENDAMENTI_CREA', 'Funzione di accesso FE agli Emendamenti per ruolo ORG', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e009'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e008'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e009'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e008'::uuid) ON CONFLICT DO NOTHING;

/* FUNZIONI IMPORT EMENDAMENTI PREGRESSI
   Necessarie alle rotte FE/BE definite nello stesso rilascio. */
INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES
('7e8785df-d106-4c45-a4ef-41e086c87e59'::uuid, 'FN_ADMIN_IMPORT_EME_PREGRESSI_FULL_ACCESS', 'Funzione BE import emendamenti pregressi', 'd4ffed60-b672-4347-ae30-4d49a8e0a6f5'::uuid)
ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES
('7f72eb6a-8859-4f5c-a652-0bd103e82618'::uuid, 'FN_ADMIN_IMPORT_EME_PREGRESSI_ACCESS', 'Funzione FE import emendamenti pregressi', 'd4ffed60-b672-4347-ae30-4d49a8e0a6f5'::uuid)
ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('9d032859-3636-2039-e5fa-1581e5ef153d'::uuid, '/api/emendamenti/allegati/get/*', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('d9aed370-2ff9-4dfc-97f8-c2e0fb1dd857'::uuid, '/api/emendamenti/checklist/get/*', 'BACKEND', 'NO', 'a801e655-52c1-42cd-af2c-0150a172bac7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('06728511-51cc-d186-8a6c-79c68e99a2a9'::uuid, '/api/emendamenti/checklist/save/*', 'BACKEND', 'NO', 'a801e655-52c1-42cd-af2c-0150a172bac7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('81874741-f95c-4616-8d99-c32e0f7efcc6'::uuid, '/api/emendamenti/decreto', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('72cec867-0078-46ce-8273-d560fdf240f8'::uuid, '/api/emendamenti/decreto/download/*', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('6ccb5a03-f86c-4ee0-aab8-1373b6a4244d'::uuid, '/api/emendamenti/decreto/removeEmendamento/*', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('1232b0fb-2f43-af5e-8691-3f4d58fbe682'::uuid, '/api/emendamenti/downloadAllegato', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('26c9184c-1153-4fc0-a427-dccbdecd430f'::uuid, '/api/emendamenti/downloadEmendamento/*', 'BACKEND', 'NO', 'a801e655-52c1-42cd-af2c-0150a172bac7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('80597869-f83e-44af-9b65-4f4cf08bc075'::uuid, '/api/emendamenti/emendamentoFile/get/*', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('917b42d0-106e-6375-c5f3-7afeea429e61'::uuid, '/api/emendamenti/findAn', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('3246c5eb-bb3a-4400-948e-4a8373977014'::uuid, '/api/emendamenti/findEmendamentiPerDecreto', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('71f54ad7-0b85-bd83-7a66-25671908dfb8'::uuid, '/api/emendamenti/getAllDecretiCalls', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('8276345e-2738-a07d-ac80-600bab6ba974'::uuid, '/api/emendamenti/getAllDecretiRounds', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('f4fe27a6-3fb4-4ee3-bc4f-c0cf37b1a89f'::uuid, '/api/emendamenti/getAllKAs', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('a2bb8ea1-e8f3-3c7b-846d-4eea2551b1f6'::uuid, '/api/emendamenti/getAllNatureGiuridiche', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('9fd1e205-4e9c-4314-adba-4ff0db9f978c'::uuid, '/api/emendamenti/getAllProjectCallYear', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('4f69ae08-e255-4ecf-bb58-76c760ec7eef'::uuid, '/api/emendamenti/getAllRounds', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('3f2392bf-e261-4965-af4d-aaacb97407e4'::uuid, '/api/emendamenti/getAllSettori', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', '', 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('108fabaa-5f91-433f-88d1-e435fe120e01'::uuid, '/api/emendamenti/getAllStatiProgetto', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('ef0eaddf-3227-4055-b77d-d25195339689'::uuid, '/api/emendamenti/getAllUtentiAN', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('ca579c31-2118-5a88-111b-57777eee6df0'::uuid, '/api/emendamenti/getStatiEmendamenti', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('890543cf-8430-2349-e12a-b74ea0663392'::uuid, '/api/emendamenti/getTipiEmendamenti', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('3658871f-d861-526f-b22c-50cbea7f53d4'::uuid, '/api/emendamenti/progetti/find', 'BACKEND', 'NO', 'a801e655-52c1-42cd-af2c-0150a172bac7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('b6f63d5e-0972-4441-820e-e35a1c013ec2'::uuid, '/api/emendamenti/progetto/get/*', 'BACKEND', 'NO', 'a801e655-52c1-42cd-af2c-0150a172bac7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

-- FUORI PERIMETRO: rotte request-integration gestite da altro team; rilascio a carico di Aizoon.
-- FUORI PERIMETRO: gestione e rilascio a carico di Aizoon.
/* A CARICO DI AIZOON - INSERT ESCLUSA DAL RILASCIO.
INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('e3bfa9d5-48d5-4faa-98d9-d07e5d71c0d8'::uuid, '/api/emendamenti/request-integration/**', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;
*/

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('950a8719-fc21-b2fd-0209-b065b8a74500'::uuid, '/api/emendamenti/stato/*', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('eb8e7038-0e3b-be69-efec-9860de1f3da1'::uuid, '/api/emendamenti/take-in-charge/*', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('348f7de9-a987-36da-baef-4c21a8a3493e'::uuid, '/api/emendamenti/valutazioni/conferma', 'BACKEND', 'NO', 'a801e655-52c1-42cd-af2c-0150a172bac7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('f8140d44-2e9c-4d40-b691-195150556956'::uuid, '/api/emendamenti/valutazioni/get/*', 'BACKEND', 'NO', 'a801e655-52c1-42cd-af2c-0150a172bac7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('544c0086-e99c-4d5c-80ad-30223d14f1b7'::uuid, '/api/emendamenti/valutazioni/reject', 'BACKEND', 'NO', 'a801e655-52c1-42cd-af2c-0150a172bac7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('377617c7-2f1c-419c-a40d-14ebec975679'::uuid, '/api/emendamenti/valutazioni/save', 'BACKEND', 'NO', 'a801e655-52c1-42cd-af2c-0150a172bac7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('8493963d-39d0-4bbb-82a8-d3e8279d29cd'::uuid, '/api/emendamenti/variazioni/allegati/form', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('2054c10a-450e-4d44-a04a-801be4cfd710'::uuid, '/api/emendamenti/variazioni/anteprimaEmendamento/*', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('b659ed2d-3db2-4585-b06a-690debe27327'::uuid, '/api/emendamenti/variazioni/anteprimaRichiesta/*', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('0476086c-4d46-6c5b-d57b-6ce9189e13fc'::uuid, '/api/emendamenti/variazioni/attachments/upload', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('c853f8ff-220b-d29e-5340-b9e4c520df96'::uuid, '/api/emendamenti/variazioni/campi/evaluate', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('9ef49df9-9aea-9eba-a73f-a897eb35d956'::uuid, '/api/emendamenti/variazioni/downloadAllegato', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('ccf21e9e-2391-459f-976c-fbcc4d71aade'::uuid, '/api/emendamenti/variazioni/downloadRichiesta/*', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('d9d778b2-a05e-4e9a-0175-c7d1d4b75337'::uuid, '/api/emendamenti/variazioni/find', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('cb4eda25-ac9a-4129-a7de-73a108d3bf55'::uuid, '/api/emendamenti/variazioni/get/*', 'BACKEND', 'NO', 'a801e655-52c1-42cd-af2c-0150a172bac7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('fa4e2604-7eb5-0264-c895-f566a3caff08'::uuid, '/api/emendamenti/variazioni/getStatiVariazioni', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('34ba42ee-2488-c514-d912-d65d38b9bacc'::uuid, '/api/emendamenti/variazioni/getTipiVariazioni', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('d412d40e-42cf-44af-96b1-529c13a39ee4'::uuid, '/api/emendamenti/variazioni/importExcelInterimAmendmentKa121', 'BACKEND', 'NO', '1a881937-a048-4a23-8b44-a03a6ab8be31'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('7def6f45-f5d3-4697-acd0-d787df395aee'::uuid, '/api/emendamenti/variazioni/progetti/find', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('cd089ac3-2e35-4f0d-becd-5c90fe2394c1'::uuid, '/api/emendamenti/variazioni/save', 'BACKEND', 'NO', 'a801e655-52c1-42cd-af2c-0150a172bac7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('98bd37bd-a06b-1cc5-cbfc-cbf0780cff27'::uuid, '/api/emendamenti/variazioni/submit', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('ae3d9b0e-2890-e8e1-dcb9-f137ca31d17d'::uuid, '/api/emendamenti/variazioni/validate', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('aedaa2f3-b466-43eb-8092-4494a0e47425'::uuid, 'emendamenti-variazioni/crea', 'FRONTEND', 'YES', '162b9551-0759-4380-a405-37b8294d41c4'::uuid, 'NO', 'FE emendamenti crea ruolo ORG', 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('735a86c6-7a5a-4666-b722-58c11666af2d'::uuid, 'emendamenti-variazioni/esamina', 'FRONTEND', 'YES', '8862b1b0-8933-4d73-8ee0-7d9278683329'::uuid, 'NO', 'FE emendamenti crea ruolo AN', 'NO') ON CONFLICT DO NOTHING;

-------------------------------------------

/* LUCA spostato sopra */
/*INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('8862b1b0-8933-4d73-8ee0-7d9278683329'::uuid, 'FN_EMENDAMENTI_ESAMINA', 'Funzione di accesso FE agli Emendamenti per ruolo AN', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid);
INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('162b9551-0759-4380-a405-37b8294d41c4'::uuid, 'FN_EMENDAMENTI_CREA', 'Funzione di accesso FE agli Emendamenti per ruolo ORG', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid);*/

INSERT INTO eplusop.rol_mtd_pfl_menu_items
(id, dl_item, id_function, id_parent, db_icon, fl_visible, pt_help, in_order)
VALUES('66f0876e-8271-44d4-85de-79ff27d9d2a1'::uuid, 'Emendamenti/Variazioni', '8862b1b0-8933-4d73-8ee0-7d9278683329'::uuid, NULL, 'note_alt', 'YES', 'MANUALI', 9) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_menu_items
(id, dl_item, id_function, id_parent, db_icon, fl_visible, pt_help, in_order)
VALUES('d4c85c09-28fd-427d-924b-a97dfa770b9c'::uuid, 'Emendamenti/Variazioni', '162b9551-0759-4380-a405-37b8294d41c4'::uuid, NULL, 'note_alt', 'YES', 'MANUALI', 9) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('162b9551-0759-4380-a405-37b8294d41c4'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e008'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('162b9551-0759-4380-a405-37b8294d41c4'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e009'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('8862b1b0-8933-4d73-8ee0-7d9278683329'::uuid, 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('c1090b24-35fd-477f-8245-962d1acfb05b'::uuid, 'FN_EMENDAMENTI_CREA_AN', 'Funzione di accesso FE alle richieste di vriazioni per ruolo AN', 'd4ffed60-b672-4347-ae30-4d49a8e0a6f5'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('c1090b24-35fd-477f-8245-962d1acfb05b'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e017'::uuid) ON CONFLICT DO NOTHING;

----
INSERT INTO eplusop.rol_mtd_pfl_menu_items
(id, dl_item, id_function, id_parent, db_icon, fl_visible, pt_help, in_order)
VALUES('ac68d235-a185-450f-8846-8a3c57c322c4'::uuid, 'Emendamenti/Variazioni', 'c1090b24-35fd-477f-8245-962d1acfb05b'::uuid, 'dfeda83b-d61e-4c9a-a88d-a3b13d4a6449'::uuid, 'note_alt', 'YES', 'MANUALI', 10) ON CONFLICT DO NOTHING;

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
VALUES('af80d12c-0e9f-9990-eff7-bfb34b82e0d2'::uuid, 'emendamenti-variazioni/crea-an', 'FRONTEND', 'YES', 'c1090b24-35fd-477f-8245-962d1acfb05b'::uuid, 'NO', 'FE emendamenti crea variazione ruolo AN', 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('d505a2d4-8802-d3e9-6c6f-c61768535360'::uuid, '/api/emendamenti/variazioni/variazioneAn/*', 'BACKEND', 'NO', 'a801e655-52c1-42cd-af2c-0150a172bac7'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e017'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('b8f2a1c4-6d3e-4f5a-9c7b-1e2d3f4a5b6c'::uuid, '/api/emendamenti/variazioni/attachments/delete/*', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e017'::uuid) ON CONFLICT DO NOTHING;

-- REL10 - Import variazioni interim amendment KA121.
-- Configurazione attiva nello script 18; non risultano DELETE successive per questi UUID.
INSERT INTO eplusop.rol_mtd_pfl_functions
(id, dl_function, nt_notes, id_macroarea)
VALUES('aa4e9e6c-119d-4340-bf4f-e77d867c5754'::uuid, 'FN_ADMIN_IMPORT_VAR_EME_KA121_ACCESS', 'Funzione FE import variazioni interim amendment KA 121', 'd4ffed60-b672-4347-ae30-4d49a8e0a6f5'::uuid)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('aa4e9e6c-119d-4340-bf4f-e77d867c5754'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e017'::uuid)
ON CONFLICT DO NOTHING;

-- REL10 - Associazioni ruolo mancanti ricostruite dagli script 18 e 57.
INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('1a881937-a048-4a23-8b44-a03a6ab8be31'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e017'::uuid)
ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('7f72eb6a-8859-4f5c-a652-0bd103e82618'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e017'::uuid)
ON CONFLICT DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_functions_roles
(id_function, id_role)
VALUES('7e8785df-d106-4c45-a4ef-41e086c87e59'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e017'::uuid)
ON CONFLICT DO NOTHING;


INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('d7b0e06d-cd00-4ce5-bc80-665ef018deac'::uuid, 'amministrazione/caricamento-dati-variazioniKa121', 'FRONTEND', 'YES', 'aa4e9e6c-119d-4340-bf4f-e77d867c5754'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

-- REL10 - Voci di menu importazioni; il menu padre 2a069ca5-04e0-4989-86f2-df75d1a27207
-- è un prerequisito preesistente del sistema e viene verificato dallo script 04.
INSERT INTO eplusop.rol_mtd_pfl_menu_items
(id, dl_item, id_function, id_parent, db_icon, fl_visible, pt_help, in_order)
VALUES('525763be-ab81-4844-91dd-594232a5a9dc'::uuid, 'Import interim amendment KA 121', 'aa4e9e6c-119d-4340-bf4f-e77d867c5754'::uuid, '2a069ca5-04e0-4989-86f2-df75d1a27207'::uuid, 'upload_file', 'YES', 'MANUALI', 10)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_menu_items
(id, dl_item, id_function, id_parent, db_icon, fl_visible, pt_help, in_order)
VALUES('c7538c15-aeba-4c2f-9831-a0c678cf18f5'::uuid, 'Import emendamenti pregressi', '7f72eb6a-8859-4f5c-a652-0bd103e82618'::uuid, '2a069ca5-04e0-4989-86f2-df75d1a27207'::uuid, 'cloud_download', 'YES', 'MANUALI', 11)
ON CONFLICT (id) DO NOTHING;
