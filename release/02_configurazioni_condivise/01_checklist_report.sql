-- CONFIGURAZIONI CHECKLIST REPORT
-- Sorgenti REL11: tipi, gruppi, sezioni, abilitazioni e allegati.
-- INSERT resi ripetibili con ON CONFLICT DO NOTHING.
-- Gli UPDATE/DELETE presenti negli storici non sono inclusi.

/* TIPOLOGIA REPORT (CHECKLIST) */  
INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato, task_name)
VALUES('8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'PR_CHECK_ACC_PROGRESS_REPORT', 'Accreditation Progress Report', 'RIP', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 1600, 'NO', NULL, 'PR_CHECK_ACC_PROGRESS_REPORT')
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

INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato, task_name)
VALUES('b87d8ec8-0523-4381-80ae-892a5bf766ca'::uuid, 'PR_CHECK_ACC_PROGRESS_REPORT_ASSENTE', 'Accreditation Progress Report Assente', 'RIP', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 1700, 'NO', NULL, 'PR_CHECK_ACC_PROGRESS_REPORT')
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

INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato, task_name)
VALUES('00e075d0-980d-4371-9868-b3af737c9161'::uuid, 'PR_RIP_ACC_PROGRESS_REPORT', 'Accreditation progress report', 'CHECKLIST', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 100, 'NO', NULL, 'PR_CHECK_ACC_PROGRESS_REPORT')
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

INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato, task_name)
VALUES('d2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'PRE_CHECK_PERIODIC_REPORT', 'Periodic Report', 'RIP', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 1200, 'NO', NULL, 'PRE_CHECK_PERIODIC_REPORT')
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

INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato, task_name)
VALUES('02634f69-d27f-4686-a874-d4bd016eab28'::uuid, 'PRE_CHECK_PERIODIC_REPORT_ASSENTE', 'Periodic Report Assente', 'RIP', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 1300, 'NO', NULL, 'PRE_CHECK_PERIODIC_REPORT')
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

INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato, task_name)
VALUES('a9ba7652-5e63-4682-83fe-1bbb6a469aa3'::uuid, 'PRE_RIP_PERIODIC_REPORT', 'Periodic report', 'CHECKLIST', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 100, 'NO', NULL, 'PRE_CHECK_PERIODIC_REPORT')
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

INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato, task_name)
VALUES('9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'PRO_CHECK_PROGRESS_REPORT', 'Progress Report', 'RIP', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 1400, 'NO', NULL, 'PRO_CHECK_PROGRESS_REPORT')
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

INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato, task_name)
VALUES('5f1474c6-a9ca-4c79-882b-d894400437b2'::uuid, 'PRO_CHECK_PROGRESS_REPORT_ASSENTE', 'Progress Report Assente', 'RIP', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 1500, 'NO', NULL, 'PRO_CHECK_PROGRESS_REPORT')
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

/* SE INSERT VA IN ERRORE DI CHIAVE DUPLICATA USARE QUESTO SCRIPT, ALCUNE RIGHE SONO STATE INSERITE DAGLI EMENDAMENTI */
INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato, task_name)
VALUES('00e075d0-980d-4371-9868-b3af737c9161'::uuid, 'PR_RIP_ACC_PROGRESS_REPORT', 'Accreditation progress report', 'CHECKLIST', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 100, 'NO', NULL, 'PR_CHECK_ACC_PROGRESS_REPORT')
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

INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato, task_name)
VALUES('a9ba7652-5e63-4682-83fe-1bbb6a469aa3'::uuid, 'PRE_RIP_PERIODIC_REPORT', 'Periodic report', 'CHECKLIST', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 100, 'NO', NULL, 'PRE_CHECK_PERIODIC_REPORT')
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
INSERT INTO eplusop.apl_mtd_doc_tipi_documento
(id, cd_tipo_documento, db_tipo_documento, nt_notes, fl_doc_interno_an, fl_doc_definitivo, fl_richiede_firma_digitale, fl_cades, fl_pades, in_num_firme_richieste, fl_check_rapresentante_legale, in_gg_validita_firma_error, in_gg_validita_firma_warning)
VALUES('88fe70c6-b008-4ff7-9d63-9b31ea9a47b8'::uuid, 'EME_UNILATERALE', 'EME - Emendamento Unilaterale', 'Emendamento unilaterale', 'NO', 'NO', 'YES', 'YES', 'NO', 1, 'NO', NULL, NULL)
ON CONFLICT DO NOTHING;

