INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('65b93f40-fcbb-4965-a30e-dc89dc0b16a2'::uuid, '12210b15-f712-48a3-987d-4df724dfdd0c'::uuid, 'EME_RV_CDO_CIS_NAZIONE', '!=ITALIA', 'TEXT', NULL, 'YES', 2, '2026-02-03 12:26:28.837', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('a84db818-2a42-454b-96f5-354f690be246'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, 'EME_CHK_PARERE', 'Positivo', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-03-17 10:55:05.977', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('4112592e-f156-437f-b530-e46a5fc26e6b'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, 'EME_CHK_PARERE', 'Negativo', 'TEXT', NULL, 'YES', 2, '2026-03-17 10:55:05.996', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('5a8f20f5-90c5-4377-88bc-b10f05e96a30'::uuid, NULL, NULL, 'AT_LEAST_ONE_OF(EME_RV_CDO_CCB_IBAN_TU,EME_RV_CDO_CCB_IBAN_COMMERCIALE)', 'BOOLEAN', 'Compilare almeno uno tra: Tesoreria Unica o IBAN commerciale', 'NO', 10, '2026-10-15 14:13:52.235', NULL, '8e8f6740-3d96-4a2b-88ae-c39a499f939b'::uuid);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('184c419c-cbd5-4a63-a05c-2a5b5f5c6b18'::uuid, '0e3b3281-c809-4f2c-b1b2-4f0ff4fa910f'::uuid, NULL, 'ALERT_IF_EXCEEDS_PROJECT_END', 'TEXT', 'CASE WHEN TO_DATE(:EME_RV_MAP_CDIA_DATA_FINE, ''YYYY-MM-DD'') > p.project_end_date THEN ''ATTENZIONE: La nuova data fine attività ('' || TO_CHAR(TO_DATE(:EME_RV_MAP_CDIA_DATA_FINE, ''YYYY-MM-DD''), ''DD/MM/YYYY'') || '') supera la data fine del progetto ('' || TO_CHAR(p.project_end_date, ''DD/MM/YYYY'') || ''). La durata del progetto non può essere modificata.'' ELSE NULL END', 'NO', 100, '2026-10-23 00:00:00.000', NULL, '899b2845-4f03-4017-a7a4-7db2aa5e6f15'::uuid);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('e1f2d3c4-b5a6-4e7f-8d9e-0f1a2b3c4d5f'::uuid, 'f1e2d3c4-b5a6-4e7f-8d9e-0f1a2b3c4d5e'::uuid, 'EME_CHK_PARERE', 'Positivo', 'TEXT', NULL, 'YES', 20, '2026-11-09 00:00:00.000', NULL, '23cf2c6a-328c-4646-a364-9d523866786d'::uuid);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('563de1b9-2f19-4777-9c73-6a06e58e785d'::uuid, '5f622b0a-1138-41c5-8181-c6cae0eb1124'::uuid, 'EME_CHK_PARERE', 'Negativo', 'HIDDEN_TEXT', NULL, 'NO', 2, '2026-03-17 10:55:05.996', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('603951ca-c73c-4286-a987-343c72e1f5cd'::uuid, '97fe66ed-ac48-4da2-9e8c-64f90a902e86'::uuid, 'EME_RV_MAP_SDP_DURATA_SOSPENSIONE', '<=FIELD:EME_RV_MAP_SDP_RIPRESA_ATTIVITA', 'DATE', NULL, 'YES', 1, '2026-07-15 16:22:29.717', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('d18e795e-dac7-43fb-8b08-0563bcaac380'::uuid, '191c2d16-e285-41a6-8730-03003df90c86'::uuid, 'EME_RV_MAP_SDP_RIPRESA_ATTIVITA', '>=FIELD:EME_RV_MAP_SDP_DURATA_SOSPENSIONE', 'DATE', NULL, 'YES', 1, '2026-07-15 16:22:29.717', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('df0d964b-787d-45da-aec5-b55938f7f7c5'::uuid, 'abdc2730-06e2-4881-ad6a-9b8c9ad63ea6'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('3ef16252-252d-4bff-b2ac-3aed0db42528'::uuid, 'abdc2730-06e2-4881-ad6a-9b8c9ad63ea6'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('ea225b2a-6939-4b16-8a1d-7e09318b4650'::uuid, '5fd55b0f-9168-4be6-8abf-1ac25cf062cd'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('0acabce1-198d-43f2-ba18-f2e5fabb798c'::uuid, '8228cc66-2893-40e2-a3f6-d35435c943cd'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('6609e5ea-8b89-47a4-b98b-356cbc78e39a'::uuid, '8228cc66-2893-40e2-a3f6-d35435c943cd'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('9b4d5372-a8e3-4ba7-aa4e-ac6a34e6a1cf'::uuid, '920e4adc-5af3-497d-8786-39c49792c6af'::uuid, 'RIP_PER_CHK_KA220_HED_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('701d67cc-61db-4488-8b23-9988aa0bb625'::uuid, '920e4adc-5af3-497d-8786-39c49792c6af'::uuid, 'RIP_PER_CHK_KA220_HED_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('fc635797-739d-4c53-b0e7-9ca0e6035cbc'::uuid, 'ce23502d-8914-499c-bcad-02ff1f946293'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('15af7475-5650-486f-8095-840d0e8ab68f'::uuid, 'd2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, 'RIP_ACC_PRG_CHK_KA220_GIUDIZIO_SITO_WEB', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('1aafc878-757e-491d-9aeb-fb3404e10a1a'::uuid, 'e7f2cf6d-6909-484c-9aa0-80159738daff'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_SITO_WEB', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('4a19501e-ffa6-4f95-8851-222ddc637cf2'::uuid, '68bd6901-4746-42f2-afe7-24b2366b8d35'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_SITO_WEB', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('4f7cc22d-79bc-4eed-bb95-14dccf87d6f2'::uuid, 'f95a8d15-b7e6-443c-b9d5-3ca2557d2ae4'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_ELEMENTI_POSITIVI', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('b946b89c-efc6-4a2a-b388-7da33345e008'::uuid, 'f95a8d15-b7e6-443c-b9d5-3ca2557d2ae4'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_ELEMENTI_POSITIVI', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('abe2595d-ebb7-4ab1-a3be-e2cdd6623013'::uuid, 'c246aaec-e366-40cd-9021-19954056a205'::uuid, 'RIP_ACC_PRG_CHK_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('dcb70dfb-65ad-4547-8b65-23f93aec2718'::uuid, 'c246aaec-e366-40cd-9021-19954056a205'::uuid, 'RIP_ACC_PRG_CHK_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('371d481a-342f-464c-bfee-41cd37d7bb03'::uuid, 'd2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_SITO_WEB', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('5b4f40f7-db64-43b0-b9ce-6270bec5a658'::uuid, 'd2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_SITO_WEB', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('373417e0-bb94-401a-b6b2-df431900a99e'::uuid, '5fd55b0f-9168-4be6-8abf-1ac25cf062cd'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('e8af9cb7-ce9e-4f32-bc28-dd40e576ac89'::uuid, 'ce23502d-8914-499c-bcad-02ff1f946293'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('f09f40ec-66ae-4a30-a3bf-78cfb99246a9'::uuid, 'd2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, 'RIP_ACC_PRG_CHK_KA220_GIUDIZIO_SITO_WEB', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('38c2f211-a2d9-4502-92ac-faec6f809784'::uuid, 'e7f2cf6d-6909-484c-9aa0-80159738daff'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_SITO_WEB', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('f9a03686-5894-4a28-83a2-391aff62db1d'::uuid, '68bd6901-4746-42f2-afe7-24b2366b8d35'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_SITO_WEB', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('0badae38-1126-4bef-8b76-229f898c3b01'::uuid, 'a73db055-58b9-4dbd-8723-5fb6af69558b'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('af942098-3e3b-414b-8853-ec683a275d83'::uuid, 'a73db055-58b9-4dbd-8723-5fb6af69558b'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('4e88b200-623c-40d7-9dfa-ec491123e102'::uuid, '0ab41f4b-a701-41b7-9427-7ea139d7386f'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('61a41c4f-559a-4289-a41a-7178b4399c0b'::uuid, '0ab41f4b-a701-41b7-9427-7ea139d7386f'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('08582827-5608-4332-80bb-1b5b0f72979b'::uuid, '920e4adc-5af3-497d-8786-39c49792c6af'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('29bb71e1-04e5-4108-a944-7eb4a26a69d3'::uuid, '427df0c0-63e8-497b-a002-9471bf782581'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('595173c6-6453-496d-946d-18f3ec86d5d3'::uuid, 'c4809799-36de-4470-b2de-11f71ed87d57'::uuid, 'RIP_PER_CHK_KA171_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('055743f5-ae1b-41c0-9d06-c9e81ee90f2f'::uuid, 'c4809799-36de-4470-b2de-11f71ed87d57'::uuid, 'RIP_PER_CHK_KA171_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('a4a1e0d8-8116-4d85-8284-cf5be2ec12a9'::uuid, 'fd9ce48d-ffd5-4b12-a092-6cb02f038bdb'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'ITALIA', 'SELECT_QUERY', 'SELECT amtp.cd_sigla as lable, TRIM(amtp.nm_provincia) as value
     FROM eplusop.apl_mtd_trt_province amtp
     ORDER BY lable', 'YES', 1, '2026-02-03 12:24:38.080', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('231cf0c5-8829-4d2c-a638-67a56dd097b5'::uuid, 'fd9ce48d-ffd5-4b12-a092-6cb02f038bdb'::uuid, 'EME_RV_CDO_CIS_NAZIONE', '!=ITALIA', 'TEXT', NULL, 'YES', 2, '2026-02-03 12:24:38.159', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('5adec96f-96d9-4bed-92f5-2e2637935174'::uuid, '5f622b0a-1138-41c5-8181-c6cae0eb1124'::uuid, 'EME_CHK_PARERE', 'Positivo', 'TEXT', NULL, 'YES', 1, '2026-03-17 10:55:05.977', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('e862b6b1-8ecc-4a90-8444-2d8fe9fdd93f'::uuid, 'fa4dc381-b834-4d5c-b7cc-443741d82d5b'::uuid, 'EME_RV_CDO_CIS_NAZIONE', '!=ITALIA', 'TEXT', NULL, 'YES', 2, '2026-02-03 12:26:28.867', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('131fa343-df65-4e8f-a5ff-b56e86ecfad3'::uuid, 'db0d1f8a-6ae1-4698-a758-e8aaa9eaeaf6'::uuid, NULL, '>=0', 'BOOLEAN', 'I mesi di sospensione non possono essere negativi', 'NO', 5, '2026-10-15 18:10:54.234', NULL, 'e6c34c59-2ec8-441b-b2ff-6e1c82c97f91'::uuid);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('296cd093-0ed5-4da7-946c-0d4969ead187'::uuid, '12210b15-f712-48a3-987d-4df724dfdd0c'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'ITALIA', 'SELECT_QUERY', 'SELECT TRIM(amtc.nm_comune) as lable, TRIM(amtc.nm_comune) as value FROM eplusop.apl_mtd_trt_comuni amtc WHERE amtc.cd_provincia = :EME_RV_CDO_CIS_PROVINCIA ORDER BY value', 'YES', 1, '2026-02-03 12:26:28.820', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('5a8f20f5-90c5-4377-88bc-b10f05e96a31'::uuid, NULL, NULL, 'AT_LEAST_ONE_OF(EME_RV_CDO_CCB_IBAN_TU,EME_RV_CDO_CCB_IBAN_COMMERCIALE)', 'BOOLEAN', 'Compilare almeno uno tra: Tesoreria Unica o IBAN commerciale', 'NO', 10, '2026-10-15 14:13:52.235', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('6f3ebef4-6486-4f1c-81ba-9c098d810930'::uuid, NULL, NULL, 'AT_LEAST_ONE_OF(EME_RV_CDO_CAO_CODICE_FISCALE,EME_RV_CDO_CAO_NATURA_GIURIDICA,EME_RV_CDO_CAO_RAGIONE_SOCIALE,EME_RV_CDO_CO_NUOVO_OID)', 'BOOLEAN', 'Compilare almeno uno tra: Codice Fiscale, Natura Giuridica o Ragione Sociale, Nuovo OID', 'NO', 10, '2026-10-15 15:40:52.577', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff13'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff0d'::uuid, 'EME_RV_CDO_CIS_NAZIONE', '!=ITALIA', 'TEXT', NULL, 'YES', 2, '2026-10-23 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff11'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff09'::uuid, 'EME_RV_CDO_CIS_NAZIONE', '!=ITALIA', 'TEXT', NULL, 'YES', 2, '2026-10-23 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff12'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff0a'::uuid, 'EME_RV_CDO_CIS_NAZIONE', '!=ITALIA', 'TEXT', NULL, 'YES', 2, '2026-10-23 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff14'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff0a'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'ITALIA', 'SELECT_QUERY', 'SELECT TRIM(amtc.nm_comune) as lable, TRIM(amtc.nm_comune) as value FROM eplusop.apl_mtd_trt_comuni amtc WHERE amtc.cd_provincia = :EME_RV_CDO_CIS_PROVINCIA ORDER BY value', 'YES', 1, '2026-10-23 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff15'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff0d'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'ITALIA', 'SELECT_QUERY', 'SELECT amtc.cd_cap as lable, amtc.cd_cap as value FROM eplusop.apl_mtd_trt_comuni amtc WHERE TRIM(amtc.nm_comune) = :EME_RV_CDO_CIS_CITTA ORDER BY value', 'YES', 1, '2026-10-23 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('34cfe37f-150b-41d7-8cfc-1e626b211a27'::uuid, 'fa4dc381-b834-4d5c-b7cc-443741d82d5b'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'ITALIA', 'SELECT_QUERY', 'SELECT amtc.cd_cap as lable, amtc.cd_cap as value FROM eplusop.apl_mtd_trt_comuni amtc WHERE TRIM(amtc.nm_comune) = :EME_RV_CDO_CIS_CITTA ORDER BY value', 'YES', 1, '2026-02-03 12:26:28.853', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('58ad610a-1aa4-405d-8cef-6c5e44e87068'::uuid, '97fe66ed-ac48-4da2-9e8c-64f90a902e86'::uuid, 'EME_RV_MAP_SDP_DURATA_SOSPENSIONE', '<=FIELD:EME_RV_MAP_SDP_RIPRESA_ATTIVITA', 'DATE', NULL, 'YES', 1, '2026-04-29 14:05:20.310', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('e04bd036-555c-47e0-b68c-851d97cf2e67'::uuid, '191c2d16-e285-41a6-8730-03003df90c86'::uuid, 'EME_RV_MAP_SDP_RIPRESA_ATTIVITA', '>=FIELD:EME_RV_MAP_SDP_DURATA_SOSPENSIONE', 'DATE', NULL, 'YES', 1, '2026-04-29 14:05:39.629', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('4046a2b9-7a62-4104-ba89-33bdeb59bb90'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff05'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'NO', 'TEXT', NULL, 'YES', 1, '2026-10-28 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('e83d3f7e-3eaf-4cca-9574-b63d246e2eee'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff06'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'NO', 'TEXT', NULL, 'YES', 1, '2026-10-28 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('acef7195-935b-4807-8f6c-b593b877703d'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff05'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'YES', 'HIDDEN_TEXT', NULL, 'NO', 2, '2026-10-28 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('0eabbe48-813a-4326-9945-dc9627f146b9'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff06'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'YES', 'HIDDEN_TEXT', NULL, 'NO', 2, '2026-10-28 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('4046a2b9-7a62-4104-ba89-33bdeb59bb89'::uuid, '48979aa1-0f96-4c35-901e-7311530fd0bf'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'NO', 'TEXT', NULL, 'YES', 1, '2026-03-24 16:30:13.756', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('e83d3f7e-3eaf-4cca-9574-b63d246e2eed'::uuid, '7d1ba3ba-379f-4949-ba0d-40a3d1d3b326'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'NO', 'TEXT', NULL, 'YES', 1, '2026-03-24 16:30:13.756', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('acef7195-935b-4807-8f6c-b593b877703c'::uuid, '48979aa1-0f96-4c35-901e-7311530fd0bf'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'YES', 'HIDDEN_TEXT', NULL, 'NO', 2, '2026-03-24 16:54:31.232', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('0eabbe48-813a-4326-9945-dc9627f146b8'::uuid, '7d1ba3ba-379f-4949-ba0d-40a3d1d3b326'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'YES', 'HIDDEN_TEXT', NULL, 'NO', 2, '2026-03-24 16:54:31.246', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('22f353ec-2eba-460d-bba5-ee136a58e752'::uuid, '2fee2d6f-61f2-4917-b7b5-a9e8416b86dc'::uuid, 'EME_RV_CDO_CO_ACCORPAMENTO_ENTI', 'YES', 'TEXT', NULL, 'NO', 2, '2026-03-27 17:13:55.771', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('40a06b68-0535-452f-b34b-0a47c1c86d25'::uuid, '2fee2d6f-61f2-4917-b7b5-a9e8416b86dc'::uuid, 'EME_RV_CDO_CO_ACCORPAMENTO_ENTI', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 2, '2026-03-27 17:15:38.494', NULL, NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita, id_sezione)
VALUES('aabbccdd-eeff-4488-99aa-bbccddeeff10'::uuid, 'aabbccdd-eeff-4488-99aa-bbccddeeff09'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'ITALIA', 'SELECT_QUERY', 'SELECT amtp.cd_sigla as lable, TRIM(amtp.nm_provincia) as value FROM eplusop.apl_mtd_trt_province amtp ORDER BY lable', 'YES', 1, '2026-10-23 00:00:00.000', NULL, 'a1f27c10-1821-4f44-8fa9-2bc8e7e0a507'::uuid);