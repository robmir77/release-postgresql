-- CONFIGURAZIONI COMUNI DI AMBITI, MACROAMBITI E TESTI
-- Sorgenti REL11: 02, 04, 11 e 14.
-- Sono inclusi solo gli INSERT, resi ripetibili con ON CONFLICT DO NOTHING.

/* MACROAREA */
INSERT INTO eplusop.rol_mtd_pfl_macroareas
(id, cd_macroarea, db_macroarea)
VALUES('92e0cb5b-36bc-4095-ada6-1c81a9806580'::uuid, 'MA_RPT_INTERMEDI', 'Report Intermedi') ON CONFLICT DO NOTHING;

/* MACRO AMBITO */
INSERT INTO eplusop.com_mtd_cfg_macroambiti
(id, id_macroarea, db_descrizione)
VALUES('9b01b6cd-287b-4d98-ab06-1ae31a7cec61'::uuid, '92e0cb5b-36bc-4095-ada6-1c81a9806580'::uuid, 'Report intermedi') ON CONFLICT DO NOTHING;

/* AMBITO */
INSERT INTO eplusop.com_mtd_cfg_ambiti
(id, db_descrizione, id_macroambito, id_function)
VALUES('00e667a8-aa0d-4e54-a18d-136a649636de'::uuid, 'Report intermedi', '9b01b6cd-287b-4d98-ab06-1ae31a7cec61'::uuid, 'fb9bf822-fc3d-49e6-afda-59ea1d4cffb9'::uuid) ON CONFLICT DO NOTHING;

