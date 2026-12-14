-- 005 - Table brute des issues GitHub (API paginée par en-tête Link).
-- Une ligne = une issue telle que l'API l'a renvoyée à un instant donné.
-- À exécuter avec la connexion oracle-free-staging.

CREATE TABLE github_issues_raw (
    id            NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source        VARCHAR2(100)  NOT NULL,
    endpoint      VARCHAR2(500)  NOT NULL,
    external_id   VARCHAR2(200)  NOT NULL,
    ingested_at   TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    run_id        VARCHAR2(100)  NOT NULL,
    payload       JSON           NOT NULL,
    payload_hash  VARCHAR2(64)   NOT NULL,
    CONSTRAINT uq_github_issues_raw UNIQUE (source, external_id, payload_hash)
);

COMMENT ON TABLE  github_issues_raw              IS 'Issues GitHub brutes, une ligne par issue et par état';
COMMENT ON COLUMN github_issues_raw.id           IS 'Identifiant technique de la ligne';
COMMENT ON COLUMN github_issues_raw.source       IS 'Nom de l''API (github-issues)';
COMMENT ON COLUMN github_issues_raw.endpoint     IS 'URL de la page appelée, sans token';
COMMENT ON COLUMN github_issues_raw.external_id  IS 'Identifiant de l''issue dans l''API (id)';
COMMENT ON COLUMN github_issues_raw.ingested_at  IS 'Date d''arrivée de la ligne chez nous, remplie par la base';
COMMENT ON COLUMN github_issues_raw.run_id       IS 'Identifiant de l''exécution du connecteur';
COMMENT ON COLUMN github_issues_raw.payload      IS 'L''issue telle que renvoyée par l''API, sans transformation';
COMMENT ON COLUMN github_issues_raw.payload_hash IS 'SHA-256 du payload (JSON trié), pour détecter les doublons';
