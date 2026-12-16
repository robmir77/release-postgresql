UPDATE eplusop.ops_chk_mtd_gruppo
SET id_tipo='21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid
WHERE id='456e00fe-524b-44c5-a868-9a47d27b30ec'::uuid;

ALTER TABLE eplusop.ops_chk_mtd_sezione
ADD COLUMN id_tipo uuid;

COMMENT ON COLUMN eplusop.ops_chk_mtd_sezione.id_tipo IS 'Tipo associato (FK ops_chk_mtd_tipo)';

ALTER TABLE eplusop.ops_chk_mtd_sezione
ADD CONSTRAINT fk_ops_chk_mtd_sezione_tipo
FOREIGN KEY (id_tipo)
REFERENCES eplusop.ops_chk_mtd_tipo(id);

UPDATE eplusop.ops_chk_mtd_sezione s
SET id_tipo = g.id_tipo
FROM eplusop.ops_chk_mtd_gruppo g
WHERE s.id_gruppo = g.id;

UPDATE eplusop.ops_chk_mtd_sezione
SET id_tipo='21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid
WHERE id='b35e98a6-7c6d-47f7-97ec-712b7a7a1d3d'::uuid;

CREATE OR REPLACE VIEW eplusop.vw_ops_chk_valori_full AS
SELECT
    v.id AS id_valore,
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

    s.id_tipo AS id_tipo,
    t.cd_tipo,

    v.vl_valore,
    v.vl_valore_iniziale,
    v.esito_an,
    v.note_an,
    v.nr_indice_sezione,
    v.ts_aggiornamento,
    v.id_utente_aggiornamento

FROM ops_chk_ist_valore v

JOIN ops_chk_mtd_campo c
    ON c.id = v.id_campo
   AND v.id_campo IS NOT NULL
   AND c.fl_attivo = 'YES'
   AND c.dt_inizio_validita <= now()
   AND (c.dt_fine_validita IS NULL OR c.dt_fine_validita >= now())

JOIN ops_chk_mtd_sezione s
    ON s.id = c.id_sezione
   AND s.fl_attiva = 'YES'
   AND s.dt_inizio_validita <= now()
   AND (s.dt_fine_validita IS NULL OR s.dt_fine_validita >= now())

JOIN ops_chk_mtd_gruppo g
    ON g.id = s.id_gruppo
   AND g.fl_attiva = 'YES'
   AND g.dt_inizio_validita <= now()
   AND (g.dt_fine_validita IS NULL OR g.dt_fine_validita >= now())

LEFT JOIN ops_chk_mtd_tipo t
    ON t.id = s.id_tipo;


ALTER TABLE eplusop.ops_chk_mtd_gruppo
DROP CONSTRAINT fk_ops_chk_mtd_gruppo_tipo;

ALTER TABLE eplusop.ops_chk_mtd_gruppo
DROP COLUMN id_tipo;
