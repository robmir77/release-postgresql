----NON ESEGUIRE: SERVE SOLO PER PULIZIA TEST ISTALLAZIONE
/*
DROP TABLE IF EXISTS eplusop.ops_chk_cfg_tipo_sezione CASCADE;
DROP TABLE IF EXISTS eplusop.ops_chk_ist_propagazione CASCADE;
DROP TABLE IF EXISTS eplusop.ops_chk_cfg_abilitazioni_sezione CASCADE;
DROP TABLE IF EXISTS eplusop.ops_chk_ist_allegato CASCADE;
DROP TABLE IF EXISTS eplusop.ops_chk_mtd_sezione_allegato CASCADE;
DROP TABLE IF EXISTS eplusop.ops_chk_mtd_workflow CASCADE;
DROP TABLE IF EXISTS eplusop.ops_chk_ist_checklist CASCADE;
DROP TABLE IF EXISTS eplusop.ops_prg_eme_emendamento CASCADE;

DROP TABLE IF EXISTS eplusop.ops_chk_ist_valore CASCADE;
DROP TABLE IF EXISTS eplusop.ops_chk_ist_stato CASCADE;
DROP TABLE IF EXISTS eplusop.ops_chk_ist CASCADE;
DROP TABLE IF EXISTS eplusop.ops_chk_cfg_variazione_sezione CASCADE;

DROP TABLE IF EXISTS eplusop.ops_chk_mtd_stato CASCADE;
DROP TABLE IF EXISTS eplusop.ops_chk_mtd_campo_rule CASCADE;
DROP TABLE IF EXISTS eplusop.ops_chk_mtd_campo CASCADE;
DROP TABLE IF EXISTS eplusop.ops_chk_mtd_sezione CASCADE;
DROP TABLE IF EXISTS eplusop.ops_chk_mtd_gruppo CASCADE;
DROP TABLE IF EXISTS eplusop.ops_chk_mtd_tipo CASCADE;
DROP TABLE IF EXISTS eplusop.ops_chk_mtd_variazione_sezione CASCADE;

DROP TABLE IF EXISTS eplusop.ops_prg_eme_decreto_documenti CASCADE;
DROP TABLE IF EXISTS eplusop.ops_prg_eme_decreti CASCADE;

DELETE FROM eplusop.rol_mtd_pfl_functions_roles
WHERE (id_function, id_role) IN (
('162b9551-0759-4380-a405-37b8294d41c4', '6221827b-9b0c-49ff-8c20-a2772ae2e008'),
('162b9551-0759-4380-a405-37b8294d41c4', '6221827b-9b0c-49ff-8c20-a2772ae2e009'),
('8862b1b0-8933-4d73-8ee0-7d9278683329', 'df349a52-88a3-2780-d92e-4f1d394f6bde')
);

DELETE FROM eplusop.rol_mtd_pfl_menu_items
WHERE id IN (
'66f0876e-8271-44d4-85de-79ff27d9d2a1',
'd4c85c09-28fd-427d-924b-a97dfa770b9c'
);

DELETE FROM eplusop.rol_mtd_pfl_functions
WHERE id IN (
'8862b1b0-8933-4d73-8ee0-7d9278683329',
'162b9551-0759-4380-a405-37b8294d41c4'
);

-- ops_ist_cfg_ins_protocolli
DELETE FROM eplusop.ops_ist_cfg_ins_protocolli
WHERE id IN (
'ec87b1ba-30ea-47c3-86d8-04a4a49ee4a3',
'f7252fee-a693-4b5b-919b-e266a924a502',
'84423a8b-2a16-4944-8053-fbf16e291c64',
'62027f9e-67eb-4bc3-b48a-325c8380ae5f',
'94d21818-cd9b-4d2b-a16b-1aa834e4c933',
'fadefcbb-1d41-463d-b275-af94a60a9a92',
'6750ba31-bca5-4ad6-920c-0caaa1e71f03',
'919d516e-59ea-4b11-bec4-4367ba936f42',
'd2c56a0b-91bc-409c-821b-46b75cde2c45',
'404f81b3-d2af-4225-ad0e-d77417a2d396',
'69a0cf9b-a08a-4481-9566-aeab20966ec2',
'31b320b7-88cb-4dc0-bd62-0627157124fa',
'00cacb18-8896-454f-892e-82ac4271ec39',
'b904cbd5-2601-4f1c-a3fe-474f00d01cd4',
'c06d9ff8-d615-49af-9919-cef95b389504',
'54a3b095-2137-4e7e-8600-716793762dfe',
'bf152f91-5686-4313-be0d-258aefe57d4f',
'3c7508ba-7995-46f7-b091-2ed924bec998'
);

-- doc_tipidoc_path
DELETE FROM eplusop.apl_mtd_doc_tipidoc_path
WHERE id IN (
'6c26d652-4d72-49cf-8bf9-58724432f3f5',
'715683e5-09a4-49dd-b9e7-ca323d59d581',
'c877ea9c-4d0f-408a-a37a-74e5752fa95a',
'7083bbfc-ab01-44b9-8410-6239fe212aa2',
'0124a485-8b4d-4a2b-9be9-f9597f72f0d9',
'c97f23f2-a1d4-4ea6-a3d2-3aa01174fa57',
'371660ab-a545-4faf-addd-c593864ff3bf',
'b43cc62f-ceaf-491b-aca9-d879f1e882b7',
'4a22d0b8-8edd-4fde-80da-9ad264fcb305',
'248e6a75-43ae-408e-8033-6b280067c5e3',
'c953095d-f5e1-4ba3-b434-76c0807a30e5',
'c4337dc1-1ac5-4889-a088-dbed55a426c6',
'1e0d30a1-9703-453d-b8e0-ee00ff3d7b79',
'b663919e-2fb6-4f5c-8ef4-bdbf5f1eae52'
);

-- path sharepoint
DELETE FROM eplusop.apl_mtd_doc_path_sharepoint
WHERE id IN (
'c4f2674a-501e-48e1-a288-9f1e1673a7bf',
'05643f45-1503-4a4b-a7bd-8e17d851189e',
'27fcdd0d-c901-4c95-ac70-446f81229f3f',
'c236f4f8-ec4c-4fe6-a0f8-e9677ede6d4f',
'b3fbcaa1-b766-4740-a0c9-9b9d0e32870a'
);

-- mailing list
DELETE FROM eplusop.ops_cfg_mailinglist_doc 
WHERE id = '929a14e8-f04e-4af8-aa8a-e2b64a36f0db';

DELETE FROM eplusop.apl_mtd_doc_tipi_documento
WHERE id IN (
'6e527de4-f8aa-490a-a285-fdb587a933c3',
'b719d179-61c9-4550-9dc7-0945e7c15954',
'cc9295bb-aeac-422b-aff2-dca82089fc1d',
'792f0eb7-550a-4dc2-b76b-96c9b919aaf6',
'a582a6c9-9fb6-4149-9748-a84aa18ad086',
'80f12589-d32c-43a2-b281-3df83afa992d',
'ab02eb75-f299-4066-aa37-5d51fe75603c',
'f172191d-3bd9-4a41-915d-07665e5fafcd',
'e4e7187f-f989-47b6-a086-156e57d3534d',
'fb37773f-a23f-4bab-91aa-a1365e0923b8',
'e8a564fa-f322-44bf-a1dc-3ef03a7d738b',
'88fe70c6-b008-4ff7-9d63-9b31ea9a47b8',
'dccdba7c-1718-44cb-b81f-b9d16f90a079',
'637c7abb-1373-4c41-879f-1d288e745a59'
);

-- routes
DELETE FROM eplusop.rol_mtd_pfl_routes
WHERE id IN (
'9d032859-3636-2039-e5fa-1581e5ef153d',
'd9aed370-2ff9-4dfc-97f8-c2e0fb1dd857',
'06728511-51cc-d186-8a6c-79c68e99a2a9',
'81874741-f95c-4616-8d99-c32e0f7efcc6',
'72cec867-0078-46ce-8273-d560fdf240f8',
'6ccb5a03-f86c-4ee0-aab8-1373b6a4244d',
'1232b0fb-2f43-af5e-8691-3f4d58fbe682',
'26c9184c-1153-4fc0-a427-dccbdecd430f',
'80597869-f83e-44af-9b65-4f4cf08bc075',
'917b42d0-106e-6375-c5f3-7afeea429e61',
'3246c5eb-bb3a-4400-948e-4a8373977014',
'71f54ad7-0b85-bd83-7a66-25671908dfb8',
'8276345e-2738-a07d-ac80-600bab6ba974',
'f4fe27a6-3fb4-4ee3-bc4f-c0cf37b1a89f',
'a2bb8ea1-e8f3-3c7b-846d-4eea2551b1f6',
'9fd1e205-4e9c-4314-adba-4ff0db9f978c',
'4f69ae08-e255-4ecf-bb58-76c760ec7eef',
'3f2392bf-e261-4965-af4d-aaacb97407e4',
'108fabaa-5f91-433f-88d1-e435fe120e01',
'ef0eaddf-3227-4055-b77d-d25195339689',
'ca579c31-2118-5a88-111b-57777eee6df0',
'890543cf-8430-2349-e12a-b74ea0663392',
'3658871f-d861-526f-b22c-50cbea7f53d4',
'b6f63d5e-0972-4441-820e-e35a1c013ec2',
'e3bfa9d5-48d5-4faa-98d9-d07e5d71c0d8',
'950a8719-fc21-b2fd-0209-b065b8a74500',
'eb8e7038-0e3b-be69-efec-9860de1f3da1',
'348f7de9-a987-36da-baef-4c21a8a3493e',
'f8140d44-2e9c-4d40-b691-195150556956',
'544c0086-e99c-4d5c-80ad-30223d14f1b7',
'377617c7-2f1c-419c-a40d-14ebec975679',
'8493963d-39d0-4bbb-82a8-d3e8279d29cd',
'2054c10a-450e-4d44-a04a-801be4cfd710',
'b659ed2d-3db2-4585-b06a-690debe27327',
'0476086c-4d46-6c5b-d57b-6ce9189e13fc',
'c853f8ff-220b-d29e-5340-b9e4c520df96',
'9ef49df9-9aea-9eba-a73f-a897eb35d956',
'ccf21e9e-2391-459f-976c-fbcc4d71aade',
'd9d778b2-a05e-4e9a-0175-c7d1d4b75337',
'cb4eda25-ac9a-4129-a7de-73a108d3bf55',
'fa4e2604-7eb5-0264-c895-f566a3caff08',
'34ba42ee-2488-c514-d912-d65d38b9bacc',
'd412d40e-42cf-44af-96b1-529c13a39ee4',
'7def6f45-f5d3-4697-acd0-d787df395aee',
'cd089ac3-2e35-4f0d-becd-5c90fe2394c1',
'98bd37bd-a06b-1cc5-cbfc-cbf0780cff27',
'ae3d9b0e-2890-e8e1-dcb9-f137ca31d17d',
'aedaa2f3-b466-43eb-8092-4494a0e47425',
'735a86c6-7a5a-4666-b722-58c11666af2d'
);

-- function roles
DELETE FROM eplusop.rol_mtd_pfl_functions_roles 
WHERE id_function IN (
'2c355a44-8ca0-46a6-afe1-37faf1c6e2b7',
'be73f16c-dcd7-4abe-82bc-bd30d1979aec'
);

-- documento tipo
DELETE FROM eplusop.apl_mtd_doc_tipi_documento 
WHERE id = 'a582a6c9-9fb6-4149-9748-a84aa18ad086';

-- email template
DELETE FROM eplusop.apl_mtd_eml_template 
WHERE id IN (
'e8682547-a71a-4509-8de4-25f600719138',
'9eb22ba2-f6c0-4b56-ba23-37c72187624a'
);

-- oggetti testi
DELETE FROM eplusop.com_mtd_cfg_oggetti_testi 
WHERE id IN (
'36bb4d9e-82ae-423e-927a-8de5c59be212',
'a4735345-7e7c-4fb0-8111-8653601c057f',
'b7072cf5-108b-4fe2-995f-b1677b42109f'
);

-- ambiti
DELETE FROM eplusop.com_mtd_cfg_ambiti 
WHERE id = '31a5a9f4-6446-4c54-92b6-ff0bdd84333b';

-- macroambiti
DELETE FROM eplusop.com_mtd_cfg_macroambiti 
WHERE id = '15c93776-b76a-4f89-b3ac-31125510b02e';

-- functions
DELETE FROM eplusop.rol_mtd_pfl_functions 
WHERE id IN (
'2c355a44-8ca0-46a6-afe1-37faf1c6e2b7',
'be73f16c-dcd7-4abe-82bc-bd30d1979aec'
);

-- =========================
-- PADRE (per ultimo)
-- =========================

DELETE FROM eplusop.rol_mtd_pfl_macroareas 
WHERE id = '729ea954-42b0-481b-9b8d-7c7312c6aba3';
*/