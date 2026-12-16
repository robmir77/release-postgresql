ALTER TABLE eplusop.ops_chk_mtd_campo
ADD COLUMN fl_da_visualizzare varchar(3) DEFAULT 'YES'::character varying NOT NULL;


ALTER TABLE eplusop.ops_chk_mtd_campo
ADD CONSTRAINT ops_chk_mtd_campo_fl_da_vis_ck
CHECK (((fl_da_visualizzare)::text = ANY (ARRAY[('YES'::character varying)::text, ('NO'::character varying)::text])));


UPDATE eplusop.ops_chk_mtd_campo
SET fl_da_visualizzare = 'NO'
WHERE cd_campo IN (
    'EME_RV_KA121_AME_INT_EXP_GRANT_PROL',
    'EME_RV_KA121_INT_AME_REQ_EXPL',
    'EME_RV_KA121_AME_INT_OTH_REQ'
);

-- eplusop.vw_ops_chk_valori_full source

CREATE OR REPLACE VIEW eplusop.vw_ops_chk_valori_full
AS SELECT v.id AS id_valore,
    v.id_ist,
    v.id_campo,
    c.cd_campo,
    c.dl_label,
    c.fl_obbligatorio,
    c.fl_da_confermare,
    s.fl_minor_change,
    c.tp_dato,
    c.nr_ordine,
    s.id AS id_sezione,
    s.cd_sezione,
    g.id AS id_gruppo,
    g.cd_gruppo,
    s.id_tipo,
    t.cd_tipo,
    v.vl_valore,
    v.vl_valore_iniziale,
    v.esito_an,
    v.note_an,
    v.nr_indice_sezione,
    v.ts_aggiornamento,
    v.id_utente_aggiornamento,
    s.nr_ordine AS ordine_sezione,
    s.dl_descrizione AS lebel_sezione,
    c.fl_da_visualizzare
   FROM ops_chk_ist_valore v
     JOIN ops_chk_mtd_campo c ON c.id = v.id_campo AND v.id_campo IS NOT NULL AND c.fl_attivo::text = 'YES'::text AND c.dt_inizio_validita <= now() AND (c.dt_fine_validita IS NULL OR c.dt_fine_validita >= now())
     JOIN ops_chk_mtd_sezione s ON s.id = c.id_sezione AND s.fl_attiva::text = 'YES'::text AND s.dt_inizio_validita <= now() AND (s.dt_fine_validita IS NULL OR s.dt_fine_validita >= now())
     JOIN ops_chk_mtd_gruppo g ON g.id = s.id_gruppo AND g.fl_attiva::text = 'YES'::text AND g.dt_inizio_validita <= now() AND (g.dt_fine_validita IS NULL OR g.dt_fine_validita >= now())
     LEFT JOIN ops_chk_mtd_tipo t ON t.id = s.id_tipo
  ORDER BY s.nr_ordine, c.nr_ordine;

UPDATE eplusop.ops_chk_mtd_campo
SET nr_ordine=10
WHERE id='5b7587a5-8806-4922-b49d-3d06c58853b3'::uuid;

UPDATE eplusop.ops_chk_mtd_campo
SET nr_ordine=20
WHERE id='703a4bf2-3633-4fbd-a050-3fb12ac75fa1'::uuid;

UPDATE eplusop.ops_chk_mtd_campo
SET nr_ordine=30
WHERE id='1a0c4533-fd26-4dad-a120-573571d09ede'::uuid;

UPDATE eplusop.ops_chk_mtd_campo
SET nr_ordine=40
WHERE id='3b90cb7e-7a5e-4ee8-a6fb-8d90be6cf3d4'::uuid;