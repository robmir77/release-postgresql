UPDATE eplusop.ops_chk_mtd_tipo
SET cd_tipo='BILAT_FIRMA_DG', dl_descrizione='Bilaterale con firma DG', tp_tipo='EMENDAMENTO', fl_richiede_allegati_destinatario='NO', fl_richiede_protocollo='YES', fl_minor_change='NO', fl_richiede_emendamento='YES', tp_invio_tipo_mail='PEC', id_tipo_doc_principale='88fe70c6-b008-4ff7-9d63-9b31ea9a47b8'::uuid, id_oggetto=NULL, id_route=NULL, nr_ordine_visualizzazione=300, fl_disabilitato='NO', ts_disabilitato=NULL
WHERE id='5bd83e55-8abf-4041-926a-40eb6f5148cd'::uuid;
UPDATE eplusop.ops_chk_mtd_tipo
SET cd_tipo='UNILAT_PV_COORD', dl_descrizione='Unilaterale con firma Coordinatrice', tp_tipo='EMENDAMENTO', fl_richiede_allegati_destinatario='NO', fl_richiede_protocollo='YES', fl_minor_change='NO', fl_richiede_emendamento='YES', tp_invio_tipo_mail='PEO', id_tipo_doc_principale='dccdba7c-1718-44cb-b81f-b9d16f90a079'::uuid, id_oggetto=NULL, id_route=NULL, nr_ordine_visualizzazione=200, fl_disabilitato='NO', ts_disabilitato=NULL
WHERE id='21811b9a-e055-4a00-bf27-d3befccfd00a'::uuid;
UPDATE eplusop.ops_chk_mtd_tipo
SET cd_tipo='UNILAT_PV_BONARIA', dl_descrizione='Unilaterale presa visione bonaria', tp_tipo='EMENDAMENTO', fl_richiede_allegati_destinatario='NO', fl_richiede_protocollo='NO', fl_minor_change='YES', fl_richiede_emendamento='NO', tp_invio_tipo_mail='NESSUNA', id_tipo_doc_principale='e8a564fa-f322-44bf-a1dc-3ef03a7d738b'::uuid, id_oggetto=NULL, id_route=NULL, nr_ordine_visualizzazione=100, fl_disabilitato='NO', ts_disabilitato=NULL
WHERE id='2da82202-d59b-4bcf-84d4-7a78f5f57a64'::uuid;

UPDATE eplusop.ops_chk_cfg_variazione_sezione
SET id_variazione='8af422c3-1c89-4d5d-8085-860ee1b6ed3f'::uuid, id_sezione='23cf2c6a-328c-4646-a364-9d523866786d'::uuid, fl_attiva='YES'
WHERE id='ec9d0bf7-be91-4aa5-a0ef-8524e4378132'::uuid;

UPDATE eplusop.ops_chk_cfg_variazione_sezione
SET id_variazione='127b0509-9f4f-4549-9e8e-50f76cc4634c'::uuid, id_sezione='23cf2c6a-328c-4646-a364-9d523866786d'::uuid, fl_attiva='YES'
WHERE id='c6d8f581-1990-4b43-9644-71e33c6ad640'::uuid;