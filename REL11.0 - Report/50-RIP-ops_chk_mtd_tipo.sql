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

UPDATE eplusop.ops_chk_mtd_tipo
SET cd_tipo='PR_CHECK_ACC_PROGRESS_REPORT', dl_descrizione='Accreditation Progress Report', tp_tipo='RIP', fl_richiede_allegati_destinatario='NO', fl_richiede_protocollo='NO', fl_minor_change='NO', fl_richiede_emendamento='NO', tp_invio_tipo_mail='NESSUNA', id_tipo_doc_principale=NULL, id_oggetto=NULL, id_route=NULL, nr_ordine_visualizzazione=1600, fl_disabilitato='NO', ts_disabilitato=NULL, task_name='PR_CHECK_ACC_PROGRESS_REPORT'
WHERE id='8494e080-15a4-4b86-971b-21a119e57bc9'::uuid;
UPDATE eplusop.ops_chk_mtd_tipo
SET cd_tipo='PR_CHECK_ACC_PROGRESS_REPORT_ASSENTE', dl_descrizione='Accreditation Progress Report Assente', tp_tipo='RIP', fl_richiede_allegati_destinatario='NO', fl_richiede_protocollo='NO', fl_minor_change='NO', fl_richiede_emendamento='NO', tp_invio_tipo_mail='NESSUNA', id_tipo_doc_principale=NULL, id_oggetto=NULL, id_route=NULL, nr_ordine_visualizzazione=1700, fl_disabilitato='NO', ts_disabilitato=NULL, task_name='PR_CHECK_ACC_PROGRESS_REPORT'
WHERE id='b87d8ec8-0523-4381-80ae-892a5bf766ca'::uuid;
UPDATE eplusop.ops_chk_mtd_tipo
SET cd_tipo='PR_RIP_ACC_PROGRESS_REPORT', dl_descrizione='Accreditation progress report', tp_tipo='CHECKLIST', fl_richiede_allegati_destinatario='NO', fl_richiede_protocollo='NO', fl_minor_change='NO', fl_richiede_emendamento='NO', tp_invio_tipo_mail='NESSUNA', id_tipo_doc_principale=NULL, id_oggetto=NULL, id_route=NULL, nr_ordine_visualizzazione=100, fl_disabilitato='NO', ts_disabilitato=NULL, task_name='PR_CHECK_ACC_PROGRESS_REPORT'
WHERE id='00e075d0-980d-4371-9868-b3af737c9161'::uuid;
UPDATE eplusop.ops_chk_mtd_tipo
SET cd_tipo='PRE_CHECK_PERIODIC_REPORT', dl_descrizione='Periodic Report', tp_tipo='RIP', fl_richiede_allegati_destinatario='NO', fl_richiede_protocollo='NO', fl_minor_change='NO', fl_richiede_emendamento='NO', tp_invio_tipo_mail='NESSUNA', id_tipo_doc_principale=NULL, id_oggetto=NULL, id_route=NULL, nr_ordine_visualizzazione=1200, fl_disabilitato='NO', ts_disabilitato=NULL, task_name='PRE_CHECK_PERIODIC_REPORT'
WHERE id='d2b55546-7b52-41d1-8402-b71d649bbabb'::uuid;
UPDATE eplusop.ops_chk_mtd_tipo
SET cd_tipo='PRE_CHECK_PERIODIC_REPORT_ASSENTE', dl_descrizione='Periodic Report Assente', tp_tipo='RIP', fl_richiede_allegati_destinatario='NO', fl_richiede_protocollo='NO', fl_minor_change='NO', fl_richiede_emendamento='NO', tp_invio_tipo_mail='NESSUNA', id_tipo_doc_principale=NULL, id_oggetto=NULL, id_route=NULL, nr_ordine_visualizzazione=1300, fl_disabilitato='NO', ts_disabilitato=NULL, task_name='PRE_CHECK_PERIODIC_REPORT'
WHERE id='02634f69-d27f-4686-a874-d4bd016eab28'::uuid;
UPDATE eplusop.ops_chk_mtd_tipo
SET cd_tipo='PRE_RIP_PERIODIC_REPORT', dl_descrizione='Periodic report', tp_tipo='CHECKLIST', fl_richiede_allegati_destinatario='NO', fl_richiede_protocollo='NO', fl_minor_change='NO', fl_richiede_emendamento='NO', tp_invio_tipo_mail='NESSUNA', id_tipo_doc_principale=NULL, id_oggetto=NULL, id_route=NULL, nr_ordine_visualizzazione=100, fl_disabilitato='NO', ts_disabilitato=NULL, task_name='PRE_CHECK_PERIODIC_REPORT'
WHERE id='a9ba7652-5e63-4682-83fe-1bbb6a469aa3'::uuid;
UPDATE eplusop.ops_chk_mtd_tipo
SET cd_tipo='PRO_CHECK_PROGRESS_REPORT', dl_descrizione='Progress Report', tp_tipo='RIP', fl_richiede_allegati_destinatario='NO', fl_richiede_protocollo='NO', fl_minor_change='NO', fl_richiede_emendamento='NO', tp_invio_tipo_mail='NESSUNA', id_tipo_doc_principale=NULL, id_oggetto=NULL, id_route=NULL, nr_ordine_visualizzazione=1400, fl_disabilitato='NO', ts_disabilitato=NULL, task_name='PRO_CHECK_PROGRESS_REPORT'
WHERE id='9303fcf2-d1af-429d-9648-02eb569b6001'::uuid;
UPDATE eplusop.ops_chk_mtd_tipo
SET cd_tipo='PRO_CHECK_PROGRESS_REPORT_ASSENTE', dl_descrizione='Progress Report Assente', tp_tipo='RIP', fl_richiede_allegati_destinatario='NO', fl_richiede_protocollo='NO', fl_minor_change='NO', fl_richiede_emendamento='NO', tp_invio_tipo_mail='NESSUNA', id_tipo_doc_principale=NULL, id_oggetto=NULL, id_route=NULL, nr_ordine_visualizzazione=1500, fl_disabilitato='NO', ts_disabilitato=NULL, task_name='PRO_CHECK_PROGRESS_REPORT'
WHERE id='5f1474c6-a9ca-4c79-882b-d894400437b2'::uuid;
UPDATE eplusop.ops_chk_mtd_tipo
SET cd_tipo='PRO_RIP_PROGRESS_REPORT', dl_descrizione='Progress report', tp_tipo='CHECKLIST', fl_richiede_allegati_destinatario='NO', fl_richiede_protocollo='NO', fl_minor_change='NO', fl_richiede_emendamento='NO', tp_invio_tipo_mail='NESSUNA', id_tipo_doc_principale=NULL, id_oggetto=NULL, id_route=NULL, nr_ordine_visualizzazione=100, fl_disabilitato='NO', ts_disabilitato=NULL, task_name='PRO_CHECK_PROGRESS_REPORT'
WHERE id='febdd8e3-a71f-4380-aecf-55f9ea44e023'::uuid;
