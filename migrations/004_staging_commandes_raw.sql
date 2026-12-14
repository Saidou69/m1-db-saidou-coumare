-- 004 - Table brute des commandes extraites de la base PostgreSQL shop.
-- Une ligne = une VERSION d'une commande (payée, puis expédiée = deux lignes).
-- À exécuter avec la connexion oracle-free-staging.

CREATE TABLE commandes_raw (
    id            NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source        VARCHAR2(100)  NOT NULL,
    endpoint      VARCHAR2(500)  NOT NULL,
    external_id   VARCHAR2(200)  NOT NULL,
    ingested_at   TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    run_id        VARCHAR2(100)  NOT NULL,
    payload       JSON           NOT NULL,
    payload_hash  VARCHAR2(64)   NOT NULL,
    CONSTRAINT uq_commandes_raw UNIQUE (source, external_id, payload_hash)
);

COMMENT ON TABLE  commandes_raw              IS 'Versions successives des commandes de shop.commandes, telles quelles';
COMMENT ON COLUMN commandes_raw.id           IS 'Identifiant technique de la ligne';
COMMENT ON COLUMN commandes_raw.source       IS 'Nom de la source (shop.commandes)';
COMMENT ON COLUMN commandes_raw.endpoint     IS 'Base et table lues, sans mot de passe';
COMMENT ON COLUMN commandes_raw.external_id  IS 'Identifiant de la commande dans shop (commandes.id)';
COMMENT ON COLUMN commandes_raw.ingested_at  IS 'Date d''arrivée de la ligne chez nous, remplie par la base';
COMMENT ON COLUMN commandes_raw.run_id       IS 'Identifiant de l''exécution du script d''extraction';
COMMENT ON COLUMN commandes_raw.payload      IS 'La ligne source complète, en JSON';
COMMENT ON COLUMN commandes_raw.payload_hash IS 'SHA-256 du payload (JSON trié), pour détecter les doublons';
