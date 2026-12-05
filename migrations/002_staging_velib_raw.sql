-- 002 - Table brute de l'API Vélib' Métropole (station_status).
-- Une ligne = UNE station telle que l'API l'a renvoyée à un instant donné.
-- À exécuter avec la connexion oracle-free-staging.

CREATE TABLE velib_raw (
    id            NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source        VARCHAR2(100)  NOT NULL,
    endpoint      VARCHAR2(500)  NOT NULL,
    external_id   VARCHAR2(200)  NOT NULL,
    ingested_at   TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    run_id        VARCHAR2(100)  NOT NULL,
    payload       JSON           NOT NULL,
    payload_hash  VARCHAR2(64)   NOT NULL,
    -- Le même objet avec le même contenu n'entre qu'une fois ;
    -- le même objet avec un contenu différent entre à nouveau (le staging accumule).
    CONSTRAINT uq_velib_raw UNIQUE (source, external_id, payload_hash)
);

COMMENT ON TABLE  velib_raw              IS 'Réponses brutes de l''API Vélib'' station_status, une ligne par station et par état';
COMMENT ON COLUMN velib_raw.id           IS 'Identifiant technique de la ligne';
COMMENT ON COLUMN velib_raw.source       IS 'Nom de l''API, en dur dans le script (velib)';
COMMENT ON COLUMN velib_raw.endpoint     IS 'URL appelée, sans clé ni secret';
COMMENT ON COLUMN velib_raw.external_id  IS 'Identifiant de la station dans l''API (station_id)';
COMMENT ON COLUMN velib_raw.ingested_at  IS 'Date d''arrivée de la ligne chez nous, remplie par la base';
COMMENT ON COLUMN velib_raw.run_id       IS 'Identifiant de l''exécution du script d''ingestion';
COMMENT ON COLUMN velib_raw.payload      IS 'Objet station tel que renvoyé par l''API, sans transformation';
COMMENT ON COLUMN velib_raw.payload_hash IS 'SHA-256 du payload (JSON trié), pour détecter les doublons';
