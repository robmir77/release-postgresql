/*
CONFRONTO DATI TEST vs DATABASE DI RILASCIO
Database previsto: release_test
Schema: eplusop

ISTRUZIONI:
1. Collegarsi a release_test con DBeaver.
2. Eseguire TUTTO questo script nella stessa connessione/sessione.
3. Leggere il result set finale:
   - RIEPILOGO: conteggi TEST/DB e numero di differenze.
   - DIFFERENZA: record completi mancanti o in eccesso.
4. Nessuna tabella permanente viene modificata: vengono create solo tabelle TEMPORANEE
   nella sessione corrente, caricate con le estrazioni TEST.

Il confronto considera tutte le colonne, inclusi UUID, NULL, stringhe vuote e timestamp.
Non eseguire su produzione: è uno strumento di verifica per il database di test.
*/


-- TEST source: estrazioni_test/01_ops_chk_mtd_tipo.sql (1 INSERT)
DROP TABLE IF EXISTS pg_temp.cmp_ops_chk_mtd_tipo;
CREATE TEMP TABLE cmp_ops_chk_mtd_tipo (LIKE eplusop.ops_chk_mtd_tipo INCLUDING DEFAULTS) ON COMMIT PRESERVE ROWS;
-- Estrazioni dati ambiente TEST
-- Tabella: eplusop.ops_chk_mtd_tipo
-- Fonte: estrazione DBeaver fornita dall'utente.
-- Conservare UUID, NULL e valori originali.
-- Non eseguire direttamente in produzione senza verificare dipendenze e strategia di caricamento.

INSERT INTO cmp_ops_chk_mtd_tipo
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


-- TEST source: estrazioni_test/02_ops_chk_mtd_gruppo.sql (1 INSERT)
DROP TABLE IF EXISTS pg_temp.cmp_ops_chk_mtd_gruppo;
CREATE TEMP TABLE cmp_ops_chk_mtd_gruppo (LIKE eplusop.ops_chk_mtd_gruppo INCLUDING DEFAULTS) ON COMMIT PRESERVE ROWS;
-- Estrazioni dati ambiente TEST
-- Tabella: eplusop.ops_chk_mtd_gruppo
-- Fonte: dump/estrazione DBeaver fornita dall'utente.
-- Conservare UUID, NULL, stringhe vuote e timestamp originali.
-- Non eseguire direttamente in produzione senza verificare dipendenze e strategia di caricamento.

