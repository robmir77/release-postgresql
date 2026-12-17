-- Estrazioni dati ambiente TEST
-- Tabella: eplusop.ops_chk_mtd_gruppo
-- Fonte: dump/estrazione DBeaver fornita dall'utente.
-- Conservare UUID, NULL, stringhe vuote e timestamp originali.
-- Non eseguire direttamente in produzione senza verificare dipendenze e strategia di caricamento.

INSERT INTO eplusop.ops_chk_mtd_gruppo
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
