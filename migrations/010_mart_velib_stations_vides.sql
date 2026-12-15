-- 010 - Question : quelles stations Vélib' sont le plus souvent vides ?
-- Une ligne = une station. Une mesure ne compte que si la station est en service
-- et ouverte à la location.
-- À exécuter avec la connexion oracle-free-mart.

CREATE TABLE velib_stations_vides (
    station_id        NUMBER        PRIMARY KEY,
    code_station      VARCHAR2(20),
    nb_mesures        NUMBER        NOT NULL,
    nb_mesures_vides  NUMBER        NOT NULL,
    taux_vide_pct     NUMBER(5,2),
    velos_moyens      NUMBER(7,2),
    derniere_mesure   TIMESTAMP(0)  NOT NULL
);

COMMENT ON TABLE  velib_stations_vides                  IS 'À quelle fréquence chaque station est vide';
COMMENT ON COLUMN velib_stations_vides.station_id       IS 'Identifiant de la station';
COMMENT ON COLUMN velib_stations_vides.code_station     IS 'Code public de la station';
COMMENT ON COLUMN velib_stations_vides.nb_mesures       IS 'Nombre de mesures en service sur lesquelles la réponse est calculée';
COMMENT ON COLUMN velib_stations_vides.nb_mesures_vides IS 'Dont mesures avec 0 vélo disponible';
COMMENT ON COLUMN velib_stations_vides.taux_vide_pct    IS 'nb_mesures_vides / nb_mesures, en %. Vide si aucune mesure en service';
COMMENT ON COLUMN velib_stations_vides.velos_moyens     IS 'Nombre moyen de vélos disponibles';
COMMENT ON COLUMN velib_stations_vides.derniere_mesure  IS 'Mesure la plus récente de la station (UTC)';

CREATE VIEW v_stations_vides AS
SELECT code_station     AS "station",
       taux_vide_pct    AS "pourcentage_vide",
       velos_moyens     AS "velos_en_moyenne",
       nb_mesures       AS "nombre_de_mesures",
       derniere_mesure  AS "derniere_mesure"
FROM velib_stations_vides
WHERE nb_mesures > 0;
