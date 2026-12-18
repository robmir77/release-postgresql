-- CONFIGURAZIONI REPORT PMM
-- Sorgenti REL11: stati progetto, filtri PMM e associazioni stato/filtro.
-- Sono inclusi solo gli INSERT, resi ripetibili con ON CONFLICT DO NOTHING.

/* Configurazione filtri stati pmm progetti interessati dalla funzionalità report intermedi */
INSERT INTO eplusop.ops_prg_mtd_filtri_pmm
(cd_filtro, db_funzione_filtro, id)
VALUES('RIP_DDL_STATI_PMM_PROG', 'RIP dropdownlist stati progetti report intermedi', '0853a3cf-532d-4797-903e-94de53fd79a2'::uuid) ON CONFLICT DO NOTHING;

/* Configurazione filtri stati pmm progetti interessati dalla funzionalità report intermedi */
INSERT INTO eplusop.ops_prg_cfg_stati_filtri_pmm
(cd_filtro, id, eu_status_id)
VALUES('RIP_DDL_STATI_PMM_PROG', 'a286c50e-d0d6-4d19-9d66-b4f5b15d5cf4'::uuid, 31061365) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.ops_prg_cfg_stati_filtri_pmm
(cd_filtro, id, eu_status_id)
VALUES('RIP_DDL_STATI_PMM_PROG', '8b0c1438-4dad-4daf-b028-b7fa3a80fbeb'::uuid, 43414925) ON CONFLICT DO NOTHING;

-- REL11 file 80: riallineamento dello stato progetto PMM per il report intermedio.
UPDATE eplusop.ops_prg_mtd_stati_progetti_pmm
SET dl_descrizione_stato_pmm='Accredited',
    fl_valido='YES',
    nt_note_interne=NULL,
    eu_status_id=31061365
WHERE id='af8207db-dba8-45f3-943a-7347b84c7c0c'::uuid;
