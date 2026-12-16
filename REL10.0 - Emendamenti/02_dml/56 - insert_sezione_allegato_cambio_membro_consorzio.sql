-- Insert per sezione allegato aggiunta partner

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning)
VALUES ('bed596fe-2d81-4ba3-8421-a2d71dace226'::uuid, 'EME_RIPART_ATT', 'EME - Ripartizione attività (KA2)', 'Ripartizione attività (KA2)', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL),
('0a54272f-5461-465b-82e7-a4e21de9566f'::uuid, 'EME_MANDATE', 'EME - Mandate', 'Documento mandate', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL),
('f782a9ca-19c2-4968-a515-a258eb04f109'::uuid, 'EME_PRES_NUOVO_PART', 'EME - Presentazione del nuovo partner', 'Presentazione del nuovo partner (background, competenze, esperienza)', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL);

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES ('0132f99c-d6c6-414d-ad27-d80c9625a819'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'f782a9ca-19c2-4968-a515-a258eb04f109'::uuid, 'YES', 'NO', 'YES', 20, NULL, '2026-05-14 16:54:31.434', NULL),
('3586a77f-93b3-4d78-a541-29fb04fd1ef7'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'f172191d-3bd9-4a41-915d-07665e5fafcd'::uuid, 'YES', 'NO', 'YES', 30, NULL, '2026-05-14 16:54:31.400', NULL),
('289764ed-64d7-44d6-b113-f5bff93820c0'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, '0a54272f-5461-465b-82e7-a4e21de9566f'::uuid, 'YES', 'NO', 'YES', 40, NULL, '2026-05-14 16:54:31.419', NULL);

-- Insert per sezione allegato sostituzione partner

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning)
VALUES('526a27fd-e2ae-464c-bea1-670fcddc7d8d'::uuid, 'EME_SPESE_PART_USC', 'EME - Spese sostenute dal partner uscente', 'Eventuali spese già sostenute dal partner uscente', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL),
('0c825716-513a-4c09-9a1f-a98437a9ad23'::uuid, 'EME_RINUN_PART_USC', 'EME - Allegare rinuncia partner uscente', 'Rinuncia formale del partner uscente ', 'NO', 'YES', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL);

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES ('1c353681-97f2-4164-8c9a-df22cfb68397'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'f172191d-3bd9-4a41-915d-07665e5fafcd'::uuid, 'YES', 'NO', 'YES', 20, NULL, '2026-05-14 17:14:58.362', NULL),
('255bbf0c-6d7c-46a4-b631-ed0fae1c2b3e'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, '526a27fd-e2ae-464c-bea1-670fcddc7d8d'::uuid, 'YES', 'NO', 'YES', 30, NULL, '2026-05-14 17:14:58.402', NULL),
('cc2ce139-dddd-455d-b8df-09d91719db14'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, '0c825716-513a-4c09-9a1f-a98437a9ad23'::uuid, 'YES', 'NO', 'YES', 40, NULL, '2026-05-14 17:14:58.432', NULL),
('b2e56cd7-c4f2-4446-bdc9-2dab3afac10d'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, '0a54272f-5461-465b-82e7-a4e21de9566f'::uuid, 'YES', 'NO', 'YES', 50, NULL, '2026-05-14 17:14:58.461', NULL),
('db4596c2-34fb-4bae-83a0-ac7dcb934552'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'ab02eb75-f299-4066-aa37-5d51fe75603c'::uuid, 'NO', 'NO', 'YES', 60, NULL, '2026-05-14 17:14:58.491', NULL);