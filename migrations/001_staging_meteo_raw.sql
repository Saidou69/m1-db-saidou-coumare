-- 001 - Table d'exemple de l'installation : une ligne = une réponse Open-Meteo.
-- À exécuter avec la connexion oracle-free-staging.
CREATE TABLE meteo_raw (
    id            NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source        VARCHAR2(100) NOT NULL,
    endpoint      VARCHAR2(500) NOT NULL,
    ingested_at   TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    run_id        VARCHAR2(100) NOT NULL,
    payload       JSON           NOT NULL,
    payload_hash  VARCHAR2(64)   NOT NULL,
    CONSTRAINT uq_meteo_raw UNIQUE (source, payload_hash)
);
