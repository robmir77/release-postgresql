ALTER TABLE eplusop.ops_chk_mtd_campo
    ADD COLUMN fl_multiriga varchar(3) NOT NULL DEFAULT 'NO'::character varying;
ALTER TABLE eplusop.ops_chk_mtd_campo
    ADD CONSTRAINT ops_chk_mtd_campo_fl_multiriga_ck
    CHECK (((fl_multiriga)::text = ANY (ARRAY[('YES'::character varying)::text, ('NO'::character varying)::text])));

ALTER TABLE eplusop.ops_chk_mtd_campo
    ADD COLUMN nr_max_caratteri int4 NULL;
ALTER TABLE eplusop.ops_chk_mtd_campo
    ADD CONSTRAINT ops_chk_mtd_campo_max_car_ck
    CHECK (nr_max_caratteri IS NULL OR nr_max_caratteri > 0);
	