INSERT INTO cmp_ops_chk_mtd_gruppo
(id, cd_gruppo, dl_gruppo, nt_html_info, fl_propagabile_multi_progetto, yr_call, cd_round, cd_settore, cd_ka, nr_ordine, fl_attiva, dt_inizio_validita, dt_fine_validita)
VALUES
('c8ae447f-4ee4-4bb0-95ed-f233144efefa'::uuid, 'EME_CHK_ALLEGATI', 'Verifica documentale e allegati', '<p>Verifica completezza, coerenza e validità degli allegati caricati a supporto della richiesta di emendamento. Include controlli su firma digitale, corretto tipo documento e conformità ai requisiti della variazione.</p>', 'NO', NULL, NULL, NULL, NULL, 20, 'YES', '2026-02-23 13:27:58.342', NULL),
('bffd11f5-5a0e-474e-a1f9-4dd02a7473e9'::uuid, 'EME_CHK_CRIT', 'Criticità istruttorie e richieste integrazione', '<p>Segnalazione criticità e richieste integrazioni documentali.</p>', 'NO', NULL, NULL, NULL, NULL, 50, 'YES', '2026-02-20 14:26:18.300', NULL),
('3276469b-3e86-4d05-ad29-3cc91cf3e780'::uuid, 'EME_CHK_ENTE_ESTERNO', 'Verifica dati enti esterni di supporto', '<p>Verifiche su dati enti esterni di supporto</p>', 'NO', NULL, NULL, NULL, NULL, 70, 'YES', '2026-03-11 14:51:19.533', NULL),
('afc03d09-56d0-43fd-9ba4-9e180732aabe'::uuid, 'EME_CHK_FIN', 'Aspetti finanziari e budget', '<p>Verifiche su impatti finanziari e variazioni di budget.</p>', 'NO', NULL, NULL, NULL, NULL, 30, 'YES', '2026-02-20 14:25:58.301', NULL),
('33c46d56-011c-4c9b-8870-c5d8efa14e85'::uuid, 'EME_CHK_FORM', 'Regolarità formale e procedurale', '<p>Verifiche formali e procedurali sull’emendamento.</p>', 'NO', NULL, NULL, NULL, NULL, 10, 'YES', '2026-02-20 14:24:22.189', NULL),
('935f79db-7f10-4b48-988b-c1fe1ec74fbd'::uuid, 'EME_CHK_GRP_PARERE_FINALE', 'Parere finale sulla continuazione del Progetto', NULL, 'NO', NULL, NULL, NULL, NULL, 199, 'YES', '2026-03-10 14:10:19.792', NULL),
('21cbc379-c099-48e5-af93-3849bfd1950b'::uuid, 'EME_CHK_KA121_INTERIM_AMENDMENT', 'Verifica dati Proroga e Importo massimo della sovvenzione a seguito ridistribuzione dei fondi disponibili KA121', NULL, 'NO', NULL, NULL, NULL, NULL, 110, 'YES', '2026-03-11 16:00:38.290', NULL),
('0e97fb20-95d6-4f9d-978b-c836d10f9ab7'::uuid, 'EME_CHK_KA220', 'Verifica dati Ridistribuzione attività tra i partner e variazione importi relativi alle attività KA220', NULL, 'NO', NULL, NULL, NULL, NULL, 90, 'YES', '2026-03-11 15:09:03.211', NULL),
('48969747-29ae-4d77-8c31-22dbf0efce5b'::uuid, 'EME_CHK_MEMBRO_CONSORZIO', 'Verifica dati membri consorzio e partner', '<p>Verifiche su membri e partner del progetto.</p>', 'NO', NULL, NULL, NULL, NULL, 60, 'YES', '2026-03-11 14:22:01.764', NULL),
('317ca74c-7785-4cd3-806d-7fe60eb06aca'::uuid, 'EME_CHK_MODIFICHE_PROGETTO', 'Verifica dati modifiche al progetto', NULL, 'NO', NULL, NULL, NULL, NULL, 100, 'YES', '2026-03-11 15:26:57.937', NULL),
('37264eaf-7eb9-42e9-9d0b-7a850dd8724f'::uuid, 'EME_CHK_ORG', 'Dati progetto e organizzazione', '<p>Verifiche su beneficiari, partner, struttura progetto.</p>', 'NO', NULL, NULL, NULL, NULL, 40, 'YES', '2026-02-20 14:26:08.527', NULL),
('932739b8-9c67-48ed-bc08-0acd81fed8b7'::uuid, 'EME_CHK_PARTNER_CHANGE', 'Cambio composizione partenariato', '<p>Checklist istruttoria per emendamento relativo alla rinuncia o sostituzione di partner nel progetto KA210.</p>', 'NO', NULL, NULL, NULL, NULL, 60, 'YES', '2026-02-20 14:35:17.248', NULL),
('a43bc6e3-965a-42d6-9cc4-aca619824825'::uuid, 'EME_CHK_REFERENTI_ORGANIZZAZIONE', 'Dati referenti organizzazione', '<p>Verifiche su referenti organizzazione progetto.</p>', 'NO', NULL, NULL, NULL, NULL, 50, 'YES', '2026-03-11 10:43:58.812', NULL),
('7f0328ee-466e-4ae1-ba7f-0ad51f323dff'::uuid, 'EME_RV_CAMBIO_REFERENTI_ORGANIZZAZIONE', 'Cambio Referenti Organizzazione', '', 'YES', NULL, NULL, NULL, NULL, 20, 'YES', '2026-02-24 22:16:58.226', NULL),
('22697717-3770-4d36-b3ce-637b2c704e51'::uuid, 'EME_RV_KA121_INTERIM_AMENDMENT', 'KA121 Interim Amendment – Proroga e Importo massimo della sovvenzione ', NULL, 'NO', NULL, NULL, NULL, 'KA121', 80, 'YES', '2026-04-03 10:48:37.056', NULL),
('456e00fe-524b-44c5-a868-9a47d27b30ec'::uuid, 'EME_RV_CAMBIO_DATI_ORGANIZZAZIONE', 'Cambio Dati Organizzazione', '<p>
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
</p>', 'YES', NULL, NULL, NULL, NULL, 10, 'YES', '2026-02-24 22:16:58.226', NULL),
('d5460044-d6e6-4890-a689-adcd0f7a817c'::uuid, 'RIP_ACC_PRG_CHK_ER_PLAN_UPDATE', 'Erasmus Plan Update', NULL, 'NO', NULL, NULL, NULL, 'KA120', 20, 'YES', '2026-04-23 10:16:58.245', NULL),
('10f181d0-3da2-4066-a712-0ad52f2e1f15'::uuid, 'RIP_ACC_PRG_CHK_ESITO', 'Esito', NULL, 'NO', NULL, NULL, NULL, 'KA120', 50, 'YES', '2026-04-23 10:16:58.245', NULL),
('5e322bed-e9b7-4349-a18c-85457eebc98e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO', 'Giudizio', NULL, 'NO', NULL, NULL, NULL, 'KA120', 40, 'NO', '2026-04-23 10:16:58.245', NULL),
('6653deef-66bb-4f0e-bb43-33c1c0734a15'::uuid, 'RIP_ACC_PRG_CHK_NOTE', 'Note', NULL, 'NO', NULL, NULL, NULL, 'KA120', 30, 'YES', '2026-04-23 10:16:58.245', NULL),
('61e146c3-fe21-48a0-bcdf-4806ab87a982'::uuid, 'RIP_ACC_PRG_CHK_REGOLARITA_FORMALE', 'Regolarità formale', NULL, 'NO', NULL, NULL, NULL, 'KA120', 10, 'YES', '2026-04-23 10:16:58.245', NULL),
('b8a910eb-315f-49de-9aae-fb8f03ff4e04'::uuid, 'RIP_ACC_PRG_CHK_REPORT_ASSENTE', 'Report assente', '', 'NO', NULL, NULL, NULL, NULL, 10, 'YES', '2026-03-09 10:16:58.245', NULL),
('50789f0c-7e38-4cce-a0b8-e70cfaf27f0a'::uuid, 'RIP_CHK_FILES', 'Gruppo dedicato alla sezione file allegati al report', NULL, 'NO', NULL, NULL, NULL, NULL, 1, 'YES', '2026-03-09 10:16:58.245', NULL),
('1499a41c-96ce-4e05-8b37-716e697398c9'::uuid, 'RIP_PER_CHK_ESITO', 'Esito', NULL, 'NO', NULL, NULL, NULL, NULL, 60, 'YES', '2026-03-09 10:16:58.245', NULL),
('d95ef973-7e4f-4d44-a0c7-35943b63b33b'::uuid, 'RIP_PER_CHK_KA171_BUDGET', 'Budget', NULL, 'NO', NULL, NULL, 'HED', 'KA171', 30, 'YES', '2026-03-09 10:16:58.245', NULL),
('91d98149-ddfd-4292-91b3-91c6d2490f2c'::uuid, 'RIP_PER_CHK_KA171_HED_REGOLARITA_FORMALE', 'Regolarità formale', NULL, 'NO', NULL, NULL, 'HED', 'KA171', 10, 'YES', '2026-04-23 10:16:58.245', NULL),
('6f528851-fdbb-433a-9d22-c48cce927e1f'::uuid, 'RIP_PER_CHK_KA171_VERIFICA', 'Verifica', NULL, 'NO', NULL, NULL, 'HED', 'KA171', 20, 'YES', '2026-03-09 10:16:58.245', NULL),
('9fb5c3a7-4a64-4867-8fe5-3c69eb41a7d8'::uuid, 'RIP_PER_CHK_KA220_ADU_IMPL_PROGETTO', 'Implementazione del progetto', NULL, 'NO', NULL, NULL, 'ADU', 'KA220', 20, 'YES', '2026-03-09 10:16:58.245', NULL),
('7b29df6a-5311-4b10-9abb-9a66d0eccdbd'::uuid, 'RIP_PER_CHK_KA220_BUDGET', 'Budget', NULL, 'NO', NULL, NULL, NULL, 'KA220', 30, 'YES', '2026-03-09 10:16:58.245', NULL),
('29c36308-4ce8-4356-b0a9-0a9ceb931da4'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO', 'Giudizio', NULL, 'NO', NULL, NULL, NULL, 'KA220', 40, 'YES', '2026-03-09 10:16:58.245', NULL),
('3f93d8ea-ec8f-4bd4-ba19-07abb0ab83bb'::uuid, 'EME_CHK_KA210', 'Verifica dati Ridistribuzione attività tra i partner e variazione importi relativi alle attività KA210', NULL, 'NO', NULL, NULL, NULL, NULL, 80, 'YES', '2026-03-11 15:09:03.192', NULL),
('f423de10-56d6-42b2-aae7-f3c090544850'::uuid, 'EME_RV_CAMBIO_ENTE_ESTERNO_SUPPORTO', 'Cambio Organizzazione di Supporto', '', 'NO', NULL, NULL, NULL, NULL, 40, 'YES', '2026-02-24 22:16:58.226', NULL),
('ab132d4c-237b-49c2-897d-cfe1713f4672'::uuid, 'EME_RV_CAMBIO_MEMBRO_CONSORZIO', 'Cambio Membro Consorzio', '', 'NO', NULL, NULL, NULL, NULL, 30, 'YES', '2026-02-24 22:16:58.226', NULL),
('d1b7d493-4616-4d7f-b5ea-d6d86b056bbd'::uuid, 'EME_RV_KA220_VARIAZIONE_BUDGET', 'KA220 – Importi categorie di budget a seguito di richiesta variazione di attività o variazioni importi relativi ai work-package', '<p>Scaricare il file ripartizione budget accedendo a risorse utili del progetto, compilarlo ed allegarlo alla richiesta di variazione in fase di invio.</p>', 'NO', NULL, NULL, NULL, 'KA220', 60, 'YES', '2026-02-24 22:16:58.226', NULL),
('18e8a013-1c87-47a7-a77e-c67b2202f777'::uuid, 'EME_RV_MODIFICHE_PROGETTO', 'Modifiche al progetto', '<p>Si prega di verificare la durata massima per la tipologia di progetto nella guida al Programma, pena il respingimento della richiesta di variazione.</p>', 'NO', NULL, NULL, NULL, NULL, 70, 'YES', '2026-02-24 22:16:58.226', NULL),
('38c434a7-9613-4a9e-80b8-9ceba9068a8b'::uuid, 'EME_RV_KA210_RIDISTRIBUZIONE_ATTIVITA', 'KA210 – Ridistribuzione attività tra i partner e variazione importi relativi alle attività', '', 'NO', NULL, NULL, NULL, 'KA210', 50, 'YES', '2026-02-24 22:16:58.226', NULL),
('b8538b76-044f-4e06-b1cf-4998b74dd46b'::uuid, 'RIP_PER_CHK_KA220_HED_IMPL_PROGETTO', 'Implementazione del progetto', NULL, 'NO', NULL, NULL, 'HED', 'KA220', 20, 'YES', '2026-03-09 10:16:58.245', NULL),
('b30d73cb-3ff8-4536-8efd-0f95dd8dae4c'::uuid, 'RIP_PER_CHK_KA220_SCH_IMPL_PROGETTO', 'Implementazione del progetto', NULL, 'NO', NULL, NULL, 'SCH', 'KA220', 20, 'YES', '2026-03-09 10:16:58.245', NULL),
('3049c1fd-ff21-457d-8f9a-5ab1823c4814'::uuid, 'RIP_PER_CHK_NOTE', 'Note', NULL, 'NO', NULL, NULL, NULL, NULL, 30, 'YES', '2026-03-09 10:16:58.245', NULL),
('428a94f3-1131-4133-9514-b24af653bf31'::uuid, 'RIP_PER_CHK_REGOLARITA_FORMALE', 'Regolarità formale', '<p><strong>Verifiche di regolarità formale</strong></p>
  <p>La presente sezione raccoglie i controlli preliminari volti a verificare la completezza
  e la correttezza formale della documentazione trasmessa dal beneficiario.</p>
  <ul>
    <li>Presenza e correttezza degli allegati obbligatori</li>
    <li>Validità della firma digitale del Rappresentante Legale</li>
    <li>Coerenza dei dati anagrafici con i sistemi ufficiali (PMM / ORS)</li>
  </ul>
  <p><em>Nota:</em> la presenza di uno o più item con esito negativo può determinare
  l''avvio di una richiesta di integrazione.</p>', 'NO', NULL, NULL, NULL, 'KA220', 10, 'YES', '2026-03-09 10:16:58.245', NULL),
('e4dd7dd9-5a7b-4ee3-9e22-9a6658eb3f4d'::uuid, 'RIP_PER_CHK_REPORT_ASSENTE', 'Report assente', '', 'NO', NULL, NULL, NULL, NULL, 10, 'YES', '2026-03-09 10:16:58.245', NULL),
('8a4b1d17-b3ac-431d-9770-946ab69b1e7e'::uuid, 'RIP_PER_UPLOAD_FILE', 'Caricamento manuale file periodic report', NULL, 'NO', NULL, NULL, NULL, NULL, 70, 'YES', '2026-05-20 12:47:29.662', NULL),
('8568c10a-3e3f-4c39-b9d4-e98fcb45e2c0'::uuid, 'RIP_PRO_CHK_ESITO', 'Esito', NULL, 'NO', NULL, NULL, NULL, NULL, 50, 'YES', '2026-04-23 10:16:58.245', NULL),
('e6ff5ceb-8b54-41ed-947e-ffc23197d6ee'::uuid, 'RIP_PRO_CHK_GIUDIZIO', 'Giudizio', NULL, 'NO', NULL, NULL, NULL, NULL, 40, 'YES', '2026-04-23 10:16:58.245', NULL),
('4fd4e193-5378-4af6-905c-7e42f95d903f'::uuid, 'RIP_PRO_CHK_KA220_ADU_IMPL_PROGETTO', 'Implementazione del progetto', NULL, 'NO', NULL, NULL, 'ADU', 'KA220', 20, 'YES', '2026-04-23 10:16:58.245', NULL),
('5e0f4edd-6d2a-4000-9354-00f47aea9f59'::uuid, 'RIP_PRO_CHK_KA220_HED_IMPL_PROGETTO', 'Implementazione del progetto', NULL, 'NO', NULL, NULL, 'HED', 'KA220', 20, 'YES', '2026-04-23 10:16:58.245', NULL),
('256ef8d3-c4ac-45bc-b717-665976385a68'::uuid, 'RIP_PRO_CHK_KA220_SCH_IMPL_PROGETTO', 'Implementazione del progetto', NULL, 'NO', NULL, NULL, 'SCH', 'KA220', 20, 'YES', '2026-04-23 10:16:58.245', NULL),
('b439f47b-f009-41e5-8eb2-d26fd20ee7fa'::uuid, 'RIP_PRO_CHK_NOTE', 'Note', NULL, 'NO', NULL, NULL, NULL, NULL, 30, 'YES', '2026-03-09 10:16:58.245', NULL),
('aeb6f2d5-5c5d-4106-be6f-4e38f05871d6'::uuid, 'RIP_PRO_CHK_REGOLARITA_FORMALE', 'Regolarità formale', NULL, 'NO', NULL, NULL, NULL, NULL, 10, 'YES', '2026-04-23 10:16:58.245', NULL),
('6e9db05f-0d6b-442a-9bcd-ffb79ed7054b'::uuid, 'RIP_PRO_CHK_REPORT_ASSENTE', 'Report assente', '', 'NO', NULL, NULL, NULL, NULL, 10, 'YES', '2026-03-09 10:16:58.245', NULL);


-- TEST source: estrazioni_test/03_ops_chk_mtd_sezione.sql (95 INSERT)
DROP TABLE IF EXISTS pg_temp.cmp_ops_chk_mtd_sezione;
CREATE TEMP TABLE cmp_ops_chk_mtd_sezione (LIKE eplusop.ops_chk_mtd_sezione INCLUDING DEFAULTS) ON COMMIT PRESERVE ROWS;
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('dcd9ecf2-117d-430a-a64d-6d91b49bbfb9'::uuid, '0e97fb20-95d6-4f9d-978b-c836d10f9ab7'::uuid, 'EME_CHK_KA220', 'Verifica dati KA220', 10, 'YES', 'NO', 'YES', NULL, '2026-03-11 15:11:35.655', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('44c6d779-8fd8-4985-a531-523176ff1fbf'::uuid, '10f181d0-3da2-4066-a712-0ad52f2e1f15'::uuid, 'RIP_ACC_PRG_CHK_ESITO', 'Esito', 50, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('e09ab244-f882-4707-af6f-43f655772653'::uuid, '1499a41c-96ce-4e05-8b37-716e697398c9'::uuid, 'RIP_PER_CHK_ESITO', 'Esito', 60, 'YES', 'NO', 'NO', NULL, '2026-04-15 17:31:24.629', NULL, NULL, 'NO', 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, '18e8a013-1c87-47a7-a77e-c67b2202f777'::uuid, 'EME_RV_DATA_INIZIO', 'Cambio data inizio attività', 10, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.377', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, '18e8a013-1c87-47a7-a77e-c67b2202f777'::uuid, 'EME_RV_SOSPENSIONE_DURATA_PROGETTO', 'Sospensione Durata Progetto', 30, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.377', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, '18e8a013-1c87-47a7-a77e-c67b2202f777'::uuid, 'EME_RV_FORZA_MAGGIORE', 'Forza maggiore', 40, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.377', NULL, NULL, 'NO', '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'YES');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, '18e8a013-1c87-47a7-a77e-c67b2202f777'::uuid, 'EME_RV_EMENDAMENTO_UCRAINA', 'Emendamento Ucraina', 50, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.377', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, '18e8a013-1c87-47a7-a77e-c67b2202f777'::uuid, 'EME_RV_PROROGA_DURATA_PROGETTO', 'Proroga Durata Progetto', 80, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.377', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, '21cbc379-c099-48e5-af93-3849bfd1950b'::uuid, 'EME_CHK_KA121_INT_AMEND', 'Verifica dati KA121 Interim Amendment', 10, 'YES', 'NO', 'YES', NULL, '2026-03-11 16:01:41.166', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('fb81e64d-b1e0-4569-bc27-856612fa99d2'::uuid, '22697717-3770-4d36-b3ce-637b2c704e51'::uuid, 'EME_RV_KA121_INT_AMEND_PROROGA', 'Proroga', 10, 'YES', 'NO', 'YES', NULL, '2026-04-03 11:04:08.826', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('60650797-a202-401e-8357-96a2d1c80f97'::uuid, '22697717-3770-4d36-b3ce-637b2c704e51'::uuid, 'EME_RV_KA121_INT_RIDUZIONE_BUDGET', 'Richiesta Riduzione Budget Impact', 20, 'YES', 'NO', 'YES', NULL, '2026-04-03 11:04:08.805', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid, '22697717-3770-4d36-b3ce-637b2c704e51'::uuid, 'EME_RV_KA121_INT_AMEND_BUDGET', 'Richiesta Aumento Budget Impact', 30, 'YES', 'NO', 'YES', NULL, '2026-04-03 11:04:08.805', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('d6576b62-f7cf-499f-889b-e85b1730cfd3'::uuid, '22697717-3770-4d36-b3ce-637b2c704e51'::uuid, 'EME_RV_KA121_INT_EXP_ADD_GRANT_PROL', 'Explanation for prolongation and additional grant', 40, 'YES', 'NO', 'YES', NULL, '2026-04-03 11:04:08.826', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('328371c7-4171-4c05-bc2c-87f1384f3a55'::uuid, '22697717-3770-4d36-b3ce-637b2c704e51'::uuid, 'EME_RV_KA121_INT_AMEND_OTHER_REQ', 'Other Requests', 50, 'YES', 'NO', 'YES', NULL, '2026-04-03 11:04:08.841', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('d84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, '256ef8d3-c4ac-45bc-b717-665976385a68'::uuid, 'RIP_PRO_CHK_KA220_SCH_IMPL_PROGETTO', 'Implementazione del progetto', 20, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, '29c36308-4ce8-4356-b0a9-0a9ceb931da4'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO', 'Giudizio', 50, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO', 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('ac4426c4-4ada-43db-89fe-db1ace7b86f5'::uuid, '3049c1fd-ff21-457d-8f9a-5ab1823c4814'::uuid, 'RIP_PER_CHK_NOTE', 'Note', 30, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO', 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('7b8dadc0-115e-4360-b5b9-d9c2af5d8fb7'::uuid, '317ca74c-7785-4cd3-806d-7fe60eb06aca'::uuid, 'EME_CHK_CAMBIO_DATA', 'Verifica dati cambio data inizio attività', 10, 'YES', 'NO', 'YES', NULL, '2026-03-11 15:30:39.753', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('620ecf4b-b840-4b18-95d1-581419a0c7f0'::uuid, '317ca74c-7785-4cd3-806d-7fe60eb06aca'::uuid, 'EME_CHK_PROROGA_PROGETTO', 'Verifica dati proroga progetto', 20, 'YES', 'NO', 'YES', NULL, '2026-03-11 15:30:39.774', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('7a87e60c-b31e-4795-810f-ab18910e06a9'::uuid, '317ca74c-7785-4cd3-806d-7fe60eb06aca'::uuid, 'EME_CHK_SOSPENSIONE_PROGETTO', 'Verifica dati sospensione progetto', 30, 'YES', 'NO', 'YES', NULL, '2026-03-11 15:30:39.795', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('1456dfdd-11d9-40e4-9809-54f9db6583e7'::uuid, '317ca74c-7785-4cd3-806d-7fe60eb06aca'::uuid, 'EME_CHK_FORZA_MAGGIORE', 'Verifica dati causa di forza maggiore', 40, 'YES', 'NO', 'YES', NULL, '2026-03-11 15:30:39.810', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('8580d4b5-e3ba-44d6-9a7a-3bebc770b5e0'::uuid, '317ca74c-7785-4cd3-806d-7fe60eb06aca'::uuid, 'EME_CHK_EMENDAMENTO_UCRAINA', 'Verifica selezione progetto per Emendamento Ucraina', 50, 'YES', 'NO', 'YES', NULL, '2026-03-11 15:55:49.801', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('ab37f546-282d-4251-810a-a0128e53a156'::uuid, '3276469b-3e86-4d05-ad29-3cc91cf3e780'::uuid, 'EME_CHK_ORGANIZZAZIONE_USCENTE', 'Verifica dati organizzazione uscente', 10, 'YES', 'NO', 'YES', NULL, '2026-03-11 14:53:27.392', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('4c975136-e001-4256-b0ea-8294a7bd5d3f'::uuid, '3276469b-3e86-4d05-ad29-3cc91cf3e780'::uuid, 'EME_CHK_ORGANIZZAZIONE_SUBENTRANTE', 'Verifica dati organizzazione entrante', 20, 'YES', 'NO', 'YES', NULL, '2026-03-11 14:53:27.410', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('3bc091f8-7602-417d-9648-c7d1460b19e8'::uuid, '33c46d56-011c-4c9b-8870-c5d8efa14e85'::uuid, 'EME_CHK_FORM_COMPLETEZZA', 'Completezza formale richiesta', 10, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.150', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('0c40a956-272d-4be6-bf9d-49c5cac7e3b5'::uuid, '33c46d56-011c-4c9b-8870-c5d8efa14e85'::uuid, 'EME_CHK_FORM_FIRMA', 'Verifica firma digitale', 20, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.150', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('51351645-eafd-44e6-810a-a27541a851c6'::uuid, '33c46d56-011c-4c9b-8870-c5d8efa14e85'::uuid, 'EME_CHK_FORM_PROTOCOLLO', 'Verifica protocollazione', 30, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.150', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('a4307430-1b06-4ccb-8786-94e449bbab16'::uuid, '37264eaf-7eb9-42e9-9d0b-7a850dd8724f'::uuid, 'EME_CHK_VAR_DENOMINAZIONE', 'Variazione denominazione organizzazione', 10, 'YES', 'NO', 'YES', NULL, '2026-03-09 10:17:03.944', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('67e40bbb-224f-461e-be54-828153922afd'::uuid, '37264eaf-7eb9-42e9-9d0b-7a850dd8724f'::uuid, 'EME_CHK_DATI_PROGETTO', 'Coerenza dati progetto aggiornati', 10, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.197', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('30120099-1cec-4772-a71e-2c95d26dcd72'::uuid, '37264eaf-7eb9-42e9-9d0b-7a850dd8724f'::uuid, 'EME_CHK_CAMBIO_OID', 'Variazione OID Organizzazione', 20, 'YES', 'NO', 'YES', NULL, '2026-03-09 10:23:07.445', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('1fa6bf83-fddb-4336-bea4-cc8684fef747'::uuid, '37264eaf-7eb9-42e9-9d0b-7a850dd8724f'::uuid, 'EME_CHK_INDIRIZZO_SEDE', 'Variazione indirizzo sede legale', 30, 'YES', 'NO', 'YES', NULL, '2026-03-10 15:33:45.608', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, '37264eaf-7eb9-42e9-9d0b-7a850dd8724f'::uuid, 'EME_CHK_CAMBIO_ASSETTO', 'Variazione cambio assetto', 40, 'YES', 'NO', 'YES', NULL, '2026-03-10 15:58:52.271', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('eef53a64-6230-431d-a191-bd6c0e1a307c'::uuid, '37264eaf-7eb9-42e9-9d0b-7a850dd8724f'::uuid, 'EME_CHK_PEC', 'Variazione indirizzo PEC', 50, 'YES', 'NO', 'YES', NULL, '2026-03-10 16:04:47.930', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('7bf037d6-2c7a-4fc0-9fb5-0edee2c333c0'::uuid, '37264eaf-7eb9-42e9-9d0b-7a850dd8724f'::uuid, 'EME_CHK_IBAN', 'Variazione Iban/TU', 60, 'YES', 'NO', 'YES', NULL, '2026-03-10 16:16:34.302', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('6b3a49aa-8b78-4faa-b3f4-7dfe5a2b4e13'::uuid, '37264eaf-7eb9-42e9-9d0b-7a850dd8724f'::uuid, 'EME_CHK_CUP', 'Variazione CUP', 70, 'YES', 'NO', 'YES', NULL, '2026-03-10 16:22:56.694', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, '38c434a7-9613-4a9e-80b8-9ceba9068a8b'::uuid, 'EME_RV_KA210_MOTIVAZIONE', 'Motivazione conferma degli obiettivi previsti in candidatura', 10, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.348', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, '38c434a7-9613-4a9e-80b8-9ceba9068a8b'::uuid, 'EME_RV_KA210_ACCORDO', 'Accordo tra i partner', 20, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.348', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('b2e41fd7-6b6d-4663-b6e0-4977b33ecc8b'::uuid, '3f93d8ea-ec8f-4bd4-ba19-07abb0ab83bb'::uuid, 'EME_CHK_KA210', 'Verifica dati KA210', 10, 'YES', 'NO', 'YES', NULL, '2026-03-11 15:11:35.635', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, '428a94f3-1131-4133-9514-b24af653bf31'::uuid, 'RIP_PER_CHK_REGOLARITA_FORMALE', 'Regolarità formale', 10, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO', 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, '456e00fe-524b-44c5-a868-9a47d27b30ec'::uuid, 'EME_RV_DATI_ORG_DENOMINAZIONE', 'Cambio Denominazione', 10, 'YES', 'YES', 'YES', NULL, '2026-02-24 22:16:58.262', NULL, NULL, 'NO', '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, '456e00fe-524b-44c5-a868-9a47d27b30ec'::uuid, 'EME_RV_DATI_ORG_INDIRIZZO_SEDE', 'Cambio Indirizzo sede legale', 30, 'YES', 'YES', 'YES', NULL, '2026-02-24 22:16:58.262', NULL, NULL, 'NO', '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, '456e00fe-524b-44c5-a868-9a47d27b30ec'::uuid, 'EME_RV_DATI_ORG_ASSETTO_CF', 'Cambio Assetto (accorpamenti)', 40, 'YES', 'YES', 'YES', NULL, '2026-02-24 22:16:58.262', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, '456e00fe-524b-44c5-a868-9a47d27b30ec'::uuid, 'EME_RV_DATI_ORG_PEC', 'Cambio indirizzo PEC', 50, 'YES', 'YES', 'YES', NULL, '2026-02-24 22:16:58.262', NULL, NULL, 'NO', '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, '456e00fe-524b-44c5-a868-9a47d27b30ec'::uuid, 'EME_RV_DATI_ORG_IBAN', 'Cambio coordinate bancarie', 60, 'YES', 'YES', 'YES', NULL, '2026-02-24 22:16:58.262', NULL, NULL, 'NO', '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, '456e00fe-524b-44c5-a868-9a47d27b30ec'::uuid, 'EME_RV_DATI_ORG_CUP', 'Cambio CUP progetto', 70, 'YES', 'YES', 'YES', NULL, '2026-02-24 22:16:58.262', NULL, NULL, 'NO', '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('7654523b-676f-415e-8608-4992a5362f3c'::uuid, '48969747-29ae-4d77-8c31-22dbf0efce5b'::uuid, 'EME_CHK_PARTNER_USCENTE_CONSORZIO', 'Verifica dati partner uscente', 10, 'YES', 'NO', 'YES', NULL, '2026-03-11 14:25:28.154', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, '48969747-29ae-4d77-8c31-22dbf0efce5b'::uuid, 'EME_CHK_PARTNER_ENTRANTE_CONSORZIO', 'Verifica dati partner entrante', 20, 'YES', 'NO', 'YES', NULL, '2026-03-11 14:37:39.487', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, '4fd4e193-5378-4af6-905c-7e42f95d903f'::uuid, 'RIP_PRO_CHK_KA220_ADU_IMPL_PROGETTO', 'Implementazione del progetto', 20, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('476ff931-db24-430c-80b1-81357652802c'::uuid, '50789f0c-7e38-4cce-a0b8-e70cfaf27f0a'::uuid, 'RIP_CHK_FILE_ALLEGATI', 'File Allegati generici', 0, 'YES', 'NO', 'NO', NULL, '2026-05-11 12:30:21.400', NULL, NULL, 'NO', NULL, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, '5e0f4edd-6d2a-4000-9354-00f47aea9f59'::uuid, 'RIP_PRO_CHK_KA220_HED_IMPL_PROGETTO', 'Implementazione del progetto', 20, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('46afad09-629b-4d05-806a-a804124af40e'::uuid, '5e322bed-e9b7-4349-a18c-85457eebc98e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO', 'Giudizio', 40, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, '61e146c3-fe21-48a0-bcdf-4806ab87a982'::uuid, 'RIP_ACC_PRG_CHK_REGOLARITA_FORMALE', 'Regolarità formale', 10, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('4516e7a8-362a-4d7c-9a0f-824a37656a0f'::uuid, '6653deef-66bb-4f0e-bb43-33c1c0734a15'::uuid, 'RIP_ACC_PRG_CHK_NOTE', 'Note', 30, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('a4908423-68fd-4952-be53-864648278a81'::uuid, '6e9db05f-0d6b-442a-9bcd-ffb79ed7054b'::uuid, 'RIP_PRO_CHK_REPORT_ASSENTE', 'Report assente', 10, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '5f1474c6-a9ca-4c79-882b-d894400437b2'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('946aae2e-deba-4be3-95c7-9344defef242'::uuid, '6f528851-fdbb-433a-9d22-c48cce927e1f'::uuid, 'RIP_PER_CHK_KA171_VERIFICA', 'Verifica', 30, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO', 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('d2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, '7b29df6a-5311-4b10-9abb-9a66d0eccdbd'::uuid, 'RIP_PER_CHK_KA220_BUDGET', 'Budget', 40, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO', 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, '7f0328ee-466e-4ae1-ba7f-0ad51f323dff'::uuid, 'EME_RV_REFERENTE_RL', 'Cambio Rappresentante Legale', 10, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.295', NULL, NULL, 'NO', '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, '7f0328ee-466e-4ae1-ba7f-0ad51f323dff'::uuid, 'EME_RV_REFERENTE_PC', 'Cambio persona di contatto', 20, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.295', NULL, NULL, 'NO', '2da82202-d59b-4bcf-84d4-7a78f5f57a64'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, '7f0328ee-466e-4ae1-ba7f-0ad51f323dff'::uuid, 'EME_RV_REFERENTE_OLS', 'Cambio referente OLS (KA1)', 30, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.295', NULL, NULL, 'NO', '2da82202-d59b-4bcf-84d4-7a78f5f57a64'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('98b85833-a03b-45c6-885e-6ccd1ec89e70'::uuid, '8568c10a-3e3f-4c39-b9d4-e98fcb45e2c0'::uuid, 'RIP_PRO_CHK_ESITO', 'Esito', 50, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('2a291c1f-f926-474e-ac4e-cdc7bafd428c'::uuid, '8a4b1d17-b3ac-431d-9770-946ab69b1e7e'::uuid, 'RIP_PER_CHK_FILE_REPORT', 'File Report', 0, 'YES', 'NO', 'NO', NULL, '2026-05-11 12:30:21.400', NULL, NULL, 'NO', NULL, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, '91d98149-ddfd-4292-91b3-91c6d2490f2c'::uuid, 'RIP_PER_CHK_KA171_HED_REGOLARITA_FORMALE', 'Regolarità formale', 10, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('57ffbdb1-b942-44d7-9521-e88cecf42a2a'::uuid, '932739b8-9c67-48ed-bc08-0acd81fed8b7'::uuid, 'EME_CHK_TIPO_RICHIESTA', 'Tipologia richiesta coordinatore', 10, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.211', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('ca6207e7-bd87-43be-a7b2-750781ed0c90'::uuid, '932739b8-9c67-48ed-bc08-0acd81fed8b7'::uuid, 'EME_CHK_PARTNER_USCENTE', 'Verifica partner uscente', 20, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.211', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('64865367-2bec-47d1-a3b7-3e78752970bc'::uuid, '932739b8-9c67-48ed-bc08-0acd81fed8b7'::uuid, 'EME_CHK_COMUNICAZIONE_COORD', 'Verifica comunicazione coordinatore', 30, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.211', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('80ad86fc-8de8-4d39-a215-d4b2d50974bf'::uuid, '932739b8-9c67-48ed-bc08-0acd81fed8b7'::uuid, 'EME_CHK_PARTNER_SUBENTRANTE', 'Verifica partner entrante', 40, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.211', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('9644b1f2-718f-4dcc-885e-c9932ecb4970'::uuid, '932739b8-9c67-48ed-bc08-0acd81fed8b7'::uuid, 'EME_CHK_MANDATE', 'Verifica mandate e dichiarazioni', 50, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.211', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('23cf2c6a-328c-4646-a364-9d523866786d'::uuid, '935f79db-7f10-4b48-988b-c1fe1ec74fbd'::uuid, 'EME_CHK_SEZ_PARERE_FINALE', 'Parere finale', 99, 'YES', 'NO', 'YES', NULL, '2026-03-10 14:11:07.076', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, '9fb5c3a7-4a64-4867-8fe5-3c69eb41a7d8'::uuid, 'RIP_PER_CHK_KA220_ADU_IMPL_PROGETTO', 'Implementazione del progetto', 20, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO', 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('8a3cb782-96ec-4776-a393-e49af9799416'::uuid, 'a43bc6e3-965a-42d6-9cc4-aca619824825'::uuid, 'EME_CHK_RAPPRESENTANTE_LEGALE', 'Verifica dati rappresentante legale ', 10, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:59.197', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('3182be25-0eb2-4eaf-8e67-acba9a952d60'::uuid, 'a43bc6e3-965a-42d6-9cc4-aca619824825'::uuid, 'EME_CHK_PERSONA_DI_CONTATTO', 'Verifica dati persona di contatto', 20, 'YES', 'NO', 'YES', NULL, '2026-03-11 11:18:45.729', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('1974bf0b-58d9-4f28-9489-8e861480a866'::uuid, 'a43bc6e3-965a-42d6-9cc4-aca619824825'::uuid, 'EME_CHK_OLS_KA1', 'Verifica dati persona di contatto OLS (KA1)', 30, 'YES', 'NO', 'YES', NULL, '2026-03-11 11:18:45.749', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'ab132d4c-237b-49c2-897d-cfe1713f4672'::uuid, 'EME_RV_PARTNER_USCENTE', 'Partner uscente', 10, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.313', NULL, NULL, 'YES', '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'YES');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'ab132d4c-237b-49c2-897d-cfe1713f4672'::uuid, 'EME_RV_PARTNER_ENTRANTE', 'Partner entrante', 40, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.313', NULL, NULL, 'YES', '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'YES');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'aeb6f2d5-5c5d-4106-be6f-4e38f05871d6'::uuid, 'RIP_PRO_CHK_REGOLARITA_FORMALE', 'Regolarità formale', 10, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('a57b0dcf-2a38-4e07-ab39-89d1b9580975'::uuid, 'afc03d09-56d0-43fd-9ba4-9e180732aabe'::uuid, 'EME_CHK_ELEGGIBILITA_BUDGET', 'Eleggibilità e coerenza variazione budget', 10, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.182', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('55c7feac-0433-4e7f-bd68-65c5a29fc212'::uuid, 'afc03d09-56d0-43fd-9ba4-9e180732aabe'::uuid, 'EME_CHK_IMPATTO_FINANZIARIO', 'Valutazione impatto finanziario complessivo', 20, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.182', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'b30d73cb-3ff8-4536-8efd-0f95dd8dae4c'::uuid, 'RIP_PER_CHK_KA220_SCH_IMPL_PROGETTO', 'Implementazione del progetto', 20, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO', 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('4c6533d3-5b43-4d2e-8882-05fb95899e66'::uuid, 'b439f47b-f009-41e5-8eb2-d26fd20ee7fa'::uuid, 'RIP_PRO_CHK_NOTE', 'Note', 30, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO', '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'b8538b76-044f-4e06-b1cf-4998b74dd46b'::uuid, 'RIP_PER_CHK_KA220_HED_IMPL_PROGETTO', 'Implementazione del progetto', 20, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO', 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('a6163e15-b30c-4da7-a670-c113d163ea08'::uuid, 'b8a910eb-315f-49de-9aae-fb8f03ff4e04'::uuid, 'RIP_ACC_PRG_CHK_REPORT_ASSENTE', 'Report assente', 10, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', 'b87d8ec8-0523-4381-80ae-892a5bf766ca'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('a30ce0e2-1b74-4e8f-a76d-e32cc24193a2'::uuid, 'bffd11f5-5a0e-474e-a1f9-4dd02a7473e9'::uuid, 'EME_CHK_CRITICITA', 'Segnalazione criticità istruttorie', 10, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.224', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('9be25044-014d-4de4-941b-24e30641136b'::uuid, 'bffd11f5-5a0e-474e-a1f9-4dd02a7473e9'::uuid, 'EME_CHK_PARERE_FINALE', 'Parere finale istruttorio', 20, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.224', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('6d89bb3d-52b4-4a41-9652-0ad5c87d3ec1'::uuid, 'c8ae447f-4ee4-4bb0-95ed-f233144efefa'::uuid, 'EME_CHK_ALLEGATI_COMPLETEZZA', 'Completezza allegati richiesti', 10, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.165', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('beb7fdc9-bd4d-4d9a-a27d-e4ba676a0fd3'::uuid, 'c8ae447f-4ee4-4bb0-95ed-f233144efefa'::uuid, 'EME_CHK_ALLEGATI_CONFORMITA', 'Conformità tipo documento e contenuto', 20, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.165', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('72a7a99c-6a7b-43e7-a111-7a40ba72b71f'::uuid, 'c8ae447f-4ee4-4bb0-95ed-f233144efefa'::uuid, 'EME_CHK_ALLEGATI_FIRMA', 'Verifica firma digitale allegati', 30, 'YES', 'NO', 'NO', NULL, '2026-02-24 22:16:59.165', NULL, NULL, 'NO', '2f9c03c3-5744-4eb8-bd32-63a4164ed3be'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, 'd1b7d493-4616-4d7f-b5ea-d6d86b056bbd'::uuid, 'EME_RV_KA220_MOTIVAZIONE', 'Motivazione conferma degli obiettivi previsti in candidatura', 10, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.362', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, 'd1b7d493-4616-4d7f-b5ea-d6d86b056bbd'::uuid, 'EME_RV_KA220_ACCORDO', 'Accordo tra i partner', 20, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.362', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, 'd1b7d493-4616-4d7f-b5ea-d6d86b056bbd'::uuid, 'EME_RV_KA220_RIP_BUDGET', 'Ripartizione budget tra work-package', 30, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.362', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('8ba27001-50db-439e-9acb-ba26d7d4bf77'::uuid, 'd5460044-d6e6-4890-a689-adcd0f7a817c'::uuid, 'RIP_ACC_PRG_CHK_ER_PLAN_UPDATE', 'Erasmus Plan Update', 20, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'd95ef973-7e4f-4d44-a0c7-35943b63b33b'::uuid, 'RIP_PER_CHK_KA171_BUDGET', 'Budget', 30, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO', 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('f8d1ac50-cae0-4f61-b0ad-352fdd89ba43'::uuid, 'e4dd7dd9-5a7b-4ee3-9e22-9a6658eb3f4d'::uuid, 'RIP_PER_CHK_REPORT_ASSENTE', 'Report assente', 10, 'YES', 'NO', 'NO', NULL, '2026-03-09 15:56:59.224', NULL, NULL, 'NO', '02634f69-d27f-4686-a874-d4bd016eab28'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'e6ff5ceb-8b54-41ed-947e-ffc23197d6ee'::uuid, 'RIP_PRO_CHK_GIUDIZIO', 'Giudizio', 40, 'YES', 'NO', 'NO', NULL, '2026-04-23 15:56:59.224', NULL, NULL, 'NO', '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('d27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, 'f423de10-56d6-42b2-aae7-f3c090544850'::uuid, 'EME_RV_ENTE_USCENTE', 'Organizzazione uscente', 10, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.333', NULL, NULL, 'YES', '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'YES');
INSERT INTO cmp_ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, 'f423de10-56d6-42b2-aae7-f3c090544850'::uuid, 'EME_RV_ENTE_ENTRANTE', 'Organizzazione entrante', 40, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.333', NULL, NULL, 'YES', '21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, 'YES');

-- TEST source: estrazioni_test/04_ops_chk_mtd_campo.sql (404 INSERT)
DROP TABLE IF EXISTS pg_temp.cmp_ops_chk_mtd_campo;
CREATE TEMP TABLE cmp_ops_chk_mtd_campo (LIKE eplusop.ops_chk_mtd_campo INCLUDING DEFAULTS) ON COMMIT PRESERVE ROWS;
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('444812fe-af38-41ee-89c1-6ec73e6b5e84'::uuid, '1fa6bf83-fddb-4336-bea4-cc8684fef747'::uuid, 'EME_CHK_IS_NUOVO_INDIRIZZO', 'È riportato il nuovo indirizzo completo', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 15:36:42.649', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('a6637a82-d83a-4603-ab94-066eb14ae775'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, 'EME_RV_REF_POSIZIONE', 'Posizione', NULL, 'TEXT', 'NO', 90, NULL, 'SELECT eoi.position FROM eplusop.eu_organisation_individual eoi WHERE eoi.project_code = ''{project_code}'' AND eoi.organisation_id = (SELECT veop.organisation_id FROM eplusop.vw_eu_organisation_project veop WHERE veop.oid = ''{oid}'' AND veop.project_code = ''{project_code}'' LIMIT 1) AND (eoi.is_primary_contact_person = ''Y'' OR eoi.erasmus_coordinator_code IS NOT NULL) AND (eoi.is_deleted IS NULL OR eoi.is_deleted = 0) LIMIT 1', NULL, NULL, NULL, 'YES', '2026-02-18 10:47:31.708', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('3001c25f-606b-4290-bd4c-e319184c34ba'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_ALLEGATO', 'È presente un allegato valido (per organizzazioni non pubbliche)', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.174', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('32b80db6-1daa-4243-bb22-3c5d15245d12'::uuid, '620ecf4b-b840-4b18-95d1-581419a0c7f0'::uuid, 'EME_CHK_MOD_DATA_FINE', 'La nuova data di fine progetto rientra nella data limite prevista dal calendario europeo', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:39:47.062', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('512906f1-c71d-4757-8d01-f5b627bbebd0'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, 'EME_RV_CDO_CIS_VIA', 'Indirizzo', NULL, 'TEXT', 'YES', 50, NULL, 'SELECT veop.street FROM eplusop.vw_eu_organisation_project AS veop WHERE veop.oid = ''{oid}'' and veop.project_code = ''{project_code}'' and veop.role_code = ''APP'' AND veop.country_code in (''IT'', ''SM'')', NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.829', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('0d230580-5f70-4a9f-8062-02b14ad25daf'::uuid, '1456dfdd-11d9-40e4-9809-54f9db6583e7'::uuid, 'EME_CHK_FM_MOTIVAZIONE_FORZA_MAGGIORE', 'È riportata una motivazione valida', NULL, 'BOOLEAN', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:46:07.937', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('536816be-9a93-4868-87e1-b01f71557b02'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'EME_RV_CMC_PU_DENOMINAZIONE', 'Denominazione Partner uscente', NULL, 'SELECT_QUERY', 'YES', 10, 'SELECT distinct veop.legal_name as label, veop.legal_name as value FROM eplusop.vw_eu_organisation_project AS veop where veop.role_code in (''APP'', ''PA'', ''CONSORTIA'') and veop.project_code = ''{project_code}''', 'SELECT STRING_AGG(DISTINCT ''['' || veop.legal_name || '']'', '', '') AS legal_names FROM eplusop.vw_eu_organisation_project veop WHERE veop.role_code IN (''APP'', ''PA'', ''CONSORTIA'') AND veop.project_code = ''{project_code}'';', NULL, NULL, NULL, 'YES', '2026-01-27 12:17:31.967', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('23ed0013-b684-41b0-b4ec-79ed9891d508'::uuid, 'ab37f546-282d-4251-810a-a0128e53a156'::uuid, 'EME_CHK_EU_DATI', 'I dati dell’organizzazione uscente risultano validi', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:55:12.443', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('569e45ce-d54c-4c68-aec4-a5298638f7ba'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, 'EME_RV_REF_COGNOME', 'Cognome', NULL, 'TEXT', 'YES', 30, NULL, 'SELECT eoi.last_name FROM eplusop.eu_organisation_individual eoi WHERE eoi.project_code = ''{project_code}'' AND eoi.organisation_id = (SELECT veop.organisation_id FROM eplusop.vw_eu_organisation_project veop WHERE veop.oid = ''{oid}'' AND veop.project_code = ''{project_code}'' LIMIT 1) AND (eoi.is_primary_contact_person = ''Y'' OR eoi.erasmus_coordinator_code IS NOT NULL) AND (eoi.is_deleted IS NULL OR eoi.is_deleted = 0) LIMIT 1', NULL, NULL, NULL, 'YES', '2026-02-18 10:47:31.605', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('5b55b3fb-fca0-4fab-9d70-a34d20ea1185'::uuid, '7654523b-676f-415e-8608-4992a5362f3c'::uuid, 'EME_CHK_CA_DATA_RINUNCIA', 'È riportata la data della rinuncia', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:32:43.742', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('ca68112d-dce2-43f4-8662-944d3cb9832b'::uuid, '4516e7a8-362a-4d7c-9a0f-824a37656a0f'::uuid, 'RIP_ACC_PRG_CHK_NOTE_RICHIESTA_INTEGRAZIONE', 'Note da allegare alla richiesta integrazione', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('f95a8d15-b7e6-443c-b9d5-3ca2557d2ae4'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_DESC_ELEM_POSITIVI', 'Descrizione elementi particolarmente positivi', NULL, 'HIDDEN_TEXT', 'NO', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('4ad86b16-d793-451a-ac9c-b184df924157'::uuid, '98b85833-a03b-45c6-885e-6ccd1ec89e70'::uuid, 'RIP_PRO_CHK_ESITO_NOTE_INTERNE', 'Note interne', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:33:49.291', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('a73db055-58b9-4dbd-8723-5fb6af69558b'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 81, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('fa5cedb2-270d-40d3-b083-860b9e47fb9d'::uuid, '7bf037d6-2c7a-4fc0-9fb5-0edee2c333c0'::uuid, 'EME_CHK_IBAN_ORS', 'L’IBAN risulta valido', NULL, 'BOOLEAN', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:18:01.457', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('0af21939-33ca-49bc-a6fc-2d0b1a702f01'::uuid, '4c6533d3-5b43-4d2e-8882-05fb95899e66'::uuid, 'RIP_PRO_CHK_NOTE_CHECKLIST', 'Note da allegare alla checklist', NULL, 'TEXT', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('6c653f26-58ed-4924-a2c2-a909b798daa7'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_COMPONENTI_PARTENARIATO', 'È verificato il rispetto del numero minimo di componenti del partenariato', NULL, 'BOOLEAN', 'NO', 80, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:44:59.307', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('2915b302-4ff4-4ced-872c-eef2268dd36a'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_ASSETTO_ORS', 'I dati risultano coerenti con il sistema ORS', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.194', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('37f8b20a-d23b-48a6-80d7-9d7ad51c12b5'::uuid, 'b2e41fd7-6b6d-4663-b6e0-4977b33ecc8b'::uuid, 'EME_CHK_KA210_ALLEGATO', 'È incluso l’allegato di ripartizione', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:14:08.813', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('a1b2c3d4-5e6f-7a8b-9c0d-1e2f3a4b5c6d'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_RAGIONE_SOCIALE_VALIDA', 'Ragione Sociale valida', NULL, 'BOOLEAN', 'NO', 36, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.200', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('225b2284-21d9-4dd3-ba24-71733e102835'::uuid, '4516e7a8-362a-4d7c-9a0f-824a37656a0f'::uuid, 'RIP_ACC_PRG_CHK_NOTE_CHECKLIST', 'Note da allegare alla checklist', NULL, 'TEXT', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-05-20 12:23:31.007', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('f1a2b3c4-5d6e-7f8a-9b0c-1d2e3f4a5b7d'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_CF_VALIDO', 'Codice Fiscale valido', NULL, 'BOOLEAN', 'NO', 35, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.199', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c3d4e5f6-7a8b-9c0d-1e2f-3a4b5c6d7e8f'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_IBAN_COMMERCIALE_VALIDO', 'Codice IBAN commerciale valido', NULL, 'BOOLEAN', 'NO', 45, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.202', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('2f137740-522a-4dba-a92d-930422e923a8'::uuid, '7654523b-676f-415e-8608-4992a5362f3c'::uuid, 'EME_CHK_CA_INDICAZIONE_PARTNER', 'Sono indicati i partner rinunciatari (Paese, OID)', NULL, 'BOOLEAN', 'NO', 70, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:32:43.795', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('46d36921-ad0a-42e2-8532-5408a9b87789'::uuid, '1fa6bf83-fddb-4336-bea4-cc8684fef747'::uuid, 'EME_CHK_IS_VALIDITA_INDIRIZZO', 'L’indirizzo risulta valido', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 15:36:42.682', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff0a'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CIS_CITTA', 'Città', NULL, 'TEXT', 'YES', 160, NULL, 'SELECT veop.city FROM eplusop.vw_eu_organisation_project AS veop WHERE veop.oid = ''{oid}'' and veop.project_code = ''{project_code}'' and veop.role_code = ''APP'' AND veop.country_code in (''IT'', ''SM'')', NULL, NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('b2c3d4e5-6f7a-8b9c-0d1e-2f3a4b5c6d7e'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_NATURA_GIURIDICA_VALIDA', 'Natura Giuridica valida', NULL, 'BOOLEAN', 'NO', 37, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.201', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('2b0bcff4-cd87-4448-8a20-f164d31934e6'::uuid, '8580d4b5-e3ba-44d6-9a7a-3bebc770b5e0'::uuid, 'EME_CHK_EU_PRESA_VISIONE', 'La variazione è stata visionata', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:56:51.164', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('2f18e353-78c3-4559-aa9b-ccfd893c49ab'::uuid, '6b3a49aa-8b78-4faa-b3f4-7dfe5a2b4e13'::uuid, 'EME_CHK_CUP_ORS', 'Il CUP risulta valido', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:24:40.033', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('a1b2c3d4-e5f6-7890-abcd-ef1234567890'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_MAIL_PC', 'Mail Persona di Contatto', NULL, 'TEXT', 'YES', 100, NULL, NULL, NULL, '^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$', 'Inserisci un indirizzo email valido', 'YES', '2026-01-27 11:53:34.700', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('7d9f3798-1116-4609-bc54-da52d4c1ac12'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_BUDGET', 'È indicato il budget assegnato', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:44:29.935', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('afd5bc9f-f51a-4a63-ac3d-4af875fc2194'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_DATI_COMPLETI', 'La richiesta è completa di tutti i dati dell’organizzazione', NULL, 'BOOLEAN', 'YES', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:44:29.916', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('55f32625-fe78-4747-9e20-22f0a234dad3'::uuid, 'eef53a64-6230-431d-a191-bd6c0e1a307c'::uuid, 'EME_CHK_PEC_ORS_PEC', 'I dati risultano coerenti con il sistema ORS', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:07:08.663', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('00ff8bf4-ceb9-4037-98a1-afe2858000da'::uuid, '7b8dadc0-115e-4360-b5b9-d9c2af5d8fb7'::uuid, 'EME_CHK_MOD_OBIETTIVI', 'Gli obiettivi del progetto risultano mantenuti o migliorati', NULL, 'BOOLEAN', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:33:50.464', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('f6a7b8c9-0d1e-2f3a-4b5c-6d7e8f9a0b1c'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_IBAN_TU_VALIDO', 'Codice IBAN TU valido', NULL, 'BOOLEAN', 'NO', 48, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.205', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('63153a3d-70dd-4854-b53c-5ca0cb7f636f'::uuid, '620ecf4b-b840-4b18-95d1-581419a0c7f0'::uuid, 'EME_CHK_MOD_MOTIVAZIONE', ' La motivazione risulta valida', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:39:47.079', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff06'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CCB_ISTITUTO_BANCARIO', 'Istituto Bancario', NULL, 'HIDDEN_TEXT', 'NO', 120, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('ade6a48f-3e1f-4912-b7cc-faa547db553f'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, 'EME_RV_OLS_COGNOME', 'Cognome', NULL, 'TEXT', 'YES', 30, NULL, 'SELECT eoi.last_name FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-02-18 10:56:20.355', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('caadce6c-5c16-45a4-97ad-bfe788ff3d24'::uuid, 'ca6207e7-bd87-43be-a7b2-750781ed0c90'::uuid, 'EME_CHK_PU_DATA_RINUNCIA', 'Data di rinuncia', NULL, 'DATE', 'YES', 60, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('a7b8c9d0-1e2f-3a4b-5c6d-7e8f9a0b1c2d'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_DENOMINAZIONE_INDIRIZZO_VALIDA', 'Denominazione Indirizzo valida', NULL, 'BOOLEAN', 'NO', 49, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.206', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('2d313b2c-ffb9-4d9c-9c2d-ec21e96ddc35'::uuid, 'eef53a64-6230-431d-a191-bd6c0e1a307c'::uuid, 'EME_CHK_PEC_NUOVA_PEC', 'È riportato il nuovo indirizzo PEC', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:07:08.628', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('023fafcb-429e-4ef3-bc13-12617b05eec4'::uuid, 'ca6207e7-bd87-43be-a7b2-750781ed0c90'::uuid, 'EME_CHK_PU_FL_PARTNER_ESISTENTE', 'Partner uscente presente nell’accordo originario', NULL, 'BOOLEAN', 'YES', 65, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('67e0ecca-aada-4dda-8c05-9afbee9ccbc5'::uuid, '57ffbdb1-b942-44d7-9521-e88cecf42a2a'::uuid, 'EME_CHK_RIN_FL_SOSTITUZIONE', 'Sostituzione con un nuovo partner', NULL, 'BOOLEAN', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('9a1b2c3d-4e5f-6789-0abc-def123456789'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'EME_RV_CMC_PU_ACCORDO', 'Accordo tra i partner', NULL, 'TEXT', 'YES', 70, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-16 17:38:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('8270a389-954d-4a8f-b748-5222064a7e43'::uuid, 'dcd9ecf2-117d-430a-a64d-6d91b49bbfb9'::uuid, 'EME_CHK_KA220_MOTIVAZIONE', 'È riportata una motivazione valida', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:18:34.547', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('82c7e5ef-1ab7-4981-badc-f6f59608304d'::uuid, '4c975136-e001-4256-b0ea-8294a7bd5d3f'::uuid, 'EME_CHK_SUB_DATI_VALIDI', 'I dati dell’organizzazione entrante risultano validi (denominazione, città, OID)', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:59:05.342', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d33b9bc1-b1bd-400d-b9eb-b7028bfeb4ae'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_DATA_RICHIESTA', 'È riportata la data della richiesta', NULL, 'BOOLEAN', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:44:29.878', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('ebdb6a9e-5a14-43ee-9de5-df45cc43287e'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_BUDGET_ASSEGNATO', 'Il budget del partner uscente è assegnato al nuovo partner', NULL, 'BOOLEAN', 'YES', 90, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:44:59.325', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('9288edd0-7892-4831-8572-15bd5290dff5'::uuid, '7a87e60c-b31e-4795-810f-ab18910e06a9'::uuid, 'EME_CHK_SOS_DATA_RIPRESA', 'La data di ripresa attività rientra nel periodo previsto dal calendario europeo', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:43:40.027', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('a42b9408-ab2a-4cf1-8075-d7d3c939dd40'::uuid, '1fa6bf83-fddb-4336-bea4-cc8684fef747'::uuid, 'EME_CHK_IS_ORS_INDIRIZZO', 'I dati risultano coerenti tra sistema MyErasmus e sistema ORS', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 15:36:42.700', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('fdc08645-6ac4-4733-aae7-842056392290'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_BUDGET_RIDISTRIBUITO', 'Il budget del partner uscente è ridistribuito tra i partner rimanenti', NULL, 'BOOLEAN', 'YES', 100, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:44:59.342', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('229a4664-a37f-4aa4-a87e-837120bdb737'::uuid, 'ca6207e7-bd87-43be-a7b2-750781ed0c90'::uuid, 'EME_CHK_PU_OID_PARTNER_USCENTE', 'OID partner uscente', NULL, 'TEXT', 'YES', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('255971f8-4f93-44fc-8b57-03667157ce49'::uuid, '8a3cb782-96ec-4776-a393-e49af9799416'::uuid, 'EME_CHK_RL_DOCUMENTI', 'È allegato il documento di nomina (decreto o verbale)', NULL, 'BOOLEAN', 'NO', 60, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 10:49:32.730', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('af33754f-64ae-4ea3-afc9-a23caa422e32'::uuid, '7bf037d6-2c7a-4fc0-9fb5-0edee2c333c0'::uuid, 'EME_CHK_IBAN_NUOVO_IBAN', 'È riportato il nuovo IBAN commerciale o IBAN TU', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:18:01.441', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d4e5f6a7-8b9c-0d1e-2f3a-4b5c6d7e8f9a'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_ISTITUTO_BANCARIO_VALIDO', 'Istituto Bancario valido', NULL, 'BOOLEAN', 'NO', 46, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.203', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e5f6a7b8-9c0d-1e2f-3a4b-5c6d7e8f9a0b'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_INTESTATARIO_CONTO_VALIDO', 'c/c dell''Organizzazione – Intestatario del conto valido', NULL, 'BOOLEAN', 'NO', 47, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.204', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('37677353-e6a9-4172-8a3b-ed31f2ae47ac'::uuid, '7b8dadc0-115e-4360-b5b9-d9c2af5d8fb7'::uuid, 'EME_CHK_MOD_DATA_INIZIO', 'La nuova data di inizio progetto rientra nel periodo previsto dal calendario europeo', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:33:50.427', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('3f1a97b4-7b1e-487e-974e-f5eed1b8fb3e'::uuid, '8a3cb782-96ec-4776-a393-e49af9799416'::uuid, 'EME_CHK_RL_DATA_SERVIZIO', 'È riportata la nuova data di presa di servizio', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 10:49:32.694', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('498494fe-a5a6-4bcc-be95-3913c346c783'::uuid, '30120099-1cec-4772-a71e-2c95d26dcd72'::uuid, 'EME_CHK_OID_NUOVO_OID_PRESENTE', 'È riportato il nuovo OID', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 10:24:10.541', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('8216e095-b329-416d-9b65-685441d8b037'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_MOTIVAZIONE', 'Motivazione (N.B. inserire indicazione se gli Obiettivi del progetto sono mantenuti o migliorati)', NULL, 'TEXT', 'YES', 120, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 12:04:02.944', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('8249d65d-9738-4d6f-bc5e-7fa4ee1093fb'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'Nazione', NULL, 'SELECT_QUERY', 'YES', 10, 'SELECT TRIM(amtn.nm_nazione) as lable, TRIM(amtn.nm_nazione) as value FROM eplusop.apl_mtd_trt_nazioni AS amtn order by value', 'SELECT veop.country_desc FROM eplusop.vw_eu_organisation_project AS veop WHERE veop.oid = ''{oid}'' and veop.project_code = ''{project_code}'' and veop.role_code = ''APP'' AND veop.country_code in (''IT'', ''SM'')', 'ITALIA', NULL, NULL, 'YES', '2026-01-23 16:53:08.829', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('b02ee03a-295b-4272-b9c3-efb0bb5271d2'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, 'EME_RV_CUP_NUOVO_CUP', 'Nuovo Cup', NULL, 'TEXT', 'YES', 10, NULL, 'select p.de_testo from ops_doc_documento_dinamico_parti p join ops_prg_cnt_accordo_convenzione_documenti acd on acd.id = p.id_entita join ops_prg_cnt_accordi_convenzioni ac on acd.id_accordo_convenzione = ac.id join eu_project ep on ep."uuid" = ac.id_progetto where 0 = 0 and p.db_bookmark = ''cup'' and acd.cd_tipo = ''MOD'' and ep.project_code = ''{project_code}''', NULL, NULL, NULL, 'YES', '2026-02-18 11:00:34.879', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff04'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'Intestatario del conto coincidente con l’Organizzazione beneficiario', NULL, 'BOOLEAN', 'NO', 100, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff05'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CCB_CC_INTESTATARIO', 'c/c dell''Organizzazione ', NULL, 'HIDDEN_TEXT', 'NO', 110, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('537802b4-0850-40f9-8e76-c8bd4bae25a0'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, 'RIP_PER_CHK_GIUDIZIO_DETTAGLIO', 'Dettaglio', NULL, 'TEXT', 'NO', 15, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-10-11 09:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 1000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('b5431210-2bbf-4236-9e20-afd51bdfdf63'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_DETTAGLIO', 'Dettaglio', NULL, 'TEXT', 'NO', 15, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-10-11 09:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 1000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('6b5da912-c34b-4b3b-bb63-c71d1a8f3885'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'RIP_PRO_CHK_GIUDIZIO_DETTAGLIO', 'Dettaglio', NULL, 'TEXT', 'NO', 15, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-10-11 09:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 1000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('0121198e-ebde-4488-aa0f-caba9d872145'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_NUOVO_CF', 'È riportato il nuovo codice fiscale o la nuova ragione sociale o la nuova natura giuridica', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.124', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e819ffda-17e4-4a8d-b245-3d2ec589c3c8'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_PERC_SPESA_PRIMO_PREF', 'Percentuale spesa primo prefinanziamento', NULL, 'NUMBER', 'NO', 40, NULL, NULL, NULL, '^(?:100(?:[.,]0{1,2})?|[1-9]?[0-9](?:[.,][0-9]{1,2})?)$', 'Inserire un valore minore o uguale a 100', 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('3bf858bf-084e-4ca1-8483-0f9a25be72ee'::uuid, 'd2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, 'RIP_PER_CHK_KA220_BUDGET_PERC_SPESA_PRIMO_PREF', 'Percentuale spesa primo prefinanziamento', NULL, 'NUMBER', 'NO', 30, NULL, NULL, NULL, '^(?:100(?:[.,]0{1,2})?|[1-9]?[0-9](?:[.,][0-9]{1,2})?)$', 'Inserire un valore minore o uguale a 100', 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('04d6e52c-f896-4961-971d-f261bdaf60d8'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, 'EME_RV_KA220_RIP_BUDGET', 'Ripartizione budget tra work-package', NULL, 'BOOLEAN', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.107', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('08b63e36-5e2f-47fc-88a3-8017866efb2c'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CAO_NATURA_GIURIDICA', 'Natura giuridica', NULL, 'SELECT_QUERY', 'NO', 20, 'SELECT TRIM(dl_descrizione) as lable, TRIM(dl_descrizione) as value FROM eplusop.apl_mtd_natura_giuridica ORDER BY lable', 'SELECT ng.dl_descrizione FROM eplusop.eu_ang_ext_organizzazioni eaeo JOIN eplusop.apl_mtd_natura_giuridica ng ON ng.id = eaeo.id_natura_giuridica WHERE eaeo.oid = ''{oid}''', NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.873', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('104d3b62-52a0-462f-9c10-6c940a4bd6fb'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CAO_RAGIONE_SOCIALE', 'Ragione Sociale', NULL, 'TEXT', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-27 15:26:05.830', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('b8c9d0e1-2f3a-4b5c-6d7e-8f9a0b1c2d3e'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_NUMERO_CIVICO_VALIDO', 'Numero Civico valido', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.207', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c9d0e1f2-3a4b-5c6d-7e8f-9a0b1c2d3e4f'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_CITTA_VALIDA', 'Città valida', NULL, 'BOOLEAN', 'NO', 51, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.208', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d0e1f2a3-4b5c-6d7e-8f9a-0b1c2d3e4f5a'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_PROVINCIA_VALIDA', 'Provincia valida', NULL, 'BOOLEAN', 'NO', 52, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.209', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e1f2a3b4-5c6d-7e8f-9a0b-1c2d3e4f5a6b'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_NAZIONE_VALIDA', 'Nazione valida', NULL, 'BOOLEAN', 'NO', 53, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.210', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('f2a3b4c5-6d7e-8f9a-0b1c-2d3e4f5a6b7c'::uuid, '5f3e4b84-07e5-42d4-b793-414de804e366'::uuid, 'EME_CHK_ASS_CAP_VALIDO', 'CAP valido', NULL, 'BOOLEAN', 'NO', 54, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:01:39.211', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('b1c2d3e4-f5a6-7890-abcd-ef1234567891'::uuid, '7654523b-676f-415e-8608-4992a5362f3c'::uuid, 'EME_CHK_CA_FL_ACCORDO_VALIDO', 'Accordo tra i partner valido', NULL, 'BOOLEAN', 'NO', 140, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:32:43.900', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c2d3e4f5-a6b7-8901-bcde-f12345678912'::uuid, '7654523b-676f-415e-8608-4992a5362f3c'::uuid, 'EME_CHK_CA_FL_ALLEGATO_RINUNCIA', 'Allegato rinuncia formale del partner uscente presente', NULL, 'BOOLEAN', 'NO', 141, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:32:43.900', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('5f622b0a-1138-41c5-8181-c6cae0eb1124'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'EME_CHK_PARERE_NOTE_POSITIVO', 'Note da riportare nell''emendamento (forza maggiore)', 'Note da riportare nell''emendamento (forza maggiore)', 'HIDDEN_TEXT', 'NO', 70, NULL, NULL, 'relativa alla mobilità STA/STT di xx (nome/cognome), autorizza per cause di forza maggiore (motivi xx) l''annullamento della mobilità.
Si autorizza l''erogazione del rimborso della spesa sostenuta del viaggio pari ad € xx,xx più il supporto individuale di xx giorni di € xx,00 per un importo di € xx,00 per un importo complessivo pari ad € xx,xx.', '(?![\s\S]*\b[xX]{2}\b)[\s\S]*', 'Sostituire tutti i segnaposto "xx" con i dati reali prima di confermare il parere.', 'YES', '2026-03-10 14:14:01.147', NULL, 'NO', NULL, 'YES', 'YES', 'YES', 4000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('0b5389e4-76b4-4d72-b98b-e7db4375a7b5'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, 'EME_RV_CRO_CRL_EMAIL', 'Email', NULL, 'TEXT', 'YES', 50, NULL, 'SELECT eoi.email FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.920', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('18494022-6bf6-4f8b-8c22-d639537ce879'::uuid, '80ad86fc-8de8-4d39-a215-d4b2d50974bf'::uuid, 'EME_CHK_SUB_OID_PARTNER_SUB', 'OID partner entrante', NULL, 'TEXT', 'YES', 90, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('835ce599-4f86-48ec-8924-906ccf928bcf'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_DICHIARAZIONE_OBIETTIVI', 'Dichiarazione obiettivi del progetto valida', NULL, 'BOOLEAN', 'NO', 90, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-21 12:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('9bf6ee1d-6a31-4701-a98e-f871d9093d5a'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_ALLEGATO_RIPARTIZIONE', 'Allegato ripartizione attività presente', NULL, 'BOOLEAN', 'NO', 100, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-21 12:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('7fc3bcef-9eb9-46ed-bedd-5e1ef74d3447'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_ALLEGATO_PRESENTAZIONE', 'Allegato presentazione nuovo partner presente', NULL, 'BOOLEAN', 'NO', 120, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-21 12:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('bf606f86-f984-4451-8a5b-e364d9157eb3'::uuid, 'b2e41fd7-6b6d-4663-b6e0-4977b33ecc8b'::uuid, 'EME_CHK_KA210_VALUTAZIONE_QUALITATIVA_ACCETTATA', 'Valutazione Qualitativa Accettata', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-22 12:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('4901b277-a5a7-4f7b-a1b0-48ab570640b3'::uuid, 'dcd9ecf2-117d-430a-a64d-6d91b49bbfb9'::uuid, 'EME_CHK_KA220_VALUTAZIONE_QUALITATIVA_ACCETTATA', 'Valutazione Qualitativa Accettata', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-22 12:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('1a4bc703-03e0-44d8-ad8e-a1c7bc5991c8'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_COGNOME_RL', 'Cognome Rappr.Legale', NULL, 'TEXT', 'YES', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 11:53:34.615', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('2019f227-5ed6-4df7-86b4-ebc8ec5a7079'::uuid, '80ad86fc-8de8-4d39-a215-d4b2d50974bf'::uuid, 'EME_CHK_SUB_BUDGET_ASSEGNATO', 'Budget assegnato al partner entrante', NULL, 'NUMBER', 'NO', 110, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('256d0647-c5af-4f78-8429-35ca8af46366'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, 'EME_RV_CEES_EE_OID', 'OID organizzazione entrante', NULL, 'TEXT', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 12:41:23.302', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('29a29de9-c9c4-45f5-a56d-dd13b48428a3'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, 'EME_RV_CEES_EED_MOTIVAZIONE', 'Motivazione', NULL, 'TEXT', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 12:44:43.492', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('2a69bfd3-ea26-4693-bd12-d10e99d6e1ea'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, 'EME_RV_CDO_CIS_CIVICO', 'Civico', NULL, 'TEXT', 'YES', 60, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 08:41:01.455', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('2b84b824-f0ec-43f4-a9d7-aca2831fb786'::uuid, '4c975136-e001-4256-b0ea-8294a7bd5d3f'::uuid, 'EME_CHK_SUB_DATA_SUBENTRO', 'La data di ingresso risulta valida', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:59:05.360', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('2d98541c-5bc1-40ad-99ce-7b9d41c19f81'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_NOME_PC', 'Nome Persona di contatto', NULL, 'TEXT', 'YES', 80, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 11:53:34.667', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('2fee2d6f-61f2-4917-b7b5-a9e8416b86dc'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, 'EME_RV_CDO_CD_OID_DA_MANTENERE', 'OID da mantenere', NULL, 'HIDDEN_TEXT', 'NO', 30, NULL, 'SELECT veop.oid FROM eplusop.vw_eu_organisation_project AS veop WHERE veop.project_code = ''{project_code}'' and veop.role_code = ''APP'' AND veop.country_code in (''IT'', ''SM'')', NULL, NULL, NULL, 'YES', '2026-03-27 16:28:03.706', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('30721eef-8d11-4084-a1a9-0450e31d58f8'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_COGNOME_PC', 'Cognome Persona di Contatto', NULL, 'TEXT', 'YES', 90, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 11:53:34.683', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('30fefd77-6b51-4cbf-8472-47058c37baf6'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, 'EME_RV_CEES_EE_PAESE', 'Paese organizzazione entrante', NULL, 'TEXT', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 12:41:23.285', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('f1a2b3c4-5d6e-7f8a-9b0c-1d2e3f4a5b6c'::uuid, 'a4307430-1b06-4ccb-8786-94e449bbab16'::uuid, 'EME_CHK_DEN_ACCORPAMENTO_VALIDO', 'Accorpamento di 2 Enti valido', NULL, 'BOOLEAN', 'NO', 25, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-18 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('f29e8c44-0319-4b5b-9eba-7e03451dfe90'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_PAESE_VALIDO', 'Paese valido', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-21 12:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('542d19fd-485e-4667-a925-76c2315e1feb'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_OID_VALIDO', 'OID valido', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-21 12:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('5f21625e-0dd1-4a6a-9566-cc3ea85740bb'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_DATI_CONTATTO_VALIDI', 'Dati Persona di Contatto validi', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-21 12:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('0b50d9e5-344d-4bf5-a45b-affcd6fd9fe9'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_DATA_SUBENTRO_VALIDA', 'Data del subentro valida', NULL, 'BOOLEAN', 'NO', 60, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-21 12:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('03f9dea0-8a84-4b2b-b3d3-0fc3fc19aaab'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_MOTIVAZIONE_VALIDA', 'Motivazione valida', NULL, 'BOOLEAN', 'NO', 70, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-11-21 12:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('ce23502d-8914-499c-bcad-02ff1f946293'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_DESC_ELEMENTI_POSITIVI', 'Descrizione elementi particolarmente positivi', NULL, 'HIDDEN_TEXT', 'NO', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-15 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('0261ab46-8158-4491-b20a-d5af58fd0b7e'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, 'EME_RV_MAP_CDIA_MOTIVAZIONE', 'Motivazione (N.B. inserire indicazione se gli Obiettivi del progetto sono mantenuti o migliorati )', NULL, 'TEXT', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 10:55:41.881', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('03ded740-1763-45ca-8fb6-03d78ab09e4f'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, 'EME_RV_KA210_ACCORDO', 'Accordo tra i partner', NULL, 'TEXT', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.091', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('046d1e55-69e9-4a61-893c-739a9f6dcb1b'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, 'EME_RV_OLS_EMAIL', 'Email', NULL, 'TEXT', 'YES', 40, NULL, 'SELECT eoi.email FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-02-18 10:56:20.373', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('0b47e588-14d9-4689-a691-2cc0d8adc55a'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, 'EME_RV_MAP_PDP_NUOVA_DURATA', 'Nuova Durata', NULL, 'NUMBER', 'NO', 18, NULL, 'SELECT CAST(p.duration_in_months AS TEXT) FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}'' LIMIT 1', NULL, NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('0d1379dd-eaa4-4a69-b195-0955ae728562'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, 'EME_RV_KA210_MOTIVAZIONE', 'Motivazione', NULL, 'TEXT', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.091', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('191c2d16-e285-41a6-8730-03003df90c86'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, 'EME_RV_MAP_SDP_RIPRESA_ATTIVITA', 'Data ripresa attività', NULL, 'DATE', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 11:04:58.808', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('31a69c81-f5e0-4f7c-8da3-37cc4109d47b'::uuid, '7a87e60c-b31e-4795-810f-ab18910e06a9'::uuid, 'EME_CHK_SOS_DATA_FINE', 'La nuova data di fine progetto rientra nella data limite prevista dal calendario europeo', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:43:40.046', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('b1c2d3e4-f5a6-4b7c-8d9e-0f1a2b3c4d5e'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, 'EME_RV_CEES_EU_DENOMINAZIONE', 'Denominazione organizzazione uscente', NULL, 'TEXT', 'YES', 5, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.049', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('3619079f-2ed2-4ce7-b4ec-962cfd76f914'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, 'EME_RV_CEES_EUD_DATA_DA', 'Data Uscente', NULL, 'DATE', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.021', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, 'EME_RV_MAP_PDP_DATA_INIZIO', 'Data Inizio Progetto', NULL, 'DATE', 'NO', 15, NULL, 'SELECT TO_CHAR(p.project_start_date, ''DD/MM/YYYY'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}'' LIMIT 1', NULL, NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('3ec56722-68b2-4f86-88fe-20537541df21'::uuid, 'd2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, 'RIP_PER_CHK_KA220_BUDGET_SEC_PREF_DA_EROGARE', 'Secondo prefinanziamento da erogare', NULL, 'DECIMAL', 'NO', 60, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c014132c-6c08-44c8-b770-b84cfce26d9b'::uuid, 'd2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, 'RIP_PER_CHK_KA220_BUDGET_SEC_PREF_MAX_IMP_SPETT', 'Secondo prefinanziamento spettante (importo massimo)', NULL, 'DECIMAL', 'NO', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d4b4b814-d80e-458e-b784-ff31a46878a6'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'Sono stati riscontrati elementi particolarmente positivi', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-15 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('0a026fb0-673b-4712-a41e-23f5112ba5ed'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, 'EME_RV_REF_TITOLO', 'Titolo', NULL, 'TEXT', 'NO', 10, NULL, 'SELECT eoi.title FROM eplusop.eu_organisation_individual eoi WHERE eoi.project_code = ''{project_code}'' AND eoi.organisation_id = (SELECT veop.organisation_id FROM eplusop.vw_eu_organisation_project veop WHERE veop.oid = ''{oid}'' AND veop.project_code = ''{project_code}'' LIMIT 1) AND (eoi.is_primary_contact_person = ''Y'' OR eoi.erasmus_coordinator_code IS NOT NULL) AND (eoi.is_deleted IS NULL OR eoi.is_deleted = 0) LIMIT 1', NULL, NULL, NULL, 'YES', '2026-02-18 10:47:31.564', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('127b0509-9f4f-4549-9e8e-50f76cc4634c'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, 'EME_RV_REF_NOME', 'Nome', NULL, 'TEXT', 'YES', 20, NULL, 'SELECT eoi.first_name FROM eplusop.eu_organisation_individual eoi WHERE eoi.project_code = ''{project_code}'' AND eoi.organisation_id = (SELECT veop.organisation_id FROM eplusop.vw_eu_organisation_project veop WHERE veop.oid = ''{oid}'' AND veop.project_code = ''{project_code}'' LIMIT 1) AND (eoi.is_primary_contact_person = ''Y'' OR eoi.erasmus_coordinator_code IS NOT NULL) AND (eoi.is_deleted IS NULL OR eoi.is_deleted = 0) LIMIT 1', NULL, NULL, NULL, 'YES', '2026-02-18 10:47:31.586', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('1a0c4533-fd26-4dad-a120-573571d09ede'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'EME_CHK_KA121_INT_AME_REDU_AMOUNT', 'Verifica dati requested reduction amount (EUR)', NULL, 'BOOLEAN', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:53:32.941', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('2a2958f6-27b2-4062-ae48-bf0a7c42318a'::uuid, 'f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid, 'EME_RV_KA121_AME_INT_EXP_GRANT_ADDITIONAL_GRANT', 'Explanation for additional grant', NULL, 'HIDDEN_TEXT', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:11:11.241', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('3b90cb7e-7a5e-4ee8-a6fb-8d90be6cf3d4'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'EME_CHK_KA121_INT_AME_REAL_COST_ITEMS', 'Verifica dati additional grant requested for real cost items (EUR)', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:53:32.926', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('1e6e0293-5548-40f7-8279-e1daecafa628'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_SITO_WEB', 'Sito web', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-15 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e7f2cf6d-6909-484c-9aa0-80159738daff'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_URL_SITO_WEB', 'URL', NULL, 'HIDDEN_TEXT', 'NO', 60, NULL, NULL, NULL, '\b(?:https?:\/\/|www\.)\S+\b', 'L’indirizzo web inserito non è valido', 'YES', '2026-04-15 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('09731f61-ef98-47f3-93ef-6ff3b57f9b39'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, 'EME_RV_CDO_CD_NUOVA_DENOMINAZIONE', 'Nuova Denominazione ', NULL, 'TEXT', 'YES', 10, NULL, 'SELECT veop.legal_name FROM eplusop.vw_eu_organisation_project AS veop WHERE veop.oid = ''{oid}'' and veop.project_code = ''{project_code}'' and veop.role_code = ''APP'' AND veop.country_code in (''IT'', ''SM'')', NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.767', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('5695dcae-982f-49b5-9816-e7126b3939e0'::uuid, '1974bf0b-58d9-4f28-9489-8e861480a866'::uuid, 'EME_CHK_OLS_KA1_NOME', 'È riportato il nuovo nome', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 11:39:27.689', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('1853585a-1ab0-42a4-a4ee-a7c4d130c385'::uuid, '1974bf0b-58d9-4f28-9489-8e861480a866'::uuid, 'EME_CHK_OLS_KA1_TELEFONO', 'È riportato il nuovo numero di telefono', NULL, 'BOOLEAN', 'YES', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 11:39:27.799', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('19b0de19-40f4-42dd-84fc-0ba0e85a1ceb'::uuid, '30120099-1cec-4772-a71e-2c95d26dcd72'::uuid, 'EME_CHK_OID_ACCORPAMENTO_ENTI', 'È indicato l’accorpamento di due enti (se presente)', NULL, 'BOOLEAN', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 10:24:10.541', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('3bfbef4d-6287-4112-86ad-b915028967d9'::uuid, 'f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid, 'EME_RV_KA121_INT_AME_UNI_COST_ITEMS', 'Additional grant requested for unit cost items (EUR)', NULL, 'HIDDEN_TEXT', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:24:25.462', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e0cf7305-d1e7-417e-95d4-5a82b28c9b54'::uuid, '44c6d779-8fd8-4985-a531-523176ff1fbf'::uuid, 'RIP_ACC_PRG_CHK_ESITO_NOTE_INTERNE', 'Note interne', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:33:49.291', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('400b8e4c-9168-41b2-b64c-79e45dcabcc7'::uuid, '3182be25-0eb2-4eaf-8e67-acba9a952d60'::uuid, 'EME_CHK_REF_COGNOME', 'È riportato il nuovo cognome', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 11:22:09.880', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('5b0930a4-1cd7-4fed-ba92-7f27ebc26717'::uuid, '7654523b-676f-415e-8608-4992a5362f3c'::uuid, 'EME_CHK_CA_DENOM_PARTNER_USC', ' È riportata la denominazione del partner uscente', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:32:43.684', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('60e4cba1-ed81-4798-a2c6-23febe813378'::uuid, '1974bf0b-58d9-4f28-9489-8e861480a866'::uuid, 'EME_CHK_OLS_KA1_DATA_SERVIZIO', 'È riportata la nuova data di presa di servizio', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 11:39:27.833', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('4282fb30-0873-46a3-ae2c-e144c94d7de2'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, 'EME_RV_CDO_CCB_IBAN_COMMERCIALE', 'Nuovo codice IBAN commerciale', NULL, 'TEXT', 'NO', 20, NULL, ' select p.de_testo from ops_doc_documento_dinamico_parti p join ops_prg_cnt_accordo_convenzione_documenti acd on acd.id = p.id_entita join ops_prg_cnt_accordi_convenzioni ac on acd.id_accordo_convenzione = ac.id join eu_project ep on ep."uuid" = ac.id_progetto where 0 = 0 and p.db_bookmark = ''iban'' and acd.cd_tipo = ''MOD'' and ep.project_code = ''{project_code}''', NULL, '^[A-Z]{2}\d{2}[A-Z0-9]{10,30}$', 'L’IBAN inserito non risulta valido. Assicurati di non aver commesso errori di digitazione.', 'YES', '2026-01-28 10:23:45.701', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('334c5aaa-2711-41fa-baa1-90f1e02f77ba'::uuid, '8ba27001-50db-439e-9acb-ba26d7d4bf77'::uuid, 'RIP_ACC_PRG_CHK_CAMBIO_TIPOLOGIA_ACCREDITAMENTO', 'La richiesta di cambio di tipologia di accreditamento è accettata ', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-05-20 12:08:15.602', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('127a55af-56f9-400b-9578-386d8b8e75ca'::uuid, '44c6d779-8fd8-4985-a531-523176ff1fbf'::uuid, 'RIP_ACC_PRG_CHK_ESITO_VALORE', 'Esito', NULL, 'SELECT_QUERY', 'NO', 10, 'SELECT * FROM ( VALUES (''DV'', ''Da valutare''), (''POS'', ''Valutazione positiva''), (''NEG'', ''Valutazione negativa'') ) AS t(value, label);', NULL, 'DV', NULL, NULL, 'YES', '2026-04-24 17:33:49.291', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('9af72517-d7ca-467d-b44c-6e0ef5395a02'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-05-20 12:01:41.233', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('921d7b5c-e1e8-4485-9c3d-d6c9c2991088'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_DOH_FIRMA', 'La Dichiarazione d’Onore è stata firmata dal RL', '<b>Nella Dichiarazione d’onore manca la firma del Rappresentante Legale:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 21, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('16624ae6-d0f3-47af-b180-c3a0dd2f2685'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_CORRISP_RAP_LEG', 'Il Rappresentante legale corrisponde a quello indicato nel PMM ', '<b>Il rappresentante legale non corrisponde a quello indicato nel PMM</b>', 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('42ebc6fb-8719-4b28-9ff5-876adcf79392'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, 'EME_RV_OLS_TELEFONO', 'Telefono', NULL, 'TEXT', 'YES', 50, NULL, 'SELECT eoi.telephone FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-02-18 10:56:20.389', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('48979aa1-0f96-4c35-901e-7311530fd0bf'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, 'EME_RV_CDO_CCB_CC_INTESTATARIO', 'c/c dell’Organizzazione ', NULL, 'HIDDEN_TEXT', 'YES', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.902', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('4971fd03-4a98-4eb6-985a-628eabf51538'::uuid, 'f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid, 'EME_RV_KA121_INT_AME_REAL_COST_ITEMS', 'Additional grant requested for real cost items (EUR)', NULL, 'HIDDEN_TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:24:25.482', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('67620291-94ed-49ea-94e6-c245ea93ca4a'::uuid, 'dcd9ecf2-117d-430a-a64d-6d91b49bbfb9'::uuid, 'EME_CHK_KA220_ALLEGATO', 'È incluso l’allegato di ripartizione', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:18:34.581', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('7c45ae13-3330-44fa-a2dc-6562a0e9fdb8'::uuid, '7654523b-676f-415e-8608-4992a5362f3c'::uuid, 'EME_CHK_CA_RINUNCIA_FIRMATA', 'La rinuncia è firmata dal rappresentante legale', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:32:43.706', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('8fa8a1f0-504a-4793-83fd-39a6511ca94b'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_DOH_FIRMA_COERENTE', 'La Dichiarazione d’onore inviata è stata firmata dal RL risultante nella nostra banca dati', '<b>La Dichiarazione d’onore inviata non è stata firmata dal Rappresentante Legale risultante nella nostra banca dati {{NOME_COGNOME_RL}} ma da altra persona.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una si prega di predisporre dichiarazione, firmata dal Legale Rappresentante, in cui indicate che il firmatario della Dichiarazione d’Onore del report è il nuovo Rappresentante Legale; in caso di persona delegata alla firma in sostituzione del Rappresentante Legale occorre allegare alla candidatura il relativo Decreto di Nomina.', 'BOOLEAN', 'NO', 25, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('4ba75799-8d03-48f5-a451-0250d03f7447'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_DOH_FIRMA_VALIDA', 'La firma digitale della Dichiarazione d’Onore è valida', '<b>La firma digitale della Dichiarazione d’onore non è valida:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 22, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('2a734bc8-0094-4265-8f9e-f27028d34e22'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_DOH_PROGETTO_COERENTE', 'Il codice progetto della Dichiarazione d’onore corrisponde al codice progetto', '<b>Il codice progetto della Dichiarazione d’onore non corrisponde al codice progetto:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 24, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d160813b-6687-4a92-a54c-1bf8799f65cd'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_DOH_PROGETTO_LEGGIBILE', 'Il codice di progetto della Dichiarazione d’onore è leggibile', '<b>Il codice di progetto della Dichiarazione d’onore è illeggibile:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 23, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e0b31c58-d672-4405-bd85-b12b7cd01468'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_REPORT_COMPLETO', 'L''Accreditation Progress Report è completo in tutte le sue parti', '<b>L''Accreditation Progress Report non è completo in tutte le sue parti.</b> Si prega di riaccedere al report in BM e compilarlo in tutte le sue parti e rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('f76db585-e2ac-461f-87cb-86558eddb4c1'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_ELEMENTI_POSITIVI', 'Sono stati riscontrati elementi particolarmente positivi', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('1f430b64-8f01-487e-90dc-d13d31222369'::uuid, '3182be25-0eb2-4eaf-8e67-acba9a952d60'::uuid, 'EME_CHK_REF_EMAIL', 'È riportata la nuova e-mail', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 11:22:09.897', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('fd537248-796e-4707-bc6c-f3cc18954bf3'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_SITO_WEB', 'Sito web', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_URL_SITO_WEB', 'URL', NULL, 'HIDDEN_TEXT', 'NO', 60, NULL, NULL, NULL, '\b(?:https?:\/\/|www\.)\S+\b', 'L’indirizzo web inserito non è valido', 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('5a163c62-ec93-477c-99ba-9c446b781a6d'::uuid, 'a6163e15-b30c-4da7-a670-c113d163ea08'::uuid, 'RIP_ACC_PRG_CHK_REPORT_ASSENTE_FL_REPORT_ASSENTE', 'L''Accreditation Progress Report non è stato inviato', 'L''Accreditation Progress Report non è stato inviato', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('eda5e27d-e5aa-42be-8450-3453238a9a85'::uuid, 'e09ab244-f882-4707-af6f-43f655772653'::uuid, 'RIP_PER_CHK_ESITO_VALORE', 'Esito', NULL, 'SELECT_QUERY', 'NO', 10, 'SELECT * FROM ( VALUES (''DV'', ''Da valutare''), (''POS'', ''Valutazione positiva''), (''NEG'', ''Valutazione negativa'') ) AS t(value, label);', NULL, 'DV', NULL, NULL, 'YES', '2026-04-15 17:33:49.291', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('43a946f3-1ed3-4607-9d07-769a2158fd97'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_DOH_FIRMA', 'La Dichiarazione d’Onore è stata firmata dal RL', '<b>Nella Dichiarazione d’onore manca la firma del Rappresentante Legale:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 21, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e5567cd9-8ca2-494a-8bd8-c71131533226'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_DOH_FIRMA_COERENTE', 'La Dichiarazione d’onore inviata è stata firmata dal RL risultante nella nostra banca dati', '<b>La Dichiarazione d’onore inviata non è stata firmata dal Rappresentante Legale risultante nella nostra banca dati {{NOME_COGNOME_RL}} ma da altra persona.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una si prega di predisporre dichiarazione, firmata dal Legale Rappresentante, in cui indicate che il firmatario della Dichiarazione d’Onore del report è il nuovo Rappresentante Legale; in caso di persona delegata alla firma in sostituzione del Rappresentante Legale occorre allegare alla candidatura il relativo Decreto di Nomina.', 'BOOLEAN', 'NO', 25, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('dc2c114e-5a80-46e1-b8f6-5cd3930c57c3'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_ALTRE_ATTIVITA', 'Sono descritte le attività svolte da altre organizzazioni eventualmente coinvolte e non formalmente partner del progetto ?', NULL, 'BOOLEAN', 'NO', 80, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('dd9e506b-f64a-43ce-a420-6e02d3a20a20'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_CORRISP_RAP_LEG', 'Il Rappresentante legale corrisponde a quello indicato nel PMM ', '<b>Il rappresentante legale non corrisponde a quello indicato nel PMM</b>', 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('56237dc0-72e7-408f-8eb8-9bd81ea17999'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_VALORE', 'Giudizio', NULL, 'SELECT_QUERY', 'NO', 10, 'SELECT g.cd_giudizio AS value,
       g.db_label    AS label
FROM eplusop.ops_prg_rip_giudizio g
ORDER BY g.db_ordinamento;', NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c246aaec-e366-40cd-9021-19954056a205'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 45, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-05-20 11:58:41.972', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('707779cd-1aba-4765-b160-b66e6de7531a'::uuid, 'e09ab244-f882-4707-af6f-43f655772653'::uuid, 'RIP_PER_CHK_ESITO_NOTE_INTERNE', 'Note interne', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-15 17:33:49.291', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('9e3e7cf2-71dc-4ac7-8f35-0a853dd701cf'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_NOTE', 'Note', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('b24c1104-d560-4173-a144-5a73e5ccf4d3'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_DOH_FIRMA_VALIDA', 'La firma digitale della Dichiarazione d’Onore è valida', '<b>La firma digitale della Dichiarazione d’onore non è valida:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 22, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('bbe6d7ae-5a22-42f2-b918-a048245b7ba2'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_DOH_PROGETTO_COERENTE', 'Il codice progetto della Dichiarazione d’onore corrisponde al codice progetto', '<b>Il codice progetto della Dichiarazione d’onore non corrisponde al codice progetto:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 24, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d5851caf-3c5f-4beb-8bbc-a0be74b9e508'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_DOH_PROGETTO_LEGGIBILE', 'Il codice di progetto della Dichiarazione d’onore è leggibile', '<b>Il codice di progetto della Dichiarazione d’onore è illeggibile:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 23, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('ba7d34a2-f151-4062-bd76-6f37efa0ce60'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_REPORT_COMPLETO', 'Il Periodic Report è completo in tutte le sue parti', '<b>Il periodic report non è completo in tutte le sue parti.</b> Si prega di riaccedere al report in BM e compilarlo in tutte le sue parti e rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('381ab161-ccdd-4175-bb26-b7daafb17e81'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_FL_ALTRO_IMPORTO', 'E'' richiesto un ulteriore pre-finanziamento a Rapporto Periodico', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('41cf7e5f-2a24-4cc0-a74a-dbc83281c3e9'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_IMP_RICHIESTO_SEC_PREF', 'Importo richiesto secondo prefinanziamento', NULL, 'DECIMAL', 'NO', 60, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('7df5a48c-9738-4b5a-a2ec-f2ee1c72ec72'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_IMP_TOT_ACCORDATO', 'Importo totale accordato', NULL, 'DECIMAL', 'NO', 10, NULL, 'select ed.max_amount_of_total_budget_value || ''''  from eu_datasheet ed where ed.project_code = ''{project_code}'' and ed.payment_order_number = 0', NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('931692b4-5826-49b9-9c64-e444ec86ee4f'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, 'RIP_PER_CHK_GIUDIZIO_VALORE', 'Giudizio', NULL, 'SELECT_QUERY', 'NO', 10, 'SELECT g.cd_giudizio AS value,
       g.db_label    AS label
FROM eplusop.ops_prg_rip_giudizio g
ORDER BY g.db_ordinamento;', NULL, NULL, NULL, NULL, 'YES', '2026-04-15 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('445ad34e-4b08-428b-a603-133781c44842'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_PRIMO_PREF', 'Primo prefinanziamento', 'Primo prefinanziamento pagato', 'DECIMAL', 'NO', 20, NULL, 'select ed.prefinancing_payment_amount || '''' from eu_datasheet ed where ed.project_code = ''{project_code}'' and ed.payment_order_number = 0', NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('8e16625d-5bc2-4bf1-b3ff-23c526ebae06'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_SEC_PREF_DA_EROGARE', 'Secondo prefinanziamento da erogare', NULL, 'DECIMAL', 'NO', 80, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('ca87b795-d8b4-465a-b1cb-6cea674ccf00'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_SEC_PREF_MAX_IMP_SPETT', 'Secondo prefinanziamento spettante (importo massimo)', NULL, 'DECIMAL', 'NO', 70, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('bc9d1f07-06ef-4790-947b-03f8d9fb0e5d'::uuid, '946aae2e-deba-4be3-95c7-9344defef242'::uuid, 'RIP_PER_CHK_KA171_CHANGE_DURATION_GRANT', 'Shorten/prolong grant agreement duration to 24/36 months', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-05-20 13:15:17.291', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('1a6b4cd0-d5fa-4922-8524-cb49f23b1a9d'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-05-20 12:01:41.233', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('aea90439-ca8a-4750-b466-71c78ca7f45e'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_DOH_FIRMA', 'La Dichiarazione d’Onore è stata firmata dal RL', '<b>Nella Dichiarazione d’onore manca la firma del Rappresentante Legale:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 21, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('af9dd312-9bd0-4368-94fd-80b3f2865740'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_DOH_FIRMA_COERENTE', 'La Dichiarazione d’onore inviata è stata firmata dal RL risultante nella nostra banca dati', '<b>La Dichiarazione d’onore inviata non è stata firmata dal Rappresentante Legale risultante nella nostra banca dati {{NOME_COGNOME_RL}} ma da altra persona.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una si prega di predisporre dichiarazione, firmata dal Legale Rappresentante, in cui indicate che il firmatario della Dichiarazione d’Onore del report è il nuovo Rappresentante Legale; in caso di persona delegata alla firma in sostituzione del Rappresentante Legale occorre allegare alla candidatura il relativo Decreto di Nomina.', 'BOOLEAN', 'NO', 25, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('cd920277-29ee-44d1-947e-4456ddbec565'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_DOH_FIRMA_VALIDA', 'La firma digitale della Dichiarazione d’Onore è valida', '<b>La firma digitale della Dichiarazione d’onore non è valida:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 22, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('94c7ffd4-9cc6-4fce-a240-ef4a64111559'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_COLLABORAZIONE_PARTNER', 'La collaborazione dei partner è soddisfacente', NULL, 'BOOLEAN', 'NO', 60, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c2dd426c-5cc4-4996-a9e9-814f64ed7d1a'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 140, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('48a26056-2026-4feb-9c93-389411a93145'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_CORRISP_RAP_LEG', 'Il Rappresentante legale corrisponde a quello indicato nel PMM ', '<b>Il rappresentante legale non corrisponde a quello indicato nel PMM</b>', 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('7bf5e3e1-07e4-443d-a61c-43ae94c43e13'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, 'RIP_PER_CHK_KA171_BUDGET_IMPORTO_SPESO_PRIMO_PREF', 'Importo speso primo prefinanziamento', NULL, 'DECIMAL', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('16fb7b46-aad0-4c5f-ae77-af2ef91d6a25'::uuid, '3182be25-0eb2-4eaf-8e67-acba9a952d60'::uuid, 'EME_CHK_REF_TELEFONO', 'È riportato il nuovo numero di telefono', NULL, 'BOOLEAN', 'YES', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 11:22:09.918', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('4bac71ef-b54c-4413-a98f-5493be03ba7a'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, 'EME_RV_CRO_CRL_DATA_PRESA_SERVIZIO', 'Data presa servizio', NULL, 'DATE', 'YES', 110, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.920', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d236c426-5c42-4c27-961b-45368b564594'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_DOH_PROGETTO_COERENTE', 'Il codice progetto della Dichiarazione d’onore corrisponde al codice progetto', '<b>Il codice progetto della Dichiarazione d’onore non corrisponde al codice progetto:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 24, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('54b0b5ef-ea32-478f-869d-d9fdfe254f2b'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_DOH_PROGETTO_LEGGIBILE', 'Il codice di progetto della Dichiarazione d’onore è leggibile', '<b>Il codice di progetto della Dichiarazione d’onore è illeggibile:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 23, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('1193ce41-fed4-4cee-817a-6bfb59ecc630'::uuid, '946aae2e-deba-4be3-95c7-9344defef242'::uuid, 'RIP_PER_CHK_KA171_REQ_ADDITIONAL_FUNDING', 'Request additional funding for your project following a possible redistribution of funds', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-05-20 13:15:17.291', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d227bfc7-d640-440b-a779-5cf9efed4d0b'::uuid, '946aae2e-deba-4be3-95c7-9344defef242'::uuid, 'RIP_PER_CHK_KA171_RETURN_FUNDS_AN', 'Return funds to the National Agency', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-05-20 13:15:17.291', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('2a434cf8-f290-4918-bbbe-d3f3f2268c4b'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_ALTRE_ATTIVITA', 'Sono descritte le attività svolte da altre organizzazioni eventualmente coinvolte e non formalmente partner del progetto?', NULL, 'BOOLEAN', 'NO', 60, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c663e986-b47d-42a7-b50f-77775ab9a70b'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 80, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('44b80b70-740e-478d-bccd-4db29498e03a'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_ATTIVITA_MONITORAGGIO', 'Sono state svolte attività di monitoraggio?', 'Dal report si evince che <b>non sono state svolte attività di monitoraggio.</b> Si prega di riaccedere al report in BM, inserire indicazioni sulle attività di monitoraggio o le motivazioni per cui non sono state ancora effettuate e rinviare il report on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato.', 'BOOLEAN', 'NO', 50, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('fed60519-f604-4b88-8233-69ba8a17409d'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_COLLABORAZIONE_PARTNER', 'La collaborazione dei partner è soddisfacente', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('10d5a747-5440-46fe-914d-5148378aae1e'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_CRITICITA', 'Sono state riscontrate criticità', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('378a0b17-6822-40bc-b3ad-d255d7954cc2'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_MODIFICHE_PARTENARIATO', 'Ci sono state modifiche alla composizione originaria del partenariato ', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('84c08501-52ee-4657-bfbf-e55a2970ae2d'::uuid, '7654523b-676f-415e-8608-4992a5362f3c'::uuid, 'EME_CHK_CA_RIPARTIZIONE_BUDGET', 'È indicata la nuova ripartizione del budget', NULL, 'BOOLEAN', 'NO', 110, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:32:43.865', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('1752c9f7-5bdd-404c-9160-5c5e9e24cc43'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, 'EME_RV_CDO_CO_ACCORPAMENTO_ENTI', 'Accorpamento di 2 enti', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-30 12:59:19.994', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c4aa622f-4449-4104-85ee-4bc3f0ac2c15'::uuid, 'd2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, 'RIP_PER_CHK_KA220_BUDGET_IMP_RICHIESTO_SEC_PREF', 'Importo richiesto secondo prefinanziamento', NULL, 'DECIMAL', 'NO', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('b5919674-18a2-45d9-9e99-4273ce308ad6'::uuid, 'd2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, 'RIP_PER_CHK_KA220_BUDGET_IMP_TOT_ACCORDATO', 'Importo totale accordato', NULL, 'DECIMAL', 'NO', 10, NULL, 'select ed.max_amount_of_total_budget_value || ''''  from eu_datasheet ed where ed.project_code = ''{project_code}'' and ed.payment_order_number = 0', NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('8228cc66-2893-40e2-a3f6-d35435c943cd'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 81, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('f0adc86f-3669-4542-ab56-0a908c9ed93d'::uuid, 'd2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, 'RIP_PER_CHK_KA220_BUDGET_PRIMO_PREF', 'Primo prefinanziamento', 'Primo prefinanziamento pagato', 'DECIMAL', 'NO', 20, NULL, 'select ed.prefinancing_payment_amount || '''' from eu_datasheet ed where ed.project_code = ''{project_code}'' and ed.payment_order_number = 0', NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('4cff3bfc-20fc-4b25-91fa-f20919c176a9'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, 'EME_RV_REF_EMAIL', 'Email', NULL, 'TEXT', 'YES', 40, NULL, 'SELECT eoi.email FROM eplusop.eu_organisation_individual eoi WHERE eoi.project_code = ''{project_code}'' AND eoi.organisation_id = (SELECT veop.organisation_id FROM eplusop.vw_eu_organisation_project veop WHERE veop.oid = ''{oid}'' AND veop.project_code = ''{project_code}'' LIMIT 1) AND (eoi.is_primary_contact_person = ''Y'' OR eoi.erasmus_coordinator_code IS NOT NULL) AND (eoi.is_deleted IS NULL OR eoi.is_deleted = 0) LIMIT 1', NULL, NULL, NULL, 'YES', '2026-02-18 10:47:31.622', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('09d6927a-38a1-4a74-9579-31003b8b1cb7'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_MOD_PARTENARIATO_COM_AN', 'Se sì, sono state comunicate all’AN', 'Dal report si evince che sono state fatte <b>modifiche alla composizione originaria del partenariato</b> che non sono state comunicate a questa agenzia. E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio di partenariato, se ci sono state rinunce, se questo cambio ha comportato una modifica della distribuzione del budget.', 'BOOLEAN', 'NO', 41, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('839d83af-115c-476a-9fd2-4af5d2460bb9'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_MOD_PARTENARIATO_COM_AN', 'Se sì, sono state comunicate all’AN', 'Dal report si evince che sono state fatte <b>modifiche alla composizione originaria del partenariato</b> che non sono state comunicate a questa agenzia. E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio di partenariato, se ci sono state rinunce, se questo cambio ha comportato una modifica della distribuzione del budget.', 'BOOLEAN', 'NO', 41, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('abdcf9e8-9cbd-4cd1-9b99-2d03a0c46194'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_CORRISP_OBIETTIVI', 'Il progetto si sta realizzando in linea con gli obiettivi posti', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli obiettivi indicati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c4809799-36de-4470-b2de-11f71ed87d57'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 45, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-05-20 11:58:41.972', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('a957a8ac-ab14-4c6a-a893-641db5931cfb'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_CRITICITA', 'Sono state riscontrate criticità', NULL, 'BOOLEAN', 'NO', 90, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('1b388b02-665a-457f-8cbc-292d92cd7ac5'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_MODIFICHE_PARTENARIATO', 'Ci sono state modifiche alla composizione originaria del partenariato ', NULL, 'BOOLEAN', 'NO', 70, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('9d3dbd03-3096-42b0-b7c1-15765f257029'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_REALIZZAZ_ATT_MON_PARZ', 'La sezione relativa alle attività di monitoraggio è compilata parzialmente', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('adbcf978-4eb3-4d72-aa46-b6278cf73d26'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_REALIZZAZIONE_ATT_MON', 'La sezione relativa alle attività di monitoraggio è compilata ', '<b>La sezione relativa alle attività di monitoraggio non è compilata.</b> Si prega di riaccedere al report in BM e compilarlo in tutte le sue parti e rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 40, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('34227ddd-492c-408c-86ef-ec9d76a2dff1'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_REALIZZAZIONE_PROGETTO', 'La sezione relativa alla realizzazione del progetto è compilata ', '<b>La sezione relativa alla realizzazione del progetto non è compilata.</b> Si prega di riaccedere al report in BM e compilarlo in tutte le sue parti e rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 20, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('dcd5db45-4d31-4582-bfd5-40f779274ec0'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_REALIZZAZ_PROG_PARZIALE', 'La sezione relativa alla realizzazione del progetto è compilata parzialmente', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('920e4adc-5af3-497d-8786-39c49792c6af'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 141, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('28cce7fd-ac8d-405f-adb5-35a29dc9df19'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_TELEFONO_RL', 'Telefono Rappr.Legale', NULL, 'TEXT', 'YES', 70, NULL, NULL, NULL, '^[+]?[0-9\s-]{8,20}$', 'Inserisci un numero di telefono valido (8-20 caratteri, può includere +, spazi e trattini)', 'YES', '2026-01-27 11:53:34.650', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('6c6a107c-d885-4649-b984-f091b77f685d'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_ALTRE_ATTIVITA', 'Sono descritte le attività svolte da altre organizzazioni eventualmente coinvolte e non formalmente partner del progetto ?', NULL, 'BOOLEAN', 'NO', 60, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('cd1a6f69-4d57-425b-8e4a-5f7ede47c3cd'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 80, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('8d598fba-fd63-4ce5-adec-ff1c25c93f4d'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_ATTIVITA_MONITORAGGIO', 'Sono state svolte attività di monitoraggio?', 'Dal report si evince che <b>non sono state svolte attività di monitoraggio.</b> Si prega di riaccedere al report in BM, inserire indicazioni sulle attività di monitoraggio o le motivazioni per cui non sono state ancora effettuate e rinviare il report on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato.', 'BOOLEAN', 'NO', 50, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('07d010c4-6106-46c8-8606-5e3cb7f37052'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_CRITICITA', 'Sono state riscontrate criticità', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('6ad1c361-b1d0-4900-869c-baf49d18dfdb'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_MODIFICHE_PARTENARIATO', 'Ci sono state modifiche alla composizione originaria del partenariato ', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('f1f00d18-3acc-4a30-a98b-68bdb52bf548'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_ALTRE_ATTIVITA', 'Sono descritte le attività svolte da altre organizzazioni eventualmente coinvolte e non formalmente partner del progetto ?', NULL, 'BOOLEAN', 'NO', 60, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('241f2059-2b54-45d8-ace6-495906f6511c'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 80, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('64c3a5f8-6b08-42d4-9c97-b944368ef520'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_WP_OBIETTIVI_RAGGIUNTI', 'I WP si stanno realizzando in linea con quanto indicato in candidatura', 'Dal report si evince che <b>i WP e le relative attività non si stanno realizzando in linea con quanto indicato in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 110, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e992abfd-b958-483b-93de-5922d85eaa9c'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_INDICATORI_PROG_OK', 'Il progetto si sta realizzando in linea con gli indicatori specificati in candidatura', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli indicatori specificati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 130, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('de8a4ce1-eb10-45fa-a720-92686fb33ee9'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_CORRISP_OBIETTIVI', 'Il progetto si sta realizzando in linea con gli obiettivi posti', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli obiettivi indicati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c04843b0-c476-4f7f-b2c7-84e62927c49a'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_MOD_PARTENARIATO_COM_AN', 'Se sì, sono state comunicate all’AN', 'Dal report si evince che sono state fatte <b>modifiche alla composizione originaria del partenariato</b> che non sono state comunicate a questa agenzia. E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio di partenariato, se ci sono state rinunce, se questo cambio ha comportato una modifica della distribuzione del budget.', 'BOOLEAN', 'NO', 71, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('734dd43e-eb99-47ad-9c02-a18bb96ef30b'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_CORRISP_OBIETTIVI', 'Il progetto si sta realizzando in linea con gli obiettivi posti', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli obiettivi indicati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('b417bda3-6110-4a52-b190-af7efbfd614c'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_WP_AGGIORNATI', 'Nel BM i WP (descrizione WP, date attività, ecc.) sono aggiornati', '<b>I dati relativi ai WP (descrizione, date attività, ecc.) non sono stati aggiornati in BM.</b> Si prega di riaccedere al report in BM e aggiornare i Work packages secondo quanto realizzato fino ad ora, quindi rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 70, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('7f744a7b-08b0-4ea8-ae11-564df6195df1'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'EME_RV_CMC_PU_SPESE_SOSTENUTE', 'Eventuali spese già sostenute dal partner', NULL, 'TEXT', 'YES', 60, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 12:17:32.062', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('93125426-07c1-41d4-8698-58cdfd788c84'::uuid, 'f8d1ac50-cae0-4f61-b0ad-352fdd89ba43'::uuid, 'RIP_PER_CHK_REPORT_ASSENTE_FL_REPORT_ASSENTE', 'Il Periodic Report non è stato inviato', 'Il Periodic Report non è stato inviato', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('8a284f96-953f-4ca8-8227-75568f6537c0'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, 'EME_RV_MAP_RFM_MOTIVAZIONE', 'Motivazione', NULL, 'TEXT', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.217', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('87527eb8-c8cc-4395-82ba-536f75ee0de4'::uuid, '98b85833-a03b-45c6-885e-6ccd1ec89e70'::uuid, 'RIP_PRO_CHK_ESITO_VALORE', 'Esito', NULL, 'SELECT_QUERY', 'NO', 10, 'SELECT * FROM ( VALUES (''DV'', ''Da valutare''), (''POS'', ''Valutazione positiva''), (''NEG'', ''Valutazione negativa'') ) AS t(value, label);', NULL, 'DV', NULL, NULL, 'YES', '2026-04-24 17:33:49.291', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d3161e9a-1c75-4351-be33-47da462d823e'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_DOH_FIRMA', 'La Dichiarazione d’Onore è stata firmata dal RL', '<b>Nella Dichiarazione d’onore manca la firma del Rappresentante Legale:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 21, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('09a4abfd-33e2-40cb-be29-78d87592f0f7'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_DOH_FIRMA_COERENTE', 'La Dichiarazione d’onore inviata è stata firmata dal RL risultante nella nostra banca dati', '<b>La Dichiarazione d’onore inviata non è stata firmata dal Rappresentante Legale risultante nella nostra banca dati {{NOME_COGNOME_RL}} ma da altra persona.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una si prega di predisporre dichiarazione, firmata dal Legale Rappresentante, in cui indicate che il firmatario della Dichiarazione d’Onore del report è il nuovo Rappresentante Legale; in caso di persona delegata alla firma in sostituzione del Rappresentante Legale occorre allegare alla candidatura il relativo Decreto di Nomina.', 'BOOLEAN', 'NO', 25, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('47aadfdc-3d69-4e71-b709-580aeb8b18bc'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'RIP_PRO_CHK_GIUDIZIO_VALORE', 'Giudizio', NULL, 'SELECT_QUERY', 'NO', 10, 'SELECT g.cd_giudizio AS value,
       g.db_label    AS label
FROM eplusop.ops_prg_rip_giudizio g
ORDER BY g.db_ordinamento;', NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('5d99ff79-9823-472f-b88c-081b195c728f'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_DOH_PROGETTO_COERENTE', 'Il codice progetto della Dichiarazione d’onore corrisponde al codice progetto', '<b>Il codice progetto della Dichiarazione d’onore non corrisponde al codice progetto:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 24, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('430fde6d-6f36-42ce-9f86-8721dd619221'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_DOH_PROGETTO_LEGGIBILE', 'Il codice di progetto della Dichiarazione d’onore è leggibile', '<b>Il codice di progetto della Dichiarazione d’onore è illeggibile:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 23, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e3324501-bc86-4e7c-af89-0eaf8c11817d'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_REPORT_COMPLETO', 'Il Progress Report è completo in tutte le sue parti', '<b>Il progress report non è completo in tutte le sue parti.</b> Si prega di riaccedere al report in BM e compilarlo in tutte le sue parti e rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('05abf254-f2ee-450d-bbcf-97ba0410c861'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_ALTRE_ATTIVITA', 'Sono descritte le attività svolte da altre organizzazioni eventualmente coinvolte e non formalmente partner del progetto?', NULL, 'BOOLEAN', 'NO', 60, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('94decee0-8766-44de-b93e-591589d139fe'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 80, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e4989dc7-fd66-4ff9-b60d-f5776a64c42a'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_CORRISP_RAP_LEG', 'Il Rappresentante legale corrisponde a quello indicato nel PMM ', '<b>Il rappresentante legale non corrisponde a quello indicato nel PMM</b>', 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('204a41a6-d535-4d98-b146-92d30f64e1bd'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_MOD_PARTENARIATO_COM_AN', 'Se sì, sono state comunicate all’AN', 'Dal report si evince che sono state fatte <b>modifiche alla composizione originaria del partenariato</b> che non sono state comunicate a questa agenzia. E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio di partenariato, se ci sono state rinunce, se questo cambio ha comportato una modifica della distribuzione del budget.', 'BOOLEAN', 'NO', 41, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('abdc2730-06e2-4881-ad6a-9b8c9ad63ea6'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 81, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('ee73971d-a051-4ec6-af7a-d7f701c8066f'::uuid, 'ac4426c4-4ada-43db-89fe-db1ace7b86f5'::uuid, 'RIP_PER_CHK_NOTE_CHECKLIST', 'Note da allegare alla checklist', NULL, 'TEXT', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('801081f5-4cda-447e-b4f1-43a3c5586221'::uuid, 'ac4426c4-4ada-43db-89fe-db1ace7b86f5'::uuid, 'RIP_PER_CHK_NOTE_RICHIESTA_INTEGRAZIONE', 'Note da allegare alla richiesta integrazione', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('ad67f105-7c8d-45be-a34a-d86b53446f03'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, 'RIP_PER_KA220_CHK_GIUDIZIO_NOTE', 'Note', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-15 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('385d9e74-5b53-4b68-9e29-dc9ba108744f'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_ATTIVITA_MONITORAGGIO', 'Sono state svolte attività di monitoraggio?', 'Dal report si evince che <b>non sono state svolte attività di monitoraggio.</b> Si prega di riaccedere al report in BM, inserire indicazioni sulle attività di monitoraggio o le motivazioni per cui non sono state ancora effettuate e rinviare il report on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato.', 'BOOLEAN', 'NO', 50, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('83824d79-fa04-4a50-a4f3-a0892323acc6'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_COLLABORAZIONE_PARTNER', 'La collaborazione dei partner è soddisfacente', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('5fd55b0f-9168-4be6-8abf-1ac25cf062cd'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_DESC_ELEMENTI_POSITIVI', 'Descrizione elementi particolarmente positivi', NULL, 'HIDDEN_TEXT', 'NO', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('6ff40e47-1ff1-4de2-8fd6-03ce4fca548b'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_CRITICITA', 'Sono state riscontrate criticità', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('7b620f58-7e02-417a-b9d4-c7d80cf6c993'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_MODIFICHE_PARTENARIATO', 'Ci sono state modifiche alla composizione originaria del partenariato ', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('f62f03ba-d12a-4ff6-9b4a-ba432cfd274d'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_WP_AGGIORNATI', 'Nel BM i WP (descrizione WP, date attività, ecc.) sono aggiornati', '<b>I dati relativi ai WP (descrizione, date attività, ecc.) non sono stati aggiornati in BM.</b> Si prega di riaccedere al report in BM e aggiornare i Work packages secondo quanto realizzato fino ad ora, quindi rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 70, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('2f9b8eb6-f2d0-49ae-9f74-1a69d520cb03'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'Sono stati riscontrati elementi particolarmente positivi', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('02fda4e4-f232-4ee3-9e56-d473174041b1'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_SITO_WEB', 'Sito web', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('68bd6901-4746-42f2-afe7-24b2366b8d35'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_URL_SITO_WEB', 'URL', NULL, 'HIDDEN_TEXT', 'NO', 60, NULL, NULL, NULL, '\b(?:https?:\/\/|www\.)\S+\b', 'L’indirizzo web inserito non è valido', 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('19df26fb-3f06-4929-9d39-da4ae1d81900'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_ALTRO', 'Altro', NULL, 'BOOLEAN', 'NO', 100, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('2c30d851-71be-4deb-a56a-2338edec024c'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_ASSOCIATED_PARTNER', 'Sono previsti associated partner', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('0ab41f4b-a701-41b7-9427-7ea139d7386f'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 81, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('b74a9fdc-301c-4a7b-9fd5-f450fe067c44'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_CRITICITA', 'Sono state riscontrate criticità', NULL, 'BOOLEAN', 'NO', 90, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('9e9d1911-fbee-4cf7-811e-0e707512be38'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_DESCRIZIONE_WP', 'Sono descritti tutti i work package e le relative attività come da candidatura', 'Dal report si evince che <b>i WP e le relative attività non si stanno realizzando in linea con quanto indicato in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 50, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e9374601-1814-4f48-8110-f134608a05d7'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_MODIFICHE_PARTENARIATO', 'Ci sono state modifiche alla composizione originaria del partenariato ', NULL, 'BOOLEAN', 'NO', 80, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('774c02b9-f224-48d6-9c30-edde4715c9bc'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_RAGGIUNGIMENTO_INDICATORI', 'Sono presenti informazioni sul livello di raggiungimento degli indicatori', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli indicatori specificati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 70, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c552121a-6b6b-4641-bdf7-66f6486503a3'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_MONITORAGGIO_PROGETTO', 'Il monitoraggio progettuale è in corso ed è implementato in modo soddisfacente', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('0cd3bb6b-620f-4d41-814f-2a2bf6310992'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_PROGETTI_PROMOSSI', 'I risultati progettuali sono promossi e disseminati (se applicabile)', NULL, 'BOOLEAN', 'NO', 82, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c0699bc1-e83b-4e1f-844b-0b7c663602f3'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_MOD_PARTENARIATO_COM_AN', 'Se sì, sono state comunicate all’AN', 'Dal report si evince che sono state fatte <b>modifiche alla composizione originaria del partenariato</b> che non sono state comunicate a questa agenzia. E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio di partenariato, se ci sono state rinunce, se questo cambio ha comportato una modifica della distribuzione del budget.', 'BOOLEAN', 'NO', 81, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('6b7e8688-af81-401f-8fdf-5fc3519dcd75'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_CORRISP_OBIETTIVI', 'Il progetto si sta realizzando in linea con gli obiettivi posti', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli obiettivi indicati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('537cf4f1-9352-41a8-92ce-776715dbe37c'::uuid, '328371c7-4171-4c05-bc2c-87f1384f3a55'::uuid, 'EME_RV_KA121_AME_INT_OTH_REQ', 'Other requests', NULL, 'HIDDEN_TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:11:11.266', NULL, 'NO', NULL, 'YES', 'NO', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('427df0c0-63e8-497b-a002-9471bf782581'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_TEXT_ALTRO', 'Altro', NULL, 'HIDDEN_TEXT', 'NO', 101, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d9cc1184-c2b4-495d-a2ca-80a12162a732'::uuid, '7654523b-676f-415e-8608-4992a5362f3c'::uuid, 'EME_CHK_CA_RINUNCIA_MOTIVATA', 'La rinuncia è motivata', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:32:43.723', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('3cfb65ba-d15c-4e16-be17-3522b16805f4'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_ATTIVITA_MONITORAGGIO', 'Sono state svolte attività di monitoraggio?', 'Dal report si evince che <b>non sono state svolte attività di monitoraggio.</b> Si prega di riaccedere al report in BM, inserire indicazioni sulle attività di monitoraggio o le motivazioni per cui non sono state ancora effettuate e rinviare il report on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato.', 'BOOLEAN', 'NO', 50, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('49a565e8-f242-4ebd-848c-1ebf2e5f1d80'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_COLLABORAZIONE_PARTNER', 'La collaborazione dei partner è soddisfacente', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('9da0d7e9-3664-4c80-b8b1-920e87624a9e'::uuid, '4c6533d3-5b43-4d2e-8882-05fb95899e66'::uuid, 'RIP_PRO_CHK_NOTE_COMUNICAZIONE_ESITO', 'Note da inserire nella comunicazione di esito', NULL, 'TEXT', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('74c033e2-4fc8-464f-975a-f3e7a2f800cd'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_CRITICITA', 'Sono state riscontrate criticità', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('5df13454-9a7b-4843-a0c2-a4dae50d823f'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_MODIFICHE_PARTENARIATO', 'Ci sono state modifiche alla composizione originaria del partenariato ', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e1d48870-5125-4a28-a0df-1ea7080b8956'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_WP_AGGIORNATI', 'Nel BM i WP (descrizione WP, date attività, ecc.) sono aggiornati', '<b>I dati relativi ai WP (descrizione, date attività, ecc.) non sono stati aggiornati in BM.</b> Si prega di riaccedere al report in BM e aggiornare i Work packages secondo quanto realizzato fino ad ora, quindi rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 70, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('6fa07d5f-bde1-4d7f-9104-edbbba0eb9a8'::uuid, 'a4908423-68fd-4952-be53-864648278a81'::uuid, 'RIP_PRO_CHK_REPORT_ASSENTE_FL_REPORT_ASSENTE', 'Il Progress Report non è stato inviato', 'Il Progress Report non è stato inviato', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('035f0632-32ff-4b47-bc6c-d4bd9cbf2cc3'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, 'RIP_ACC_PRG_CHK_FL_DOH', 'È stata allegata la Dichiarazione d’Onore', '<b>La Dichiarazione d’onore non è stata allegata:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 20, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('4537db6a-10b7-4bbf-8e81-0cdb84788b81'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, 'RIP_PER_CHK_FL_DOH', 'È stata allegata la Dichiarazione d’Onore', '<b>La Dichiarazione d’onore non è stata allegata:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 20, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('9034ba84-04c3-4a6d-9d85-61b724c90761'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_DOH', 'È stata allegata la Dichiarazione d’Onore', '<b>La Dichiarazione d’onore non è stata allegata:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 20, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('94233163-dea8-43a0-921d-38868bbde09d'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_DOH', 'È stata allegata la Dichiarazione d’Onore', '<b>La Dichiarazione d’onore non è stata allegata:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 20, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('a19f416f-43b6-4d3b-abe3-b6419b2c2549'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, 'RIP_PRO_CHK_FL_DOH_FIRMA_VALIDA', 'La firma digitale della Dichiarazione d’Onore è valida', '<b>La firma digitale della Dichiarazione d’onore non è valida:</b> si prega di accedere in BM scaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla o in modalità autografa o digitale, quindi rinviare il report insieme alla dichiarazione aggiornata', 'BOOLEAN', 'NO', 22, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('f89794b3-2213-4a14-a299-31eef6826334'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, 'RIP_PER_CHK_KA171_FL_REPORT_COMPLETO', 'Il Periodic Report è completo in tutte le sue parti', '<b>Il Periodic Report non è completo in tutte le sue parti.</b> Si prega di riaccedere al report in BM e compilarlo in tutte le sue parti e rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-23 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('35aad322-f790-42d8-a60e-a1a902c86f97'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_COLLABORAZIONE_PARTNER', 'La collaborazione dei partner è soddisfacente', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('b17be8ed-febf-4c27-8347-d518b24642fa'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_COLLABORAZIONE_PARTNER', 'La collaborazione tra i partner è soddisfacente', NULL, 'BOOLEAN', 'NO', 30, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('0ada48e2-6c9c-435b-b5b4-dc6fdb9c125c'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_MOD_PARTENARIATO_COM_AN', 'Se sì, sono state comunicate all’AN', 'Dal report si evince che sono state fatte <b>modifiche alla composizione originaria del partenariato</b> che non sono state comunicate a questa agenzia. E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio di partenariato, se ci sono state rinunce, se questo cambio ha comportato una modifica della distribuzione del budget.', 'BOOLEAN', 'NO', 41, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('53ee4931-cf2d-4b80-8431-80c16b120a80'::uuid, '4c6533d3-5b43-4d2e-8882-05fb95899e66'::uuid, 'RIP_PRO_CHK_NOTE_RICHIESTA_INTEGRAZIONE', 'Note da allegare alla richiesta integrazione', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('90d14c05-e7e5-4caf-b70d-ea230dcad649'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, 'RIP_PRO_KA220_CHK_GIUDIZIO_NOTE', 'Note', NULL, 'TEXT', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-24 17:15:54.309', NULL, 'NO', NULL, 'NO', 'YES', 'YES', 2000);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('61dac7b3-ffca-4102-9183-f9620bc840d4'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_WP_AGGIORNATI', 'Nel BM i WP (descrizione WP, date attività, ecc.) sono aggiornati', '<b>I dati relativi ai WP (descrizione, date attività, ecc.) non sono stati aggiornati in BM.</b> Si prega di riaccedere al report in BM e aggiornare i Work packages secondo quanto realizzato fino ad ora, quindi rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 70, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('82c39e26-6763-49df-bcda-3d96bb469df7'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_CORRISP_OBIETTIVI', 'Il progetto si sta realizzando in linea con gli obiettivi posti', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli obiettivi indicati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('39281b60-06c8-4eb0-a434-809d829ee870'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_CORRISP_OBIETTIVI', 'Il progetto si sta realizzando in linea con gli obiettivi posti', 'Dal report si evince che <b>il progetto non si sta realizzando in linea con gli obiettivi indicati in candidatura.</b> E’ necessario inviare tramite myErasmus al link {{URL_SITO}}, sezione {{SEZIONE}} una comunicazione firmata dal Legale Rappresentante in cui si spiegate le motivazioni del cambio degli obiettivi', 'BOOLEAN', 'NO', 10, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('7e12aac3-79d8-4e75-a782-2e59da966fd9'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_TARGET_GROUP_ATT_WP_RIS', 'Sono descritti i target group delle attività dei WP e dei risultati progettuali', '<b>I dati relativi  ai target group delle attività dei WP e dei risultati progettuali non sono stati aggiornati in BM.</b> Si prega di riaccedere al report in BM e aggiornare i Work packages secondo quanto realizzato fino ad ora, quindi rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 60, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-04-24 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('ae6d6ce4-f857-4ddc-b297-eb7cadc79e75'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, 'RIP_PER_CHK_KA220_HED_FL_WP_TARGET_AGGIORNATI', 'I target group delle attività dei WP dei risultati progettuali sono stati aggiornati in BM', '<b>I dati relativi  ai target group delle attività dei WP dei risultati progettuali non sono stati aggiornati in BM.</b> Si prega di riaccedere al report in BM e aggiornare i Work packages secondo quanto realizzato fino ad ora, quindi rinviarlo on line. Ricordiamo inoltre di riscaricare la dichiarazione d’onore, accertandosi dell’effettiva presenza leggibile del codice di progetto corretto, e di firmarla nuovamente o in modalità autografa o digitale prima dell’invio del report rettificato', 'BOOLEAN', 'NO', 120, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-03-09 16:02:07.576', NULL, 'YES', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('08a2d963-35f6-4334-aa2c-427f43101ccd'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_FIRMA_CORD', 'Il mandato è firmato dal coordinatore', NULL, 'BOOLEAN', 'YES', 70, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:44:59.291', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('57cf7e53-c8d8-4afc-a850-6bef95570807'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, 'EME_RV_MAP_PDP_DURATA_PROROGA', 'Mesi in aggiunta', NULL, 'NUMBER', 'YES', 10, NULL, NULL, NULL, '^[1-9]\d*$', 'Il valore deve essere un numero intero positivo maggiore di zero', 'YES', '2026-01-23 16:53:09.141', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('5b7587a5-8806-4922-b49d-3d06c58853b3'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'EME_CHK_KA121_INT_AME_PROP_MONTHS', 'Verifica Proroga : Requested prolongation to 24 months', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:54:50.307', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('7333ddf9-d8ca-426d-80b3-1bfdab47a6c0'::uuid, 'd6576b62-f7cf-499f-889b-e85b1730cfd3'::uuid, 'EME_RV_KA121_AME_INT_EXP_GRANT_PROL', 'Explanation for additional grant and prolongation', NULL, 'HIDDEN_TEXT', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:11:11.241', NULL, 'NO', NULL, 'YES', 'NO', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('0e3b3281-c809-4f2c-b1b2-4f0ff4fa910f'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, 'EME_RV_MAP_CDIA_DATA_FINE', 'Nuova data fine attività', NULL, 'DATE', 'NO', 15, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('7662ca3d-5c28-4bd4-a1e9-dc2dfce23033'::uuid, '6b3a49aa-8b78-4faa-b3f4-7dfe5a2b4e13'::uuid, 'EME_CHK_CUP_NUOVO_CUP', 'È riportato il nuovo CUP', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:24:40.016', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('7832cc8e-dc75-4381-af09-6f780fb92bf9'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_DENOMINAZIONE', 'Denominazione partner entrante', NULL, 'TEXT', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 11:53:34.537', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('7a010a1b-7f3d-488e-8ffa-1814c687c9f8'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'EME_CHK_DEN_FIRMA_RL_DELEGATO', 'La richiesta è firmata dal Rappresentante Legale o Delegato', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-10-21 09:51:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('7a8466c6-1169-46f7-8872-de5be594c187'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, 'EME_RV_OLS_TITOLO', 'Titolo', NULL, 'TEXT', 'NO', 10, NULL, 'SELECT eoi.title FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-02-18 10:56:20.317', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('61c2a8ad-0ca9-499c-9ed4-0121dcd6e6db'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, 'EME_RV_OLS_NOME', 'Nome', NULL, 'TEXT', 'YES', 20, NULL, 'SELECT eoi.first_name FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-02-18 10:56:20.338', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('61cfbe7a-2e7d-400c-9f68-8e04833c1ca3'::uuid, 'fb81e64d-b1e0-4569-bc27-856612fa99d2'::uuid, 'EME_RV_KA121_AME_INT_REQ_PROL', 'Requested prolongation to 24 months ', NULL, 'HIDDEN_TEXT', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:19:57.867', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('7be60717-08e2-44c3-be4a-5489b690d028'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_DATA_DA', 'Data di ingresso', NULL, 'DATE', 'YES', 110, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.991', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('62f9e287-b16e-47ab-ac95-1af0686d73cd'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, 'EME_RV_CRO_CRL_TITOLO', 'Titolo', NULL, 'TEXT', 'NO', 20, NULL, 'SELECT eoi.title FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-01-27 10:13:07.376', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('7d1ba3ba-379f-4949-ba0d-40a3d1d3b326'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, 'EME_RV_CDO_CCB_ISTITUTO_BANCARIO', 'Istituto Bancario', NULL, 'HIDDEN_TEXT', 'YES', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 08:53:57.439', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('7d7bcbb9-8e74-467d-91c2-91613bb9d184'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'EME_RV_CMC_PU_MOTIVAZIONE', 'Motivazione (N.B. inserire indicazione se gli Obiettivi del progetto sono mantenuti o migliorati )', NULL, 'TEXT', 'YES', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 12:17:32.044', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('6436a698-6b89-4846-b0bb-07e55cd49069'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, 'EME_RV_CDO_CCB_IBAN_TU', 'Codice IBAN TU', NULL, 'TEXT', 'NO', 10, 'SELECT cd_iban as lable, cd_iban as value FROM eu_ang_ext_iban_tesoreria_unica where cd_iban like ''%TU%'' ORDER BY lable
', 'SELECT tess.cd_iban FROM eplusop.eu_ang_ext_organizzazioni eaeo JOIN eplusop.eu_ang_ext_iban_tesoreria_unica tess ON tess.id = eaeo.id_tesoreria_unica WHERE eaeo.oid = ''{oid}''', NULL, '^IT\d{2}[A-Z]{1}\d{10}TU[A-Z0-9]{10}$', 'L’IBAN inserito non risulta valido. Assicurati di non aver commesso errori di digitazione.', 'YES', '2026-03-23 12:30:13.756', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('64fb5094-8970-482c-a499-9659bc8db6cf'::uuid, '60650797-a202-401e-8357-96a2d1c80f97'::uuid, 'EME_RV_KA121_INT_AME_REQ_EXPL', 'Reduction request explanation', NULL, 'HIDDEN_TEXT', 'NO', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:24:25.731', NULL, 'NO', NULL, 'YES', 'NO', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('68363f64-435e-47aa-9375-810360ba3648'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, 'EME_RV_MAP_PDP_MOTIVAZIONE', 'Motivazione', NULL, 'TEXT', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 11:00:05.933', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('7e55f3ce-4aa5-4285-b343-697b532d802b'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'EME_RV_CMC_PU_PAESE', 'Paese', NULL, 'SELECT_QUERY', 'YES', 20, 'SELECT distinct veop.country_desc as label, veop.country_desc as value FROM eplusop.vw_eu_organisation_project AS veop where veop.role_code in (''APP'', ''PA'', ''CONSORTIA'') and veop.project_code = ''{project_code}''', NULL, NULL, NULL, NULL, 'YES', '2026-01-27 12:17:31.987', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('7fa4cdd8-347d-418f-8c0b-a66b4baa1b5d'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_OBIETTIVI', 'Accordo tra i partner (obbligatoria per ka2)', NULL, 'TEXT', 'NO', 130, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 12:04:02.979', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('697b4d35-5888-4b48-8b63-ba0e463e71a0'::uuid, '7b8dadc0-115e-4360-b5b9-d9c2af5d8fb7'::uuid, 'EME_CHK_MOD_ACCORDO_PARTNER', 'Risulta presente un accordo tra i partner', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:33:50.481', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('6b6810e0-8d74-4535-9615-74ddb18e1cbe'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, 'EME_RV_CRO_CRL_POSIZIONE', 'Posizione – (esempio: Responsabile Ufficio Mobilità per Studio)', NULL, 'TEXT', 'NO', 100, NULL, 'SELECT eoi.position FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-01-27 10:23:34.238', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('703a4bf2-3633-4fbd-a050-3fb12ac75fa1'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'EME_CHK_KA121_INT_AME_UNIT_COST_ITEMS', 'Verifica dati additional grant requested for unit cost items (EUR)', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:53:32.908', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'EME_CHK_PARERE_MOTIVAZIONE', 'Se negativo, indicare perché', NULL, 'HIDDEN_TEXT', 'YES', 60, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 14:14:01.147', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('12210b15-f712-48a3-987d-4df724dfdd0c'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, 'EME_RV_CDO_CIS_CITTA', 'Città', NULL, 'TEXT', 'YES', 30, NULL, 'SELECT veop.city FROM eplusop.vw_eu_organisation_project AS veop WHERE veop.oid = ''{oid}'' and veop.project_code = ''{project_code}'' and veop.role_code = ''APP'' AND veop.country_code in (''IT'', ''SM'')', NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.829', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('16475596-7299-47cf-bbae-8aed587e0c13'::uuid, '80ad86fc-8de8-4d39-a215-d4b2d50974bf'::uuid, 'EME_CHK_SUB_NOME_PARTNER_SUB', 'Denominazione partner entrante', NULL, 'TEXT', 'YES', 70, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('1f12ecc8-4849-494e-9c60-499edefaea8e'::uuid, '7654523b-676f-415e-8608-4992a5362f3c'::uuid, 'EME_CHK_CA_SPESE_PARTNER_USC', 'È indicato se il partner uscente ha sostenuto spese', NULL, 'BOOLEAN', 'NO', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:32:43.760', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('3ba32a51-8b91-4866-846b-8805c1495258'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, 'EME_RV_CRO_CRL_TELEFONO', 'Telefono', NULL, 'TEXT', 'YES', 60, NULL, 'SELECT eoi.telephone FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.920', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('609e97f1-a381-4dbf-81c9-c76a3c927c73'::uuid, '80ad86fc-8de8-4d39-a215-d4b2d50974bf'::uuid, 'EME_CHK_SUB_PAESE_PARTNER_SUB', 'Paese partner entrante', NULL, 'SELECT_QUERY', 'NO', 80, 'SELECT TRIM(amtn.nm_nazione) as lable, TRIM(amtn.nm_nazione) as value FROM eplusop.apl_mtd_trt_nazioni AS amtn order by value', NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('6986898c-87df-4d4a-bb56-26adf1f5f079'::uuid, '80ad86fc-8de8-4d39-a215-d4b2d50974bf'::uuid, 'EME_CHK_SUB_FL_DATA_SUB_COERENTE', 'Data ingresso coerente con decorrenza emendamento', NULL, 'BOOLEAN', 'NO', 117, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('69a893c8-fabb-4155-887b-1e87897a5b53'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, 'EME_RV_CDO_CCB_DICHIARO_ORS', 'Dichiaro che i dati in ORS sono stati aggiornati', NULL, 'BOOLEAN', 'YES', 1000, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-01-30 13:13:02.745', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('6e8e342c-2f1b-49d2-a765-98bca42303ae'::uuid, '80ad86fc-8de8-4d39-a215-d4b2d50974bf'::uuid, 'EME_CHK_SUB_FL_SUB_OID_VALIDO', 'OID partner entrante verificato su ORS', NULL, 'BOOLEAN', 'NO', 116, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('73f4f6a9-f373-4db2-8394-5bebcefb2414'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'EME_CHK_PARERE', 'Parere', NULL, 'SELECT_QUERY', 'YES', 20, 'SELECT ''Positivo'' AS lable, ''Positivo'' AS value UNION SELECT ''Negativo'', ''Negativo'';', NULL, NULL, NULL, NULL, 'YES', '2026-03-10 14:14:01.147', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('7fd2e3fb-e292-455e-aed8-d916d5b1c70e'::uuid, '7a87e60c-b31e-4795-810f-ab18910e06a9'::uuid, 'EME_CHK_SOS_OBIETTIVI', 'Gli obiettivi del progetto risultano mantenuti o migliorati', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:43:40.064', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('802d79b3-6d70-4294-9b81-74de56bfcf37'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'EME_RV_CMC_PU_OID', 'OID', NULL, 'SELECT_QUERY', 'YES', 30, 'SELECT distinct veop."oid" as label, veop."oid" as value FROM eplusop.vw_eu_organisation_project AS veop where veop.role_code in (''APP'', ''PA'', ''CONSORTIA'') and veop.project_code = ''{project_code}''', NULL, NULL, NULL, NULL, 'YES', '2026-01-27 12:17:32.005', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('81cfc47d-af37-472a-a78d-1d119e4d8474'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, 'EME_RV_MAP_CDIA_ACCORDO', 'Accordo tra i partner', NULL, 'TEXT', 'YES', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 10:56:35.137', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('89f3e679-a73d-486f-8824-ed6e2c98cc5c'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_FIRMA_RL', 'Il mandato è firmato dal rappresentante legale del partner entrante', NULL, 'BOOLEAN', 'NO', 60, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:44:59.272', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('8af422c3-1c89-4d5d-8085-860ee1b6ed3f'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, 'EME_RV_CRO_CRL_NOME', 'Nome', NULL, 'TEXT', 'YES', 30, NULL, 'SELECT eoi.first_name FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.920', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff03'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CCB_IBAN_COMMERCIALE', 'Codice IBAN commerciale', NULL, 'TEXT', 'NO', 80, NULL, ' select p.de_testo from ops_doc_documento_dinamico_parti p join ops_prg_cnt_accordo_convenzione_documenti acd on acd.id = p.id_entita join ops_prg_cnt_accordi_convenzioni ac on acd.id_accordo_convenzione = ac.id join eu_project ep on ep."uuid" = ac.id_progetto where 0 = 0 and p.db_bookmark = ''iban'' and acd.cd_tipo = ''MOD'' and ep.project_code = ''{project_code}''', NULL, '^[A-Z]{2}\d{2}[A-Z0-9]{10,30}$', 'L''IBAN inserito non risulta valido. Assicurati di non aver commesso errori di digitazione.', 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('8b0b385e-adb8-4c18-abb2-44754310a5a0'::uuid, '80ad86fc-8de8-4d39-a215-d4b2d50974bf'::uuid, 'EME_CHK_SUB_FL_SUB_ELEGGIBILE', 'Partner entrante eleggibile per la KA', NULL, 'BOOLEAN', 'NO', 115, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('8d879c30-6a42-41df-a2a3-ff4c778299b0'::uuid, 'a4307430-1b06-4ccb-8786-94e449bbab16'::uuid, 'EME_CHK_DEN_ORS_DENOMINAZIONE', 'I dati risultano coerenti con il sistema ORS', NULL, 'BOOLEAN', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 14:40:17.229', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff08'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'Nazione', NULL, 'SELECT_QUERY', 'YES', 140, 'SELECT TRIM(amtn.nm_nazione) as lable, TRIM(amtn.nm_nazione) as value FROM eplusop.apl_mtd_trt_nazioni AS amtn order by value', 'SELECT veop.country_desc FROM eplusop.vw_eu_organisation_project AS veop WHERE veop.oid = ''{oid}'' and veop.project_code = ''{project_code}'' and veop.role_code = ''APP'' AND veop.country_code in (''IT'', ''SM'')', 'ITALIA', NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('9bfbd0e1-a8ed-46eb-b460-2845c0c3363e'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, 'EME_RV_CDO_CIP_INDIRIZZO_PEC', 'Nuovo Indirizzo PEC', NULL, 'TEXT', 'YES', 10, NULL, 'SELECT eaeo.ml_pec FROM eplusop.eu_ang_ext_organizzazioni eaeo WHERE eaeo.oid = ''{oid}''', NULL, '[^\s@]+@[^\s@]+$', 'Assicurarsi che sia presente il carattere @ e nessuno spazio', 'YES', '2026-01-23 16:53:08.887', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('8c047efb-7066-4069-87e9-3027f3804abd'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, 'EME_RV_MAP_CDIA_MESI', 'Durata in mesi del Progetto', NULL, 'TEXT', 'NO', 25, NULL, 'SELECT CAST(p.duration_in_months AS TEXT) FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}'' LIMIT 1', NULL, '^\d+$', 'Il numero di mesi non può essere negativo', 'YES', '2026-01-27 10:53:38.763', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('9ffdbd08-2b23-4308-a575-3bbc4cf0b161'::uuid, 'a4307430-1b06-4ccb-8786-94e449bbab16'::uuid, 'EME_CHK_DEN_DOCUMENTO_SUPPORTO', 'È presente documentazione a supporto', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 10:21:33.984', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('a152beed-0d70-4c13-9754-181b7353f52c'::uuid, '7654523b-676f-415e-8608-4992a5362f3c'::uuid, 'EME_CHK_CA_COERENZA_DATE', 'Le date risultano coerenti', NULL, 'BOOLEAN', 'NO', 90, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:32:43.831', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('8ca662c5-f0b3-47d1-a5ae-bd48ec9d5be7'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, 'EME_RV_CDO_CIS_DICHIARO_ORS', 'Dichiaro che i dati in ORS sono stati aggiornati', NULL, 'BOOLEAN', 'YES', 1000, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-01-23 16:53:08.829', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('a483a439-5671-434f-9658-36670fab6f41'::uuid, 'b2e41fd7-6b6d-4663-b6e0-4977b33ecc8b'::uuid, 'EME_CHK_KA210_MOTIVAZIONE', 'È riportata una motivazione valida', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:14:08.776', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff09'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CIS_PROVINCIA', 'Provincia', NULL, 'SELECT_QUERY', 'YES', 150, 'SELECT amtp.cd_sigla as label, TRIM(amtp.nm_provincia) as value FROM eplusop.apl_mtd_trt_province AS amtp order by TRIM(amtp.nm_provincia)', NULL, NULL, NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('8d3e1e12-23ff-46b5-a7cd-02b191128093'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_TELEFONO_PC', 'Telefono Persona di Contatto', NULL, 'TEXT', 'YES', 100, NULL, NULL, NULL, '^[+]?[0-9\s-]{8,20}$', 'Inserisci un numero di telefono valido (8-20 caratteri, può includere +, spazi e trattini)', 'YES', '2026-01-27 11:53:34.700', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('9047f918-22e8-40b2-a071-3d6305402f76'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, 'EME_RV_KA220_ACCORDO', 'Accordo', NULL, 'TEXT', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.107', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('90b243a2-93a4-4b84-9fea-fd5cd78a1d5f'::uuid, '80ad86fc-8de8-4d39-a215-d4b2d50974bf'::uuid, 'EME_CHK_SUB_DATA_SUBENTRO', 'Data di ingresso', NULL, 'DATE', 'NO', 100, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('9740402e-747a-4766-a927-6f382dc4d681'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_DENOM_PARTNER_SUB', 'È riportata la denominazione del partner entrante', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:44:29.856', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('8d473d8d-81bc-4f08-97e3-8d58a4958edb'::uuid, 'eef53a64-6230-431d-a191-bd6c0e1a307c'::uuid, 'EME_CHK_PEC_VALIDA', 'L’indirizzo PEC risulta valido', NULL, 'BOOLEAN', 'NO', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 16:07:08.646', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('979ed9db-6ed3-4557-aedb-c4d3d180942a'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_NOME_RL', 'Nome Rappr.Legale', NULL, 'TEXT', 'YES', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 11:53:34.596', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('97ce8d86-6780-4aae-b2a4-7a5fac8f43d4'::uuid, '1456dfdd-11d9-40e4-9809-54f9db6583e7'::uuid, 'EME_CHK_FM_ALLEGATI', 'Sono presenti eventuali allegati validi', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:46:07.919', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('97fe66ed-ac48-4da2-9e8c-64f90a902e86'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, 'EME_RV_MAP_SDP_DURATA_SOSPENSIONE', 'Data inizio sospensione', NULL, 'DATE', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.157', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff01'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CIP_INDIRIZZO_PEC', 'Indirizzo PEC', NULL, 'TEXT', 'YES', 60, NULL, 'SELECT eaeo.ml_pec FROM eplusop.eu_ang_ext_organizzazioni eaeo WHERE eaeo.oid = ''{oid}''', NULL, '[^\s@]+@[^\s@]+$', 'Assicurarsi che sia presente il carattere @ e nessuno spazio', 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff02'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CCB_IBAN_TU', 'Codice IBAN TU', NULL, 'TEXT', 'NO', 70, 'SELECT cd_iban as lable, cd_iban as value FROM eu_ang_ext_iban_tesoreria_unica where cd_iban like ''%TU%'' ORDER BY lable', 'SELECT tess.cd_iban FROM eplusop.eu_ang_ext_organizzazioni eaeo JOIN eplusop.eu_ang_ext_iban_tesoreria_unica tess ON tess.id = eaeo.id_tesoreria_unica WHERE eaeo.oid = ''{oid}''', NULL, '^IT\d{2}[A-Z]{1}\d{10}TU[A-Z0-9]{10}$', 'L''IBAN inserito non risulta valido. Assicurati di non aver commesso errori di digitazione.', 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('9b6c8201-8109-4685-9599-b6c114659c91'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, 'EME_RV_OLS_POSIZIONE', 'Posizione', NULL, 'TEXT', 'NO', 90, NULL, 'SELECT eoi.position FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-02-18 10:56:20.533', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff0b'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CIS_VIA', 'Indirizzo', NULL, 'TEXT', 'YES', 170, NULL, 'SELECT veop.street FROM eplusop.vw_eu_organisation_project AS veop WHERE veop.oid = ''{oid}'' and veop.project_code = ''{project_code}'' and veop.role_code = ''APP'' AND veop.country_code in (''IT'', ''SM'')', NULL, NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d68c90e4-2684-4ed7-bc6c-c7f8b52193ba'::uuid, '8a3cb782-96ec-4776-a393-e49af9799416'::uuid, 'EME_CHK_RL_NOME', 'È riportato il nuovo nome', NULL, 'BOOLEAN', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 10:49:32.577', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff0c'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CIS_CIVICO', 'Civico', NULL, 'TEXT', 'YES', 180, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('bb39fb24-588b-41a0-aad0-293d3e037b08'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, 'EME_RV_CEES_EED_DATA_DA', 'Data di ingresso', NULL, 'DATE', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.074', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff0d'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CIS_CAP', 'CAP ', NULL, 'TEXT', 'YES', 190, NULL, 'SELECT veop.postal_code FROM eplusop.vw_eu_organisation_project AS veop WHERE veop.oid = ''{oid}'' and veop.project_code = ''{project_code}'' and veop.role_code = ''APP'' AND veop.country_code in (''IT'', ''SM'')', NULL, NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('aaca9bb0-93f9-43f7-846b-16c39e0ba637'::uuid, '3182be25-0eb2-4eaf-8e67-acba9a952d60'::uuid, 'EME_CHK_REF_NOME', 'È riportato il nuovo nome', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 11:22:09.860', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('ace02817-8446-419e-9c37-0b5f6de6a33c'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, 'EME_RV_CEES_EE_DENOMINAZIONE', 'Denominazione organizzazione entrante', NULL, 'TEXT', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.049', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('bef1e5e8-800f-4928-855f-c230e2735058'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, 'EME_RV_MAP_SDP_MOTIVAZIONE', 'Motivazione (N.B. inserire indicazione se gli Obiettivi del progetto sono mantenuti o migliorati)', NULL, 'TEXT', 'YES', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 11:04:58.846', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c667f875-d0a2-4b6b-a7cb-1d3f2ec2a61b'::uuid, '1974bf0b-58d9-4f28-9489-8e861480a866'::uuid, 'EME_CHK_OLS_KA1_COGNOME', 'È riportato il nuovo cognome', NULL, 'BOOLEAN', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 11:39:27.727', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c9e95a77-88e1-4ff7-8ffc-b467055d6da3'::uuid, '4c975136-e001-4256-b0ea-8294a7bd5d3f'::uuid, 'EME_CHK_SUB_MOTIVAZIONE_SUBENTRO', 'La motivazione di ingresso risulta valida', NULL, 'BOOLEAN', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:59:05.377', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('cff0aa98-4d4f-4a47-bd72-959a06ebe2a0'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CAO_DICHIARO_ORS', 'Dichiaro che i dati in ORS sono stati aggiornati', NULL, 'BOOLEAN', 'YES', 1000, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-01-23 16:53:08.873', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('b1938559-0c20-4143-9871-d140782da6c9'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CAO_CODICE_FISCALE', 'codice fiscale', NULL, 'TEXT', 'NO', 10, NULL, 'SELECT eaeo.cd_codice_fisc_piva FROM eplusop.eu_ang_ext_organizzazioni eaeo WHERE eaeo.oid = ''{oid}''', NULL, '^\d{11}$', 'Codice fiscale non valido. Per le organizzazioni sono richieste 11 cifre numeriche.', 'YES', '2026-01-23 16:53:08.873', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('b3529a6a-d381-4930-9f35-7a804504799b'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, 'EME_RV_CRO_CRL_COGNOME', 'Cognome', NULL, 'TEXT', 'YES', 40, NULL, 'SELECT eoi.last_name FROM eplusop.eu_organisation_individual eoi', NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.920', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('b5f594d2-115e-476b-82b0-403d870e3f10'::uuid, '57ffbdb1-b942-44d7-9521-e88cecf42a2a'::uuid, 'EME_CHK_RIN_FL_RINUNCIA_SEMPLICE', 'Rinuncia del partner senza sostituzione', NULL, 'BOOLEAN', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c6c6c55e-6412-49d4-84c7-c86b8da8edf0'::uuid, '3182be25-0eb2-4eaf-8e67-acba9a952d60'::uuid, 'EME_CHK_REF_DATA_SERVIZIO', 'È riportata la nuova data di presa di servizio', NULL, 'BOOLEAN', 'YES', 50, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 11:22:09.945', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('cacfc9bf-fbfe-45bb-89cc-cb04ef9fa6f1'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, 'EME_RV_CDO_CD_DICHIARO_ORS', 'Dichiaro che i dati in ORS sono stati aggiornati', NULL, 'BOOLEAN', 'YES', 1000, NULL, NULL, 'NO', NULL, NULL, 'YES', '2026-01-23 16:53:08.767', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d927e59c-2b46-4053-a254-2b68b3576170'::uuid, 'ca6207e7-bd87-43be-a7b2-750781ed0c90'::uuid, 'EME_CHK_PU_NOME_PARTNER_USCENTE', 'Denominazione partner uscente', NULL, 'TEXT', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('b2c3d4e5-f6a7-4b5c-9d0e-1f2a3b4c5d6e'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, 'EME_RV_MAP_PDP_DATA_FINE', 'Nuova Data Fine Progetto', NULL, 'DATE', 'NO', 20, NULL, 'SELECT TO_CHAR(p.project_start_date + p.duration_in_months * INTERVAL ''1 month'' - INTERVAL ''1 day'', ''DD/MM/YYYY'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}'' LIMIT 1', NULL, NULL, NULL, 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c2ae889c-1f25-40db-a49a-bae13fb96071'::uuid, '7a87e60c-b31e-4795-810f-ab18910e06a9'::uuid, 'EME_CHK_SOS_DATA_INIZIO', 'La data di inizio sospensione rientra nelle date di progetto pianificate', NULL, 'BOOLEAN', 'NO', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:43:40.010', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c6dbf202-edb3-4d94-99d9-3113dc88497d'::uuid, '60650797-a202-401e-8357-96a2d1c80f97'::uuid, 'EME_RV_KA121_INT_AME_REDU_AMOUNTS', 'Requested reduction amount (EUR)', NULL, 'HIDDEN_TEXT', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-04-03 11:24:25.714', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('cbcca5f1-5ce9-4aa6-a8cf-2f23f2eff692'::uuid, '8a3cb782-96ec-4776-a393-e49af9799416'::uuid, 'EME_CHK_RL_MAIL', 'È riportata la nuova e-mail', NULL, 'BOOLEAN', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 10:49:32.632', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d058b71f-7add-44ee-b7d8-837102c1896b'::uuid, '5f31790e-8859-47ef-b8a6-b93f97dc8bfb'::uuid, 'EME_CHK_PAR_FIRMA_RAPP', 'La richiesta è firmata dal rappresentante legale', NULL, 'BOOLEAN', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:44:29.897', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d9a63f7b-a54a-4854-83d8-a59fc650a123'::uuid, 'a4307430-1b06-4ccb-8786-94e449bbab16'::uuid, 'EME_CHK_DEN_DENOMINAZIONE_PRESENTE', 'È riportata la nuova denominazione', NULL, 'BOOLEAN', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-09 10:21:33.984', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('b81362e7-bbd8-45f1-9591-7e9934e0129f'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'Intestatario del conto coincidente con l’Organizzazione beneficiario', NULL, 'BOOLEAN', 'NO', 40, NULL, NULL, 'YES', NULL, NULL, 'YES', '2026-01-23 16:53:08.902', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('b93fdd93-45b8-42ab-899f-71f17b95595f'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, 'EME_RV_KA220_MOTIVAZIONE', 'Motivazione', NULL, 'TEXT', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.107', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c30a0c6f-8511-48c9-aebf-aee3375972e4'::uuid, '1974bf0b-58d9-4f28-9489-8e861480a866'::uuid, 'EME_CHK_OLS_KA1_MAIL', 'È riportata la nuova e-mail', NULL, 'BOOLEAN', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 11:39:27.763', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('c9501d45-6976-45c1-b9cb-a4ac256f6e99'::uuid, '7b8dadc0-115e-4360-b5b9-d9c2af5d8fb7'::uuid, 'EME_CHK_MOD_DATA_FINE', 'La nuova data di fine progetto rientra nella data limite prevista dal calendario europeo', NULL, 'BOOLEAN', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:33:50.445', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('cdc6c30e-d588-4608-9069-1082b7a5089c'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'EME_RV_CMC_PU_DATA', 'Data di rinuncia', NULL, 'DATE', 'YES', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 12:17:32.026', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('cfcd240b-7a16-4b84-b880-bfd98e4a5e42'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_OID', 'OID partner entrante', NULL, 'TEXT', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 11:53:34.576', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d142e8e2-5ff5-4ef0-8a70-8443b7b2a356'::uuid, '8a3cb782-96ec-4776-a393-e49af9799416'::uuid, 'EME_CHK_RL_TELEFONO', 'È riportato il nuovo numero di telefono', NULL, 'BOOLEAN', 'YES', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 10:49:32.661', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d256915c-c438-4575-894c-20661c940373'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, 'EME_RV_REF_DATA_DI_SERVIZIO', 'Data di presa servizio ', NULL, 'DATE', 'NO', 100, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-18 10:47:31.726', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d52cd161-aed5-48e4-86c2-d3c900a0f69c'::uuid, '8a3cb782-96ec-4776-a393-e49af9799416'::uuid, 'EME_CHK_RL_COGNOME', 'È riportato il nuovo cognome', NULL, 'BOOLEAN', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 10:49:32.604', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('d9e59bc4-4cd0-45d7-bf2a-55799f1718bc'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, 'EME_RV_MAP_CDIA_DATA_INIZIO', 'Nuova data inizio attività (data inizio progetto) ', NULL, 'DATE', 'YES', 10, NULL, 'SELECT TO_CHAR(eu_project.project_start_date, ''DD/MM/YYYY'')
FROM eplusop.eu_project
WHERE eu_project.project_code = ''{project_code}''
LIMIT 1', NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.121', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('db0d1f8a-6ae1-4698-a758-e8aaa9eaeaf6'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, 'EME_RV_MAP_SDP_MESI_SOSPESI', 'Numero di mesi sospensione attività', NULL, 'NUMBER', 'NO', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-27 11:04:58.828', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e189b319-c41d-421f-b588-1ab83097f3c2'::uuid, '620ecf4b-b840-4b18-95d1-581419a0c7f0'::uuid, 'EME_CHK_MOD_NUOVA_DURATA', 'La nuova durata del progetto rispetta i limiti previsti dal programma', NULL, 'BOOLEAN', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:39:47.040', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('f2a34e6f-569c-47fc-a61f-0ccf5b7150bf'::uuid, '57ffbdb1-b942-44d7-9521-e88cecf42a2a'::uuid, 'EME_CHK_RIN_FL_TIPO_RICHIESTA_VALIDO', 'Tipologia richiesta coerente (una sola opzione selezionata)', NULL, 'BOOLEAN', 'YES', 25, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('f8f50912-94ba-4f0c-b28f-5ff82116ff27'::uuid, 'b2e41fd7-6b6d-4663-b6e0-4977b33ecc8b'::uuid, 'EME_CHK_KA210_ACCORDO', 'Risulta presente l’accordo tra i partner', NULL, 'BOOLEAN', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:14:08.795', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('f975b6d3-d90a-47a9-bb31-c177d8b52bb9'::uuid, 'ca6207e7-bd87-43be-a7b2-750781ed0c90'::uuid, 'EME_CHK_PU_PAESE_PARTNER_USCENTE', 'Paese partner uscente', NULL, 'TEXT', 'YES', 40, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('f98c86c9-4df5-4b4a-8ea6-4ac16f776333'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, 'EME_RV_REF_TELEFONO', 'Telefono', NULL, 'TEXT', 'YES', 50, NULL, 'SELECT eoi.telephone FROM eplusop.eu_organisation_individual eoi WHERE eoi.project_code = ''{project_code}'' AND eoi.organisation_id = (SELECT veop.organisation_id FROM eplusop.vw_eu_organisation_project veop WHERE veop.oid = ''{oid}'' AND veop.project_code = ''{project_code}'' LIMIT 1) AND (eoi.is_primary_contact_person = ''Y'' OR eoi.erasmus_coordinator_code IS NOT NULL) AND (eoi.is_deleted IS NULL OR eoi.is_deleted = 0) LIMIT 1', NULL, NULL, NULL, 'YES', '2026-02-18 10:47:31.641', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('fa4bc992-200f-4d0e-9f27-bca6082d0af6'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, 'EME_RV_CEES_EU_MOTIVAZIONE', 'Motivazione', NULL, 'TEXT', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.005', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('fa4dc381-b834-4d5c-b7cc-443741d82d5b'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, 'EME_RV_CDO_CIS_CAP', 'CAP ', NULL, 'TEXT', 'YES', 40, NULL, 'SELECT veop.postal_code FROM eplusop.vw_eu_organisation_project AS veop WHERE veop.oid = ''{oid}'' and veop.project_code = ''{project_code}'' and veop.role_code = ''APP'' AND veop.country_code in (''IT'', ''SM'')', NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.829', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('fc475b1b-270b-4526-911f-cfb726eebb09'::uuid, '30120099-1cec-4772-a71e-2c95d26dcd72'::uuid, 'EME_CHK_OID_ORS', 'I dati risultano coerenti con il sistema ORS', NULL, 'BOOLEAN', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-10 14:31:47.362', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('fd9ce48d-ffd5-4b12-a092-6cb02f038bdb'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, 'EME_RV_CDO_CIS_PROVINCIA', 'Provincia', NULL, 'SELECT_QUERY', 'YES', 20, 'SELECT amtp.cd_sigla as label, TRIM(amtp.nm_provincia) as value FROM eplusop.apl_mtd_trt_province AS amtp order by TRIM(amtp.nm_provincia)', NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:08.829', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('f1e2d3c4-b5a6-4e7f-8d9e-0f1a2b3c4d5e'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'EME_CHK_NUMERO_EMENDAMENTO', 'Numero emendamento', NULL, 'TEXT', 'YES', 50, NULL, NULL, NULL, '^[0-9]+$', 'Inserire un numero valido', 'YES', '2026-11-09 00:00:00.000', NULL, 'NO', NULL, 'YES', 'NO', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e1c25eec-c982-4ee2-8a70-4e83973a854b'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'EME_RV_CDO_CO_NUOVO_OID', 'OID', NULL, 'TEXT', 'YES', 50, NULL, 'SELECT veop.oid FROM eplusop.vw_eu_organisation_project AS veop WHERE veop.oid = ''{oid}''  and veop.project_code = ''{project_code}''  and veop.role_code = ''APP''  AND veop.country_code in (''IT'', ''SM'')', NULL, '^E[0-9]{8}$', 'Il codice OID deve iniziare con la lettera E seguita da 8 caratteri numerici', 'YES', '2026-10-23 00:00:00.000', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('e5cf9ce5-8b98-46b8-a5fe-fb55f3ca2599'::uuid, 'ab37f546-282d-4251-810a-a0128e53a156'::uuid, 'EME_CHK_EU_MOTIVAZIONE', 'È riportata una motivazione valida per l’eliminazione dell’organizzazione', NULL, 'BOOLEAN', 'YES', 10, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 14:55:12.423', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('dba4d861-a352-4354-9b15-4b87a45e08eb'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, 'EME_RV_EU_PROGETTI', 'Codice Progetto', NULL, 'TEXT', 'YES', 10, NULL, NULL, '{project_code}', NULL, NULL, 'YES', '2026-02-24 22:16:58.750', NULL, 'NO', NULL, 'NO', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('eb5ce367-3a5d-46fb-b171-d0bf6cf09bcb'::uuid, 'ca6207e7-bd87-43be-a7b2-750781ed0c90'::uuid, 'EME_CHK_PU_FL_RINUNCIA_MOTIVATA', 'Motivazione della rinuncia adeguata', NULL, 'BOOLEAN', 'YES', 66, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-23 16:02:07.576', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('ec94b884-b918-4acf-9c03-f3d657902ecb'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, 'EME_RV_OLS_DATA_DI_SERVIZIO', 'Data di presa servizio ', NULL, 'DATE', 'NO', 100, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-02-18 10:56:20.549', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('ecd5ee3d-353c-4bc3-99de-b696efdb3349'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_MAIL_RL', 'Mail Rappr.Legale', NULL, 'TEXT', 'YES', 60, NULL, NULL, NULL, '^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$', 'Inserisci un indirizzo email valido', 'YES', '2026-01-27 11:53:34.632', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('ef7f3738-8ba4-4ec9-85cd-3fc9773a4f7a'::uuid, 'dcd9ecf2-117d-430a-a64d-6d91b49bbfb9'::uuid, 'EME_CHK_KA220_ACCORDO', 'Risulta presente l’accordo tra i partner', NULL, 'BOOLEAN', 'YES', 20, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-03-11 15:18:34.565', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);
INSERT INTO cmp_ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare, fl_da_visualizzare, fl_multiriga, nr_max_caratteri)
VALUES('ff945fc9-1a3e-4785-88e6-5f6673c57614'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'EME_RV_CMC_PE_PAESE', 'Paese partner entrante', NULL, 'SELECT_QUERY', 'YES', 20, 'SELECT TRIM(amtn.nm_nazione) as lable, TRIM(amtn.nm_nazione) as value FROM eplusop.apl_mtd_trt_nazioni AS amtn order by value', NULL, NULL, NULL, NULL, 'YES', '2026-01-27 11:53:34.558', NULL, 'NO', NULL, 'YES', 'YES', 'NO', NULL);

-- TEST source: estrazioni_test/05_ops_chk_mtd_campo_rule.sql (66 INSERT)
DROP TABLE IF EXISTS pg_temp.cmp_ops_chk_mtd_campo_rule;
CREATE TEMP TABLE cmp_ops_chk_mtd_campo_rule (LIKE eplusop.ops_chk_mtd_campo_rule INCLUDING DEFAULTS) ON COMMIT PRESERVE ROWS;
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('65b93f40-fcbb-4965-a30e-dc89dc0b16a2'::uuid, '12210b15-f712-48a3-987d-4df724dfdd0c'::uuid, 'EME_RV_CDO_CIS_NAZIONE', '!=ITALIA', 'TEXT', NULL, 'YES', 2, '2026-02-03 12:26:28.837', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('a84db818-2a42-454b-96f5-354f690be246'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, 'EME_CHK_PARERE', 'Positivo', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-03-17 10:55:05.977', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('4112592e-f156-437f-b530-e46a5fc26e6b'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, 'EME_CHK_PARERE', 'Negativo', 'TEXT', NULL, 'YES', 2, '2026-03-17 10:55:05.996', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('5a8f20f5-90c5-4377-88bc-b10f05e96a30'::uuid, NULL, NULL, 'AT_LEAST_ONE_OF(EME_RV_CDO_CCB_IBAN_TU,EME_RV_CDO_CCB_IBAN_COMMERCIALE)', 'BOOLEAN', 'Compilare almeno uno tra: Tesoreria Unica o IBAN commerciale', 'NO', 10, '2026-10-15 14:13:52.235', NULL, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('184c419c-cbd5-4a63-a05c-2a5b5f5c6b18'::uuid, '0e3b3281-c809-4f2c-b1b2-4f0ff4fa910f'::uuid, NULL, 'ALERT_IF_EXCEEDS_PROJECT_END', 'TEXT', 'CASE WHEN TO_DATE(:EME_RV_MAP_CDIA_DATA_FINE, ''YYYY-MM-DD'') > p.project_end_date THEN ''ATTENZIONE: La nuova data fine attività ('' || TO_CHAR(TO_DATE(:EME_RV_MAP_CDIA_DATA_FINE, ''YYYY-MM-DD''), ''DD/MM/YYYY'') || '') supera la data fine del progetto ('' || TO_CHAR(p.project_end_date, ''DD/MM/YYYY'') || ''). La durata del progetto non può essere modificata.'' ELSE NULL END', 'NO', 100, '2026-10-23 00:00:00.000', NULL, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('e1f2d3c4-b5a6-4e7f-8d9e-0f1a2b3c4d5f'::uuid, 'f1e2d3c4-b5a6-4e7f-8d9e-0f1a2b3c4d5e'::uuid, 'EME_CHK_PARERE', 'Positivo', 'TEXT', NULL, 'YES', 20, '2026-11-09 00:00:00.000', NULL, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('563de1b9-2f19-4777-9c73-6a06e58e785d'::uuid, '5f622b0a-1138-41c5-8181-c6cae0eb1124'::uuid, 'EME_CHK_PARERE', 'Negativo', 'HIDDEN_TEXT', NULL, 'NO', 2, '2026-03-17 10:55:05.996', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('603951ca-c73c-4286-a987-343c72e1f5cd'::uuid, '97fe66ed-ac48-4da2-9e8c-64f90a902e86'::uuid, 'EME_RV_MAP_SDP_DURATA_SOSPENSIONE', '<=FIELD:EME_RV_MAP_SDP_RIPRESA_ATTIVITA', 'DATE', NULL, 'YES', 1, '2026-07-15 16:22:29.717', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('d18e795e-dac7-43fb-8b08-0563bcaac380'::uuid, '191c2d16-e285-41a6-8730-03003df90c86'::uuid, 'EME_RV_MAP_SDP_RIPRESA_ATTIVITA', '>=FIELD:EME_RV_MAP_SDP_DURATA_SOSPENSIONE', 'DATE', NULL, 'YES', 1, '2026-07-15 16:22:29.717', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('df0d964b-787d-45da-aec5-b55938f7f7c5'::uuid, 'abdc2730-06e2-4881-ad6a-9b8c9ad63ea6'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('3ef16252-252d-4bff-b2ac-3aed0db42528'::uuid, 'abdc2730-06e2-4881-ad6a-9b8c9ad63ea6'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('ea225b2a-6939-4b16-8a1d-7e09318b4650'::uuid, '5fd55b0f-9168-4be6-8abf-1ac25cf062cd'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('0acabce1-198d-43f2-ba18-f2e5fabb798c'::uuid, '8228cc66-2893-40e2-a3f6-d35435c943cd'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('6609e5ea-8b89-47a4-b98b-356cbc78e39a'::uuid, '8228cc66-2893-40e2-a3f6-d35435c943cd'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('9b4d5372-a8e3-4ba7-aa4e-ac6a34e6a1cf'::uuid, '920e4adc-5af3-497d-8786-39c49792c6af'::uuid, 'RIP_PER_CHK_KA220_HED_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('701d67cc-61db-4488-8b23-9988aa0bb625'::uuid, '920e4adc-5af3-497d-8786-39c49792c6af'::uuid, 'RIP_PER_CHK_KA220_HED_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('fc635797-739d-4c53-b0e7-9ca0e6035cbc'::uuid, 'ce23502d-8914-499c-bcad-02ff1f946293'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('15af7475-5650-486f-8095-840d0e8ab68f'::uuid, 'd2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, 'RIP_ACC_PRG_CHK_KA220_GIUDIZIO_SITO_WEB', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('1aafc878-757e-491d-9aeb-fb3404e10a1a'::uuid, 'e7f2cf6d-6909-484c-9aa0-80159738daff'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_SITO_WEB', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('4a19501e-ffa6-4f95-8851-222ddc637cf2'::uuid, '68bd6901-4746-42f2-afe7-24b2366b8d35'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_SITO_WEB', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('4f7cc22d-79bc-4eed-bb95-14dccf87d6f2'::uuid, 'f95a8d15-b7e6-443c-b9d5-3ca2557d2ae4'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_ELEMENTI_POSITIVI', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('b946b89c-efc6-4a2a-b388-7da33345e008'::uuid, 'f95a8d15-b7e6-443c-b9d5-3ca2557d2ae4'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_ELEMENTI_POSITIVI', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('abe2595d-ebb7-4ab1-a3be-e2cdd6623013'::uuid, 'c246aaec-e366-40cd-9021-19954056a205'::uuid, 'RIP_ACC_PRG_CHK_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('dcb70dfb-65ad-4547-8b65-23f93aec2718'::uuid, 'c246aaec-e366-40cd-9021-19954056a205'::uuid, 'RIP_ACC_PRG_CHK_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('371d481a-342f-464c-bfee-41cd37d7bb03'::uuid, 'd2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_SITO_WEB', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('5b4f40f7-db64-43b0-b9ce-6270bec5a658'::uuid, 'd2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_SITO_WEB', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('373417e0-bb94-401a-b6b2-df431900a99e'::uuid, '5fd55b0f-9168-4be6-8abf-1ac25cf062cd'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('e8af9cb7-ce9e-4f32-bc28-dd40e576ac89'::uuid, 'ce23502d-8914-499c-bcad-02ff1f946293'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('f09f40ec-66ae-4a30-a3bf-78cfb99246a9'::uuid, 'd2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, 'RIP_ACC_PRG_CHK_KA220_GIUDIZIO_SITO_WEB', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('38c2f211-a2d9-4502-92ac-faec6f809784'::uuid, 'e7f2cf6d-6909-484c-9aa0-80159738daff'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_SITO_WEB', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('f9a03686-5894-4a28-83a2-391aff62db1d'::uuid, '68bd6901-4746-42f2-afe7-24b2366b8d35'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_SITO_WEB', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('0badae38-1126-4bef-8b76-229f898c3b01'::uuid, 'a73db055-58b9-4dbd-8723-5fb6af69558b'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('af942098-3e3b-414b-8853-ec683a275d83'::uuid, 'a73db055-58b9-4dbd-8723-5fb6af69558b'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('4e88b200-623c-40d7-9dfa-ec491123e102'::uuid, '0ab41f4b-a701-41b7-9427-7ea139d7386f'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('61a41c4f-559a-4289-a41a-7178b4399c0b'::uuid, '0ab41f4b-a701-41b7-9427-7ea139d7386f'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('08582827-5608-4332-80bb-1b5b0f72979b'::uuid, '920e4adc-5af3-497d-8786-39c49792c6af'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('29bb71e1-04e5-4108-a944-7eb4a26a69d3'::uuid, '427df0c0-63e8-497b-a002-9471bf782581'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('595173c6-6453-496d-946d-18f3ec86d5d3'::uuid, 'c4809799-36de-4470-b2de-11f71ed87d57'::uuid, 'RIP_PER_CHK_KA171_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('055743f5-ae1b-41c0-9d06-c9e81ee90f2f'::uuid, 'c4809799-36de-4470-b2de-11f71ed87d57'::uuid, 'RIP_PER_CHK_KA171_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('a4a1e0d8-8116-4d85-8284-cf5be2ec12a9'::uuid, 'fd9ce48d-ffd5-4b12-a092-6cb02f038bdb'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'ITALIA', 'SELECT_QUERY', 'SELECT amtp.cd_sigla as lable, TRIM(amtp.nm_provincia) as value
     FROM eplusop.apl_mtd_trt_province amtp
     ORDER BY lable', 'YES', 1, '2026-02-03 12:24:38.080', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('231cf0c5-8829-4d2c-a638-67a56dd097b5'::uuid, 'fd9ce48d-ffd5-4b12-a092-6cb02f038bdb'::uuid, 'EME_RV_CDO_CIS_NAZIONE', '!=ITALIA', 'TEXT', NULL, 'YES', 2, '2026-02-03 12:24:38.159', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('5adec96f-96d9-4bed-92f5-2e2637935174'::uuid, '5f622b0a-1138-41c5-8181-c6cae0eb1124'::uuid, 'EME_CHK_PARERE', 'Positivo', 'TEXT', NULL, 'YES', 1, '2026-03-17 10:55:05.977', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('e862b6b1-8ecc-4a90-8444-2d8fe9fdd93f'::uuid, 'fa4dc381-b834-4d5c-b7cc-443741d82d5b'::uuid, 'EME_RV_CDO_CIS_NAZIONE', '!=ITALIA', 'TEXT', NULL, 'YES', 2, '2026-02-03 12:26:28.867', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('131fa343-df65-4e8f-a5ff-b56e86ecfad3'::uuid, 'db0d1f8a-6ae1-4698-a758-e8aaa9eaeaf6'::uuid, NULL, '>=0', 'BOOLEAN', 'I mesi di sospensione non possono essere negativi', 'NO', 5, '2026-10-15 18:10:54.234', NULL, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('296cd093-0ed5-4da7-946c-0d4969ead187'::uuid, '12210b15-f712-48a3-987d-4df724dfdd0c'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'ITALIA', 'SELECT_QUERY', 'SELECT TRIM(amtc.nm_comune) as lable, TRIM(amtc.nm_comune) as value FROM eplusop.apl_mtd_trt_comuni amtc WHERE amtc.cd_provincia = :EME_RV_CDO_CIS_PROVINCIA ORDER BY value', 'YES', 1, '2026-02-03 12:26:28.820', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('5a8f20f5-90c5-4377-88bc-b10f05e96a31'::uuid, NULL, NULL, 'AT_LEAST_ONE_OF(EME_RV_CDO_CCB_IBAN_TU,EME_RV_CDO_CCB_IBAN_COMMERCIALE)', 'BOOLEAN', 'Compilare almeno uno tra: Tesoreria Unica o IBAN commerciale', 'NO', 10, '2026-10-15 14:13:52.235', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('6f3ebef4-6486-4f1c-81ba-9c098d810930'::uuid, NULL, NULL, 'AT_LEAST_ONE_OF(EME_RV_CDO_CAO_CODICE_FISCALE,EME_RV_CDO_CAO_NATURA_GIURIDICA,EME_RV_CDO_CAO_RAGIONE_SOCIALE,EME_RV_CDO_CO_NUOVO_OID)', 'BOOLEAN', 'Compilare almeno uno tra: Codice Fiscale, Natura Giuridica o Ragione Sociale, Nuovo OID', 'NO', 10, '2026-10-15 15:40:52.577', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff13'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff0d'::uuid, 'EME_RV_CDO_CIS_NAZIONE', '!=ITALIA', 'TEXT', NULL, 'YES', 2, '2026-10-23 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff11'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff09'::uuid, 'EME_RV_CDO_CIS_NAZIONE', '!=ITALIA', 'TEXT', NULL, 'YES', 2, '2026-10-23 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff12'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff0a'::uuid, 'EME_RV_CDO_CIS_NAZIONE', '!=ITALIA', 'TEXT', NULL, 'YES', 2, '2026-10-23 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff14'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff0a'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'ITALIA', 'SELECT_QUERY', 'SELECT TRIM(amtc.nm_comune) as lable, TRIM(amtc.nm_comune) as value FROM eplusop.apl_mtd_trt_comuni amtc WHERE amtc.cd_provincia = :EME_RV_CDO_CIS_PROVINCIA ORDER BY value', 'YES', 1, '2026-10-23 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff15'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff0d'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'ITALIA', 'SELECT_QUERY', 'SELECT amtc.cd_cap as lable, amtc.cd_cap as value FROM eplusop.apl_mtd_trt_comuni amtc WHERE TRIM(amtc.nm_comune) = :EME_RV_CDO_CIS_CITTA ORDER BY value', 'YES', 1, '2026-10-23 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('34cfe37f-150b-41d7-8cfc-1e626b211a27'::uuid, 'fa4dc381-b834-4d5c-b7cc-443741d82d5b'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'ITALIA', 'SELECT_QUERY', 'SELECT amtc.cd_cap as lable, amtc.cd_cap as value FROM eplusop.apl_mtd_trt_comuni amtc WHERE TRIM(amtc.nm_comune) = :EME_RV_CDO_CIS_CITTA ORDER BY value', 'YES', 1, '2026-02-03 12:26:28.853', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('58ad610a-1aa4-405d-8cef-6c5e44e87068'::uuid, '97fe66ed-ac48-4da2-9e8c-64f90a902e86'::uuid, 'EME_RV_MAP_SDP_DURATA_SOSPENSIONE', '<=FIELD:EME_RV_MAP_SDP_RIPRESA_ATTIVITA', 'DATE', NULL, 'YES', 1, '2026-04-29 14:05:20.310', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('e04bd036-555c-47e0-b68c-851d97cf2e67'::uuid, '191c2d16-e285-41a6-8730-03003df90c86'::uuid, 'EME_RV_MAP_SDP_RIPRESA_ATTIVITA', '>=FIELD:EME_RV_MAP_SDP_DURATA_SOSPENSIONE', 'DATE', NULL, 'YES', 1, '2026-04-29 14:05:39.629', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('4046a2b9-7a62-4104-ba89-33bdeb59bb90'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff05'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'NO', 'TEXT', NULL, 'YES', 1, '2026-10-28 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('e83d3f7e-3eaf-4cca-9574-b63d246e2eee'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff06'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'NO', 'TEXT', NULL, 'YES', 1, '2026-10-28 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('acef7195-935b-4807-8f6c-b593b877703d'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff05'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'YES', 'HIDDEN_TEXT', NULL, 'NO', 2, '2026-10-28 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('0eabbe48-813a-4326-9945-dc9627f146b9'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff06'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'YES', 'HIDDEN_TEXT', NULL, 'NO', 2, '2026-10-28 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('4046a2b9-7a62-4104-ba89-33bdeb59bb89'::uuid, '48979aa1-0f96-4c35-901e-7311530fd0bf'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'NO', 'TEXT', NULL, 'YES', 1, '2026-03-24 16:30:13.756', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('e83d3f7e-3eaf-4cca-9574-b63d246e2eed'::uuid, '7d1ba3ba-379f-4949-ba0d-40a3d1d3b326'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'NO', 'TEXT', NULL, 'YES', 1, '2026-03-24 16:30:13.756', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('acef7195-935b-4807-8f6c-b593b877703c'::uuid, '48979aa1-0f96-4c35-901e-7311530fd0bf'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'YES', 'HIDDEN_TEXT', NULL, 'NO', 2, '2026-03-24 16:54:31.232', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('0eabbe48-813a-4326-9945-dc9627f146b8'::uuid, '7d1ba3ba-379f-4949-ba0d-40a3d1d3b326'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'YES', 'HIDDEN_TEXT', NULL, 'NO', 2, '2026-03-24 16:54:31.246', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('22f353ec-2eba-460d-bba5-ee136a58e752'::uuid, '2fee2d6f-61f2-4917-b7b5-a9e8416b86dc'::uuid, 'EME_RV_CDO_CO_ACCORPAMENTO_ENTI', 'YES', 'TEXT', NULL, 'NO', 2, '2026-03-27 17:13:55.771', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('40a06b68-0535-452f-b34b-0a47c1c86d25'::uuid, '2fee2d6f-61f2-4917-b7b5-a9e8416b86dc'::uuid, 'EME_RV_CDO_CO_ACCORPAMENTO_ENTI', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 2, '2026-03-27 17:15:38.494', NULL, NULL);
INSERT INTO cmp_ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff10'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff09'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'ITALIA', 'SELECT_QUERY', 'SELECT amtp.cd_sigla as lable, TRIM(amtp.nm_provincia) as value FROM eplusop.apl_mtd_trt_province amtp ORDER BY lable', 'YES', 1, '2026-10-23 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);

-- TEST source: estrazioni_test/06_ops_chk_mtd_campo_calcolo.sql (11 INSERT)
DROP TABLE IF EXISTS pg_temp.cmp_ops_chk_mtd_campo_calcolo;
CREATE TEMP TABLE cmp_ops_chk_mtd_campo_calcolo (LIKE eplusop.ops_chk_mtd_campo_calcolo INCLUDING DEFAULTS) ON COMMIT PRESERVE ROWS;
INSERT INTO cmp_ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('f1f2f3f4-f5f6-f7f8-f9f0-f1f2f3f4f5f6'::uuid, 'a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d'::uuid, 'EME_RV_MAP_PDP_DURATA_PROROGA', 'SQL_QUERY', 'SELECT TO_CHAR(p.project_start_date, ''YYYY-MM-DD'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}'' LIMIT 1', NULL, 10, '2026-10-27 00:00:00.000', NULL);
INSERT INTO cmp_ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('ca0d032e-56a0-4e5d-89eb-74f0298d92d0'::uuid, 'db0d1f8a-6ae1-4698-a758-e8aaa9eaeaf6'::uuid, 'EME_RV_MAP_SDP_RIPRESA_ATTIVITA', 'SQL_QUERY', 'SELECT CAST(CAST(DATE_PART(''year'', AGE(TO_DATE(:EME_RV_MAP_SDP_RIPRESA_ATTIVITA, ''YYYY-MM-DD''), TO_DATE(:EME_RV_MAP_SDP_DURATA_SOSPENSIONE, ''YYYY-MM-DD''))) * 12 + DATE_PART(''month'', AGE(TO_DATE(:EME_RV_MAP_SDP_RIPRESA_ATTIVITA, ''YYYY-MM-DD''), TO_DATE(:EME_RV_MAP_SDP_DURATA_SOSPENSIONE, ''YYYY-MM-DD''))) + 1 AS INTEGER) AS TEXT) FROM eplusop.eu_project WHERE eu_project.project_code = ''{project_code}'' LIMIT 1', NULL, 1, '2026-10-15 18:10:49.075', NULL);
INSERT INTO cmp_ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('9a8b7c6d-5e4f-3a2b-1c0d-0e9f8a7b6c5d'::uuid, 'a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d'::uuid, 'EME_RV_MAP_PDP_DURATA_PROROGA', 'SQL_QUERY', 'SELECT TO_CHAR(p.project_start_date, ''YYYY-MM-DD'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}'' LIMIT 1', NULL, 10, '2026-10-27 00:00:00.000', NULL);
INSERT INTO cmp_ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('7f8e9d0a-1b2c-3d4e-5f6a-7b8c9d0e1f2a'::uuid, 'a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d'::uuid, 'EME_RV_MAP_PDP_DURATA_PROROGA', 'SQL_QUERY', 'SELECT TO_CHAR(p.project_start_date, ''YYYY-MM-DD'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}'' LIMIT 1', NULL, 10, '2026-10-27 00:00:00.000', NULL);
INSERT INTO cmp_ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('c1a2b3c4-d5e6-4f7a-8b9c-0d1e2f3a4b5c'::uuid, '0b47e588-14d9-4689-a691-2cc0d8adc55a'::uuid, 'EME_RV_MAP_PDP_DURATA_PROROGA', 'SQL_QUERY', 'SELECT CAST(p.duration_in_months + CAST(:EME_RV_MAP_PDP_DURATA_PROROGA AS INTEGER) AS TEXT)
        FROM eplusop.eu_project p
        WHERE p.project_code = ''{project_code}''
        LIMIT 1', NULL, 10, '2026-10-27 00:00:00.000', NULL);
INSERT INTO cmp_ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('e2f3a4b5-c6d7-4e8f-9a0b-1c2d3e4f5a6b'::uuid, 'b2c3d4e5-f6a7-4b5c-9d0e-1f2a3b4c5d6e'::uuid, 'EME_RV_MAP_PDP_DURATA_PROROGA', 'SQL_QUERY', 'SELECT TO_CHAR(p.project_start_date + (p.duration_in_months + CAST(:EME_RV_MAP_PDP_DURATA_PROROGA AS INTEGER)) * INTERVAL ''1 month'' - INTERVAL ''1 day'', ''YYYY-MM-DD'')
        FROM eplusop.eu_project p
        WHERE p.project_code = ''{project_code}''
        LIMIT 1', NULL, 10, '2026-10-27 00:00:00.000', NULL);
INSERT INTO cmp_ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('0a27b84e-ccf3-469f-8bff-119e0d147285'::uuid, '0e3b3281-c809-4f2c-b1b2-4f0ff4fa910f'::uuid, 'EME_RV_MAP_CDIA_DATA_INIZIO', 'SQL_QUERY', 'SELECT TO_CHAR(TO_DATE(:EME_RV_MAP_CDIA_DATA_INIZIO, ''YYYY-MM-DD'') + (p.duration_in_months * INTERVAL ''1 month'') - INTERVAL ''1 day'', ''YYYY-MM-DD'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}''', NULL, 10, '2026-10-23 00:00:00.000', NULL);
INSERT INTO cmp_ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('f3e4d5c6-b7a8-4f9e-0d1c-2e3f4a5b6c7d'::uuid, '8c047efb-7066-4069-87e9-3027f3804abd'::uuid, 'EME_RV_MAP_CDIA_DATA_INIZIO', 'SQL_QUERY', 'SELECT CAST(p.duration_in_months AS TEXT) FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}'' LIMIT 1', NULL, 10, '2026-01-27 10:53:38.763', NULL);
INSERT INTO cmp_ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('e1e2e3e4-e5e6-e7e8-e9e0-e1e2e3e4e5e6'::uuid, 'a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d'::uuid, 'EME_RV_MAP_PDP_DURATA_PROROGA', 'SQL_QUERY', 'SELECT TO_CHAR(p.project_start_date, ''YYYY-MM-DD'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}'' LIMIT 1', NULL, 10, '2026-10-27 00:00:00.000', NULL);
INSERT INTO cmp_ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('d1e2f3a4-b5c6-4d7e-8f9a-0b1c2d3e4f5a'::uuid, 'a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d'::uuid, 'EME_RV_MAP_PDP_DURATA_PROROGA', 'SQL_QUERY', 'SELECT TO_CHAR(p.project_start_date, ''YYYY-MM-DD'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}''', NULL, 10, '2026-10-23 00:00:00.000', NULL);
INSERT INTO cmp_ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('c3d4e5f6-a7b8-4c5d-0e1f-2a3b4c5d6e7f'::uuid, 'b2c3d4e5-f6a7-4b5c-9d0e-1f2a3b4c5d6e'::uuid, 'EME_RV_MAP_PDP_NUOVA_DURATA', 'SQL_QUERY', 'SELECT TO_CHAR(p.project_start_date + (CAST(:EME_RV_MAP_PDP_NUOVA_DURATA AS INTEGER) * INTERVAL ''1 month''), ''YYYY-MM-DD'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}''', NULL, 10, '2026-10-23 00:00:00.000', NULL);

-- TEST source: estrazioni_test/07_ops_chk_mtd_sezione_allegato.sql (90 INSERT)
DROP TABLE IF EXISTS pg_temp.cmp_ops_chk_mtd_sezione_allegato;
CREATE TEMP TABLE cmp_ops_chk_mtd_sezione_allegato (LIKE eplusop.ops_chk_mtd_sezione_allegato INCLUDING DEFAULTS) ON COMMIT PRESERVE ROWS;
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('199ab005-e65e-46c8-9ede-f7a006b42dfc'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 50, NULL, '2026-10-29 11:09:59.830', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('81ad6113-b35b-4163-b365-d455be8a3945'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('31e57a12-bbfd-4e24-ad67-9ebd68259ac8'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, '792f0eb7-550a-4dc2-b76b-96c9b919aaf6'::uuid, 'YES', 'NO', 'YES', 30, NULL, '2026-02-12 14:36:47.390', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('e3ed694c-cb8d-48b2-b7d5-ab1ffa6e73ea'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('5357f825-6273-42e9-8bbd-a8cfe775920d'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('95ed0815-7f48-46d1-9573-87ba9296e972'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('d822a53f-6589-4484-baa5-520ffe6781e2'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('5692345f-2110-4def-85a1-09d98fcfaa13'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('80d60884-a928-4fee-8102-c106b3854528'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('fa94f243-ace1-40dc-9056-ccf247ffa93a'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('8dd73fe0-bc63-4660-bda2-820ef657e750'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('d5982a22-3877-4273-b9a9-7683794d8bf8'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('8ce1a5ed-4b8a-4e55-8123-e6f3f22e402f'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('af439a6c-98e2-418e-b715-a76860871890'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('f4be1635-4982-4433-b2a5-05dd10dcd6ef'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('df623c06-ae1d-4c52-b14e-426cb76df794'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('9508413b-e34f-40af-8b16-eec0634a40b5'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('0e6f0e61-2c0e-4781-b9b6-457e79679645'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('9137eb46-ddbe-4e33-bd73-8ffc02214283'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('efcea90f-628a-4730-bf95-dc0af9eebcca'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('f099f6e5-c7fa-4b54-a28b-3eb0dd10a33a'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('28819d92-e47d-42ec-a50e-e3a96e35d32c'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('11d1a1ba-0824-42ee-9d3e-64ec2d9bf952'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('20bb307c-b53e-47c0-ab2f-33814a9a5059'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('24f42c49-28d5-4e3d-8577-2387efd7369e'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('e0d76b41-e10a-4370-ad55-f56ff777705f'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('fd68db0e-5315-4203-aadd-4f0dccc61811'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('e3d3d19f-9092-4cd4-ae6b-fc3b7bf9d5c5'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('c764c59d-f2b3-48af-aadf-15b419e30adf'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('e8351547-e5b4-4da3-8988-78ce74850ef4'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('a1da1f72-bc48-4e3c-9ad8-135cdeb82838'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('00eb73a0-3fea-465f-8211-69b0aafb101e'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('73aa48b2-9523-4ca8-8a9d-97c27b160413'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('7ad87f65-16ac-4f97-a164-cdd912dc0cd3'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('ab9f76d0-d683-432c-979e-7f32cd58ba8a'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('7b3f1041-7fe8-4cb2-bb10-d49161855a4f'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, 'a582a6c9-9fb6-4149-9748-a84aa18ad086'::uuid, 'YES', 'YES', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('b0e75bdd-cac1-4767-8bf2-9bd4b365024f'::uuid, '328371c7-4171-4c05-bc2c-87f1384f3a55'::uuid, 'eba7493c-6868-4ff6-86c0-d98d1b806b07'::uuid, 'YES', 'NO', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('0530ee51-091a-4778-b2ed-ba479bcb5795'::uuid, 'fb81e64d-b1e0-4569-bc27-856612fa99d2'::uuid, 'eba7493c-6868-4ff6-86c0-d98d1b806b07'::uuid, 'YES', 'NO', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('e48452df-b3f1-478c-87f3-303880dacc3b'::uuid, '2a291c1f-f926-474e-ac4e-cdc7bafd428c'::uuid, '1b5f6820-c288-4e7d-b370-daf7a8adeb68'::uuid, 'NO', 'NO', 'YES', 1, NULL, '2026-05-11 12:30:21.400', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('2936d586-f7a1-45ed-98ca-5b2c1cd65657'::uuid, '476ff931-db24-430c-80b1-81357652802c'::uuid, '7a896035-c2c9-4b82-8449-4d97548f9a3a'::uuid, 'NO', 'NO', 'YES', 1, 'Vari tipi di file per il report intermedio', '2026-05-14 17:14:58.491', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('0c9d4e92-4bfe-4af4-adff-b7a5bb558004'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('959dba60-6b94-47c4-a093-b078082b2a6a'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('757eac1a-34b2-4418-b642-ab7d93f13f07'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('2fdf1b82-9243-4a79-b774-ad0102a54672'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('81219eca-460e-4c84-ba8d-a10cfa1869a7'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('612d2c14-7558-4300-b012-889a13613ab9'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('29e8ea51-213f-49f4-ad53-c6af65ad795e'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('8c5ede47-a174-4f8a-b514-df9309343c39'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('76442d33-2875-4a71-b52d-b3099602bb43'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, 'e4e7187f-f989-47b6-a086-156e57d3534d'::uuid, 'NO', 'NO', 'YES', 30, NULL, '2026-02-12 14:36:47.390', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('d5ef269d-b121-4d44-a7ff-290f3e780477'::uuid, 'f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid, 'eba7493c-6868-4ff6-86c0-d98d1b806b07'::uuid, 'YES', 'NO', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('03b39646-c544-4e8e-a537-394f5621aeeb'::uuid, 'd6576b62-f7cf-499f-889b-e85b1730cfd3'::uuid, 'eba7493c-6868-4ff6-86c0-d98d1b806b07'::uuid, 'YES', 'NO', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('255bbf0c-6d7c-46a4-b631-ed0fae1c2b3e'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, '526a27fd-e2ae-464c-bea1-670fcddc7d8d'::uuid, 'NO', 'NO', 'YES', 40, NULL, '2026-05-14 17:14:58.402', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('cc2ce139-dddd-455d-b8df-09d91719db14'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, '0c825716-513a-4c09-9a1f-a98437a9ad23'::uuid, 'YES', 'NO', 'YES', 30, NULL, '2026-05-14 17:14:58.432', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('6dc5a764-a913-42cb-8c2c-48e4da09dd41'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 40, NULL, '2026-10-29 11:33:53.044', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('3586a77f-93b3-4d78-a541-29fb04fd1ef7'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'f172191d-3bd9-4a41-915d-07665e5fafcd'::uuid, 'NO', 'NO', 'YES', 50, NULL, '2026-05-14 16:54:31.400', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('289764ed-64d7-44d6-b113-f5bff93820c0'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, '0a54272f-5461-465b-82e7-a4e21de9566f'::uuid, 'YES', 'NO', 'YES', 30, NULL, '2026-05-14 16:54:31.419', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('bc822b80-b850-49a1-b6d2-a2b27fe507c3'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('f46ad229-1b50-4a70-9cbc-a72ce14a718a'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('eb7b6d3c-7f53-4de4-b757-a8349848727d'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('d24fa207-1390-419d-bb0e-dd5ed0f9430e'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('b617d83d-fb68-41f2-92cd-8c0201a06440'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 40, NULL, '2026-10-29 15:12:57.954', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('37c5e688-ab83-4e5b-9a4f-c04ea51754c2'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, 'cc9295bb-aeac-422b-aff2-dca82089fc1d'::uuid, 'NO', 'NO', 'YES', 30, NULL, '2026-02-12 14:36:47.390', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('29146531-59c5-4622-9c1c-2e15382bbad1'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, 'ab02eb75-f299-4066-aa37-5d51fe75603c'::uuid, 'YES', 'NO', 'YES', 30, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('0132f99c-d6c6-414d-ad27-d80c9625a819'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'f782a9ca-19c2-4968-a515-a258eb04f109'::uuid, 'YES', 'NO', 'YES', 20, NULL, '2026-05-14 16:54:31.434', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('1c353681-97f2-4164-8c9a-df22cfb68397'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'f172191d-3bd9-4a41-915d-07665e5fafcd'::uuid, 'YES', 'NO', 'YES', 20, NULL, '2026-05-14 17:14:58.362', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('149d24b7-4833-4c17-9d1e-3389ba14c7c6'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, 'f172191d-3bd9-4a41-915d-07665e5fafcd'::uuid, 'YES', 'NO', 'YES', 20, NULL, '2026-05-15 10:47:32.911', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('47e3781a-1ae1-4da7-97e0-41a4a18de842'::uuid, '60650797-a202-401e-8357-96a2d1c80f97'::uuid, 'eba7493c-6868-4ff6-86c0-d98d1b806b07'::uuid, 'YES', 'NO', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('d4d47100-98c8-45b3-b688-a22001f23246'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, 'f172191d-3bd9-4a41-915d-07665e5fafcd'::uuid, 'YES', 'NO', 'YES', 20, NULL, '2026-05-15 10:49:12.770', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('bd53a4f4-6178-45d8-8722-5cff632fb67b'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, 'ab02eb75-f299-4066-aa37-5d51fe75603c'::uuid, 'NO', 'NO', 'YES', 50, NULL, '2026-05-15 12:39:44.531', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('ef7f08b9-5d64-4012-8d74-e8e108317f70'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'fb37773f-a23f-4bab-91aa-a1365e0923b8'::uuid, 'NO', 'NO', 'YES', 20, NULL, '2026-05-15 10:40:19.639', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('27f216ad-5134-4fc0-b9e0-8f977ffe4942'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, 'b719d179-61c9-4550-9dc7-0945e7c15954'::uuid, 'NO', 'NO', 'YES', 30, NULL, '2026-05-15 10:40:19.616', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('db4596c2-34fb-4bae-83a0-ac7dcb934552'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, 'ab02eb75-f299-4066-aa37-5d51fe75603c'::uuid, 'NO', 'NO', 'YES', 40, NULL, '2026-05-14 17:14:58.491', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('97e6f385-9614-4fc6-be3c-942408bd506c'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('27e5c6ac-e4b3-4b71-a546-cc7a15b64bfe'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('229dea35-82bc-44c0-aa4c-31c69f6982ff'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('3a8e752f-f1a5-46b1-a1d7-e693bd1b6ea6'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('78ebbabe-f471-4325-abc0-aa6130ea3351'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('9d225ec0-eae2-40fe-9246-115334df4036'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('17fe9577-7989-430b-9cdb-72d9db484d11'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('6032db7c-db53-4e5a-96cf-5291388102fc'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('f8aa724d-c30d-4647-92f0-50ad9e09b77b'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('da7d09be-14cb-4c5f-87e4-d51a24b7432a'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('4c2fde4f-58b3-4d23-a97b-edaa0301950f'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('6c2c9e32-a83e-48d2-aee0-59f4469bd54e'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('b7ca3731-2a83-4d14-9d40-622d4f3def36'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('b78f97ed-a7f8-4996-a519-dc71feb919b3'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('10da3384-9c8d-4ed6-8612-cb3b9114f87d'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('d1a7944b-d869-4a88-a2c1-e2d64fb6bba6'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('f1731247-0151-4597-b0e9-a5ce8b2cba50'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, '6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, 'NO', 'NO', 'YES', 100, 'Altri tipi di file PER TUTTE LE VARIAZIONI', '2026-02-16 17:58:22.677', NULL);
INSERT INTO cmp_ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('13a08292-5db5-42ec-ba89-7c0fcd40f61f'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, 'f9fe7389-f712-4f54-a154-e552c0ba7ec8'::uuid, 'NO', 'NO', 'YES', 90, 'Delega PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);

-- TEST source: estrazioni_test/08_ops_chk_cfg_abilitazioni_sezione.sql (365 INSERT)
DROP TABLE IF EXISTS pg_temp.cmp_ops_chk_cfg_abilitazioni_sezione;
CREATE TEMP TABLE cmp_ops_chk_cfg_abilitazioni_sezione (LIKE eplusop.ops_chk_cfg_abilitazioni_sezione INCLUDING DEFAULTS) ON COMMIT PRESERVE ROWS;
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('81234f51-a81c-4319-afc9-3f65574a5629'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'ADU', 'KA120', 'YES', '2026-01-23 10:28:51.072', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('86caa12e-7eed-4323-a563-cfe5850f648e'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'SCH', 'KA120', 'YES', '2026-01-23 10:28:51.072', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('cbac8d31-9502-4839-9c3d-d5e33b9bf009'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 10:28:51.072', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('2514dd42-3c17-4919-9526-dfe2df96f80c'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 10:28:51.072', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('33e8f1e2-f02e-4e5c-bc3f-9993b75ecdc0'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 10:28:51.072', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('41c85cec-1b4d-4e91-95d2-45cb78a3b1da'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 10:28:51.072', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('9a1bbe2b-bb0d-4022-a263-6e8d5c181239'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 10:28:51.072', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('97d92047-0f6b-4eda-b0ec-742c8a3ab4ff'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 10:28:51.072', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('e8219162-8fc3-4bf4-b00b-c95c40a403ff'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 10:28:51.072', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('b521e7f3-9435-4815-8804-31948b4be222'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 10:28:51.072', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('97b313da-e5c4-4c6f-b2b2-bb909ddeaad0'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 10:28:51.072', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('2e140143-9841-477c-b685-9ee2cd3d2840'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 10:28:51.072', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('8c1a21e2-6099-4a7a-bbab-31f9e7eae819'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 10:28:51.072', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('692fab9a-4bd9-4db7-a7bc-244bb690e03b'::uuid, 'c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 10:28:51.072', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('3bb19bfa-ac4a-4cd2-ad34-252c6bffbcfa'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'ADU', 'KA120', 'YES', '2026-01-23 11:18:09.447', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('2243d64e-3799-421e-a38b-4d300ab5e532'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'SCH', 'KA120', 'YES', '2026-01-23 11:18:09.447', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('6c447e53-6aa0-466f-91e3-ab068290d88e'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 11:18:09.447', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('8643ccbf-7102-4df5-a454-b8f3aad2da87'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 11:18:09.447', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('be7ee33f-88e5-4cda-ab90-83cd791fdff1'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 11:18:09.447', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('0a1e34f5-0bcd-4250-b566-8c434df7e259'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 11:18:09.447', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('efd5e742-9d09-4394-b172-08e3034c435b'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 11:18:09.447', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('7ec7ed1a-55b1-42a1-a567-914f45502383'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 11:18:09.447', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('c10844ce-2228-451b-9e18-af0f90c0460f'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 11:18:09.447', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('5aa39d0e-9ff2-4f45-95aa-7183ef90d4f1'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 11:18:09.447', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('801cd941-1b78-46ef-aad2-6b64a9636a8c'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 11:18:09.447', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('2e3d3055-1073-4838-990d-fd6cfdf849b2'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 11:18:09.447', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('718027ab-ad58-49f6-b2d7-a0b29b95031f'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 11:18:09.447', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('bfcf78a3-0d44-4994-875b-f5784a060530'::uuid, 'e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 11:18:09.447', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('b2c7cc9a-d635-4dc5-9ad6-7a6612fb426b'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'ADU', 'KA120', 'YES', '2026-01-23 11:29:13.568', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a9257c44-7597-415b-a62f-59bbd3b3737e'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'SCH', 'KA120', 'YES', '2026-01-23 11:29:13.568', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('1a8d5535-5953-4459-b911-20e5c9355e6a'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 11:29:13.568', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('7f987c33-4fda-42ee-b590-725eb4b810bd'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 11:29:13.568', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('5246f2d5-b4d9-4446-8616-161943786810'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 11:29:13.568', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('ab07474b-e19e-4757-8d57-4e251450f7ed'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 11:29:13.568', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('e1a81c22-56b6-493f-abda-639502c2a6e1'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 11:29:13.568', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('3e7624a2-501f-4c18-81fe-a73ae9920ed1'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 11:29:13.568', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('cd9261ab-3298-46f7-af40-5307bfa524e9'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 11:29:13.568', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d4c76d33-28bb-4d11-9326-dab8cd8163b8'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 11:29:13.568', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('3a0b6f3b-b2ce-413b-90c8-a304f7c4e627'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 11:29:13.568', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('b76eaae7-05bc-4304-a86c-349050e07175'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 11:29:13.568', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('1f099e99-62b9-40fa-bbe2-c60c40c2efea'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 11:29:13.568', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('833009a6-36d2-43c4-b599-a342896cdfc2'::uuid, '7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 11:29:13.568', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('e40f657d-3943-43ca-b1c4-85023f0757db'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'ADU', 'KA120', 'YES', '2026-01-23 11:30:39.178', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a9d0e9f1-e25a-470c-9ffc-ab3782604659'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'SCH', 'KA120', 'YES', '2026-01-23 11:30:39.178', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('9baf96ac-caf0-4a6d-95fa-0e0284e7a74a'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 11:30:39.178', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('51a48ac4-1e06-4b85-8a50-22803efb0b25'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 11:30:39.178', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('62d8ce01-1188-4358-8e7c-9a601ae19d14'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 11:30:39.178', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('9a4c76b6-2a9e-41f8-abb5-32dbae6b37ce'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 11:30:39.178', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('b6f3e8e1-55b1-4369-9d95-ecf9ee33f2be'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 11:30:39.178', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('286b7364-fe11-47be-922b-d4ca442a0b48'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 11:30:39.178', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('4f409fbe-b5c8-4313-bc34-61c86147592b'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 11:30:39.178', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('9f1d1c7f-64aa-4122-97cd-1f0da6db8618'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 11:30:39.178', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('6334d64d-08f1-491f-82cf-633bbb18a29c'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 11:30:39.178', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('e3887d43-15ee-43d8-ab2b-59371b6ddb45'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 11:30:39.178', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('4cdc1e26-5392-4d7b-a131-c251195b5dff'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 11:30:39.178', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('fcb93769-a15d-44b4-ad0f-dd30a9ffbee4'::uuid, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 11:30:39.178', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('3a6135f9-1678-4aa7-ad9a-105074ecb73c'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'ADU', 'KA120', 'YES', '2026-01-23 11:32:43.904', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('2cd3b800-91e1-4603-a236-5c111e2dd403'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'SCH', 'KA120', 'YES', '2026-01-23 11:32:43.904', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a3d3aa6b-2e02-4148-a2cc-f2db3b3f276f'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 11:32:43.904', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('fa33f561-cbd3-4ef7-90e8-5942c13638d8'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 11:32:43.904', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('36e94e22-d5da-443d-9265-c2aee3120622'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 11:26:15.093', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a2eb0452-16ea-40d5-a908-788ff534ad0b'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 11:26:15.093', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('8b69056c-c270-423a-ae4d-e28292e894ef'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 11:26:15.093', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('91520894-78d9-41ba-8184-616edb7a6618'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 11:26:15.093', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('131921fb-165f-4915-8773-cf06b422f762'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 11:26:15.093', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('48be5b63-f628-4be0-b266-327cb8d3e7e9'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 11:26:15.093', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('1a44fe4a-0e72-460e-aa87-e25e46c044fb'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 11:26:15.093', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('1775615a-6149-4080-aab0-d5146cf66b85'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 11:26:15.093', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('f050f123-2a5e-42fd-855e-a9858e25f81f'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 11:26:15.093', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('11964c43-8567-4dee-adf7-6e6ce3720cfb'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'ADU', 'KA120', 'YES', '2026-01-23 11:26:15.093', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('00faae24-54f5-44a2-8ace-ffac562aec79'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'SCH', 'KA120', 'YES', '2026-01-23 11:26:15.093', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('b7fbde1a-e822-406c-8758-5ca8eb42d7b6'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 11:26:15.093', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('41fee3c6-1623-4da8-8231-81296874e07f'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 11:26:15.093', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('2d72867f-24f6-41b1-9302-a6c94f96df53'::uuid, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 11:26:15.093', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('7b5b56e9-d2e9-4787-920f-c5b635461427'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 11:32:43.904', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('acc56721-fa16-48e1-bdd3-779d1a7c89cf'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 11:32:43.904', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('eb136676-7b63-4aa8-aea4-9121ff9ca78c'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 11:32:43.904', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('56600457-c4f9-4b87-8136-c036144c4c84'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 11:32:43.904', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('eed51067-2f7f-4eeb-9dfc-10168337f79e'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 11:32:43.904', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a2675636-9f1b-447b-b76c-40a3ef1a1a4d'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 11:32:43.904', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('7e71f8e8-a845-4eba-932c-45fe53fab83e'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 11:32:43.904', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('8299f6b8-3269-4ec4-9936-62254558dd27'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 11:32:43.904', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a8ee3279-4b3e-4869-842e-bd3b3850a457'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 11:32:43.904', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('acf3f11c-b1ac-4380-97bb-6210efeff992'::uuid, 'b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 11:32:43.904', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('4059d4ea-5979-40df-b5d8-e07129ce0dae'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'ADU', 'KA120', 'YES', '2026-01-23 11:34:08.179', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a1910fc6-9295-4477-ac1b-67624fe4ad6f'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'SCH', 'KA120', 'YES', '2026-01-23 11:34:08.179', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('10aabd17-5b68-4c32-9a07-3cf6efd17ae0'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 11:34:08.179', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('09626b48-81cb-4486-b71e-5ccd7a4bf9f4'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 11:34:08.179', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('6daa46fa-0fae-4963-be48-7c963f7a7f54'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 11:34:08.179', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('03dc6897-d7b6-40d0-a42e-73a12dd24421'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 11:34:08.179', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d6e26672-6ab9-4c3f-bd1a-8bdfc0d9addf'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 11:34:08.179', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('ae8f59ad-02c6-4ddc-8b5c-be05224ebf96'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 11:34:08.179', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('72528b36-b5e6-4eec-93fe-b0271aad8d9b'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 11:34:08.179', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('bd0bd809-2a17-4c36-9de2-3c1872a2bf4d'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 11:34:08.179', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('6ea69db0-5720-4214-90da-a86a51503d7a'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 11:34:08.179', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('26d6946e-1fd6-44c7-9358-64c52a97184c'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 11:34:08.179', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('bce27fab-622b-49fe-8b51-802fbdc5d05d'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 11:34:08.179', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d71e9d46-8b5e-4622-b367-42395cf6cd9e'::uuid, 'e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 11:34:08.179', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a493e4f0-9b13-457c-9e82-5e1ed8ccaea0'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'ADU', 'KA120', 'YES', '2026-01-23 11:37:30.498', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('2a59c1ee-3fc5-49ab-bec9-a5720d20d8e5'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'SCH', 'KA120', 'YES', '2026-01-23 11:37:30.498', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d5eccb5d-0cc4-442d-a1b2-0d048a864bea'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 11:37:30.498', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('0c8dbf22-4b81-4bdd-846e-48d219e640f4'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 11:37:30.498', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('99aec30a-1a98-490a-9fc5-afb50751db33'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 11:37:30.498', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('ec657805-d197-4f85-80b1-50dcb7ec7721'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 11:37:30.498', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('29d27970-349d-4566-8710-1e676af67860'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 11:37:30.498', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('10dcd541-09a6-424c-ace2-54ee068e1fa0'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 11:37:30.498', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('0a70c7bb-60f7-4358-a478-9c2aad4454db'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 11:37:30.498', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('b0e566dd-1f3d-4410-aaaf-5209073df0ce'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'ADU', 'KA210', 'NO', '2026-01-23 11:37:30.498', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('cd54ee45-e2b3-45c8-936c-f5e03af34b60'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'SCH', 'KA210', 'NO', '2026-01-23 11:37:30.498', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('5656e00e-8e3d-4bef-b770-4da028e77ea4'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'ADU', 'KA220', 'NO', '2026-01-23 11:37:30.498', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a1744b90-0f29-4f15-af6b-9e23ed4505fd'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'SCH', 'KA220', 'NO', '2026-01-23 11:37:30.498', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('60e90369-ca9d-4981-8246-4b74e707aeb3'::uuid, 'f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, NULL, NULL, 'HED', 'KA220', 'NO', '2026-01-23 11:37:30.498', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a785febb-0f39-4eb5-bf6a-e00b07c8faeb'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 12:10:18.376', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('2bebbee0-ff0d-4e7e-9340-3d7538c79f48'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 12:10:18.376', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('1513a4f5-aabb-4c8a-a85e-7d1f7396bebb'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 12:10:18.376', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('cbff070c-564d-460b-947b-e0389f1dfa95'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 12:10:18.376', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('3de03397-262b-45e4-8e5a-ee9f8308cd23'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'ADU', 'KA122', 'NO', '2026-01-23 12:10:18.376', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d4e5255b-60e7-4f0e-a4f2-5979b924adfe'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 12:10:18.376', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('14f869a5-3d1f-49f1-b713-040462c6fea5'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'HED', 'KA131', 'NO', '2026-01-23 12:10:18.376', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('2859c6e2-1b37-411e-af67-79c844ea97d7'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'HED', 'KA171', 'NO', '2026-01-23 12:10:18.376', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('0bcbc6a4-c938-4e81-bf0c-9ef7c83d7db4'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 12:10:18.376', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('f04931a0-77ca-459f-97b4-e50f6a5bb8c2'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 12:10:18.376', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('1ec0126b-22b5-4e25-bfaa-4e6e7bb47fc9'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 12:10:18.376', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('b5e9fba3-adbb-4d81-ab0f-dd1a5fa63045'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 12:10:18.376', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('88ffb9e1-6f34-4bb3-8abd-fccdf00a2f8a'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 12:10:18.376', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('0c0e9549-e2fd-4161-8f0e-c30a8e4689db'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 12:11:33.309', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a90d081f-b7ee-41ab-9c3a-fdbb3b33f7f7'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 12:11:33.309', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('7135e7f8-9e1a-4c80-b121-8aae569470c5'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 12:11:33.309', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('3cd7f3cb-b465-45b8-b57b-804bd62669fe'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 12:11:33.309', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('dcdf1fc9-e5be-4458-8d1b-827dffb1fe88'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'ADU', 'KA122', 'NO', '2026-01-23 12:11:33.309', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('9454a759-c1d1-4d53-b076-67f92a016114'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 12:11:33.309', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('538771ec-5e3f-4e10-af12-7bcb2b8bf19f'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'HED', 'KA131', 'NO', '2026-01-23 12:11:33.309', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('f2089f20-1e64-4946-9fa5-c1f3f1b78b1f'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'HED', 'KA171', 'NO', '2026-01-23 12:11:33.309', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('c033b231-dc0a-4372-b402-40d61e390526'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 12:11:33.309', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('5faf429e-b45f-457c-86c6-4f3a49e04e2e'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 12:11:33.309', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('89eaebdb-2a2f-45cc-8e8f-34f358e6c92d'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 12:11:33.309', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('9dc6203d-c753-48fb-8045-fa2397f416fc'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 12:11:33.309', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d3de9362-5a0e-42b6-93bd-aaa66c42a519'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 12:11:33.309', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('aa085f0e-4a1f-4ccf-b7af-a69918664481'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:31:43.639', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('343f11bb-7e62-4185-8ef4-8c671716e6e8'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:31:43.639', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('87d62dcc-d500-48b2-8e4d-ea29aef0e130'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'HED', 'KA130', 'NO', '2026-01-23 17:31:43.639', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('c44c394a-79ef-4e57-b6ac-95daa2c5d220'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'ADU', 'KA121', 'NO', '2026-01-23 17:31:43.639', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('8da2ffc6-9d2d-44ef-88bf-05ffcebf2b9c'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'SCH', 'KA121', 'NO', '2026-01-23 17:31:43.639', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('14bfb0bf-2b16-4fdb-8207-cdad0640969d'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'ADU', 'KA122', 'NO', '2026-01-23 17:31:43.639', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('e9356a32-3e9a-42aa-b188-0eb7119dc364'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'SCH', 'KA122', 'NO', '2026-01-23 17:31:43.639', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('6e81a340-94bf-4aaf-8384-9b7a36b16785'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'HED', 'KA131', 'NO', '2026-01-23 17:31:43.639', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('c6dc7fbd-60e3-4aa4-a125-1c2d6f15290c'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'HED', 'KA171', 'NO', '2026-01-23 17:31:43.639', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('ed924974-09ba-41d0-8687-f4238fc5e403'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:31:43.639', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('fc6618a2-43ae-462b-8b63-d1111ca83dcc'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'SCH', 'KA220', 'NO', '2026-01-23 17:31:43.639', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('79661600-f498-4e9f-8ff1-dbcbc503e877'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'HED', 'KA220', 'NO', '2026-01-23 17:31:43.639', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('b648a501-7eff-49c7-872a-c941de604340'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:33:11.383', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d5b8d8c2-86cc-4a04-b24d-06c0b8baecab'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:33:11.383', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('07c3e8f2-9e29-4344-a24c-836dd30b967a'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'HED', 'KA130', 'NO', '2026-01-23 17:33:11.383', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('3757369b-92d6-43f0-9091-74d114421c06'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'ADU', 'KA121', 'NO', '2026-01-23 17:33:11.383', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('5ce36b25-d9e1-4a37-9fbd-0a5a3f80a1d6'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'SCH', 'KA121', 'NO', '2026-01-23 17:33:11.383', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('109335ba-7d1f-4efd-ac68-597e6e6d3846'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'ADU', 'KA122', 'NO', '2026-01-23 17:33:11.383', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('52f97a33-f2e3-4436-b414-4d22c1fdde6a'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'SCH', 'KA122', 'NO', '2026-01-23 17:33:11.383', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('dc229d40-b1ab-46de-bff3-1fccfc38af7e'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'HED', 'KA131', 'NO', '2026-01-23 17:33:11.383', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('efed4112-660e-4445-bc80-c178a01fb9c8'::uuid, 'a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 12:10:18.376', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('b0b96d4a-e56d-41d6-a7fe-d4a5e3b2948f'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 17:31:43.639', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('2059db1d-0fba-416c-ae22-1fead9a51a1e'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'HED', 'KA171', 'NO', '2026-01-23 17:33:11.383', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('7181fe90-b8b3-4333-a09d-beb55d403432'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:33:11.383', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('039cef04-9904-4d25-921b-9058a0abfa60'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'SCH', 'KA220', 'NO', '2026-01-23 17:33:11.383', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('e0ca8fd5-67fb-443d-b499-ea42a711c0b6'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'HED', 'KA220', 'NO', '2026-01-23 17:33:11.383', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('0da63822-469e-46ea-a775-0cacbcd0e039'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'ADU', 'KA121', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('000fbc76-0392-43ff-ad6b-1895c6cfa84f'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'SCH', 'KA121', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('8aec991d-f1f4-449b-b92d-72c049be3d6b'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'ADU', 'KA122', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('cd5d04de-8e0e-4efe-8bc7-e8d4aa92f6e4'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'SCH', 'KA122', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('c7508303-2141-47af-aca7-eb3e25b60411'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'HED', 'KA131', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('6ab45cad-2b27-4fa9-aa5b-dcde42a80465'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'HED', 'KA171', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('1aa1b461-7b41-41a0-a167-0c6c5e9c110c'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'ADU', 'KA210', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('0cd7309f-3f54-4a8d-82fc-bea329f12e62'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'SCH', 'KA210', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('8db9c79c-ece9-4ef4-89cc-14d330d0a1ee'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('77b75bdd-dbb5-4ccd-848e-814125992e27'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('8f0c6e20-081b-4510-bfed-e6c33d6e4d2f'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'HED', 'KA130', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('9a130605-7700-4877-ba88-8c3753ea8ff0'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:38:31.171', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('6a5c4f58-c2bb-45fb-8626-8f7e1fe3469b'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:38:31.171', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d9271d3f-8dbe-421a-ad15-809fa23ac7a6'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 17:38:31.171', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('80cf67a2-44f3-4a54-aa12-17ff24dfa44d'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:38:31.171', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('8047d59d-6bd7-4689-bcc9-757e0f321315'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:38:31.171', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('0f8ee5f7-ac87-46f1-8425-be5aa111e4ec'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 17:38:31.171', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('8b581747-c85e-4f64-baeb-f6b352b8d849'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'SCH', 'KA122', 'NO', '2026-01-23 17:38:31.171', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('e1b7887e-712a-4545-bba9-ea8f94f7fa39'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'HED', 'KA131', 'NO', '2026-01-23 17:38:31.171', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('2b892987-eca5-418d-97ba-41f7d7455c22'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'HED', 'KA171', 'NO', '2026-01-23 17:38:31.171', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('3cb0f94a-25e1-4c77-812c-639a32cf3b2d'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 17:38:31.171', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('fbb33b24-ba20-435b-83f9-8aad2f354fd6'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 17:38:31.171', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('0160118d-116f-4b8a-a32f-a6084757bb01'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:38:31.171', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('266bc8f0-0bd5-4def-a9c0-8825179e9f32'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:38:31.171', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('908cdd92-5b2b-4b01-80e6-b0a55a2c1106'::uuid, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:38:31.171', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('042636e8-7e5e-42af-8005-6bb9bfd73a05'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:12:55.889', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('3d668b42-bf0a-4d49-b2ae-63786e52a5e0'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:12:55.889', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('11b6a1e9-68f5-4a58-8cab-4978ab8702d2'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'HED', 'KA130', 'NO', '2026-01-23 17:12:55.889', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('3f16e20d-c37c-4143-9c06-6673f0da754f'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:12:55.889', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('42031914-0626-4652-b724-f4a5cd708a87'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:12:55.889', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('189c0296-9a25-4115-bd69-c201b918169d'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 17:12:55.889', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('048bc364-32a8-43a1-83c4-846e90da83e1'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 17:12:55.889', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('6086e7dd-0432-4c9b-8537-0d1ff71b1e40'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 17:12:55.889', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('9fbff9d0-6143-4c1f-bb65-f283eed48c35'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 17:12:55.889', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('0575be57-6420-4e6e-a23c-950fac48dc52'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 17:12:55.889', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('e66c26f6-594f-48c3-a0f2-d96f33f403bd'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 17:12:55.889', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('724928a5-9024-447f-b182-ea410daff503'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:12:55.889', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('8eb2893b-751e-45d4-b7b1-2b19c7f594fb'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:12:55.889', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('fed60d45-15f3-41b0-9bad-7cd7c51ded88'::uuid, 'f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:12:55.889', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a344a9ec-1af3-45aa-a682-216967625895'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:34:54.469', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('70d31ba0-b647-4fd4-b861-28e457c9b0d2'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:34:54.469', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('164b777e-90c0-45f0-b930-90ffafdb1ba5'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'HED', 'KA130', 'NO', '2026-01-23 17:34:54.469', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('3d735bfe-6a96-43ef-b914-f687be9caefe'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'ADU', 'KA121', 'NO', '2026-01-23 17:34:54.469', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('7bf2bf53-413e-46ca-9265-624d8f6467c6'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'SCH', 'KA121', 'NO', '2026-01-23 17:34:54.469', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('9550c1a0-8113-402b-97c1-ac57c3b51e3d'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'ADU', 'KA122', 'NO', '2026-01-23 17:34:54.469', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('8cbfb5b0-edf2-4fb5-892a-67b273866b3a'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'SCH', 'KA122', 'NO', '2026-01-23 17:34:54.469', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d731c93e-6529-49d1-89b2-3fb23282a4ae'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'HED', 'KA131', 'NO', '2026-01-23 17:34:54.469', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('56ee9a68-b2d5-4086-9751-b17c4c5cee45'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'HED', 'KA171', 'NO', '2026-01-23 17:34:54.469', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('59a4ffce-cc37-4e69-9b47-9926b75ec3ef'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'ADU', 'KA210', 'NO', '2026-01-23 17:34:54.469', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('5a3b7e7b-2d23-438d-8a2e-9a79e8a78869'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'SCH', 'KA210', 'NO', '2026-01-23 17:34:54.469', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('54a594c3-e581-4ef0-a2b6-e3ce7691270a'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 17:33:11.383', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('33af3b2f-e6c0-4038-9b98-5d1042b2f3f5'::uuid, 'be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 17:33:11.383', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('9e83f536-6b19-45cf-a630-ee81e33c6bc1'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:41:09.075', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('4113de41-70de-4b9c-a1cb-b6d83577559f'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:41:09.075', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('218defc4-7528-4ca5-895e-e29678b14012'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'HED', 'KA130', 'NO', '2026-01-23 17:41:09.075', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d5b455ab-503e-431d-9099-f95137a2ddf9'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'ADU', 'KA121', 'NO', '2026-01-23 17:41:09.075', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('5ee4ff99-c6b2-4b9a-a307-d8825e9d7e2e'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:41:09.075', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('c3f2075d-7aab-4643-8b9e-8478ae31030c'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 17:41:09.075', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('e0de02be-8f7b-4b25-a7da-2fa20c2e4ee5'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'SCH', 'KA122', 'NO', '2026-01-23 17:41:09.075', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('af20efb8-6e57-459f-bb23-848b9473b67c'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'HED', 'KA131', 'NO', '2026-01-23 17:41:09.075', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('ca502a5b-f0d2-4fc3-845b-b50e16ec187f'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 17:41:09.075', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('7a485567-0d64-48ca-af98-1606ebb71b99'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 17:41:09.075', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('6b893b73-d2e9-4463-850d-7953746d518c'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 17:41:09.075', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('af224af2-5ed4-4359-aaab-ea8bd826c79a'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:41:09.075', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('0c0901b7-fbd9-44bf-a598-d9afe0283638'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:41:09.075', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('dc09d11b-d2f8-4410-ac11-1b4022a31c67'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:41:09.075', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('b7069657-5942-459f-895a-cb9d2ed19bfa'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:44:16.119', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('0959bd1b-6ae5-474b-b9b4-aa15b0cb49fd'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:44:16.119', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('5fd8abfb-eb1f-4a54-a09d-bef293aad93b'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 17:44:16.119', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('e55a14fa-465c-46da-a92e-649e5573f835'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:44:16.119', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('26792ae8-9021-4af4-9272-4ce913bcf132'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:44:16.119', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('6b63a503-e023-4691-99f3-577022073ef7'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 17:44:16.119', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('1743e95e-7aa0-489a-a705-31df6ab872c8'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'SCH', 'KA122', 'NO', '2026-01-23 17:44:16.119', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('1d86a0fb-ce7d-4258-9d0f-94e8da0e2b0e'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 17:44:16.119', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('1677a4f4-1016-485a-bb65-bb83d599c31b'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 17:44:16.119', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('7f954be9-4f51-4ac8-a393-7999f42a723a'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 17:44:16.119', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('40f5418e-f676-4d8a-a11e-604a9921b595'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 17:44:16.119', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('9e301563-60fc-4ed9-a0d7-72bf8dbe65b1'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:44:16.119', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a1f5778b-aff4-4c1d-b569-c5d999f8907e'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:44:16.119', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('641a8ed0-4087-4910-a682-111089c38ae9'::uuid, 'b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:44:16.119', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('acf6331b-bc9b-4995-a2cf-263d40ee51e0'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('468bc8b9-454d-4e0a-a6bf-c28539b2ff11'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('f915f10e-95f0-4de9-bb18-e110fdcd7c74'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a60a251f-a11f-4ee4-80c5-2fd16097decf'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('533a29f3-06b1-43fd-9941-28d97ea97fb1'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('27b0b645-ef7c-4012-baba-17253efbc630'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('de54944f-5cd6-4a44-bad3-46b0d90db1fa'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'SCH', 'KA122', 'NO', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('cc3a95f3-eff5-43b3-ba61-f97e8991590c'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('0166ae64-2102-4bc9-a7b7-7604b5c27414'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'HED', 'KA171', 'NO', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('1be71e95-a970-4fa5-942a-c8efaec182f7'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'ADU', 'KA210', 'NO', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('fa7f1335-a93d-4ecd-959b-392fab05b97b'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'SCH', 'KA210', 'NO', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('900117e9-570c-4905-9079-f7885ed2c097'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'ADU', 'KA220', 'NO', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('9b0c0885-b2f2-4903-bd56-88129da42aa1'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'SCH', 'KA220', 'NO', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('4125f139-23e2-4784-af5d-1e3340fdaeaa'::uuid, '328371c7-4171-4c05-bc2c-87f1384f3a55'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a8ad6058-4bde-4e08-a3b7-08d1be8b4254'::uuid, '328371c7-4171-4c05-bc2c-87f1384f3a55'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('e71cc0be-6660-49ee-9a1a-63b54fbea9bd'::uuid, 'fb81e64d-b1e0-4569-bc27-856612fa99d2'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('ca73092c-bbcb-424d-a1ef-67f7e7cef600'::uuid, 'fb81e64d-b1e0-4569-bc27-856612fa99d2'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a7e7dada-4970-4c35-848f-9a5a57e06ebd'::uuid, 'f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('077ba272-564c-4b02-8ad0-d4368f6fe685'::uuid, 'f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('3868d49a-c994-4619-ad86-6756c04c2772'::uuid, '60650797-a202-401e-8357-96a2d1c80f97'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('34c5cba3-2304-4c35-820c-a00c40357558'::uuid, '60650797-a202-401e-8357-96a2d1c80f97'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('3265043c-7310-47a7-b0ab-8a893fc118a5'::uuid, 'd6576b62-f7cf-499f-889b-e85b1730cfd3'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('df728cfb-04d5-49e7-9f55-c28d2b346f81'::uuid, 'd6576b62-f7cf-499f-889b-e85b1730cfd3'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('ca93fcad-bd7f-4743-9b66-a0f0c27f3483'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:27:12.476', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a866f889-6ee2-4ec8-958b-90e17458d8c1'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:27:12.476', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('cc512b5e-e349-4353-9686-48621de0fb0d'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'HED', 'KA130', 'NO', '2026-01-23 17:27:12.476', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('0c098214-96c2-45aa-bfe6-0e14058139de'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:27:12.476', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('96111af8-f8db-479e-a017-99166cc38d32'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:27:12.476', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('66743326-6c2a-42ad-9d47-84e444f24575'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 17:27:12.476', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('f7df047e-b113-4b2e-88cc-ad47c26e4ae5'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 17:27:12.476', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('4bddc1ca-b9e7-49fb-b6f9-f7f05ca4c417'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'HED', 'KA131', 'NO', '2026-01-23 17:27:12.476', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('95fcb63c-70ed-420c-afa2-f7a7030e5993'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'HED', 'KA171', 'NO', '2026-01-23 17:27:12.476', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('6b725a57-3cd6-43fb-abad-dcd2085b81d6'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'ADU', 'KA210', 'NO', '2026-01-23 17:27:12.476', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('5d4e7573-86de-4b24-b8d5-62f1a5855b17'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'SCH', 'KA210', 'NO', '2026-01-23 17:27:12.476', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('bd751c9e-f5a4-4802-8c0e-60f671c944e3'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'ADU', 'KA220', 'NO', '2026-01-23 17:27:12.476', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('c44e598d-c532-4f83-999d-7d66bfd6d223'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'SCH', 'KA220', 'NO', '2026-01-23 17:27:12.476', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('29300d61-1686-48da-9035-4412a82e02cd'::uuid, 'b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, NULL, NULL, 'HED', 'KA220', 'NO', '2026-01-23 17:27:12.476', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('fc21e023-5452-4da7-9825-55c9be31432f'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'SCH', 'KA220', 'NO', '2026-01-23 17:22:34.719', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('21d9b108-f562-49a5-b18d-f95d4350f621'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'HED', 'KA220', 'NO', '2026-01-23 17:22:34.719', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('399af2f6-d434-4d16-8cd5-d2eaaaf00a33'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:22:36.156', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('70d288e3-2fc0-4b3e-af11-86268a0f5d79'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:22:36.156', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('3591cadf-bca2-4e85-88db-64298ab6fdca'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'HED', 'KA130', 'NO', '2026-01-23 17:22:36.156', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('7103ef7f-a97d-4214-8506-a1730b929afe'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:22:36.156', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('caab71da-70ac-465d-844a-bf5688f338c8'::uuid, 'fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:47:20.648', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('5f3f7573-ef94-4726-aaa0-2ddc8d390f35'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:42:29.985', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('0bb22816-7430-474a-8e5c-4176be7fd763'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:42:29.985', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('544c199a-0788-469c-9712-da64f51f53cb'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 17:42:29.985', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('5090de36-4aff-417e-a696-fef2ef0784f0'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 17:42:29.985', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('b97caaf3-a29f-40a4-a282-93710612ff9c'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-01-23 17:42:29.985', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('42d88672-b0ab-41f2-a476-40609b6a5918'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 17:42:29.985', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d40d3218-25eb-46e9-9ddd-281664750a53'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 17:42:29.985', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a2323206-e41d-4b2c-b339-c3dbd0187dfd'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'SCH', 'KA210', 'YES', '2026-01-23 17:42:29.985', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('17a19db3-85b5-4641-bb6d-7f0f9f378216'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:42:29.985', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('122d6616-ab28-4a46-8e84-99c673278d89'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:42:29.985', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a6689d18-ab8e-45dc-a4fc-97dbccde4890'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:42:29.985', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a65d5ae2-2912-47a9-8fc7-e06e8721aa3d'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:42:29.985', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('fb5cb74d-f235-4f4e-be3b-dff549e80c45'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:42:29.985', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('41a3bb13-cfcf-4289-8366-689358c9e0c6'::uuid, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, NULL, NULL, 'HED', 'KA130', 'NO', '2026-01-23 17:42:29.985', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a37da703-311c-41e3-919c-9cf36db59bd3'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:22:36.156', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d94436c7-eaa2-4ee9-adcf-492a6a37cc12'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'ADU', 'KA122', 'YES', '2026-01-23 17:22:36.156', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d5452a29-938c-411d-baa0-2b2c7df9551a'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-01-23 17:22:36.156', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('085980a5-d9fe-4ff8-9a3c-4b08459700b1'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'HED', 'KA131', 'NO', '2026-01-23 17:22:36.156', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('f8638516-9cce-4234-a5d7-e2546ab4118e'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'HED', 'KA171', 'NO', '2026-01-23 17:22:36.156', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('f211a721-35a8-48a4-b835-2fdc3635fa5a'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'ADU', 'KA210', 'NO', '2026-01-23 17:22:36.156', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a7332658-f0aa-418f-8ef7-b936e4d8a4dd'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'SCH', 'KA210', 'NO', '2026-01-23 17:22:36.156', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('89907e3f-4271-4c1f-8e81-a5f491c05a5b'::uuid, 'd27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, NULL, NULL, 'ADU', 'KA220', 'NO', '2026-01-23 17:22:36.156', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('48b7275c-1432-44e0-945d-b6a94a16fb1c'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('72fded90-e2e5-4843-a58d-a60038e9638e'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:34:54.469', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('8ea3cb10-546c-4c61-ac2c-4835da155ebd'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('0117f680-d671-4ad5-911f-b8431e0822b7'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:34:54.469', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('877b714d-7434-4d94-aa16-ca6a9b37601f'::uuid, '76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('91ef321b-94e8-4db9-848d-6582a3fe9bcd'::uuid, 'e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:34:54.469', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('18592b48-32bf-421a-8ee1-730f97d06230'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'ADU', 'KA121', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('16a7c970-2a78-4eea-8d5d-95fc1f9d48a8'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'SCH', 'KA121', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d09c64c1-0332-4d04-82e7-12b7a93306de'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'ADU', 'KA122', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('fbc9703a-c670-4438-b969-4732e6352d77'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'SCH', 'KA122', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('11bc2f0d-a217-43b8-af5e-0817488e04ae'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'HED', 'KA131', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('4fcd73ae-57b3-4071-ae05-991b134d496d'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'HED', 'KA171', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('47536ff9-89ef-45e8-8bd9-4102382caa28'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'ADU', 'KA210', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('e63087dd-2ba8-4e50-acc8-9b1c21330987'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'SCH', 'KA210', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('fca5cbe2-4a18-465f-8126-9d3e1c502150'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('b78953a0-10cb-489e-9ebf-e0442d14737e'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('e3b8226b-3937-4f34-9a46-645ac082377a'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('65f6746a-7b66-421f-af94-d17d3cf24b21'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('3ff57e60-73c8-4bea-b192-03a93d847f9c'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('6cf69bb0-a942-4023-978d-535cb71d6339'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'HED', 'KA130', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('1632c921-0388-4598-9541-456ffab5bc9b'::uuid, '44c6d779-8fd8-4985-a531-523176ff1fbf'::uuid, NULL, NULL, NULL, 'KA120', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('8f329ffe-c8cd-4d1e-b015-5c023b7301d0'::uuid, '46afad09-629b-4d05-806a-a804124af40e'::uuid, NULL, NULL, NULL, 'KA120', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('554d2ee6-53c1-4e56-91af-e273169b96b1'::uuid, '16244a67-5883-4138-ae5d-98e1a4dfd3b8'::uuid, NULL, NULL, NULL, 'KA120', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('2cc54d5b-08c7-46ad-9edf-abb6c96e55fb'::uuid, '4516e7a8-362a-4d7c-9a0f-824a37656a0f'::uuid, NULL, NULL, NULL, 'KA120', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d38127d6-4676-411b-9fa9-db29658ee0c5'::uuid, 'f8d1ac50-cae0-4f61-b0ad-352fdd89ba43'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('daad93cf-dd0f-4e9d-bcb3-3bfc0e1c7ade'::uuid, '0125d22f-0d78-4ca7-b2d1-dfc60a2fc0ca'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('dbf8229d-8c37-436d-9153-b47d4bed1e73'::uuid, 'ac4426c4-4ada-43db-89fe-db1ace7b86f5'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('6d866aa5-4d26-4aec-8ee3-d299b971183e'::uuid, 'a4908423-68fd-4952-be53-864648278a81'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('12ae2de8-c7d7-4f8a-a04b-d2bc59bbe243'::uuid, 'a6163e15-b30c-4da7-a670-c113d163ea08'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d7ca56b0-ada9-4954-a107-917618b23a59'::uuid, '96bd0645-9b94-415e-887a-aa45f4b43b25'::uuid, NULL, NULL, NULL, 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('ce232517-2814-47e7-99da-b6b05cf38e0c'::uuid, '946aae2e-deba-4be3-95c7-9344defef242'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a48aa5ec-cdca-458f-bc48-f200946e6036'::uuid, '43513114-d766-4c90-b7ac-b37b82cd86a0'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('e920792b-1c59-4330-9d72-f0c2b29014db'::uuid, '4c6533d3-5b43-4d2e-8882-05fb95899e66'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('7e0706dc-5c37-410e-b3dc-2a9dc00bd899'::uuid, '072e53f8-d4e9-4ee5-b3aa-cd16db1b75fc'::uuid, NULL, NULL, NULL, 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('7f5240f2-b5c2-4071-bd74-76882ccb1449'::uuid, '5024fec7-6d76-4a05-b2b5-447b4be13154'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d4eda046-869c-429f-8eb1-6782f5f69992'::uuid, '22268f83-68c2-442d-8a07-a1d37e2949cc'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('e7ec3a24-8ee4-479c-8d8e-76ad91413509'::uuid, '8ba27001-50db-439e-9acb-ba26d7d4bf77'::uuid, NULL, NULL, NULL, 'KA120', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('f35b6a0e-4f51-47e0-8065-b1be5774badf'::uuid, 'e09ab244-f882-4707-af6f-43f655772653'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('b8589e2e-6d30-44fd-adab-823eccddfd34'::uuid, 'd2b38b49-cce0-4346-8144-2ca0cfbd9398'::uuid, NULL, NULL, NULL, 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('716ef6ef-3222-4f9e-9b54-9f450454fa02'::uuid, 'b433b645-38d7-45ba-90fc-6ee3b6662be3'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('f9eb8632-b19b-44fc-811d-90c14860a29a'::uuid, 'a7c54143-b31f-4e2f-a1b6-e25367acaeb7'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('2f19fea2-c153-4fe8-96ca-a8725fdd9caa'::uuid, '24d5c1a3-1e6e-49bf-b576-ecb130f1ac55'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('3d6eb686-52df-4d10-9c78-583c1fcc549f'::uuid, 'd84c7d2f-85fc-4adc-aa6b-cb940bed317f'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('ca0d7f79-2bdc-45f0-8bcd-70ca8c360ec1'::uuid, '784b4b27-01b1-4802-ac4e-8f0faff8cdd3'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('0660a457-1f75-4196-b05f-9278af2d7fec'::uuid, '98b85833-a03b-45c6-885e-6ccd1ec89e70'::uuid, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('18164497-7f84-463e-9e67-1f834ba96534'::uuid, 'dd6b7fcb-253d-44c0-b328-5cc0961f8cf5'::uuid, NULL, NULL, 'HED', 'KA171', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('c1d2e3f4-a5b6-4c5d-0e1f-2a3b4c5d6e7f'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-11-11 00:00:00.000', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d1e2f3a4-b5c6-4d5e-1f2a-3b4c5d6e7f8a'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'HED', 'KA130', 'YES', '2026-11-11 00:00:00.000', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('e1f2a3b4-c5d6-4e5f-2a3b-4c5d6e7f8a9b'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'HED', 'KA131', 'YES', '2026-11-11 00:00:00.000', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('f2a3b4c5-d6e7-4f5a-3b4c-5d6e7f8a9b0c'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'ADU', 'KA120', 'YES', '2026-11-11 00:00:00.000', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a3b4c5d6-e7f8-4a5b-4c5d-6e7f8a9b0c1d'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'SCH', 'KA120', 'YES', '2026-11-11 00:00:00.000', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('efff3a71-3710-4be3-8e7c-3ef639229d4e'::uuid, '57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 12:11:33.309', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('413866ec-69b8-4943-ba9d-63b25070f492'::uuid, '0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, NULL, NULL, 'ADU', 'KA210', 'YES', '2026-01-23 17:31:43.639', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5e'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'SCH', 'KA122', 'YES', '2026-11-11 00:00:00.000', NULL);
INSERT INTO cmp_ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('b1c2d3e4-f5a6-4b5c-9d0e-1f2a3b4c5d6f'::uuid, '0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-11-11 00:00:00.000', NULL);

-- TEST source: estrazioni_test/09_ops_chk_mtd_stato.sql (12 INSERT)
DROP TABLE IF EXISTS pg_temp.cmp_ops_chk_mtd_stato;
CREATE TEMP TABLE cmp_ops_chk_mtd_stato (LIKE eplusop.ops_chk_mtd_stato INCLUDING DEFAULTS) ON COMMIT PRESERVE ROWS;
INSERT INTO cmp_ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES('b37daafe-04ae-473b-aa09-b1fa392ee573'::uuid, 'BOZZA', 'In stato Bozza', 'EMENDAMENTO', 10, 'NO', 'NO');
INSERT INTO cmp_ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES('7ee1c97b-3a80-4231-9758-ccedb3774b87'::uuid, 'INVIATA', 'Inviata ad AN', 'EMENDAMENTO', 20, 'NO', 'NO');
INSERT INTO cmp_ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES('634e6f0c-b26f-4978-94cc-fcc0cf776d49'::uuid, 'INCARIC', 'Presa in carico da AN', 'EMENDAMENTO', 30, 'NO', 'NO');
INSERT INTO cmp_ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES('46ca9d0b-47f3-4275-960c-01284874d388'::uuid, 'RIGETT', 'Rigettato', 'EMENDAMENTO', 50, 'YES', 'NO');
INSERT INTO cmp_ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES('b5b05854-62e4-47f9-a89d-b23f6de29aeb'::uuid, 'EMEND', 'Emendato', 'EMENDAMENTO', 60, 'YES', 'NO');
INSERT INTO cmp_ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES('6d3fce54-e027-4349-ac9a-6710da993180'::uuid, 'IN_COMPILAZIONE', 'In compilazione', 'CHECKLIST', 10, 'NO', 'NO');
INSERT INTO cmp_ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES('c1ddde54-d367-44b3-bef3-dc1a5f646594'::uuid, 'COMPLETATA', 'Completata', 'CHECKLIST', 20, 'YES', 'NO');
INSERT INTO cmp_ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES('e3d27017-d595-4ff3-8b40-9014906241f7'::uuid, 'DV', 'Da valutare', 'RIP', 10, 'NO', 'NO');
INSERT INTO cmp_ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES('41cc0558-1887-4637-9a77-e2abf1049ad5'::uuid, 'VAL', 'Valutato positivamente', 'RIP', 20, 'YES', 'NO');
INSERT INTO cmp_ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES('c42883f7-99ce-4a40-ac46-963243422c64'::uuid, 'RIF', 'Rifiutato', 'RIP', 20, 'YES', 'NO');
INSERT INTO cmp_ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES('f19e8f5d-78a0-4f84-bed4-f659b74efee2'::uuid, 'IN_INTEGRAZIONE', 'In integrazione', 'EMENDAMENTO', 70, 'NO', 'NO');
INSERT INTO cmp_ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES('2260af1f-a700-4e2f-ab1d-69179b319136'::uuid, 'DAFIRM', 'Da Firmare', 'EMENDAMENTO', 40, 'NO', 'NO');

-- TEST source: estrazioni_test/10_ops_prg_rip_cfg_reports_intermedi.sql (33 INSERT)
DROP TABLE IF EXISTS pg_temp.cmp_ops_prg_rip_cfg_reports_intermedi;
CREATE TEMP TABLE cmp_ops_prg_rip_cfg_reports_intermedi (LIKE eplusop.ops_prg_rip_cfg_reports_intermedi INCLUDING DEFAULTS) ON COMMIT PRESERVE ROWS;
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('475321c7-006f-495e-b133-201c1289c8c0'::uuid, 2022, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('05a15ba3-a37f-4826-9271-48ee08d833e7'::uuid, 2023, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('3745eab4-a602-4887-a45a-77e4594290b7'::uuid, 2024, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('6bc86116-829e-43f5-8dd0-a7527972ddbc'::uuid, 2025, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('d2002436-0a2c-419f-9240-449ebdd43037'::uuid, 2020, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('75b67620-13cc-4a06-80eb-8be54fccd4d9'::uuid, 2022, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('61a5fe15-54a4-4f7c-9fa8-2450e0f3b798'::uuid, 2023, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('e72a0400-5fa3-42d5-ae1e-ddd6551ae264'::uuid, 2024, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('87aa2c6b-415d-472d-b59a-aca193744c5c'::uuid, 2020, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('a7a67a65-13f7-413a-b71e-d41d05e11fac'::uuid, 2021, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('5701dff8-e632-4ae7-bf4c-d8b4d27a1c1d'::uuid, 2024, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('ab9ed2ab-4ba5-404e-adbb-15edfee8032f'::uuid, 2025, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('56269d24-41e0-4759-bd42-839cccfd1a5a'::uuid, 2024, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('04da2583-bb55-47a6-a4bc-d35b2bcb6512'::uuid, 2025, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('5b79ce0f-c81e-44f6-ad81-0b5f2d931ede'::uuid, 2024, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('171d543b-8f46-4338-82f9-50f0386679c9'::uuid, 2025, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('28df1860-4d6f-407f-bac0-fab190f4e9b0'::uuid, 2024, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '0f015950-2ac8-4a61-a1a3-5a6690fe4818'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('175ef256-09d7-4b24-942c-cad68996b405'::uuid, 2025, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '0f015950-2ac8-4a61-a1a3-5a6690fe4818'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('59015e78-cb84-4a39-a7c0-49dfca982581'::uuid, 2024, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('67f9babe-292c-4eab-9327-e4d8c62070f6'::uuid, 2025, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('a9e490d2-2c63-41ea-a26a-8c4dda271f95'::uuid, 2025, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('4c7bc2bc-e3c5-489e-aeb8-2726dece15d1'::uuid, 2024, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('734f8c61-106c-4ab1-b48a-ccd4377bc9e6'::uuid, 2025, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('41523bb8-9f59-41f3-8de6-18b4b36cf4f6'::uuid, 2024, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('396642da-733f-47c9-a1c4-5af7d16158f2'::uuid, 2021, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('2f4911ac-83bf-424a-b547-b6973bf5be45'::uuid, 2025, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '783ef9e0-e7da-40cf-a098-0c97a76cfdc9'::uuid, '8494e080-15a4-4b86-971b-21a119e57bc9'::uuid, 'NO', '2026-06-23 14:51:42.366', NULL, '2026-06-23 14:53:35.927', NULL);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('f278a560-7619-4e5d-9d87-5874d25325bf'::uuid, 2023, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '0f015950-2ac8-4a61-a1a3-5a6690fe4818'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-07-17 15:51:17.340', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid, '2026-07-17 15:51:17.340', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('1a41a334-0ac0-4f0c-bcaa-a41db87dd294'::uuid, 2023, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-07-21 12:47:32.369', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid, '2026-07-21 12:47:32.369', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('b56c6071-360b-465d-a202-ebb62943db87'::uuid, 2023, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-07-21 12:52:47.455', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid, '2026-07-21 12:52:47.455', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('0028c990-363d-41a7-bee4-efc860a182e8'::uuid, 2023, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-07-21 12:53:52.430', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid, '2026-07-21 12:53:52.430', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('c722b74b-d1b2-4583-a3b9-68589d6e66f5'::uuid, 2023, 1, 'cf76557f-3ba1-20b1-10ca-6e7665a2545c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-07-21 12:54:05.211', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid, '2026-07-21 12:54:05.211', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('d82e57f4-6d62-4d19-a963-70960a38e432'::uuid, 2023, 1, '2b68daa8-f030-f57f-1686-a3a77c93b17b'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, '9303fcf2-d1af-429d-9648-02eb569b6001'::uuid, 'NO', '2026-07-21 12:54:40.302', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid, '2026-07-21 12:54:40.302', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid);
INSERT INTO cmp_ops_prg_rip_cfg_reports_intermedi
(id, yr_call, in_round, id_settore, id_ka, id_tipo_report, fl_distinta, ts_creazione, id_utente_creazione, ts_ultimo_aggiornamento, id_utente_ultimo_aggiornamento)
VALUES('1aa19725-9491-40d2-be16-00ed259409de'::uuid, 2023, 1, 'e12e9c57-7a2f-9b2a-5d65-c4599de6017c'::uuid, '15774208-70b2-4fff-b732-6a351f7d74a7'::uuid, 'd2b55546-7b52-41d1-8402-b71d649bbabb'::uuid, 'YES', '2026-07-21 13:18:54.569', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid, '2026-07-21 13:18:54.569', '1261dab3-87fa-4be8-b8e6-42b3b7eace0e'::uuid);

-- TEST source: estrazioni_test/11_ops_prg_rip_giudizio.sql (6 INSERT)
DROP TABLE IF EXISTS pg_temp.cmp_ops_prg_rip_giudizio;
CREATE TEMP TABLE cmp_ops_prg_rip_giudizio (LIKE eplusop.ops_prg_rip_giudizio INCLUDING DEFAULTS) ON COMMIT PRESERVE ROWS;
INSERT INTO cmp_ops_prg_rip_giudizio
(id, cd_giudizio, db_label, db_descrizione, db_ordinamento)
VALUES('0e19742d-512a-4e22-88ae-51a25e521805'::uuid, 'SC', 'Scarso', '', 1);
INSERT INTO cmp_ops_prg_rip_giudizio
(id, cd_giudizio, db_label, db_descrizione, db_ordinamento)
VALUES('ad5f33f0-a0ca-4122-8845-b89f2b6c0d75'::uuid, 'DE', 'Debole', 'Il Rapporto riporta le informazioni richieste e il quadro generale dello stato di avanzamento del progetto, che tuttavia risulta poco implementato e in ritardo rispetto alla candidatura approvata. Non sono indicate le motivazioni o, se indicate, non sono adeguate a motivare la scarsa implementazione del progetto. In generale le informazioni sono poco esaustive relativamente all’effettiva implementazione delle attività e dei risultati, anche parziali, raggiunti.', 2);
INSERT INTO cmp_ops_prg_rip_giudizio
(id, cd_giudizio, db_label, db_descrizione, db_ordinamento)
VALUES('0342def1-ba28-4480-9ef6-a59cf2d1da39'::uuid, 'SU', 'Sufficiente', 'Il Rapporto riporta le informazioni richieste e il quadro generale dello stato di avanzamento del progetto. Tuttavia in alcune sezioni, queste vengono riportate in maniera estremamente succinta o imprecisa. Informazioni chiare sono descritte con riguardo alle azioni di monitoraggio nonché di disseminazione e promozione del progetto oltre che alla collaborazione dei partner.', 3);
INSERT INTO cmp_ops_prg_rip_giudizio
(id, cd_giudizio, db_label, db_descrizione, db_ordinamento)
VALUES('4082166c-4b9e-4fa6-b7cc-2fcee5f19251'::uuid, 'BU', 'Buono', 'Il Rapporto riporta in maniera chiara e organizzata lo stato dell’arte del progetto e descrive in modo dettagliato tutti gli aspetti rilevanti del progetto nel periodo di riferimento. La procedura di monitoraggio è descritta in modo soddisfacente così come la parte relativa all’impatto e alla disseminazione ed informazione.', 4);
INSERT INTO cmp_ops_prg_rip_giudizio
(id, cd_giudizio, db_label, db_descrizione, db_ordinamento)
VALUES('4e594414-0eb6-4f95-9b41-15a14894fff2'::uuid, 'MB', 'Molto buono', 'Il Rapporto descrive in modo più che soddisfacente le informazioni richieste giungendo ad un elevato grado di dettaglio. Il progetto è strutturato molto bene così come il sistema di monitoraggio e la sinergia tra i partner è elevata. Anche la parte sulla comunicazione e impatto è molto ben strutturata, dando una chiara evidenza delle attività realizzate e degli effetti intermedi del progetto.', 5);
INSERT INTO cmp_ops_prg_rip_giudizio
(id, cd_giudizio, db_label, db_descrizione, db_ordinamento)
VALUES('51d8e448-eead-4fbd-8530-0a942a969009'::uuid, 'OT', 'Ottimo', 'Il Rapporto descrive in modo eccellente le informazioni richieste ed i risultati intermedi raggiunti grazie all’approccio estremamente logico e ben organizzato utilizzato. Il progetto è strutturato ottimamente, il sistema di monitoraggio è molto chiaro e realistico, così come la sinergia tra i partner, che è molto elevata. Allo stesso modo, la parte sulla comunicazione e impatto è molto ben strutturata, dando un’ottima descrizione delle attività realizzate e degli effetti intermedi del progetto.', 6);

-- TEST source: estrazioni_test/12_ops_prg_rip_tipo_report.sql (4 INSERT)
DROP TABLE IF EXISTS pg_temp.cmp_ops_prg_rip_tipo_report;
CREATE TEMP TABLE cmp_ops_prg_rip_tipo_report (LIKE eplusop.ops_prg_rip_tipo_report INCLUDING DEFAULTS) ON COMMIT PRESERVE ROWS;
INSERT INTO cmp_ops_prg_rip_tipo_report
(id, cd_codice, dl_descrizione, task_name)
VALUES('00e075d0-980d-4371-9868-b3af737c9161'::uuid, 'PR_CHECK_ACC_PROGRESS_REPORT', 'Accreditation progress report', 'PR_CHECK_ACC_PROGRESS_REPORT');
INSERT INTO cmp_ops_prg_rip_tipo_report
(id, cd_codice, dl_descrizione, task_name)
VALUES('a9ba7652-5e63-4682-83fe-1bbb6a469aa3'::uuid, 'PRE_CHECK_PERIODIC_REPORT', 'Periodic report', 'PRE_CHECK_PERIODIC_REPORT');
INSERT INTO cmp_ops_prg_rip_tipo_report
(id, cd_codice, dl_descrizione, task_name)
VALUES('febdd8e3-a71f-4380-aecf-55f9ea44e023'::uuid, 'PRO_CHECK_PROGRESS_REPORT', 'Progress report', 'PRO_CHECK_PROGRESS_REPORT');
INSERT INTO cmp_ops_prg_rip_tipo_report
(id, cd_codice, dl_descrizione, task_name)
VALUES('28e4301c-21b6-49ad-927d-92c2529b082a'::uuid, 'PR_RIP_SOLL_ULTIM_REPORT', 'Sollecito ultimatum report', 'PR_RIP_SOLL_ULTIM_REPORT');

-- TEST source: estrazioni_test/13_ops_prg_rip_stati_wp.sql (5 INSERT)
DROP TABLE IF EXISTS pg_temp.cmp_ops_prg_rip_stati_wp;
CREATE TEMP TABLE cmp_ops_prg_rip_stati_wp (LIKE eplusop.ops_prg_rip_stati_wp INCLUDING DEFAULTS) ON COMMIT PRESERVE ROWS;
INSERT INTO cmp_ops_prg_rip_stati_wp
(id, cd_stato, db_descrizione, ordinamento)
VALUES('646aff99-14f6-401b-ba54-55db41bbe68f'::uuid, 'DA_AVVIARE', 'Da avviare', 1);
INSERT INTO cmp_ops_prg_rip_stati_wp
(id, cd_stato, db_descrizione, ordinamento)
VALUES('4d3c9905-63b2-4d23-b77b-16e14a0063c3'::uuid, 'IN_CORSO', 'In corso', 2);
INSERT INTO cmp_ops_prg_rip_stati_wp
(id, cd_stato, db_descrizione, ordinamento)
VALUES('b31624d0-1401-46c2-9154-991f4833cc90'::uuid, 'COMPLETATO', 'Completato', 3);
INSERT INTO cmp_ops_prg_rip_stati_wp
(id, cd_stato, db_descrizione, ordinamento)
VALUES('65339375-8607-4572-b5a9-14b523fbbba8'::uuid, 'SOSPESO', 'Sospeso', 4);
INSERT INTO cmp_ops_prg_rip_stati_wp
(id, cd_stato, db_descrizione, ordinamento)
VALUES('3687cc79-7948-4bae-b3b1-355eb5c98be4'::uuid, 'ANNULLATO', 'Annullato', 5);

-- TEST source: estrazioni_test/14_ops_prg_mtd_tipologia_pagamento.sql (2 INSERT)
DROP TABLE IF EXISTS pg_temp.cmp_ops_prg_mtd_tipologia_pagamento;
CREATE TEMP TABLE cmp_ops_prg_mtd_tipologia_pagamento (LIKE eplusop.ops_prg_mtd_tipologia_pagamento INCLUDING DEFAULTS) ON COMMIT PRESERVE ROWS;
INSERT INTO cmp_ops_prg_mtd_tipologia_pagamento
(id, db_descrizione_pagamento, fl_attivo)
VALUES('d05597b2-e4d4-4f7f-8a55-397fbca80379'::uuid, 'Bonifico', true);
INSERT INTO cmp_ops_prg_mtd_tipologia_pagamento
(id, db_descrizione_pagamento, fl_attivo)
VALUES('bd08c99f-88d4-4fd9-893b-33a71b3628b8'::uuid, 'Giroconto', true);

-- Confronto bidirezionale: tutte le colonne e anche eventuali duplicati.
WITH differenze AS (
  SELECT 'ops_chk_mtd_tipo'::text AS tabella, 'MANCANTE_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM cmp_ops_chk_mtd_tipo EXCEPT ALL SELECT * FROM eplusop.ops_chk_mtd_tipo) x
  UNION ALL
  SELECT 'ops_chk_mtd_tipo'::text AS tabella, 'IN_PIU_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM eplusop.ops_chk_mtd_tipo EXCEPT ALL SELECT * FROM cmp_ops_chk_mtd_tipo) x
  UNION ALL
  SELECT 'ops_chk_mtd_gruppo'::text AS tabella, 'MANCANTE_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM cmp_ops_chk_mtd_gruppo EXCEPT ALL SELECT * FROM eplusop.ops_chk_mtd_gruppo) x
  UNION ALL
  SELECT 'ops_chk_mtd_gruppo'::text AS tabella, 'IN_PIU_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM eplusop.ops_chk_mtd_gruppo EXCEPT ALL SELECT * FROM cmp_ops_chk_mtd_gruppo) x
  UNION ALL
  SELECT 'ops_chk_mtd_sezione'::text AS tabella, 'MANCANTE_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM cmp_ops_chk_mtd_sezione EXCEPT ALL SELECT * FROM eplusop.ops_chk_mtd_sezione) x
  UNION ALL
  SELECT 'ops_chk_mtd_sezione'::text AS tabella, 'IN_PIU_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM eplusop.ops_chk_mtd_sezione EXCEPT ALL SELECT * FROM cmp_ops_chk_mtd_sezione) x
  UNION ALL
  SELECT 'ops_chk_mtd_campo'::text AS tabella, 'MANCANTE_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM cmp_ops_chk_mtd_campo EXCEPT ALL SELECT * FROM eplusop.ops_chk_mtd_campo) x
  UNION ALL
  SELECT 'ops_chk_mtd_campo'::text AS tabella, 'IN_PIU_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM eplusop.ops_chk_mtd_campo EXCEPT ALL SELECT * FROM cmp_ops_chk_mtd_campo) x
  UNION ALL
  SELECT 'ops_chk_mtd_campo_rule'::text AS tabella, 'MANCANTE_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM cmp_ops_chk_mtd_campo_rule EXCEPT ALL SELECT * FROM eplusop.ops_chk_mtd_campo_rule) x
  UNION ALL
  SELECT 'ops_chk_mtd_campo_rule'::text AS tabella, 'IN_PIU_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM eplusop.ops_chk_mtd_campo_rule EXCEPT ALL SELECT * FROM cmp_ops_chk_mtd_campo_rule) x
  UNION ALL
  SELECT 'ops_chk_mtd_campo_calcolo'::text AS tabella, 'MANCANTE_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM cmp_ops_chk_mtd_campo_calcolo EXCEPT ALL SELECT * FROM eplusop.ops_chk_mtd_campo_calcolo) x
  UNION ALL
  SELECT 'ops_chk_mtd_campo_calcolo'::text AS tabella, 'IN_PIU_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM eplusop.ops_chk_mtd_campo_calcolo EXCEPT ALL SELECT * FROM cmp_ops_chk_mtd_campo_calcolo) x
  UNION ALL
  SELECT 'ops_chk_mtd_sezione_allegato'::text AS tabella, 'MANCANTE_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM cmp_ops_chk_mtd_sezione_allegato EXCEPT ALL SELECT * FROM eplusop.ops_chk_mtd_sezione_allegato) x
  UNION ALL
  SELECT 'ops_chk_mtd_sezione_allegato'::text AS tabella, 'IN_PIU_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM eplusop.ops_chk_mtd_sezione_allegato EXCEPT ALL SELECT * FROM cmp_ops_chk_mtd_sezione_allegato) x
  UNION ALL
  SELECT 'ops_chk_cfg_abilitazioni_sezione'::text AS tabella, 'MANCANTE_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM cmp_ops_chk_cfg_abilitazioni_sezione EXCEPT ALL SELECT * FROM eplusop.ops_chk_cfg_abilitazioni_sezione) x
  UNION ALL
  SELECT 'ops_chk_cfg_abilitazioni_sezione'::text AS tabella, 'IN_PIU_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM eplusop.ops_chk_cfg_abilitazioni_sezione EXCEPT ALL SELECT * FROM cmp_ops_chk_cfg_abilitazioni_sezione) x
  UNION ALL
  SELECT 'ops_chk_mtd_stato'::text AS tabella, 'MANCANTE_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM cmp_ops_chk_mtd_stato EXCEPT ALL SELECT * FROM eplusop.ops_chk_mtd_stato) x
  UNION ALL
  SELECT 'ops_chk_mtd_stato'::text AS tabella, 'IN_PIU_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM eplusop.ops_chk_mtd_stato EXCEPT ALL SELECT * FROM cmp_ops_chk_mtd_stato) x
  UNION ALL
  SELECT 'ops_prg_rip_cfg_reports_intermedi'::text AS tabella, 'MANCANTE_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM cmp_ops_prg_rip_cfg_reports_intermedi EXCEPT ALL SELECT * FROM eplusop.ops_prg_rip_cfg_reports_intermedi) x
  UNION ALL
  SELECT 'ops_prg_rip_cfg_reports_intermedi'::text AS tabella, 'IN_PIU_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM eplusop.ops_prg_rip_cfg_reports_intermedi EXCEPT ALL SELECT * FROM cmp_ops_prg_rip_cfg_reports_intermedi) x
  UNION ALL
  SELECT 'ops_prg_rip_giudizio'::text AS tabella, 'MANCANTE_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM cmp_ops_prg_rip_giudizio EXCEPT ALL SELECT * FROM eplusop.ops_prg_rip_giudizio) x
  UNION ALL
  SELECT 'ops_prg_rip_giudizio'::text AS tabella, 'IN_PIU_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM eplusop.ops_prg_rip_giudizio EXCEPT ALL SELECT * FROM cmp_ops_prg_rip_giudizio) x
  UNION ALL
  SELECT 'ops_prg_rip_tipo_report'::text AS tabella, 'MANCANTE_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM cmp_ops_prg_rip_tipo_report EXCEPT ALL SELECT * FROM eplusop.ops_prg_rip_tipo_report) x
  UNION ALL
  SELECT 'ops_prg_rip_tipo_report'::text AS tabella, 'IN_PIU_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM eplusop.ops_prg_rip_tipo_report EXCEPT ALL SELECT * FROM cmp_ops_prg_rip_tipo_report) x
  UNION ALL
  SELECT 'ops_prg_rip_stati_wp'::text AS tabella, 'MANCANTE_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM cmp_ops_prg_rip_stati_wp EXCEPT ALL SELECT * FROM eplusop.ops_prg_rip_stati_wp) x
  UNION ALL
  SELECT 'ops_prg_rip_stati_wp'::text AS tabella, 'IN_PIU_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM eplusop.ops_prg_rip_stati_wp EXCEPT ALL SELECT * FROM cmp_ops_prg_rip_stati_wp) x
  UNION ALL
  SELECT 'ops_prg_mtd_tipologia_pagamento'::text AS tabella, 'MANCANTE_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM cmp_ops_prg_mtd_tipologia_pagamento EXCEPT ALL SELECT * FROM eplusop.ops_prg_mtd_tipologia_pagamento) x
  UNION ALL
  SELECT 'ops_prg_mtd_tipologia_pagamento'::text AS tabella, 'IN_PIU_NEL_DB'::text AS tipo, to_jsonb(x) AS record
  FROM (SELECT * FROM eplusop.ops_prg_mtd_tipologia_pagamento EXCEPT ALL SELECT * FROM cmp_ops_prg_mtd_tipologia_pagamento) x
),
riepilogo AS (
  SELECT tabella,
         COUNT(*) FILTER (WHERE tipo = 'MANCANTE_NEL_DB') AS mancanti,
         COUNT(*) FILTER (WHERE tipo = 'IN_PIU_NEL_DB') AS in_piu
  FROM differenze
  GROUP BY tabella
),
tabelle AS (
  SELECT 'ops_chk_mtd_tipo'::text AS tabella, (SELECT COUNT(*) FROM cmp_ops_chk_mtd_tipo) AS righe_test, (SELECT COUNT(*) FROM eplusop.ops_chk_mtd_tipo) AS righe_db
  UNION ALL
  SELECT 'ops_chk_mtd_gruppo'::text AS tabella, (SELECT COUNT(*) FROM cmp_ops_chk_mtd_gruppo) AS righe_test, (SELECT COUNT(*) FROM eplusop.ops_chk_mtd_gruppo) AS righe_db
  UNION ALL
  SELECT 'ops_chk_mtd_sezione'::text AS tabella, (SELECT COUNT(*) FROM cmp_ops_chk_mtd_sezione) AS righe_test, (SELECT COUNT(*) FROM eplusop.ops_chk_mtd_sezione) AS righe_db
  UNION ALL
  SELECT 'ops_chk_mtd_campo'::text AS tabella, (SELECT COUNT(*) FROM cmp_ops_chk_mtd_campo) AS righe_test, (SELECT COUNT(*) FROM eplusop.ops_chk_mtd_campo) AS righe_db
  UNION ALL
  SELECT 'ops_chk_mtd_campo_rule'::text AS tabella, (SELECT COUNT(*) FROM cmp_ops_chk_mtd_campo_rule) AS righe_test, (SELECT COUNT(*) FROM eplusop.ops_chk_mtd_campo_rule) AS righe_db
  UNION ALL
  SELECT 'ops_chk_mtd_campo_calcolo'::text AS tabella, (SELECT COUNT(*) FROM cmp_ops_chk_mtd_campo_calcolo) AS righe_test, (SELECT COUNT(*) FROM eplusop.ops_chk_mtd_campo_calcolo) AS righe_db
  UNION ALL
  SELECT 'ops_chk_mtd_sezione_allegato'::text AS tabella, (SELECT COUNT(*) FROM cmp_ops_chk_mtd_sezione_allegato) AS righe_test, (SELECT COUNT(*) FROM eplusop.ops_chk_mtd_sezione_allegato) AS righe_db
  UNION ALL
  SELECT 'ops_chk_cfg_abilitazioni_sezione'::text AS tabella, (SELECT COUNT(*) FROM cmp_ops_chk_cfg_abilitazioni_sezione) AS righe_test, (SELECT COUNT(*) FROM eplusop.ops_chk_cfg_abilitazioni_sezione) AS righe_db
  UNION ALL
  SELECT 'ops_chk_mtd_stato'::text AS tabella, (SELECT COUNT(*) FROM cmp_ops_chk_mtd_stato) AS righe_test, (SELECT COUNT(*) FROM eplusop.ops_chk_mtd_stato) AS righe_db
  UNION ALL
  SELECT 'ops_prg_rip_cfg_reports_intermedi'::text AS tabella, (SELECT COUNT(*) FROM cmp_ops_prg_rip_cfg_reports_intermedi) AS righe_test, (SELECT COUNT(*) FROM eplusop.ops_prg_rip_cfg_reports_intermedi) AS righe_db
  UNION ALL
  SELECT 'ops_prg_rip_giudizio'::text AS tabella, (SELECT COUNT(*) FROM cmp_ops_prg_rip_giudizio) AS righe_test, (SELECT COUNT(*) FROM eplusop.ops_prg_rip_giudizio) AS righe_db
  UNION ALL
  SELECT 'ops_prg_rip_tipo_report'::text AS tabella, (SELECT COUNT(*) FROM cmp_ops_prg_rip_tipo_report) AS righe_test, (SELECT COUNT(*) FROM eplusop.ops_prg_rip_tipo_report) AS righe_db
  UNION ALL
  SELECT 'ops_prg_rip_stati_wp'::text AS tabella, (SELECT COUNT(*) FROM cmp_ops_prg_rip_stati_wp) AS righe_test, (SELECT COUNT(*) FROM eplusop.ops_prg_rip_stati_wp) AS righe_db
  UNION ALL
  SELECT 'ops_prg_mtd_tipologia_pagamento'::text AS tabella, (SELECT COUNT(*) FROM cmp_ops_prg_mtd_tipologia_pagamento) AS righe_test, (SELECT COUNT(*) FROM eplusop.ops_prg_mtd_tipologia_pagamento) AS righe_db
)
SELECT 'RIEPILOGO'::text AS sezione,
       t.tabella,
       format('TEST=%s | DB=%s | mancanti=%s | in_piu=%s',
              t.righe_test, t.righe_db,
              COALESCE(r.mancanti, 0), COALESCE(r.in_piu, 0)) AS dettaglio
FROM tabelle t
LEFT JOIN riepilogo r USING (tabella)
UNION ALL
SELECT 'DIFFERENZA'::text, d.tabella, d.tipo || ' | ' || d.record::text
FROM differenze d
ORDER BY 1, 2, 3;
