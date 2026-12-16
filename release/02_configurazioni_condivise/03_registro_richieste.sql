-- CONFIGURAZIONI REGISTRO RICHIESTE
-- Sorgenti REL11: tipi richiesta, ruoli registro, funzioni mittente.
-- Sono inclusi solo gli INSERT, resi ripetibili con ON CONFLICT DO NOTHING.

/* TIPI DOCUMENTO REPORT NECESSARI ALLE TIPOLOGIE DI RICHIESTA
   Anticipati dal modulo documenti/report: le richieste hanno una FK verso
   apl_mtd_doc_tipi_documento. Gli INSERT originali restano nel modulo documenti;
   ON CONFLICT DO NOTHING rende sicura la ripetizione. */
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

/* CONFIGURAZIONE RICHIESTE DI INTEGRAZIONE */
INSERT INTO eplusop.ops_pic_cfg_tipo_richieste
(id, cd_tipologia_richiesta, dl_descr_tipologia_richiesta, fl_richiede_allegati_destinatario, id_tipi_doc_principale, ts_disabilitato, fl_disabilitato, id_programma_eu, tp_invio_tipo_mail, id_oggetto, id_route, fl_richiede_protocollo, nr_ordine_visualizzazione)
VALUES('29874ad3-d2bd-46af-91aa-752264194c45'::uuid, 'RIP_RET_ACC_PROG_RPT', 'Richiesta integrazione Accreditation Progress Report', 'YES', '0096416a-0044-45d5-8df9-61d2e25a965f'::uuid, NULL, 'NO', '9c739fc9-c60e-492d-8476-c690f5a9ba53'::uuid, 'NESSUNA', 'd78e2ce6-4f9c-4339-912b-3eae36a7549d'::uuid, NULL, 'NO', 2) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_tipo_richieste
(id, cd_tipologia_richiesta, dl_descr_tipologia_richiesta, fl_richiede_allegati_destinatario, id_tipi_doc_principale, ts_disabilitato, fl_disabilitato, id_programma_eu, tp_invio_tipo_mail, id_oggetto, id_route, fl_richiede_protocollo, nr_ordine_visualizzazione)
VALUES('a457b687-734a-4df4-80af-12248998b288'::uuid, 'RIP_RET_PER_RPT', 'Richiesta integrazione Periodic Report', 'YES', 'e2b9d6b2-9bb8-4087-8254-8c85bd2af1a1'::uuid, NULL, 'NO', '9c739fc9-c60e-492d-8476-c690f5a9ba53'::uuid, 'NESSUNA', '629b0b42-ccfa-4b57-9075-45346cec3ad9'::uuid, NULL, 'NO', 3) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_tipo_richieste
(id, cd_tipologia_richiesta, dl_descr_tipologia_richiesta, fl_richiede_allegati_destinatario, id_tipi_doc_principale, ts_disabilitato, fl_disabilitato, id_programma_eu, tp_invio_tipo_mail, id_oggetto, id_route, fl_richiede_protocollo, nr_ordine_visualizzazione)
VALUES('9addc6de-f26b-4e8a-8438-70fa53220862'::uuid, 'RIP_RET_PROG_RPT', 'Richiesta integrazione Progress Report', 'YES', 'ef8af90d-d217-4d8d-81ca-ca0c748e4840'::uuid, NULL, 'NO', '9c739fc9-c60e-492d-8476-c690f5a9ba53'::uuid, 'NESSUNA', '49eadc0e-02cb-4b3f-93d3-0908f9e86fe3'::uuid, NULL, 'NO', 1) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_tipo_richieste
(id, cd_tipologia_richiesta, dl_descr_tipologia_richiesta, fl_richiede_allegati_destinatario, id_tipi_doc_principale, ts_disabilitato, fl_disabilitato, id_programma_eu, tp_invio_tipo_mail, id_oggetto, id_route, fl_richiede_protocollo, nr_ordine_visualizzazione)
VALUES('43929b49-8d53-4cc7-9a55-0ef19f7bc79e'::uuid, 'RIP_SOLL_AC_PROG_RPT', 'Sollecito integrazione Accreditation Progress Report', 'NO', '7397f353-b1b4-40e1-b475-f8188f3ccace'::uuid, NULL, 'NO', '9c739fc9-c60e-492d-8476-c690f5a9ba53'::uuid, 'NESSUNA', '40ed824d-f614-43b7-aefa-fc72d6cfd27b'::uuid, NULL, 'NO', 3) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_tipo_richieste
(id, cd_tipologia_richiesta, dl_descr_tipologia_richiesta, fl_richiede_allegati_destinatario, id_tipi_doc_principale, ts_disabilitato, fl_disabilitato, id_programma_eu, tp_invio_tipo_mail, id_oggetto, id_route, fl_richiede_protocollo, nr_ordine_visualizzazione)
VALUES('96ba6b92-c657-4002-a728-31de7e286d0b'::uuid, 'RIP_SOLL_INV_RPT', 'Sollecito invio report', 'NO', '267674f8-66cd-429f-a2e1-df7cc2ffb1fa'::uuid, NULL, 'NO', '9c739fc9-c60e-492d-8476-c690f5a9ba53'::uuid, 'NESSUNA', '6f1a454c-0c8c-42cf-8d32-03a3ffff3ab8'::uuid, NULL, 'NO', 4) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_tipo_richieste
(id, cd_tipologia_richiesta, dl_descr_tipologia_richiesta, fl_richiede_allegati_destinatario, id_tipi_doc_principale, ts_disabilitato, fl_disabilitato, id_programma_eu, tp_invio_tipo_mail, id_oggetto, id_route, fl_richiede_protocollo, nr_ordine_visualizzazione)
VALUES('c2a8c705-ccd3-4480-af35-4b4685640644'::uuid, 'RIP_SOLL_PER_RPT', 'Sollecito integrazione Periodic Report', 'NO', '7397f353-b1b4-40e1-b475-f8188f3ccace'::uuid, NULL, 'NO', '9c739fc9-c60e-492d-8476-c690f5a9ba53'::uuid, 'NESSUNA', 'b46d540c-096b-4c7e-9218-125cc22e67c8'::uuid, NULL, 'NO', 4) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_tipo_richieste
(id, cd_tipologia_richiesta, dl_descr_tipologia_richiesta, fl_richiede_allegati_destinatario, id_tipi_doc_principale, ts_disabilitato, fl_disabilitato, id_programma_eu, tp_invio_tipo_mail, id_oggetto, id_route, fl_richiede_protocollo, nr_ordine_visualizzazione)
VALUES('15093945-884b-4e0e-afac-045af8ded29e'::uuid, 'RIP_SOLL_PROG_RPT', 'Sollecito integrazione Progress Report', 'NO', '7397f353-b1b4-40e1-b475-f8188f3ccace'::uuid, NULL, 'NO', '9c739fc9-c60e-492d-8476-c690f5a9ba53'::uuid, 'NESSUNA', 'd76c3c0d-eb8e-4397-9567-4206d248ec57'::uuid, NULL, 'NO', 3) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_tipo_richieste
(id, cd_tipologia_richiesta, dl_descr_tipologia_richiesta, fl_richiede_allegati_destinatario, id_tipi_doc_principale, ts_disabilitato, fl_disabilitato, id_programma_eu, tp_invio_tipo_mail, id_oggetto, id_route, fl_richiede_protocollo, nr_ordine_visualizzazione)
VALUES('39813cd4-2ac4-4777-929a-efcf3a7813c9'::uuid, 'RIP_SOLL_RETT_RPT', 'Sollecito integrazione report Intermedio', 'NO', '7397f353-b1b4-40e1-b475-f8188f3ccace'::uuid, NULL, 'NO', '9c739fc9-c60e-492d-8476-c690f5a9ba53'::uuid, 'NESSUNA', 'c731da1b-a17e-4dc5-b6bc-4e2aaa7ec52c'::uuid, NULL, 'NO', 3) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_tipo_richieste
(id, cd_tipologia_richiesta, dl_descr_tipologia_richiesta, fl_richiede_allegati_destinatario, id_tipi_doc_principale, ts_disabilitato, fl_disabilitato, id_programma_eu, tp_invio_tipo_mail, id_oggetto, id_route, fl_richiede_protocollo, nr_ordine_visualizzazione)
VALUES('07bad7a3-da5f-42cd-aaf2-3e49de1f7250'::uuid, 'RIP_SOLL_ULTIM_RPT', 'Ultimatum integrazione report intermedio', 'NO', '21d8c8f1-849f-4bea-896c-684e9580d0e0'::uuid, NULL, 'NO', '9c739fc9-c60e-492d-8476-c690f5a9ba53'::uuid, 'NESSUNA', '553d237b-5a33-442d-ab9c-b675b6404143'::uuid, NULL, 'NO', 5) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_tipo_richieste
(id, cd_tipologia_richiesta, dl_descr_tipologia_richiesta, fl_richiede_allegati_destinatario, id_tipi_doc_principale, ts_disabilitato, fl_disabilitato, id_programma_eu, tp_invio_tipo_mail, id_oggetto, id_route, fl_richiede_protocollo, nr_ordine_visualizzazione)
VALUES('be53cc08-4bd7-429f-8e53-2dd85d23ffaf'::uuid, 'RIP_ULTIM_AC_PRO_RPT', 'Ultimatum integrazione Accreditation Progress Report', 'NO', '21d8c8f1-849f-4bea-896c-684e9580d0e0'::uuid, NULL, 'NO', '9c739fc9-c60e-492d-8476-c690f5a9ba53'::uuid, 'NESSUNA', '987c4b9e-dd11-463f-b2e5-7c3f72fb59df'::uuid, NULL, 'NO', 5) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_tipo_richieste
(id, cd_tipologia_richiesta, dl_descr_tipologia_richiesta, fl_richiede_allegati_destinatario, id_tipi_doc_principale, ts_disabilitato, fl_disabilitato, id_programma_eu, tp_invio_tipo_mail, id_oggetto, id_route, fl_richiede_protocollo, nr_ordine_visualizzazione)
VALUES('2e92cd16-7a82-4718-9d50-d0f97f1b94c0'::uuid, 'RIP_ULTIM_INV_RPT', 'Sollecito invio report con ultimatum', 'NO', '9c3eeb80-6f47-4a10-9f57-747f2bb1c1a7'::uuid, NULL, 'NO', '9c739fc9-c60e-492d-8476-c690f5a9ba53'::uuid, 'NESSUNA', '63a6787b-bf0b-4d7c-b86e-dd8aac5e0d22'::uuid, NULL, 'NO', 4) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_tipo_richieste
(id, cd_tipologia_richiesta, dl_descr_tipologia_richiesta, fl_richiede_allegati_destinatario, id_tipi_doc_principale, ts_disabilitato, fl_disabilitato, id_programma_eu, tp_invio_tipo_mail, id_oggetto, id_route, fl_richiede_protocollo, nr_ordine_visualizzazione)
VALUES('98d6d179-5155-4b00-b86d-cc4042fb67c5'::uuid, 'RIP_ULTIM_PER_RPT', 'Ultimatum integrazione Periodic Report', 'NO', '21d8c8f1-849f-4bea-896c-684e9580d0e0'::uuid, NULL, 'NO', '9c739fc9-c60e-492d-8476-c690f5a9ba53'::uuid, 'NESSUNA', '02414983-0ea9-4ddc-8242-45da2f212afe'::uuid, NULL, 'NO', 5) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_tipo_richieste
(id, cd_tipologia_richiesta, dl_descr_tipologia_richiesta, fl_richiede_allegati_destinatario, id_tipi_doc_principale, ts_disabilitato, fl_disabilitato, id_programma_eu, tp_invio_tipo_mail, id_oggetto, id_route, fl_richiede_protocollo, nr_ordine_visualizzazione)
VALUES('a4a8c2d5-f51b-4e97-967f-d56b8919ca70'::uuid, 'RIP_ULTIM_PROG_RPT', 'Ultimatum integrazione Progress Report', 'NO', '21d8c8f1-849f-4bea-896c-684e9580d0e0'::uuid, NULL, 'NO', '9c739fc9-c60e-492d-8476-c690f5a9ba53'::uuid, 'NESSUNA', '4d38946a-dc27-4996-bb40-1089e18f60c7'::uuid, NULL, 'NO', 5) ON CONFLICT DO NOTHING;

