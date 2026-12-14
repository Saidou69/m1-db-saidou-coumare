-- Base source "shop" : simule la base d'un site e-commerce.
-- Exécuté automatiquement par le conteneur m1-postgres à sa première création.

CREATE TABLE commandes (
    id          SERIAL PRIMARY KEY,
    client      VARCHAR(100)   NOT NULL,
    montant     NUMERIC(10, 2) NOT NULL,
    statut      VARCHAR(20)    NOT NULL,
    created_at  TIMESTAMPTZ    NOT NULL DEFAULT clock_timestamp(),
    updated_at  TIMESTAMPTZ    NOT NULL DEFAULT clock_timestamp()
);

-- L'extraction incrémentale filtre et trie sur (updated_at, id).
CREATE INDEX ix_commandes_updated_at ON commandes (updated_at, id);

-- updated_at est tenu à jour par la base, à chaque modification.
CREATE FUNCTION touch_updated_at() RETURNS trigger AS $$
BEGIN
    NEW.updated_at := clock_timestamp();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_commandes_updated_at
    BEFORE UPDATE ON commandes
    FOR EACH ROW EXECUTE FUNCTION touch_updated_at();

-- 2 000 commandes initiales, une toutes les 7 minutes à partir du 1er novembre.
INSERT INTO commandes (client, montant, statut, created_at, updated_at)
SELECT 'client_' || lpad((1 + (g * 37) % 400)::text, 3, '0'),
       round((10 + random() * 490)::numeric, 2),
       (ARRAY['creee', 'payee', 'expediee', 'livree'])[1 + g % 4],
       timestamptz '2026-11-01 08:00:00+00' + g * interval '7 minutes',
       timestamptz '2026-11-01 08:00:00+00' + g * interval '7 minutes' + interval '1 hour'
FROM generate_series(1, 2000) AS g;

-- Fait vivre la base : 20 commandes changent de statut, 5 sont créées.
CREATE FUNCTION simulate_activity() RETURNS text AS $$
DECLARE
    n_maj int;
    n_new int;
BEGIN
    UPDATE commandes
    SET statut = CASE statut
                     WHEN 'creee'    THEN 'payee'
                     WHEN 'payee'    THEN 'expediee'
                     WHEN 'expediee' THEN 'livree'
                     ELSE 'retournee'
                 END
    WHERE id IN (SELECT id FROM commandes ORDER BY random() LIMIT 20);
    GET DIAGNOSTICS n_maj = ROW_COUNT;

    INSERT INTO commandes (client, montant, statut)
    SELECT 'client_' || lpad((1 + floor(random() * 400))::int::text, 3, '0'),
           round((10 + random() * 490)::numeric, 2),
           'creee'
    FROM generate_series(1, 5);
    GET DIAGNOSTICS n_new = ROW_COUNT;

    RETURN n_maj || ' commandes mises à jour, ' || n_new || ' créées';
END;
$$ LANGUAGE plpgsql;
