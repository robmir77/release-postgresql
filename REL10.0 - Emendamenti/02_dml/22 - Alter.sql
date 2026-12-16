ALTER TABLE eplusop.ops_prg_eme_emendamento
DROP CONSTRAINT ops_prg_eme_emendamento_ak;

ALTER TABLE eplusop.ops_prg_eme_emendamento
ADD CONSTRAINT ops_prg_eme_emendamento_ak 
UNIQUE (yr_anno_emendamento, cd_project_code, pg_progressivo_anno_emendamento);

