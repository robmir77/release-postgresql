INSERT INTO eplusop.ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('f1f2f3f4-f5f6-f7f8-f9f0-f1f2f3f4f5f6'::uuid, 'a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d'::uuid, 'EME_RV_MAP_PDP_DURATA_PROROGA', 'SQL_QUERY', 'SELECT TO_CHAR(p.project_start_date, ''YYYY-MM-DD'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}'' LIMIT 1', NULL, 10, '2026-10-27 00:00:00.000', NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('ca0d032e-56a0-4e5d-89eb-74f0298d92d0'::uuid, 'db0d1f8a-6ae1-4698-a758-e8aaa9eaeaf6'::uuid, 'EME_RV_MAP_SDP_RIPRESA_ATTIVITA', 'SQL_QUERY', 'SELECT CAST(CAST(DATE_PART(''year'', AGE(TO_DATE(:EME_RV_MAP_SDP_RIPRESA_ATTIVITA, ''YYYY-MM-DD''), TO_DATE(:EME_RV_MAP_SDP_DURATA_SOSPENSIONE, ''YYYY-MM-DD''))) * 12 + DATE_PART(''month'', AGE(TO_DATE(:EME_RV_MAP_SDP_RIPRESA_ATTIVITA, ''YYYY-MM-DD''), TO_DATE(:EME_RV_MAP_SDP_DURATA_SOSPENSIONE, ''YYYY-MM-DD''))) + 1 AS INTEGER) AS TEXT) FROM eplusop.eu_project WHERE eu_project.project_code = ''{project_code}'' LIMIT 1', NULL, 1, '2026-10-15 18:10:49.075', NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('9a8b7c6d-5e4f-3a2b-1c0d-0e9f8a7b6c5d'::uuid, 'a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d'::uuid, 'EME_RV_MAP_PDP_DURATA_PROROGA', 'SQL_QUERY', 'SELECT TO_CHAR(p.project_start_date, ''YYYY-MM-DD'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}'' LIMIT 1', NULL, 10, '2026-10-27 00:00:00.000', NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('7f8e9d0a-1b2c-3d4e-5f6a-7b8c9d0e1f2a'::uuid, 'a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d'::uuid, 'EME_RV_MAP_PDP_DURATA_PROROGA', 'SQL_QUERY', 'SELECT TO_CHAR(p.project_start_date, ''YYYY-MM-DD'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}'' LIMIT 1', NULL, 10, '2026-10-27 00:00:00.000', NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('c1a2b3c4-d5e6-4f7a-8b9c-0d1e2f3a4b5c'::uuid, '0b47e588-14d9-4689-a691-2cc0d8adc55a'::uuid, 'EME_RV_MAP_PDP_DURATA_PROROGA', 'SQL_QUERY', 'SELECT CAST(p.duration_in_months + CAST(:EME_RV_MAP_PDP_DURATA_PROROGA AS INTEGER) AS TEXT)
        FROM eplusop.eu_project p
        WHERE p.project_code = ''{project_code}''
        LIMIT 1', NULL, 10, '2026-10-27 00:00:00.000', NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('e2f3a4b5-c6d7-4e8f-9a0b-1c2d3e4f5a6b'::uuid, 'b2c3d4e5-f6a7-4b5c-9d0e-1f2a3b4c5d6e'::uuid, 'EME_RV_MAP_PDP_DURATA_PROROGA', 'SQL_QUERY', 'SELECT TO_CHAR(p.project_start_date + (p.duration_in_months + CAST(:EME_RV_MAP_PDP_DURATA_PROROGA AS INTEGER)) * INTERVAL ''1 month'' - INTERVAL ''1 day'', ''YYYY-MM-DD'')
        FROM eplusop.eu_project p
        WHERE p.project_code = ''{project_code}''
        LIMIT 1', NULL, 10, '2026-10-27 00:00:00.000', NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('0a27b84e-ccf3-469f-8bff-119e0d147285'::uuid, '0e3b3281-c809-4f2c-b1b2-4f0ff4fa910f'::uuid, 'EME_RV_MAP_CDIA_DATA_INIZIO', 'SQL_QUERY', 'SELECT TO_CHAR(TO_DATE(:EME_RV_MAP_CDIA_DATA_INIZIO, ''YYYY-MM-DD'') + (p.duration_in_months * INTERVAL ''1 month'') - INTERVAL ''1 day'', ''YYYY-MM-DD'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}''', NULL, 10, '2026-10-23 00:00:00.000', NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('f3e4d5c6-b7a8-4f9e-0d1c-2e3f4a5b6c7d'::uuid, '8c047efb-7066-4069-87e9-3027f3804abd'::uuid, 'EME_RV_MAP_CDIA_DATA_INIZIO', 'SQL_QUERY', 'SELECT CAST(p.duration_in_months AS TEXT) FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}'' LIMIT 1', NULL, 10, '2026-01-27 10:53:38.763', NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('e1e2e3e4-e5e6-e7e8-e9e0-e1e2e3e4e5e6'::uuid, 'a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d'::uuid, 'EME_RV_MAP_PDP_DURATA_PROROGA', 'SQL_QUERY', 'SELECT TO_CHAR(p.project_start_date, ''YYYY-MM-DD'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}'' LIMIT 1', NULL, 10, '2026-10-27 00:00:00.000', NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('d1e2f3a4-b5c6-4d7e-8f9a-0b1c2d3e4f5a'::uuid, 'a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d'::uuid, 'EME_RV_MAP_PDP_DURATA_PROROGA', 'SQL_QUERY', 'SELECT TO_CHAR(p.project_start_date, ''YYYY-MM-DD'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}''', NULL, 10, '2026-10-23 00:00:00.000', NULL);
INSERT INTO eplusop.ops_chk_mtd_campo_calcolo
(id, id_campo_calcolato, cd_campo_trigger, tp_calcolo, ds_calcolo_sql, cd_formula, nr_priorita, dt_inizio_validita, dt_fine_validita)
VALUES('c3d4e5f6-a7b8-4c5d-0e1f-2a3b4c5d6e7f'::uuid, 'b2c3d4e5-f6a7-4b5c-9d0e-1f2a3b4c5d6e'::uuid, 'EME_RV_MAP_PDP_NUOVA_DURATA', 'SQL_QUERY', 'SELECT TO_CHAR(p.project_start_date + (CAST(:EME_RV_MAP_PDP_NUOVA_DURATA AS INTEGER) * INTERVAL ''1 month''), ''YYYY-MM-DD'') FROM eplusop.eu_project p WHERE p.project_code = ''{project_code}''', NULL, 10, '2026-10-23 00:00:00.000', NULL);