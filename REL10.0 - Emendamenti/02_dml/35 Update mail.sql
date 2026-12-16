----16/04/26 Giuseppe
UPDATE eplusop.apl_mtd_eml_template
SET cd_codice='EME_RICH_VAR_SOTTOMESSA', dl_descrizione='Email notifica RICHIESTA VARIAZIONE sottomessa - allegati richiesti disponibili', qr_oggetto_query='select ''Richiesta di Variazione Sottomessa''', qr_messaggio_query=NULL, qr_cc_query=NULL, qr_ccn_query=NULL, ht_template='MAIL DI DEV La richiesta di variazione del <br /><br />{{data_invio_richiesta}} relativa al progetto <br /><br />{{projectcode}}  &egrave; stata sottomessa. Gli allegati richiesti sono stati inviati e disponibili nella sezione MyErasmus a Voi riservata', fl_allegati='NO ', dt_inizio_validita='2026-03-17', dt_fine_validita='2444-12-31'
WHERE id='4acc8bc3-b468-4ffd-ac0e-462392dd1f66'::uuid;

UPDATE eplusop.apl_mtd_eml_template
SET cd_codice='EME_RICH_INT_SOTTOMESSA', dl_descrizione='Email notifica RICHIESTA INTEGRAZIONE EVASA - allegati richiesti disponibili', qr_oggetto_query='select ''Richiesta di Integrazione EVASA''', qr_messaggio_query=NULL, qr_cc_query=NULL, qr_ccn_query=NULL, ht_template='MAIL DI DEV La richiesta di integrazione del <br /><br />{{data_invio_richiesta}} relativa al progetto <br /><br />{{projectcode}}  &egrave; stata evasa. Gli allegati richiesti sono stati inviati e disponibili nella sezione MyErasmus a Voi riservata', fl_allegati='NO ', dt_inizio_validita='2026-03-17', dt_fine_validita='2444-12-31'
WHERE id='79d214aa-4696-469a-b30f-73e93c79eccb'::uuid;

UPDATE eplusop.apl_mtd_eml_template
SET cd_codice='EME_ESITO_EMENDAMENTO_POS', dl_descrizione='Email notifica creazione emendamento positivamente', qr_oggetto_query='select ''Emendamento Accettato''', qr_messaggio_query=NULL, qr_cc_query=NULL, qr_ccn_query=NULL, ht_template='MAIL DI DEV L''emendamento per il progetto {{projectCode}} <br /> richiesto in data {{data_invio_richiesta}} e tipo {{tipoEmendamento}} <br /><br /> &egrave stato approvato.', fl_allegati='NO ', dt_inizio_validita='2026-03-17', dt_fine_validita='2444-12-31'
WHERE id='e8682547-a71a-4509-8de4-25f600719138'::uuid;

UPDATE eplusop.apl_mtd_eml_template
SET cd_codice='EME_ESITO_EMENDAMENTO_NEG', dl_descrizione='Email notifica creazione emendamento negativamente', qr_oggetto_query='select ''Emendamento Rifiutato''', qr_messaggio_query=NULL, qr_cc_query=NULL, qr_ccn_query=NULL, ht_template='MAIL DI DEV L''emendamento per il progetto {{projectCode}} <br /> richiesto in data {{data_invio_richiesta}} e tipo {{tipoEmendamento}} <br /><br /> &egrave stato respinto.', fl_allegati='NO ', dt_inizio_validita='2026-03-17', dt_fine_validita='2444-12-31'
WHERE id='9eb22ba2-f6c0-4b56-ba23-37c72187624a'::uuid;