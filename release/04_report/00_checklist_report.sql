-- CONFIGURAZIONI CHECKLIST REPORT
-- Sorgenti REL11: tipi, gruppi, sezioni, abilitazioni e allegati.
-- INSERT resi ripetibili con ON CONFLICT DO NOTHING.
-- Gli UPDATE/DELETE presenti negli storici non sono inclusi.

/* TIPOLOGIA REPORT (CHECKLIST) */  
INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato, task_name)
VALUES ('8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'PR_CHECK_ACC_PROGRESS_REPORT', 'Accreditation Progress Report', 'RIP', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 1600, 'NO', NULL, 'PR_CHECK_ACC_PROGRESS_REPORT') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato, task_name)
VALUES ('b87d8ec8-0523-4381-80ae-892a5bf766ca'::uuid, 'PR_CHECK_ACC_PROGRESS_REPORT_ASSENTE', 'Accreditation Progress Report Assente', 'RIP', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 1700, 'NO', NULL, 'PR_CHECK_ACC_PROGRESS_REPORT') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato, task_name)
VALUES ('00e075d0-980d-4371-9868-b3af737c9161'::uuid, 'PR_RIP_ACC_PROGRESS_REPORT', 'Accreditation progress report', 'CHECKLIST', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 100, 'NO', NULL, 'PR_CHECK_ACC_PROGRESS_REPORT') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato, task_name)
VALUES ('d2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'PRE_CHECK_PERIODIC_REPORT', 'Periodic Report', 'RIP', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 1200, 'NO', NULL, 'PRE_CHECK_PERIODIC_REPORT') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato, task_name)
VALUES ('02634f69-d27f-4686-a874-d4bd016eab28'::uuid, 'PRE_CHECK_PERIODIC_REPORT_ASSENTE', 'Periodic Report Assente', 'RIP', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 1300, 'NO', NULL, 'PRE_CHECK_PERIODIC_REPORT') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato, task_name)
VALUES ('a9ba7652-5e63-4682-83fe-1bbb6a469aa3'::uuid, 'PRE_RIP_PERIODIC_REPORT', 'Periodic report', 'CHECKLIST', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 100, 'NO', NULL, 'PRE_CHECK_PERIODIC_REPORT') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato, task_name)
VALUES ('9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'PRO_CHECK_PROGRESS_REPORT', 'Progress Report', 'RIP', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 1400, 'NO', NULL, 'PRO_CHECK_PROGRESS_REPORT') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato, task_name)
VALUES ('5f1474c6-a9ca-4c79-882b-d894400437b2'::uuid, 'PRO_CHECK_PROGRESS_REPORT_ASSENTE', 'Progress Report Assente', 'RIP', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 1500, 'NO', NULL, 'PRO_CHECK_PROGRESS_REPORT') ON CONFLICT DO NOTHING;



/* SE INSERT VA IN ERRORE DI CHIAVE DUPLICATA USARE QUESTO SCRIPT, ALCUNE RIGHE SONO STATE INSERITE DAGLI EMENDAMENTI */






-- Tipo checklist utilizzato dalle sezioni di emendamento.


/* GRUPPI REPORT (CHECKLIST) */

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('d5460044-d6e6-4890-a689-adcd0f7a817c'::uuid, 'RIP_ACC_PRG_CHK_ER_PLAN_UPDATE', 'Erasmus Plan Update', NULL, 'NO', NULL, NULL, NULL, 'KA120', 20, 'YES', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('10f181d0-3da2-4066-a712-0ad52f2e1f15'::uuid, 'RIP_ACC_PRG_CHK_ESITO', 'Esito', NULL, 'NO', NULL, NULL, NULL, 'KA120', 50, 'YES', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('5e322bed-e9b7-4349-a18c-85457eebc98e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO', 'Giudizio', NULL, 'NO', NULL, NULL, NULL, 'KA120', 40, 'NO', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('6653deef-66bb-4f0e-bb43-33c1c0734a15'::uuid, 'RIP_ACC_PRG_CHK_NOTE', 'Note', NULL, 'NO', NULL, NULL, NULL, 'KA120', 30, 'YES', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('61e146c3-fe21-48a0-bcdf-4806ab87a982'::uuid, 'RIP_ACC_PRG_CHK_REGOLARITA_FORMALE', 'Regolarità formale', NULL, 'NO', NULL, NULL, NULL, 'KA120', 10, 'YES', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('b8a910eb-315f-49de-9aae-fb8f03ff4e04'::uuid, 'RIP_ACC_PRG_CHK_REPORT_ASSENTE', 'Report assente', '', 'NO', NULL, NULL, NULL, NULL, 10, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('50789f0c-7e38-4cce-a0b8-e70cfaf27f0a'::uuid, 'RIP_CHK_FILES', 'Gruppo dedicato alla sezione file allegati al report', NULL, 'NO', NULL, NULL, NULL, NULL, 1, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('1499a41c-96ce-4e05-8b37-716e697398c9'::uuid, 'RIP_PER_CHK_ESITO', 'Esito', NULL, 'NO', NULL, NULL, NULL, NULL, 60, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('d95ef973-7e4f-4d44-a0c7-35943b63b33b'::uuid, 'RIP_PER_CHK_KA171_BUDGET', 'Budget', NULL, 'NO', NULL, NULL, 'HED', 'KA171', 30, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('91d98149-ddfd-4292-91b3-91c6d2490f2c'::uuid, 'RIP_PER_CHK_KA171_HED_REGOLARITA_FORMALE', 'Regolarità formale', NULL, 'NO', NULL, NULL, 'HED', 'KA171', 10, 'YES', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('6f528851-fdbb-433a-9d22-c48cce927e1f'::uuid, 'RIP_PER_CHK_KA171_VERIFICA', 'Verifica', NULL, 'NO', NULL, NULL, 'HED', 'KA171', 20, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('9fb5c3a7-4a64-4867-8fe5-3c69eb41a7d8'::uuid, 'RIP_PER_CHK_KA220_ADU_IMPL_PROGETTO', 'Implementazione del progetto', NULL, 'NO', NULL, NULL, 'ADU', 'KA220', 20, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('7b29df6a-5311-4b10-9abb-9a66d0eccdbd'::uuid, 'RIP_PER_CHK_KA220_BUDGET', 'Budget', NULL, 'NO', NULL, NULL, NULL, 'KA220', 30, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('29c36308-4ce8-4356-b0a9-0a9ceb931da4'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO', 'Giudizio', NULL, 'NO', NULL, NULL, NULL, 'KA220', 40, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('b8538b76-044f-4e06-b1cf-4998b74dd46b'::uuid, 'RIP_PER_CHK_KA220_HED_IMPL_PROGETTO', 'Implementazione del progetto', NULL, 'NO', NULL, NULL, 'HED', 'KA220', 20, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('b30d73cb-3ff8-4536-8efd-0f95dd8dae4c'::uuid, 'RIP_PER_CHK_KA220_SCH_IMPL_PROGETTO', 'Implementazione del progetto', NULL, 'NO', NULL, NULL, 'SCH', 'KA220', 20, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('3049c1fd-ff21-457d-8f9a-5ab1823c4814'::uuid, 'RIP_PER_CHK_NOTE', 'Note', NULL, 'NO', NULL, NULL, NULL, NULL, 30, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('428a94f3-1131-4133-9514-b24af653bf31'::uuid, 'RIP_PER_CHK_REGOLARITA_FORMALE', 'Regolarità formale', '<p><strong>Verifiche di regolarità formale</strong></p>
  <p>La presente sezione raccoglie i controlli preliminari volti a verificare la completezza
  e la correttezza formale della documentazione trasmessa dal beneficiario.</p>
  <ul>
    <li>Presenza e correttezza degli allegati obbligatori</li>
    <li>Validità della firma digitale del Rappresentante Legale</li>
    <li>Coerenza dei dati anagrafici con i sistemi ufficiali (PMM / ORS)</li>
  </ul>
  <p><em>Nota:</em> la presenza di uno o più item con esito negativo può determinare
  l''avvio di una richiesta di integrazione.</p>', 'NO', NULL, NULL, NULL, 'KA220', 10, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('e4dd7dd9-5a7b-4ee3-9e22-9a6658eb3f4d'::uuid, 'RIP_PER_CHK_REPORT_ASSENTE', 'Report assente', '', 'NO', NULL, NULL, NULL, NULL, 10, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('8a4b1d17-b3ac-431d-9770-946ab69b1e7e'::uuid, 'RIP_PER_UPLOAD_FILE', 'Caricamento manuale file periodic report', NULL, 'NO', NULL, NULL, NULL, NULL, 70, 'YES', '2026-05-20 12:47:29.662', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('8568c10a-3e3f-4c39-b9d4-e98fcb45e2c0'::uuid, 'RIP_PRO_CHK_ESITO', 'Esito', NULL, 'NO', NULL, NULL, NULL, NULL, 50, 'YES', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('e6ff5ceb-8b54-41ed-947e-ffc23197d6ee'::uuid, 'RIP_PRO_CHK_GIUDIZIO', 'Giudizio', NULL, 'NO', NULL, NULL, NULL, NULL, 40, 'YES', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('4fd4e193-5378-4af6-905c-7e42f95d903f'::uuid, 'RIP_PRO_CHK_KA220_ADU_IMPL_PROGETTO', 'Implementazione del progetto', NULL, 'NO', NULL, NULL, 'ADU', 'KA220', 20, 'YES', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('5e0f4edd-6d2a-4000-9354-00f47aea9f59'::uuid, 'RIP_PRO_CHK_KA220_HED_IMPL_PROGETTO', 'Implementazione del progetto', NULL, 'NO', NULL, NULL, 'HED', 'KA220', 20, 'YES', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('256ef8d3-c4ac-45bc-b717-665976385a68'::uuid, 'RIP_PRO_CHK_KA220_SCH_IMPL_PROGETTO', 'Implementazione del progetto', NULL, 'NO', NULL, NULL, 'SCH', 'KA220', 20, 'YES', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('b439f47b-f009-41e5-8eb2-d26fd20ee7fa'::uuid, 'RIP_PRO_CHK_NOTE', 'Note', NULL, 'NO', NULL, NULL, NULL, NULL, 30, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('aeb6f2d5-5c5d-4106-be6f-4e38f05871d6'::uuid, 'RIP_PRO_CHK_REGOLARITA_FORMALE', 'Regolarità formale', NULL, 'NO', NULL, NULL, NULL, NULL, 10, 'YES', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES ('6e9db05f-0d6b-442a-9bcd-ffb79ed7054b'::uuid, 'RIP_PRO_CHK_REPORT_ASSENTE', 'Report assente', '', 'NO', NULL, NULL, NULL, NULL, 10, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

/* SEZIONE CHECKLIST */
INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('8ba27001-50db-439e-9acb-ba26d7d4bf77'::uuid, 'd5460044-d6e6-4890-a689-adcd0f7a817c'::uuid, 'RIP_ACC_PRG_CHK_ER_PLAN_UPDATE', 'Erasmus Plan Update', 20, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('44c6d779-8fd8-4985-a531-523176ff1fbf'::uuid, '10f181d0-3da2-4066-a712-0ad52f2e1f15'::uuid, 'RIP_ACC_PRG_CHK_ESITO', 'Esito', 50, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('46afad09-629b-4d05-806a-a804124af40e'::uuid, '5e322bed-e9b7-4349-a18c-85457eebc98e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO', 'Giudizio', 40, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('4516e7a8-362a-4d7c-9a0f-824a37656a0f'::uuid, '6653deef-66bb-4f0e-bb43-33c1c0734a15'::uuid, 'RIP_ACC_PRG_CHK_NOTE', 'Note', 30, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, '61e146c3-fe21-48a0-bcdf-4806ab87a982'::uuid, 'RIP_ACC_PRG_CHK_REGOLARITA_FORMALE', 'Regolarità formale', 10, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('a6163e15-b30c-4da7-a670-c113d163ea08'::uuid, 'b8a910eb-315f-49de-9aae-fb8f03ff4e04'::uuid, 'RIP_ACC_PRG_CHK_REPORT_ASSENTE', 'Report assente', 10, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', 'b87d8ec8-0523-4381-80ae-892a5bf766ca'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('476ff931-db24-430c-80b1-81357652802c'::uuid, '50789f0c-7e38-4cce-a0b8-e70cfaf27f0a'::uuid, 'RIP_CHK_FILE_ALLEGATI', 'File Allegati generici', 0, 'YES', 'NO', 'NO', NULL, '2026-05-11 12:30:21.400', NULL, NULL, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('e09ab244-f882-4707-af6f-43f655772653'::uuid, '1499a41c-96ce-4e05-8b37-716e697398c9'::uuid, 'RIP_PER_CHK_ESITO', 'Esito', 60, 'YES', 'NO', 'NO', NULL, '2026-04-15 17:31:24.629', NULL, NULL, 'NO', 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('2a291c1f-f926-474e-ac4e-cdc7bafd428c'::uuid, '8a4b1d17-b3ac-431d-9770-946ab69b1e7e'::uuid, 'RIP_PER_CHK_FILE_REPORT', 'File Report', 0, 'YES', 'NO', 'NO', NULL, '2026-05-11 12:30:21.400', NULL, NULL, 'NO', NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'd95ef973-7e4f-4d44-a0c7-35943b63b33b'::uuid, 'RIP_PER_CHK_KA171_BUDGET', 'Budget', 30, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO', 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, '91d98149-ddfd-4292-91b3-91c6d2490f2c'::uuid, 'RIP_PER_CHK_KA171_HED_REGOLARITA_FORMALE', 'Regolarità formale', 10, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('946aae2e-deba-4be3-95c7-9344defef242'::uuid, '6f528851-fdbb-433a-9d22-c48cce927e1f'::uuid, 'RIP_PER_CHK_KA171_VERIFICA', 'Verifica', 30, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO', 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, '9fb5c3a7-4a64-4867-8fe5-3c69eb41a7d8'::uuid, 'RIP_PER_CHK_KA220_ADU_IMPL_PROGETTO', 'Implementazione del progetto', 20, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO', 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('d2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, '7b29df6a-5311-4b10-9abb-9a66d0eccdbd'::uuid, 'RIP_PER_CHK_KA220_BUDGET', 'Budget', 40, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO', 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, '29c36308-4ce8-4356-b0a9-0a9ceb931da4'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO', 'Giudizio', 50, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO', 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'b8538b76-044f-4e06-b1cf-4998b74dd46b'::uuid, 'RIP_PER_CHK_KA220_HED_IMPL_PROGETTO', 'Implementazione del progetto', 20, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO', 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'b30d73cb-3ff8-4536-8efd-0f95dd8dae4c'::uuid, 'RIP_PER_CHK_KA220_SCH_IMPL_PROGETTO', 'Implementazione del progetto', 20, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO', 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('ac4426c4-4ada-43db-89fe-db1ace7b86f5'::uuid, '3049c1fd-ff21-457d-8f9a-5ab1823c4814'::uuid, 'RIP_PER_CHK_NOTE', 'Note', 30, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO', 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, '428a94f3-1131-4133-9514-b24af653bf31'::uuid, 'RIP_PER_CHK_REGOLARITA_FORMALE', 'Regolarità formale', 10, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO', 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('f8d1ac50-cae0-4f61-b0ad-352fdd89ba43'::uuid, 'e4dd7dd9-5a7b-4ee3-9e22-9a6658eb3f4d'::uuid, 'RIP_PER_CHK_REPORT_ASSENTE', 'Report assente', 10, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO', '02634f69-d27f-4686-a874-d4bd016eab28'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('98b85833-a03b-45c6-885e-6ccd1ec89e70'::uuid, '8568c10a-3e3f-4c39-b9d4-e98fcb45e2c0'::uuid, 'RIP_PRO_CHK_ESITO', 'Esito', 50, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'e6ff5ceb-8b54-41ed-947e-ffc23197d6ee'::uuid, 'RIP_PRO_CHK_GIUDIZIO', 'Giudizio', 40, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, '4fd4e193-5378-4af6-905c-7e42f95d903f'::uuid, 'RIP_PRO_CHK_KA220_ADU_IMPL_PROGETTO', 'Implementazione del progetto', 20, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, '5e0f4edd-6d2a-4000-9354-00f47aea9f59'::uuid, 'RIP_PRO_CHK_KA220_HED_IMPL_PROGETTO', 'Implementazione del progetto', 20, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('d84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, '256ef8d3-c4ac-45bc-b717-665976385a68'::uuid, 'RIP_PRO_CHK_KA220_SCH_IMPL_PROGETTO', 'Implementazione del progetto', 20, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('4c6533d3-5b43-4d2e-8882-05fb95899e66'::uuid, 'b439f47b-f009-41e5-8eb2-d26fd20ee7fa'::uuid, 'RIP_PRO_CHK_NOTE', 'Note', 30, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO', '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'aeb6f2d5-5c5d-4106-be6f-4e38f05871d6'::uuid, 'RIP_PRO_CHK_REGOLARITA_FORMALE', 'Regolarità formale', 10, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES ('a4908423-68fd-4952-be53-864648278a81'::uuid, '6e9db05f-0d6b-442a-9bcd-ffb79ed7054b'::uuid, 'RIP_PRO_CHK_REPORT_ASSENTE', 'Report assente', 10, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '5f1474c6-a9ca-4c79-882b-d894400437b2'::uuid, 'NO') ON CONFLICT DO NOTHING;

/* ABILITAZIONI SEZIONE CHECKLIST */
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('1632c921-0388-4598-9541-456ffab5bc9b'::uuid, '44c6d779-8fd8-4985-a531-523176ff1fbf'::uuid, NULL, NULL, NULL, 'KA120', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('8f329ffe-c8cd-4d1e-b015-5c023b7301d0'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, NULL, NULL, NULL, 'KA120', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('554d2ee6-53c1-4e56-91af-e273169b96b1'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, NULL, NULL, NULL, 'KA120', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('2cc54d5b-08c7-46ad-9edf-abb6c96e55fb'::uuid, '4516e7a8-362a-4d7c-9a0f-824a37656a0f'::uuid, NULL, NULL, NULL, 'KA120', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('d38127d6-4676-411b-9fa9-db29658ee0c5'::uuid, 'f8d1ac50-cae0-4f61-b0ad-352fdd89ba43'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('daad93cf-dd0f-4e9d-bcb3-3bfc0e1c7ade'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('dbf8229d-8c37-436d-9153-b47d4bed1e73'::uuid, 'ac4426c4-4ada-43db-89fe-db1ace7b86f5'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('6d866aa5-4d26-4aec-8ee3-d299b971183e'::uuid, 'a4908423-68fd-4952-be53-864648278a81'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('12ae2de8-c7d7-4f8a-a04b-d2bc59bbe243'::uuid, 'a6163e15-b30c-4da7-a670-c113d163ea08'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('d7ca56b0-ada9-4954-a107-917618b23a59'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, NULL, NULL, NULL, 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('ce232517-2814-47e7-99da-b6b05cf38e0c'::uuid, '946aae2e-deba-4be3-95c7-9344defef242'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('a48aa5ec-cdca-458f-bc48-f200946e6036'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('e920792b-1c59-4330-9d72-f0c2b29014db'::uuid, '4c6533d3-5b43-4d2e-8882-05fb95899e66'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('7e0706dc-5c37-410e-b3dc-2a9dc00bd899'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, NULL, NULL, NULL, 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('7f5240f2-b5c2-4071-bd74-76882ccb1449'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('d4eda046-869c-429f-8eb1-6782f5f69992'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('e7ec3a24-8ee4-479c-8d8e-76ad91413509'::uuid, '8ba27001-50db-439e-9acb-ba26d7d4bf77'::uuid, NULL, NULL, NULL, 'KA120', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('f35b6a0e-4f51-47e0-8065-b1be5774badf'::uuid, 'e09ab244-f882-4707-af6f-43f655772653'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('b8589e2e-6d30-44fd-adab-823eccddfd34'::uuid, 'd2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, NULL, NULL, NULL, 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('716ef6ef-3222-4f9e-9b54-9f450454fa02'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('f9eb8632-b19b-44fc-811d-90c14860a29a'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('2f19fea2-c153-4fe8-96ca-a8725fdd9caa'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('3d6eb686-52df-4d10-9c78-583c1fcc549f'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('ca0d7f79-2bdc-45f0-8bcd-70ca8c360ec1'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('0660a457-1f75-4196-b05f-9278af2d7fec'::uuid, '98b85833-a03b-45c6-885e-6ccd1ec89e70'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('18164497-7f84-463e-9e67-1f834ba96534'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

-- Record TEST mancanti riallineati (ops_chk_cfg_abilitazioni_sezione).
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('81234f51-a81c-4319-afc9-3f65574a5629'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'ADU', 'KA120', 'YES', '2026-01-23 10:28:51.072', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('86caa12e-7eed-4323-a563-cfe5850f648e'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'SCH', 'KA120', 'YES', '2026-01-23 10:28:51.072', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('cbac8d31-9502-4839-9c3d-d5e33b9bf009'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 10:28:51.072', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('2514dd42-3c17-4919-9526-dfe2df96f80c'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 10:28:51.072', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('33e8f1e2-f02e-4e5c-bc3f-9993b75ecdc0'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 10:28:51.072', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('41c85cec-1b4d-4e91-95d2-45cb78a3b1da'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 10:28:51.072', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('9a1bbe2b-bb0d-4022-a263-6e8d5c181239'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 10:28:51.072', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('97d92047-0f6b-4eda-b0ec-742c8a3ab4ff'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 10:28:51.072', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('e8219162-8fc3-4bf4-b00b-c95c40a403ff'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 10:28:51.072', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('b521e7f3-9435-4815-8804-31948b4be222'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 10:28:51.072', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('97b313da-e5c4-4c6f-b2b2-bb909ddeaad0'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 10:28:51.072', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('2e140143-9841-477c-b685-9ee2cd3d2840'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 10:28:51.072', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('8c1a21e2-6099-4a7a-bbab-31f9e7eae819'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 10:28:51.072', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('692fab9a-4bd9-4db7-a7bc-244bb690e03b'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 10:28:51.072', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('3bb19bfa-ac4a-4cd2-ad34-252c6bffbcfa'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'ADU', 'KA120', 'YES', '2026-01-23 11:18:09.447', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('2243d64e-3799-421e-a38b-4d300ab5e532'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'SCH', 'KA120', 'YES', '2026-01-23 11:18:09.447', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('6c447e53-6aa0-466f-91e3-ab068290d88e'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 11:18:09.447', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('8643ccbf-7102-4df5-a454-b8f3aad2da87'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 11:18:09.447', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('be7ee33f-88e5-4cda-ab90-83cd791fdff1'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 11:18:09.447', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('0a1e34f5-0bcd-4250-b566-8c434df7e259'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 11:18:09.447', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('efd5e742-9d09-4394-b172-08e3034c435b'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 11:18:09.447', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('7ec7ed1a-55b1-42a1-a567-914f45502383'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 11:18:09.447', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('c10844ce-2228-451b-9e18-af0f90c0460f'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 11:18:09.447', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('5aa39d0e-9ff2-4f45-95aa-7183ef90d4f1'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 11:18:09.447', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('801cd941-1b78-46ef-aad2-6b64a9636a8c'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 11:18:09.447', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('2e3d3055-1073-4838-990d-fd6cfdf849b2'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 11:18:09.447', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('718027ab-ad58-49f6-b2d7-a0b29b95031f'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 11:18:09.447', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('bfcf78a3-0d44-4994-875b-f5784a060530'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 11:18:09.447', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('b2c7cc9a-d635-4dc5-9ad6-7a6612fb426b'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'ADU', 'KA120', 'YES', '2026-01-23 11:29:13.568', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('a9257c44-7597-415b-a62f-59bbd3b3737e'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'SCH', 'KA120', 'YES', '2026-01-23 11:29:13.568', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('1a8d5535-5953-4459-b911-20e5c9355e6a'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 11:29:13.568', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('7f987c33-4fda-42ee-b590-725eb4b810bd'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 11:29:13.568', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('5246f2d5-b4d9-4446-8616-161943786810'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 11:29:13.568', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('ab07474b-e19e-4757-8d57-4e251450f7ed'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 11:29:13.568', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('e1a81c22-56b6-493f-abda-639502c2a6e1'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 11:29:13.568', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('3e7624a2-501f-4c18-81fe-a73ae9920ed1'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 11:29:13.568', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('cd9261ab-3298-46f7-af40-5307bfa524e9'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 11:29:13.568', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('d4c76d33-28bb-4d11-9326-dab8cd8163b8'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 11:29:13.568', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('3a0b6f3b-b2ce-413b-90c8-a304f7c4e627'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 11:29:13.568', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('b76eaae7-05bc-4304-a86c-349050e07175'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 11:29:13.568', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('1f099e99-62b9-40fa-bbe2-c60c40c2efea'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 11:29:13.568', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('833009a6-36d2-43c4-b599-a342896cdfc2'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 11:29:13.568', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('e40f657d-3943-43ca-b1c4-85023f0757db'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'ADU', 'KA120', 'YES', '2026-01-23 11:30:39.178', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('a9d0e9f1-e25a-470c-9ffc-ab3782604659'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'SCH', 'KA120', 'YES', '2026-01-23 11:30:39.178', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('9baf96ac-caf0-4a6d-95fa-0e0284e7a74a'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 11:30:39.178', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('51a48ac4-1e06-4b85-8a50-22803efb0b25'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 11:30:39.178', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('62d8ce01-1188-4358-8e7c-9a601ae19d14'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 11:30:39.178', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('9a4c76b6-2a9e-41f8-abb5-32dbae6b37ce'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 11:30:39.178', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('b6f3e8e1-55b1-4369-9d95-ecf9ee33f2be'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 11:30:39.178', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('286b7364-fe11-47be-922b-d4ca442a0b48'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 11:30:39.178', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('4f409fbe-b5c8-4313-bc34-61c86147592b'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 11:30:39.178', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('9f1d1c7f-64aa-4122-97cd-1f0da6db8618'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 11:30:39.178', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('6334d64d-08f1-491f-82cf-633bbb18a29c'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 11:30:39.178', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('e3887d43-15ee-43d8-ab2b-59371b6ddb45'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 11:30:39.178', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('4cdc1e26-5392-4d7b-a131-c251195b5dff'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 11:30:39.178', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('fcb93769-a15d-44b4-ad0f-dd30a9ffbee4'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 11:30:39.178', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('3a6135f9-1678-4aa7-ad9a-105074ecb73c'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'ADU', 'KA120', 'YES', '2026-01-23 11:32:43.904', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('2cd3b800-91e1-4603-a236-5c111e2dd403'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'SCH', 'KA120', 'YES', '2026-01-23 11:32:43.904', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('a3d3aa6b-2e02-4148-a2cc-f2db3b3f276f'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 11:32:43.904', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('fa33f561-cbd3-4ef7-90e8-5942c13638d8'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 11:32:43.904', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('7b5b56e9-d2e9-4787-920f-c5b635461427'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 11:32:43.904', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('acc56721-fa16-48e1-bdd3-779d1a7c89cf'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 11:32:43.904', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('eb136676-7b63-4aa8-aea4-9121ff9ca78c'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 11:32:43.904', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('56600457-c4f9-4b87-8136-c036144c4c84'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 11:32:43.904', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('eed51067-2f7f-4eeb-9dfc-10168337f79e'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 11:32:43.904', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('a2675636-9f1b-447b-b76c-40a3ef1a1a4d'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 11:32:43.904', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('7e71f8e8-a845-4eba-932c-45fe53fab83e'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 11:32:43.904', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('8299f6b8-3269-4ec4-9936-62254558dd27'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 11:32:43.904', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('a8ee3279-4b3e-4869-842e-bd3b3850a457'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 11:32:43.904', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('acf3f11c-b1ac-4380-97bb-6210efeff992'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 11:32:43.904', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('4059d4ea-5979-40df-b5d8-e07129ce0dae'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'ADU', 'KA120', 'YES', '2026-01-23 11:34:08.179', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('a1910fc6-9295-4477-ac1b-67624fe4ad6f'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'SCH', 'KA120', 'YES', '2026-01-23 11:34:08.179', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('10aabd17-5b68-4c32-9a07-3cf6efd17ae0'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 11:34:08.179', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('09626b48-81cb-4486-b71e-5ccd7a4bf9f4'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 11:34:08.179', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('6daa46fa-0fae-4963-be48-7c963f7a7f54'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 11:34:08.179', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('03dc6897-d7b6-40d0-a42e-73a12dd24421'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 11:34:08.179', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('d6e26672-6ab9-4c3f-bd1a-8bdfc0d9addf'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 11:34:08.179', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('ae8f59ad-02c6-4ddc-8b5c-be05224ebf96'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 11:34:08.179', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('72528b36-b5e6-4eec-93fe-b0271aad8d9b'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 11:34:08.179', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('bd0bd809-2a17-4c36-9de2-3c1872a2bf4d'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 11:34:08.179', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('6ea69db0-5720-4214-90da-a86a51503d7a'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 11:34:08.179', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('26d6946e-1fd6-44c7-9358-64c52a97184c'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 11:34:08.179', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('bce27fab-622b-49fe-8b51-802fbdc5d05d'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 11:34:08.179', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('d71e9d46-8b5e-4622-b367-42395cf6cd9e'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 11:34:08.179', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('a493e4f0-9b13-457c-9e82-5e1ed8ccaea0'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'ADU', 'KA120', 'YES', '2026-01-23 11:37:30.498', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('2a59c1ee-3fc5-49ab-bec9-a5720d20d8e5'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'SCH', 'KA120', 'YES', '2026-01-23 11:37:30.498', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('d5eccb5d-0cc4-442d-a1b2-0d048a864bea'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 11:37:30.498', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('0c8dbf22-4b81-4bdd-846e-48d219e640f4'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 11:37:30.498', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('99aec30a-1a98-490a-9fc5-afb50751db33'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 11:37:30.498', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('ec657805-d197-4f85-80b1-50dcb7ec7721'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 11:37:30.498', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('29d27970-349d-4566-8710-1e676af67860'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 11:37:30.498', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('10dcd541-09a6-424c-ace2-54ee068e1fa0'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 11:37:30.498', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('0a70c7bb-60f7-4358-a478-9c2aad4454db'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 11:37:30.498', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('b0e566dd-1f3d-4410-aaaf-5209073df0ce'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'ADU', 'KA210', 'NO', '2026-01-23 11:37:30.498', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('cd54ee45-e2b3-45c8-936c-f5e03af34b60'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'SCH', 'KA210', 'NO', '2026-01-23 11:37:30.498', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('5656e00e-8e3d-4bef-b770-4da028e77ea4'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'ADU', 'KA220', 'NO', '2026-01-23 11:37:30.498', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('a1744b90-0f29-4f15-af6b-9e23ed4505fd'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'SCH', 'KA220', 'NO', '2026-01-23 11:37:30.498', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('60e90369-ca9d-4981-8246-4b74e707aeb3'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'HED', 'KA220', 'NO', '2026-01-23 11:37:30.498', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('a785febb-0f39-4eb5-bf6a-e00b07c8faeb'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 12:10:18.376', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('2bebbee0-ff0d-4e7e-9340-3d7538c79f48'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 12:10:18.376', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('1513a4f5-aabb-4c8a-a85e-7d1f7396bebb'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 12:10:18.376', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('cbff070c-564d-460b-947b-e0389f1dfa95'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 12:10:18.376', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('3de03397-262b-45e4-8e5a-ee9f8308cd23'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'ADU', 'KA122', 'NO', '2026-01-23 12:10:18.376', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('d4e5255b-60e7-4f0e-a4f2-5979b924adfe'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 12:10:18.376', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('14f869a5-3d1f-49f1-b713-040462c6fea5'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'HED', 'KA131', 'NO', '2026-01-23 12:10:18.376', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('2859c6e2-1b37-411e-af67-79c844ea97d7'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'HED', 'KA171', 'NO', '2026-01-23 12:10:18.376', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('0bcbc6a4-c938-4e81-bf0c-9ef7c83d7db4'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 12:10:18.376', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('f04931a0-77ca-459f-97b4-e50f6a5bb8c2'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 12:10:18.376', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('1ec0126b-22b5-4e25-bfaa-4e6e7bb47fc9'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 12:10:18.376', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('b5e9fba3-adbb-4d81-ab0f-dd1a5fa63045'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 12:10:18.376', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('88ffb9e1-6f34-4bb3-8abd-fccdf00a2f8a'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 12:10:18.376', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('0c0e9549-e2fd-4161-8f0e-c30a8e4689db'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 12:11:33.309', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('a90d081f-b7ee-41ab-9c3a-fdbb3b33f7f7'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 12:11:33.309', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('7135e7f8-9e1a-4c80-b121-8aae569470c5'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 12:11:33.309', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('3cd7f3cb-b465-45b8-b57b-804bd62669fe'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 12:11:33.309', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('dcdf1fc9-e5be-4458-8d1b-827dffb1fe88'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'ADU', 'KA122', 'NO', '2026-01-23 12:11:33.309', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('9454a759-c1d1-4d53-b076-67f92a016114'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 12:11:33.309', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('538771ec-5e3f-4e10-af12-7bcb2b8bf19f'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'HED', 'KA131', 'NO', '2026-01-23 12:11:33.309', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('f2089f20-1e64-4946-9fa5-c1f3f1b78b1f'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'HED', 'KA171', 'NO', '2026-01-23 12:11:33.309', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('c033b231-dc0a-4372-b402-40d61e390526'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 12:11:33.309', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('5faf429e-b45f-457c-86c6-4f3a49e04e2e'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 12:11:33.309', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('89eaebdb-2a2f-45cc-8e8f-34f358e6c92d'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 12:11:33.309', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('9dc6203d-c753-48fb-8045-fa2397f416fc'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 12:11:33.309', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('d3de9362-5a0e-42b6-93bd-aaa66c42a519'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 12:11:33.309', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('aa085f0e-4a1f-4ccf-b7af-a69918664481'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:31:43.639', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('343f11bb-7e62-4185-8ef4-8c671716e6e8'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:31:43.639', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('87d62dcc-d500-48b2-8e4d-ea29aef0e130'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'HED', 'KA130', 'NO', '2026-01-23 17:31:43.639', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('c44c394a-79ef-4e57-b6ac-95daa2c5d220'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'ADU', 'KA121', 'NO', '2026-01-23 17:31:43.639', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('8da2ffc6-9d2d-44ef-88bf-05ffcebf2b9c'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'SCH', 'KA121', 'NO', '2026-01-23 17:31:43.639', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('14bfb0bf-2b16-4fdb-8207-cdad0640969d'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'ADU', 'KA122', 'NO', '2026-01-23 17:31:43.639', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('e9356a32-3e9a-42aa-b188-0eb7119dc364'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'SCH', 'KA122', 'NO', '2026-01-23 17:31:43.639', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('6e81a340-94bf-4aaf-8384-9b7a36b16785'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'HED', 'KA131', 'NO', '2026-01-23 17:31:43.639', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('c6dc7fbd-60e3-4aa4-a125-1c2d6f15290c'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'HED', 'KA171', 'NO', '2026-01-23 17:31:43.639', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('ed924974-09ba-41d0-8687-f4238fc5e403'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:31:43.639', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('fc6618a2-43ae-462b-8b63-d1111ca83dcc'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'SCH', 'KA220', 'NO', '2026-01-23 17:31:43.639', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('79661600-f498-4e9f-8ff1-dbcbc503e877'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'HED', 'KA220', 'NO', '2026-01-23 17:31:43.639', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('b648a501-7eff-49c7-872a-c941de604340'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:33:11.383', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('d5b8d8c2-86cc-4a04-b24d-06c0b8baecab'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:33:11.383', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('07c3e8f2-9e29-4344-a24c-836dd30b967a'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'HED', 'KA130', 'NO', '2026-01-23 17:33:11.383', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('3757369b-92d6-43f0-9091-74d114421c06'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'ADU', 'KA121', 'NO', '2026-01-23 17:33:11.383', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('5ce36b25-d9e1-4a37-9fbd-0a5a3f80a1d6'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'SCH', 'KA121', 'NO', '2026-01-23 17:33:11.383', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('109335ba-7d1f-4efd-ac68-597e6e6d3846'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'ADU', 'KA122', 'NO', '2026-01-23 17:33:11.383', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('52f97a33-f2e3-4436-b414-4d22c1fdde6a'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'SCH', 'KA122', 'NO', '2026-01-23 17:33:11.383', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('dc229d40-b1ab-46de-bff3-1fccfc38af7e'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'HED', 'KA131', 'NO', '2026-01-23 17:33:11.383', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('2059db1d-0fba-416c-ae22-1fead9a51a1e'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'HED', 'KA171', 'NO', '2026-01-23 17:33:11.383', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('7181fe90-b8b3-4333-a09d-beb55d403432'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:33:11.383', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('039cef04-9904-4d25-921b-9058a0abfa60'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'SCH', 'KA220', 'NO', '2026-01-23 17:33:11.383', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('e0ca8fd5-67fb-443d-b499-ea42a711c0b6'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'HED', 'KA220', 'NO', '2026-01-23 17:33:11.383', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('0da63822-469e-46ea-a775-0cacbcd0e039'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'ADU', 'KA121', 'NO', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('000fbc76-0392-43ff-ad6b-1895c6cfa84f'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'SCH', 'KA121', 'NO', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('8aec991d-f1f4-449b-b92d-72c049be3d6b'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'ADU', 'KA122', 'NO', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('cd5d04de-8e0e-4efe-8bc7-e8d4aa92f6e4'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'SCH', 'KA122', 'NO', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('c7508303-2141-47af-aca7-eb3e25b60411'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'HED', 'KA131', 'NO', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('6ab45cad-2b27-4fa9-aa5b-dcde42a80465'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'HED', 'KA171', 'NO', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('1aa1b461-7b41-41a0-a167-0c6c5e9c110c'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'ADU', 'KA210', 'NO', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('0cd7309f-3f54-4a8d-82fc-bea329f12e62'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'SCH', 'KA210', 'NO', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('8db9c79c-ece9-4ef4-89cc-14d330d0a1ee'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('77b75bdd-dbb5-4ccd-848e-814125992e27'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('8f0c6e20-081b-4510-bfed-e6c33d6e4d2f'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'HED', 'KA130', 'NO', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('9a130605-7700-4877-ba88-8c3753ea8ff0'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:38:31.171', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('6a5c4f58-c2bb-45fb-8626-8f7e1fe3469b'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:38:31.171', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('d9271d3f-8dbe-421a-ad15-809fa23ac7a6'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 17:38:31.171', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('80cf67a2-44f3-4a54-aa12-17ff24dfa44d'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:38:31.171', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('8047d59d-6bd7-4689-bcc9-757e0f321315'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:38:31.171', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('0f8ee5f7-ac87-46f1-8425-be5aa111e4ec'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 17:38:31.171', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('8b581747-c85e-4f64-baeb-f6b352b8d849'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'SCH', 'KA122', 'NO', '2026-01-23 17:38:31.171', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('e1b7887e-712a-4545-bba9-ea8f94f7fa39'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'HED', 'KA131', 'NO', '2026-01-23 17:38:31.171', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('2b892987-eca5-418d-97ba-41f7d7455c22'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'HED', 'KA171', 'NO', '2026-01-23 17:38:31.171', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('3cb0f94a-25e1-4c77-812c-639a32cf3b2d'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 17:38:31.171', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('fbb33b24-ba20-435b-83f9-8aad2f354fd6'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 17:38:31.171', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('0160118d-116f-4b8a-a32f-a6084757bb01'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:38:31.171', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('266bc8f0-0bd5-4def-a9c0-8825179e9f32'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:38:31.171', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('908cdd92-5b2b-4b01-80e6-b0a55a2c1106'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:38:31.171', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('042636e8-7e5e-42af-8005-6bb9bfd73a05'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:12:55.889', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('3d668b42-bf0a-4d49-b2ae-63786e52a5e0'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:12:55.889', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('11b6a1e9-68f5-4a58-8cab-4978ab8702d2'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'HED', 'KA130', 'NO', '2026-01-23 17:12:55.889', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('3f16e20d-c37c-4143-9c06-6673f0da754f'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:12:55.889', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('42031914-0626-4652-b724-f4a5cd708a87'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:12:55.889', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('189c0296-9a25-4115-bd69-c201b918169d'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 17:12:55.889', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('048bc364-32a8-43a1-83c4-846e90da83e1'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 17:12:55.889', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('6086e7dd-0432-4c9b-8537-0d1ff71b1e40'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 17:12:55.889', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('9fbff9d0-6143-4c1f-bb65-f283eed48c35'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 17:12:55.889', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('0575be57-6420-4e6e-a23c-950fac48dc52'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 17:12:55.889', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('e66c26f6-594f-48c3-a0f2-d96f33f403bd'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 17:12:55.889', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('724928a5-9024-447f-b182-ea410daff503'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:12:55.889', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('8eb2893b-751e-45d4-b7b1-2b19c7f594fb'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:12:55.889', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('fed60d45-15f3-41b0-9bad-7cd7c51ded88'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:12:55.889', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('a344a9ec-1af3-45aa-a682-216967625895'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:34:54.469', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('70d31ba0-b647-4fd4-b861-28e457c9b0d2'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:34:54.469', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('164b777e-90c0-45f0-b930-90ffafdb1ba5'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'HED', 'KA130', 'NO', '2026-01-23 17:34:54.469', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('3d735bfe-6a96-43ef-b914-f687be9caefe'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'ADU', 'KA121', 'NO', '2026-01-23 17:34:54.469', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('7bf2bf53-413e-46ca-9265-624d8f6467c6'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'SCH', 'KA121', 'NO', '2026-01-23 17:34:54.469', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('9550c1a0-8113-402b-97c1-ac57c3b51e3d'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'ADU', 'KA122', 'NO', '2026-01-23 17:34:54.469', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('8cbfb5b0-edf2-4fb5-892a-67b273866b3a'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'SCH', 'KA122', 'NO', '2026-01-23 17:34:54.469', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('d731c93e-6529-49d1-89b2-3fb23282a4ae'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'HED', 'KA131', 'NO', '2026-01-23 17:34:54.469', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('56ee9a68-b2d5-4086-9751-b17c4c5cee45'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'HED', 'KA171', 'NO', '2026-01-23 17:34:54.469', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('59a4ffce-cc37-4e69-9b47-9926b75ec3ef'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'ADU', 'KA210', 'NO', '2026-01-23 17:34:54.469', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('5a3b7e7b-2d23-438d-8a2e-9a79e8a78869'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'SCH', 'KA210', 'NO', '2026-01-23 17:34:54.469', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('9e83f536-6b19-45cf-a630-ee81e33c6bc1'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:41:09.075', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('4113de41-70de-4b9c-a1cb-b6d83577559f'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:41:09.075', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('218defc4-7528-4ca5-895e-e29678b14012'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'HED', 'KA130', 'NO', '2026-01-23 17:41:09.075', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('d5b455ab-503e-431d-9099-f95137a2ddf9'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'ADU', 'KA121', 'NO', '2026-01-23 17:41:09.075', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('5ee4ff99-c6b2-4b9a-a307-d8825e9d7e2e'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:41:09.075', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('c3f2075d-7aab-4643-8b9e-8478ae31030c'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 17:41:09.075', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('e0de02be-8f7b-4b25-a7da-2fa20c2e4ee5'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'SCH', 'KA122', 'NO', '2026-01-23 17:41:09.075', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('af20efb8-6e57-459f-bb23-848b9473b67c'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'HED', 'KA131', 'NO', '2026-01-23 17:41:09.075', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('ca502a5b-f0d2-4fc3-845b-b50e16ec187f'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 17:41:09.075', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('7a485567-0d64-48ca-af98-1606ebb71b99'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 17:41:09.075', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('6b893b73-d2e9-4463-850d-7953746d518c'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 17:41:09.075', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('af224af2-5ed4-4359-aaab-ea8bd826c79a'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:41:09.075', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('0c0901b7-fbd9-44bf-a598-d9afe0283638'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:41:09.075', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('dc09d11b-d2f8-4410-ac11-1b4022a31c67'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:41:09.075', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('b7069657-5942-459f-895a-cb9d2ed19bfa'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:44:16.119', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('0959bd1b-6ae5-474b-b9b4-aa15b0cb49fd'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:44:16.119', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('5fd8abfb-eb1f-4a54-a09d-bef293aad93b'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 17:44:16.119', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('e55a14fa-465c-46da-a92e-649e5573f835'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:44:16.119', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('26792ae8-9021-4af4-9272-4ce913bcf132'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:44:16.119', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('6b63a503-e023-4691-99f3-577022073ef7'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 17:44:16.119', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('1743e95e-7aa0-489a-a705-31df6ab872c8'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'SCH', 'KA122', 'NO', '2026-01-23 17:44:16.119', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('1d86a0fb-ce7d-4258-9d0f-94e8da0e2b0e'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 17:44:16.119', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('1677a4f4-1016-485a-bb65-bb83d599c31b'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 17:44:16.119', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('7f954be9-4f51-4ac8-a393-7999f42a723a'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 17:44:16.119', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('40f5418e-f676-4d8a-a11e-604a9921b595'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 17:44:16.119', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('9e301563-60fc-4ed9-a0d7-72bf8dbe65b1'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:44:16.119', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('a1f5778b-aff4-4c1d-b569-c5d999f8907e'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:44:16.119', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('641a8ed0-4087-4910-a682-111089c38ae9'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:44:16.119', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('acf6331b-bc9b-4995-a2cf-263d40ee51e0'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('468bc8b9-454d-4e0a-a6bf-c28539b2ff11'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('f915f10e-95f0-4de9-bb18-e110fdcd7c74'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('a60a251f-a11f-4ee4-80c5-2fd16097decf'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('533a29f3-06b1-43fd-9941-28d97ea97fb1'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('27b0b645-ef7c-4012-baba-17253efbc630'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('de54944f-5cd6-4a44-bad3-46b0d90db1fa'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'SCH', 'KA122', 'NO', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('cc3a95f3-eff5-43b3-ba61-f97e8991590c'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('0166ae64-2102-4bc9-a7b7-7604b5c27414'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'HED', 'KA171', 'NO', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('1be71e95-a970-4fa5-942a-c8efaec182f7'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'ADU', 'KA210', 'NO', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('fa7f1335-a93d-4ecd-959b-392fab05b97b'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'SCH', 'KA210', 'NO', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('900117e9-570c-4905-9079-f7885ed2c097'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'ADU', 'KA220', 'NO', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('9b0c0885-b2f2-4903-bd56-88129da42aa1'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'SCH', 'KA220', 'NO', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('4125f139-23e2-4784-af5d-1e3340fdaeaa'::uuid, '328371c7-4171-4c05-bc2c-87f1384f3a55'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('a8ad6058-4bde-4e08-a3b7-08d1be8b4254'::uuid, '328371c7-4171-4c05-bc2c-87f1384f3a55'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('e71cc0be-6660-49ee-9a1a-63b54fbea9bd'::uuid, 'fb81e64d-b1e0-4569-bc27-856612fa99d2'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('ca73092c-bbcb-424d-a1ef-67f7e7cef600'::uuid, 'fb81e64d-b1e0-4569-bc27-856612fa99d2'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('a7e7dada-4970-4c35-848f-9a5a57e06ebd'::uuid, 'f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('077ba272-564c-4b02-8ad0-d4368f6fe685'::uuid, 'f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('3868d49a-c994-4619-ad86-6756c04c2772'::uuid, '60650797-a202-401e-8357-96a2d1c80f97'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('34c5cba3-2304-4c35-820c-a00c40357558'::uuid, '60650797-a202-401e-8357-96a2d1c80f97'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('3265043c-7310-47a7-b0ab-8a893fc118a5'::uuid, 'd6576b62-f7cf-499f-889b-e85b1730cfd3'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('df728cfb-04d5-49e7-9f55-c28d2b346f81'::uuid, 'd6576b62-f7cf-499f-889b-e85b1730cfd3'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('ca93fcad-bd7f-4743-9b66-a0f0c27f3483'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:27:12.476', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('a866f889-6ee2-4ec8-958b-90e17458d8c1'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:27:12.476', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('cc512b5e-e349-4353-9686-48621de0fb0d'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'HED', 'KA130', 'NO', '2026-01-23 17:27:12.476', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('0c098214-96c2-45aa-bfe6-0e14058139de'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:27:12.476', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('96111af8-f8db-479e-a017-99166cc38d32'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:27:12.476', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('66743326-6c2a-42ad-9d47-84e444f24575'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 17:27:12.476', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('f7df047e-b113-4b2e-88cc-ad47c26e4ae5'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 17:27:12.476', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('4bddc1ca-b9e7-49fb-b6f9-f7f05ca4c417'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'HED', 'KA131', 'NO', '2026-01-23 17:27:12.476', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('95fcb63c-70ed-420c-afa2-f7a7030e5993'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'HED', 'KA171', 'NO', '2026-01-23 17:27:12.476', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('6b725a57-3cd6-43fb-abad-dcd2085b81d6'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'ADU', 'KA210', 'NO', '2026-01-23 17:27:12.476', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('5d4e7573-86de-4b24-b8d5-62f1a5855b17'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'SCH', 'KA210', 'NO', '2026-01-23 17:27:12.476', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('bd751c9e-f5a4-4802-8c0e-60f671c944e3'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'ADU', 'KA220', 'NO', '2026-01-23 17:27:12.476', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('c44e598d-c532-4f83-999d-7d66bfd6d223'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'SCH', 'KA220', 'NO', '2026-01-23 17:27:12.476', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('29300d61-1686-48da-9035-4412a82e02cd'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'HED', 'KA220', 'NO', '2026-01-23 17:27:12.476', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('fc21e023-5452-4da7-9825-55c9be31432f'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'SCH', 'KA220', 'NO', '2026-01-23 17:22:34.719', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('21d9b108-f562-49a5-b18d-f95d4350f621'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'HED', 'KA220', 'NO', '2026-01-23 17:22:34.719', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('399af2f6-d434-4d16-8cd5-d2eaaaf00a33'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:22:36.156', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('70d288e3-2fc0-4b3e-af11-86268a0f5d79'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:22:36.156', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('3591cadf-bca2-4e85-88db-64298ab6fdca'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'HED', 'KA130', 'NO', '2026-01-23 17:22:36.156', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('7103ef7f-a97d-4214-8506-a1730b929afe'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:22:36.156', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('caab71da-70ac-465d-844a-bf5688f338c8'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:47:20.648', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('a37da703-311c-41e3-919c-9cf36db59bd3'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:22:36.156', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('d94436c7-eaa2-4ee9-adcf-492a6a37cc12'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 17:22:36.156', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('d5452a29-938c-411d-baa0-2b2c7df9551a'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 17:22:36.156', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('085980a5-d9fe-4ff8-9a3c-4b08459700b1'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'HED', 'KA131', 'NO', '2026-01-23 17:22:36.156', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('f8638516-9cce-4234-a5d7-e2546ab4118e'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'HED', 'KA171', 'NO', '2026-01-23 17:22:36.156', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('f211a721-35a8-48a4-b835-2fdc3635fa5a'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'ADU', 'KA210', 'NO', '2026-01-23 17:22:36.156', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('a7332658-f0aa-418f-8ef7-b936e4d8a4dd'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'SCH', 'KA210', 'NO', '2026-01-23 17:22:36.156', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('89907e3f-4271-4c1f-8e81-a5f491c05a5b'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'ADU', 'KA220', 'NO', '2026-01-23 17:22:36.156', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('48b7275c-1432-44e0-945d-b6a94a16fb1c'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('72fded90-e2e5-4843-a58d-a60038e9638e'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:34:54.469', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('8ea3cb10-546c-4c61-ac2c-4835da155ebd'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('0117f680-d671-4ad5-911f-b8431e0822b7'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:34:54.469', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('877b714d-7434-4d94-aa16-ca6a9b37601f'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('91ef321b-94e8-4db9-848d-6582a3fe9bcd'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:34:54.469', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('18592b48-32bf-421a-8ee1-730f97d06230'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'ADU', 'KA121', 'NO', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('16a7c970-2a78-4eea-8d5d-95fc1f9d48a8'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'SCH', 'KA121', 'NO', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('d09c64c1-0332-4d04-82e7-12b7a93306de'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'ADU', 'KA122', 'NO', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('fbc9703a-c670-4438-b969-4732e6352d77'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'SCH', 'KA122', 'NO', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('11bc2f0d-a217-43b8-af5e-0817488e04ae'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'HED', 'KA131', 'NO', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('4fcd73ae-57b3-4071-ae05-991b134d496d'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'HED', 'KA171', 'NO', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('47536ff9-89ef-45e8-8bd9-4102382caa28'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'ADU', 'KA210', 'NO', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('e63087dd-2ba8-4e50-acc8-9b1c21330987'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'SCH', 'KA210', 'NO', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('fca5cbe2-4a18-465f-8126-9d3e1c502150'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('b78953a0-10cb-489e-9ebf-e0442d14737e'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('e3b8226b-3937-4f34-9a46-645ac082377a'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('65f6746a-7b66-421f-af94-d17d3cf24b21'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('3ff57e60-73c8-4bea-b192-03a93d847f9c'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES ('6cf69bb0-a942-4023-978d-535cb71d6339'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'HED', 'KA130', 'NO', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;


/* TIPI DOCUMENTO REPORT NECESSARI AGLI ALLEGATI CHECKLIST
   Inseriti qui perché gli allegati hanno una FK verso apl_mtd_doc_tipi_documento.
   Le stesse configurazioni sono presenti anche nel modulo documenti/report:
   ON CONFLICT DO NOTHING rende sicura la ripetizione. */
INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('1b5f6820-c288-4e7d-b370-daf7a8adeb68'::uuid, 'RIP_FILE_REPORT', 'Caricamento file report intermedio', 'File PDF del report intermedio caricato manualmente o acquisito da PMM', 'YES', 'NO', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning, in_num_firme_richieste_sup)
VALUES('7a896035-c2c9-4b82-8449-4d97548f9a3a'::uuid, 'RIP_CHKLIST_FILE', 'Checklist valutazione report', 'File checklist Myerasmus del report', 'YES', 'NO', 'NO', 'NO', 'NO', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;

/* CONFIGURAZIONE ALLEGATI SEZIONE CHECKLIST */
INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES ('e48452df-b3f1-478c-87f3-303880dacc3b'::uuid, '2a291c1f-f926-474e-ac4e-cdc7bafd428c'::uuid, '1b5f6820-c288-4e7d-b370-daf7a8adeb68'::uuid, 'NO', 'NO', 'YES', 1, NULL, '2026-05-11 12:30:21.400', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES ('2936d586-f7a1-45ed-98ca-5b2c1cd65657'::uuid, '476ff931-db24-430c-80b1-81357652802c'::uuid, '7a896035-c2c9-4b82-8449-4d97548f9a3a'::uuid, 'NO', 'NO', 'YES', 1, 'Vari tipi di file per il report intermedio', '2026-05-14 17:14:58.491', NULL) ON CONFLICT DO NOTHING;

-- Record TEST mancanti riallineati (ops_chk_mtd_sezione_allegato).
INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES ('199ab005-e65e-46c8-9ede-f7a006b42dfc'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 50, NULL, '2026-10-29 11:09:59.830', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES ('255bbf0c-6d7c-46a4-b631-ed0fae1c2b3e'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, '526a27fd-e2ae-464c-bea1-670fcddc7d8d'::uuid, 'NO', 'NO', 'YES', 40, NULL, '2026-05-14 17:14:58.402', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES ('6dc5a764-a913-42cb-8c2c-48e4da09dd41'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 40, NULL, '2026-10-29 11:33:53.044', NULL) ON CONFLICT DO NOTHING;
INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES ('b617d83d-fb68-41f2-92cd-8c0201a06440'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 40, NULL, '2026-10-29 15:12:57.954', NULL) ON CONFLICT DO NOTHING;

