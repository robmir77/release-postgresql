UPDATE eplusop.ops_chk_mtd_sezione
SET id_gruppo='456e00fe-524b-44c5-a868-9a47d27b30ec'::uuid, cd_sezione='EME_RV_DATI_ORG_ASSETTO_CF', dl_descrizione='Cambi Dati Organizzazione', nr_ordine=40, fl_attiva='YES', fl_minor_change='YES', fl_richiede_emendamento='YES', nt_note=NULL, dt_inizio_validita='2026-02-24 22:16:58.262', dt_fine_validita=NULL, ts_disabilitazione=NULL, fl_duplicabile='NO', id_tipo='5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, fl_abilita_reject='NO'
WHERE id='a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid;

UPDATE eplusop.ops_chk_mtd_sezione
SET id_gruppo='f423de10-56d6-42b2-aae7-f3c090544850'::uuid, cd_sezione='EME_RV_ENTE_ENTRANTE', dl_descrizione='Ente entrante', nr_ordine=40, fl_attiva='YES', fl_minor_change='NO', fl_richiede_emendamento='YES', nt_note=NULL, dt_inizio_validita='2026-02-24 22:16:58.333', dt_fine_validita=NULL, ts_disabilitazione=NULL, fl_duplicabile='YES', id_tipo='5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, fl_abilita_reject='YES'
WHERE id='b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid;

UPDATE eplusop.ops_chk_mtd_sezione
SET id_gruppo='f423de10-56d6-42b2-aae7-f3c090544850'::uuid, cd_sezione='EME_RV_ENTE_USCENTE', dl_descrizione='Ente uscente', nr_ordine=10, fl_attiva='YES', fl_minor_change='NO', fl_richiede_emendamento='YES', nt_note=NULL, dt_inizio_validita='2026-02-24 22:16:58.333', dt_fine_validita=NULL, ts_disabilitazione=NULL, fl_duplicabile='YES', id_tipo='5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, fl_abilita_reject='YES'
WHERE id='d27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid;

UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='ADU', cd_ka='KA120', fl_abilitato='NO', dt_inizio_validita='2026-01-23 17:27:12.476', dt_fine_validita=NULL
WHERE id='ca93fcad-bd7f-4743-9b66-a0f0c27f3483'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='SCH', cd_ka='KA120', fl_abilitato='NO', dt_inizio_validita='2026-01-23 17:27:12.476', dt_fine_validita=NULL
WHERE id='a866f889-6ee2-4ec8-958b-90e17458d8c1'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='HED', cd_ka='KA130', fl_abilitato='NO', dt_inizio_validita='2026-01-23 17:27:12.476', dt_fine_validita=NULL
WHERE id='cc512b5e-e349-4353-9686-48621de0fb0d'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='ADU', cd_ka='KA121', fl_abilitato='YES', dt_inizio_validita='2026-01-23 17:27:12.476', dt_fine_validita=NULL
WHERE id='0c098214-96c2-45aa-bfe6-0e14058139de'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='SCH', cd_ka='KA121', fl_abilitato='YES', dt_inizio_validita='2026-01-23 17:27:12.476', dt_fine_validita=NULL
WHERE id='96111af8-f8db-479e-a017-99166cc38d32'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='ADU', cd_ka='KA122', fl_abilitato='YES', dt_inizio_validita='2026-01-23 17:27:12.476', dt_fine_validita=NULL
WHERE id='66743326-6c2a-42ad-9d47-84e444f24575'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='SCH', cd_ka='KA122', fl_abilitato='YES', dt_inizio_validita='2026-01-23 17:27:12.476', dt_fine_validita=NULL
WHERE id='f7df047e-b113-4b2e-88cc-ad47c26e4ae5'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='HED', cd_ka='KA131', fl_abilitato='NO', dt_inizio_validita='2026-01-23 17:27:12.476', dt_fine_validita=NULL
WHERE id='4bddc1ca-b9e7-49fb-b6f9-f7f05ca4c417'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='HED', cd_ka='KA171', fl_abilitato='NO', dt_inizio_validita='2026-01-23 17:27:12.476', dt_fine_validita=NULL
WHERE id='95fcb63c-70ed-420c-afa2-f7a7030e5993'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='ADU', cd_ka='KA210', fl_abilitato='NO', dt_inizio_validita='2026-01-23 17:27:12.476', dt_fine_validita=NULL
WHERE id='6b725a57-3cd6-43fb-abad-dcd2085b81d6'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='SCH', cd_ka='KA210', fl_abilitato='NO', dt_inizio_validita='2026-01-23 17:27:12.476', dt_fine_validita=NULL
WHERE id='5d4e7573-86de-4b24-b8d5-62f1a5855b17'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='ADU', cd_ka='KA220', fl_abilitato='NO', dt_inizio_validita='2026-01-23 17:27:12.476', dt_fine_validita=NULL
WHERE id='bd751c9e-f5a4-4802-8c0e-60f671c944e3'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='SCH', cd_ka='KA220', fl_abilitato='NO', dt_inizio_validita='2026-01-23 17:27:12.476', dt_fine_validita=NULL
WHERE id='c44e598d-c532-4f83-999d-7d66bfd6d223'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='HED', cd_ka='KA220', fl_abilitato='NO', dt_inizio_validita='2026-01-23 17:27:12.476', dt_fine_validita=NULL
WHERE id='29300d61-1686-48da-9035-4412a82e02cd'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='d27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='SCH', cd_ka='KA220', fl_abilitato='NO', dt_inizio_validita='2026-01-23 17:22:34.719', dt_fine_validita=NULL
WHERE id='fc21e023-5452-4da7-9825-55c9be31432f'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='d27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='HED', cd_ka='KA220', fl_abilitato='NO', dt_inizio_validita='2026-01-23 17:22:34.719', dt_fine_validita=NULL
WHERE id='21d9b108-f562-49a5-b18d-f95d4350f621'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='d27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='ADU', cd_ka='KA120', fl_abilitato='NO', dt_inizio_validita='2026-01-23 17:22:36.156', dt_fine_validita=NULL
WHERE id='399af2f6-d434-4d16-8cd5-d2eaaaf00a33'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='d27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='SCH', cd_ka='KA120', fl_abilitato='NO', dt_inizio_validita='2026-01-23 17:22:36.156', dt_fine_validita=NULL
WHERE id='70d288e3-2fc0-4b3e-af11-86268a0f5d79'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='d27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='HED', cd_ka='KA130', fl_abilitato='NO', dt_inizio_validita='2026-01-23 17:22:36.156', dt_fine_validita=NULL
WHERE id='3591cadf-bca2-4e85-88db-64298ab6fdca'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='d27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='ADU', cd_ka='KA121', fl_abilitato='YES', dt_inizio_validita='2026-01-23 17:22:36.156', dt_fine_validita=NULL
WHERE id='7103ef7f-a97d-4214-8506-a1730b929afe'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='d27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='SCH', cd_ka='KA121', fl_abilitato='YES', dt_inizio_validita='2026-01-23 17:22:36.156', dt_fine_validita=NULL
WHERE id='a37da703-311c-41e3-919c-9cf36db59bd3'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='d27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='ADU', cd_ka='KA122', fl_abilitato='YES', dt_inizio_validita='2026-01-23 17:22:36.156', dt_fine_validita=NULL
WHERE id='d94436c7-eaa2-4ee9-adcf-492a6a37cc12'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='d27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='SCH', cd_ka='KA122', fl_abilitato='YES', dt_inizio_validita='2026-01-23 17:22:36.156', dt_fine_validita=NULL
WHERE id='d5452a29-938c-411d-baa0-2b2c7df9551a'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='d27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='HED', cd_ka='KA131', fl_abilitato='NO', dt_inizio_validita='2026-01-23 17:22:36.156', dt_fine_validita=NULL
WHERE id='085980a5-d9fe-4ff8-9a3c-4b08459700b1'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='d27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='HED', cd_ka='KA171', fl_abilitato='NO', dt_inizio_validita='2026-01-23 17:22:36.156', dt_fine_validita=NULL
WHERE id='f8638516-9cce-4234-a5d7-e2546ab4118e'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='d27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='ADU', cd_ka='KA210', fl_abilitato='NO', dt_inizio_validita='2026-01-23 17:22:36.156', dt_fine_validita=NULL
WHERE id='f211a721-35a8-48a4-b835-2fdc3635fa5a'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='d27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='SCH', cd_ka='KA210', fl_abilitato='NO', dt_inizio_validita='2026-01-23 17:22:36.156', dt_fine_validita=NULL
WHERE id='a7332658-f0aa-418f-8ef7-b936e4d8a4dd'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='d27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='ADU', cd_ka='KA220', fl_abilitato='NO', dt_inizio_validita='2026-01-23 17:22:36.156', dt_fine_validita=NULL
WHERE id='89907e3f-4271-4c1f-8e81-a5f491c05a5b'::uuid;


