-- 013 - Commandes nettoyées et typées.
-- Une ligne = UNE commande, dans sa dernière version connue. Clé métier : commande_id.
-- À exécuter avec la connexion oracle-free-integration.

CREATE TABLE commandes (
    id           NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    commande_id  NUMBER         NOT NULL,
    client       VARCHAR2(100)  NOT NULL,
    montant      NUMBER(10,2)   NOT NULL CHECK (montant >= 0),
    statut       VARCHAR2(20)   NOT NULL
                 CHECK (statut IN ('creee', 'payee', 'expediee', 'livree', 'retournee')),
    creee_le     TIMESTAMP(6)   NOT NULL,
    modifiee_le  TIMESTAMP(6)   NOT NULL,
    staging_id   NUMBER         NOT NULL,
    CONSTRAINT uq_commandes UNIQUE (commande_id)
);

COMMENT ON TABLE  commandes             IS 'Une ligne par commande, dernière version connue';
COMMENT ON COLUMN commandes.commande_id IS 'Identifiant de la commande dans la base shop';
COMMENT ON COLUMN commandes.creee_le    IS 'Date de création en UTC (created_at)';
COMMENT ON COLUMN commandes.modifiee_le IS 'Dernière modification en UTC (updated_at) : départage les versions';
COMMENT ON COLUMN commandes.staging_id  IS 'Ligne de staging.commandes_raw retenue, pour remonter au brut';
