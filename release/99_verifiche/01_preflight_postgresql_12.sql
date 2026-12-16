-- ============================================================
-- PRE-FLIGHT DEL RILASCIO EPLUSOP
-- Produzione di riferimento: PostgreSQL 12.4.
-- Test Docker: PostgreSQL 17.x ammesso per il collaudo.
-- Solo lettura: non modifica lo schema né i dati.
-- ============================================================

DO $$
DECLARE
    v_version_num integer;
    v_version text;
    v_missing text;
BEGIN
    v_version_num := current_setting('server_version_num')::integer;
    v_version := current_setting('server_version');

    -- Le versioni 12.x sono il target di produzione.
    -- La serie 17.x è ammessa per il test sulla replica Docker.
    IF NOT (
        (v_version_num >= 120000 AND v_version_num < 130000)
        OR
        (v_version_num >= 170000 AND v_version_num < 180000)
    ) THEN
        RAISE EXCEPTION
            'Versione PostgreSQL non prevista per questo pacchetto: %. Sono ammesse le serie 12.x (produzione) e 17.x (test Docker).',
            v_version;
    END IF;

    IF v_version_num >= 170000 AND v_version_num < 180000 THEN
        RAISE NOTICE
            'Test eseguito su PostgreSQL %. La produzione di riferimento resta PostgreSQL 12.4: questo test non sostituisce la verifica finale sulla versione di produzione.',
            v_version;
    END IF;

    IF NOT EXISTS (
        SELECT 1
        FROM information_schema.schemata
        WHERE schema_name = 'eplusop'
    ) THEN
        RAISE EXCEPTION 'Schema eplusop non presente nel database corrente.';
    END IF;

    -- Le tabelle applicative del rilascio non sono prerequisiti:
    -- alcune vengono create dai moduli DDL successivi.
    -- La loro presenza/completezza va verificata nel post-flight.
    RAISE NOTICE
        'Pre-flight: schema eplusop presente. Le tabelle applicative saranno verificate dopo il rilascio.';

    RAISE NOTICE 'Pre-flight completato. Database: %, PostgreSQL: %.',
        current_database(), v_version;
END
$$;
