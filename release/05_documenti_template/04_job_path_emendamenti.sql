-- JOB PATH SHAREPOINT EMENDAMENTI
-- Sorgente REL10: 16 - Job path DDL + DML.
-- CREATE TABLE/INDEX condizionali; INSERT idempotenti.

CREATE TABLE IF NOT EXISTS eplusop.apl_mtd_doc_job_path_sharepoint (
    id uuid NOT NULL, -- Chiave primaria della tabella

    cd_job varchar(50) NOT NULL, -- Codice del job (es. FIRMA_DOC, IMPORT_DOC, ecc.)
    cd_tipo_path varchar(30) NOT NULL, -- Tipo di path (INCOMING, SUCCESS, ERROR)

    pt_path varchar(500) NOT NULL, -- Path assoluto della cartella SharePoint
    db_path varchar(100) NOT NULL, -- Nome descrittivo del path

    CONSTRAINT apl_mtd_doc_job_path_sharepoint_pk PRIMARY KEY (id),

    -- Evita duplicati per stesso job/tipo
    CONSTRAINT apl_mtd_doc_job_path_sharepoint_uk UNIQUE (
        cd_job,
        cd_tipo_path
    ),

    -- Check sui tipi path
    CONSTRAINT apl_mtd_doc_job_path_sharepoint_tipo_ck CHECK (
        cd_tipo_path IN ('INCOMING', 'SUCCESS', 'ERROR')
    )
);

-- Index utili
CREATE INDEX IF NOT EXISTS apl_mtd_doc_job_path_sharepoint_job_idx 
    ON eplusop.apl_mtd_doc_job_path_sharepoint (cd_job);

COMMENT ON TABLE eplusop.apl_mtd_doc_job_path_sharepoint IS 
'Tabella di configurazione dei path SharePoint per job applicativi';

COMMENT ON COLUMN eplusop.apl_mtd_doc_job_path_sharepoint.id IS 
'Chiave primaria della tabella';

COMMENT ON COLUMN eplusop.apl_mtd_doc_job_path_sharepoint.cd_job IS 
'Codice identificativo del job (es. FIRMA_DOC, IMPORT_DOC)';

COMMENT ON COLUMN eplusop.apl_mtd_doc_job_path_sharepoint.cd_tipo_path IS 
'Tipo di path associato al job (INCOMING = ingresso file, SUCCESS = elaborati correttamente, ERROR = file in errore)';

COMMENT ON COLUMN eplusop.apl_mtd_doc_job_path_sharepoint.pt_path IS 
'Path assoluto della cartella SharePoint';

COMMENT ON COLUMN eplusop.apl_mtd_doc_job_path_sharepoint.db_path IS 
'Nome descrittivo del path';


INSERT INTO eplusop.apl_mtd_doc_job_path_sharepoint
(id, cd_job, cd_tipo_path, pt_path, db_path)
VALUES('347763f3-a12a-41e9-879c-12c6fb64bfe3'::uuid, 'EME_FIRMA_DOC', 'INCOMING', 'ERASMUS/EMENDAMENTI/JOB/EMENDAMENTI/INCOMING', 'Cartella file emendamenti firmati in ingresso') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.apl_mtd_doc_job_path_sharepoint
(id, cd_job, cd_tipo_path, pt_path, db_path)
VALUES('38219faf-0659-4cda-8574-b55c48e51228'::uuid, 'EME_FIRMA_DOC', 'SUCCESS', 'ERASMUS/EMENDAMENTI/JOB/EMENDAMENTI/SUCCESS', 'Cartella file emendamenti processati correttamente') ON CONFLICT DO NOTHING;
INSERT INTO eplusop.apl_mtd_doc_job_path_sharepoint
(id, cd_job, cd_tipo_path, pt_path, db_path)
VALUES('d079bf92-1d94-417d-8179-f33bc01d2407'::uuid, 'EME_FIRMA_DOC', 'ERROR', 'ERASMUS/EMENDAMENTI/JOB/EMENDAMENTI/ERROR', 'Cartella file emendamenti con errori') ON CONFLICT DO NOTHING;
