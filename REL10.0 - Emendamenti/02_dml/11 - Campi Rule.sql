INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('a84db818-2a42-454b-96f5-354f690be246'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, 'EME_CHK_PARERE', 'Positivo', 'HIDDEN_TEXT', NULL, 'NO', 1, '2026-03-17 10:55:05.977', NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('4112592e-f156-437f-b530-e46a5fc26e6b'::uuid, '0d2c98eb-d03a-4ee8-a896-2a35daa56b61'::uuid, 'EME_CHK_PARERE', 'Negativo', 'TEXT', NULL, 'YES', 2, '2026-03-17 10:55:05.996', NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('4046a2b9-7a62-4104-ba89-33bdeb59bb89'::uuid, '48979aa1-0f96-4c35-901e-7311530fd0bf'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'NO', 'TEXT', NULL, 'YES', 1, '2026-03-24 16:30:13.756', NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('e83d3f7e-3eaf-4cca-9574-b63d246e2eed'::uuid, '7d1ba3ba-379f-4949-ba0d-40a3d1d3b326'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'NO', 'TEXT', NULL, 'YES', 1, '2026-03-24 16:30:13.756', NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('acef7195-935b-4807-8f6c-b593b877703c'::uuid, '48979aa1-0f96-4c35-901e-7311530fd0bf'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'YES', 'HIDDEN_TEXT', NULL, 'NO', 2, '2026-03-24 16:54:31.232', NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('0eabbe48-813a-4326-9945-dc9627f146b8'::uuid, '7d1ba3ba-379f-4949-ba0d-40a3d1d3b326'::uuid, 'EME_RV_CDO_CCB_INTESTATARIO', 'YES', 'HIDDEN_TEXT', NULL, 'NO', 2, '2026-03-24 16:54:31.246', NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('a4a1e0d8-8116-4d85-8284-cf5be2ec12a9'::uuid, 'fd9ce48d-ffd5-4b12-a092-6cb02f038bdb'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'ITALIA', 'SELECT_QUERY', 'SELECT amtp.cd_sigla as lable, amtp.nm_provincia as value
     FROM eplusop.apl_mtd_trt_province amtp
     ORDER BY lable', 'YES', 1, '2026-02-03 12:24:38.080', NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('231cf0c5-8829-4d2c-a638-67a56dd097b5'::uuid, 'fd9ce48d-ffd5-4b12-a092-6cb02f038bdb'::uuid, 'EME_RV_CDO_CIS_NAZIONE', '!=ITALIA', 'TEXT', NULL, 'YES', 2, '2026-02-03 12:24:38.159', NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('65b93f40-fcbb-4965-a30e-dc89dc0b16a2'::uuid, '12210b15-f712-48a3-987d-4df724dfdd0c'::uuid, 'EME_RV_CDO_CIS_NAZIONE', '!=ITALIA', 'TEXT', NULL, 'YES', 2, '2026-02-03 12:26:28.837', NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('e862b6b1-8ecc-4a90-8444-2d8fe9fdd93f'::uuid, 'fa4dc381-b834-4d5c-b7cc-443741d82d5b'::uuid, 'EME_RV_CDO_CIS_NAZIONE', '!=ITALIA', 'TEXT', NULL, 'YES', 2, '2026-02-03 12:26:28.867', NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('296cd093-0ed5-4da7-946c-0d4969ead187'::uuid, '12210b15-f712-48a3-987d-4df724dfdd0c'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'ITALIA', 'SELECT_QUERY', 'SELECT amtc.nm_comune as lable, amtc.nm_comune as value FROM eplusop.apl_mtd_trt_comuni amtc WHERE amtc.cd_provincia = :EME_RV_CDO_CIS_PROVINCIA ORDER BY value', 'YES', 1, '2026-02-03 12:26:28.820', NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('34cfe37f-150b-41d7-8cfc-1e626b211a27'::uuid, 'fa4dc381-b834-4d5c-b7cc-443741d82d5b'::uuid, 'EME_RV_CDO_CIS_NAZIONE', 'ITALIA', 'SELECT_QUERY', 'SELECT amtc.cd_cap as lable, amtc.cd_cap as value FROM eplusop.apl_mtd_trt_comuni amtc WHERE amtc.nm_comune = :EME_RV_CDO_CIS_CITTA ORDER BY value', 'YES', 1, '2026-02-03 12:26:28.853', NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('22f353ec-2eba-460d-bba5-ee136a58e752'::uuid, '2fee2d6f-61f2-4917-b7b5-a9e8416b86dc'::uuid, 'EME_RV_CDO_CO_ACCORPAMENTO_ENTI', 'YES', 'TEXT', NULL, 'NO', 2, '2026-03-27 17:13:55.771', NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione, tp_dato_risultante, ds_query_sql_risultante, fl_obbligatorio_risultante, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('40a06b68-0535-452f-b34b-0a47c1c86d25'::uuid, '2fee2d6f-61f2-4917-b7b5-a9e8416b86dc'::uuid, 'EME_RV_CDO_CO_ACCORPAMENTO_ENTI', 'NO', 'HIDDEN_TEXT', NULL, 'NO', 2, '2026-03-27 17:15:38.494', NULL);