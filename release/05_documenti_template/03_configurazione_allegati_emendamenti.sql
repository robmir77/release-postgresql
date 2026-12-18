-- CONFIGURAZIONE ALLEGATI EMENDAMENTI
-- Sorgente REL10: 3 - Configurazione Allegati.
-- Sono inclusi solo gli INSERT (43), resi ripetibili.

--- CAMBIARE I PATH SHEREPOINT PER OGNI AMBIENTE

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning)
VALUES('6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'EME_ALTRO', 'EME - Altro', 'Altri tipi di file', 'YES', 'YES', 'NO', 'NO', 'NO', NULL, 'NO', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning)
VALUES('b719d179-61c9-4550-9dc7-0945e7c15954'::uuid, 'EME_CERT_CF_PIVA', 'EME - Certificato CF / Partita IVA', 'Certificato attribuzione codice fiscale o partita IVA', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, 'YES', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning)
VALUES('cc9295bb-aeac-422b-aff2-dca82089fc1d'::uuid, 'EME_DECRETO_RL', 'EME - Decreto Rappresentante Legale', 'Documento di decreto del rappresentante legale', 'NO', 'YES', 'YES', 'YES', 'NO', 1, 'YES', 20, 60) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning)
VALUES('792f0eb7-550a-4dc2-b76b-96c9b919aaf6'::uuid, 'EME_FORZA_MAGGIORE', 'EME - Allegati Forza Maggiore', 'Documentazione a supporto della causa di forza maggiore', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, 'NO', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning)
VALUES('a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'EME_RICH_VAR', 'EME - Richiesta Variazione', 'Richiesta di variazione', 'NO', 'YES', 'YES', 'YES', 'NO', 1, 'YES', 20, 60) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning)
VALUES('80f12589-d32c-43a2-b281-3df83afa992d'::uuid, 'EME_RINUNCIA_PARTNER', 'EME - Rinuncia Partner Uscente', 'Rinuncia formale del partner uscente', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, 'YES', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning)
VALUES('ab02eb75-f299-4066-aa37-5d51fe75603c'::uuid, 'EME_RIPART_BUDGET', 'EME - Nuova Ripartizione Budget', 'Nuova ripartizione budget (se applicabile)', 'NO', 'NO', 'NO', 'NO', 'NO', NULL, 'YES', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning)
VALUES('f172191d-3bd9-4a41-915d-07665e5fafcd'::uuid, 'EME_RIPART_KA2', 'EME - Ripartizione Attività', 'Documento di ripartizione attività', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, 'YES', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning)
VALUES('e4e7187f-f989-47b6-a086-156e57d3534d'::uuid, 'EME_VERB_NOMINA', 'EME - Verbale di nomina', 'Verbale di nomina', 'NO', 'NO', 'NO', 'NO', 'NO', NULL, 'YES', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning)
VALUES('fb37773f-a23f-4bab-91aa-a1365e0923b8'::uuid, 'EME_VISURA_CAM', 'EME - Visura Camerale', 'Visura camerale aggiornata', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, 'YES', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning)
VALUES('e8a564fa-f322-44bf-a1dc-3ef03a7d738b'::uuid, 'EME_PRESA_VISIONE', 'EME - Documento di presa visione', 'Presa visione', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning)
VALUES('88fe70c6-b008-4ff7-9d63-9b31ea9a47b8'::uuid, 'EME_UNILATERALE', 'EME - Emendamento Unilaterale', 'Emendamento unilaterale', 'NO', 'NO', 'YES', 'YES', 'NO', 1, 'NO', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning)
VALUES('dccdba7c-1718-44cb-b81f-b9d16f90a079'::uuid, 'EME_BILATERALE', 'EME - Emendamento Bilaterale', 'Emendamento bilaterane', 'NO', 'NO', 'YES', 'YES', 'NO', 1, 'NO', NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning)
VALUES('637c7abb-1373-4c41-879f-1d288e745a59'::uuid, 'EME_LETTERA_RIFIUTO', 'EME - Lettera di Rifiuto Richista di variazione', 'Lettera di Rifiuto Richista di variazione da parte di AN', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;

------------------------------------------------------------------------------------------------------------

INSERT INTO eplusop.ops_cfg_mailinglist_doc(id, cd_tipo_documento, ml_mailinglist, fl_settore_sch, fl_settore_adu, fl_settore_hed)
VALUES('929a14e8-f04e-4af8-aa8a-e2b64a36f0db'::uuid, 'EME_RICH_VAR', 'xxx@indire.it', 'YES', 'YES', 'YES') ON CONFLICT DO NOTHING;

------------------------------------------------------------------------------------------------------------


INSERT INTO eplusop.apl_mtd_doc_path_sharepoint (id,id_unsr,pt_path,db_path,id_settore) VALUES
	 ('c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid,NULL,'/ERASMUS/EMENDAMENTI/RICHIESTA_DI_VARIAZIONE','Path emendamenti variaz.',NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_path_sharepoint
(id, id_unsr, pt_path, db_path, id_settore)
VALUES('05643f45-1503-4a4b-a7bd-8e17d851189e'::uuid, NULL, '/ERASMUS/EMENDAMENTI/PRESA_VISIONE', 'Path emendamenti lett.presa v.', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_path_sharepoint
(id, id_unsr, pt_path, db_path, id_settore)
VALUES('27fcdd0d-c901-4c95-ac70-446f81229f3f'::uuid, NULL, '/ERASMUS/EMENDAMENTI/BILATERALE', 'Path emendamenti bilaterali', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_path_sharepoint
(id, id_unsr, pt_path, db_path, id_settore)
VALUES('c236f4f8-ec4c-4fe6-a0f8-e9677ede6d4f'::uuid, NULL, '/ERASMUS/EMENDAMENTI/UNILATERALE', 'Path emendamenti unilaterale', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_path_sharepoint
(id, id_unsr, pt_path, db_path, id_settore)
VALUES('b3fbcaa1-b766-4740-a0c9-9b9d0e32870a'::uuid, NULL, '/ERASMUS/EMENDAMENTI/LETTERE_RIFIUTO', 'Path emendamenti lett.rifiuto', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_path_sharepoint
(id, id_unsr, pt_path, db_path, id_settore)
VALUES('9b88660b-9e5a-4198-9995-c791f98142b8'::uuid, NULL, '/ERASMUS/EMENDAMENTI/RICHIESTA_INTEGRAZIONE', 'VAR Richieste Integrazione', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_path_sharepoint
(id, id_unsr, pt_path, db_path, id_settore)
VALUES('1c7f506d-d98a-4792-af36-8b1c935af52a'::uuid, NULL, '/ERASMUS/ERASMUS/EMENDAMENTI/IMPORTATI', 'Path emendamenti importati', NULL) ON CONFLICT DO NOTHING;

---------------------------------------

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path (id,id_path,id_tipo_documento) VALUES
	 ('6c26d652-4d72-49cf-8bf9-58724432f3f5'::uuid,'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid,'6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid),
	 ('715683e5-09a4-49dd-b9e7-ca323d59d581'::uuid,'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid,'cc9295bb-aeac-422b-aff2-dca82089fc1d'::uuid),
	 ('c877ea9c-4d0f-408a-a37a-74e5752fa95a'::uuid,'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid,'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid),
	 ('7083bbfc-ab01-44b9-8410-6239fe212aa2'::uuid,'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid,'e4e7187f-f989-47b6-a086-156e57d3534d'::uuid),
	 ('0124a485-8b4d-4a2b-9be9-f9597f72f0d9'::uuid,'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid,'fb37773f-a23f-4bab-91aa-a1365e0923b8'::uuid),
	 ('c97f23f2-a1d4-4ea6-a3d2-3aa01174fa57'::uuid,'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid,'b719d179-61c9-4550-9dc7-0945e7c15954'::uuid),
	 ('371660ab-a545-4faf-addd-c593864ff3bf'::uuid,'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid,'792f0eb7-550a-4dc2-b76b-96c9b919aaf6'::uuid),
	 ('b43cc62f-ceaf-491b-aca9-d879f1e882b7'::uuid,'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid,'80f12589-d32c-43a2-b281-3df83afa992d'::uuid),
	 ('4a22d0b8-8edd-4fde-80da-9ad264fcb305'::uuid,'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid,'ab02eb75-f299-4066-aa37-5d51fe75603c'::uuid),
	 ('248e6a75-43ae-408e-8033-6b280067c5e3'::uuid,'c4f2674a-501e-48e1-a288-9f1e1673a7bf'::uuid,'f172191d-3bd9-4a41-915d-07665e5fafcd'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('c953095d-f5e1-4ba3-b434-76c0807a30e5'::uuid, '05643f45-1503-4a4b-a7bd-8e17d851189e'::uuid, 'e8a564fa-f322-44bf-a1dc-3ef03a7d738b'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('c4337dc1-1ac5-4889-a088-dbed55a426c6'::uuid, 'c236f4f8-ec4c-4fe6-a0f8-e9677ede6d4f'::uuid, '88fe70c6-b008-4ff7-9d63-9b31ea9a47b8'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('1e0d30a1-9703-453d-b8e0-ee00ff3d7b79'::uuid, '27fcdd0d-c901-4c95-ac70-446f81229f3f'::uuid, 'dccdba7c-1718-44cb-b81f-b9d16f90a079'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('b663919e-2fb6-4f5c-8ef4-bdbf5f1eae52'::uuid, 'b3fbcaa1-b766-4740-a0c9-9b9d0e32870a'::uuid, '637c7abb-1373-4c41-879f-1d288e745a59'::uuid) ON CONFLICT DO NOTHING;

---------------------------------------	 

INSERT INTO eplusop.ops_ist_cfg_ins_protocolli
(id, nu_idaoo, al_sezione, db_oggetto, db_tipo_mezzo, db_tipo_documento, id_macroarea, nu_num_uffici_destinatari, db_1_ufficio_destinatario, fl_1_uff_dest_utenti_co_auto, nu_num_corrispondenti, db_1_corrispondente_cod_sogg, nu_num_allegati, al_genera_timbro_digitale, db_0_allegato_classif_1, id_settore, id_ka, cd_raggruppamento)
VALUES('ec87b1ba-30ea-47c3-86d8-04a4a49ee4a3'::uuid, 1, 'A', '{projectCode} RICHIESTA EMENDAMENTO', 'Piattaforma MyErasmus', 'Richiesta', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid, 1, 'UNITA'' ADULTI UFF KA1', 'S1', 1, '41808', -1, 'N', '326', 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, NULL, 'KA1') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_ist_cfg_ins_protocolli
(id, nu_idaoo, al_sezione, db_oggetto, db_tipo_mezzo, db_tipo_documento, id_macroarea, nu_num_uffici_destinatari, db_1_ufficio_destinatario, fl_1_uff_dest_utenti_co_auto, nu_num_corrispondenti, db_1_corrispondente_cod_sogg, nu_num_allegati, al_genera_timbro_digitale, db_0_allegato_classif_1, id_settore, id_ka, cd_raggruppamento)
VALUES('f7252fee-a693-4b5b-919b-e266a924a502'::uuid, 1, 'A', '{projectCode} RICHIESTA EMENDAMENTO', 'Piattaforma MyErasmus', 'Richiesta', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid, 1, 'UNITA'' I. S. UFFICIO KA1', 'S1', 1, '41808', -1, 'N', '326', 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, NULL, 'KA1') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_ist_cfg_ins_protocolli
(id, nu_idaoo, al_sezione, db_oggetto, db_tipo_mezzo, db_tipo_documento, id_macroarea, nu_num_uffici_destinatari, db_1_ufficio_destinatario, fl_1_uff_dest_utenti_co_auto, nu_num_corrispondenti, db_1_corrispondente_cod_sogg, nu_num_allegati, al_genera_timbro_digitale, db_0_allegato_classif_1, id_settore, id_ka, cd_raggruppamento)
VALUES('84423a8b-2a16-4944-8053-fbf16e291c64'::uuid, 1, 'A', '{projectCode} RICHIESTA EMENDAMENTO', 'Piattaforma MyErasmus', 'Richiesta', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid, 1, 'UNITA'' SCUOLA UFF KA1', 'S1', 1, '41808', -1, 'N', '326', '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, NULL, 'KA1') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_ist_cfg_ins_protocolli
(id, nu_idaoo, al_sezione, db_oggetto, db_tipo_mezzo, db_tipo_documento, id_macroarea, nu_num_uffici_destinatari, db_1_ufficio_destinatario, fl_1_uff_dest_utenti_co_auto, nu_num_corrispondenti, db_1_corrispondente_cod_sogg, nu_num_allegati, al_genera_timbro_digitale, db_0_allegato_classif_1, id_settore, id_ka, cd_raggruppamento)
VALUES('62027f9e-67eb-4bc3-b48a-325c8380ae5f'::uuid, 1, 'P', '{projectCode} EMENDAMENTO', 'Piattaforma MyErasmus', 'Emendamento', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid, 1, 'UNITA'' ADULTI UFF KA1', 'S1', 1, '41808', -1, 'N', '326', 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, NULL, 'KA1') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_ist_cfg_ins_protocolli
(id, nu_idaoo, al_sezione, db_oggetto, db_tipo_mezzo, db_tipo_documento, id_macroarea, nu_num_uffici_destinatari, db_1_ufficio_destinatario, fl_1_uff_dest_utenti_co_auto, nu_num_corrispondenti, db_1_corrispondente_cod_sogg, nu_num_allegati, al_genera_timbro_digitale, db_0_allegato_classif_1, id_settore, id_ka, cd_raggruppamento)
VALUES('94d21818-cd9b-4d2b-a16b-1aa834e4c933'::uuid, 1, 'P', '{projectCode} EMENDAMENTO', 'Piattaforma MyErasmus', 'Emendamento', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid, 1, 'UNITA'' I. S. UFFICIO KA1', 'S1', 1, '41808', -1, 'N', '326', 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, NULL, 'KA1') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_ist_cfg_ins_protocolli
(id, nu_idaoo, al_sezione, db_oggetto, db_tipo_mezzo, db_tipo_documento, id_macroarea, nu_num_uffici_destinatari, db_1_ufficio_destinatario, fl_1_uff_dest_utenti_co_auto, nu_num_corrispondenti, db_1_corrispondente_cod_sogg, nu_num_allegati, al_genera_timbro_digitale, db_0_allegato_classif_1, id_settore, id_ka, cd_raggruppamento)
VALUES('fadefcbb-1d41-463d-b275-af94a60a9a92'::uuid, 1, 'P', '{projectCode} EMENDAMENTO', 'Piattaforma MyErasmus', 'Emendamento', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid, 1, 'UNITA'' SCUOLA UFF KA1', 'S1', 1, '41808', -1, 'N', '326', '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, NULL, 'KA1') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_ist_cfg_ins_protocolli
(id, nu_idaoo, al_sezione, db_oggetto, db_tipo_mezzo, db_tipo_documento, id_macroarea, nu_num_uffici_destinatari, db_1_ufficio_destinatario, fl_1_uff_dest_utenti_co_auto, nu_num_corrispondenti, db_1_corrispondente_cod_sogg, nu_num_allegati, al_genera_timbro_digitale, db_0_allegato_classif_1, id_settore, id_ka, cd_raggruppamento)
VALUES('6750ba31-bca5-4ad6-920c-0caaa1e71f03'::uuid, 1, 'P', '{projectCode} EMENDAMENTO', 'Piattaforma MyErasmus', 'Emendamento', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid, 1, 'UNITA'' I. S. UFFICIO KA2', 'S1', 1, '41808', -1, 'N', '325', 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, NULL, 'KA2') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_ist_cfg_ins_protocolli
(id, nu_idaoo, al_sezione, db_oggetto, db_tipo_mezzo, db_tipo_documento, id_macroarea, nu_num_uffici_destinatari, db_1_ufficio_destinatario, fl_1_uff_dest_utenti_co_auto, nu_num_corrispondenti, db_1_corrispondente_cod_sogg, nu_num_allegati, al_genera_timbro_digitale, db_0_allegato_classif_1, id_settore, id_ka, cd_raggruppamento)
VALUES('919d516e-59ea-4b11-bec4-4367ba936f42'::uuid, 1, 'A', '{projectCode} RICHIESTA EMENDAMENTO', 'Piattaforma MyErasmus', 'Richiesta', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid, 1, 'UNITA'' I. S. UFFICIO KA2', 'S1', 1, '41808', -1, 'N', '325', 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, NULL, 'KA2') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_ist_cfg_ins_protocolli
(id, nu_idaoo, al_sezione, db_oggetto, db_tipo_mezzo, db_tipo_documento, id_macroarea, nu_num_uffici_destinatari, db_1_ufficio_destinatario, fl_1_uff_dest_utenti_co_auto, nu_num_corrispondenti, db_1_corrispondente_cod_sogg, nu_num_allegati, al_genera_timbro_digitale, db_0_allegato_classif_1, id_settore, id_ka, cd_raggruppamento)
VALUES('d2c56a0b-91bc-409c-821b-46b75cde2c45'::uuid, 1, 'A', '{projectCode} RICHIESTA EMENDAMENTO', 'Piattaforma MyErasmus', 'Richiesta', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid, 1, 'UNITA'' ADULTI UFF KA2', 'S1', 1, '41808', -1, 'N', '325', 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, NULL, 'KA2') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_ist_cfg_ins_protocolli
(id, nu_idaoo, al_sezione, db_oggetto, db_tipo_mezzo, db_tipo_documento, id_macroarea, nu_num_uffici_destinatari, db_1_ufficio_destinatario, fl_1_uff_dest_utenti_co_auto, nu_num_corrispondenti, db_1_corrispondente_cod_sogg, nu_num_allegati, al_genera_timbro_digitale, db_0_allegato_classif_1, id_settore, id_ka, cd_raggruppamento)
VALUES('404f81b3-d2af-4225-ad0e-d77417a2d396'::uuid, 1, 'P', '{projectCode} EMENDAMENTO', 'Piattaforma MyErasmus', 'Emendamento', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid, 1, 'UNITA'' ADULTI UFF KA2', 'S1', 1, '41808', -1, 'N', '325', 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, NULL, 'KA2') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_ist_cfg_ins_protocolli
(id, nu_idaoo, al_sezione, db_oggetto, db_tipo_mezzo, db_tipo_documento, id_macroarea, nu_num_uffici_destinatari, db_1_ufficio_destinatario, fl_1_uff_dest_utenti_co_auto, nu_num_corrispondenti, db_1_corrispondente_cod_sogg, nu_num_allegati, al_genera_timbro_digitale, db_0_allegato_classif_1, id_settore, id_ka, cd_raggruppamento)
VALUES('69a0cf9b-a08a-4481-9566-aeab20966ec2'::uuid, 1, 'P', '{projectCode} EMENDAMENTO', 'Piattaforma MyErasmus', 'Emendamento', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid, 1, 'UFFICIO KA2 – KA201', 'S1', 1, '41808', -1, 'N', '325', '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '36d01917-25b9-4098-95ce-77200cf73061'::uuid, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_ist_cfg_ins_protocolli
(id, nu_idaoo, al_sezione, db_oggetto, db_tipo_mezzo, db_tipo_documento, id_macroarea, nu_num_uffici_destinatari, db_1_ufficio_destinatario, fl_1_uff_dest_utenti_co_auto, nu_num_corrispondenti, db_1_corrispondente_cod_sogg, nu_num_allegati, al_genera_timbro_digitale, db_0_allegato_classif_1, id_settore, id_ka, cd_raggruppamento)
VALUES('31b320b7-88cb-4dc0-bd62-0627157124fa'::uuid, 1, 'P', '{projectCode} EMENDAMENTO', 'Piattaforma MyErasmus', 'Emendamento', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid, 1, 'UFFICIO KA2 – KA210', 'S1', 1, '41808', -1, 'N', '325', '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '6e10e5d5-5e34-4585-9f47-7b36c01187c4'::uuid, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_ist_cfg_ins_protocolli
(id, nu_idaoo, al_sezione, db_oggetto, db_tipo_mezzo, db_tipo_documento, id_macroarea, nu_num_uffici_destinatari, db_1_ufficio_destinatario, fl_1_uff_dest_utenti_co_auto, nu_num_corrispondenti, db_1_corrispondente_cod_sogg, nu_num_allegati, al_genera_timbro_digitale, db_0_allegato_classif_1, id_settore, id_ka, cd_raggruppamento)
VALUES('00cacb18-8896-454f-892e-82ac4271ec39'::uuid, 1, 'P', '{projectCode} EMENDAMENTO', 'Piattaforma MyErasmus', 'Emendamento', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid, 1, 'UFFICIO KA2 – KA220', 'S1', 1, '41808', -1, 'N', '325', '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_ist_cfg_ins_protocolli
(id, nu_idaoo, al_sezione, db_oggetto, db_tipo_mezzo, db_tipo_documento, id_macroarea, nu_num_uffici_destinatari, db_1_ufficio_destinatario, fl_1_uff_dest_utenti_co_auto, nu_num_corrispondenti, db_1_corrispondente_cod_sogg, nu_num_allegati, al_genera_timbro_digitale, db_0_allegato_classif_1, id_settore, id_ka, cd_raggruppamento)
VALUES('b904cbd5-2601-4f1c-a3fe-474f00d01cd4'::uuid, 1, 'A', '{projectCode} RICHIESTA EMENDAMENTO', 'Piattaforma MyErasmus', 'Richiesta', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid, 1, 'UFFICIO KA2 – KA229', 'S1', 1, '41808', -1, 'N', '325', '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '07fa290f-394c-49a8-a58b-3b4c8cbf98f9'::uuid, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_ist_cfg_ins_protocolli
(id, nu_idaoo, al_sezione, db_oggetto, db_tipo_mezzo, db_tipo_documento, id_macroarea, nu_num_uffici_destinatari, db_1_ufficio_destinatario, fl_1_uff_dest_utenti_co_auto, nu_num_corrispondenti, db_1_corrispondente_cod_sogg, nu_num_allegati, al_genera_timbro_digitale, db_0_allegato_classif_1, id_settore, id_ka, cd_raggruppamento)
VALUES('c06d9ff8-d615-49af-9919-cef95b389504'::uuid, 1, 'A', '{projectCode} RICHIESTA EMENDAMENTO', 'Piattaforma MyErasmus', 'Richiesta', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid, 1, 'UFFICIO KA2 – KA220', 'S1', 1, '41808', -1, 'N', '325', '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_ist_cfg_ins_protocolli
(id, nu_idaoo, al_sezione, db_oggetto, db_tipo_mezzo, db_tipo_documento, id_macroarea, nu_num_uffici_destinatari, db_1_ufficio_destinatario, fl_1_uff_dest_utenti_co_auto, nu_num_corrispondenti, db_1_corrispondente_cod_sogg, nu_num_allegati, al_genera_timbro_digitale, db_0_allegato_classif_1, id_settore, id_ka, cd_raggruppamento)
VALUES('54a3b095-2137-4e7e-8600-716793762dfe'::uuid, 1, 'A', '{projectCode} RICHIESTA EMENDAMENTO', 'Piattaforma MyErasmus', 'Richiesta', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid, 1, 'UFFICIO KA2 – KA201', 'S1', 1, '41808', -1, 'N', '325', '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '36d01917-25b9-4098-95ce-77200cf73061'::uuid, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_ist_cfg_ins_protocolli
(id, nu_idaoo, al_sezione, db_oggetto, db_tipo_mezzo, db_tipo_documento, id_macroarea, nu_num_uffici_destinatari, db_1_ufficio_destinatario, fl_1_uff_dest_utenti_co_auto, nu_num_corrispondenti, db_1_corrispondente_cod_sogg, nu_num_allegati, al_genera_timbro_digitale, db_0_allegato_classif_1, id_settore, id_ka, cd_raggruppamento)
VALUES('bf152f91-5686-4313-be0d-258aefe57d4f'::uuid, 1, 'A', '{projectCode} RICHIESTA EMENDAMENTO', 'Piattaforma MyErasmus', 'Richiesta', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid, 1, 'UFFICIO KA2 – KA210', 'S1', 1, '41808', -1, 'N', '325', '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '6e10e5d5-5e34-4585-9f47-7b36c01187c4'::uuid, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_ist_cfg_ins_protocolli
(id, nu_idaoo, al_sezione, db_oggetto, db_tipo_mezzo, db_tipo_documento, id_macroarea, nu_num_uffici_destinatari, db_1_ufficio_destinatario, fl_1_uff_dest_utenti_co_auto, nu_num_corrispondenti, db_1_corrispondente_cod_sogg, nu_num_allegati, al_genera_timbro_digitale, db_0_allegato_classif_1, id_settore, id_ka, cd_raggruppamento)
VALUES('3c7508ba-7995-46f7-b091-2ed924bec998'::uuid, 1, 'P', '{projectCode} EMENDAMENTO', 'Piattaforma MyErasmus', 'Emendamento', '729ea954-42b0-481b-9b8d-7c7312c6aba3'::uuid, 1, 'UFFICIO KA2 – KA229', 'S1', 1, '41808', -1, 'N', '325', '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '07fa290f-394c-49a8-a58b-3b4c8cbf98f9'::uuid, NULL) ON CONFLICT DO NOTHING;

-- Percorso Emendamenti DECRETI: prerequisito per i collegamenti tipo-documento.
INSERT INTO eplusop.apl_mtd_doc_path_sharepoint
(id, id_unsr, pt_path, db_path, id_settore)
VALUES('b45717a4-ddcb-4578-9eb3-0ba072b8bf03'::uuid, NULL, '/ERASMUS/EMENDAMENTI/DECRETI', 'Path  emendamenti decteti', NULL)
ON CONFLICT DO NOTHING;

-- REL10 file 26: associazione del percorso DECRETI al tipo documento EME_DECRETO.
-- Percorso e tipo documento sono caricati nei moduli precedenti.
INSERT INTO eplusop.apl_mtd_doc_tipidoc_path
(id, id_path, id_tipo_documento)
VALUES('e6788b17-092f-4d22-868f-ee642c248881'::uuid, 'b45717a4-ddcb-4578-9eb3-0ba072b8bf03'::uuid, '1a382cf9-1477-44cd-9f5a-f2f320aae435'::uuid)
ON CONFLICT (id) DO NOTHING;
