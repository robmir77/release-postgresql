INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione,
 fl_obbligatorio_risultante, tp_dato_risultante, ds_query_sql_risultante, nr_priorita)
VALUES (
    gen_random_uuid(),
    '97fe66ed-ac48-4da2-9e8c-64f90a902e86',
    'EME_RV_MAP_SDP_DURATA_SOSPENSIONE',
    '<=FIELD:EME_RV_MAP_SDP_RIPRESA_ATTIVITA',
    'YES',
    'DATE',  -- OBBLIGATORIO
    NULL,
    1
);

INSERT INTO eplusop.ops_chk_mtd_campo_rule
(id, id_campo, cd_campo_condizione, vl_condizione,
 fl_obbligatorio_risultante, tp_dato_risultante, ds_query_sql_risultante, nr_priorita)
VALUES (
    gen_random_uuid(),
    '191c2d16-e285-41a6-8730-03003df90c86',
    'EME_RV_MAP_SDP_RIPRESA_ATTIVITA',
    '>=FIELD:EME_RV_MAP_SDP_DURATA_SOSPENSIONE',
    'YES',
    'DATE',  -- OBBLIGATORIO
    NULL,
    1
);

INSERT INTO eplusop.rol_mtd_pfl_routes
(id, pt_route, tp_route, tp_is_entry_point, id_function, tp_logical_deletion, nt_notes, fl_unprotected)
VALUES('bcc636c4-c50d-4cfc-8402-e1c19d6d06e7'::uuid, '/api/emendamenti/getSettoriUtente', 'BACKEND', 'NO', '2c355a44-8ca0-46a6-afe1-37faf1c6e2b7'::uuid, 'NO', '', 'NO');