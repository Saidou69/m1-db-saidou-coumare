-- 009 - mart a le droit de lire velib_mesures, et rien d'autre.
-- À exécuter avec la connexion oracle-free-integration : c'est le propriétaire qui donne le droit.

GRANT SELECT ON velib_mesures TO mart;
