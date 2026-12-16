ALTER TABLE eplusop.ops_chk_ist_allegato
ADD COLUMN progressivo INT DEFAULT 1 NOT NULL;

ALTER TABLE eplusop.ops_chk_ist_allegato
DROP CONSTRAINT ops_chk_ist_allegato_uk;

ALTER TABLE eplusop.ops_chk_ist_allegato
ADD CONSTRAINT ops_chk_ist_allegato_uk 
UNIQUE (id_chk_ist, id_sezione, id_tipo_documento, progressivo);