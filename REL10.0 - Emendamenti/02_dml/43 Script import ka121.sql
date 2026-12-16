--Aggiunta sezione note per proroga e richiesta incremento budget che corrispondono allos tesso campo importato
INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo)
VALUES('d6576b62-f7cf-499f-889b-e85b1730cfd3'::uuid, '22697717-3770-4d36-b3ce-637b2c704e51'::uuid, 'EME_RV_KA121_INT_EXP_GRANT_PROL', 'Explanation for prolongation and additional grant', 25, 'YES', 'NO', 'YES', NULL, '2026-04-03 11:04:08.826', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid);

--Aggiornamento oridine sezioni
UPDATE eplusop.ops_chk_mtd_sezione
SET id_gruppo='22697717-3770-4d36-b3ce-637b2c704e51'::uuid, cd_sezione='EME_RV_KA121_INT_AMEND_PROROGA', dl_descrizione='Proroga', nr_ordine=10, fl_attiva='YES', fl_minor_change='NO', fl_richiede_emendamento='YES', nt_note=NULL, dt_inizio_validita='2026-04-03 11:04:08.826', dt_fine_validita=NULL, ts_disabilitazione=NULL, fl_duplicabile='NO', id_tipo='5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid
WHERE id='fb81e64d-b1e0-4569-bc27-856612fa99d2'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione
SET id_gruppo='22697717-3770-4d36-b3ce-637b2c704e51'::uuid, cd_sezione='EME_RV_KA121_INT_RIDUZIONE_BUDGET', dl_descrizione='Richiesta Riduzione Budget Impact', nr_ordine=20, fl_attiva='YES', fl_minor_change='NO', fl_richiede_emendamento='YES', nt_note=NULL, dt_inizio_validita='2026-04-03 11:04:08.805', dt_fine_validita=NULL, ts_disabilitazione=NULL, fl_duplicabile='NO', id_tipo='5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid
WHERE id='60650797-a202-401e-8357-96a2d1c80f97'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione
SET id_gruppo='22697717-3770-4d36-b3ce-637b2c704e51'::uuid, cd_sezione='EME_RV_KA121_INT_AMEND_BUDGET', dl_descrizione='Richiesta Aumento Budget Impact', nr_ordine=30, fl_attiva='YES', fl_minor_change='NO', fl_richiede_emendamento='YES', nt_note=NULL, dt_inizio_validita='2026-04-03 11:04:08.805', dt_fine_validita=NULL, ts_disabilitazione=NULL, fl_duplicabile='NO', id_tipo='5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid
WHERE id='f151a33d-f8bb-4616-9256-c149d30fa84b'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione
SET id_gruppo='22697717-3770-4d36-b3ce-637b2c704e51'::uuid, cd_sezione='EME_RV_KA121_INT_EXP_ADD_GRANT_PROL', dl_descrizione='Explanation for prolongation and additional grant', nr_ordine=40, fl_attiva='YES', fl_minor_change='NO', fl_richiede_emendamento='YES', nt_note=NULL, dt_inizio_validita='2026-04-03 11:04:08.826', dt_fine_validita=NULL, ts_disabilitazione=NULL, fl_duplicabile='NO', id_tipo='5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid
WHERE id='d6576b62-f7cf-499f-889b-e85b1730cfd3'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione
SET id_gruppo='22697717-3770-4d36-b3ce-637b2c704e51'::uuid, cd_sezione='EME_RV_KA121_INT_AMEND_OTHER_REQ', dl_descrizione='Other Requests', nr_ordine=50, fl_attiva='YES', fl_minor_change='NO', fl_richiede_emendamento='YES', nt_note=NULL, dt_inizio_validita='2026-04-03 11:04:08.841', dt_fine_validita=NULL, ts_disabilitazione=NULL, fl_duplicabile='NO', id_tipo='5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid
WHERE id='328371c7-4171-4c05-bc2c-87f1384f3a55'::uuid;

