-- 003 - Table des checkpoints : une ligne par connecteur.
-- À exécuter avec la connexion oracle-free-staging.

CREATE TABLE checkpoints (
    connector     VARCHAR2(100)  PRIMARY KEY,
    cursor_value  VARCHAR2(2000),
    updated_at    TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL
);

COMMENT ON TABLE  checkpoints              IS 'Point de reprise de chaque connecteur, écrit après le commit des données';
COMMENT ON COLUMN checkpoints.connector    IS 'Nom du connecteur (github_issues, pg_commandes...)';
COMMENT ON COLUMN checkpoints.cursor_value IS 'Où reprendre : URL de la page suivante, ou dernier updated_at lu. NULL = repartir du début';
COMMENT ON COLUMN checkpoints.updated_at   IS 'Date de la dernière écriture du checkpoint';
