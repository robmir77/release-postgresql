/* CONFIGURAZIONE STATO REPORT CHECKLIST */
INSERT INTO eplusop.ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES('e3d27017-d595-4ff3-8b40-9014906241f7'::uuid, 'DV', 'Da valutare', 'RIP', 10, 'NO', 'NO');
INSERT INTO eplusop.ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES('41cc0558-1887-4637-9a77-e2abf1049ad5'::uuid, 'VAL', 'Valutato positivamente', 'RIP', 20, 'YES', 'NO');
INSERT INTO eplusop.ops_chk_mtd_stato
(id, cd_stato, dl_stato, tp_tipo, nr_ordine, fl_stato_chiusura, fl_disabilitato)
VALUES('c42883f7-99ce-4a40-ac46-963243422c64'::uuid, 'RIF', 'Rifiutato', 'RIP', 20, 'YES', 'NO');