--Aggiornamento del campo contenente il dato T: associazione alla nuova sezione NOTE
UPDATE eplusop.ops_chk_mtd_sezione
SET id_gruppo='22697717-3770-4d36-b3ce-637b2c704e51'::uuid, cd_sezione='EME_RV_KA121_INT_EXP_ADD_GRANT_PROL', dl_descrizione='Explanation for prolongation and additional grant', nr_ordine=40, fl_attiva='YES', fl_minor_change='NO', fl_richiede_emendamento='YES', nt_note=NULL, dt_inizio_validita='2026-04-03 11:04:08.826', dt_fine_validita=NULL, ts_disabilitazione=NULL, fl_duplicabile='NO', id_tipo='5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid
WHERE id='d6576b62-f7cf-499f-889b-e85b1730cfd3'::uuid;

--Configurazione campi checklist
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('71be81ab-f0f4-4796-9c42-d5f58cf1df9c'::uuid, '537cf4f1-9352-41a8-92ce-776715dbe37c'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'YES');
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('ebb812f6-6f62-4ac3-8d46-59daadcfa56b'::uuid, '537cf4f1-9352-41a8-92ce-776715dbe37c'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES');
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('d6647351-0b8b-4a0b-b9e6-619849a4df4c'::uuid, '61cfbe7a-2e7d-400c-9f68-8e04833c1ca3'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'YES');
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('477dfb8f-9d7c-420e-b83d-ea0d14f46f3b'::uuid, '61cfbe7a-2e7d-400c-9f68-8e04833c1ca3'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES');
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('ba3219a5-40fb-4b1c-b562-957d3f1a68a1'::uuid, '7333ddf9-d8ca-426d-80b3-1bfdab47a6c0'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'YES');
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('11b2733d-f3e3-48df-a21f-019b0607116a'::uuid, '7333ddf9-d8ca-426d-80b3-1bfdab47a6c0'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES');
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('b348c2da-b24e-4c79-88a3-0f69775d74de'::uuid, '4971fd03-4a98-4eb6-985a-628eabf51538'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'YES');
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('873cc014-630f-4acc-9386-0209d11348fc'::uuid, '4971fd03-4a98-4eb6-985a-628eabf51538'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES');
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('0a2e9c5d-b1c7-42e8-8b03-0d6fac4d3d06'::uuid, '64fb5094-8970-482c-a499-9659bc8db6cf'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'YES');
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('5e2b8ba2-c80b-4877-bc6e-759e1b0de2f1'::uuid, '64fb5094-8970-482c-a499-9659bc8db6cf'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES');
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('be4621fe-b43a-4e6f-b868-d4170e62f43f'::uuid, 'c6dbf202-edb3-4d94-99d9-3113dc88497d'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'YES');
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('59906c65-479b-434d-b5b8-f046857075c9'::uuid, 'c6dbf202-edb3-4d94-99d9-3113dc88497d'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES');
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('9671b661-9a0e-46ea-ab25-6b3f5d069e0f'::uuid, '3bfbef4d-6287-4112-86ad-b915028967d9'::uuid, '9cdbecc0-57c0-4970-8a6e-2a7590e9d013'::uuid, 'YES');
INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('32724555-586b-4209-b482-bc6329434d49'::uuid, '3bfbef4d-6287-4112-86ad-b915028967d9'::uuid, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid, 'YES');

--Insert configurazione sezione allegato per loa nuova sezione explanation
INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('03b39646-c544-4e8e-a537-394f5621aeeb'::uuid, 'd6576b62-f7cf-499f-889b-e85b1730cfd3'::uuid, 'eba7493c-6868-4ff6-86c0-d98d1b806b07'::uuid, 'YES', 'NO', 'YES', 10, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);

--CONFIGURAZIONE abilitazione sezione
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('3265043c-7310-47a7-b0ab-8a893fc118a5'::uuid, 'd6576b62-f7cf-499f-889b-e85b1730cfd3'::uuid, NULL, NULL, 'ADU', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('df728cfb-04d5-49e7-9f55-c28d2b346f81'::uuid, 'd6576b62-f7cf-499f-889b-e85b1730cfd3'::uuid, NULL, NULL, 'SCH', 'KA121', 'YES', '2026-01-23 17:47:20.648', NULL);