UPDATE eplusop.ops_chk_mtd_sezione
SET id_gruppo='f423de10-56d6-42b2-aae7-f3c090544850'::uuid, cd_sezione='EME_RV_ENTE_ENTRANTE', dl_descrizione='Ente entrante', nr_ordine=40, fl_attiva='YES', fl_minor_change='NO', fl_richiede_emendamento='YES', nt_note=NULL, dt_inizio_validita='2026-02-24 22:16:58.333', dt_fine_validita=NULL, ts_disabilitazione=NULL, fl_duplicabile='YES', id_tipo='21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, fl_abilita_reject='YES'
WHERE id='b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione
SET id_gruppo='f423de10-56d6-42b2-aae7-f3c090544850'::uuid, cd_sezione='EME_RV_ENTE_USCENTE', dl_descrizione='Ente uscente', nr_ordine=10, fl_attiva='YES', fl_minor_change='NO', fl_richiede_emendamento='YES', nt_note=NULL, dt_inizio_validita='2026-02-24 22:16:58.333', dt_fine_validita=NULL, ts_disabilitazione=NULL, fl_duplicabile='YES', id_tipo='21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid, fl_abilita_reject='YES'
WHERE id='d27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid;

UPDATE eplusop.ops_chk_mtd_sezione
SET id_gruppo='18e8a013-1c87-47a7-a77e-c67b2202f777'::uuid, cd_sezione='EME_RV_DATA_INIZIO', dl_descrizione='Cambio data inizio attività', nr_ordine=10, fl_attiva='YES', fl_minor_change='NO', fl_richiede_emendamento='YES', nt_note=NULL, dt_inizio_validita='2026-02-24 22:16:58.377', dt_fine_validita=NULL, ts_disabilitazione=NULL, fl_duplicabile='NO', id_tipo='5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, fl_abilita_reject='YES'
WHERE id='899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid;

UPDATE eplusop.ops_chk_mtd_sezione
SET id_gruppo='18e8a013-1c87-47a7-a77e-c67b2202f777'::uuid, cd_sezione='EME_RV_PROROGA_DURATA_PROGETTO', dl_descrizione='Proroga Durata Progetto', nr_ordine=20, fl_attiva='YES', fl_minor_change='NO', fl_richiede_emendamento='YES', nt_note=NULL, dt_inizio_validita='2026-02-24 22:16:58.377', dt_fine_validita=NULL, ts_disabilitazione=NULL, fl_duplicabile='NO', id_tipo='5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, fl_abilita_reject='YES'
WHERE id='0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione
SET id_gruppo='18e8a013-1c87-47a7-a77e-c67b2202f777'::uuid, cd_sezione='EME_RV_SOSPENSIONE_DURATA_PROGETTO', dl_descrizione='Sospensione Durata Progetto', nr_ordine=30, fl_attiva='YES', fl_minor_change='NO', fl_richiede_emendamento='YES', nt_note=NULL, dt_inizio_validita='2026-02-24 22:16:58.377', dt_fine_validita=NULL, ts_disabilitazione=NULL, fl_duplicabile='NO', id_tipo='5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, fl_abilita_reject='YES'
WHERE id='e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid;

UPDATE eplusop.ops_chk_mtd_sezione
SET id_gruppo='18e8a013-1c87-47a7-a77e-c67b2202f777'::uuid, cd_sezione='EME_RV_EMENDAMENTO_UCRAINA', dl_descrizione='Emendamento Ucraina', nr_ordine=50, fl_attiva='YES', fl_minor_change='NO', fl_richiede_emendamento='YES', nt_note=NULL, dt_inizio_validita='2026-02-24 22:16:58.377', dt_fine_validita=NULL, ts_disabilitazione=NULL, fl_duplicabile='NO', id_tipo='5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, fl_abilita_reject='NO'
WHERE id='fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid;

UPDATE eplusop.ops_chk_mtd_sezione
SET id_gruppo='456e00fe-524b-44c5-a868-9a47d27b30ec'::uuid, cd_sezione='EME_RV_DATI_ORG_ASSETTO_CF', dl_descrizione='Cambi Dati Organizzazione', nr_ordine=40, fl_attiva='YES', fl_minor_change='YES', fl_richiede_emendamento='YES', nt_note=NULL, dt_inizio_validita='2026-02-24 22:16:58.262', dt_fine_validita=NULL, ts_disabilitazione=NULL, fl_duplicabile='NO', id_tipo='5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, fl_abilita_reject='YES'
WHERE id='a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid;