-- Tipo checklist utilizzato dalle sezioni di emendamento.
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

/* GRUPPI REPORT (CHECKLIST) */

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('d5460044-d6e6-4890-a689-adcd0f7a817c'::uuid, 'RIP_ACC_PRG_CHK_ER_PLAN_UPDATE', 'Erasmus Plan Update', NULL, 'NO', NULL, NULL, NULL, 'KA120', 20, 'YES', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('10f181d0-3da2-4066-a712-0ad52f2e1f15'::uuid, 'RIP_ACC_PRG_CHK_ESITO', 'Esito', NULL, 'NO', NULL, NULL, NULL, 'KA120', 50, 'YES', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('5e322bed-e9b7-4349-a18c-85457eebc98e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO', 'Giudizio', NULL, 'NO', NULL, NULL, NULL, 'KA120', 40, 'NO', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('6653deef-66bb-4f0e-bb43-33c1c0734a15'::uuid, 'RIP_ACC_PRG_CHK_NOTE', 'Note', NULL, 'NO', NULL, NULL, NULL, 'KA120', 30, 'YES', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('61e146c3-fe21-48a0-bcdf-4806ab87a982'::uuid, 'RIP_ACC_PRG_CHK_REGOLARITA_FORMALE', 'Regolarità formale', NULL, 'NO', NULL, NULL, NULL, 'KA120', 10, 'YES', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('b8a910eb-315f-49de-9aae-fb8f03ff4e04'::uuid, 'RIP_ACC_PRG_CHK_REPORT_ASSENTE', 'Report assente', '', 'NO', NULL, NULL, NULL, NULL, 10, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('50789f0c-7e38-4cce-a0b8-e70cfaf27f0a'::uuid, 'RIP_CHK_FILES', 'Gruppo dedicato alla sezione file allegati al report', NULL, 'NO', NULL, NULL, NULL, NULL, 1, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('1499a41c-96ce-4e05-8b37-716e697398c9'::uuid, 'RIP_PER_CHK_ESITO', 'Esito', NULL, 'NO', NULL, NULL, NULL, NULL, 60, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('d95ef973-7e4f-4d44-a0c7-35943b63b33b'::uuid, 'RIP_PER_CHK_KA171_BUDGET', 'Budget', NULL, 'NO', NULL, NULL, 'HED', 'KA171', 30, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('91d98149-ddfd-4292-91b3-91c6d2490f2c'::uuid, 'RIP_PER_CHK_KA171_HED_REGOLARITA_FORMALE', 'Regolarità formale', NULL, 'NO', NULL, NULL, 'HED', 'KA171', 10, 'YES', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('6f528851-fdbb-433a-9d22-c48cce927e1f'::uuid, 'RIP_PER_CHK_KA171_VERIFICA', 'Verifica', NULL, 'NO', NULL, NULL, 'HED', 'KA171', 20, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('9fb5c3a7-4a64-4867-8fe5-3c69eb41a7d8'::uuid, 'RIP_PER_CHK_KA220_ADU_IMPL_PROGETTO', 'Implementazione del progetto', NULL, 'NO', NULL, NULL, 'ADU', 'KA220', 20, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('7b29df6a-5311-4b10-9abb-9a66d0eccdbd'::uuid, 'RIP_PER_CHK_KA220_BUDGET', 'Budget', NULL, 'NO', NULL, NULL, NULL, 'KA220', 30, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('29c36308-4ce8-4356-b0a9-0a9ceb931da4'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO', 'Giudizio', NULL, 'NO', NULL, NULL, NULL, 'KA220', 40, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('b8538b76-044f-4e06-b1cf-4998b74dd46b'::uuid, 'RIP_PER_CHK_KA220_HED_IMPL_PROGETTO', 'Implementazione del progetto', NULL, 'NO', NULL, NULL, 'HED', 'KA220', 20, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('b30d73cb-3ff8-4536-8efd-0f95dd8dae4c'::uuid, 'RIP_PER_CHK_KA220_SCH_IMPL_PROGETTO', 'Implementazione del progetto', NULL, 'NO', NULL, NULL, 'SCH', 'KA220', 20, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('3049c1fd-ff21-457d-8f9a-5ab1823c4814'::uuid, 'RIP_PER_CHK_NOTE', 'Note', NULL, 'NO', NULL, NULL, NULL, NULL, 30, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('428a94f3-1131-4133-9514-b24af653bf31'::uuid, 'RIP_PER_CHK_REGOLARITA_FORMALE', 'Regolarità formale', '<p><strong>Verifiche di regolarità formale</strong></p>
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
VALUES('e4dd7dd9-5a7b-4ee3-9e22-9a6658eb3f4d'::uuid, 'RIP_PER_CHK_REPORT_ASSENTE', 'Report assente', '', 'NO', NULL, NULL, NULL, NULL, 10, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('8a4b1d17-b3ac-431d-9770-946ab69b1e7e'::uuid, 'RIP_PER_UPLOAD_FILE', 'Caricamento manuale file periodic report', NULL, 'NO', NULL, NULL, NULL, NULL, 70, 'YES', '2026-05-20 12:47:29.662', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('8568c10a-3e3f-4c39-b9d4-e98fcb45e2c0'::uuid, 'RIP_PRO_CHK_ESITO', 'Esito', NULL, 'NO', NULL, NULL, NULL, NULL, 50, 'YES', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('e6ff5ceb-8b54-41ed-947e-ffc23197d6ee'::uuid, 'RIP_PRO_CHK_GIUDIZIO', 'Giudizio', NULL, 'NO', NULL, NULL, NULL, NULL, 40, 'YES', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('4fd4e193-5378-4af6-905c-7e42f95d903f'::uuid, 'RIP_PRO_CHK_KA220_ADU_IMPL_PROGETTO', 'Implementazione del progetto', NULL, 'NO', NULL, NULL, 'ADU', 'KA220', 20, 'YES', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('5e0f4edd-6d2a-4000-9354-00f47aea9f59'::uuid, 'RIP_PRO_CHK_KA220_HED_IMPL_PROGETTO', 'Implementazione del progetto', NULL, 'NO', NULL, NULL, 'HED', 'KA220', 20, 'YES', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('256ef8d3-c4ac-45bc-b717-665976385a68'::uuid, 'RIP_PRO_CHK_KA220_SCH_IMPL_PROGETTO', 'Implementazione del progetto', NULL, 'NO', NULL, NULL, 'SCH', 'KA220', 20, 'YES', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('b439f47b-f009-41e5-8eb2-d26fd20ee7fa'::uuid, 'RIP_PRO_CHK_NOTE', 'Note', NULL, 'NO', NULL, NULL, NULL, NULL, 30, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('aeb6f2d5-5c5d-4106-be6f-4e38f05871d6'::uuid, 'RIP_PRO_CHK_REGOLARITA_FORMALE', 'Regolarità formale', NULL, 'NO', NULL, NULL, NULL, NULL, 10, 'YES', '2026-04-23 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES('6e9db05f-0d6b-442a-9bcd-ffb79ed7054b'::uuid, 'RIP_PRO_CHK_REPORT_ASSENTE', 'Report assente', '', 'NO', NULL, NULL, NULL, NULL, 10, 'YES', '2026-03-09 10:16:58.245', NULL) ON CONFLICT DO NOTHING;

/* SEZIONE CHECKLIST */
INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('8ba27001-50db-439e-9acb-ba26d7d4bf77'::uuid, 'd5460044-d6e6-4890-a689-adcd0f7a817c'::uuid, 'RIP_ACC_PRG_CHK_ER_PLAN_UPDATE', 'Erasmus Plan Update', 20, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('44c6d779-8fd8-4985-a531-523176ff1fbf'::uuid, '10f181d0-3da2-4066-a712-0ad52f2e1f15'::uuid, 'RIP_ACC_PRG_CHK_ESITO', 'Esito', 50, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('46afad09-629b-4d05-806a-a804124af40e'::uuid, '5e322bed-e9b7-4349-a18c-85457eebc98e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO', 'Giudizio', 40, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('4516e7a8-362a-4d7c-9a0f-824a37656a0f'::uuid, '6653deef-66bb-4f0e-bb43-33c1c0734a15'::uuid, 'RIP_ACC_PRG_CHK_NOTE', 'Note', 30, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, '61e146c3-fe21-48a0-bcdf-4806ab87a982'::uuid, 'RIP_ACC_PRG_CHK_REGOLARITA_FORMALE', 'Regolarità formale', 10, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('a6163e15-b30c-4da7-a670-c113d163ea08'::uuid, 'b8a910eb-315f-49de-9aae-fb8f03ff4e04'::uuid, 'RIP_ACC_PRG_CHK_REPORT_ASSENTE', 'Report assente', 10, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('476ff931-db24-430c-80b1-81357652802c'::uuid, '50789f0c-7e38-4cce-a0b8-e70cfaf27f0a'::uuid, 'RIP_CHK_FILE_ALLEGATI', 'File Allegati generici', 0, 'YES', 'NO', 'NO', NULL, '2026-05-11 12:30:21.400', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('e09ab244-f882-4707-af6f-43f655772653'::uuid, '1499a41c-96ce-4e05-8b37-716e697398c9'::uuid, 'RIP_PER_CHK_ESITO', 'Esito', 60, 'YES', 'NO', 'NO', NULL, '2026-04-15 17:31:24.629', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('2a291c1f-f926-474e-ac4e-cdc7bafd428c'::uuid, '8a4b1d17-b3ac-431d-9770-946ab69b1e7e'::uuid, 'RIP_PER_CHK_FILE_REPORT', 'File Report', 0, 'YES', 'NO', 'NO', NULL, '2026-05-11 12:30:21.400', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'd95ef973-7e4f-4d44-a0c7-35943b63b33b'::uuid, 'RIP_PER_CHK_KA171_BUDGET', 'Budget', 30, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, '91d98149-ddfd-4292-91b3-91c6d2490f2c'::uuid, 'RIP_PER_CHK_KA171_HED_REGOLARITA_FORMALE', 'Regolarità formale', 10, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('946aae2e-deba-4be3-95c7-9344defef242'::uuid, '6f528851-fdbb-433a-9d22-c48cce927e1f'::uuid, 'RIP_PER_CHK_KA171_VERIFICA', 'Verifica', 30, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, '9fb5c3a7-4a64-4867-8fe5-3c69eb41a7d8'::uuid, 'RIP_PER_CHK_KA220_ADU_IMPL_PROGETTO', 'Implementazione del progetto', 20, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('d2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, '7b29df6a-5311-4b10-9abb-9a66d0eccdbd'::uuid, 'RIP_PER_CHK_KA220_BUDGET', 'Budget', 40, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, '29c36308-4ce8-4356-b0a9-0a9ceb931da4'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO', 'Giudizio', 50, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'b8538b76-044f-4e06-b1cf-4998b74dd46b'::uuid, 'RIP_PER_CHK_KA220_HED_IMPL_PROGETTO', 'Implementazione del progetto', 20, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'b30d73cb-3ff8-4536-8efd-0f95dd8dae4c'::uuid, 'RIP_PER_CHK_KA220_SCH_IMPL_PROGETTO', 'Implementazione del progetto', 20, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('ac4426c4-4ada-43db-89fe-db1ace7b86f5'::uuid, '3049c1fd-ff21-457d-8f9a-5ab1823c4814'::uuid, 'RIP_PER_CHK_NOTE', 'Note', 30, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, '428a94f3-1131-4133-9514-b24af653bf31'::uuid, 'RIP_PER_CHK_REGOLARITA_FORMALE', 'Regolarità formale', 10, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('f8d1ac50-cae0-4f61-b0ad-352fdd89ba43'::uuid, 'e4dd7dd9-5a7b-4ee3-9e22-9a6658eb3f4d'::uuid, 'RIP_PER_CHK_REPORT_ASSENTE', 'Report assente', 10, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('98b85833-a03b-45c6-885e-6ccd1ec89e70'::uuid, '8568c10a-3e3f-4c39-b9d4-e98fcb45e2c0'::uuid, 'RIP_PRO_CHK_ESITO', 'Esito', 50, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'e6ff5ceb-8b54-41ed-947e-ffc23197d6ee'::uuid, 'RIP_PRO_CHK_GIUDIZIO', 'Giudizio', 40, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, '4fd4e193-5378-4af6-905c-7e42f95d903f'::uuid, 'RIP_PRO_CHK_KA220_ADU_IMPL_PROGETTO', 'Implementazione del progetto', 20, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, '5e0f4edd-6d2a-4000-9354-00f47aea9f59'::uuid, 'RIP_PRO_CHK_KA220_HED_IMPL_PROGETTO', 'Implementazione del progetto', 20, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('d84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, '256ef8d3-c4ac-45bc-b717-665976385a68'::uuid, 'RIP_PRO_CHK_KA220_SCH_IMPL_PROGETTO', 'Implementazione del progetto', 20, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('4c6533d3-5b43-4d2e-8882-05fb95899e66'::uuid, 'b439f47b-f009-41e5-8eb2-d26fd20ee7fa'::uuid, 'RIP_PRO_CHK_NOTE', 'Note', 30, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'aeb6f2d5-5c5d-4106-be6f-4e38f05871d6'::uuid, 'RIP_PRO_CHK_REGOLARITA_FORMALE', 'Regolarità formale', 10, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile)
VALUES('a4908423-68fd-4952-be53-864648278a81'::uuid, '6e9db05f-0d6b-442a-9bcd-ffb79ed7054b'::uuid, 'RIP_PRO_CHK_REPORT_ASSENTE', 'Report assente', 10, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO') ON CONFLICT DO NOTHING;

/* ABILITAZIONI SEZIONE CHECKLIST */
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('1632c921-0388-4598-9541-456ffab5bc9b'::uuid, '44c6d779-8fd8-4985-a531-523176ff1fbf'::uuid, NULL, NULL, NULL, 'KA120', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('8f329ffe-c8cd-4d1e-b015-5c023b7301d0'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, NULL, NULL, NULL, 'KA120', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('554d2ee6-53c1-4e56-91af-e273169b96b1'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, NULL, NULL, NULL, 'KA120', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('2cc54d5b-08c7-46ad-9edf-abb6c96e55fb'::uuid, '4516e7a8-362a-4d7c-9a0f-824a37656a0f'::uuid, NULL, NULL, NULL, 'KA120', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d38127d6-4676-411b-9fa9-db29658ee0c5'::uuid, 'f8d1ac50-cae0-4f61-b0ad-352fdd89ba43'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('daad93cf-dd0f-4e9d-bcb3-3bfc0e1c7ade'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('dbf8229d-8c37-436d-9153-b47d4bed1e73'::uuid, 'ac4426c4-4ada-43db-89fe-db1ace7b86f5'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('6d866aa5-4d26-4aec-8ee3-d299b971183e'::uuid, 'a4908423-68fd-4952-be53-864648278a81'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('12ae2de8-c7d7-4f8a-a04b-d2bc59bbe243'::uuid, 'a6163e15-b30c-4da7-a670-c113d163ea08'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d7ca56b0-ada9-4954-a107-917618b23a59'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, NULL, NULL, NULL, 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('ce232517-2814-47e7-99da-b6b05cf38e0c'::uuid, '946aae2e-deba-4be3-95c7-9344defef242'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a48aa5ec-cdca-458f-bc48-f200946e6036'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('e920792b-1c59-4330-9d72-f0c2b29014db'::uuid, '4c6533d3-5b43-4d2e-8882-05fb95899e66'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('7e0706dc-5c37-410e-b3dc-2a9dc00bd899'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, NULL, NULL, NULL, 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('7f5240f2-b5c2-4071-bd74-76882ccb1449'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d4eda046-869c-429f-8eb1-6782f5f69992'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('e7ec3a24-8ee4-479c-8d8e-76ad91413509'::uuid, '8ba27001-50db-439e-9acb-ba26d7d4bf77'::uuid, NULL, NULL, NULL, 'KA120', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('f35b6a0e-4f51-47e0-8065-b1be5774badf'::uuid, 'e09ab244-f882-4707-af6f-43f655772653'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('b8589e2e-6d30-44fd-adab-823eccddfd34'::uuid, 'd2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, NULL, NULL, NULL, 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('716ef6ef-3222-4f9e-9b54-9f450454fa02'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('f9eb8632-b19b-44fc-811d-90c14860a29a'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('2f19fea2-c153-4fe8-96ca-a8725fdd9caa'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('3d6eb686-52df-4d10-9c78-583c1fcc549f'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('ca0d7f79-2bdc-45f0-8bcd-70ca8c360ec1'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('0660a457-1f75-4196-b05f-9278af2d7fec'::uuid, '98b85833-a03b-45c6-885e-6ccd1ec89e70'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('18164497-7f84-463e-9e67-1f834ba96534'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 17:36:14.968', NULL) ON CONFLICT DO NOTHING;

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
VALUES('e48452df-b3f1-478c-87f3-303880dacc3b'::uuid, '2a291c1f-f926-474e-ac4e-cdc7bafd428c'::uuid, '1b5f6820-c288-4e7d-b370-daf7a8adeb68'::uuid, 'NO', 'NO', 'YES', 1, NULL, '2026-05-11 12:30:21.400', NULL) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('2936d586-f7a1-45ed-98ca-5b2c1cd65657'::uuid, '476ff931-db24-430c-80b1-81357652802c'::uuid, '7a896035-c2c9-4b82-8449-4d97548f9a3a'::uuid, 'NO', 'NO', 'YES', 1, 'Vari tipi di file per il report intermedio', '2026-05-14 17:14:58.491', NULL) ON CONFLICT DO NOTHING;