/* COMUNICAZIONI PER AMBITO */
INSERT INTO eplusop.com_mtd_cfg_oggetti_testi
(id, dl_oggetto, de_messaggio, id_ambito, tp_comunicazione, fl_email_cortesia, fl_attiva, cd_oggetto, qr_destinatari, tp_destinatario, de_sintesi, fl_richiesta, tp_visibilita)
VALUES('d78e2ce6-4f9c-4339-912b-3eae36a7549d'::uuid, 'Richiesta rettifica Accreditation Progress Report', 'L''Agenzia Nazionale INDIRE ha inviato una richiesta di integrazione documentale nell''ambito della valutazione del Accretitation Progress Report relativo al progetto {{projectcode}}. La richiesta richiede riscontro entro la data di scadenza indicata nella lettera allegata.', '00e667a8-aa0d-4e54-a18d-136a649636de'::uuid, 'Manuale', 'NO', 'YES', 'RPTINTRICHINTACCPROG', NULL, 'Organizzazione', 'Richiesta di rettifica accreditation progress report per il progetto {{projectcode}}', 'YES', 'FULL') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.com_mtd_cfg_oggetti_testi
(id, dl_oggetto, de_messaggio, id_ambito, tp_comunicazione, fl_email_cortesia, fl_attiva, cd_oggetto, qr_destinatari, tp_destinatario, de_sintesi, fl_richiesta, tp_visibilita)
VALUES('629b0b42-ccfa-4b57-9075-45346cec3ad9'::uuid, 'Richiesta rettifica Periodic Report', 'L''Agenzia Nazionale INDIRE ha inviato una richiesta di integrazione documentale nell''ambito della valutazione del Periodic Report relativo al progetto {{projectcode}}. La richiesta richiede riscontro entro la data di scadenza indicata nella lettera allegata.', '00e667a8-aa0d-4e54-a18d-136a649636de'::uuid, 'Manuale', 'NO', 'YES', 'RPTINTRICHINTPERIOD', NULL, 'Organizzazione', 'Richiesta di rettifica periodic report per il progetto {{projectcode}}', 'YES', 'FULL') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.com_mtd_cfg_oggetti_testi
(id, dl_oggetto, de_messaggio, id_ambito, tp_comunicazione, fl_email_cortesia, fl_attiva, cd_oggetto, qr_destinatari, tp_destinatario, de_sintesi, fl_richiesta, tp_visibilita)
VALUES('49eadc0e-02cb-4b3f-93d3-0908f9e86fe3'::uuid, 'Richiesta rettifica Progress Report', 'L''Agenzia Nazionale INDIRE ha inviato una richiesta di integrazione documentale nell''ambito della valutazione del Progress Report relativo al progetto {{projectcode}}. La richiesta richiede riscontro entro la data di scadenza indicata nella lettera allegata.', '00e667a8-aa0d-4e54-a18d-136a649636de'::uuid, 'Manuale', 'NO', 'YES', 'RPTINTRICHINTPROG', NULL, 'Organizzazione', 'Richiesta di rettifica progress report per il progetto {{projectcode}}', 'YES', 'FULL') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.com_mtd_cfg_oggetti_testi
(id, dl_oggetto, de_messaggio, id_ambito, tp_comunicazione, fl_email_cortesia, fl_attiva, cd_oggetto, qr_destinatari, tp_destinatario, de_sintesi, fl_richiesta, tp_visibilita)
VALUES('6f1a454c-0c8c-42cf-8d32-03a3ffff3ab8'::uuid, 'Sollecito invio report intermedio', 'Si sollecita a provvedere alla richiesta di integrazione documentale allegata alla presente comunicazione relativa al progetto .<br /><br />{{projectcode}}', '00e667a8-aa0d-4e54-a18d-136a649636de'::uuid, 'Manuale', 'NO', 'YES', 'RPTINTSOLLECITO', NULL, 'Organizzazione', 'Sollecito invio report intermedio per il progetto {{projectcode}}.', 'YES', 'FULL') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.com_mtd_cfg_oggetti_testi
(id, dl_oggetto, de_messaggio, id_ambito, tp_comunicazione, fl_email_cortesia, fl_attiva, cd_oggetto, qr_destinatari, tp_destinatario, de_sintesi, fl_richiesta, tp_visibilita)
VALUES('c731da1b-a17e-4dc5-b6bc-4e2aaa7ec52c'::uuid, 'Sollecito integrazione report intermedio', 'Si sollecita a provvedere alla richiesta di integrazione documentale allegata alla presente comunicazione relativa al progetto .<br /><br />{{projectcode}}', '00e667a8-aa0d-4e54-a18d-136a649636de'::uuid, 'Manuale', 'NO', 'YES', 'RPTINTRICHINTSOLLEC', NULL, 'Organizzazione', 'Sollecito integrazione report intermedio per il progetto {{projectcode}}.', 'YES', 'FULL') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.com_mtd_cfg_oggetti_testi
(id, dl_oggetto, de_messaggio, id_ambito, tp_comunicazione, fl_email_cortesia, fl_attiva, cd_oggetto, qr_destinatari, tp_destinatario, de_sintesi, fl_richiesta, tp_visibilita)
VALUES('553d237b-5a33-442d-ab9c-b675b6404143'::uuid, 'Sollecito (ultimatum) integrazione report intermedio', 'Ultimatum a provvedere alla richiesta di integrazione documentale allegata alla presente comunicazione relativa al progetto .<br /><br />{{projectcode}}', '00e667a8-aa0d-4e54-a18d-136a649636de'::uuid, 'Manuale', 'NO', 'YES', 'RPTINTRICHINTULTSOLL', NULL, 'Organizzazione', 'Sollecito integrazione report intermedio per il progetto {{projectcode}}.', 'YES', 'FULL') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.com_mtd_cfg_oggetti_testi
(id, dl_oggetto, de_messaggio, id_ambito, tp_comunicazione, fl_email_cortesia, fl_attiva, cd_oggetto, qr_destinatari, tp_destinatario, de_sintesi, fl_richiesta, tp_visibilita)
VALUES('4983070e-a28d-45fc-8664-97265970576f'::uuid, 'Sollecito (ultimatum) invio report intermedio', 'Ultimatum  a provvedere alla richiesta di integrazione documentale allegata alla presente comunicazione relativa al progetto .<br /><br />{{projectcode}} ', '00e667a8-aa0d-4e54-a18d-136a649636de'::uuid, 'Manuale', 'NO', 'YES', 'RPTULTIMINTSOLLECITO', NULL, 'Organizzazione', 'Ultimatum invio report intermedio per il progetto {{projectcode}}.', 'YES', 'FULL') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.com_mtd_cfg_oggetti_testi
(id, dl_oggetto, de_messaggio, id_ambito, tp_comunicazione, fl_email_cortesia, fl_attiva, cd_oggetto, qr_destinatari, tp_destinatario, de_sintesi, fl_richiesta, tp_visibilita)
VALUES('b46d540c-096b-4c7e-9218-125cc22e67c8'::uuid, 'Sollecito integrazione Periodic Report', 'Si sollecita a provvedere alla richiesta di integrazione documentale allegata alla presente comunicazione relativa al progetto .<br /><br />{{projectcode}}', '00e667a8-aa0d-4e54-a18d-136a649636de'::uuid, 'Manuale', 'NO', 'YES', 'RPTINTRSOLLECPERIOD', NULL, 'Organizzazione', 'Sollecito integrazione periodic report per il progetto {{projectcode}}.', 'YES', 'FULL') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.com_mtd_cfg_oggetti_testi
(id, dl_oggetto, de_messaggio, id_ambito, tp_comunicazione, fl_email_cortesia, fl_attiva, cd_oggetto, qr_destinatari, tp_destinatario, de_sintesi, fl_richiesta, tp_visibilita)
VALUES('d76c3c0d-eb8e-4397-9567-4206d248ec57'::uuid, 'Sollecito integrazione Progress Report', 'Si sollecita a provvedere alla richiesta di integrazione documentale allegata alla presente comunicazione relativa al progetto .<br /><br />{{projectcode}}', '00e667a8-aa0d-4e54-a18d-136a649636de'::uuid, 'Manuale', 'NO', 'YES', 'RPTINTRSOLLECPROG', NULL, 'Organizzazione', 'Sollecito integrazione progress report per il progetto {{projectcode}}.', 'YES', 'FULL') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.com_mtd_cfg_oggetti_testi
(id, dl_oggetto, de_messaggio, id_ambito, tp_comunicazione, fl_email_cortesia, fl_attiva, cd_oggetto, qr_destinatari, tp_destinatario, de_sintesi, fl_richiesta, tp_visibilita)
VALUES('40ed824d-f614-43b7-aefa-fc72d6cfd27b'::uuid, 'Sollecito integrazione Accreditation Progress Report', 'Si sollecita a provvedere alla richiesta di integrazione documentale allegata alla presente comunicazione relativa al progetto .<br /><br />{{projectcode}}', '00e667a8-aa0d-4e54-a18d-136a649636de'::uuid, 'Manuale', 'NO', 'YES', 'RPTINTRSOLLECACCPROG', NULL, 'Organizzazione', 'Sollecito integrazione accreditation progress report per il progetto {{projectcode}}.', 'YES', 'FULL') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.com_mtd_cfg_oggetti_testi
(id, dl_oggetto, de_messaggio, id_ambito, tp_comunicazione, fl_email_cortesia, fl_attiva, cd_oggetto, qr_destinatari, tp_destinatario, de_sintesi, fl_richiesta, tp_visibilita)
VALUES('02414983-0ea9-4ddc-8242-45da2f212afe'::uuid, 'Sollecito (ultimatum) integrazione Periodic Report', 'Ultimatum a provvedere alla richiesta di integrazione documentale allegata alla presente comunicazione relativa al progetto .<br /><br />{{projectcode}}', '00e667a8-aa0d-4e54-a18d-136a649636de'::uuid, 'Manuale', 'NO', 'YES', 'RPTINTRULTSOLLPERIOD', NULL, 'Organizzazione', 'Ultimatum integrazione periodic report per il progetto {{projectcode}}.', 'YES', 'FULL') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.com_mtd_cfg_oggetti_testi
(id, dl_oggetto, de_messaggio, id_ambito, tp_comunicazione, fl_email_cortesia, fl_attiva, cd_oggetto, qr_destinatari, tp_destinatario, de_sintesi, fl_richiesta, tp_visibilita)
VALUES('4d38946a-dc27-4996-bb40-1089e18f60c7'::uuid, 'Sollecito (ultimatum) integrazione Progress Report', 'Ultimatum a provvedere alla richiesta di integrazione documentale allegata alla presente comunicazione relativa al progetto .<br /><br />{{projectcode}}', '00e667a8-aa0d-4e54-a18d-136a649636de'::uuid, 'Manuale', 'NO', 'YES', 'RPTINTRULTSOLLPROG', NULL, 'Organizzazione', 'Ultimatum integrazione progress report per il progetto {{projectcode}}.', 'YES', 'FULL') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.com_mtd_cfg_oggetti_testi
(id, dl_oggetto, de_messaggio, id_ambito, tp_comunicazione, fl_email_cortesia, fl_attiva, cd_oggetto, qr_destinatari, tp_destinatario, de_sintesi, fl_richiesta, tp_visibilita)
VALUES('987c4b9e-dd11-463f-b2e5-7c3f72fb59df'::uuid, 'Sollecito (ultimatum) integrazione Accreditation Progress Report', 'Ultimatum a provvedere alla richiesta di integrazione documentale allegata alla presente comunicazione relativa al progetto .<br /><br />{{projectcode}}', '00e667a8-aa0d-4e54-a18d-136a649636de'::uuid, 'Manuale', 'NO', 'YES', 'RPTINTRULTSOLLACCPRO', NULL, 'Organizzazione', 'Ultimatum integrazione accreditation progress report per il progetto {{projectcode}}.', 'YES', 'FULL') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.com_mtd_cfg_oggetti_testi
(id, dl_oggetto, de_messaggio, id_ambito, tp_comunicazione, fl_email_cortesia, fl_attiva, cd_oggetto, qr_destinatari, tp_destinatario, de_sintesi, fl_richiesta, tp_visibilita)
VALUES('63a6787b-bf0b-4d7c-b86e-dd8aac5e0d22'::uuid, 'Sollecito (ultimatum) invio report intermedio', 'Ultimatum a provvedere alla richiesta di integrazione documentale allegata alla presente comunicazione relativa al progetto .<br /><br />{{projectcode}}', '00e667a8-aa0d-4e54-a18d-136a649636de'::uuid, 'Manuale', 'NO', 'YES', 'RPTINTULTSOLLINVIO', NULL, 'Organizzazione', 'Sollecito (con ultimatum) invio report intermedio per il progetto {{projectcode}}.', 'YES', 'FULL') ON CONFLICT DO NOTHING;
