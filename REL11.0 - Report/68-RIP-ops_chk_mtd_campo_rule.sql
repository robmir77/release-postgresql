/* CONFIGURAZIONE RULE CAMPO CHECKLIST */
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('df0d964b-787d-45da-aec5-b55938f7f7c5'::uuid, 'abdc2730-06e2-4881-ad6a-9b8c9ad63ea6'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('3ef16252-252d-4bff-b2ac-3aed0db42528'::uuid, 'abdc2730-06e2-4881-ad6a-9b8c9ad63ea6'::uuid, 'RIP_PER_CHK_KA220_SCH_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('ea225b2a-6939-4b16-8a1d-7e09318b4650'::uuid, '5fd55b0f-9168-4be6-8abf-1ac25cf062cd'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('0acabce1-198d-43f2-ba18-f2e5fabb798c'::uuid, '8228cc66-2893-40e2-a3f6-d35435c943cd'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('6609e5ea-8b89-47a4-b98b-356cbc78e39a'::uuid, '8228cc66-2893-40e2-a3f6-d35435c943cd'::uuid, 'RIP_PER_CHK_KA220_ADU_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('9b4d5372-a8e3-4ba7-aa4e-ac6a34e6a1cf'::uuid, '920e4adc-5af3-497d-8786-39c49792c6af'::uuid, 'RIP_PER_CHK_KA220_HED_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('701d67cc-61db-4488-8b23-9988aa0bb625'::uuid, '920e4adc-5af3-497d-8786-39c49792c6af'::uuid, 'RIP_PER_CHK_KA220_HED_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('fc635797-739d-4c53-b0e7-9ca0e6035cbc'::uuid, 'ce23502d-8914-499c-bcad-02ff1f946293'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('15af7475-5650-486f-8095-840d0e8ab68f'::uuid, 'd2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, 'RIP_ACC_PRG_CHK_KA220_GIUDIZIO_SITO_WEB', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('1aafc878-757e-491d-9aeb-fb3404e10a1a'::uuid, 'e7f2cf6d-6909-484c-9aa0-80159738daff'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_SITO_WEB', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('4a19501e-ffa6-4f95-8851-222ddc637cf2'::uuid, '68bd6901-4746-42f2-afe7-24b2366b8d35'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_SITO_WEB', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('4f7cc22d-79bc-4eed-bb95-14dccf87d6f2'::uuid, 'f95a8d15-b7e6-443c-b9d5-3ca2557d2ae4'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_ELEMENTI_POSITIVI', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('b946b89c-efc6-4a2a-b388-7da33345e008'::uuid, 'f95a8d15-b7e6-443c-b9d5-3ca2557d2ae4'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_ELEMENTI_POSITIVI', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('abe2595d-ebb7-4ab1-a3be-e2cdd6623013'::uuid, 'c246aaec-e366-40cd-9021-19954056a205'::uuid, 'RIP_ACC_PRG_CHK_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('dcb70dfb-65ad-4547-8b65-23f93aec2718'::uuid, 'c246aaec-e366-40cd-9021-19954056a205'::uuid, 'RIP_ACC_PRG_CHK_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('371d481a-342f-464c-bfee-41cd37d7bb03'::uuid, 'd2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_SITO_WEB', 'YES', 'TEXT', NULL, 'YES', 2, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('5b4f40f7-db64-43b0-b9ce-6270bec5a658'::uuid, 'd2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, 'RIP_ACC_PRG_CHK_GIUDIZIO_SITO_WEB', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('373417e0-bb94-401a-b6b2-df431900a99e'::uuid, '5fd55b0f-9168-4be6-8abf-1ac25cf062cd'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('e8af9cb7-ce9e-4f32-bc28-dd40e576ac89'::uuid, 'ce23502d-8914-499c-bcad-02ff1f946293'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_ELEMENTI_POSITIVI', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('f09f40ec-66ae-4a30-a3bf-78cfb99246a9'::uuid, 'd2c2d14a-351c-4467-b246-eefe2b66cacb'::uuid, 'RIP_ACC_PRG_CHK_KA220_GIUDIZIO_SITO_WEB', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('38c2f211-a2d9-4502-92ac-faec6f809784'::uuid, 'e7f2cf6d-6909-484c-9aa0-80159738daff'::uuid, 'RIP_PER_CHK_KA220_GIUDIZIO_SITO_WEB', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('f9a03686-5894-4a28-83a2-391aff62db1d'::uuid, '68bd6901-4746-42f2-afe7-24b2366b8d35'::uuid, 'RIP_PRO_CHK_KA220_GIUDIZIO_SITO_WEB', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('0badae38-1126-4bef-8b76-229f898c3b01'::uuid, 'a73db055-58b9-4dbd-8723-5fb6af69558b'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('af942098-3e3b-414b-8853-ec683a275d83'::uuid, 'a73db055-58b9-4dbd-8723-5fb6af69558b'::uuid, 'RIP_PRO_CHK_KA220_SCH_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('4e88b200-623c-40d7-9dfa-ec491123e102'::uuid, '0ab41f4b-a701-41b7-9427-7ea139d7386f'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('61a41c4f-559a-4289-a41a-7178b4399c0b'::uuid, '0ab41f4b-a701-41b7-9427-7ea139d7386f'::uuid, 'RIP_PRO_CHK_KA220_ADU_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('08582827-5608-4332-80bb-1b5b0f72979b'::uuid, '920e4adc-5af3-497d-8786-39c49792c6af'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('29bb71e1-04e5-4108-a944-7eb4a26a69d3'::uuid, '427df0c0-63e8-497b-a002-9471bf782581'::uuid, 'RIP_PRO_CHK_KA220_HED_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('595173c6-6453-496d-946d-18f3ec86d5d3'::uuid, 'c4809799-36de-4470-b2de-11f71ed87d57'::uuid, 'RIP_PER_CHK_KA171_FL_ALTRO', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('055743f5-ae1b-41c0-9d06-c9e81ee90f2f'::uuid, 'c4809799-36de-4470-b2de-11f71ed87d57'::uuid, 'RIP_PER_CHK_KA171_FL_ALTRO', 'YES', 'TEXT', NULL, 'NO', 1, '2026-04-14 13:14:38.494', NULL)
    ON CONFLICT (id) DO UPDATE SET
    id_campo = EXCLUDED.id_campo,
                            cd_campo_condizione = EXCLUDED.cd_campo_condizione,
                            vl_condizione = EXCLUDED.vl_condizione,
                            tp_dato_risultante = EXCLUDED.tp_dato_risultante,
                            ds_query_sql_risultante = EXCLUDED.ds_query_sql_risultante,
                            fl_obbligatorio_risultante = EXCLUDED.fl_obbligatorio_risultante,
                            nr_priorita = EXCLUDED.nr_priorita,
                            dt_inizio_validita = EXCLUDED.dt_inizio_validita,
                            dt_fine_validita = EXCLUDED.dt_fine_validita,
                            id_sezione = EXCLUDED.id_sezione;
