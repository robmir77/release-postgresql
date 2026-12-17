-- Estrazioni dati ambiente TEST
-- Tabella: eplusop.ops_chk_mtd_tipo
-- Fonte: estrazione DBeaver fornita dall'utente.
-- Conservare UUID, NULL e valori originali.
-- Non eseguire direttamente in produzione senza verificare dipendenze e strategia di caricamento.

INSERT INTO eplusop.ops_chk_mtd_tipo
(id, cd_tipo, dl_descrizione, tp_tipo, fl_richiede_allegati_destinatario, fl_richiede_protocollo, fl_minor_change, fl_richiede_emendamento, tp_invio_tipo_mail, id_tipo_doc_principale, id_oggetto, id_route, nr_ordine_visualizzazione, fl_disabilitato, ts_disabilitato, task_name)
VALUES
('2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'CHECKLIST_EMENDAMENTO', 'Checklist istruttoria per Variazioni ed Emendamenti', 'CHECKLIST', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 1000, 'NO', NULL, NULL),
('d9f6aa03-9316-40e1-995e-8a87f7544689'::uuid, 'FINAL_REPORT', 'Checklist di valutazione Final Report', 'CHECKLIST', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 1100, 'NO', NULL, NULL),
('153947b7-d211-4412-8c68-c1e28c952822'::uuid, 'IMPORTATO', 'Importato da URBI', 'EMENDAMENTO', 'NO', 'NO', 'YES', 'NO', 'NESSUNA', '1cde0f71-649f-4777-a339-6b2d0753ede0'::uuid, NULL, NULL, 400, 'NO', NULL, NULL),
('8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'PR_CHECK_ACC_PROGRESS_REPORT', 'Accreditation Progress Report', 'RIP', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 1600, 'NO', NULL, 'PR_CHECK_ACC_PROGRESS_REPORT'),
('b87d8ec8-0523-4381-80ae-892a5bf766ca'::uuid, 'PR_CHECK_ACC_PROGRESS_REPORT_ASSENTE', 'Accreditation Progress Report Assente', 'RIP', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 1700, 'NO', NULL, 'PR_CHECK_ACC_PROGRESS_REPORT'),
('d2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'PRE_CHECK_PERIODIC_REPORT', 'Periodic Report', 'RIP', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 1200, 'NO', NULL, 'PRE_CHECK_PERIODIC_REPORT'),
('02634f69-d27f-4686-a874-d4bd016eab28'::uuid, 'PRE_CHECK_PERIODIC_REPORT_ASSENTE', 'Periodic Report Assente', 'RIP', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 1300, 'NO', NULL, 'PRE_CHECK_PERIODIC_REPORT'),
('9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'PRO_CHECK_PROGRESS_REPORT', 'Progress Report', 'RIP', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 1400, 'NO', NULL, 'PRO_CHECK_PROGRESS_REPORT'),
('5f1474c6-a9ca-4c79-882b-d894400437b2'::uuid, 'PRO_CHECK_PROGRESS_REPORT_ASSENTE', 'Progress Report Assente', 'RIP', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 1500, 'NO', NULL, 'PRO_CHECK_PROGRESS_REPORT'),
('00e075d0-980d-4371-9868-b3af737c9161'::uuid, 'PR_RIP_ACC_PROGRESS_REPORT', 'Accreditation progress report', 'CHECKLIST', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 100, 'NO', NULL, 'PR_CHECK_ACC_PROGRESS_REPORT'),
('a9ba7652-5e63-4682-83fe-1bbb6a469aa3'::uuid, 'PRE_RIP_PERIODIC_REPORT', 'Periodic report', 'CHECKLIST', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 100, 'NO', NULL, 'PRE_CHECK_PERIODIC_REPORT'),
('febdd8e3-a71f-4380-aecf-55f9ea44e023'::uuid, 'PRO_RIP_PROGRESS_REPORT', 'Progress report', 'CHECKLIST', 'NO', 'NO', 'NO', 'NO', 'NESSUNA', NULL, NULL, NULL, 100, 'NO', NULL, 'PRO_CHECK_PROGRESS_REPORT'),
('2da82202-d59b-4bcf-84d4-7a78f5f57a64'::uuid, 'UNILAT_PV_BONARIA', 'Presa visione bonaria', 'EMENDAMENTO', 'NO', 'NO', 'YES', 'NO', 'PEO', 'e8a564fa-f322-44bf-a1dc-3ef03a7d738b'::uuid, NULL, NULL, 100, 'NO', NULL, NULL),
('21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'UNILAT_PV_COORD', 'Firma Coordinatrice', 'EMENDAMENTO', 'NO', 'YES', 'NO', 'YES', 'NESSUNA', 'dccdba7c-1718-44cb-b81f-b9d16f90a079'::uuid, NULL, NULL, 200, 'NO', NULL, NULL),
('5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'BILAT_FIRMA_DG', 'Firma DG', 'EMENDAMENTO', 'NO', 'YES', 'NO', 'YES', 'NESSUNA', '88fe70c6-b008-4ff7-9d63-9b31ea9a47b8'::uuid, NULL, NULL, 300, 'NO', NULL, NULL);