/* RUOLI RICHIESTE */
INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('a7fa9556-4e8a-4f10-81d1-e27dbafea3f4'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e009'::uuid, '9addc6de-f26b-4e8a-8438-70fa53220862'::uuid, 'DESTINATARIO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('5509a121-3031-4938-ae1e-244e9c6de5ca'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e009'::uuid, 'a457b687-734a-4df4-80af-12248998b288'::uuid, 'DESTINATARIO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('543afac7-8102-4c3f-b442-e28be6fef6b2'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e009'::uuid, '96ba6b92-c657-4002-a728-31de7e286d0b'::uuid, 'DESTINATARIO') ON CONFLICT DO NOTHING;

/*INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('3ce80cfd-e1a0-431a-a3d7-dd8624ee7d70'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e009'::uuid, '07bad7a3-da5f-42cd-aaf2-3e49de1f7250'::uuid, 'DESTINATARIO');*/
INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('e96fcb84-b14f-445d-be57-191c3bb60979'::uuid, 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, '9addc6de-f26b-4e8a-8438-70fa53220862'::uuid, 'MITTENTE') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('10d0a1ee-c636-4474-a5fd-ba7f204271c9'::uuid, 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, 'a457b687-734a-4df4-80af-12248998b288'::uuid, 'MITTENTE') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('4a333a25-530d-4bc0-8e7b-368f3476c911'::uuid, 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, '96ba6b92-c657-4002-a728-31de7e286d0b'::uuid, 'MITTENTE') ON CONFLICT DO NOTHING;

/*INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('703b41e0-5617-49ef-a890-90900797401a'::uuid, 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, '07bad7a3-da5f-42cd-aaf2-3e49de1f7250'::uuid, 'MITTENTE');*/
INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('fb2ae13e-f4a9-4f08-a084-a919108db6f1'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e008'::uuid, '9addc6de-f26b-4e8a-8438-70fa53220862'::uuid, 'DESTINATARIO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('7713bffc-9f8d-4733-bf08-c0d8d2fe7805'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e008'::uuid, 'a457b687-734a-4df4-80af-12248998b288'::uuid, 'DESTINATARIO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('d429e828-1e1c-4fb3-a54f-847d24c957ab'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e008'::uuid, '96ba6b92-c657-4002-a728-31de7e286d0b'::uuid, 'DESTINATARIO') ON CONFLICT DO NOTHING;

/*INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('2c556470-46b1-4fc9-b4e3-24247a44ffe3'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e008'::uuid, '07bad7a3-da5f-42cd-aaf2-3e49de1f7250'::uuid, 'DESTINATARIO');*/
INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('7f98df57-dc44-4d5e-b032-2cef7199d707'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e009'::uuid, '29874ad3-d2bd-46af-91aa-752264194c45'::uuid, 'DESTINATARIO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('086c16f0-ff1e-4e5e-ab77-82df44d8a425'::uuid, 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, '29874ad3-d2bd-46af-91aa-752264194c45'::uuid, 'MITTENTE') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('4555beb6-d3db-4961-ae58-5606a217ad9a'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e008'::uuid, '29874ad3-d2bd-46af-91aa-752264194c45'::uuid, 'DESTINATARIO') ON CONFLICT DO NOTHING;

/*INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('02d36ce5-93e4-4ed0-aa50-84d3cdb89d54'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e009'::uuid, '39813cd4-2ac4-4777-929a-efcf3a7813c9'::uuid, 'DESTINATARIO');
INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('536a4b98-b79a-4b0d-9ce6-9c3a65b65b8e'::uuid, 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, '39813cd4-2ac4-4777-929a-efcf3a7813c9'::uuid, 'MITTENTE');
INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('7010d0e8-d408-4a31-ba81-572d2043b51f'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e008'::uuid, '39813cd4-2ac4-4777-929a-efcf3a7813c9'::uuid, 'DESTINATARIO');*/
-- OPS_PIC_CFG_REGISTRO_RICHIESTE_RUOLI RIP_SOLL_PROG_RPT
INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('62d834c7-e3e1-443b-8d59-7db18d85be2e'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e009'::uuid, '15093945-884b-4e0e-afac-045af8ded29e'::uuid, 'DESTINATARIO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('804a5ef6-7c3f-416a-9556-af076b2f78bd'::uuid, 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, '15093945-884b-4e0e-afac-045af8ded29e'::uuid, 'MITTENTE') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('b2ac0e3b-96c3-4c8e-9ccb-7a124204f839'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e008'::uuid, '15093945-884b-4e0e-afac-045af8ded29e'::uuid, 'DESTINATARIO') ON CONFLICT DO NOTHING;

-- OPS_PIC_CFG_REGISTRO_RICHIESTE_RUOLI RIP_SOLL_PER_RPT
INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('16c77c69-b6da-481c-b236-6bd53b25ac9a'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e009'::uuid, 'c2a8c705-ccd3-4480-af35-4b4685640644'::uuid, 'DESTINATARIO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('69e90f02-c634-4c47-9c2f-15d2bdd915ad'::uuid, 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, 'c2a8c705-ccd3-4480-af35-4b4685640644'::uuid, 'MITTENTE') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('766e60c3-6406-43d2-bbac-ebbf41c75400'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e008'::uuid, 'c2a8c705-ccd3-4480-af35-4b4685640644'::uuid, 'DESTINATARIO') ON CONFLICT DO NOTHING;

-- OPS_PIC_CFG_REGISTRO_RICHIESTE_RUOLI RIP_SOLL_AC_PROG_RPT
INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('b0d1e2a9-80c5-42fc-b850-f0d9ec6e6010'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e009'::uuid, '43929b49-8d53-4cc7-9a55-0ef19f7bc79e'::uuid, 'DESTINATARIO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('1d19a61a-8211-4a97-b431-f964ebc9f7ef'::uuid, 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, '43929b49-8d53-4cc7-9a55-0ef19f7bc79e'::uuid, 'MITTENTE') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('ce49ddf4-4694-426b-a587-61c28ad953d6'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e008'::uuid, '43929b49-8d53-4cc7-9a55-0ef19f7bc79e'::uuid, 'DESTINATARIO') ON CONFLICT DO NOTHING;

-- OPS_PIC_CFG_REGISTRO_RICHIESTE_RUOLI RIP_ULTIM_PROG_RPT
INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('27ebf59c-8510-4677-9e7c-785c44483e94'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e009'::uuid, 'a4a8c2d5-f51b-4e97-967f-d56b8919ca70'::uuid, 'DESTINATARIO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('6eaae6ca-4bc2-4213-bd4a-cabf978a797b'::uuid, 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, 'a4a8c2d5-f51b-4e97-967f-d56b8919ca70'::uuid, 'MITTENTE') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('aac989a7-1301-45e1-930c-819af04a506b'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e008'::uuid, 'a4a8c2d5-f51b-4e97-967f-d56b8919ca70'::uuid, 'DESTINATARIO') ON CONFLICT DO NOTHING;

-- OPS_PIC_CFG_REGISTRO_RICHIESTE_RUOLI RIP_ULTIM_PER_RPT
INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('aeac1c9b-b40e-4315-84f1-2f3f8581aa92'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e009'::uuid, '98d6d179-5155-4b00-b86d-cc4042fb67c5'::uuid, 'DESTINATARIO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('c103b995-9836-489b-8901-49cde14c3b9d'::uuid, 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, '98d6d179-5155-4b00-b86d-cc4042fb67c5'::uuid, 'MITTENTE') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('c8ab534b-7de8-4406-bc3a-98ea129f67ce'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e008'::uuid, '98d6d179-5155-4b00-b86d-cc4042fb67c5'::uuid, 'DESTINATARIO') ON CONFLICT DO NOTHING;

-- OPS_PIC_CFG_REGISTRO_RICHIESTE_RUOLI RIP_ULTIM_AC_PRO_RPT
INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('cbc115f8-4509-43fd-90ab-7331c0a90ce4'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e009'::uuid, 'be53cc08-4bd7-429f-8e53-2dd85d23ffaf'::uuid, 'DESTINATARIO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('101e439a-ad79-45ae-954c-3d5a766cccc4'::uuid, 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, 'be53cc08-4bd7-429f-8e53-2dd85d23ffaf'::uuid, 'MITTENTE') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('4d459a5a-b6f3-4371-8504-bb05b2e16df1'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e008'::uuid, 'be53cc08-4bd7-429f-8e53-2dd85d23ffaf'::uuid, 'DESTINATARIO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('316fc829-4fb0-4baf-90ae-0c2683bf0a3e'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e009'::uuid, '2e92cd16-7a82-4718-9d50-d0f97f1b94c0'::uuid, 'DESTINATARIO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('361019f9-897d-4291-92d3-aab70e1c9843'::uuid, 'df349a52-88a3-2780-d92e-4f1d394f6bde'::uuid, '2e92cd16-7a82-4718-9d50-d0f97f1b94c0'::uuid, 'MITTENTE') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cfg_registro_richieste_ruoli
(id, id_ruolo, id_tipo_richiesta, tp_direzione_richiesta)
VALUES('6ee35bac-ff1b-48d3-9044-6883ed0516f7'::uuid, '6221827b-9b0c-49ff-8c20-a2772ae2e008'::uuid, '2e92cd16-7a82-4718-9d50-d0f97f1b94c0'::uuid, 'DESTINATARIO') ON CONFLICT DO NOTHING;

/* CONFIGURAZIONE FUNZIONALITA' RICHIESTE MITTENTE */
INSERT INTO eplusop.ops_pic_cgf_funzioni_richieste_mittente
(id, id_tipo_richieste, id_funzione_richiesta)
VALUES('41567154-0175-4082-80f6-76dcfcdf363c'::uuid, 'a457b687-734a-4df4-80af-12248998b288'::uuid, '49fcdc3d-6440-4518-bb72-5be383c8bdfd'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cgf_funzioni_richieste_mittente
(id, id_tipo_richieste, id_funzione_richiesta)
VALUES('fb87edd9-6945-4bc3-b330-6e1d05dfdc49'::uuid, '9addc6de-f26b-4e8a-8438-70fa53220862'::uuid, '49fcdc3d-6440-4518-bb72-5be383c8bdfd'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cgf_funzioni_richieste_mittente
(id, id_tipo_richieste, id_funzione_richiesta)
VALUES('aa0b5585-d927-4f3c-b2a7-86ee2c1d7f72'::uuid, '29874ad3-d2bd-46af-91aa-752264194c45'::uuid, '49fcdc3d-6440-4518-bb72-5be383c8bdfd'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cgf_funzioni_richieste_mittente
(id, id_tipo_richieste, id_funzione_richiesta)
VALUES('c998edfe-e053-4ccc-a054-e1e3a689f62a'::uuid, '96ba6b92-c657-4002-a728-31de7e286d0b'::uuid, '49fcdc3d-6440-4518-bb72-5be383c8bdfd'::uuid) ON CONFLICT DO NOTHING;

/*INSERT INTO eplusop.ops_pic_cgf_funzioni_richieste_mittente
(id, id_tipo_richieste, id_funzione_richiesta)
VALUES('b916f58c-76ad-48b1-905e-4983aeda2347'::uuid, '39813cd4-2ac4-4777-929a-efcf3a7813c9'::uuid, '49fcdc3d-6440-4518-bb72-5be383c8bdfd'::uuid);
INSERT INTO eplusop.ops_pic_cgf_funzioni_richieste_mittente
(id, id_tipo_richieste, id_funzione_richiesta)
VALUES('2da8b83c-15b8-4698-b874-432b75bcd835'::uuid, '07bad7a3-da5f-42cd-aaf2-3e49de1f7250'::uuid, '49fcdc3d-6440-4518-bb72-5be383c8bdfd'::uuid);*/
--  OPS_PIC_CGF_FUNZIONI_RICHIESTE_MITTENTE RIP_SOLL_PROG_RPT
INSERT INTO eplusop.ops_pic_cgf_funzioni_richieste_mittente
(id, id_tipo_richieste, id_funzione_richiesta)
VALUES('769850b8-bc86-46fc-831b-b09395d9eed3'::uuid, '15093945-884b-4e0e-afac-045af8ded29e'::uuid, '49fcdc3d-6440-4518-bb72-5be383c8bdfd'::uuid) ON CONFLICT DO NOTHING;

--RIP_SOLL_AC_PROG_RPT
INSERT INTO eplusop.ops_pic_cgf_funzioni_richieste_mittente
(id, id_tipo_richieste, id_funzione_richiesta)
VALUES('ceb06c4b-a58a-4c1a-bc95-390281d1a8c2'::uuid, '43929b49-8d53-4cc7-9a55-0ef19f7bc79e'::uuid, '49fcdc3d-6440-4518-bb72-5be383c8bdfd'::uuid) ON CONFLICT DO NOTHING;

--RIP_SOLL_PER_RPT
INSERT INTO eplusop.ops_pic_cgf_funzioni_richieste_mittente
(id, id_tipo_richieste, id_funzione_richiesta)
VALUES('3d412e1a-c33a-4cc6-80a2-d329cfd6aab3'::uuid, 'c2a8c705-ccd3-4480-af35-4b4685640644'::uuid, '49fcdc3d-6440-4518-bb72-5be383c8bdfd'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cgf_funzioni_richieste_mittente
(id, id_tipo_richieste, id_funzione_richiesta)
VALUES('6f22ac16-f4de-4635-9243-891ff51ab21c'::uuid, 'a4a8c2d5-f51b-4e97-967f-d56b8919ca70'::uuid, '49fcdc3d-6440-4518-bb72-5be383c8bdfd'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cgf_funzioni_richieste_mittente
(id, id_tipo_richieste, id_funzione_richiesta)
VALUES('ab48eb5e-69df-40bf-b6bb-c728e0ba228f'::uuid, '98d6d179-5155-4b00-b86d-cc4042fb67c5'::uuid, '49fcdc3d-6440-4518-bb72-5be383c8bdfd'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cgf_funzioni_richieste_mittente
(id, id_tipo_richieste, id_funzione_richiesta)
VALUES('c8282af5-01f3-4e7e-a0b2-91226322c89f'::uuid, 'be53cc08-4bd7-429f-8e53-2dd85d23ffaf'::uuid, '49fcdc3d-6440-4518-bb72-5be383c8bdfd'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_pic_cgf_funzioni_richieste_mittente
(id, id_tipo_richieste, id_funzione_richiesta)
VALUES('ba274467-e445-42eb-b675-f5e0abed8a03'::uuid, '2e92cd16-7a82-4718-9d50-d0f97f1b94c0'::uuid, '49fcdc3d-6440-4518-bb72-5be383c8bdfd'::uuid) ON CONFLICT DO NOTHING;