UPDATE eplusop.ops_chk_mtd_campo
SET id_sezione='fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid, cd_campo='EME_RV_EU_PROGETTI', dl_label='Seleziona i progetti', dl_print_label=NULL, tp_dato='SELECT_QUERY', fl_obbligatorio='YES', nr_ordine=10, ds_query_sql='SELECT distinct ep.project_code as label, ep.project_code as value FROM eu_project ep LEFT JOIN vw_eu_organisation_project eo ON ep.project_code = eo.project_code LEFT JOIN ops_lgn_visibilita_utenti_progetti vis ON ep.uuid = vis.id_progetto WHERE eo.role_code = ''APP'' AND eo.country_code in (''IT'', ''SM'') AND ( ''{oid}'' = '''' OR (vis.id_utente = ''{id_utente}'' AND eo.oid = ''{oid}''))', ds_value_query_sql=NULL, vl_default=NULL, vl_regex=NULL, ds_error_message=NULL, fl_attivo='YES', dt_inizio_validita='2026-02-24 22:16:58.750', dt_fine_validita=NULL, fl_richiesta_integrazione='NO', id_richiesta_integrazione=NULL, fl_da_confermare='YES'
WHERE id='dba4d861-a352-4354-9b15-4b87a45e08eb'::uuid;

UPDATE eplusop.apl_mtd_eml_template
SET cd_codice='EME_ESITO_EMENDAMENTO_NEG', dl_descrizione='Email notifica creazione emendamento negativamente', qr_oggetto_query='select ''MAIL DI TEST - Emendamento Rifiutato''', qr_messaggio_query=NULL, qr_cc_query=NULL, qr_ccn_query=NULL, ht_template='MAIL DI DEV L''emendamento per il progetto {{projectcode}} <br /> richiesto in data {{data_invio_richiesta}} e tipo {{tipoEmendamento}} <br /><br /> &egrave stato respinto.', fl_allegati='NO ', dt_inizio_validita='2026-03-17', dt_fine_validita='2444-12-31'
WHERE id='9eb22ba2-f6c0-4b56-ba23-37c72187624a'::uuid;
UPDATE eplusop.apl_mtd_eml_template
SET cd_codice='EME_ESITO_EMENDAMENTO_POS', dl_descrizione='Email notifica creazione emendamento positivamente', qr_oggetto_query='select ''MAIL DI TEST - Emendamento Accettato''', qr_messaggio_query=NULL, qr_cc_query=NULL, qr_ccn_query=NULL, ht_template='MAIL DI DEV L''emendamento per il progetto {{projectcode}} <br /> richiesto in data {{data_invio_richiesta}} e tipo {{tipoEmendamento}} <br /><br /> &egrave stato approvato.', fl_allegati='NO ', dt_inizio_validita='2026-03-17', dt_fine_validita='2444-12-31'
WHERE id='e8682547-a71a-4509-8de4-25f600719138'::uuid;

UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='ADU', cd_ka='KA220', fl_abilitato='YES', dt_inizio_validita='2026-01-23 17:36:14.968', dt_fine_validita=NULL
WHERE id='48b7275c-1432-44e0-945d-b6a94a16fb1c'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='ADU', cd_ka='KA220', fl_abilitato='YES', dt_inizio_validita='2026-01-23 17:34:54.469', dt_fine_validita=NULL
WHERE id='72fded90-e2e5-4843-a58d-a60038e9638e'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='HED', cd_ka='KA220', fl_abilitato='YES', dt_inizio_validita='2026-01-23 17:36:14.968', dt_fine_validita=NULL
WHERE id='8ea3cb10-546c-4c61-ac2c-4835da155ebd'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='HED', cd_ka='KA220', fl_abilitato='YES', dt_inizio_validita='2026-01-23 17:34:54.469', dt_fine_validita=NULL
WHERE id='0117f680-d671-4ad5-911f-b8431e0822b7'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='SCH', cd_ka='KA220', fl_abilitato='YES', dt_inizio_validita='2026-01-23 17:36:14.968', dt_fine_validita=NULL
WHERE id='877b714d-7434-4d94-aa16-ca6a9b37601f'::uuid;
UPDATE eplusop.ops_chk_cfg_abilitazioni_sezione
SET id_sezione='e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, yr_call=NULL, cd_round=NULL, cd_settore='SCH', cd_ka='KA220', fl_abilitato='YES', dt_inizio_validita='2026-01-23 17:34:54.469', dt_fine_validita=NULL
WHERE id='91ef321b-94e8-4db9-848d-6582a3fe9bcd'::uuid;

UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET id_sezione='c2c1e1ae-87ae-4d2b-9c70-9c84321b7d3f'::uuid, id_tipo_documento='6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, fl_obbligatorio='NO', fl_richiede_firma='NO', fl_sostituibile='YES', nr_ordine=20, nt_note='Altri tipi di file PER TUTTE LE VARIAZIONI', dt_inizio_validita='2026-02-16 17:58:22.677', dt_fine_validita=NULL
WHERE id='bc822b80-b850-49a1-b6d2-a2b27fe507c3'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET id_sezione='d3e482ed-fb2f-4600-92cc-8eab1f177fd6'::uuid, id_tipo_documento='6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, fl_obbligatorio='NO', fl_richiede_firma='NO', fl_sostituibile='YES', nr_ordine=20, nt_note='Altri tipi di file PER TUTTE LE VARIAZIONI', dt_inizio_validita='2026-02-16 17:58:22.677', dt_fine_validita=NULL
WHERE id='3f007d1b-a1ea-4959-9f38-25e1282c1ff0'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET id_sezione='e0d9484c-62b7-4845-9f4f-cf2b2438e893'::uuid, id_tipo_documento='6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, fl_obbligatorio='NO', fl_richiede_firma='NO', fl_sostituibile='YES', nr_ordine=20, nt_note='Altri tipi di file PER TUTTE LE VARIAZIONI', dt_inizio_validita='2026-02-16 17:58:22.677', dt_fine_validita=NULL
WHERE id='f46ad229-1b50-4a70-9cbc-a72ce14a718a'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET id_sezione='a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid, id_tipo_documento='6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, fl_obbligatorio='NO', fl_richiede_firma='NO', fl_sostituibile='YES', nr_ordine=20, nt_note='Altri tipi di file PER TUTTE LE VARIAZIONI', dt_inizio_validita='2026-02-16 17:58:22.677', dt_fine_validita=NULL
WHERE id='eb7b6d3c-7f53-4de4-b757-a8349848727d'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET id_sezione='7d9f2f1c-b6f3-4b2a-967e-08a5f5931583'::uuid, id_tipo_documento='6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, fl_obbligatorio='NO', fl_richiede_firma='NO', fl_sostituibile='YES', nr_ordine=20, nt_note='Altri tipi di file PER TUTTE LE VARIAZIONI', dt_inizio_validita='2026-02-16 17:58:22.677', dt_fine_validita=NULL
WHERE id='d24fa207-1390-419d-bb0e-dd5ed0f9430e'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET id_sezione='8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid, id_tipo_documento='6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, fl_obbligatorio='NO', fl_richiede_firma='NO', fl_sostituibile='YES', nr_ordine=20, nt_note='Altri tipi di file PER TUTTE LE VARIAZIONI', dt_inizio_validita='2026-02-16 17:58:22.677', dt_fine_validita=NULL
WHERE id='97e6f385-9614-4fc6-be3c-942408bd506c'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET id_sezione='f7e3a9f6-9916-4c5d-9ec7-b1e4a4e5653b'::uuid, id_tipo_documento='6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, fl_obbligatorio='NO', fl_richiede_firma='NO', fl_sostituibile='YES', nr_ordine=20, nt_note='Altri tipi di file PER TUTTE LE VARIAZIONI', dt_inizio_validita='2026-02-16 17:58:22.677', dt_fine_validita=NULL
WHERE id='27e5c6ac-e4b3-4b71-a546-cc7a15b64bfe'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET id_sezione='b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid, id_tipo_documento='6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, fl_obbligatorio='NO', fl_richiede_firma='NO', fl_sostituibile='YES', nr_ordine=20, nt_note='Altri tipi di file PER TUTTE LE VARIAZIONI', dt_inizio_validita='2026-02-16 17:58:22.677', dt_fine_validita=NULL
WHERE id='229dea35-82bc-44c0-aa4c-31c69f6982ff'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET id_sezione='e04f9e9e-f587-4c7d-936a-b44ac4a1f2f7'::uuid, id_tipo_documento='6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, fl_obbligatorio='NO', fl_richiede_firma='NO', fl_sostituibile='YES', nr_ordine=20, nt_note='Altri tipi di file PER TUTTE LE VARIAZIONI', dt_inizio_validita='2026-02-16 17:58:22.677', dt_fine_validita=NULL
WHERE id='3a8e752f-f1a5-46b1-a1d7-e693bd1b6ea6'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET id_sezione='f87b4a3e-2c3a-4b07-a802-487832e16d39'::uuid, id_tipo_documento='6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, fl_obbligatorio='NO', fl_richiede_firma='NO', fl_sostituibile='YES', nr_ordine=20, nt_note='Altri tipi di file PER TUTTE LE VARIAZIONI', dt_inizio_validita='2026-02-16 17:58:22.677', dt_fine_validita=NULL
WHERE id='78ebbabe-f471-4325-abc0-aa6130ea3351'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET id_sezione='a4f9c4e3-9eaf-466d-a20f-5b72a5168f55'::uuid, id_tipo_documento='6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, fl_obbligatorio='NO', fl_richiede_firma='NO', fl_sostituibile='YES', nr_ordine=20, nt_note='Altri tipi di file PER TUTTE LE VARIAZIONI', dt_inizio_validita='2026-02-16 17:58:22.677', dt_fine_validita=NULL
WHERE id='9d225ec0-eae2-40fe-9246-115334df4036'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET id_sezione='57a1d956-27b2-4bc1-b1ff-e4d57fda60e2'::uuid, id_tipo_documento='6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, fl_obbligatorio='NO', fl_richiede_firma='NO', fl_sostituibile='YES', nr_ordine=20, nt_note='Altri tipi di file PER TUTTE LE VARIAZIONI', dt_inizio_validita='2026-02-16 17:58:22.677', dt_fine_validita=NULL
WHERE id='17fe9577-7989-430b-9cdb-72d9db484d11'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET id_sezione='d27a9d4b-c87a-4f88-b0ca-9638f84f6b07'::uuid, id_tipo_documento='6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, fl_obbligatorio='NO', fl_richiede_firma='NO', fl_sostituibile='YES', nr_ordine=20, nt_note='Altri tipi di file PER TUTTE LE VARIAZIONI', dt_inizio_validita='2026-02-16 17:58:22.677', dt_fine_validita=NULL
WHERE id='6032db7c-db53-4e5a-96cf-5291388102fc'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET id_sezione='b22e6bc5-7e6c-4b7a-b35d-5a7e5f97a683'::uuid, id_tipo_documento='6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, fl_obbligatorio='NO', fl_richiede_firma='NO', fl_sostituibile='YES', nr_ordine=20, nt_note='Altri tipi di file PER TUTTE LE VARIAZIONI', dt_inizio_validita='2026-02-16 17:58:22.677', dt_fine_validita=NULL
WHERE id='f8aa724d-c30d-4647-92f0-50ad9e09b77b'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET id_sezione='0a35b992-ef18-4a56-82e7-cdf08dbd0a16'::uuid, id_tipo_documento='6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, fl_obbligatorio='NO', fl_richiede_firma='NO', fl_sostituibile='YES', nr_ordine=20, nt_note='Altri tipi di file PER TUTTE LE VARIAZIONI', dt_inizio_validita='2026-02-16 17:58:22.677', dt_fine_validita=NULL
WHERE id='da7d09be-14cb-4c5f-87e4-d51a24b7432a'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET id_sezione='be21a2e4-c07d-4a44-b6af-4667deae1b3f'::uuid, id_tipo_documento='6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, fl_obbligatorio='NO', fl_richiede_firma='NO', fl_sostituibile='YES', nr_ordine=20, nt_note='Altri tipi di file PER TUTTE LE VARIAZIONI', dt_inizio_validita='2026-02-16 17:58:22.677', dt_fine_validita=NULL
WHERE id='4c2fde4f-58b3-4d23-a97b-edaa0301950f'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET id_sezione='e55d6c40-2b18-4f70-8f97-8ed9b8e6dbbc'::uuid, id_tipo_documento='6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, fl_obbligatorio='NO', fl_richiede_firma='NO', fl_sostituibile='YES', nr_ordine=20, nt_note='Altri tipi di file PER TUTTE LE VARIAZIONI', dt_inizio_validita='2026-02-16 17:58:22.677', dt_fine_validita=NULL
WHERE id='6c2c9e32-a83e-48d2-aee0-59f4469bd54e'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET id_sezione='76a7eb17-0e9d-4a7c-bf5f-232c7df0b0a1'::uuid, id_tipo_documento='6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, fl_obbligatorio='NO', fl_richiede_firma='NO', fl_sostituibile='YES', nr_ordine=20, nt_note='Altri tipi di file PER TUTTE LE VARIAZIONI', dt_inizio_validita='2026-02-16 17:58:22.677', dt_fine_validita=NULL
WHERE id='b7ca3731-2a83-4d14-9d40-622d4f3def36'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET id_sezione='899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid, id_tipo_documento='6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, fl_obbligatorio='NO', fl_richiede_firma='NO', fl_sostituibile='YES', nr_ordine=20, nt_note='Altri tipi di file PER TUTTE LE VARIAZIONI', dt_inizio_validita='2026-02-16 17:58:22.677', dt_fine_validita=NULL
WHERE id='b78f97ed-a7f8-4996-a519-dc71feb919b3'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET id_sezione='0ed70b4f-9b1e-4370-8f8a-3a28bcf95627'::uuid, id_tipo_documento='6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, fl_obbligatorio='NO', fl_richiede_firma='NO', fl_sostituibile='YES', nr_ordine=20, nt_note='Altri tipi di file PER TUTTE LE VARIAZIONI', dt_inizio_validita='2026-02-16 17:58:22.677', dt_fine_validita=NULL
WHERE id='10da3384-9c8d-4ed6-8612-cb3b9114f87d'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET id_sezione='e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid, id_tipo_documento='6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, fl_obbligatorio='NO', fl_richiede_firma='NO', fl_sostituibile='YES', nr_ordine=20, nt_note='Altri tipi di file PER TUTTE LE VARIAZIONI', dt_inizio_validita='2026-02-16 17:58:22.677', dt_fine_validita=NULL
WHERE id='d1a7944b-d869-4a88-a2c1-e2d64fb6bba6'::uuid;
UPDATE eplusop.ops_chk_mtd_sezione_allegato
SET id_sezione='b7efdb18-eeb3-441f-9d99-31b7e87b8a39'::uuid, id_tipo_documento='6e527de4-f8aa-490a-a285-fdb587a933c3'::uuid, fl_obbligatorio='NO', fl_richiede_firma='NO', fl_sostituibile='YES', nr_ordine=20, nt_note='Altri tipi di file PER TUTTE LE VARIAZIONI', dt_inizio_validita='2026-02-16 17:58:22.677', dt_fine_validita=NULL
WHERE id='f1731247-0151-4597-b0e9-a5ce8b2cba50'::uuid;

UPDATE eplusop.ops_chk_mtd_sezione
SET id_gruppo='18e8a013-1c87-47a7-a77e-c67b2202f777'::uuid, cd_sezione='EME_RV_EMENDAMENTO_UCRAINA', dl_descrizione='Emendamento Ucraina', nr_ordine=50, fl_attiva='YES', fl_minor_change='NO', fl_richiede_emendamento='YES', nt_note=NULL, dt_inizio_validita='2026-02-24 22:16:58.377', dt_fine_validita=NULL, ts_disabilitazione=NULL, fl_duplicabile='YES', id_tipo='5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, fl_abilita_reject='NO'
WHERE id='fdcebbda-0f35-4ff9-a1b8-4a26e10cb1e7'::uuid;

INSERT INTO eplusop.ops_chk_mtd_sezione
(id, id_gruppo, cd_sezione, dl_descrizione, nr_ordine, fl_attiva, fl_minor_change, fl_richiede_emendamento, nt_note, dt_inizio_validita, dt_fine_validita, ts_disabilitazione, fl_duplicabile, id_tipo, fl_abilita_reject)
VALUES('f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, 'd1b7d493-4616-4d7f-b5ea-d6d86b056bbd'::uuid, 'EME_RV_KA220_RIP_BUDGET', 'Ripartizione budget tra work-package', 30, 'YES', 'NO', 'YES', NULL, '2026-02-24 22:16:58.362', NULL, NULL, 'NO', '5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid, 'YES');

INSERT INTO eplusop.ops_chk_mtd_campo
(id, id_sezione, cd_campo, dl_label, dl_print_label, tp_dato, fl_obbligatorio, nr_ordine, ds_query_sql, ds_value_query_sql, vl_default, vl_regex, ds_error_message, fl_attivo, dt_inizio_validita, dt_fine_validita, fl_richiesta_integrazione, id_richiesta_integrazione, fl_da_confermare)
VALUES('04d6e52c-f896-4961-971d-f261bdaf60d8'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, 'EME_RV_KA220_RIP_BUDGET', 'Ripartizione budget tra work-package', NULL, 'BOOLEAN', 'YES', 30, NULL, NULL, NULL, NULL, NULL, 'YES', '2026-01-23 16:53:09.107', NULL, 'NO', NULL, 'YES');


INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('18592b48-32bf-421a-8ee1-730f97d06230'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'ADU', 'KA121', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('16a7c970-2a78-4eea-8d5d-95fc1f9d48a8'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'SCH', 'KA121', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('d09c64c1-0332-4d04-82e7-12b7a93306de'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'ADU', 'KA122', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('fbc9703a-c670-4438-b969-4732e6352d77'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'SCH', 'KA122', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('11bc2f0d-a217-43b8-af5e-0817488e04ae'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'HED', 'KA131', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('4fcd73ae-57b3-4071-ae05-991b134d496d'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'HED', 'KA171', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('47536ff9-89ef-45e8-8bd9-4102382caa28'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'ADU', 'KA210', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('e63087dd-2ba8-4e50-acc8-9b1c21330987'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'SCH', 'KA210', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('fca5cbe2-4a18-465f-8126-9d3e1c502150'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'ADU', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('b78953a0-10cb-489e-9ebf-e0442d14737e'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('e3b8226b-3937-4f34-9a46-645ac082377a'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('65f6746a-7b66-421f-af94-d17d3cf24b21'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('3ff57e60-73c8-4bea-b192-03a93d847f9c'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('6cf69bb0-a942-4023-978d-535cb71d6339'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'HED', 'KA130', 'NO', '2026-01-23 17:36:14.968', NULL);

/* LUCA NON ESEGUITE IN QUANTO PRESENTI IN TU */
/*INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('877b714d-7434-4d94-aa16-ca6a9b37601f'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'SCH', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('8ea3cb10-546c-4c61-ac2c-4835da155ebd'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'HED', 'KA220', 'YES', '2026-01-23 17:36:14.968', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('8db9c79c-ece9-4ef4-89cc-14d330d0a1ee'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'ADU', 'KA120', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('77b75bdd-dbb5-4ccd-848e-814125992e27'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'SCH', 'KA120', 'NO', '2026-01-23 17:36:14.968', NULL);
INSERT INTO eplusop.ops_chk_cfg_abilitazioni_sezione
(id, id_sezione, yr_call, cd_round, cd_settore, cd_ka, fl_abilitato, dt_inizio_validita, dt_fine_validita)
VALUES('8f0c6e20-081b-4510-bfed-e6c33d6e4d2f'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, NULL, NULL, 'HED', 'KA130', 'NO', '2026-01-23 17:36:14.968', NULL);*/

INSERT INTO eplusop.ops_chk_mtd_sezione_allegato
(id, id_sezione, id_tipo_documento, fl_obbligatorio, fl_richiede_firma, fl_sostituibile, nr_ordine, nt_note, dt_inizio_validita, dt_fine_validita)
VALUES('29146531-59c5-4622-9c1c-2e15382bbad1'::uuid, 'f8a7ca4f-3f5d-4d30-be7d-f3d76560bacd'::uuid, 'ab02eb75-f299-4066-aa37-5d51fe75603c'::uuid, 'YES', 'NO', 'YES', 30, 'Richiesta di variazione PER TUTTE LE VARIAZIONI', '2026-02-16 17:59:53.254', NULL);

INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('7ff8aa9f-79c0-4443-b711-fdfcb6ecc824'::uuid, '127b0509-9f4f-4549-9e8e-50f76cc4634c'::uuid, '3182be25-0eb2-4eaf-8e67-acba9a952d60'::uuid, 'YES');

INSERT INTO eplusop.ops_chk_cfg_variazione_sezione
(id, id_variazione, id_sezione, fl_attiva)
VALUES('2c83b89c-651d-404e-8702-c3e803c15fbb'::uuid, '8af422c3-1c89-4d5d-8085-860ee1b6ed3f'::uuid, '8a3cb782-96ec-4776-a393-e49af9799416'::uuid, 'YES');


