-- 006 - Stations Vélib' refusées par les règles de qualité, avec la raison.
-- Rien n'est jeté : le payload fautif est conservé tel quel.
-- À exécuter avec la connexion oracle-free-staging.

CREATE TABLE velib_rejets (
    id            NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source        VARCHAR2(100)  NOT NULL,
    external_id   VARCHAR2(200),
    raison        VARCHAR2(500)  NOT NULL,
    rejected_at   TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    run_id        VARCHAR2(100)  NOT NULL,
    payload       JSON           NOT NULL,
    payload_hash  VARCHAR2(64)   NOT NULL,
    CONSTRAINT uq_velib_rejets UNIQUE (source, payload_hash)
);

COMMENT ON TABLE  velib_rejets              IS 'Stations refusées avant velib_raw, avec la raison';
COMMENT ON COLUMN velib_rejets.source       IS 'Nom de la source (velib)';
COMMENT ON COLUMN velib_rejets.external_id  IS 'station_id, vide si le champ manquait';
COMMENT ON COLUMN velib_rejets.raison       IS 'Règle(s) non respectée(s), séparées par un point-virgule';
COMMENT ON COLUMN velib_rejets.rejected_at  IS 'Date du rejet, remplie par la base';
COMMENT ON COLUMN velib_rejets.run_id       IS 'Identifiant de l''exécution du script d''ingestion';
COMMENT ON COLUMN velib_rejets.payload      IS 'Objet refusé, sans correction';
COMMENT ON COLUMN velib_rejets.payload_hash IS 'SHA-256 du payload : un même rejet n''est enregistré qu''une fois';
