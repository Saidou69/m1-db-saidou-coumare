-- 007 - integration a le droit de lire velib_raw, et rien d'autre dans staging.
-- À exécuter avec la connexion oracle-free-staging : c'est le propriétaire qui donne le droit.

GRANT SELECT ON velib_raw TO integration;
