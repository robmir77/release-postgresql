-- VISTE EMENDAMENTI - VERSIONI CONSOLIDATE
-- Sorgenti selezionate: 39, 40 e 45 (la 45 prevale sulla prima definizione 37).
-- CREATE OR REPLACE VIEW: ripetibile e non distruttivo.

-- eplusop.vw_ops_chk_ist_sezioni_richieste source

CREATE OR REPLACE VIEW eplusop.vw_ops_chk_ist_sezioni_richieste
AS SELECT DISTINCT chk_checklist.id_chk_ist AS id_ist,
    s.id AS id_sezione,
    s.cd_sezione,
    s.fl_minor_change,
    s.fl_richiede_emendamento,
    s.id_gruppo
   FROM ops_chk_ist chk_emendamento
     JOIN ops_chk_ist_valore v ON v.id_ist = chk_emendamento.id
     JOIN ops_chk_cfg_variazione_sezione vs ON vs.id_variazione = v.id_campo AND vs.fl_attiva::text = 'YES'::text
     JOIN ops_chk_mtd_sezione s ON s.id = vs.id_sezione
     JOIN ops_chk_ist_checklist chk_checklist ON chk_checklist.id_entita_riferimento = chk_emendamento.id
     JOIN ops_chk_mtd_gruppo g ON g.id = s.id_gruppo
     JOIN ops_chk_mtd_tipo t ON t.id = s.id_tipo AND t.tp_tipo::text = 'CHECKLIST'::text;

-- eplusop.vw_ops_chk_valori_full source

CREATE OR REPLACE VIEW eplusop.vw_ops_chk_valori_full
AS SELECT v.id AS id_valore,
    v.id_ist,
    v.id_campo,
    c.cd_campo,
    c.dl_label,
    c.fl_obbligatorio,
    c.fl_da_confermare,
    c.fl_da_visualizzare,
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
    v.id_utente_aggiornamento,
    s.nr_ordine AS ordine_sezione,
    s.dl_descrizione AS lebel_sezione
   FROM ops_chk_ist_valore v
     JOIN ops_chk_mtd_campo c ON c.id = v.id_campo AND v.id_campo IS NOT NULL AND c.fl_attivo::text = 'YES'::text AND c.dt_inizio_validita <= now() AND (c.dt_fine_validita IS NULL OR c.dt_fine_validita >= now())
     JOIN ops_chk_mtd_sezione s ON s.id = c.id_sezione AND s.fl_attiva::text = 'YES'::text AND s.dt_inizio_validita <= now() AND (s.dt_fine_validita IS NULL OR s.dt_fine_validita >= now())
     JOIN ops_chk_mtd_gruppo g ON g.id = s.id_gruppo AND g.fl_attiva::text = 'YES'::text AND g.dt_inizio_validita <= now() AND (g.dt_fine_validita IS NULL OR g.dt_fine_validita >= now())
     LEFT JOIN ops_chk_mtd_tipo t ON t.id = s.id_tipo
  ORDER BY s.nr_ordine, c.nr_ordine;

CREATE OR REPLACE VIEW eplusop.vw_ops_chk_emendamenti_an
AS SELECT eme.cd_project_code AS col_project_code,
    eo.legal_name AS col_legal_name,
    tipo.dl_descrizione AS col_tipo,
    stato_inviato.ts_inviata AS col_data_richiesta,
    (creatore.nm_last_name::text || ' '::text) || creatore.nm_first_name::text AS col_creatore,
    stato.dl_stato AS col_stato,
    chk.ts_ultimo_aggiornamento AS col_data_stato,
    COALESCE((usr_stato.nm_last_name::text || ' '::text) || usr_stato.nm_first_name::text, ''::text) AS col_autore,
    eme.id_chk_ist AS col_id,
    eme.id_decreto AS col_id_decreto,
    chk.yr_call,
    chk.cd_round,
    chk.cd_settore AS col_settore,
    chk.cd_ka AS col_ka,
    ng_dec.dl_descrizione AS col_natura_giuridica,
    set_chk.id AS id_settore_chk,
    eme.id_utente_richiesta AS id_creatore,
    ist_stato.id_utente AS id_autore_stato
   FROM ops_prg_eme_emendamento eme
     JOIN ops_chk_ist chk ON chk.id = eme.id_chk_ist
     LEFT JOIN ops_chk_mtd_stato stato ON stato.id = chk.id_stato_corrente
     LEFT JOIN ops_chk_mtd_tipo tipo ON tipo.id = chk.id_tipo
     LEFT JOIN vw_eu_organisation_project eo ON eo.project_code::text = eme.cd_project_code::text AND eo.role_code::text = 'APP'::text
     LEFT JOIN lgn_ist_usr_users creatore ON creatore.id = eme.id_utente_richiesta
     LEFT JOIN ( SELECT s.id_ist,
            min(s.ts_stato) AS ts_inviata
           FROM ops_chk_ist_stato s
             JOIN ops_chk_mtd_stato st ON st.id = s.id_stato
          WHERE st.cd_stato::text = 'INVIATA'::text
          GROUP BY s.id_ist) stato_inviato ON stato_inviato.id_ist = chk.id
     LEFT JOIN LATERAL ( SELECT s.id_utente
           FROM ops_chk_ist_stato s
          WHERE s.id_ist = chk.id AND s.id_stato = chk.id_stato_corrente
          ORDER BY s.ts_stato DESC
         LIMIT 1) ist_stato ON true
     LEFT JOIN lgn_ist_usr_users usr_stato ON usr_stato.id = ist_stato.id_utente
     LEFT JOIN ops_prg_eme_decreti "dec" ON "dec".id = eme.id_decreto
     LEFT JOIN ops_prg_mtd_ka ka_dec ON ka_dec.id = "dec".id_ka
     LEFT JOIN rol_mtd_settori set_dec ON set_dec.id = "dec".id_settore
     LEFT JOIN rol_mtd_settori set_chk ON set_chk.cd_codice::text = chk.cd_settore::text
     LEFT JOIN apl_mtd_natura_giuridica ng_dec ON ng_dec.id = "dec".id_natura_giuridica
  WHERE chk.fl_annullata::text = 'NO'::text AND (stato.cd_stato IS NULL OR stato.cd_stato::text <> 'BOZZA'::text);
