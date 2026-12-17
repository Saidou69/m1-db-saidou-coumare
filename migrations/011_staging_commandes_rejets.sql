-- 011 - Commandes refusées par les règles de qualité, avec la raison.
-- À exécuter avec la connexion oracle-free-staging.

CREATE TABLE commandes_rejets (
    id            NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source        VARCHAR2(100)  NOT NULL,
    external_id   VARCHAR2(200),
    raison        VARCHAR2(500)  NOT NULL,
    rejected_at   TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    run_id        VARCHAR2(100)  NOT NULL,
    payload       JSON           NOT NULL,
    payload_hash  VARCHAR2(64)   NOT NULL,
    CONSTRAINT uq_commandes_rejets UNIQUE (source, payload_hash)
);

COMMENT ON TABLE  commandes_rejets             IS 'Commandes refusées avant commandes_raw, avec la raison';
COMMENT ON COLUMN commandes_rejets.external_id IS 'Identifiant de la commande, vide si le champ manquait';
COMMENT ON COLUMN commandes_rejets.raison      IS 'Règle(s) non respectée(s), séparées par un point-virgule';
