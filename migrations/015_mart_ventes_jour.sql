-- 015 - Question : combien a-t-on vendu chaque jour ?
-- Une ligne = un jour de création des commandes. Une commande est vendue si elle est
-- payée, expédiée ou livrée : ni simplement créée, ni retournée.
-- À exécuter avec la connexion oracle-free-mart.

CREATE TABLE ventes_jour (
    jour              DATE          PRIMARY KEY,
    nb_commandes      NUMBER        NOT NULL,
    nb_vendues        NUMBER        NOT NULL,
    chiffre_affaires  NUMBER(12,2)  NOT NULL
);

COMMENT ON TABLE  ventes_jour                  IS 'Ventes par jour de création des commandes (UTC)';
COMMENT ON COLUMN ventes_jour.nb_commandes     IS 'Nombre de commandes sur lesquelles la réponse est calculée';
COMMENT ON COLUMN ventes_jour.nb_vendues       IS 'Dont commandes payées, expédiées ou livrées';
COMMENT ON COLUMN ventes_jour.chiffre_affaires IS 'Somme des montants des commandes vendues';

CREATE VIEW v_ventes_jour AS
SELECT TO_CHAR(jour, 'YYYY-MM-DD') AS jour,
       nb_commandes                AS "commandes",
       nb_vendues                  AS "vendues",
       chiffre_affaires            AS "chiffre_affaires"
FROM ventes_jour;
