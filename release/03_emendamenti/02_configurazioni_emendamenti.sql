-- ============================================================
-- CONFIGURAZIONI EMENDAMENTI - RELEASE CANDIDATE
-- Origine: REL10.0/02_dml/102 e 103.
-- Sono inclusi esclusivamente gli INSERT originali già dotati di ON CONFLICT.
-- UPDATE e DELETE storici sono esclusi e saranno gestiti separatamente.
-- ============================================================

-- ============================================================
-- INSERT mtd_pfl_routes
-- ============================================================

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('f4fe27a6-3fb4-4ee3-bc4f-c0cf37b1a89f'::uuid, '/api/emendamenti/getAllKAs', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('9fd1e205-4e9c-4314-adba-4ff0db9f978c'::uuid, '/api/emendamenti/getAllProjectCallYear', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('4f69ae08-e255-4ecf-bb58-76c760ec7eef'::uuid, '/api/emendamenti/getAllRounds', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('3f2392bf-e261-4965-af4d-aaacb97407e4'::uuid, '/api/emendamenti/getAllSettori', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', '', 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('ef0eaddf-3227-4055-b77d-d25195339689'::uuid, '/api/emendamenti/getAllUtentiAN', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('7def6f45-f5d3-4697-acd0-d787df395aee'::uuid, '/api/emendamenti/variazioni/progetti/find', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('aedaa2f3-b466-43eb-8092-4494a0e47425'::uuid, 'emendamenti-variazioni/crea', 'FRONTEND', 'YES', '162b9551-0759-4380-a405-37b8294d41c4'::uuid, 'NO', 'FE emendamenti crea ruolo ORG', 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('735a86c6-7a5a-4666-b722-58c11666af2d'::uuid, 'emendamenti-variazioni/esamina', 'FRONTEND', 'YES', '8862b1b0-8933-4d73-8ee0-7d9278683329'::uuid, 'NO', 'FE emendamenti crea ruolo AN', 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('ae3d9b0e-2890-e8e1-dcb9-f137ca31d17d'::uuid, '/api/emendamenti/variazioni/validate', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('98bd37bd-a06b-1cc5-cbfc-cbf0780cff27'::uuid, '/api/emendamenti/variazioni/submit', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('c853f8ff-220b-d29e-5340-b9e4c520df96'::uuid, '/api/emendamenti/variazioni/campi/evaluate', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('8493963d-39d0-4bbb-82a8-d3e8279d29cd'::uuid, '/api/emendamenti/variazioni/allegati/form', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('0476086c-4d46-6c5b-d57b-6ce9189e13fc'::uuid, '/api/emendamenti/variazioni/attachments/upload', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('fa4e2604-7eb5-0264-c895-f566a3caff08'::uuid, '/api/emendamenti/variazioni/getStatiVariazioni', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('34ba42ee-2488-c514-d912-d65d38b9bacc'::uuid, '/api/emendamenti/variazioni/getTipiVariazioni', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('d9d778b2-a05e-4e9a-0175-c7d1d4b75337'::uuid, '/api/emendamenti/variazioni/find', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('ca579c31-2118-5a88-111b-57777eee6df0'::uuid, '/api/emendamenti/getStatiEmendamenti', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('890543cf-8430-2349-e12a-b74ea0663392'::uuid, '/api/emendamenti/getTipiEmendamenti', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('917b42d0-106e-6375-c5f3-7afeea429e61'::uuid, '/api/emendamenti/findAn', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('9d032859-3636-2039-e5fa-1581e5ef153d'::uuid, '/api/emendamenti/allegati/get/*', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('eb8e7038-0e3b-be69-efec-9860de1f3da1'::uuid, '/api/emendamenti/take-in-charge/*', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('950a8719-fc21-b2fd-0209-b065b8a74500'::uuid, '/api/emendamenti/stato/*', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('b659ed2d-3db2-4585-b06a-690debe27327'::uuid, '/api/emendamenti/variazioni/anteprimaRichiesta/*', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('ccf21e9e-2391-459f-976c-fbcc4d71aade'::uuid, '/api/emendamenti/variazioni/downloadRichiesta/*', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('8276345e-2738-a07d-ac80-600bab6ba974'::uuid, '/api/emendamenti/getAllDecretiRounds', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('a2bb8ea1-e8f3-3c7b-846d-4eea2551b1f6'::uuid, '/api/emendamenti/getAllNatureGiuridiche', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('108fabaa-5f91-433f-88d1-e435fe120e01'::uuid, '/api/emendamenti/getAllStatiProgetto', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('9ef49df9-9aea-9eba-a73f-a897eb35d956'::uuid, '/api/emendamenti/variazioni/downloadAllegato', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('3658871f-d861-526f-b22c-50cbea7f53d4'::uuid, '/api/emendamenti/progetti/find', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('f8140d44-2e9c-4d40-b691-195150556956'::uuid, '/api/emendamenti/valutazioni/get/*', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('d98cbabd-efcb-4a9c-8b46-4fc5f222d737'::uuid, '/api/emendamenti/numero-emendamento/*', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('d9aed370-2ff9-4dfc-97f8-c2e0fb1dd857'::uuid, '/api/emendamenti/checklist/get/*', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('06728511-51cc-d186-8a6c-79c68e99a2a9'::uuid, '/api/emendamenti/checklist/save/*', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

-- Rimuovi il vecchio endpoint se era stato inserito in posizione errata
-- DELETE FROM eplusop.rol_mtd_pfl_routes WHERE pt_route = '/api/emendamenti/variazioni/checklist/validate';

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5e'::uuid, '/api/emendamenti/checklist/validate', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', 'Validazione checklist senza determinazione tipo emendamento', 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('377617c7-2f1c-419c-a40d-14ebec975679'::uuid, '/api/emendamenti/valutazioni/save', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('b6f63d5e-0972-4441-820e-e35a1c013ec2'::uuid, '/api/emendamenti/progetto/get/*', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('348f7de9-a987-36da-baef-4c21a8a3493e'::uuid, '/api/emendamenti/valutazioni/conferma', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('cd089ac3-2e35-4f0d-becd-5c90fe2394c1'::uuid, '/api/emendamenti/variazioni/save', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('cb4eda25-ac9a-4129-a7de-73a108d3bf55'::uuid, '/api/emendamenti/variazioni/get/*', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('1232b0fb-2f43-af5e-8691-3f4d58fbe682'::uuid, '/api/emendamenti/downloadAllegato', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('71f54ad7-0b85-bd83-7a66-25671908dfb8'::uuid, '/api/emendamenti/getAllDecretiCalls', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('80597869-f83e-44af-9b65-4f4cf08bc075'::uuid, '/api/emendamenti/emendamentoFile/get/*', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('3246c5eb-bb3a-4400-948e-4a8373977014'::uuid, '/api/emendamenti/findEmendamentiPerDecreto', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('81874741-f95c-4616-8d99-c32e0f7efcc6'::uuid, '/api/emendamenti/decreto', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('af80d12c-0e9f-9990-eff7-bfb34b82e0d2'::uuid, 'emendamenti-variazioni/crea-an', 'FRONTEND', 'YES', 'c1090b24-35fd-477f-8245-962d1acfb05b'::uuid, 'NO', 'FE emendamenti crea variazione ruolo AN', 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('2054c10a-450e-4d44-a04a-801be4cfd710'::uuid, '/api/emendamenti/variazioni/anteprimaEmendamento/*', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('544c0086-e99c-4d5c-80ad-30223d14f1b7'::uuid, '/api/emendamenti/valutazioni/reject', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('d505a2d4-8802-d3e9-6c6f-c61768535360'::uuid, '/api/emendamenti/variazioni/variazioneAn/*', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('26c9184c-1153-4fc0-a427-dccbdecd430f'::uuid, '/api/emendamenti/downloadEmendamento/*', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('72cec867-0078-46ce-8273-d560fdf240f8'::uuid, '/api/emendamenti/decreto/download', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('6ccb5a03-f86c-4ee0-aab8-1373b6a4244d'::uuid, '/api/emendamenti/decreto/removeEmendamento', 'BACKEND', 'NO', 'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('98695887-5e75-4931-834a-93c5531822ae'::uuid, '/api/emendamenti/variazioni/anteprimaAllegato', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('767a2dcb-a3f9-4769-87e8-4f22b4da7af9'::uuid, '/api/emendamenti/progetto/getAN/*', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('df3986c9-a61a-4b53-b594-057e1fd21545'::uuid, '/api/emendamenti/anteprimaAllegato', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('ffa83f96-c5e4-4dcf-91d9-735862c4b5c5'::uuid, '/api/emendamenti/richieste/*', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', '', 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('bcc636c4-c50d-4cfc-8402-e1c19d6d06e7'::uuid, '/api/emendamenti/getSettoriUtente', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', '', 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('92de95a7-f86f-4e19-bec6-4dc7c155bab3'::uuid, '/api/emendamenti/aggiornaEmendamentiFirmati', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', '', 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('254ffc76-e281-4199-8f36-3c1169176884'::uuid, '/api/emendamenti/aggiornaEmendamentiFirmati/status', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', '', 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('d412d40e-42cf-44af-96b1-529c13a39ee4'::uuid, '/api/emendamenti/variazioni/importExcelInterimAmendmentKa121', 'BACKEND', 'NO', '1a881937-a048-4a23-8b44-a03a6ab8be31'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('0486ab59-b3ea-4ae0-bbcf-9d3099b8db50'::uuid, 'amministrazione/import-emendamenti-pregressi', 'FRONTEND', 'YES', '7f72eb6a-8859-4f5c-a652-0bd103e82618'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('e63f685e-5964-4d41-9c87-7659140ee067'::uuid, '/api/emendamenti/variazioni/importExcelInterimAmendmentKa121/status', 'BACKEND', 'NO', '1a881937-a048-4a23-8b44-a03a6ab8be31'::uuid, 'NO', 'Verifica stato import file excel variazioni ka 121', 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('295a6fea-7a19-4bbb-89ba-834c067b4b7d'::uuid, '/api/emendamenti/import/emendamentiPregressi/status', 'BACKEND', 'NO', '7e8785df-d106-4c45-a4ef-41e086c87e59'::uuid, 'NO', 'Verifica stato import emendamenti pregressi', 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('9e09a587-8d0f-43fa-bc9c-0a4b2f0f44b0'::uuid, '/api/emendamenti/import/emendamentiPregressi', 'BACKEND', 'NO', '7e8785df-d106-4c45-a4ef-41e086c87e59'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('e3bfa9d5-48d5-4faa-98d9-d07e5d71c0d8'::uuid, '/api/emendamenti/request-integration/**', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('8e43835f-bb8b-4c09-8394-05c8266cb3fc'::uuid, '/api/emendamenti/request-integration/preview/*', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', '', 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('b6c53a20-3548-4e65-87be-5526992b8e5c'::uuid, '/api/emendamenti/anteprimaPdf/*', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', NULL, 'NO')
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('5555bdce-ee48-4da4-9208-2f5812a86938'::uuid, '/api/emendamenti/request-integration/type/*', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', '', 'NO')
ON CONFLICT (id) DO NOTHING;

-- ============================================================
-- UPSERT per apl_mtd_doc_tipi_documento
-- Assicura che tutti i tipi di documento emendamento siano visibili nel dossier progetti dopo l'invio della richiesta
-- ============================================================

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'EME_ALTRO', 'EME - Altro', 'Altri tipi di file', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, 'NO', NULL, NULL, NULL)
    ON CONFLICT (id) DO UPDATE SET fl_doc_interno_an = 'NO';

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('dccdba7c-1718-44cb-b81f-b9d16f90a079'::uuid, 'EME_BILATERALE', 'EME - Emendamento Bilaterale', 'Emendamento bilaterane', 'NO', 'NO', 'YES', 'YES', 'NO', 1, 'NO', NULL, NULL, NULL)
    ON CONFLICT (id) DO UPDATE SET fl_doc_interno_an = 'NO';

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('b719d179-61c9-4550-9dc7-0945e7c15954'::uuid, 'EME_CERT_CF_PIVA', 'EME - Certificato CF / Partita IVA', 'Certificato attribuzione codice fiscale o partita IVA', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, 'YES', NULL, NULL, NULL)
    ON CONFLICT (id) DO UPDATE SET fl_doc_interno_an = 'NO';

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('1a382cf9-1477-44cd-9f5a-f2f320aae435'::uuid, 'EME_DECRETO', 'EME - Decreto', 'Documento di decreto', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL, NULL)
    ON CONFLICT (id) DO UPDATE SET fl_doc_interno_an = 'NO';

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('cc9295bb-aeac-422b-aff2-dca82089fc1d'::uuid, 'EME_DECRETO_RL', 'EME - Decreto Rappresentante Legale', 'Documento di decreto del rappresentante legale', 'NO', 'YES', 'YES', 'YES', 'NO', 1, 'YES', NULL, NULL, NULL)
    ON CONFLICT (id) DO UPDATE SET fl_doc_interno_an = 'NO';

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'EME_DELEGA', 'EME - Delega', 'Delega', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, 'NO', NULL, NULL, NULL)
    ON CONFLICT (id) DO UPDATE SET fl_doc_interno_an = 'NO';

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('792f0eb7-550a-4dc2-b76b-96c9b919aaf6'::uuid, 'EME_FORZA_MAGGIORE', 'EME - Allegati Forza Maggiore', 'Documentazione a supporto della causa di forza maggiore', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, 'NO', NULL, NULL, NULL)
    ON CONFLICT (id) DO UPDATE SET fl_doc_interno_an = 'NO';

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('1cde0f71-649f-4777-a339-6b2d0753ede0'::uuid, 'EME_IMPORTATO', 'EME - Emendamento Importato', 'Emendamento importato da URBI', 'NO', 'NO', 'YES', 'YES', 'YES', 0, 'NO', NULL, NULL, NULL)
    ON CONFLICT (id) DO UPDATE SET fl_doc_interno_an = 'NO';

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('637c7abb-1373-4c41-879f-1d288e745a59'::uuid, 'EME_LETTERA_RIFIUTO', 'EME - Lettera di Rifiuto Richista di variazione', 'Lettera di Rifiuto Richista di variazione da parte di AN', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL, NULL)
    ON CONFLICT (id) DO UPDATE SET fl_doc_interno_an = 'NO';

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('0a54272f-5461-465b-82e7-a4e21de9566f'::uuid, 'EME_MANDATE', 'EME - Allegare mandate', 'Documento mandate', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL, NULL)
    ON CONFLICT (id) DO UPDATE SET fl_doc_interno_an = 'NO';

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('f782a9ca-19c2-4968-a515-a258eb04f109'::uuid, 'EME_PRES_NUOVO_PART', 'EME - Presentazione del nuovo partner', 'Presentazione del nuovo partner (background, competenze, esperienza)', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL, NULL)
    ON CONFLICT (id) DO UPDATE SET fl_doc_interno_an = 'NO';

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('e8a564fa-f322-44bf-a1dc-3ef03a7d738b'::uuid, 'EME_PRESA_VISIONE', 'EME - Documento di presa visione', 'Presa visione', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL, NULL)
    ON CONFLICT (id) DO UPDATE SET fl_doc_interno_an = 'NO';

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'EME_RICH_VAR', 'EME - Richiesta Variazione', 'Richiesta di variazione', 'NO', 'YES', 'YES', 'YES', 'NO', 1, 'YES', NULL, NULL, NULL)
    ON CONFLICT (id) DO UPDATE SET fl_doc_interno_an = 'NO';

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('eba7493c-6868-4ff6-86c0-d98d1b806b07'::uuid, 'EME_RICH_VAR_PDF', 'EME - Richiesta Variazione Non Firmata', 'Richiesta di variazione non firmata', 'NO', 'YES', 'NO', 'NO', 'NO', 0, 'NO', NULL, NULL, NULL)
    ON CONFLICT (id) DO UPDATE SET fl_doc_interno_an = 'NO';

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('0c825716-513a-4c09-9a1f-a98437a9ad23'::uuid, 'EME_RINUN_PART_USC', 'EME - Allegare rinuncia partner uscente', 'Rinuncia formale del partner uscente ', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL, NULL)
    ON CONFLICT (id) DO UPDATE SET fl_doc_interno_an = 'NO';

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('80f12589-d32c-43a2-b281-3df83afa992d'::uuid, 'EME_RINUNCIA_PARTNER', 'EME - Rinuncia Partner Uscente', 'Rinuncia formale del partner uscente', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, 'YES', NULL, NULL, NULL)
    ON CONFLICT (id) DO UPDATE SET fl_doc_interno_an = 'NO';

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('bed596fe-2d81-4ba3-8421-a2d71dace226'::uuid, 'EME_RIPART_ATT', 'EME - Ripartizione attività (KA2)', 'Ripartizione attività (KA2)', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL, NULL)
    ON CONFLICT (id) DO UPDATE SET fl_doc_interno_an = 'NO';

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('ab02eb75-f299-4066-aa37-5d51fe75603c'::uuid, 'EME_RIPART_BUDGET', 'EME - Nuova Ripartizione Budget', 'Nuova ripartizione budget (se applicabile)', 'NO', 'NO', 'NO', 'NO', 'NO', NULL, 'YES', NULL, NULL, NULL)
    ON CONFLICT (id) DO UPDATE SET fl_doc_interno_an = 'NO';

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('f172191d-3bd9-4a41-915d-07665e5fafcd'::uuid, 'EME_RIPART_KA2', 'EME - Ripartizione Attività', 'Documento di ripartizione attività', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, 'YES', NULL, NULL, NULL)
    ON CONFLICT (id) DO UPDATE SET
    fl_doc_definitivo = EXCLUDED.fl_doc_definitivo;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('526a27fd-e2ae-464c-bea1-670fcddc7d8d'::uuid, 'EME_SPESE_PART_USC', 'EME - Spese sostenute dal partner uscente', 'Eventuali spese già sostenute dal partner uscente', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL, NULL)
    ON CONFLICT (id) DO UPDATE SET fl_doc_interno_an = 'NO';

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('88fe70c6-b008-4ff7-9d63-9b31ea9a47b8'::uuid, 'EME_UNILATERALE', 'EME - Emendamento Unilaterale', 'Emendamento unilaterale', 'NO', 'NO', 'YES', 'YES', 'NO', 1, 'NO', NULL, NULL, NULL)
    ON CONFLICT (id) DO UPDATE SET fl_doc_interno_an = 'NO';

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('e4e7187f-f989-47b6-a086-156e57d3534d'::uuid, 'EME_VERB_NOMINA', 'EME - Verbale di nomina', 'Verbale di nomina', 'NO', 'NO', 'NO', 'NO', 'NO', NULL, 'YES', NULL, NULL, NULL)
    ON CONFLICT (id) DO UPDATE SET fl_doc_interno_an = 'NO';

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('fb37773f-a23f-4bab-91aa-a1365e0923b8'::uuid, 'EME_VISURA_CAM', 'EME - Visura Camerale', 'Visura camerale aggiornata', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, 'YES', NULL, NULL, NULL)
    ON CONFLICT (id) DO UPDATE SET fl_doc_interno_an = 'NO';

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('89193204-a5f0-4a03-82a0-9c1decdd7e00'::uuid, 'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid, '0a54272f-5461-465b-82e7-a4e21de9566f'::uuid)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('9c0b0fb3-2d17-4a8a-b531-9e72b00d8134'::uuid, 'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid, '0c825716-513a-4c09-9a1f-a98437a9ad23'::uuid)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('058b89a1-e35f-4c14-88c4-73e324ddc3e4'::uuid, 'b45717a4-ddcb-4578-9eb3-0ba072b8bf03'::uuid, '1a382cf9-1477-44cd-9f5a-f2f320aae435'::uuid)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('6b9b436e-0f3d-4606-b97b-b12277194d2e'::uuid, '1c7f506d-d98a-4792-af36-8b1c935af52a'::uuid, '1cde0f71-649f-4777-a339-6b2d0753ede0'::uuid)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('fba63da1-e512-463b-9718-89193d10586b'::uuid, 'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid, '526a27fd-e2ae-464c-bea1-670fcddc7d8d'::uuid)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('b663919e-2fb6-4f5c-8ef4-bdbf5f1eae52'::uuid, 'b3fbcaa1-b766-4740-a0c9-9b9d0e32870a'::uuid, '637c7abb-1373-4c41-879f-1d288e745a59'::uuid)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('6c26d652-4d72-49cf-8bf9-58724432f3f5'::uuid, 'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('371660ab-a545-4faf-addd-c593864ff3bf'::uuid, 'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid, '792f0eb7-550a-4dc2-b76b-96c9b919aaf6'::uuid)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('b43cc62f-ceaf-491b-aca9-d879f1e882b7'::uuid, 'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid, '80f12589-d32c-43a2-b281-3df83afa992d'::uuid)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('fec11796-0e03-4330-8e90-c3bea9090bb8'::uuid, 'c236f4f8-ec4c-4fe6-a0f8-e9677ede6d4f'::uuid, '88fe70c6-b008-4ff7-9d63-9b31ea9a47b8'::uuid)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('c877ea9c-4d0f-408a-a37a-74e5752fa95a'::uuid, 'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('4a22d0b8-8edd-4fde-80da-9ad264fcb305'::uuid, 'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid, 'ab02eb75-f299-4066-aa37-5d51fe75603c'::uuid)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('c97f23f2-a1d4-4ea6-a3d2-3aa01174fa57'::uuid, 'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid, 'b719d179-61c9-4550-9dc7-0945e7c15954'::uuid)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('ecbf669d-784c-4255-b2c6-2bda990d1cea'::uuid, 'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid, 'bed596fe-2d81-4ba3-8421-a2d71dace226'::uuid)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('715683e5-09a4-49dd-b9e7-ca323d59d581'::uuid, 'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid, 'cc9295bb-aeac-422b-aff2-dca82089fc1d'::uuid)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('221778e8-d7bf-4292-9fe7-404f0637383f'::uuid, '27fcdd0d-c901-4c95-ac70-446f81229f3f'::uuid, 'dccdba7c-1718-44cb-b81f-b9d16f90a079'::uuid)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('7083bbfc-ab01-44b9-8410-6239fe212aa2'::uuid, 'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid, 'e4e7187f-f989-47b6-a086-156e57d3534d'::uuid)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('00b5ffec-d129-4aa2-8ef8-c503b3ac0dc9'::uuid, '05643f45-1503-4a4b-a7bd-8e17d851189e'::uuid, 'e8a564fa-f322-44bf-a1dc-3ef03a7d738b'::uuid)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('efc51626-afb6-46b3-b98b-6ac725c221ec'::uuid, 'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid, 'eba7493c-6868-4ff6-86c0-d98d1b806b07'::uuid)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('248e6a75-43ae-408e-8033-6b280067c5e3'::uuid, 'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid, 'f172191d-3bd9-4a41-915d-07665e5fafcd'::uuid)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('e98e7728-56c5-49ad-897d-f37617b5b813'::uuid, 'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid, 'f782a9ca-19c2-4968-a515-a258eb04f109'::uuid)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('393bdd76-20f5-4a8a-81aa-03363607266c'::uuid, 'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('0124a485-8b4d-4a2b-9be9-f9597f72f0d9'::uuid, 'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid, 'fb37773f-a23f-4bab-91aa-a1365e0923b8'::uuid)
ON CONFLICT (id) DO NOTHING;

-- ============================================================
-- Gruppo richiesto dalle sezioni KA121 Interim Amendment

-- Tipo checklist istruttoria per Variazioni ed Emendamenti.
-- Deve precedere tutti i gruppi EME_CHK che lo referenziano.
INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato, task_name)
VALUES('2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'CHECKLIST_EMENDAMENTO', 'Checklist istruttoria per Variazioni ed Emendamenti', 'CHECKLIST', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 1000, 'NO', NULL, NULL)
ON CONFLICT (id) DO UPDATE SET
    cd_tipo = EXCLUDED.cd_tipo,
    dl_descrizione = EXCLUDED.dl_descrizione,
    tp_tipo = EXCLUDED.tp_tipo,
    fl_richiede_allegati_destinatario = EXCLUDED.fl_richiede_allegati_destinatario,
    fl_richiede_protocollo = EXCLUDED.fl_richiede_protocollo,
    fl_minor_change = EXCLUDED.fl_minor_change,
    fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
    tp_invio_tipo_mail = EXCLUDED.tp_invio_tipo_mail,
    id_tipo_doc_principale = EXCLUDED.id_tipo_doc_principale,
    id_oggetto = EXCLUDED.id_oggetto,
    id_route = EXCLUDED.id_route,
    nr_ordine_visualizzazione = EXCLUDED.nr_ordine_visualizzazione,
    fl_disabilitato = EXCLUDED.fl_disabilitato,
    ts_disabilitato = EXCLUDED.ts_disabilitato,
    task_name = EXCLUDED.task_name;

-- Tipologie Emendamenti: devono precedere i gruppi che le referenziano.
INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato, task_name)
VALUES('febdd8e3-a71f-4380-aecf-55f9ea44e023'::uuid, 'PRO_RIP_PROGRESS_REPORT', 'Progress report', 'CHECKLIST', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 100, 'NO', NULL, 'PRO_CHECK_PROGRESS_REPORT')
ON CONFLICT (id) DO UPDATE SET
    cd_tipo = EXCLUDED.cd_tipo,
    dl_descrizione = EXCLUDED.dl_descrizione,
    tp_tipo = EXCLUDED.tp_tipo,
    fl_richiede_allegati_destinatario = EXCLUDED.fl_richiede_allegati_destinatario,
    fl_richiede_protocollo = EXCLUDED.fl_richiede_protocollo,
    fl_minor_change = EXCLUDED.fl_minor_change,
    fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
    tp_invio_tipo_mail = EXCLUDED.tp_invio_tipo_mail,
    id_tipo_doc_principale = EXCLUDED.id_tipo_doc_principale,
    id_oggetto = EXCLUDED.id_oggetto,
    id_route = EXCLUDED.id_route,
    nr_ordine_visualizzazione = EXCLUDED.nr_ordine_visualizzazione,
    fl_disabilitato = EXCLUDED.fl_disabilitato,
    ts_disabilitato = EXCLUDED.ts_disabilitato,
    task_name = EXCLUDED.task_name;

-- Tipo documento richiesto dal tipo checklist BILAT_FIRMA_DG.
-- Anticipato qui perché il tipo checklist viene caricato prima del modulo emendamenti.


INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato, task_name)
VALUES('5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'BILAT_FIRMA_DG', 'Bilaterale con firma DG', 'EMENDAMENTO', 'NO', 'YES', 'NO', 'YES', 'PEC', '88fe70c6-b008-4ff7-9d63-9b31ea9a47b8'::uuid, NULL, NULL, 200, 'NO', NULL, NULL)
ON CONFLICT (id) DO UPDATE SET
    cd_tipo = EXCLUDED.cd_tipo,
    dl_descrizione = EXCLUDED.dl_descrizione,
    tp_tipo = EXCLUDED.tp_tipo,
    fl_richiede_allegati_destinatario = EXCLUDED.fl_richiede_allegati_destinatario,
    fl_richiede_protocollo = EXCLUDED.fl_richiede_protocollo,
    fl_minor_change = EXCLUDED.fl_minor_change,
    fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
    tp_invio_tipo_mail = EXCLUDED.tp_invio_tipo_mail,
    id_tipo_doc_principale = EXCLUDED.id_tipo_doc_principale,
    id_oggetto = EXCLUDED.id_oggetto,
    id_route = EXCLUDED.id_route,
    nr_ordine_visualizzazione = EXCLUDED.nr_ordine_visualizzazione,
    fl_disabilitato = EXCLUDED.fl_disabilitato,
    ts_disabilitato = EXCLUDED.ts_disabilitato,
    task_name = EXCLUDED.task_name;


-- INSERT per ops_chk_mtd_sezione
-- ============================================================

-- Tutti i gruppi devono esistere prima delle sezioni.
-- Tipi EME_RV recuperati dalle configurazioni originali REL10.0.
INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato)
VALUES('21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'UNILAT_PV_COORD', 'Unilaterale con firma Coordinatrice', 'EMENDAMENTO', 'NO', 'YES', 'NO', 'YES', 'PEO', 'dccdba7c-1718-44cb-b81f-b9d16f90a079'::uuid, NULL, NULL, 300, 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato)
VALUES('2da82202-d59b-4bcf-84d4-7a78f5f57a64'::uuid, 'UNILAT_PV_BONARIA', 'Unilaterale presa visione bonaria', 'EMENDAMENTO', 'NO', 'NO', 'YES', 'NO', 'NESSUNA', 'e8a564fa-f322-44bf-a1dc-3ef03a7d738b'::uuid, NULL, NULL, 100, 'NO', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita, id_tipo)
VALUES('22697717-3770-4d36-b3ce-637b2c704e51'::uuid, 'EME_RV_KA121_INTERIM_AMENDMENT', 'KA121 Interim Amendment – Proroga e Importo massimo della sovvenzione ', NULL, 'NO', NULL, NULL, NULL, 'KA121', 80, 'YES', '2026-04-03 10:48:37.056', NULL, '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid)
ON CONFLICT (id) DO UPDATE SET
cd_gruppo = EXCLUDED.cd_gruppo,
dl_gruppo = EXCLUDED.dl_gruppo,
nt_html_info = EXCLUDED.nt_html_info,
fl_propagabile_multi_progetto = EXCLUDED.fl_propagabile_multi_progetto,
yr_call = EXCLUDED.yr_call,
cd_round = EXCLUDED.cd_round,
cd_settore = EXCLUDED.cd_settore,
cd_ka = EXCLUDED.cd_ka,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
id_tipo = EXCLUDED.id_tipo;

INSERT INTO eplusop.ops_chk_mtd_gruppo

(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)

VALUES('38c434a7-9613-4a9e-80b8-9ceba9068a8b'::uuid, 'EME_RV_KA210_RIDISTRIBUZIONE_ATTIVITA', 'KA210 – Ridistribuzione attività tra i partner e variazione importi relativi alle attività', '', 'NO', NULL, NULL, NULL, 'KA210', 50, 'YES', '2026-02-24 22:16:58.226', NULL)

ON CONFLICT (id) DO UPDATE SET
cd_gruppo = EXCLUDED.cd_gruppo,
dl_gruppo = EXCLUDED.dl_gruppo,
nt_html_info = EXCLUDED.nt_html_info,
fl_propagabile_multi_progetto = EXCLUDED.fl_propagabile_multi_progetto,
yr_call = EXCLUDED.yr_call,
cd_round = EXCLUDED.cd_round,
cd_settore = EXCLUDED.cd_settore,
cd_ka = EXCLUDED.cd_ka,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita;

INSERT INTO eplusop.ops_chk_mtd_gruppo

(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)

VALUES('3f93d8ea-ec8f-4bd4-ba19-07abb0ab83bb'::uuid, 'EME_CHK_KA210', 'Verifica dati Ridistribuzione attività tra i partner e variazione importi relativi alle attività KA210', NULL, 'NO', NULL, NULL, NULL, NULL, 80, 'YES', '2026-03-11 15:09:03.192', NULL)

ON CONFLICT (id) DO UPDATE SET
cd_gruppo = EXCLUDED.cd_gruppo,
dl_gruppo = EXCLUDED.dl_gruppo,
nt_html_info = EXCLUDED.nt_html_info,
fl_propagabile_multi_progetto = EXCLUDED.fl_propagabile_multi_progetto,
yr_call = EXCLUDED.yr_call,
cd_round = EXCLUDED.cd_round,
cd_settore = EXCLUDED.cd_settore,
cd_ka = EXCLUDED.cd_ka,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita;

-- Gruppo checklist: regolarità formale e procedurale (prerequisito delle sezioni EME_CHK_FORM).
INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita, id_tipo)
VALUES('33c46d56-011c-4c9b-8870-c5d8efa14e85'::uuid, 'EME_CHK_FORM', 'Regolarità formale e procedurale', '<p>Verifiche formali e procedurali sull’emendamento.</p>', 'NO', NULL, NULL, NULL, NULL, 10, 'YES', '2026-02-20 14:24:22.189', NULL, '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid)
ON CONFLICT (id) DO UPDATE SET
cd_gruppo = EXCLUDED.cd_gruppo,
dl_gruppo = EXCLUDED.dl_gruppo,
nt_html_info = EXCLUDED.nt_html_info,
fl_propagabile_multi_progetto = EXCLUDED.fl_propagabile_multi_progetto,
yr_call = EXCLUDED.yr_call,
cd_round = EXCLUDED.cd_round,
cd_settore = EXCLUDED.cd_settore,
cd_ka = EXCLUDED.cd_ka,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
id_tipo = EXCLUDED.id_tipo;

-- Gruppo checklist EME_CHK relativo agli aspetti finanziari e di budget.
-- UUID recuperato dalla configurazione originale REL10.0 - Emendamenti/02_dml/5 - Gruppi.sql.
INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita, id_tipo)
VALUES('afc03d09-56d0-43fd-9ba4-9e180732aabe'::uuid, 'EME_CHK_FIN', 'Aspetti finanziari e budget', '<p>Verifiche su impatti finanziari e variazioni di budget.</p>', 'NO', NULL, NULL, NULL, NULL, 30, 'YES', '2026-02-20 14:25:58.301', NULL, '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid)
ON CONFLICT (id) DO UPDATE SET
    cd_gruppo = EXCLUDED.cd_gruppo,
    dl_gruppo = EXCLUDED.dl_gruppo,
    nt_html_info = EXCLUDED.nt_html_info,
    fl_propagabile_multi_progetto = EXCLUDED.fl_propagabile_multi_progetto,
    yr_call = EXCLUDED.yr_call,
    cd_round = EXCLUDED.cd_round,
    cd_settore = EXCLUDED.cd_settore,
    cd_ka = EXCLUDED.cd_ka,
    nr_ordine = EXCLUDED.nr_ordine,
    fl_attiva = EXCLUDED.fl_attiva,
    dt_inizio_validita = EXCLUDED.dt_inizio_validita,
    dt_fine_validita = EXCLUDED.dt_fine_validita,
    id_tipo = EXCLUDED.id_tipo;

-- Gruppo checklist EME_CHK per il cambio di composizione del partenariato.
-- UUID e valori recuperati dalla configurazione originale REL10.0 - Emendamenti/02_dml/5 - Gruppi.sql.
INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita, id_tipo)
VALUES('932739b8-9c67-48ed-bc08-0acd81fed8b7'::uuid, 'EME_CHK_PARTNER_CHANGE', 'Cambio composizione partenariato', '<p>Checklist istruttoria per emendamento relativo alla rinuncia o sostituzione di partner nel progetto KA210.</p>', 'NO', NULL, NULL, NULL, NULL, 60, 'YES', '2026-02-20 14:35:17.248', NULL, '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid)
ON CONFLICT (id) DO UPDATE SET
    cd_gruppo = EXCLUDED.cd_gruppo,
    dl_gruppo = EXCLUDED.dl_gruppo,
    nt_html_info = EXCLUDED.nt_html_info,
    fl_propagabile_multi_progetto = EXCLUDED.fl_propagabile_multi_progetto,
    yr_call = EXCLUDED.yr_call,
    cd_round = EXCLUDED.cd_round,
    cd_settore = EXCLUDED.cd_settore,
    cd_ka = EXCLUDED.cd_ka,
    nr_ordine = EXCLUDED.nr_ordine,
    fl_attiva = EXCLUDED.fl_attiva,
    dt_inizio_validita = EXCLUDED.dt_inizio_validita,
    dt_fine_validita = EXCLUDED.dt_fine_validita,
    id_tipo = EXCLUDED.id_tipo;

-- Gruppi EME_CHK ed EME_RV recuperati dalle configurazioni originali REL10.0.
INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita, id_tipo)
VALUES('c8ae447f-4ee4-4bb0-95ed-f233144efefa'::uuid, 'EME_CHK_ALLEGATI', 'Verifica documentale e allegati', '<p>Verifica completezza, coerenza e validità degli allegati caricati a supporto della richiesta di emendamento. Include controlli su firma digitale, corretto tipo documento e conformità ai requisiti della variazione.</p>', 'NO', NULL, NULL, NULL, NULL, 20, 'YES', '2026-02-23 13:27:58.342', NULL, '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita, id_tipo)
VALUES('bffd11f5-5a0e-474e-a1f9-4dd02a7473e9'::uuid, 'EME_CHK_CRIT', 'Criticità istruttorie e richieste integrazione', '<p>Segnalazione criticità e richieste integrazioni documentali.</p>', 'NO', NULL, NULL, NULL, NULL, 50, 'YES', '2026-02-20 14:26:18.300', NULL, '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita, id_tipo)
VALUES('3276469b-3e86-4d05-ad29-3cc91cf3e780'::uuid, 'EME_CHK_ENTE_ESTERNO', 'Verifica dati enti esterni di supporto', '<p>Verifiche su dati enti esterni di supporto</p>', 'NO', NULL, NULL, NULL, NULL, 70, 'YES', '2026-03-11 14:51:19.533', NULL, '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita, id_tipo)
VALUES('935f79db-7f10-4b48-988b-c1fe1ec74fbd'::uuid, 'EME_CHK_GRP_PARERE_FINALE', 'Parere finale sulla continuazione del Progetto', NULL, 'NO', NULL, NULL, NULL, NULL, 199, 'YES', '2026-03-10 14:10:19.792', NULL, '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita, id_tipo)
VALUES('21cbc379-c099-48e5-af93-3849bfd1950b'::uuid, 'EME_CHK_KA121_INTERIM_AMENDMENT', 'Verifica dati Proroga e Importo massimo della sovvenzione a seguito ridistribuzione dei fondi disponibili KA121', NULL, 'NO', NULL, NULL, NULL, NULL, 110, 'YES', '2026-03-11 16:00:38.290', NULL, '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita, id_tipo)
VALUES('0e97fb20-95d6-4f9d-978b-c836d10f9ab7'::uuid, 'EME_CHK_KA220', 'Verifica dati Ridistribuzione attività tra i partner e variazione importi relativi alle attività KA220', NULL, 'NO', NULL, NULL, NULL, NULL, 90, 'YES', '2026-03-11 15:09:03.211', NULL, '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita, id_tipo)
VALUES('48969747-29ae-4d77-8c31-22dbf0efce5b'::uuid, 'EME_CHK_MEMBRO_CONSORZIO', 'Verifica dati membri consorzio e partner', '<p>Verifiche su membri e partner del progetto.</p>', 'NO', NULL, NULL, NULL, NULL, 60, 'YES', '2026-03-11 14:22:01.764', NULL, '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita, id_tipo)
VALUES('317ca74c-7785-4cd3-806d-7fe60eb06aca'::uuid, 'EME_CHK_MODIFICHE_PROGETTO', 'Verifica dati modifiche al progetto', NULL, 'NO', NULL, NULL, NULL, NULL, 100, 'YES', '2026-03-11 15:26:57.937', NULL, '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita, id_tipo)
VALUES('37264eaf-7eb9-42e9-9d0b-7a850dd8724f'::uuid, 'EME_CHK_ORG', 'Dati progetto e organizzazione', '<p>Verifiche su beneficiari, partner, struttura progetto.</p>', 'NO', NULL, NULL, NULL, NULL, 40, 'YES', '2026-02-20 14:26:08.527', NULL, '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita, id_tipo)
VALUES('a43bc6e3-965a-42d6-9cc4-aca619824825'::uuid, 'EME_CHK_REFERENTI_ORGANIZZAZIONE', 'Dati referenti organizzazione', '<p>Verifiche su referenti organizzazione progetto.</p>', 'NO', NULL, NULL, NULL, NULL, 50, 'YES', '2026-03-11 10:43:58.812', NULL, '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita, id_tipo)
VALUES('456e00fe-524b-44c5-a868-9a47d27b30ec'::uuid, 'EME_RV_CAMBIO_DATI_ORGANIZZAZIONE', 'Cambio Dati Organizzazione', '<p>
  Per accedere a <strong>ORS</strong> utilizzare il seguente link:
</p>

<p>
  <a href="https://webgate.ec.europa.eu/erasmus-esc/index/organisations/search-for-an-organisation"
     target="_blank" rel="noopener noreferrer">
    https://webgate.ec.europa.eu/erasmus-esc/index/organisations/search-for-an-organisation
  </a>
</p>

<p>
  Scaricare l’allegato richiesto disponibile al link:
</p>

<p>
  <a href="https://commission.europa.eu/funding-tenders/procedures-guidelines-tenders/information-contractors-and-beneficiaries/forms-contracts_en"
     target="_blank" rel="noopener noreferrer">
    Forms for contracts – European Commission
  </a>
</p>

<p>
  con nome:
  <strong>Financial Identification and Legal Entity</strong>
</p>

<p>
  e seguire le istruzioni caricando il documento.
</p>', 'YES', NULL, NULL, NULL, NULL, 10, 'YES', '2026-02-24 22:16:58.226', NULL, '2da82202-d59b-4bcf-84d4-7a78f5f57a64'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita, id_tipo)
VALUES('f423de10-56d6-42b2-aae7-f3c090544850'::uuid, 'EME_RV_CAMBIO_ENTE_ESTERNO_SUPPORTO', 'Cambio Ente Esterno di Supporto', '', 'NO', NULL, NULL, NULL, NULL, 40, 'YES', '2026-02-24 22:16:58.226', NULL, '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita, id_tipo)
VALUES('ab132d4c-237b-49c2-897d-cfe1713f4672'::uuid, 'EME_RV_CAMBIO_MEMBRO_CONSORZIO', 'Cambio Membro Consorzio', '', 'NO', NULL, NULL, NULL, NULL, 30, 'YES', '2026-02-24 22:16:58.226', NULL, '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita, id_tipo)
VALUES('7f0328ee-466e-4ae1-ba7f-0ad51f323dff'::uuid, 'EME_RV_CAMBIO_REFERENTI_ORGANIZZAZIONE', 'Cambio Referenti Organizzazione', '', 'YES', NULL, NULL, NULL, NULL, 20, 'YES', '2026-02-24 22:16:58.226', NULL, '2da82202-d59b-4bcf-84d4-7a78f5f57a64'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita, id_tipo)
VALUES('d1b7d493-4616-4d7f-b5ea-d6d86b056bbd'::uuid, 'EME_RV_KA220_VARIAZIONE_BUDGET', 'KA220 – Importi categorie di budget a seguito di richiesta variazione di attività o variazioni importi relativi ai work-package', '', 'NO', NULL, NULL, NULL, 'KA220', 60, 'YES', '2026-02-24 22:16:58.226', NULL, '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita, id_tipo)
VALUES('18e8a013-1c87-47a7-a77e-c67b2202f777'::uuid, 'EME_RV_MODIFICHE_PROGETTO', 'Modifiche al progetto', '', 'NO', NULL, NULL, NULL, NULL, 70, 'YES', '2026-02-24 22:16:58.226', NULL, '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('60650797-a202-401e-8357-96a2d1c80f97'::uuid, '22697717-3770-4d36-b3ce-637b2c704e51'::uuid, 'EME_RV_KA121_INT_RIDUZIONE_BUDGET', 'Richiesta Riduzione Budget Impact', 20, 'YES', 'NO', 'YES', NULL, '2026-04-03 11:04:08.805', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('d6576b62-f7cf-499f-889b-e85b1730cfd3'::uuid, '22697717-3770-4d36-b3ce-637b2c704e51'::uuid, 'EME_RV_KA121_INT_EXP_ADD_GRANT_PROL', 'Explanation for prolongation and additional grant', 40, 'YES', 'NO', 'YES', NULL, '2026-04-03 11:04:08.826', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('51351645-eafd-44e6-810a-a27541a851c6'::uuid, '33c46d56-011c-4c9b-8870-c5d8efa14e85'::uuid, 'EME_CHK_FORM_PROTOCOLLO', 'Verifica protocollazione', 30, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.150', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('55c7feac-0433-4e7f-bd68-65c5a29fc212'::uuid, 'afc03d09-56d0-43fd-9ba4-9e180732aabe'::uuid, 'EME_CHK_IMPATTO_FINANZIARIO', 'Valutazione impatto finanziario complessivo', 20, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.182', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('9644b1f2-718f-4dcc-885e-c9932ecb4970'::uuid, '932739b8-9c67-48ed-bc08-0acd81fed8b7'::uuid, 'EME_CHK_MANDATE', 'Verifica mandate e dichiarazioni', 50, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.211', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('9be25044-014d-4de4-941b-24e30641136b'::uuid, 'bffd11f5-5a0e-474e-a1f9-4dd02a7473e9'::uuid, 'EME_CHK_PARERE_FINALE', 'Parere finale istruttorio', 20, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.224', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('80ad86fc-8de8-4d39-a215-d4b2d50974bf'::uuid, '932739b8-9c67-48ed-bc08-0acd81fed8b7'::uuid, 'EME_CHK_PARTNER_SUBENTRANTE', 'Verifica partner entrante', 40, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.211', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('ca6207e7-bd87-43be-a7b2-750781ed0c90'::uuid, '932739b8-9c67-48ed-bc08-0acd81fed8b7'::uuid, 'EME_CHK_PARTNER_USCENTE', 'Verifica partner uscente', 20, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.211', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('328371c7-4171-4c05-bc2c-87f1384f3a55'::uuid, '22697717-3770-4d36-b3ce-637b2c704e51'::uuid, 'EME_RV_KA121_INT_AMEND_OTHER_REQ', 'Other Requests', 50, 'YES', 'NO', 'YES', NULL, '2026-04-03 11:04:08.841', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('fb81e64d-b1e0-4569-bc27-856612fa99d2'::uuid, '22697717-3770-4d36-b3ce-637b2c704e51'::uuid, 'EME_RV_KA121_INT_AMEND_PROROGA', 'Proroga', 10, 'YES', 'NO', 'YES', NULL, '2026-04-03 11:04:08.826', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid, '22697717-3770-4d36-b3ce-637b2c704e51'::uuid, 'EME_RV_KA121_INT_AMEND_BUDGET', 'Richiesta Aumento Budget Impact', 30, 'YES', 'NO', 'YES', NULL, '2026-04-03 11:04:08.805', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('64865367-2bec-47d1-a3b7-3e78752970bc'::uuid, '932739b8-9c67-48ed-bc08-0acd81fed8b7'::uuid, 'EME_CHK_COMUNICAZIONE_COORD', 'Verifica comunicazione coordinatore', 30, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.211', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('6d89bb3d-52b4-4a41-9652-0ad5c87d3ec1'::uuid, 'c8ae447f-4ee4-4bb0-95ed-f233144efefa'::uuid, 'EME_CHK_ALLEGATI_COMPLETEZZA', 'Completezza allegati richiesti', 10, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.165', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('6b3a49aa-8b78-4faa-b3f4-7dfe5a2b4e13'::uuid, '37264eaf-7eb9-42e9-9d0b-7a850dd8724f'::uuid, 'EME_CHK_CUP', 'Variazione CUP', 70, 'YES', 'NO', 'YES', NULL, '2026-03-10 16:22:56.694', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('7b8dadc0-115e-4360-b5b9-d9c2af5d8fb7'::uuid, '317ca74c-7785-4cd3-806d-7fe60eb06aca'::uuid, 'EME_CHK_CAMBIO_DATA', 'Verifica dati cambio data inizio attività', 10, 'YES', 'NO', 'YES', NULL, '2026-03-11 15:30:39.753', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, '21cbc379-c099-48e5-af93-3849bfd1950b'::uuid, 'EME_CHK_KA121_INT_AMEND', 'Verifica dati KA121 Interim Amendment', 10, 'YES', 'NO', 'YES', NULL, '2026-03-11 16:01:41.166', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('30120099-1cec-4772-a71e-2c95d26dcd72'::uuid, '37264eaf-7eb9-42e9-9d0b-7a850dd8724f'::uuid, 'EME_CHK_CAMBIO_OID', 'Variazione OID Organizzazione', 20, 'YES', 'NO', 'YES', NULL, '2026-03-09 10:23:07.445', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('beb7fdc9-bd4d-4d9a-a27d-e4ba676a0fd3'::uuid, 'c8ae447f-4ee4-4bb0-95ed-f233144efefa'::uuid, 'EME_CHK_ALLEGATI_CONFORMITA', 'Conformità tipo documento e contenuto', 20, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.165', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('72a7a99c-6a7b-43e7-a111-7a40ba72b71f'::uuid, 'c8ae447f-4ee4-4bb0-95ed-f233144efefa'::uuid, 'EME_CHK_ALLEGATI_FIRMA', 'Verifica firma digitale allegati', 30, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.165', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('a30ce0e2-1b74-4e8f-a76d-e32cc24193a2'::uuid, 'bffd11f5-5a0e-474e-a1f9-4dd02a7473e9'::uuid, 'EME_CHK_CRITICITA', 'Segnalazione criticità istruttorie', 10, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.224', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('67e40bbb-224f-461e-be54-828153922afd'::uuid, '37264eaf-7eb9-42e9-9d0b-7a850dd8724f'::uuid, 'EME_CHK_DATI_PROGETTO', 'Coerenza dati progetto aggiornati', 10, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.197', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('3bc091f8-7602-417d-9648-c7d1460b19e8'::uuid, '33c46d56-011c-4c9b-8870-c5d8efa14e85'::uuid, 'EME_CHK_FORM_COMPLETEZZA', 'Completezza formale richiesta', 10, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.150', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('0c40a956-272d-4be6-bf9d-49c5cac7e3b5'::uuid, '33c46d56-011c-4c9b-8870-c5d8efa14e85'::uuid, 'EME_CHK_FORM_FIRMA', 'Verifica firma digitale', 20, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.150', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, '7f0328ee-466e-4ae1-ba7f-0ad51f323dff'::uuid, 'EME_RV_REFERENTE_OLS', 'Cambio referente OLS (KA1)', 30, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.295', NULL, NULL, 'NO', '2da82202-d59b-4bcf-84d4-7a78f5f57a64'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'ab132d4c-237b-49c2-897d-cfe1713f4672'::uuid, 'EME_RV_PARTNER_USCENTE', 'Partner uscente', 10, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.313', NULL, NULL, 'YES', '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'YES')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'ab132d4c-237b-49c2-897d-cfe1713f4672'::uuid, 'EME_RV_PARTNER_ENTRANTE', 'Partner entrante', 40, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.313', NULL, NULL, 'YES', '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'YES')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('d27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, 'f423de10-56d6-42b2-aae7-f3c090544850'::uuid, 'EME_RV_ENTE_USCENTE', 'Organizzazione uscente', 10, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.333', NULL, NULL, 'YES', '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'YES')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, 'f423de10-56d6-42b2-aae7-f3c090544850'::uuid, 'EME_RV_ENTE_ENTRANTE', 'Organizzazione entrante', 40, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.333', NULL, NULL, 'YES', '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'YES')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, '7f0328ee-466e-4ae1-ba7f-0ad51f323dff'::uuid, 'EME_RV_REFERENTE_RL', 'Cambio Rappresentante Legale', 10, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.295', NULL, NULL, 'NO', '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;



INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, '38c434a7-9613-4a9e-80b8-9ceba9068a8b'::uuid, 'EME_RV_KA210_MOTIVAZIONE', 'Motivazione conferma degli obiettivi previsti in candidatura', 10, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.348', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, '38c434a7-9613-4a9e-80b8-9ceba9068a8b'::uuid, 'EME_RV_KA210_ACCORDO', 'Accordo tra i partner', 20, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.348', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, '18e8a013-1c87-47a7-a77e-c67b2202f777'::uuid, 'EME_RV_DATA_INIZIO', 'Cambio data inizio attività', 10, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.377', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, '18e8a013-1c87-47a7-a77e-c67b2202f777'::uuid, 'EME_RV_EMENDAMENTO_UCRAINA', 'Emendamento Ucraina', 50, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.377', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, 'd1b7d493-4616-4d7f-b5ea-d6d86b056bbd'::uuid, 'EME_RV_KA220_RIP_BUDGET', 'Ripartizione budget tra work-package', 30, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.362', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('a4307430-1b06-4ccb-8786-94e449bbab16'::uuid, '37264eaf-7eb9-42e9-9d0b-7a850dd8724f'::uuid, 'EME_CHK_VAR_DENOMINAZIONE', 'Variazione denominazione organizzazione', 10, 'YES', 'NO', 'YES', NULL, '2026-03-09 10:17:03.944', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, '456e00fe-524b-44c5-a868-9a47d27b30ec'::uuid, 'EME_RV_DATI_ORG_CUP', 'Cambio CUP progetto', 70, 'YES', 'YES', 'YES', NULL, '2026-02-24 22:16:58.262', NULL, NULL, 'NO', '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, '7f0328ee-466e-4ae1-ba7f-0ad51f323dff'::uuid, 'EME_RV_REFERENTE_PC', 'Cambio persona di contatto', 20, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.295', NULL, NULL, 'NO', '2da82202-d59b-4bcf-84d4-7a78f5f57a64'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('23cf2c6a-328c-4646-a364-9d523866786d'::uuid, '935f79db-7f10-4b48-988b-c1fe1ec74fbd'::uuid, 'EME_CHK_SEZ_PARERE_FINALE', 'Parere finale', 99, 'YES', 'NO', 'YES', NULL, '2026-03-10 14:11:07.076', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('1fa6bf83-fddb-4336-bea4-cc8684fef747'::uuid, '37264eaf-7eb9-42e9-9d0b-7a850dd8724f'::uuid, 'EME_CHK_INDIRIZZO_SEDE', 'Variazione indirizzo sede legale', 30, 'YES', 'NO', 'YES', NULL, '2026-03-10 15:33:45.608', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('7bf037d6-2c7a-4fc0-9fb5-0edee2c333c0'::uuid, '37264eaf-7eb9-42e9-9d0b-7a850dd8724f'::uuid, 'EME_CHK_IBAN', 'Variazione Iban/TU', 60, 'YES', 'NO', 'YES', NULL, '2026-03-10 16:16:34.302', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;



INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('b2e41fd7-6b6d-4663-b6e0-4977b33ecc8b'::uuid, '3f93d8ea-ec8f-4bd4-ba19-07abb0ab83bb'::uuid, 'EME_CHK_KA210', 'Verifica dati KA210', 10, 'YES', 'NO', 'YES', NULL, '2026-03-11 15:11:35.635', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('7a87e60c-b31e-4795-810f-ab18910e06a9'::uuid, '317ca74c-7785-4cd3-806d-7fe60eb06aca'::uuid, 'EME_CHK_SOSPENSIONE_PROGETTO', 'Verifica dati sospensione progetto', 30, 'YES', 'NO', 'YES', NULL, '2026-03-11 15:30:39.795', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('1456dfdd-11d9-40e4-9809-54f9db6583e7'::uuid, '317ca74c-7785-4cd3-806d-7fe60eb06aca'::uuid, 'EME_CHK_FORZA_MAGGIORE', 'Verifica dati causa di forza maggiore', 40, 'YES', 'NO', 'YES', NULL, '2026-03-11 15:30:39.810', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('8580d4b5-e3ba-44d6-9a7a-3bebc770b5e0'::uuid, '317ca74c-7785-4cd3-806d-7fe60eb06aca'::uuid, 'EME_CHK_EMENDAMENTO_UCRAINA', 'Verifica selezione progetto per Emendamento Ucraina', 50, 'YES', 'NO', 'YES', NULL, '2026-03-11 15:55:49.801', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('8a3cb782-96ec-4776-a393-e49af9799416'::uuid, 'a43bc6e3-965a-42d6-9cc4-aca619824825'::uuid, 'EME_CHK_RAPPRESENTANTE_LEGALE', 'Verifica dati rappresentante legale ', 10, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:59.197', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('57ffbdb1-b942-44d7-9521-e88cecf42a2a'::uuid, '932739b8-9c67-48ed-bc08-0acd81fed8b7'::uuid, 'EME_CHK_TIPO_RICHIESTA', 'Tipologia richiesta coordinatore', 10, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.211', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('a57b0dcf-2a38-4e07-ab39-89d1b9580975'::uuid, 'afc03d09-56d0-43fd-9ba4-9e180732aabe'::uuid, 'EME_CHK_ELEGGIBILITA_BUDGET', 'Eleggibilità e coerenza variazione budget', 10, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.182', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, '37264eaf-7eb9-42e9-9d0b-7a850dd8724f'::uuid, 'EME_CHK_CAMBIO_ASSETTO', 'Variazione cambio assetto', 40, 'YES', 'NO', 'YES', NULL, '2026-03-10 15:58:52.271', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, '18e8a013-1c87-47a7-a77e-c67b2202f777'::uuid, 'EME_RV_FORZA_MAGGIORE', 'Forza maggiore', 40, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.377', NULL, NULL, 'NO', '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'YES')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, '456e00fe-524b-44c5-a868-9a47d27b30ec'::uuid, 'EME_RV_DATI_ORG_DENOMINAZIONE', 'Cambio Denominazione', 10, 'YES', 'YES', 'YES', NULL, '2026-02-24 22:16:58.262', NULL, NULL, 'NO', '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, '456e00fe-524b-44c5-a868-9a47d27b30ec'::uuid, 'EME_RV_DATI_ORG_INDIRIZZO_SEDE', 'Cambio Indirizzo sede legale', 30, 'YES', 'YES', 'YES', NULL, '2026-02-24 22:16:58.262', NULL, NULL, 'NO', '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, '456e00fe-524b-44c5-a868-9a47d27b30ec'::uuid, 'EME_RV_DATI_ORG_ASSETTO_CF', 'Cambio Assetto (accorpamenti)', 40, 'YES', 'YES', 'YES', NULL, '2026-02-24 22:16:58.262', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, '456e00fe-524b-44c5-a868-9a47d27b30ec'::uuid, 'EME_RV_DATI_ORG_PEC', 'Cambio indirizzo PEC', 50, 'YES', 'YES', 'YES', NULL, '2026-02-24 22:16:58.262', NULL, NULL, 'NO', '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, '456e00fe-524b-44c5-a868-9a47d27b30ec'::uuid, 'EME_RV_DATI_ORG_IBAN', 'Cambio coordinate bancarie', 60, 'YES', 'YES', 'YES', NULL, '2026-02-24 22:16:58.262', NULL, NULL, 'NO', '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, 'd1b7d493-4616-4d7f-b5ea-d6d86b056bbd'::uuid, 'EME_RV_KA220_MOTIVAZIONE', 'Motivazione conferma degli obiettivi previsti in candidatura', 10, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.362', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, 'd1b7d493-4616-4d7f-b5ea-d6d86b056bbd'::uuid, 'EME_RV_KA220_ACCORDO', 'Accordo tra i partner', 20, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.362', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, '18e8a013-1c87-47a7-a77e-c67b2202f777'::uuid, 'EME_RV_PROROGA_DURATA_PROGETTO', 'Proroga Durata Progetto', 80, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.377', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, '18e8a013-1c87-47a7-a77e-c67b2202f777'::uuid, 'EME_RV_SOSPENSIONE_DURATA_PROGETTO', 'Sospensione Durata Progetto', 30, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.377', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('3182be25-0eb2-4eaf-8e67-acba9a952d60'::uuid, 'a43bc6e3-965a-42d6-9cc4-aca619824825'::uuid, 'EME_CHK_PERSONA_DI_CONTATTO', 'Verifica dati persona di contatto', 20, 'YES', 'NO', 'YES', NULL, '2026-03-11 11:18:45.729', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('1974bf0b-58d9-4f28-9489-8e861480a866'::uuid, 'a43bc6e3-965a-42d6-9cc4-aca619824825'::uuid, 'EME_CHK_OLS_KA1', 'Verifica dati persona di contatto OLS (KA1)', 30, 'YES', 'NO', 'YES', NULL, '2026-03-11 11:18:45.749', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('eef53a64-6230-431d-a191-bd6c0e1a307c'::uuid, '37264eaf-7eb9-42e9-9d0b-7a850dd8724f'::uuid, 'EME_CHK_PEC', 'Variazione indirizzo PEC', 50, 'YES', 'NO', 'YES', NULL, '2026-03-10 16:04:47.930', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('7654523b-676f-415e-8608-4992a5362f3c'::uuid, '48969747-29ae-4d77-8c31-22dbf0efce5b'::uuid, 'EME_CHK_PARTNER_USCENTE_CONSORZIO', 'Verifica dati partner uscente', 10, 'YES', 'NO', 'YES', NULL, '2026-03-11 14:25:28.154', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, '48969747-29ae-4d77-8c31-22dbf0efce5b'::uuid, 'EME_CHK_PARTNER_ENTRANTE_CONSORZIO', 'Verifica dati partner entrante', 20, 'YES', 'NO', 'YES', NULL, '2026-03-11 14:37:39.487', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('ab37f546-282d-4251-810a-a0128e53a156'::uuid, '3276469b-3e86-4d05-ad29-3cc91cf3e780'::uuid, 'EME_CHK_ORGANIZZAZIONE_USCENTE', 'Verifica dati organizzazione uscente', 10, 'YES', 'NO', 'YES', NULL, '2026-03-11 14:53:27.392', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('4c975136-e001-4256-b0ea-8294a7bd5d3f'::uuid, '3276469b-3e86-4d05-ad29-3cc91cf3e780'::uuid, 'EME_CHK_ORGANIZZAZIONE_SUBENTRANTE', 'Verifica dati organizzazione entrante', 20, 'YES', 'NO', 'YES', NULL, '2026-03-11 14:53:27.410', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('dcd9ecf2-117d-430a-a64d-6d91b49bbfb9'::uuid, '0e97fb20-95d6-4f9d-978b-c836d10f9ab7'::uuid, 'EME_CHK_KA220', 'Verifica dati KA220', 10, 'YES', 'NO', 'YES', NULL, '2026-03-11 15:11:35.655', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

INSERT INTO eplusop.ops_chk_mtd_sezione

(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)

VALUES('620ecf4b-b840-4b18-95d1-581419a0c7f0'::uuid, '317ca74c-7785-4cd3-806d-7fe60eb06aca'::uuid, 'EME_CHK_PROROGA_PROGETTO', 'Verifica dati proroga progetto', 20, 'YES', 'NO', 'YES', NULL, '2026-03-11 15:30:39.774', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO')

ON CONFLICT (id) DO UPDATE SET
id_gruppo = EXCLUDED.id_gruppo,
cd_sezione = EXCLUDED.cd_sezione,
dl_descrizione = EXCLUDED.dl_descrizione,
nr_ordine = EXCLUDED.nr_ordine,
fl_attiva = EXCLUDED.fl_attiva,
fl_minor_change = EXCLUDED.fl_minor_change,
fl_richiede_emendamento = EXCLUDED.fl_richiede_emendamento,
nt_note = EXCLUDED.nt_note,
dt_inizio_validita = EXCLUDED.dt_inizio_validita,
dt_fine_validita = EXCLUDED.dt_fine_validita,
ts_disabilitazione = EXCLUDED.ts_disabilitazione,
fl_duplicabile = EXCLUDED.fl_duplicabile,
id_tipo = EXCLUDED.id_tipo,
fl_abilita_reject = EXCLUDED.fl_abilita_reject;

-- Allegati checklist: inseriti dopo la definizione delle sezioni referenziate.

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('13a08292-5db5-42ec-ba89-7c0fcd40f61f'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
    ON CONFLICT (id) DO NOTHING;

-- INSERT rimossi per sezione Cambio OID (d3e482ed-fb2f-4600-92cc-8eab1f177fd6) cancellata

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('0c9d4e92-4bfe-4af4-adff-b7a5bb558004'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('959dba60-6b94-47c4-a093-b078082b2a6a'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('757eac1a-34b2-4418-b642-ab7d93f13f07'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('2fdf1b82-9243-4a79-b774-ad0102a54672'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('81219eca-460e-4c84-ba8d-a10cfa1869a7'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('612d2c14-7558-4300-b012-889a13613ab9'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('29e8ea51-213f-49f4-ad53-c6af65ad795e'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('8c5ede47-a174-4f8a-b514-df9309343c39'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('40c340a8-d003-49ab-98b0-bb0b72ad092d'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

-- UPDATE eplusop.ops_chk_mtd_sezione_allegato
-- SET id_sezione='a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 
--     id_tipo_documento='f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 
--     fl_obbligatorio='NO', 
--     fl_richiede_firma='NO', 
--     fl_sostituibile='YES', 
--     nr_ordine=90, 
--     nt_note='Delega PER TUTTE LE VARIAZIONI', 
--     dt_inizio_validita='2026-02-16 17:59:53.254', 
--     dt_fine_validita=NULL
-- WHERE id='40c340a8-d003-49ab-98b0-bb0b72ad092d'::uuid;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('958a4f92-77d5-4d3c-abc1-8bcb8dedbf83'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

-- UPDATE eplusop.ops_chk_mtd_sezione_allegato
-- SET id_sezione='57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 
--     id_tipo_documento='f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 
--     fl_obbligatorio='NO', 
--     fl_richiede_firma='NO', 
--     fl_sostituibile='YES', 
--     nr_ordine=90, 
--     nt_note='Delega PER TUTTE LE VARIAZIONI', 
--     dt_inizio_validita='2026-02-16 17:59:53.254', 
--     dt_fine_validita=NULL
-- WHERE id='958a4f92-77d5-4d3c-abc1-8bcb8dedbf83'::uuid;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('e3ed694c-cb8d-48b2-b7d5-ab1ffa6e73ea'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('5357f825-6273-42e9-8bbd-a8cfe775920d'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('95ed0815-7f48-46d1-9573-87ba9296e972'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('d822a53f-6589-4484-baa5-520ffe6781e2'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('5692345f-2110-4def-85a1-09d98fcfaa13'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('80d60884-a928-4fee-8102-c106b3854528'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('fa94f243-ace1-40dc-9056-ccf247ffa93a'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('8dd73fe0-bc63-4660-bda2-820ef657e750'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('d5982a22-3877-4273-b9a9-7683794d8bf8'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('8ce1a5ed-4b8a-4e55-8123-e6f3f22e402f'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('f4be1635-4982-4433-b2a5-05dd10dcd6ef'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

-- Record mancanti rispetto alla configurazione DEV (67 record)
INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('31e57a12-bbfd-4e24-ad67-9ebd68259ac8'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, '792f0eb7-550a-4dc2-b76b-96c9b919aaf6'::uuid, 'YES', 'NO', 'YES', 30, NULL, '2026-02-12 14:36:47.390', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('af439a6c-98e2-418e-b715-a76860871890'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('df623c06-ae1d-4c52-b14e-426cb76df794'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('9508413b-e34f-40af-8b16-eec0634a40b5'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('0e6f0e61-2c0e-4781-b9b6-457e79679645'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('9137eb46-ddbe-4e33-bd73-8ffc02214283'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('efcea90f-628a-4730-bf95-dc0af9eebcca'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('28819d92-e47d-42ec-a50e-e3a96e35d32c'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('11d1a1ba-0824-42ee-9d3e-64ec2d9bf952'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('20bb307c-b53e-47c0-ab2f-33814a9a5059'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('24f42c49-28d5-4e3d-8577-2387efd7369e'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('e0d76b41-e10a-4370-ad55-f56ff777705f'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('fd68db0e-5315-4203-aadd-4f0dccc61811'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('37c5e688-ab83-4e5b-9a4f-c04ea51754c2'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, 'cc9295bb-aeac-422b-aff2-dca82089fc1d'::uuid, 'NO', 'NO', 'YES', 30, NULL, '2026-02-12 14:36:47.390', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('76442d33-2875-4a71-b52d-b3099602bb43'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, 'e4e7187f-f989-47b6-a086-156e57d3534d'::uuid, 'NO', 'NO', 'YES', 30, NULL, '2026-02-12 14:36:47.390', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('f099f6e5-c7fa-4b54-a28b-3eb0dd10a33a'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('e3d3d19f-9092-4cd4-ae6b-fc3b7bf9d5c5'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('c764c59d-f2b3-48af-aadf-15b419e30adf'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('e8351547-e5b4-4da3-8988-78ce74850ef4'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('a1da1f72-bc48-4e3c-9ad8-135cdeb82838'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('00eb73a0-3fea-465f-8211-69b0aafb101e'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('73aa48b2-9523-4ca8-8a9d-97c27b160413'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('7ad87f65-16ac-4f97-a164-cdd912dc0cd3'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('ab9f76d0-d683-432c-979e-7f32cd58ba8a'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('7b3f1041-7fe8-4cb2-bb10-d49161855a4f'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('149d24b7-4833-4c17-9d1e-3389ba14c7c6'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, 'f172191d-3bd9-4a41-915d-07665e5fafcd'::uuid, 'YES', 'NO', 'YES', 20, NULL, '2026-05-15 10:47:32.911', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('b0e75bdd-cac1-4767-8bf2-9bd4b365024f'::uuid, '328371c7-4171-4c05-bc2c-87f1384f3a55'::uuid, 'eba7493c-6868-4ff6-86c0-d98d1b806b07'::uuid, 'YES', 'NO', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('0530ee51-091a-4778-b2ed-ba479bcb5795'::uuid, 'fb81e64d-b1e0-4569-bc27-856612fa99d2'::uuid, 'eba7493c-6868-4ff6-86c0-d98d1b806b07'::uuid, 'YES', 'NO', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('d5ef269d-b121-4d44-a7ff-290f3e780477'::uuid, 'f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid, 'eba7493c-6868-4ff6-86c0-d98d1b806b07'::uuid, 'YES', 'NO', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('47e3781a-1ae1-4da7-97e0-41a4a18de842'::uuid, '60650797-a202-401e-8357-96a2d1c80f97'::uuid, 'eba7493c-6868-4ff6-86c0-d98d1b806b07'::uuid, 'YES', 'NO', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('03b39646-c544-4e8e-a537-394f5621aeeb'::uuid, 'd6576b62-f7cf-499f-889b-e85b1730cfd3'::uuid, 'eba7493c-6868-4ff6-86c0-d98d1b806b07'::uuid, 'YES', 'NO', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('29146531-59c5-4622-9c1c-2e15382bbad1'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, 'ab02eb75-f299-4066-aa37-5d51fe75603c'::uuid, 'YES', 'NO', 'YES', 20, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('b7ca3731-2a83-4d14-9d40-622d4f3def36'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('6c2c9e32-a83e-48d2-aee0-59f4469bd54e'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('b78f97ed-a7f8-4996-a519-dc71feb919b3'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('10da3384-9c8d-4ed6-8612-cb3b9114f87d'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('d1a7944b-d869-4a88-a2c1-e2d64fb6bba6'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('f1731247-0151-4597-b0e9-a5ce8b2cba50'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('289764ed-64d7-44d6-b113-f5bff93820c0'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, '0a54272f-5461-465b-82e7-a4e21de9566f'::uuid, 'YES', 'NO', 'YES', 40, NULL, '2026-05-14 16:54:31.419', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('d4d47100-98c8-45b3-b688-a22001f23246'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, 'f172191d-3bd9-4a41-915d-07665e5fafcd'::uuid, 'YES', 'NO', 'YES', 20, NULL, '2026-05-15 10:49:12.770', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('0132f99c-d6c6-414d-ad27-d80c9625a819'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'f782a9ca-19c2-4968-a515-a258eb04f109'::uuid, 'YES', 'NO', 'YES', 20, NULL, '2026-05-14 16:54:31.434', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('1c353681-97f2-4164-8c9a-df22cfb68397'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'f172191d-3bd9-4a41-915d-07665e5fafcd'::uuid, 'YES', 'NO', 'YES', 20, NULL, '2026-05-14 17:14:58.362', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('3586a77f-93b3-4d78-a541-29fb04fd1ef7'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'f172191d-3bd9-4a41-915d-07665e5fafcd'::uuid, 'YES', 'NO', 'YES', 30, NULL, '2026-05-14 16:54:31.400', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('cc2ce139-dddd-455d-b8df-09d91719db14'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, '0c825716-513a-4c09-9a1f-a98437a9ad23'::uuid, 'YES', 'NO', 'YES', 30, NULL, '2026-05-14 17:14:58.432', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('bd53a4f4-6178-45d8-8722-5cff632fb67b'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'ab02eb75-f299-4066-aa37-5d51fe75603c'::uuid, 'NO', 'NO', 'YES', 50, NULL, '2026-05-15 12:39:44.531', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('ef7f08b9-5d64-4012-8d74-e8e108317f70'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'fb37773f-a23f-4bab-91aa-a1365e0923b8'::uuid, 'NO', 'NO', 'YES', 20, NULL, '2026-05-15 10:40:19.639', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('27f216ad-5134-4fc0-b9e0-8f977ffe4942'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'b719d179-61c9-4550-9dc7-0945e7c15954'::uuid, 'NO', 'NO', 'YES', 30, NULL, '2026-05-15 10:40:19.616', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('db4596c2-34fb-4bae-83a0-ac7dcb934552'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'ab02eb75-f299-4066-aa37-5d51fe75603c'::uuid, 'NO', 'NO', 'YES', 40, NULL, '2026-05-14 17:14:58.491', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('f8aa724d-c30d-4647-92f0-50ad9e09b77b'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('81ad6113-b35b-4163-b365-d455be8a3945'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('bc822b80-b850-49a1-b6d2-a2b27fe507c3'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('f46ad229-1b50-4a70-9cbc-a72ce14a718a'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('da7d09be-14cb-4c5f-87e4-d51a24b7432a'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('4c2fde4f-58b3-4d23-a97b-edaa0301950f'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('eb7b6d3c-7f53-4de4-b757-a8349848727d'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('d24fa207-1390-419d-bb0e-dd5ed0f9430e'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('97e6f385-9614-4fc6-be3c-942408bd506c'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('27e5c6ac-e4b3-4b71-a546-cc7a15b64bfe'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('229dea35-82bc-44c0-aa4c-31c69f6982ff'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('3a8e752f-f1a5-46b1-a1d7-e693bd1b6ea6'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('78ebbabe-f471-4325-abc0-aa6130ea3351'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('9d225ec0-eae2-40fe-9246-115334df4036'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('17fe9577-7989-430b-9cdb-72d9db484d11'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('6032db7c-db53-4e5a-96cf-5291388102fc'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL)
ON CONFLICT (id) DO NOTHING;

-- ============================================================
-- INSERT per apl_mtd_doc_tipidoc_path (filtrati per id_tipo_documento validi)
-- ============================================================


INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare)
VALUES('00ff8bf4-ceb9-4037-98a1-afe2858000da'::uuid, '7b8dadc0-115e-4360-b5b9-d9c2af5d8fb7'::uuid, 'EME_CHK_MOD_OBIETTIVI', 'Gli obiettivi del progetto risultano mantenuti o migliorati', NULL, 'BOOLEAN', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:33:50.464', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('0121198e-ebde-4488-aa0f-caba9d872145'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_NUOVO_CF', 'È riportato il nuovo codice fiscale o la nuova ragione sociale o la nuova natura giuridica', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.124', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('023fafcb-429e-4ef3-bc13-12617b05eec4'::uuid, 'ca6207e7-bd87-43be-a7b2-750781ed0c90'::uuid, 'EME_CHK_PU_FL_PARTNER_ESISTENTE', 'Partner uscente presente nell’accordo originario', NULL, 'BOOLEAN', 'YES', 65, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('0261ab46-8158-4491-b20a-d5af58fd0b7e'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, 'EME_RV_MAP_CDIA_MOTIVAZIONE', 'Motivazione (N.B. inserire indicazione se gli Obiettivi del progetto sono mantenuti o migliorati )', NULL, 'TEXT', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 10:55:41.881', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('03ded740-1763-45ca-8fb6-03d78ab09e4f'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, 'EME_RV_KA210_ACCORDO', 'Accordo tra i partner', NULL, 'TEXT', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.091', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('046d1e55-69e9-4a61-893c-739a9f6dcb1b'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, 'EME_RV_OLS_EMAIL', 'Email', NULL, 'TEXT', 'YES', 40, NULL, 'SELECT eoi.email FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-02-18 10:56:20.373', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('04d6e52c-f896-4961-971d-f261bdaf60d8'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, 'EME_RV_KA220_RIP_BUDGET', 'Ripartizione budget tra work-package', NULL, 'BOOLEAN', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.107', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('08a2d963-35f6-4334-aa2c-427f43101ccd'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_FIRMA_CORD', 'Il mandato è firmato dal coordinatore', NULL, 'BOOLEAN', 'YES', 70, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:44:59.291', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('08b63e36-5e2f-47fc-88a3-8017866efb2c'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CAO_NATURA_GIURIDICA', 'Natura giuridica', NULL, 'SELECT_QUERY', 'NO', 20, 'SELECT TRIM(dl_descrizione) as lable, TRIM(dl_descrizione) as value FROM eplusop.apl_mtd_natura_giuridica ORDER BY lable', 'SELECT ng.dl_descrizione FROM eplusop.eu_ang_ext_organizzazioni eaeo JOIN eplusop.apl_mtd_natura_giuridica ng ON ng.id = eaeo.id_natura_giuridica WHERE eaeo.oid = ''{oid}''', NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.873', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('09731f61-ef98-47f3-93ef-6ff3b57f9b39'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, 'EME_RV_CDO_CD_NUOVA_DENOMINAZIONE', 'Nuova Denominazione ', NULL, 'TEXT', 'YES', 10, NULL, 'SELECT veop.legal_name FROM eplusop.vw_eu_organisation_project AS veop WHERE veop.oid = ''{oid}'' and veop.project_code = ''{project_code}'' and veop.role_code = ''APP'' AND veop.country_code in (''IT'', ''SM'')', NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.767', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('0a026fb0-673b-4712-a41e-23f5112ba5ed'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, 'EME_RV_REF_TITOLO', 'Titolo', NULL, 'TEXT', 'NO', 10, NULL, 'SELECT eoi.title FROM eplusop.eu_organisation_individual eoi WHERE eoi.project_code = ''{project_code}'' AND eoi.organisation_id = (SELECT veop.organisation_id FROM eplusop.vw_eu_organisation_project veop WHERE veop.oid = ''{oid}'' AND veop.project_code = ''{project_code}'' LIMIT 1) AND (eoi.is_primary_contact_person = ''Y'' OR eoi.erasmus_coordinator_code IS NOT NULL) AND (eoi.is_deleted IS NULL OR eoi.is_deleted = 0) LIMIT 1', NULL, NULL, NULL, 'YES', '2026-02-18 10:47:31.564', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('0b47e588-14d9-4689-a691-2cc0d8adc55a'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, 'EME_RV_MAP_PDP_NUOVA_DURATA', 'Nuova Durata', NULL, 'NUMBER', 'NO', 18, NULL, 'SELECT CAST(p.duration_in_months AS TEXT) FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}'' LIMIT 1', NULL, NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'NO', 'YES')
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
VALUES('0b5389e4-76b4-4d72-b98b-e7db4375a7b5'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, 'EME_RV_CRO_CRL_EMAIL', 'Email', NULL, 'TEXT', 'YES', 50, NULL, 'SELECT eoi.email FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.920', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('0d1379dd-eaa4-4a69-b195-0955ae728562'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, 'EME_RV_KA210_MOTIVAZIONE', 'Motivazione', NULL, 'TEXT', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.091', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('0d230580-5f70-4a9f-8062-02b14ad25daf'::uuid, '1456dfdd-11d9-40e4-9809-54f9db6583e7'::uuid, 'EME_CHK_FM_MOTIVAZIONE_FORZA_MAGGIORE', 'È riportata una motivazione valida', NULL, 'BOOLEAN', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:46:07.937', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'EME_CHK_PARERE_MOTIVAZIONE', 'Se negativo, indicare perché', NULL, 'HIDDEN_TEXT', 'YES', 60, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 14:14:01.147', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('0e3b3281-c809-4f2c-b1b2-4f0ff4fa910f'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, 'EME_RV_MAP_CDIA_DATA_FINE', 'Nuova data fine attività', NULL, 'DATE', 'NO', 15, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('104d3b62-52a0-462f-9c10-6c940a4bd6fb'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CAO_RAGIONE_SOCIALE', 'Ragione Sociale', NULL, 'TEXT', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-27 15:26:05.830', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('12210b15-f712-48a3-987d-4df724dfdd0c'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, 'EME_RV_CDO_CIS_CITTA', 'Città', NULL, 'TEXT', 'YES', 30, NULL, 'SELECT veop.city FROM eplusop.vw_eu_organisation_project AS veop WHERE veop.oid = ''{oid}'' and veop.project_code = ''{project_code}'' and veop.role_code = ''APP'' AND veop.country_code in (''IT'', ''SM'')', NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.829', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('127b0509-9f4f-4549-9e8e-50f76cc4634c'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, 'EME_RV_REF_NOME', 'Nome', NULL, 'TEXT', 'YES', 20, NULL, 'SELECT eoi.first_name FROM eplusop.eu_organisation_individual eoi WHERE eoi.project_code = ''{project_code}'' AND eoi.organisation_id = (SELECT veop.organisation_id FROM eplusop.vw_eu_organisation_project veop WHERE veop.oid = ''{oid}'' AND veop.project_code = ''{project_code}'' LIMIT 1) AND (eoi.is_primary_contact_person = ''Y'' OR eoi.erasmus_coordinator_code IS NOT NULL) AND (eoi.is_deleted IS NULL OR eoi.is_deleted = 0) LIMIT 1', NULL, NULL, NULL, 'YES', '2026-02-18 10:47:31.586', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('16475596-7299-47cf-bbae-8aed587e0c13'::uuid, '80ad86fc-8de8-4d39-a215-d4b2d50974bf'::uuid, 'EME_CHK_SUB_NOME_PARTNER_SUB', 'Denominazione partner entrante', NULL, 'TEXT', 'YES', 70, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('16fb7b46-aad0-4c5f-ae77-af2ef91d6a25'::uuid, '3182be25-0eb2-4eaf-8e67-acba9a952d60'::uuid, 'EME_CHK_REF_TELEFONO', 'È riportato il nuovo numero di telefono', NULL, 'BOOLEAN', 'YES', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 11:22:09.918', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('1752c9f7-5bdd-404c-9160-5c5e9e24cc43'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, 'EME_RV_CDO_CO_ACCORPAMENTO_ENTI', 'Accorpamento di 2 enti', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-30 12:59:19.994', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('18494022-6bf6-4f8b-8c22-d639537ce879'::uuid, '80ad86fc-8de8-4d39-a215-d4b2d50974bf'::uuid, 'EME_CHK_SUB_OID_PARTNER_SUB', 'OID partner entrante', NULL, 'TEXT', 'YES', 90, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('1853585a-1ab0-42a4-a4ee-a7c4d130c385'::uuid, '1974bf0b-58d9-4f28-9489-8e861480a866'::uuid, 'EME_CHK_OLS_KA1_TELEFONO', 'È riportato il nuovo numero di telefono', NULL, 'BOOLEAN', 'YES', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 11:39:27.799', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('191c2d16-e285-41a6-8730-03003df90c86'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, 'EME_RV_MAP_SDP_RIPRESA_ATTIVITA', 'Data ripresa attività', NULL, 'DATE', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 11:04:58.808', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('19b0de19-40f4-42dd-84fc-0ba0e85a1ceb'::uuid, '30120099-1cec-4772-a71e-2c95d26dcd72'::uuid, 'EME_CHK_OID_ACCORPAMENTO_ENTI', 'È indicato l’accorpamento di due enti (se presente)', NULL, 'BOOLEAN', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 10:24:10.541', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('1a0c4533-fd26-4dad-a120-573571d09ede'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'EME_CHK_KA121_INT_AME_REDU_AMOUNT', 'Verifica dati requested reduction amount (EUR)', NULL, 'BOOLEAN', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:53:32.941', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('1a4bc703-03e0-44d8-ad8e-a1c7bc5991c8'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_COGNOME_RL', 'Cognome Rappr.Legale', NULL, 'TEXT', 'YES', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 11:53:34.615', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('1f12ecc8-4849-494e-9c60-499edefaea8e'::uuid, '7654523b-676f-415e-8608-4992a5362f3c'::uuid, 'EME_CHK_CA_SPESE_PARTNER_USC', 'È indicato se il partner uscente ha sostenuto spese', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:32:43.760', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('1f430b64-8f01-487e-90dc-d13d31222369'::uuid, '3182be25-0eb2-4eaf-8e67-acba9a952d60'::uuid, 'EME_CHK_REF_EMAIL', 'È riportata la nuova e-mail', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 11:22:09.897', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('2019f227-5ed6-4df7-86b4-ebc8ec5a7079'::uuid, '80ad86fc-8de8-4d39-a215-d4b2d50974bf'::uuid, 'EME_CHK_SUB_BUDGET_ASSEGNATO', 'Budget assegnato al partner entrante', NULL, 'NUMBER', 'NO', 110, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('229a4664-a37f-4aa4-a87e-837120bdb737'::uuid, 'ca6207e7-bd87-43be-a7b2-750781ed0c90'::uuid, 'EME_CHK_PU_OID_PARTNER_USCENTE', 'OID partner uscente', NULL, 'TEXT', 'YES', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('23ed0013-b684-41b0-b4ec-79ed9891d508'::uuid, 'ab37f546-282d-4251-810a-a0128e53a156'::uuid, 'EME_CHK_EU_DATI', 'I dati dell’organizzazione uscente risultano validi', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:55:12.443', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('255971f8-4f93-44fc-8b57-03667157ce49'::uuid, '8a3cb782-96ec-4776-a393-e49af9799416'::uuid, 'EME_CHK_RL_DOCUMENTI', 'È allegato il documento di nomina (decreto o verbale)', NULL, 'BOOLEAN', 'NO', 60, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 10:49:32.730', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('256d0647-c5af-4f78-8429-35ca8af46366'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, 'EME_RV_CEES_EE_OID', 'OID organizzazione entrante', NULL, 'TEXT', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 12:41:23.302', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('28cce7fd-ac8d-405f-adb5-35a29dc9df19'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_TELEFONO_RL', 'Telefono Rappr.Legale', NULL, 'TEXT', 'YES', 70, NULL, NULL, NULL, '^[+]?[0-9\s-]{8,20}$', 'Inserisci un numero di telefono valido (8-20 caratteri, può includere +, spazi e trattini)', 'YES', '2026-01-27 11:53:34.650', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('2915b302-4ff4-4ced-872c-eef2268dd36a'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_ASSETTO_ORS', 'I dati risultano coerenti con il sistema ORS', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.194', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('f1a2b3c4-5d6e-7f8a-9b0c-1d2e3f4a5b7d'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_CF_VALIDO', 'Codice Fiscale valido', NULL, 'BOOLEAN', 'NO', 35, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.199', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('a1b2c3d4-5e6f-7a8b-9c0d-1e2f3a4b5c6d'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_RAGIONE_SOCIALE_VALIDA', 'Ragione Sociale valida', NULL, 'BOOLEAN', 'NO', 36, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.200', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('b2c3d4e5-6f7a-8b9c-0d1e-2f3a4b5c6d7e'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_NATURA_GIURIDICA_VALIDA', 'Natura Giuridica valida', NULL, 'BOOLEAN', 'NO', 37, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.201', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('c3d4e5f6-7a8b-9c0d-1e2f-3a4b5c6d7e8f'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_IBAN_COMMERCIALE_VALIDO', 'Codice IBAN commerciale valido', NULL, 'BOOLEAN', 'NO', 45, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.202', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('d4e5f6a7-8b9c-0d1e-2f3a-4b5c6d7e8f9a'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_ISTITUTO_BANCARIO_VALIDO', 'Istituto Bancario valido', NULL, 'BOOLEAN', 'NO', 46, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.203', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('e5f6a7b8-9c0d-1e2f-3a4b-5c6d7e8f9a0b'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_INTESTATARIO_CONTO_VALIDO', 'c/c dell''Organizzazione – Intestatario del conto valido', NULL, 'BOOLEAN', 'NO', 47, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.204', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('f6a7b8c9-0d1e-2f3a-4b5c-6d7e8f9a0b1c'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_IBAN_TU_VALIDO', 'Codice IBAN TU valido', NULL, 'BOOLEAN', 'NO', 48, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.205', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('a7b8c9d0-1e2f-3a4b-5c6d-7e8f9a0b1c2d'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_DENOMINAZIONE_INDIRIZZO_VALIDA', 'Denominazione Indirizzo valida', NULL, 'BOOLEAN', 'NO', 49, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.206', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('b8c9d0e1-2f3a-4b5c-6d7e-8f9a0b1c2d3e'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_NUMERO_CIVICO_VALIDO', 'Numero Civico valido', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.207', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('c9d0e1f2-3a4b-5c6d-7e8f-9a0b1c2d3e4f'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_CITTA_VALIDA', 'Città valida', NULL, 'BOOLEAN', 'NO', 51, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.208', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('d0e1f2a3-4b5c-6d7e-8f9a-0b1c2d3e4f5a'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_PROVINCIA_VALIDA', 'Provincia valida', NULL, 'BOOLEAN', 'NO', 52, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.209', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('e1f2a3b4-5c6d-7e8f-9a0b-1c2d3e4f5a6b'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_NAZIONE_VALIDA', 'Nazione valida', NULL, 'BOOLEAN', 'NO', 53, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.210', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('f2a3b4c5-6d7e-8f9a-0b1c-2d3e4f5a6b7c'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_CAP_VALIDO', 'CAP valido', NULL, 'BOOLEAN', 'NO', 54, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.211', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('29a29de9-c9c4-45f5-a56d-dd13b48428a3'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, 'EME_RV_CEES_EED_MOTIVAZIONE', 'Motivazione', NULL, 'TEXT', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 12:44:43.492', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('2a2958f6-27b2-4062-ae48-bf0a7c42318a'::uuid, 'f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid, 'EME_RV_KA121_AME_INT_EXP_GRANT_ADDITIONAL_GRANT', 'Explanation for additional grant', NULL, 'HIDDEN_TEXT', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:11:11.241', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('2a69bfd3-ea26-4693-bd12-d10e99d6e1ea'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, 'EME_RV_CDO_CIS_CIVICO', 'Civico', NULL, 'TEXT', 'YES', 60, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 08:41:01.455', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('2b0bcff4-cd87-4448-8a20-f164d31934e6'::uuid, '8580d4b5-e3ba-44d6-9a7a-3bebc770b5e0'::uuid, 'EME_CHK_EU_PRESA_VISIONE', 'La variazione è stata visionata', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:56:51.164', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('2b84b824-f0ec-43f4-a9d7-aca2831fb786'::uuid, '4c975136-e001-4256-b0ea-8294a7bd5d3f'::uuid, 'EME_CHK_SUB_DATA_SUBENTRO', 'La data di ingresso risulta valida', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:59:05.360', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('2d313b2c-ffb9-4d9c-9c2d-ec21e96ddc35'::uuid, 'eef53a64-6230-431d-a191-bd6c0e1a307c'::uuid, 'EME_CHK_PEC_NUOVA_PEC', 'È riportato il nuovo indirizzo PEC', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:07:08.628', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('2d98541c-5bc1-40ad-99ce-7b9d41c19f81'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_NOME_PC', 'Nome Persona di contatto', NULL, 'TEXT', 'YES', 80, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 11:53:34.667', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('2f137740-522a-4dba-a92d-930422e923a8'::uuid, '7654523b-676f-415e-8608-4992a5362f3c'::uuid, 'EME_CHK_CA_INDICAZIONE_PARTNER', 'Sono indicati i partner rinunciatari (Paese, OID)', NULL, 'BOOLEAN', 'NO', 70, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:32:43.795', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('2f18e353-78c3-4559-aa9b-ccfd893c49ab'::uuid, '6b3a49aa-8b78-4faa-b3f4-7dfe5a2b4e13'::uuid, 'EME_CHK_CUP_ORS', 'Il CUP risulta valido', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:24:40.033', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('2fee2d6f-61f2-4917-b7b5-a9e8416b86dc'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, 'EME_RV_CDO_CD_OID_DA_MANTENERE', 'OID da mantenere', NULL, 'HIDDEN_TEXT', 'NO', 30, NULL, 'SELECT veop.oid FROM eplusop.vw_eu_organisation_project AS veop WHERE veop.project_code = ''{project_code}'' and veop.role_code = ''APP'' AND veop.country_code in (''IT'', ''SM'')', NULL, NULL, NULL, 'YES', '2026-03-27 16:28:03.706', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('3001c25f-606b-4290-bd4c-e319184c34ba'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_ALLEGATO', 'È presente un allegato valido (per organizzazioni non pubbliche)', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.174', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('30721eef-8d11-4084-a1a9-0450e31d58f8'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_COGNOME_PC', 'Cognome Persona di Contatto', NULL, 'TEXT', 'YES', 90, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 11:53:34.683', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('a1b2c3d4-e5f6-7890-abcd-ef1234567890'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_MAIL_PC', 'Mail Persona di Contatto', NULL, 'TEXT', 'YES', 100, NULL, NULL, NULL, '^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$', 'Inserisci un indirizzo email valido', 'YES', '2026-01-27 11:53:34.700', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('30fefd77-6b51-4cbf-8472-47058c37baf6'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, 'EME_RV_CEES_EE_PAESE', 'Paese organizzazione entrante', NULL, 'TEXT', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 12:41:23.285', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('31a69c81-f5e0-4f7c-8da3-37cc4109d47b'::uuid, '7a87e60c-b31e-4795-810f-ab18910e06a9'::uuid, 'EME_CHK_SOS_DATA_FINE', 'La nuova data di fine progetto rientra nella data limite prevista dal calendario europeo', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:43:40.046', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('32b80db6-1daa-4243-bb22-3c5d15245d12'::uuid, '620ecf4b-b840-4b18-95d1-581419a0c7f0'::uuid, 'EME_CHK_MOD_DATA_FINE', 'La nuova data di fine progetto rientra nella data limite prevista dal calendario europeo', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:39:47.062', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('b1c2d3e4-f5a6-4b7c-8d9e-0f1a2b3c4d5e'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, 'EME_RV_CEES_EU_DENOMINAZIONE', 'Denominazione organizzazione uscente', NULL, 'TEXT', 'YES', 5, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.049', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('3619079f-2ed2-4ce7-b4ec-962cfd76f914'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, 'EME_RV_CEES_EUD_DATA_DA', 'Data Uscente', NULL, 'DATE', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.021', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('37677353-e6a9-4172-8a3b-ed31f2ae47ac'::uuid, '7b8dadc0-115e-4360-b5b9-d9c2af5d8fb7'::uuid, 'EME_CHK_MOD_DATA_INIZIO', 'La nuova data di inizio progetto rientra nel periodo previsto dal calendario europeo', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:33:50.427', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('37f8b20a-d23b-48a6-80d7-9d7ad51c12b5'::uuid, 'b2e41fd7-6b6d-4663-b6e0-4977b33ecc8b'::uuid, 'EME_CHK_KA210_ALLEGATO', 'È incluso l’allegato di ripartizione', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:14:08.813', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('3b90cb7e-7a5e-4ee8-a6fb-8d90be6cf3d4'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'EME_CHK_KA121_INT_AME_REAL_COST_ITEMS', 'Verifica dati additional grant requested for real cost items (EUR)', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:53:32.926', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('3ba32a51-8b91-4866-846b-8805c1495258'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, 'EME_RV_CRO_CRL_TELEFONO', 'Telefono', NULL, 'TEXT', 'YES', 60, NULL, 'SELECT eoi.telephone FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.920', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('3bfbef4d-6287-4112-86ad-b915028967d9'::uuid, 'f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid, 'EME_RV_KA121_INT_AME_UNI_COST_ITEMS', 'Additional grant requested for unit cost items (EUR)', NULL, 'HIDDEN_TEXT', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:24:25.462', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('3f1a97b4-7b1e-487e-974e-f5eed1b8fb3e'::uuid, '8a3cb782-96ec-4776-a393-e49af9799416'::uuid, 'EME_CHK_RL_DATA_SERVIZIO', 'È riportata la nuova data di presa di servizio', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 10:49:32.694', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('400b8e4c-9168-41b2-b64c-79e45dcabcc7'::uuid, '3182be25-0eb2-4eaf-8e67-acba9a952d60'::uuid, 'EME_CHK_REF_COGNOME', 'È riportato il nuovo cognome', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 11:22:09.880', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('4282fb30-0873-46a3-ae2c-e144c94d7de2'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, 'EME_RV_CDO_CCB_IBAN_COMMERCIALE', 'Nuovo codice IBAN commerciale', NULL, 'TEXT', 'NO', 20, NULL, ' select p.de_testo from ops_doc_documento_dinamico_parti p join ops_prg_cnt_accordo_convenzione_documenti acd on acd.id = p.id_entita join ops_prg_cnt_accordi_convenzioni ac on acd.id_accordo_convenzione = ac.id join eu_project ep on ep."uuid" = ac.id_progetto where 0 = 0 and p.db_bookmark = ''iban'' and acd.cd_tipo = ''MOD'' and ep.project_code = ''{project_code}''', NULL, '^[A-Z]{2}\d{2}[A-Z0-9]{10,30}$', 'L’IBAN inserito non risulta valido. Assicurati di non aver commesso errori di digitazione.', 'YES', '2026-01-28 10:23:45.701', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('42ebc6fb-8719-4b28-9ff5-876adcf79392'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, 'EME_RV_OLS_TELEFONO', 'Telefono', NULL, 'TEXT', 'YES', 50, NULL, 'SELECT eoi.telephone FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-02-18 10:56:20.389', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('44444444-4444-4444-4444-444444444444'::uuid, '8a3cb782-96ec-4776-a393-e49af9799416'::uuid, 'EME_CHK_PARERE_MOTIVAZIONE', 'Se negativo, indicare perché', NULL, 'HIDDEN_TEXT', 'NO', 1010, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-10-28 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('444812fe-af38-41ee-89c1-6ec73e6b5e84'::uuid, '1fa6bf83-fddb-4336-bea4-cc8684fef747'::uuid, 'EME_CHK_IS_NUOVO_INDIRIZZO', 'È riportato il nuovo indirizzo completo', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 15:36:42.649', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('46d36921-ad0a-42e2-8532-5408a9b87789'::uuid, '1fa6bf83-fddb-4336-bea4-cc8684fef747'::uuid, 'EME_CHK_IS_VALIDITA_INDIRIZZO', 'L’indirizzo risulta valido', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 15:36:42.682', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('48979aa1-0f96-4c35-901e-7311530fd0bf'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, 'EME_RV_CDO_CCB_CC_INTESTATARIO', 'c/c dell’Organizzazione ', NULL, 'HIDDEN_TEXT', 'YES', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.902', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('4971fd03-4a98-4eb6-985a-628eabf51538'::uuid, 'f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid, 'EME_RV_KA121_INT_AME_REAL_COST_ITEMS', 'Additional grant requested for real cost items (EUR)', NULL, 'HIDDEN_TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:24:25.482', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('498494fe-a5a6-4bcc-be95-3913c346c783'::uuid, '30120099-1cec-4772-a71e-2c95d26dcd72'::uuid, 'EME_CHK_OID_NUOVO_OID_PRESENTE', 'È riportato il nuovo OID', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 10:24:10.541', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('4bac71ef-b54c-4413-a98f-5493be03ba7a'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, 'EME_RV_CRO_CRL_DATA_PRESA_SERVIZIO', 'Data presa servizio', NULL, 'DATE', 'YES', 110, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.920', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('4cff3bfc-20fc-4b25-91fa-f20919c176a9'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, 'EME_RV_REF_EMAIL', 'Email', NULL, 'TEXT', 'YES', 40, NULL, 'SELECT eoi.email FROM eplusop.eu_organisation_individual eoi WHERE eoi.project_code = ''{project_code}'' AND eoi.organisation_id = (SELECT veop.organisation_id FROM eplusop.vw_eu_organisation_project veop WHERE veop.oid = ''{oid}'' AND veop.project_code = ''{project_code}'' LIMIT 1) AND (eoi.is_primary_contact_person = ''Y'' OR eoi.erasmus_coordinator_code IS NOT NULL) AND (eoi.is_deleted IS NULL OR eoi.is_deleted = 0) LIMIT 1', NULL, NULL, NULL, 'YES', '2026-02-18 10:47:31.622', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('512906f1-c71d-4757-8d01-f5b627bbebd0'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, 'EME_RV_CDO_CIS_VIA', 'Indirizzo', NULL, 'TEXT', 'YES', 50, NULL, 'SELECT veop.street FROM eplusop.vw_eu_organisation_project AS veop WHERE veop.oid = ''{oid}'' and veop.project_code = ''{project_code}'' and veop.role_code = ''APP'' AND veop.country_code in (''IT'', ''SM'')', NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.829', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('536816be-9a93-4868-87e1-b01f71557b02'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'EME_RV_CMC_PU_DENOMINAZIONE', 'Denominazione Partner uscente', NULL, 'SELECT_QUERY', 'YES', 10, 'SELECT distinct veop.legal_name as label, veop.legal_name as value FROM eplusop.vw_eu_organisation_project AS veop where veop.role_code in (''APP'', ''PA'', ''CONSORTIA'') and veop.project_code = ''{project_code}''', 'SELECT STRING_AGG(DISTINCT ''['' || veop.legal_name || '']'', '', '') AS legal_names FROM eplusop.vw_eu_organisation_project veop WHERE veop.role_code IN (''APP'', ''PA'', ''CONSORTIA'') AND veop.project_code = ''{project_code}'';', NULL, NULL, NULL, 'YES', '2026-01-27 12:17:31.967', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('537cf4f1-9352-41a8-92ce-776715dbe37c'::uuid, '328371c7-4171-4c05-bc2c-87f1384f3a55'::uuid, 'EME_RV_KA121_AME_INT_OTH_REQ', 'Other requests', NULL, 'HIDDEN_TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:11:11.266', NULL, 'NO', NULL, 'YES', 'NO')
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
VALUES('55f32625-fe78-4747-9e20-22f0a234dad3'::uuid, 'eef53a64-6230-431d-a191-bd6c0e1a307c'::uuid, 'EME_CHK_PEC_ORS_PEC', 'I dati risultano coerenti con il sistema ORS', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:07:08.663', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('5695dcae-982f-49b5-9816-e7126b3939e0'::uuid, '1974bf0b-58d9-4f28-9489-8e861480a866'::uuid, 'EME_CHK_OLS_KA1_NOME', 'È riportato il nuovo nome', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 11:39:27.689', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('569e45ce-d54c-4c68-aec4-a5298638f7ba'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, 'EME_RV_REF_COGNOME', 'Cognome', NULL, 'TEXT', 'YES', 30, NULL, 'SELECT eoi.last_name FROM eplusop.eu_organisation_individual eoi WHERE eoi.project_code = ''{project_code}'' AND eoi.organisation_id = (SELECT veop.organisation_id FROM eplusop.vw_eu_organisation_project veop WHERE veop.oid = ''{oid}'' AND veop.project_code = ''{project_code}'' LIMIT 1) AND (eoi.is_primary_contact_person = ''Y'' OR eoi.erasmus_coordinator_code IS NOT NULL) AND (eoi.is_deleted IS NULL OR eoi.is_deleted = 0) LIMIT 1', NULL, NULL, NULL, 'YES', '2026-02-18 10:47:31.605', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('57cf7e53-c8d8-4afc-a850-6bef95570807'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, 'EME_RV_MAP_PDP_DURATA_PROROGA', 'Mesi in aggiunta', NULL, 'NUMBER', 'YES', 10, NULL, NULL, NULL, '^[1-9]\d*$', 'Il valore deve essere un numero intero positivo maggiore di zero', 'YES', '2026-01-23 16:53:09.141', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('5b0930a4-1cd7-4fed-ba92-7f27ebc26717'::uuid, '7654523b-676f-415e-8608-4992a5362f3c'::uuid, 'EME_CHK_CA_DENOM_PARTNER_USC', ' È riportata la denominazione del partner uscente', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:32:43.684', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('5b55b3fb-fca0-4fab-9d70-a34d20ea1185'::uuid, '7654523b-676f-415e-8608-4992a5362f3c'::uuid, 'EME_CHK_CA_DATA_RINUNCIA', 'È riportata la data della rinuncia', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:32:43.742', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('5b7587a5-8806-4922-b49d-3d06c58853b3'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'EME_CHK_KA121_INT_AME_PROP_MONTHS', 'Verifica Proroga : Requested prolongation to 24 months', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:54:50.307', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('609e97f1-a381-4dbf-81c9-c76a3c927c73'::uuid, '80ad86fc-8de8-4d39-a215-d4b2d50974bf'::uuid, 'EME_CHK_SUB_PAESE_PARTNER_SUB', 'Paese partner entrante', NULL, 'SELECT_QUERY', 'NO', 80, 'SELECT TRIM(amtn.nm_nazione) as lable, TRIM(amtn.nm_nazione) as value FROM eplusop.apl_mtd_trt_nazioni AS amtn order by value', NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('60e4cba1-ed81-4798-a2c6-23febe813378'::uuid, '1974bf0b-58d9-4f28-9489-8e861480a866'::uuid, 'EME_CHK_OLS_KA1_DATA_SERVIZIO', 'È riportata la nuova data di presa di servizio', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 11:39:27.833', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('61c2a8ad-0ca9-499c-9ed4-0121dcd6e6db'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, 'EME_RV_OLS_NOME', 'Nome', NULL, 'TEXT', 'YES', 20, NULL, 'SELECT eoi.first_name FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-02-18 10:56:20.338', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('61cfbe7a-2e7d-400c-9f68-8e04833c1ca3'::uuid, 'fb81e64d-b1e0-4569-bc27-856612fa99d2'::uuid, 'EME_RV_KA121_AME_INT_REQ_PROL', 'Requested prolongation to 24 months ', NULL, 'HIDDEN_TEXT', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:19:57.867', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('62f9e287-b16e-47ab-ac95-1af0686d73cd'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, 'EME_RV_CRO_CRL_TITOLO', 'Titolo', NULL, 'TEXT', 'NO', 20, NULL, 'SELECT eoi.title FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-01-27 10:13:07.376', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('63153a3d-70dd-4854-b53c-5ca0cb7f636f'::uuid, '620ecf4b-b840-4b18-95d1-581419a0c7f0'::uuid, 'EME_CHK_MOD_MOTIVAZIONE', ' La motivazione risulta valida', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:39:47.079', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('6436a698-6b89-4846-b0bb-07e55cd49069'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, 'EME_RV_CDO_CCB_IBAN_TU', 'Codice IBAN TU', NULL, 'TEXT', 'NO', 10, 'SELECT cd_iban as lable, cd_iban as value FROM eu_ang_ext_iban_tesoreria_unica where cd_iban like ''%TU%'' ORDER BY lable
', 'SELECT tess.cd_iban FROM eplusop.eu_ang_ext_organizzazioni eaeo JOIN eplusop.eu_ang_ext_iban_tesoreria_unica tess ON tess.id = eaeo.id_tesoreria_unica WHERE eaeo.oid = ''{oid}''', NULL, '^IT\d{2}[A-Z]{1}\d{10}TU[A-Z0-9]{10}$', 'L’IBAN inserito non risulta valido. Assicurati di non aver commesso errori di digitazione.', 'YES', '2026-03-23 12:30:13.756', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('64fb5094-8970-482c-a499-9659bc8db6cf'::uuid, '60650797-a202-401e-8357-96a2d1c80f97'::uuid, 'EME_RV_KA121_INT_AME_REQ_EXPL', 'Reduction request explanation', NULL, 'HIDDEN_TEXT', 'NO', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:24:25.731', NULL, 'NO', NULL, 'YES', 'NO')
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
VALUES('66666666-6666-6666-6666-666666666666'::uuid, '1974bf0b-58d9-4f28-9489-8e861480a866'::uuid, 'EME_CHK_PARERE_MOTIVAZIONE', 'Se negativo, indicare perché', NULL, 'HIDDEN_TEXT', 'NO', 1010, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-10-28 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('67620291-94ed-49ea-94e6-c245ea93ca4a'::uuid, 'dcd9ecf2-117d-430a-a64d-6d91b49bbfb9'::uuid, 'EME_CHK_KA220_ALLEGATO', 'È incluso l’allegato di ripartizione', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:18:34.581', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('67e0ecca-aada-4dda-8c05-9afbee9ccbc5'::uuid, '57ffbdb1-b942-44d7-9521-e88cecf42a2a'::uuid, 'EME_CHK_RIN_FL_SOSTITUZIONE', 'Sostituzione con un nuovo partner', NULL, 'BOOLEAN', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('68363f64-435e-47aa-9375-810360ba3648'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, 'EME_RV_MAP_PDP_MOTIVAZIONE', 'Motivazione', NULL, 'TEXT', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 11:00:05.933', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('697b4d35-5888-4b48-8b63-ba0e463e71a0'::uuid, '7b8dadc0-115e-4360-b5b9-d9c2af5d8fb7'::uuid, 'EME_CHK_MOD_ACCORDO_PARTNER', 'Risulta presente un accordo tra i partner', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:33:50.481', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('6986898c-87df-4d4a-bb56-26adf1f5f079'::uuid, '80ad86fc-8de8-4d39-a215-d4b2d50974bf'::uuid, 'EME_CHK_SUB_FL_DATA_SUB_COERENTE', 'Data ingresso coerente con decorrenza emendamento', NULL, 'BOOLEAN', 'NO', 117, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('69a893c8-fabb-4155-887b-1e87897a5b53'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, 'EME_RV_CDO_CCB_DICHIARO_ORS', 'Dichiaro che i dati in ORS sono stati aggiornati', NULL, 'BOOLEAN', 'YES', 1000, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-01-30 13:13:02.745', NULL, 'NO', NULL, 'NO', 'YES')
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
VALUES('6b6810e0-8d74-4535-9615-74ddb18e1cbe'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, 'EME_RV_CRO_CRL_POSIZIONE', 'Posizione – (esempio: Responsabile Ufficio Mobilità per Studio)', NULL, 'TEXT', 'NO', 100, NULL, 'SELECT eoi.position FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-01-27 10:23:34.238', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('6c653f26-58ed-4924-a2c2-a909b798daa7'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_COMPONENTI_PARTENARIATO', 'È verificato il rispetto del numero minimo di componenti del partenariato', NULL, 'BOOLEAN', 'NO', 80, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:44:59.307', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('6e8e342c-2f1b-49d2-a765-98bca42303ae'::uuid, '80ad86fc-8de8-4d39-a215-d4b2d50974bf'::uuid, 'EME_CHK_SUB_FL_SUB_OID_VALIDO', 'OID partner entrante verificato su ORS', NULL, 'BOOLEAN', 'NO', 116, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('703a4bf2-3633-4fbd-a050-3fb12ac75fa1'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'EME_CHK_KA121_INT_AME_UNIT_COST_ITEMS', 'Verifica dati additional grant requested for unit cost items (EUR)', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:53:32.908', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('7333ddf9-d8ca-426d-80b3-1bfdab47a6c0'::uuid, 'd6576b62-f7cf-499f-889b-e85b1730cfd3'::uuid, 'EME_RV_KA121_AME_INT_EXP_GRANT_PROL', 'Explanation for additional grant and prolongation', NULL, 'HIDDEN_TEXT', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:11:11.241', NULL, 'NO', NULL, 'YES', 'NO')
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
VALUES('73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'EME_CHK_PARERE', 'Parere', NULL, 'SELECT_QUERY', 'YES', 20, 'SELECT ''Positivo'' AS lable, ''Positivo'' AS value UNION SELECT ''Negativo'', ''Negativo'';', NULL, NULL, NULL, NULL, 'YES', '2026-03-10 14:14:01.147', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('7662ca3d-5c28-4bd4-a1e9-dc2dfce23033'::uuid, '6b3a49aa-8b78-4faa-b3f4-7dfe5a2b4e13'::uuid, 'EME_CHK_CUP_NUOVO_CUP', 'È riportato il nuovo CUP', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:24:40.016', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('7832cc8e-dc75-4381-af09-6f780fb92bf9'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_DENOMINAZIONE', 'Denominazione partner entrante', NULL, 'TEXT', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 11:53:34.537', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('7a010a1b-7f3d-488e-8ffa-1814c687c9f8'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'EME_CHK_DEN_FIRMA_RL_DELEGATO', 'La richiesta è firmata dal Rappresentante Legale o Delegato', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-10-21 09:51:00.000', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('7a8466c6-1169-46f7-8872-de5be594c187'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, 'EME_RV_OLS_TITOLO', 'Titolo', NULL, 'TEXT', 'NO', 10, NULL, 'SELECT eoi.title FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-02-18 10:56:20.317', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('7be60717-08e2-44c3-be4a-5489b690d028'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_DATA_DA', 'Data di ingresso', NULL, 'DATE', 'YES', 110, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.991', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('7c45ae13-3330-44fa-a2dc-6562a0e9fdb8'::uuid, '7654523b-676f-415e-8608-4992a5362f3c'::uuid, 'EME_CHK_CA_RINUNCIA_FIRMATA', 'La rinuncia è firmata dal rappresentante legale', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:32:43.706', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('7d1ba3ba-379f-4949-ba0d-40a3d1d3b326'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, 'EME_RV_CDO_CCB_ISTITUTO_BANCARIO', 'Istituto Bancario', NULL, 'HIDDEN_TEXT', 'YES', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 08:53:57.439', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('7d7bcbb9-8e74-467d-91c2-91613bb9d184'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'EME_RV_CMC_PU_MOTIVAZIONE', 'Motivazione (N.B. inserire indicazione se gli Obiettivi del progetto sono mantenuti o migliorati )', NULL, 'TEXT', 'YES', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 12:17:32.044', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('7d9f3798-1116-4609-bc54-da52d4c1ac12'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_BUDGET', 'È indicato il budget assegnato', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:44:29.935', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('7e55f3ce-4aa5-4285-b343-697b532d802b'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'EME_RV_CMC_PU_PAESE', 'Paese', NULL, 'SELECT_QUERY', 'YES', 20, 'SELECT distinct veop.country_desc as label, veop.country_desc as value FROM eplusop.vw_eu_organisation_project AS veop where veop.role_code in (''APP'', ''PA'', ''CONSORTIA'') and veop.project_code = ''{project_code}''', NULL, NULL, NULL, NULL, 'YES', '2026-01-27 12:17:31.987', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('7f744a7b-08b0-4ea8-ae11-564df6195df1'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'EME_RV_CMC_PU_SPESE_SOSTENUTE', 'Eventuali spese già sostenute dal partner', NULL, 'TEXT', 'YES', 60, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 12:17:32.062', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('9a1b2c3d-4e5f-6789-0abc-def123456789'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'EME_RV_CMC_PU_ACCORDO', 'Accordo tra i partner', NULL, 'TEXT', 'YES', 70, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-16 17:38:00.000', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('7fa4cdd8-347d-418f-8c0b-a66b4baa1b5d'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_OBIETTIVI', 'Accordo tra i partner (obbligatoria per ka2)', NULL, 'TEXT', 'NO', 130, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 12:04:02.979', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('7fd2e3fb-e292-455e-aed8-d916d5b1c70e'::uuid, '7a87e60c-b31e-4795-810f-ab18910e06a9'::uuid, 'EME_CHK_SOS_OBIETTIVI', 'Gli obiettivi del progetto risultano mantenuti o migliorati', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:43:40.064', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('802d79b3-6d70-4294-9b81-74de56bfcf37'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'EME_RV_CMC_PU_OID', 'OID', NULL, 'SELECT_QUERY', 'YES', 30, 'SELECT distinct veop."oid" as label, veop."oid" as value FROM eplusop.vw_eu_organisation_project AS veop where veop.role_code in (''APP'', ''PA'', ''CONSORTIA'') and veop.project_code = ''{project_code}''', NULL, NULL, NULL, NULL, 'YES', '2026-01-27 12:17:32.005', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('81cfc47d-af37-472a-a78d-1d119e4d8474'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, 'EME_RV_MAP_CDIA_ACCORDO', 'Accordo tra i partner', NULL, 'TEXT', 'YES', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 10:56:35.137', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('8216e095-b329-416d-9b65-685441d8b037'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_MOTIVAZIONE', 'Motivazione (N.B. inserire indicazione se gli Obiettivi del progetto sono mantenuti o migliorati)', NULL, 'TEXT', 'YES', 120, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 12:04:02.944', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('8249d65d-9738-4d6f-bc5e-7fa4ee1093fb'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'Nazione', NULL, 'SELECT_QUERY', 'YES', 10, 'SELECT TRIM(amtn.nm_nazione) as lable, TRIM(amtn.nm_nazione) as value FROM eplusop.apl_mtd_trt_nazioni AS amtn order by value', 'SELECT veop.country_desc FROM eplusop.vw_eu_organisation_project AS veop WHERE veop.oid = ''{oid}'' and veop.project_code = ''{project_code}'' and veop.role_code = ''APP'' AND veop.country_code in (''IT'', ''SM'')', 'ITALIA', NULL, NULL, 'YES', '2026-01-23 16:53:08.829', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('8270a389-954d-4a8f-b748-5222064a7e43'::uuid, 'dcd9ecf2-117d-430a-a64d-6d91b49bbfb9'::uuid, 'EME_CHK_KA220_MOTIVAZIONE', 'È riportata una motivazione valida', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:18:34.547', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('82c7e5ef-1ab7-4981-badc-f6f59608304d'::uuid, '4c975136-e001-4256-b0ea-8294a7bd5d3f'::uuid, 'EME_CHK_SUB_DATI_VALIDI', 'I dati dell’organizzazione entrante risultano validi (denominazione, città, OID)', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:59:05.342', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('84c08501-52ee-4657-bfbf-e55a2970ae2d'::uuid, '7654523b-676f-415e-8608-4992a5362f3c'::uuid, 'EME_CHK_CA_RIPARTIZIONE_BUDGET', 'È indicata la nuova ripartizione del budget', NULL, 'BOOLEAN', 'NO', 110, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:32:43.865', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('89f3e679-a73d-486f-8824-ed6e2c98cc5c'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_FIRMA_RL', 'Il mandato è firmato dal rappresentante legale del partner entrante', NULL, 'BOOLEAN', 'NO', 60, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:44:59.272', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('8a284f96-953f-4ca8-8227-75568f6537c0'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, 'EME_RV_MAP_RFM_MOTIVAZIONE', 'Motivazione', NULL, 'TEXT', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.217', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('8af422c3-1c89-4d5d-8085-860ee1b6ed3f'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, 'EME_RV_CRO_CRL_NOME', 'Nome', NULL, 'TEXT', 'YES', 30, NULL, 'SELECT eoi.first_name FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.920', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('8b0b385e-adb8-4c18-abb2-44754310a5a0'::uuid, '80ad86fc-8de8-4d39-a215-d4b2d50974bf'::uuid, 'EME_CHK_SUB_FL_SUB_ELEGGIBILE', 'Partner entrante eleggibile per la KA', NULL, 'BOOLEAN', 'NO', 115, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('8c047efb-7066-4069-87e9-3027f3804abd'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, 'EME_RV_MAP_CDIA_MESI', 'Durata in mesi del Progetto', NULL, 'TEXT', 'NO', 25, NULL, 'SELECT CAST(p.duration_in_months AS TEXT) FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}'' LIMIT 1', NULL, '^\d+$', 'Il numero di mesi non può essere negativo', 'YES', '2026-01-27 10:53:38.763', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('8ca662c5-f0b3-47d1-a5ae-bd48ec9d5be7'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, 'EME_RV_CDO_CIS_DICHIARO_ORS', 'Dichiaro che i dati in ORS sono stati aggiornati', NULL, 'BOOLEAN', 'YES', 1000, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-01-23 16:53:08.829', NULL, 'NO', NULL, 'NO', 'YES')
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
VALUES('b1c2d3e4-f5a6-7890-abcd-ef1234567891'::uuid, '7654523b-676f-415e-8608-4992a5362f3c'::uuid, 'EME_CHK_CA_FL_ACCORDO_VALIDO', 'Accordo tra i partner valido', NULL, 'BOOLEAN', 'NO', 140, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:32:43.900', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('c2d3e4f5-a6b7-8901-bcde-f12345678912'::uuid, '7654523b-676f-415e-8608-4992a5362f3c'::uuid, 'EME_CHK_CA_FL_ALLEGATO_RINUNCIA', 'Allegato rinuncia formale del partner uscente presente', NULL, 'BOOLEAN', 'NO', 141, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:32:43.900', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('8d3e1e12-23ff-46b5-a7cd-02b191128093'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_TELEFONO_PC', 'Telefono Persona di Contatto', NULL, 'TEXT', 'YES', 100, NULL, NULL, NULL, '^[+]?[0-9\s-]{8,20}$', 'Inserisci un numero di telefono valido (8-20 caratteri, può includere +, spazi e trattini)', 'YES', '2026-01-27 11:53:34.700', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('8d473d8d-81bc-4f08-97e3-8d58a4958edb'::uuid, 'eef53a64-6230-431d-a191-bd6c0e1a307c'::uuid, 'EME_CHK_PEC_VALIDA', 'L’indirizzo PEC risulta valido', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:07:08.646', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('8d879c30-6a42-41df-a2a3-ff4c778299b0'::uuid, 'a4307430-1b06-4ccb-8786-94e449bbab16'::uuid, 'EME_CHK_DEN_ORS_DENOMINAZIONE', 'I dati risultano coerenti con il sistema ORS', NULL, 'BOOLEAN', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 14:40:17.229', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('f1a2b3c4-5d6e-7f8a-9b0c-1d2e3f4a5b6c'::uuid, 'a4307430-1b06-4ccb-8786-94e449bbab16'::uuid, 'EME_CHK_DEN_ACCORPAMENTO_VALIDO', 'Accorpamento di 2 Enti valido', NULL, 'BOOLEAN', 'NO', 25, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-18 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('9047f918-22e8-40b2-a071-3d6305402f76'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, 'EME_RV_KA220_ACCORDO', 'Accordo', NULL, 'TEXT', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.107', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('90b243a2-93a4-4b84-9fea-fd5cd78a1d5f'::uuid, '80ad86fc-8de8-4d39-a215-d4b2d50974bf'::uuid, 'EME_CHK_SUB_DATA_SUBENTRO', 'Data di ingresso', NULL, 'DATE', 'NO', 100, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('9288edd0-7892-4831-8572-15bd5290dff5'::uuid, '7a87e60c-b31e-4795-810f-ab18910e06a9'::uuid, 'EME_CHK_SOS_DATA_RIPRESA', 'La data di ripresa attività rientra nel periodo previsto dal calendario europeo', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:43:40.027', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('9740402e-747a-4766-a927-6f382dc4d681'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_DENOM_PARTNER_SUB', 'È riportata la denominazione del partner entrante', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:44:29.856', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('979ed9db-6ed3-4557-aedb-c4d3d180942a'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_NOME_RL', 'Nome Rappr.Legale', NULL, 'TEXT', 'YES', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 11:53:34.596', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('97ce8d86-6780-4aae-b2a4-7a5fac8f43d4'::uuid, '1456dfdd-11d9-40e4-9809-54f9db6583e7'::uuid, 'EME_CHK_FM_ALLEGATI', 'Sono presenti eventuali allegati validi', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:46:07.919', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('97fe66ed-ac48-4da2-9e8c-64f90a902e86'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, 'EME_RV_MAP_SDP_DURATA_SOSPENSIONE', 'Data inizio sospensione', NULL, 'DATE', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.157', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('9b6c8201-8109-4685-9599-b6c114659c91'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, 'EME_RV_OLS_POSIZIONE', 'Posizione', NULL, 'TEXT', 'NO', 90, NULL, 'SELECT eoi.position FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-02-18 10:56:20.533', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('9bfbd0e1-a8ed-46eb-b460-2845c0c3363e'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, 'EME_RV_CDO_CIP_INDIRIZZO_PEC', 'Nuovo Indirizzo PEC', NULL, 'TEXT', 'YES', 10, NULL, 'SELECT eaeo.ml_pec FROM eplusop.eu_ang_ext_organizzazioni eaeo WHERE eaeo.oid = ''{oid}''', NULL, '[^\s@]+@[^\s@]+$', 'Assicurarsi che sia presente il carattere @ e nessuno spazio', 'YES', '2026-01-23 16:53:08.887', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('9ffdbd08-2b23-4308-a575-3bbc4cf0b161'::uuid, 'a4307430-1b06-4ccb-8786-94e449bbab16'::uuid, 'EME_CHK_DEN_DOCUMENTO_SUPPORTO', 'È presente documentazione a supporto', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 10:21:33.984', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('a152beed-0d70-4c13-9754-181b7353f52c'::uuid, '7654523b-676f-415e-8608-4992a5362f3c'::uuid, 'EME_CHK_CA_COERENZA_DATE', 'Le date risultano coerenti', NULL, 'BOOLEAN', 'NO', 90, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:32:43.831', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, 'EME_RV_MAP_PDP_DATA_INIZIO', 'Data Inizio Progetto', NULL, 'DATE', 'NO', 15, NULL, 'SELECT TO_CHAR(p.project_start_date, ''DD/MM/YYYY'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}'' LIMIT 1', NULL, NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('a42b9408-ab2a-4cf1-8075-d7d3c939dd40'::uuid, '1fa6bf83-fddb-4336-bea4-cc8684fef747'::uuid, 'EME_CHK_IS_ORS_INDIRIZZO', 'I dati risultano coerenti tra sistema MyErasmus e sistema ORS', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 15:36:42.700', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('a483a439-5671-434f-9658-36670fab6f41'::uuid, 'b2e41fd7-6b6d-4663-b6e0-4977b33ecc8b'::uuid, 'EME_CHK_KA210_MOTIVAZIONE', 'È riportata una motivazione valida', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:14:08.776', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('a6637a82-d83a-4603-ab94-066eb14ae775'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, 'EME_RV_REF_POSIZIONE', 'Posizione', NULL, 'TEXT', 'NO', 90, NULL, 'SELECT eoi.position FROM eplusop.eu_organisation_individual eoi WHERE eoi.project_code = ''{project_code}'' AND eoi.organisation_id = (SELECT veop.organisation_id FROM eplusop.vw_eu_organisation_project veop WHERE veop.oid = ''{oid}'' AND veop.project_code = ''{project_code}'' LIMIT 1) AND (eoi.is_primary_contact_person = ''Y'' OR eoi.erasmus_coordinator_code IS NOT NULL) AND (eoi.is_deleted IS NULL OR eoi.is_deleted = 0) LIMIT 1', NULL, NULL, NULL, 'YES', '2026-02-18 10:47:31.708', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff01'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CIP_INDIRIZZO_PEC', 'Indirizzo PEC', NULL, 'TEXT', 'YES', 60, NULL, 'SELECT eaeo.ml_pec FROM eplusop.eu_ang_ext_organizzazioni eaeo WHERE eaeo.oid = ''{oid}''', NULL, '[^\s@]+@[^\s@]+$', 'Assicurarsi che sia presente il carattere @ e nessuno spazio', 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff02'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CCB_IBAN_TU', 'Codice IBAN TU', NULL, 'TEXT', 'NO', 70, 'SELECT cd_iban as lable, cd_iban as value FROM eu_ang_ext_iban_tesoreria_unica where cd_iban like ''%TU%'' ORDER BY lable', 'SELECT tess.cd_iban FROM eplusop.eu_ang_ext_organizzazioni eaeo JOIN eplusop.eu_ang_ext_iban_tesoreria_unica tess ON tess.id = eaeo.id_tesoreria_unica WHERE eaeo.oid = ''{oid}''', NULL, '^IT\d{2}[A-Z]{1}\d{10}TU[A-Z0-9]{10}$', 'L''IBAN inserito non risulta valido. Assicurati di non aver commesso errori di digitazione.', 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff03'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CCB_IBAN_COMMERCIALE', 'Codice IBAN commerciale', NULL, 'TEXT', 'NO', 80, NULL, ' select p.de_testo from ops_doc_documento_dinamico_parti p join ops_prg_cnt_accordo_convenzione_documenti acd on acd.id = p.id_entita join ops_prg_cnt_accordi_convenzioni ac on acd.id_accordo_convenzione = ac.id join eu_project ep on ep."uuid" = ac.id_progetto where 0 = 0 and p.db_bookmark = ''iban'' and acd.cd_tipo = ''MOD'' and ep.project_code = ''{project_code}''', NULL, '^[A-Z]{2}\d{2}[A-Z0-9]{10,30}$', 'L''IBAN inserito non risulta valido. Assicurati di non aver commesso errori di digitazione.', 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff04'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'Intestatario del conto coincidente con l’Organizzazione beneficiario', NULL, 'BOOLEAN', 'NO', 100, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'NO', 'YES')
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
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff05'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CCB_CC_INTESTATARIO', 'c/c dell''Organizzazione ', NULL, 'HIDDEN_TEXT', 'NO', 110, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff06'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CCB_ISTITUTO_BANCARIO', 'Istituto Bancario', NULL, 'HIDDEN_TEXT', 'NO', 120, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff08'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'Nazione', NULL, 'SELECT_QUERY', 'YES', 140, 'SELECT TRIM(amtn.nm_nazione) as lable, TRIM(amtn.nm_nazione) as value FROM eplusop.apl_mtd_trt_nazioni AS amtn order by value', 'SELECT veop.country_desc FROM eplusop.vw_eu_organisation_project AS veop WHERE veop.oid = ''{oid}'' and veop.project_code = ''{project_code}'' and veop.role_code = ''APP'' AND veop.country_code in (''IT'', ''SM'')', 'ITALIA', NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff09'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CIS_PROVINCIA', 'Provincia', NULL, 'SELECT_QUERY', 'YES', 150, 'SELECT amtp.cd_sigla as label, TRIM(amtp.nm_provincia) as value FROM eplusop.apl_mtd_trt_province AS amtp order by TRIM(amtp.nm_provincia)', NULL, NULL, NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff0a'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CIS_CITTA', 'Città', NULL, 'TEXT', 'YES', 160, NULL, 'SELECT veop.city FROM eplusop.vw_eu_organisation_project AS veop WHERE veop.oid = ''{oid}'' and veop.project_code = ''{project_code}'' and veop.role_code = ''APP'' AND veop.country_code in (''IT'', ''SM'')', NULL, NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff0b'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CIS_VIA', 'Indirizzo', NULL, 'TEXT', 'YES', 170, NULL, 'SELECT veop.street FROM eplusop.vw_eu_organisation_project AS veop WHERE veop.oid = ''{oid}'' and veop.project_code = ''{project_code}'' and veop.role_code = ''APP'' AND veop.country_code in (''IT'', ''SM'')', NULL, NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff0c'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CIS_CIVICO', 'Civico', NULL, 'TEXT', 'YES', 180, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff0d'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CIS_CAP', 'CAP ', NULL, 'TEXT', 'YES', 190, NULL, 'SELECT veop.postal_code FROM eplusop.vw_eu_organisation_project AS veop WHERE veop.oid = ''{oid}'' and veop.project_code = ''{project_code}'' and veop.role_code = ''APP'' AND veop.country_code in (''IT'', ''SM'')', NULL, NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('aaca9bb0-93f9-43f7-846b-16c39e0ba637'::uuid, '3182be25-0eb2-4eaf-8e67-acba9a952d60'::uuid, 'EME_CHK_REF_NOME', 'È riportato il nuovo nome', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 11:22:09.860', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('ace02817-8446-419e-9c37-0b5f6de6a33c'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, 'EME_RV_CEES_EE_DENOMINAZIONE', 'Denominazione organizzazione entrante', NULL, 'TEXT', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.049', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('ade6a48f-3e1f-4912-b7cc-faa547db553f'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, 'EME_RV_OLS_COGNOME', 'Cognome', NULL, 'TEXT', 'YES', 30, NULL, 'SELECT eoi.last_name FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-02-18 10:56:20.355', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('af33754f-64ae-4ea3-afc9-a23caa422e32'::uuid, '7bf037d6-2c7a-4fc0-9fb5-0edee2c333c0'::uuid, 'EME_CHK_IBAN_NUOVO_IBAN', 'È riportato il nuovo IBAN commerciale o IBAN TU', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:18:01.441', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('afd5bc9f-f51a-4a63-ac3d-4af875fc2194'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_DATI_COMPLETI', 'La richiesta è completa di tutti i dati dell’organizzazione', NULL, 'BOOLEAN', 'YES', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:44:29.916', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('b02ee03a-295b-4272-b9c3-efb0bb5271d2'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, 'EME_RV_CUP_NUOVO_CUP', 'Nuovo Cup', NULL, 'TEXT', 'YES', 10, NULL, 'select p.de_testo from ops_doc_documento_dinamico_parti p join ops_prg_cnt_accordo_convenzione_documenti acd on acd.id = p.id_entita join ops_prg_cnt_accordi_convenzioni ac on acd.id_accordo_convenzione = ac.id join eu_project ep on ep."uuid" = ac.id_progetto where 0 = 0 and p.db_bookmark = ''cup'' and acd.cd_tipo = ''MOD'' and ep.project_code = ''{project_code}''', NULL, NULL, NULL, 'YES', '2026-02-18 11:00:34.879', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('b1938559-0c20-4143-9871-d140782da6c9'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CAO_CODICE_FISCALE', 'codice fiscale', NULL, 'TEXT', 'NO', 10, NULL, 'SELECT eaeo.cd_codice_fisc_piva FROM eplusop.eu_ang_ext_organizzazioni eaeo WHERE eaeo.oid = ''{oid}''', NULL, '^\d{11}$', 'Codice fiscale non valido. Per le organizzazioni sono richieste 11 cifre numeriche.', 'YES', '2026-01-23 16:53:08.873', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('b2c3d4e5-f6a7-4b5c-9d0e-1f2a3b4c5d6e'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, 'EME_RV_MAP_PDP_DATA_FINE', 'Nuova Data Fine Progetto', NULL, 'DATE', 'NO', 20, NULL, 'SELECT TO_CHAR(p.project_start_date + p.duration_in_months * INTERVAL ''1 month'' - INTERVAL ''1 day'', ''DD/MM/YYYY'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}'' LIMIT 1', NULL, NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('b3529a6a-d381-4930-9f35-7a804504799b'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, 'EME_RV_CRO_CRL_COGNOME', 'Cognome', NULL, 'TEXT', 'YES', 40, NULL, 'SELECT eoi.last_name FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.920', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('b5f594d2-115e-476b-82b0-403d870e3f10'::uuid, '57ffbdb1-b942-44d7-9521-e88cecf42a2a'::uuid, 'EME_CHK_RIN_FL_RINUNCIA_SEMPLICE', 'Rinuncia del partner senza sostituzione', NULL, 'BOOLEAN', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('b81362e7-bbd8-45f1-9591-7e9934e0129f'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'Intestatario del conto coincidente con l’Organizzazione beneficiario', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-01-23 16:53:08.902', NULL, 'NO', NULL, 'NO', 'YES')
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
VALUES('b93fdd93-45b8-42ab-899f-71f17b95595f'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, 'EME_RV_KA220_MOTIVAZIONE', 'Motivazione', NULL, 'TEXT', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.107', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('bb39fb24-588b-41a0-aad0-293d3e037b08'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, 'EME_RV_CEES_EED_DATA_DA', 'Data di ingresso', NULL, 'DATE', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.074', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('bef1e5e8-800f-4928-855f-c230e2735058'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, 'EME_RV_MAP_SDP_MOTIVAZIONE', 'Motivazione (N.B. inserire indicazione se gli Obiettivi del progetto sono mantenuti o migliorati)', NULL, 'TEXT', 'YES', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 11:04:58.846', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('c2ae889c-1f25-40db-a49a-bae13fb96071'::uuid, '7a87e60c-b31e-4795-810f-ab18910e06a9'::uuid, 'EME_CHK_SOS_DATA_INIZIO', 'La data di inizio sospensione rientra nelle date di progetto pianificate', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:43:40.010', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('c30a0c6f-8511-48c9-aebf-aee3375972e4'::uuid, '1974bf0b-58d9-4f28-9489-8e861480a866'::uuid, 'EME_CHK_OLS_KA1_MAIL', 'È riportata la nuova e-mail', NULL, 'BOOLEAN', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 11:39:27.763', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('c667f875-d0a2-4b6b-a7cb-1d3f2ec2a61b'::uuid, '1974bf0b-58d9-4f28-9489-8e861480a866'::uuid, 'EME_CHK_OLS_KA1_COGNOME', 'È riportato il nuovo cognome', NULL, 'BOOLEAN', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 11:39:27.727', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('c6c6c55e-6412-49d4-84c7-c86b8da8edf0'::uuid, '3182be25-0eb2-4eaf-8e67-acba9a952d60'::uuid, 'EME_CHK_REF_DATA_SERVIZIO', 'È riportata la nuova data di presa di servizio', NULL, 'BOOLEAN', 'YES', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 11:22:09.945', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('c6dbf202-edb3-4d94-99d9-3113dc88497d'::uuid, '60650797-a202-401e-8357-96a2d1c80f97'::uuid, 'EME_RV_KA121_INT_AME_REDU_AMOUNTS', 'Requested reduction amount (EUR)', NULL, 'HIDDEN_TEXT', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:24:25.714', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('c9501d45-6976-45c1-b9cb-a4ac256f6e99'::uuid, '7b8dadc0-115e-4360-b5b9-d9c2af5d8fb7'::uuid, 'EME_CHK_MOD_DATA_FINE', 'La nuova data di fine progetto rientra nella data limite prevista dal calendario europeo', NULL, 'BOOLEAN', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:33:50.445', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('c9e95a77-88e1-4ff7-8ffc-b467055d6da3'::uuid, '4c975136-e001-4256-b0ea-8294a7bd5d3f'::uuid, 'EME_CHK_SUB_MOTIVAZIONE_SUBENTRO', 'La motivazione di ingresso risulta valida', NULL, 'BOOLEAN', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:59:05.377', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('caadce6c-5c16-45a4-97ad-bfe788ff3d24'::uuid, 'ca6207e7-bd87-43be-a7b2-750781ed0c90'::uuid, 'EME_CHK_PU_DATA_RINUNCIA', 'Data di rinuncia', NULL, 'DATE', 'YES', 60, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('cacfc9bf-fbfe-45bb-89cc-cb04ef9fa6f1'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, 'EME_RV_CDO_CD_DICHIARO_ORS', 'Dichiaro che i dati in ORS sono stati aggiornati', NULL, 'BOOLEAN', 'YES', 1000, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-01-23 16:53:08.767', NULL, 'NO', NULL, 'NO', 'YES')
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
VALUES('cbcca5f1-5ce9-4aa6-a8cf-2f23f2eff692'::uuid, '8a3cb782-96ec-4776-a393-e49af9799416'::uuid, 'EME_CHK_RL_MAIL', 'È riportata la nuova e-mail', NULL, 'BOOLEAN', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 10:49:32.632', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('cdc6c30e-d588-4608-9069-1082b7a5089c'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'EME_RV_CMC_PU_DATA', 'Data di rinuncia', NULL, 'DATE', 'YES', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 12:17:32.026', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('cfcd240b-7a16-4b84-b880-bfd98e4a5e42'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_OID', 'OID partner entrante', NULL, 'TEXT', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 11:53:34.576', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('cff0aa98-4d4f-4a47-bd72-959a06ebe2a0'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CAO_DICHIARO_ORS', 'Dichiaro che i dati in ORS sono stati aggiornati', NULL, 'BOOLEAN', 'YES', 1000, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-01-23 16:53:08.873', NULL, 'NO', NULL, 'NO', 'YES')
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
VALUES('d058b71f-7add-44ee-b7d8-837102c1896b'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_FIRMA_RAPP', 'La richiesta è firmata dal rappresentante legale', NULL, 'BOOLEAN', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:44:29.897', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('d142e8e2-5ff5-4ef0-8a70-8443b7b2a356'::uuid, '8a3cb782-96ec-4776-a393-e49af9799416'::uuid, 'EME_CHK_RL_TELEFONO', 'È riportato il nuovo numero di telefono', NULL, 'BOOLEAN', 'YES', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 10:49:32.661', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('d256915c-c438-4575-894c-20661c940373'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, 'EME_RV_REF_DATA_DI_SERVIZIO', 'Data di presa servizio ', NULL, 'DATE', 'NO', 100, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-18 10:47:31.726', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('d33b9bc1-b1bd-400d-b9eb-b7028bfeb4ae'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_DATA_RICHIESTA', 'È riportata la data della richiesta', NULL, 'BOOLEAN', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:44:29.878', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('d52cd161-aed5-48e4-86c2-d3c900a0f69c'::uuid, '8a3cb782-96ec-4776-a393-e49af9799416'::uuid, 'EME_CHK_RL_COGNOME', 'È riportato il nuovo cognome', NULL, 'BOOLEAN', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 10:49:32.604', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('d68c90e4-2684-4ed7-bc6c-c7f8b52193ba'::uuid, '8a3cb782-96ec-4776-a393-e49af9799416'::uuid, 'EME_CHK_RL_NOME', 'È riportato il nuovo nome', NULL, 'BOOLEAN', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 10:49:32.577', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('d927e59c-2b46-4053-a254-2b68b3576170'::uuid, 'ca6207e7-bd87-43be-a7b2-750781ed0c90'::uuid, 'EME_CHK_PU_NOME_PARTNER_USCENTE', 'Denominazione partner uscente', NULL, 'TEXT', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('d9a63f7b-a54a-4854-83d8-a59fc650a123'::uuid, 'a4307430-1b06-4ccb-8786-94e449bbab16'::uuid, 'EME_CHK_DEN_DENOMINAZIONE_PRESENTE', 'È riportata la nuova denominazione', NULL, 'BOOLEAN', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 10:21:33.984', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('d9cc1184-c2b4-495d-a2ca-80a12162a732'::uuid, '7654523b-676f-415e-8608-4992a5362f3c'::uuid, 'EME_CHK_CA_RINUNCIA_MOTIVATA', 'La rinuncia è motivata', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:32:43.723', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('d9e59bc4-4cd0-45d7-bf2a-55799f1718bc'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, 'EME_RV_MAP_CDIA_DATA_INIZIO', 'Nuova data inizio attività (data inizio progetto) ', NULL, 'DATE', 'YES', 10, NULL, 'SELECT TO_CHAR(eu_project.project_start_date, ''DD/MM/YYYY'')
FROM eplusop.eu_project
WHERE eu_project.project_code = ''{project_code}''
LIMIT 1', NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.121', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('db0d1f8a-6ae1-4698-a758-e8aaa9eaeaf6'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, 'EME_RV_MAP_SDP_MESI_SOSPESI', 'Numero di mesi sospensione attività', NULL, 'NUMBER', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 11:04:58.828', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('dba4d861-a352-4354-9b15-4b87a45e08eb'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, 'EME_RV_EU_PROGETTI', 'Codice Progetto', NULL, 'TEXT', 'YES', 10, NULL, NULL, '{project_code}', NULL, NULL, 'YES', '2026-02-24 22:16:58.750', NULL, 'NO', NULL, 'NO', 'YES')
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
VALUES('e189b319-c41d-421f-b588-1ab83097f3c2'::uuid, '620ecf4b-b840-4b18-95d1-581419a0c7f0'::uuid, 'EME_CHK_MOD_NUOVA_DURATA', 'La nuova durata del progetto rispetta i limiti previsti dal programma', NULL, 'BOOLEAN', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:39:47.040', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('e1c25eec-c982-4ee2-8a70-4e83973a854b'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CO_NUOVO_OID', 'OID', NULL, 'TEXT', 'YES', 50, NULL, 'SELECT veop.oid FROM eplusop.vw_eu_organisation_project AS veop WHERE veop.oid = ''{oid}''  and veop.project_code = ''{project_code}''  and veop.role_code = ''APP''  AND veop.country_code in (''IT'', ''SM'')', NULL, '^E[0-9]{8}$', 'Il codice OID deve iniziare con la lettera E seguita da 8 caratteri numerici', 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('e5cf9ce5-8b98-46b8-a5fe-fb55f3ca2599'::uuid, 'ab37f546-282d-4251-810a-a0128e53a156'::uuid, 'EME_CHK_EU_MOTIVAZIONE', 'È riportata una motivazione valida per l’eliminazione dell’organizzazione', NULL, 'BOOLEAN', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:55:12.423', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('eb5ce367-3a5d-46fb-b171-d0bf6cf09bcb'::uuid, 'ca6207e7-bd87-43be-a7b2-750781ed0c90'::uuid, 'EME_CHK_PU_FL_RINUNCIA_MOTIVATA', 'Motivazione della rinuncia adeguata', NULL, 'BOOLEAN', 'YES', 66, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('ebdb6a9e-5a14-43ee-9de5-df45cc43287e'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_BUDGET_ASSEGNATO', 'Il budget del partner uscente è assegnato al nuovo partner', NULL, 'BOOLEAN', 'YES', 90, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:44:59.325', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('ec94b884-b918-4acf-9c03-f3d657902ecb'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, 'EME_RV_OLS_DATA_DI_SERVIZIO', 'Data di presa servizio ', NULL, 'DATE', 'NO', 100, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-18 10:56:20.549', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('ecd5ee3d-353c-4bc3-99de-b696efdb3349'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_MAIL_RL', 'Mail Rappr.Legale', NULL, 'TEXT', 'YES', 60, NULL, NULL, NULL, '^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$', 'Inserisci un indirizzo email valido', 'YES', '2026-01-27 11:53:34.632', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('ef7f3738-8ba4-4ec9-85cd-3fc9773a4f7a'::uuid, 'dcd9ecf2-117d-430a-a64d-6d91b49bbfb9'::uuid, 'EME_CHK_KA220_ACCORDO', 'Risulta presente l’accordo tra i partner', NULL, 'BOOLEAN', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:18:34.565', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('f2a34e6f-569c-47fc-a61f-0ccf5b7150bf'::uuid, '57ffbdb1-b942-44d7-9521-e88cecf42a2a'::uuid, 'EME_CHK_RIN_FL_TIPO_RICHIESTA_VALIDO', 'Tipologia richiesta coerente (una sola opzione selezionata)', NULL, 'BOOLEAN', 'YES', 25, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('f8f50912-94ba-4f0c-b28f-5ff82116ff27'::uuid, 'b2e41fd7-6b6d-4663-b6e0-4977b33ecc8b'::uuid, 'EME_CHK_KA210_ACCORDO', 'Risulta presente l’accordo tra i partner', NULL, 'BOOLEAN', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:14:08.795', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('f975b6d3-d90a-47a9-bb31-c177d8b52bb9'::uuid, 'ca6207e7-bd87-43be-a7b2-750781ed0c90'::uuid, 'EME_CHK_PU_PAESE_PARTNER_USCENTE', 'Paese partner uscente', NULL, 'TEXT', 'YES', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('f98c86c9-4df5-4b4a-8ea6-4ac16f776333'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, 'EME_RV_REF_TELEFONO', 'Telefono', NULL, 'TEXT', 'YES', 50, NULL, 'SELECT eoi.telephone FROM eplusop.eu_organisation_individual eoi WHERE eoi.project_code = ''{project_code}'' AND eoi.organisation_id = (SELECT veop.organisation_id FROM eplusop.vw_eu_organisation_project veop WHERE veop.oid = ''{oid}'' AND veop.project_code = ''{project_code}'' LIMIT 1) AND (eoi.is_primary_contact_person = ''Y'' OR eoi.erasmus_coordinator_code IS NOT NULL) AND (eoi.is_deleted IS NULL OR eoi.is_deleted = 0) LIMIT 1', NULL, NULL, NULL, 'YES', '2026-02-18 10:47:31.641', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('fa4bc992-200f-4d0e-9f27-bca6082d0af6'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, 'EME_RV_CEES_EU_MOTIVAZIONE', 'Motivazione', NULL, 'TEXT', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.005', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('fa4dc381-b834-4d5c-b7cc-443741d82d5b'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, 'EME_RV_CDO_CIS_CAP', 'CAP ', NULL, 'TEXT', 'YES', 40, NULL, 'SELECT veop.postal_code FROM eplusop.vw_eu_organisation_project AS veop WHERE veop.oid = ''{oid}'' and veop.project_code = ''{project_code}'' and veop.role_code = ''APP'' AND veop.country_code in (''IT'', ''SM'')', NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.829', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('fa5cedb2-270d-40d3-b083-860b9e47fb9d'::uuid, '7bf037d6-2c7a-4fc0-9fb5-0edee2c333c0'::uuid, 'EME_CHK_IBAN_ORS', 'L’IBAN risulta valido', NULL, 'BOOLEAN', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:18:01.457', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('fc475b1b-270b-4526-911f-cfb726eebb09'::uuid, '30120099-1cec-4772-a71e-2c95d26dcd72'::uuid, 'EME_CHK_OID_ORS', 'I dati risultano coerenti con il sistema ORS', NULL, 'BOOLEAN', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 14:31:47.362', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('fd9ce48d-ffd5-4b12-a092-6cb02f038bdb'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, 'EME_RV_CDO_CIS_PROVINCIA', 'Provincia', NULL, 'SELECT_QUERY', 'YES', 20, 'SELECT amtp.cd_sigla as label, TRIM(amtp.nm_provincia) as value FROM eplusop.apl_mtd_trt_province AS amtp order by TRIM(amtp.nm_provincia)', NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.829', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('fdc08645-6ac4-4733-aae7-842056392290'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_BUDGET_RIDISTRIBUITO', 'Il budget del partner uscente è ridistribuito tra i partner rimanenti', NULL, 'BOOLEAN', 'YES', 100, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:44:59.342', NULL, 'NO', NULL, 'YES', 'YES')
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
VALUES('ff945fc9-1a3e-4785-88e6-5f6673c57614'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_PAESE', 'Paese partner entrante', NULL, 'SELECT_QUERY', 'YES', 20, 'SELECT TRIM(amtn.nm_nazione) as lable, TRIM(amtn.nm_nazione) as value FROM eplusop.apl_mtd_trt_nazioni AS amtn order by value', NULL, NULL, NULL, NULL, 'YES', '2026-01-27 11:53:34.558', NULL, 'NO', NULL, 'YES', 'YES')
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

INSERT INTO eplusop.ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('f3e4d5c6-b7a8-4f9e-0d1c-2e3f4a5b6c7d'::uuid, '8c047efb-7066-4069-87e9-3027f3804abd'::uuid, 'EME_RV_MAP_CDIA_DATA_INIZIO', 'SQL_QUERY', 'SELECT CAST(p.duration_in_months AS TEXT) FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}'' LIMIT 1', NULL, 10, '2026-01-27 10:53:38.763', NULL)
ON CONFLICT (id) DO UPDATE SET
    id_campo_calcolato = EXCLUDED.id_campo_calcolato,
    cd_campo_trigger = EXCLUDED.cd_campo_trigger,
    tp_calcolo = EXCLUDED.tp_calcolo,
    ds_calcolo_sql = EXCLUDED.ds_calcolo_sql,
    cd_formula = EXCLUDED.cd_formula,
    nr_priorita = EXCLUDED.nr_priorita,
    dt_inizio_validita = EXCLUDED.dt_inizio_validita,
    dt_fine_validita = EXCLUDED.dt_fine_validita;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('a4a1e0d8-8116-4d85-8284-cf5be2ec12a9'::uuid, 'fd9ce48d-ffd5-4b12-a092-6cb02f038bdb'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'ITALIA', 'SELECT_QUERY', 'SELECT amtp.cd_sigla as lable, TRIM(amtp.nm_provincia) as value
     FROM eplusop.apl_mtd_trt_province amtp
     ORDER BY lable', 'YES', 1, '2026-02-03 12:24:38.080', NULL, NULL)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('231cf0c5-8829-4d2c-a638-67a56dd097b5'::uuid, 'fd9ce48d-ffd5-4b12-a092-6cb02f038bdb'::uuid, 'EME_RV_CDO_CIS_NAZIONE', '!=ITALIA', 'TEXT', NULL, 'YES', 2, '2026-02-03 12:24:38.159', NULL, NULL)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('65b93f40-fcbb-4965-a30e-dc89dc0b16a2'::uuid, '12210b15-f712-48a3-987d-4df724dfdd0c'::uuid, 'EME_RV_CDO_CIS_NAZIONE', '!=ITALIA', 'TEXT', NULL, 'YES', 2, '2026-02-03 12:26:28.837', NULL, NULL)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('e862b6b1-8ecc-4a90-8444-2d8fe9fdd93f'::uuid, 'fa4dc381-b834-4d5c-b7cc-443741d82d5b'::uuid, 'EME_RV_CDO_CIS_NAZIONE', '!=ITALIA', 'TEXT', NULL, 'YES', 2, '2026-02-03 12:26:28.867', NULL, NULL)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('296cd093-0ed5-4da7-946c-0d4969ead187'::uuid, '12210b15-f712-48a3-987d-4df724dfdd0c'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'ITALIA', 'SELECT_QUERY', 'SELECT TRIM(amtc.nm_comune) as lable, TRIM(amtc.nm_comune) as value FROM eplusop.apl_mtd_trt_comuni amtc WHERE amtc.cd_provincia = :EME_RV_CDO_CIS_PROVINCIA ORDER BY value', 'YES', 1, '2026-02-03 12:26:28.820', NULL, NULL)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('34cfe37f-150b-41d7-8cfc-1e626b211a27'::uuid, 'fa4dc381-b834-4d5c-b7cc-443741d82d5b'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'ITALIA', 'SELECT_QUERY', 'SELECT amtc.cd_cap as lable, amtc.cd_cap as value FROM eplusop.apl_mtd_trt_comuni amtc WHERE TRIM(amtc.nm_comune) = :EME_RV_CDO_CIS_CITTA ORDER BY value', 'YES', 1, '2026-02-03 12:26:28.853', NULL, NULL)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('58ad610a-1aa4-405d-8cef-6c5e44e87068'::uuid, '97fe66ed-ac48-4da2-9e8c-64f90a902e86'::uuid, 'EME_RV_MAP_SDP_DURATA_SOSPENSIONE', '<=FIELD:EME_RV_MAP_SDP_RIPRESA_ATTIVITA', 'DATE', NULL, 'YES', 1, '2026-04-29 14:05:20.310', NULL, NULL)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('e04bd036-555c-47e0-b68c-851d97cf2e67'::uuid, '191c2d16-e285-41a6-8730-03003df90c86'::uuid, 'EME_RV_MAP_SDP_RIPRESA_ATTIVITA', '>=FIELD:EME_RV_MAP_SDP_DURATA_SOSPENSIONE', 'DATE', NULL, 'YES', 1, '2026-04-29 14:05:39.629', NULL, NULL)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('a84db818-2a42-454b-96f5-354f690be246'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, 'EME_CHK_PARERE', 'Positivo', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-03-17 10:55:05.977', NULL, NULL)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('4112592e-f156-437f-b530-e46a5fc26e6b'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, 'EME_CHK_PARERE', 'Negativo', 'TEXT', NULL, 'YES', 2, '2026-03-17 10:55:05.996', NULL, NULL)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('4046a2b9-7a62-4104-ba89-33bdeb59bb89'::uuid, '48979aa1-0f96-4c35-901e-7311530fd0bf'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'NO', 'TEXT', NULL, 'YES', 1, '2026-03-24 16:30:13.756', NULL, NULL)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('e83d3f7e-3eaf-4cca-9574-b63d246e2eed'::uuid, '7d1ba3ba-379f-4949-ba0d-40a3d1d3b326'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'NO', 'TEXT', NULL, 'YES', 1, '2026-03-24 16:30:13.756', NULL, NULL)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('acef7195-935b-4807-8f6c-b593b877703c'::uuid, '48979aa1-0f96-4c35-901e-7311530fd0bf'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'YES', 'HIDDEN_TEXT', NULL, 'NO', 2, '2026-03-24 16:54:31.232', NULL, NULL)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('0eabbe48-813a-4326-9945-dc9627f146b8'::uuid, '7d1ba3ba-379f-4949-ba0d-40a3d1d3b326'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'YES', 'HIDDEN_TEXT', NULL, 'NO', 2, '2026-03-24 16:54:31.246', NULL, NULL)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('22f353ec-2eba-460d-bba5-ee136a58e752'::uuid, '2fee2d6f-61f2-4917-b7b5-a9e8416b86dc'::uuid, 'EME_RV_CDO_CO_ACCORPAMENTO_ENTI', 'YES', 'TEXT', NULL, 'NO', 2, '2026-03-27 17:13:55.771', NULL, NULL)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('40a06b68-0535-452f-b34b-0a47c1c86d25'::uuid, '2fee2d6f-61f2-4917-b7b5-a9e8416b86dc'::uuid, 'EME_RV_CDO_CO_ACCORPAMENTO_ENTI', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 2, '2026-03-27 17:15:38.494', NULL, NULL)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff10'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff09'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'ITALIA', 'SELECT_QUERY', 'SELECT amtp.cd_sigla as lable, TRIM(amtp.nm_provincia) as value FROM eplusop.apl_mtd_trt_province amtp ORDER BY lable', 'NO', 1, '2026-10-23 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff11'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff09'::uuid, 'EME_RV_CDO_CIS_NAZIONE', '!=ITALIA', 'TEXT', NULL, 'NO', 2, '2026-10-23 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff12'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff0a'::uuid, 'EME_RV_CDO_CIS_NAZIONE', '!=ITALIA', 'TEXT', NULL, 'NO', 2, '2026-10-23 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff13'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff0d'::uuid, 'EME_RV_CDO_CIS_NAZIONE', '!=ITALIA', 'TEXT', NULL, 'NO', 2, '2026-10-23 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff14'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff0a'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'ITALIA', 'SELECT_QUERY', 'SELECT TRIM(amtc.nm_comune) as lable, TRIM(amtc.nm_comune) as value FROM eplusop.apl_mtd_trt_comuni amtc WHERE amtc.cd_provincia = :EME_RV_CDO_CIS_PROVINCIA ORDER BY value', 'NO', 1, '2026-10-23 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff15'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff0d'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'ITALIA', 'SELECT_QUERY', 'SELECT amtc.cd_cap as lable, amtc.cd_cap as value FROM eplusop.apl_mtd_trt_comuni amtc WHERE TRIM(amtc.nm_comune) = :EME_RV_CDO_CIS_CITTA ORDER BY value', 'NO', 1, '2026-10-23 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('4046a2b9-7a62-4104-ba89-33bdeb59bb90'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff05'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'NO', 'TEXT', NULL, 'YES', 1, '2026-10-28 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('e83d3f7e-3eaf-4cca-9574-b63d246e2eee'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff06'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'NO', 'TEXT', NULL, 'YES', 1, '2026-10-28 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('acef7195-935b-4807-8f6c-b593b877703d'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff05'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'YES', 'HIDDEN_TEXT', NULL, 'NO', 2, '2026-10-28 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('0eabbe48-813a-4326-9945-dc9627f146b9'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff06'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'YES', 'HIDDEN_TEXT', NULL, 'NO', 2, '2026-10-28 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('5a8f20f5-90c5-4377-88bc-b10f05e96a30'::uuid, NULL, NULL, 'AT_LEAST_ONE_OF(EME_RV_CDO_CCB_IBAN_TU,EME_RV_CDO_CCB_IBAN_COMMERCIALE)', 'BOOLEAN', 'Compilare almeno uno tra: Tesoreria Unica o IBAN commerciale', 'NO', 10, '2026-10-15 14:13:52.235', NULL, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid)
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
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('5a8f20f5-90c5-4377-88bc-b10f05e96a31'::uuid, NULL, NULL, 'AT_LEAST_ONE_OF(EME_RV_CDO_CCB_IBAN_TU,EME_RV_CDO_CCB_IBAN_COMMERCIALE)', 'BOOLEAN', 'Compilare almeno uno tra: Tesoreria Unica o IBAN commerciale', 'NO', 10, '2026-10-15 14:13:52.235', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid)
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

INSERT INTO eplusop.ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('e1e2e3e4-e5e6-e7e8-e9e0-e1e2e3e4e5e6'::uuid, 'a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d'::uuid, 'EME_RV_MAP_PDP_DURATA_PROROGA', 'SQL_QUERY', 'SELECT TO_CHAR(p.project_start_date, ''YYYY-MM-DD'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}'' LIMIT 1', NULL, 10, '2026-10-27 00:00:00.000', NULL)
    ON CONFLICT (id) DO UPDATE SET
        id_campo_calcolato = EXCLUDED.id_campo_calcolato,
        cd_campo_trigger = EXCLUDED.cd_campo_trigger,
        tp_calcolo = EXCLUDED.tp_calcolo,
        ds_calcolo_sql = EXCLUDED.ds_calcolo_sql,
        cd_formula = EXCLUDED.cd_formula,
        nr_priorita = EXCLUDED.nr_priorita,
        dt_inizio_validita = EXCLUDED.dt_inizio_validita,
        dt_fine_validita = EXCLUDED.dt_fine_validita;

INSERT INTO eplusop.ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('f1f2f3f4-f5f6-f7f8-f9f0-f1f2f3f4f5f6'::uuid, 'a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d'::uuid, 'EME_RV_MAP_PDP_DURATA_PROROGA', 'SQL_QUERY', 'SELECT TO_CHAR(p.project_start_date, ''YYYY-MM-DD'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}'' LIMIT 1', NULL, 10, '2026-10-27 00:00:00.000', NULL)
    ON CONFLICT (id) DO UPDATE SET
        id_campo_calcolato = EXCLUDED.id_campo_calcolato,
        cd_campo_trigger = EXCLUDED.cd_campo_trigger,
        tp_calcolo = EXCLUDED.tp_calcolo,
        ds_calcolo_sql = EXCLUDED.ds_calcolo_sql,
        cd_formula = EXCLUDED.cd_formula,
        nr_priorita = EXCLUDED.nr_priorita,
        dt_inizio_validita = EXCLUDED.dt_inizio_validita,
        dt_fine_validita = EXCLUDED.dt_fine_validita;

INSERT INTO eplusop.ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('ca0d032e-56a0-4e5d-89eb-74f0298d92d0'::uuid, 'db0d1f8a-6ae1-4698-a758-e8aaa9eaeaf6'::uuid, 'EME_RV_MAP_SDP_RIPRESA_ATTIVITA', 'SQL_QUERY', 'SELECT CAST(CAST(DATE_PART(''year'', AGE(TO_DATE(:EME_RV_MAP_SDP_RIPRESA_ATTIVITA, ''YYYY-MM-DD''), TO_DATE(:EME_RV_MAP_SDP_DURATA_SOSPENSIONE, ''YYYY-MM-DD''))) * 12 + DATE_PART(''month'', AGE(TO_DATE(:EME_RV_MAP_SDP_RIPRESA_ATTIVITA, ''YYYY-MM-DD''), TO_DATE(:EME_RV_MAP_SDP_DURATA_SOSPENSIONE, ''YYYY-MM-DD''))) + 1 AS INTEGER) AS TEXT) FROM eplusop.eu_project WHERE eu_project.project_code = ''{project_code}'' LIMIT 1', NULL, 1, '2026-10-15 18:10:49.075', NULL)
    ON CONFLICT (id) DO UPDATE SET
        id_campo_calcolato = EXCLUDED.id_campo_calcolato,
        cd_campo_trigger = EXCLUDED.cd_campo_trigger,
        tp_calcolo = EXCLUDED.tp_calcolo,
        ds_calcolo_sql = EXCLUDED.ds_calcolo_sql,
        cd_formula = EXCLUDED.cd_formula,
        nr_priorita = EXCLUDED.nr_priorita,
        dt_inizio_validita = EXCLUDED.dt_inizio_validita,
        dt_fine_validita = EXCLUDED.dt_fine_validita;

INSERT INTO eplusop.ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('9a8b7c6d-5e4f-3a2b-1c0d-0e9f8a7b6c5d'::uuid, 'a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d'::uuid, 'EME_RV_MAP_PDP_DURATA_PROROGA', 'SQL_QUERY', 'SELECT TO_CHAR(p.project_start_date, ''YYYY-MM-DD'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}'' LIMIT 1', NULL, 10, '2026-10-27 00:00:00.000', NULL)
    ON CONFLICT (id) DO UPDATE SET
        id_campo_calcolato = EXCLUDED.id_campo_calcolato,
        cd_campo_trigger = EXCLUDED.cd_campo_trigger,
        tp_calcolo = EXCLUDED.tp_calcolo,
        ds_calcolo_sql = EXCLUDED.ds_calcolo_sql,
        cd_formula = EXCLUDED.cd_formula,
        nr_priorita = EXCLUDED.nr_priorita,
        dt_inizio_validita = EXCLUDED.dt_inizio_validita,
        dt_fine_validita = EXCLUDED.dt_fine_validita;

INSERT INTO eplusop.ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('7f8e9d0a-1b2c-3d4e-5f6a-7b8c9d0e1f2a'::uuid, 'a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d'::uuid, 'EME_RV_MAP_PDP_DURATA_PROROGA', 'SQL_QUERY', 'SELECT TO_CHAR(p.project_start_date, ''YYYY-MM-DD'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}'' LIMIT 1', NULL, 10, '2026-10-27 00:00:00.000', NULL)
    ON CONFLICT (id) DO UPDATE SET
        id_campo_calcolato = EXCLUDED.id_campo_calcolato,
        cd_campo_trigger = EXCLUDED.cd_campo_trigger,
        tp_calcolo = EXCLUDED.tp_calcolo,
        ds_calcolo_sql = EXCLUDED.ds_calcolo_sql,
        cd_formula = EXCLUDED.cd_formula,
        nr_priorita = EXCLUDED.nr_priorita,
        dt_inizio_validita = EXCLUDED.dt_inizio_validita,
        dt_fine_validita = EXCLUDED.dt_fine_validita;

INSERT INTO eplusop.ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('c1a2b3c4-d5e6-4f7a-8b9c-0d1e2f3a4b5c'::uuid, '0b47e588-14d9-4689-a691-2cc0d8adc55a'::uuid, 'EME_RV_MAP_PDP_DURATA_PROROGA', 'SQL_QUERY', 'SELECT CAST(p.duration_in_months + CAST(:EME_RV_MAP_PDP_DURATA_PROROGA AS INTEGER) AS TEXT)
        FROM eplusop.eu_project p
        WHERE p.project_code = ''{project_code}''
        LIMIT 1', NULL, 10, '2026-10-27 00:00:00.000', NULL)
    ON CONFLICT (id) DO UPDATE SET
        id_campo_calcolato = EXCLUDED.id_campo_calcolato,
        cd_campo_trigger = EXCLUDED.cd_campo_trigger,
        tp_calcolo = EXCLUDED.tp_calcolo,
        ds_calcolo_sql = EXCLUDED.ds_calcolo_sql,
        cd_formula = EXCLUDED.cd_formula,
        nr_priorita = EXCLUDED.nr_priorita,
        dt_inizio_validita = EXCLUDED.dt_inizio_validita,
        dt_fine_validita = EXCLUDED.dt_fine_validita;

INSERT INTO eplusop.ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('e2f3a4b5-c6d7-4e8f-9a0b-1c2d3e4f5a6b'::uuid, 'b2c3d4e5-f6a7-4b5c-9d0e-1f2a3b4c5d6e'::uuid, 'EME_RV_MAP_PDP_DURATA_PROROGA', 'SQL_QUERY', 'SELECT TO_CHAR(p.project_start_date + (p.duration_in_months + CAST(:EME_RV_MAP_PDP_DURATA_PROROGA AS INTEGER)) * INTERVAL ''1 month'' - INTERVAL ''1 day'', ''YYYY-MM-DD'')
        FROM eplusop.eu_project p
        WHERE p.project_code = ''{project_code}''
        LIMIT 1', NULL, 10, '2026-10-27 00:00:00.000', NULL)
    ON CONFLICT (id) DO UPDATE SET
        id_campo_calcolato = EXCLUDED.id_campo_calcolato,
        cd_campo_trigger = EXCLUDED.cd_campo_trigger,
        tp_calcolo = EXCLUDED.tp_calcolo,
        ds_calcolo_sql = EXCLUDED.ds_calcolo_sql,
        cd_formula = EXCLUDED.cd_formula,
        nr_priorita = EXCLUDED.nr_priorita,
        dt_inizio_validita = EXCLUDED.dt_inizio_validita,
        dt_fine_validita = EXCLUDED.dt_fine_validita;

INSERT INTO eplusop.ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('0a27b84e-ccf3-469f-8bff-119e0d147285'::uuid, '0e3b3281-c809-4f2c-b1b2-4f0ff4fa910f'::uuid, 'EME_RV_MAP_CDIA_DATA_INIZIO', 'SQL_QUERY', 'SELECT TO_CHAR(TO_DATE(:EME_RV_MAP_CDIA_DATA_INIZIO, ''YYYY-MM-DD'') + (p.duration_in_months * INTERVAL ''1 month'') - INTERVAL ''1 day'', ''YYYY-MM-DD'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}''', NULL, 10, '2026-10-23 00:00:00.000', NULL)
    ON CONFLICT (id) DO UPDATE SET
        id_campo_calcolato = EXCLUDED.id_campo_calcolato,
        cd_campo_trigger = EXCLUDED.cd_campo_trigger,
        tp_calcolo = EXCLUDED.tp_calcolo,
        ds_calcolo_sql = EXCLUDED.ds_calcolo_sql,
        cd_formula = EXCLUDED.cd_formula,
        nr_priorita = EXCLUDED.nr_priorita,
        dt_inizio_validita = EXCLUDED.dt_inizio_validita,
        dt_fine_validita = EXCLUDED.dt_fine_validita;

INSERT INTO eplusop.ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('d1e2f3a4-b5c6-4d7e-8f9a-0b1c2d3e4f5a'::uuid, 'a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d'::uuid, 'EME_RV_MAP_PDP_DURATA_PROROGA', 'SQL_QUERY', 'SELECT TO_CHAR(p.project_start_date, ''YYYY-MM-DD'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}''', NULL, 10, '2026-10-23 00:00:00.000', NULL)
    ON CONFLICT (id) DO UPDATE SET
        id_campo_calcolato = EXCLUDED.id_campo_calcolato,
        cd_campo_trigger = EXCLUDED.cd_campo_trigger,
        tp_calcolo = EXCLUDED.tp_calcolo,
        ds_calcolo_sql = EXCLUDED.ds_calcolo_sql,
        cd_formula = EXCLUDED.cd_formula,
        nr_priorita = EXCLUDED.nr_priorita,
        dt_inizio_validita = EXCLUDED.dt_inizio_validita,
        dt_fine_validita = EXCLUDED.dt_fine_validita;

INSERT INTO eplusop.ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('c3d4e5f6-a7b8-4c5d-0e1f-2a3b4c5d6e7f'::uuid, 'b2c3d4e5-f6a7-4b5c-9d0e-1f2a3b4c5d6e'::uuid, 'EME_RV_MAP_PDP_NUOVA_DURATA', 'SQL_QUERY', 'SELECT TO_CHAR(p.project_start_date + (CAST(:EME_RV_MAP_PDP_NUOVA_DURATA AS INTEGER) * INTERVAL ''1 month''), ''YYYY-MM-DD'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}''', NULL, 10, '2026-10-23 00:00:00.000', NULL)
    ON CONFLICT (id) DO UPDATE SET
        id_campo_calcolato = EXCLUDED.id_campo_calcolato,
        cd_campo_trigger = EXCLUDED.cd_campo_trigger,
        tp_calcolo = EXCLUDED.tp_calcolo,
        ds_calcolo_sql = EXCLUDED.ds_calcolo_sql,
        cd_formula = EXCLUDED.cd_formula,
        nr_priorita = EXCLUDED.nr_priorita,
        dt_inizio_validita = EXCLUDED.dt_inizio_validita,
        dt_fine_validita = EXCLUDED.dt_fine_validita;

-- ============================================================
-- Nuovo campo per numero emendamento (solo BILAT_FIRMA_DG con parere positivo)
-- ============================================================
INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare)
VALUES('f1e2d3c4-b5a6-4e7f-8d9e-0f1a2b3c4d5e'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'EME_CHK_NUMERO_EMENDAMENTO', 'Numero emendamento', NULL, 'TEXT', 'YES', 50, NULL, NULL, NULL, '^[0-9]+$', 'Inserire un numero valido', 'YES', '2026-11-09 00:00:00.000', NULL, 'NO', NULL, 'YES', 'NO')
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

-- Regola: mostra campo numero emendamento solo se parere=Positivo
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('e1f2d3c4-b5a6-4e7f-8d9e-0f1a2b3c4d5f'::uuid, 'f1e2d3c4-b5a6-4e7f-8d9e-0f1a2b3c4d5e'::uuid, 'EME_CHK_PARERE', 'Positivo', 'TEXT', NULL, 'YES', 20, '2026-11-09 00:00:00.000', NULL, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid)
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

-- ============================================================
-- Abilitazioni sezione KA210
-- ============================================================
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('413866ec-69b8-4943-ba9d-63b25070f492'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 17:31:43.639', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('b0b96d4a-e56d-41d6-a7fe-d4a5e3b2948f'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 17:31:43.639', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('54a594c3-e581-4ef0-a2b6-e3ce7691270a'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 17:33:11.383', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('33af3b2f-e6c0-4038-9b98-5d1042b2f3f5'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 17:33:11.383', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

-- Abilitazione per settore SCH KA122 (era NO, aggiungiamo nuova entry con YES)
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5e'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-11-11 00:00:00.000', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

-- Abilitazione per settore SCH KA121 (era NO, aggiungiamo nuova entry con YES)
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('b1c2d3e4-f5a6-4b5c-9d0e-1f2a3b4c5d6f'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-11-11 00:00:00.000', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

-- Abilitazione per settore ADU KA121 (era NO, aggiungiamo nuova entry con YES)
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('c1d2e3f4-a5b6-4c5d-0e1f-2a3b4c5d6e7f'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-11-11 00:00:00.000', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

-- Abilitazione per settore HED KA130 (era NO, aggiungiamo nuova entry con YES)
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d1e2f3a4-b5c6-4d5e-1f2a-3b4c5d6e7f8a'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-11-11 00:00:00.000', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

-- Abilitazione per settore HED KA131 (era NO, aggiungiamo nuova entry con YES)
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('e1f2a3b4-c5d6-4e5f-2a3b-4c5d6e7f8a9b'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-11-11 00:00:00.000', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

-- Abilitazione per settore ADU KA120 (era NO, aggiungiamo nuova entry con YES)
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('f2a3b4c5-d6e7-4f5a-3b4c-5d6e7f8a9b0c'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'ADU', 'KA120', 'YES', '2026-11-11 00:00:00.000', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

-- Abilitazione per settore SCH KA120 (era NO, aggiungiamo nuova entry con YES)
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a3b4c5d6-e7f8-4a5b-4c5d-6e7f8a9b0c1d'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'SCH', 'KA120', 'YES', '2026-11-11 00:00:00.000', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

-- Abilitazione per settore SCH KA121 per sezione Partner uscente (Cambio_Partner_Aggiunta) - era NO, impostata a YES
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('efed4112-660e-4445-bc80-c178a01fb9c8'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-11-12 00:00:00.000', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

-- Abilitazione per settore SCH KA121 per sezione Partner entrante (Cambio_Partner_Aggiunta) - era NO, impostata a YES
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('efff3a71-3710-4be3-8e7c-3ef639229d4e'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-11-12 00:00:00.000', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

-- ============================================================
-- Abilitazioni sezione Cambio Assetto (accorpamenti)
-- ============================================================
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('11964c43-8567-4dee-adf7-6e6ce3720cfb'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'ADU', 'KA120', 'YES', '2026-01-23 11:26:15.093', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('00faae24-54f5-44a2-8ace-ffac562aec79'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'SCH', 'KA120', 'YES', '2026-01-23 11:26:15.093', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a2eb0452-16ea-40d5-a908-788ff534ad0b'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 11:26:15.093', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('91520894-78d9-41ba-8184-616edb7a6618'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 11:26:15.093', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('b7fbde1a-e822-406c-8758-5ca8eb42d7b6'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 11:26:15.093', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('41fee3c6-1623-4da8-8231-81296874e07f'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 11:26:15.093', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('2d72867f-24f6-41b1-9302-a6c94f96df53'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 11:26:15.093', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('8b69056c-c270-423a-ae4d-e28292e894ef'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 11:26:15.093', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('131921fb-165f-4915-8773-cf06b422f762'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 11:26:15.093', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('48be5b63-f628-4be0-b266-327cb8d3e7e9'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 11:26:15.093', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('1a44fe4a-0e72-460e-aa87-e25e46c044fb'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 11:26:15.093', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('1775615a-6149-4080-aab0-d5146cf66b85'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 11:26:15.093', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('36e94e22-d5da-443d-9265-c2aee3120622'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 11:26:15.093', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('f050f123-2a5e-42fd-855e-a9858e25f81f'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 11:26:15.093', NULL)
ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

-- ============================================================
-- Sospenzione durata progetti
-- ============================================================

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a65d5ae2-2912-47a9-8fc7-e06e8721aa3d'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:42:29.985', NULL)
    ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('fb5cb74d-f235-4f4e-be3b-dff549e80c45'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:42:29.985', NULL)
    ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('41a3bb13-cfcf-4289-8366-689358c9e0c6'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'HED', 'KA130', 'NO', '2026-01-23 17:42:29.985', NULL)
    ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('5f3f7573-ef94-4726-aaa0-2ddc8d390f35'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:42:29.985', NULL)
    ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('0bb22816-7430-474a-8e5c-4176be7fd763'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:42:29.985', NULL)
    ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('544c199a-0788-469c-9712-da64f51f53cb'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 17:42:29.985', NULL)
    ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('5090de36-4aff-417e-a696-fef2ef0784f0'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 17:42:29.985', NULL)
    ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('b97caaf3-a29f-40a4-a282-93710612ff9c'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 17:42:29.985', NULL)
    ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('42d88672-b0ab-41f2-a476-40609b6a5918'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 17:42:29.985', NULL)
    ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d40d3218-25eb-46e9-9ddd-281664750a53'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 17:42:29.985', NULL)
    ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a2323206-e41d-4b2c-b339-c3dbd0187dfd'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 17:42:29.985', NULL)
    ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('17a19db3-85b5-4641-bb6d-7f0f9f378216'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:42:29.985', NULL)
    ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('122d6616-ab28-4a46-8e84-99c673278d89'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:42:29.985', NULL)
    ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a6689d18-ab8e-45dc-a4fc-97dbccde4890'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:42:29.985', NULL)
    ON CONFLICT (id) DO UPDATE SET fl_abilitato = EXCLUDED.fl_abilitato;

-- EME_CHK_PAR_FIRMA_CORD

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
