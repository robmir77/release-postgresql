BEGIN;

-- =====================================================
-- 1️ DROP vincolo UNIQUE esistente
-- =====================================================
ALTER TABLE eplusop.ops_prg_eme_emendamento
DROP CONSTRAINT IF EXISTS ops_prg_eme_emendamento_ak;


-- =====================================================
-- 2️ Rendi nullable i campi di numerazione
-- =====================================================
ALTER TABLE eplusop.ops_prg_eme_emendamento
ALTER COLUMN pg_progressivo_anno_emendamento DROP NOT NULL;

ALTER TABLE eplusop.ops_prg_eme_emendamento
ALTER COLUMN yr_anno_emendamento DROP NOT NULL;


-- =====================================================
-- 3️ PULIZIA DATI
-- Mantieni numerazione SOLO per:
--   - DAFIRM
--   - EMEND
-- =====================================================
UPDATE eplusop.ops_prg_eme_emendamento eme
SET 
    pg_progressivo_anno_emendamento = NULL,
    yr_anno_emendamento = NULL
FROM eplusop.ops_chk_ist chk
JOIN eplusop.ops_chk_mtd_stato stato 
    ON stato.id = chk.id_stato_corrente
WHERE chk.id = eme.id_chk_ist
  AND stato.cd_stato NOT IN ('DAFIRM', 'EMEND')
  AND eme.pg_progressivo_anno_emendamento IS NOT NULL;


-- =====================================================
-- 4️ NUOVO INDICE UNIQUE (solo quando valorizzato)
-- =====================================================
CREATE UNIQUE INDEX ux_eme_progressivo_annuale
ON eplusop.ops_prg_eme_emendamento (
    yr_anno_emendamento,
    cd_project_code,
    pg_progressivo_anno_emendamento
)
WHERE pg_progressivo_anno_emendamento IS NOT NULL;


-- =====================================================
-- 5️ INDICE UTILE PER PERFORMANCE (opzionale)
-- =====================================================
CREATE INDEX ix_eme_progressivo_lookup
ON eplusop.ops_prg_eme_emendamento (
    yr_anno_emendamento,
    pg_progressivo_anno_emendamento
);


COMMIT;