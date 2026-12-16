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
    set_chk.id AS id_settore_chk
   FROM ops_prg_eme_emendamento eme
     JOIN ops_chk_ist chk ON chk.id = eme.id_chk_ist
     LEFT JOIN ops_chk_mtd_stato stato ON stato.id = chk.id_stato_corrente
	LEFT JOIN eplusop.ops_chk_mtd_tipo tipo ON tipo.id = chk.id_tipo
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