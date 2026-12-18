-- DOCUMENTI E PERCORSI SHAREPOINT - CONFIGURAZIONI REPORT
-- Sorgenti REL11: tipi documento, path SharePoint e associazioni tipo/path.
-- Sono inclusi solo gli INSERT, resi ripetibili con ON CONFLICT DO NOTHING.

/* TIPI DOCUMENTO */
INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('9c3eeb80-6f47-4a10-9f57-747f2bb1c1a7'::uuid, 'RIP_ULTIM_INV_RPT', 'Sollecito invio report con ultimatum', 'Documento sollecito invio report con ultimatum', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('7a896035-c2c9-4b82-8449-4d97548f9a3a'::uuid, 'RIP_CHKLIST_FILE', 'Checklist valutazione report', 'File checklist Myerasmus del report', 'YES', 'NO', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('b1eda115-b59f-4e3f-8e69-8eeb7400c781'::uuid, 'RIP_COM_ESITO', 'Comunicazione esito Progress Report', 'Comunicazione esito Progress Report KA220', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('d164ccc8-06e3-451c-a0b0-40001ec02010'::uuid, 'RIP_DOC_ALTRO', 'RPT - Altro', 'Altri file da allegare', 'NO', 'NO', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('1b5f6820-c288-4e7d-b370-daf7a8adeb68'::uuid, 'RIP_FILE_REPORT', 'Caricamento file report intermedio', 'File PDF del report intermedio caricato manualmente o acquisito da PMM', 'YES', 'NO', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('0096416a-0044-45d5-8df9-61d2e25a965f'::uuid, 'RIP_RET_ACC_PROG_RPT', 'Richiesta rettifica accreditation progress report', 'Richiesta rettifica accreditation progress report', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('e2b9d6b2-9bb8-4087-8254-8c85bd2af1a1'::uuid, 'RIP_RET_PER_RPT', 'Richiesta rettifica periodic report', 'Richiesta rettifica periodic report', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('ef8af90d-d217-4d8d-81ca-ca0c748e4840'::uuid, 'RIP_RET_PROG_RPT', 'Richiesta rettifica progress report', 'Richiesta rettifica progress report', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('267674f8-66cd-429f-a2e1-df7cc2ffb1fa'::uuid, 'RIP_SOLL_INV_RPT', 'Sollecito invio report intermedio', 'Documento sollecito invio report intermedio', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('fb1c4c83-9820-4b2e-a973-1ad6456f10e8'::uuid, 'RIP_SOLL_RPT', 'Sollecito integrazioni', 'Documento sollecito integrazioni', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('21d8c8f1-849f-4bea-896c-684e9580d0e0'::uuid, 'RIP_SOLL_ULTIM', 'Sollecito integrazioni con ultimatum', 'Documento sollecito con ultimatum', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;

/* PATH */ 
INSERT INTO eplusop.apl_mtd_doc_path_sharepoint
(id, id_unsr, pt_path, db_path, id_settore)
VALUES('9e65ab0c-7521-4c35-89a1-04686b5548c4'::uuid, NULL, '/ERASMUS/RPT_INT_PRG', 'Path report intermedi', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_path_sharepoint
(id, id_unsr, pt_path, db_path, id_settore)
VALUES('af2a7f7d-15dc-44de-870e-00adeabcf1f0'::uuid, NULL, '/ERASMUS/RPT_INT_PRG/DISTINTE', 'Path delle distinte dei report', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_path_sharepoint
(id, id_unsr, pt_path, db_path, id_settore)
VALUES('9b77a03f-7896-4544-a375-db87ba6b77df'::uuid, NULL, '/ERASMUS/RPT_INT_PRG/REPORTS', 'Path dei report e checklist.', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_path_sharepoint
(id, id_unsr, pt_path, db_path, id_settore)
VALUES('06e4de5c-2a4c-4ebb-87d0-b4ca6c73ca87'::uuid, NULL, '/ERASMUS/RPT_INT_PRG/RICHIESTE_INTEGRAZIONE', 'Path allegati richieste report', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_path_sharepoint
(id, id_unsr, pt_path, db_path, id_settore)
VALUES('b45717a4-ddcb-4578-9eb3-0ba072b8bf03'::uuid, NULL, '/ERASMUS/EMENDAMENTI/DECRETI', 'Path  emendamenti decteti', NULL)
ON CONFLICT DO NOTHING;


INSERT INTO eplusop.apl_mtd_doc_path_sharepoint
(id, id_unsr, pt_path, db_path, id_settore)
VALUES('1c7f506d-d98a-4792-af36-8b1c935af52a'::uuid, NULL, '/ERASMUS/EMENDAMENTI/IMPORTATI', 'Path emendamenti importati', NULL)
ON CONFLICT (id) DO UPDATE SET pt_path = EXCLUDED.pt_path;

/* PATH PER TIPOLOGIA DI DOCUMENTO */
INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('1f71fd95-f22c-4f14-bd03-b993618363a5'::uuid, '9b77a03f-7896-4544-a375-db87ba6b77df'::uuid, '1b5f6820-c288-4e7d-b370-daf7a8adeb68'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('564f7b29-dd97-44cd-8961-1a71ab275410'::uuid, '9b77a03f-7896-4544-a375-db87ba6b77df'::uuid, 'b1eda115-b59f-4e3f-8e69-8eeb7400c781'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('ccd65bb8-6564-48d0-968c-743e6500973a'::uuid, '06e4de5c-2a4c-4ebb-87d0-b4ca6c73ca87'::uuid, 'd164ccc8-06e3-451c-a0b0-40001ec02010'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('a33eeb5e-c013-4648-b196-b45259d81fcf'::uuid, '06e4de5c-2a4c-4ebb-87d0-b4ca6c73ca87'::uuid, 'ef8af90d-d217-4d8d-81ca-ca0c748e4840'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('84ea3e10-a145-4071-91ff-191b0404dbf6'::uuid, '06e4de5c-2a4c-4ebb-87d0-b4ca6c73ca87'::uuid, '267674f8-66cd-429f-a2e1-df7cc2ffb1fa'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('6c9d6c04-944a-459d-930d-b9b78f654aaa'::uuid, '06e4de5c-2a4c-4ebb-87d0-b4ca6c73ca87'::uuid, 'e2b9d6b2-9bb8-4087-8254-8c85bd2af1a1'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('89ee5294-64f5-4ff9-990c-59c430ec33e6'::uuid, '06e4de5c-2a4c-4ebb-87d0-b4ca6c73ca87'::uuid, '21d8c8f1-849f-4bea-896c-684e9580d0e0'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('f5a7eb80-bb0f-4bfc-9004-469af6f64f25'::uuid, '06e4de5c-2a4c-4ebb-87d0-b4ca6c73ca87'::uuid, '0096416a-0044-45d5-8df9-61d2e25a965f'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('8ee08caf-868a-4a41-851e-c5a27d568e14'::uuid, '06e4de5c-2a4c-4ebb-87d0-b4ca6c73ca87'::uuid, 'fb1c4c83-9820-4b2e-a973-1ad6456f10e8'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('8893a0df-162f-4208-944c-fc6bf975c41e'::uuid, '9b77a03f-7896-4544-a375-db87ba6b77df'::uuid, '7a896035-c2c9-4b82-8449-4d97548f9a3a'::uuid) ON CONFLICT DO NOTHING;

-- Path distinte x aizoon
--INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
--(id, id_path, id_tipo_documento)
--VALUES('606b1baf-5d31-4131-a096-7e77d1e66934'::uuid, 'af2a7f7d-15dc-44de-870e-00adeabcf1f0'::uuid, 'c3160b1d-aa22-4ffa-8cbd-1c9245d5f05e'::uuid);
--INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
--(id, id_path, id_tipo_documento)
--VALUES('0c8b2eaa-c9e5-42bf-abb7-6b8beb6a2e90'::uuid, 'af2a7f7d-15dc-44de-870e-00adeabcf1f0'::uuid, 'cddfcf3e-fd45-49e6-9b77-985a7e465ef7'::uuid);
INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('cf9454c0-29ec-4193-b7f6-6ecfbb04e869'::uuid, '06e4de5c-2a4c-4ebb-87d0-b4ca6c73ca87'::uuid, '9c3eeb80-6f47-4a10-9f57-747f2bb1c1a7'::uuid) ON CONFLICT DO NOTHING;
