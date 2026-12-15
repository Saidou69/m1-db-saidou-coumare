-- 008 - Mesures Vélib' nettoyées et typées.
-- Une ligne = l'état d'UNE station à UN instant. Clé métier : (station_id, mesure_a).
-- À exécuter avec la connexion oracle-free-integration.

CREATE TABLE velib_mesures (
    id                 NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    station_id         NUMBER        NOT NULL,
    mesure_a           TIMESTAMP(0)  NOT NULL,
    code_station       VARCHAR2(20),
    velos_disponibles  NUMBER(5)     NOT NULL CHECK (velos_disponibles >= 0),
    velos_mecaniques   NUMBER(5),
    velos_electriques  NUMBER(5),
    bornes_libres      NUMBER(5),
    est_installee      NUMBER(1)     NOT NULL CHECK (est_installee IN (0, 1)),
    location_ouverte   NUMBER(1)     NOT NULL CHECK (location_ouverte IN (0, 1)),
    retour_ouvert      NUMBER(1)     NOT NULL CHECK (retour_ouvert IN (0, 1)),
    staging_id         NUMBER        NOT NULL,
    CONSTRAINT uq_velib_mesures UNIQUE (station_id, mesure_a)
);

COMMENT ON TABLE  velib_mesures                   IS 'Une ligne par station et par instant de mesure';
COMMENT ON COLUMN velib_mesures.station_id        IS 'Identifiant de la station dans l''API';
COMMENT ON COLUMN velib_mesures.mesure_a          IS 'Instant de la mesure en UTC (last_reported converti)';
COMMENT ON COLUMN velib_mesures.code_station      IS 'Code public de la station (stationCode)';
COMMENT ON COLUMN velib_mesures.velos_disponibles IS 'Nombre total de vélos (num_bikes_available)';
COMMENT ON COLUMN velib_mesures.velos_mecaniques  IS 'Dont vélos mécaniques';
COMMENT ON COLUMN velib_mesures.velos_electriques IS 'Dont vélos électriques';
COMMENT ON COLUMN velib_mesures.bornes_libres     IS 'Places libres pour rendre un vélo (num_docks_available)';
COMMENT ON COLUMN velib_mesures.est_installee     IS '1 si la station est en service (is_installed)';
COMMENT ON COLUMN velib_mesures.location_ouverte  IS '1 si on peut louer un vélo (is_renting)';
COMMENT ON COLUMN velib_mesures.retour_ouvert     IS '1 si on peut rendre un vélo (is_returning)';
COMMENT ON COLUMN velib_mesures.staging_id        IS 'Ligne de staging.velib_raw retenue, pour remonter au brut';
