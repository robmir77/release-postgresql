CREATE OR REPLACE VIEW eplusop.vw_ops_chk_ist_sezioni_richieste AS
SELECT DISTINCT
    chk_checklist.id AS id_ist,
    s.id AS id_sezione,
    s.cd_sezione,
    s.fl_minor_change,
    s.fl_richiede_emendamento,
    s.id_gruppo
FROM ops_chk_ist chk_emendamento
JOIN ops_chk_ist_valore v 
    ON v.id_ist = chk_emendamento.id
JOIN ops_chk_cfg_variazione_sezione vs 
    ON vs.id_variazione = v.id_campo
   AND vs.fl_attiva = 'YES'
JOIN ops_chk_mtd_sezione s 
    ON s.id = vs.id_sezione
JOIN ops_chk_ist chk_checklist 
    ON chk_checklist.id_entita = chk_emendamento.id_entita
JOIN ops_chk_mtd_tipo t 
    ON t.id = s.id_tipo
   AND t.tp_tipo = 'CHECKLIST';