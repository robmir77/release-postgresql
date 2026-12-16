/* Abilitazione dello stato accreditated */
UPDATE eplusop.ops_prg_mtd_stati_progetti_pmm
SET dl_descrizione_stato_pmm='Accredited', fl_valido='YES', nt_note_interne=NULL, eu_status_id=31061365
WHERE id='af8207db-dba8-45f3-943a-7347b84c7c0c'::uuid;