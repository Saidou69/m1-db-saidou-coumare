# m1-db-saidou-coumare

Dépôt **base de données** du module M1 Collecte & ingestion : uniquement les
scripts SQL numérotés qui créent les schémas, les tables et les droits.

## Ordre d'application

Les migrations s'appliquent **dans l'ordre des numéros**, une seule fois
chacune, et ne sont **jamais modifiées** après coup (une correction = une
nouvelle migration numérotée).

| # | Fichier | Connexion SQL Developer | Contenu |
|---|---------|-------------------------|---------|
| 000 | `migrations/000_create_schemas.sql` | `oracle-free-admin` | utilisateurs `staging`, `integration`, `mart` |
| 001 | `migrations/001_staging_meteo_raw.sql` | `oracle-free-staging` | table d'exemple `meteo_raw` |
| 002 | `migrations/002_staging_velib_raw.sql` | `oracle-free-staging` | table `velib_raw` (API Vélib') |
| 003 | `migrations/003_staging_checkpoints.sql` | `oracle-free-staging` | table `checkpoints` (reprise des connecteurs) |
| 004 | `migrations/004_staging_commandes_raw.sql` | `oracle-free-staging` | table `commandes_raw` (extraction PostgreSQL) |
| 005 | `migrations/005_staging_github_issues_raw.sql` | `oracle-free-staging` | table `github_issues_raw` (API GitHub) |
| 006 | `migrations/006_staging_velib_rejets.sql` | `oracle-free-staging` | table `velib_rejets` (stations refusées, avec la raison) |
| 007 | `migrations/007_staging_grant_integration.sql` | `oracle-free-staging` | droit de lecture de `velib_raw` pour `integration` |
| 008 | `migrations/008_integration_velib_mesures.sql` | `oracle-free-integration` | table `velib_mesures` (mesures nettoyées) |
| 009 | `migrations/009_integration_grant_mart.sql` | `oracle-free-integration` | droit de lecture de `velib_mesures` pour `mart` |
| 010 | `migrations/010_mart_velib_stations_vides.sql` | `oracle-free-mart` | table `velib_stations_vides` et vue `v_stations_vides` |
| 011 | `migrations/011_staging_commandes_rejets.sql` | `oracle-free-staging` | table `commandes_rejets` |
| 012 | `migrations/012_staging_grant_commandes.sql` | `oracle-free-staging` | droit de lecture de `commandes_raw` pour `integration` |
| 013 | `migrations/013_integration_commandes.sql` | `oracle-free-integration` | table `commandes` (dernière version de chaque commande) |
| 014 | `migrations/014_integration_grant_commandes.sql` | `oracle-free-integration` | droit de lecture de `commandes` pour `mart` |
| 015 | `migrations/015_mart_ventes_jour.sql` | `oracle-free-mart` | table `ventes_jour` et vue `v_ventes_jour` |

Dans SQL Developer : ouvrir le fichier, vérifier le nom de la connexion dans
l'onglet, puis **F5** (exécuter le script).

En ligne de commande (SQLcl / sqlplus) :

```bash
sql admin@localhost:1521/FREEPDB1   @migrations/000_create_schemas.sql
sql staging/staging@localhost:1521/FREEPDB1 @migrations/001_staging_meteo_raw.sql
sql staging/staging@localhost:1521/FREEPDB1 @migrations/002_staging_velib_raw.sql
sql staging/staging@localhost:1521/FREEPDB1 @migrations/003_staging_checkpoints.sql
sql staging/staging@localhost:1521/FREEPDB1 @migrations/004_staging_commandes_raw.sql
sql staging/staging@localhost:1521/FREEPDB1 @migrations/005_staging_github_issues_raw.sql
sql staging/staging@localhost:1521/FREEPDB1 @migrations/006_staging_velib_rejets.sql
sql staging/staging@localhost:1521/FREEPDB1 @migrations/007_staging_grant_integration.sql
sql integration/integration@localhost:1521/FREEPDB1 @migrations/008_integration_velib_mesures.sql
sql integration/integration@localhost:1521/FREEPDB1 @migrations/009_integration_grant_mart.sql
sql mart/mart@localhost:1521/FREEPDB1 @migrations/010_mart_velib_stations_vides.sql
sql staging/staging@localhost:1521/FREEPDB1 @migrations/011_staging_commandes_rejets.sql
sql staging/staging@localhost:1521/FREEPDB1 @migrations/012_staging_grant_commandes.sql
sql integration/integration@localhost:1521/FREEPDB1 @migrations/013_integration_commandes.sql
sql integration/integration@localhost:1521/FREEPDB1 @migrations/014_integration_grant_commandes.sql
sql mart/mart@localhost:1521/FREEPDB1 @migrations/015_mart_ventes_jour.sql
```

## Vérifier

Connexion `oracle-free-staging` :

```sql
SELECT table_name FROM user_tables;   -- METEO_RAW, VELIB_RAW, CHECKPOINTS, COMMANDES_RAW, GITHUB_ISSUES_RAW
DESC velib_raw;                        -- 8 colonnes
```

## Environnement de la séance 2 : sources PostgreSQL et MinIO

Deux conteneurs en plus d'Oracle :

- `m1-postgres` : la base source `shop` (table `commandes`, 2 000 lignes,
  `updated_at` tenu à jour par un trigger, fonction `simulate_activity()`).
  Le script `docker/shop/01_shop.sql` est exécuté automatiquement à la création.
- `m1-minio` : object storage compatible S3 (API sur le port 9000, console sur 9001).

PostgreSQL est exposé sur le port **5433** de la machine (le 5432 est souvent
déjà pris par un PostgreSQL local). MinIO ne publie plus d'image officielle sur
Docker Hub : on utilise `pgsty/minio`, un fork maintenu, mêmes commandes.

Les mots de passe vivent dans `docker/postgres.env` et `docker/minio.env`
(ignorés par Git), créés à partir des fichiers `.example`.

```bash
cp docker/postgres.env.example docker/postgres.env   # puis remplir
cp docker/minio.env.example docker/minio.env         # puis remplir

docker run -d --name m1-postgres -p 5433:5432 \
  --env-file docker/postgres.env \
  -v "$PWD/docker/shop:/docker-entrypoint-initdb.d:ro" \
  postgres:16

docker run -d --name m1-minio -p 9000:9000 -p 9001:9001 \
  --env-file docker/minio.env \
  pgsty/minio server /data --console-address ":9001"
```

Vérifications :

```bash
docker exec -it m1-postgres psql -U shop -d shop -c "SELECT count(*) FROM commandes;"   # 2000
docker exec -it m1-postgres psql -U shop -d shop -c "SELECT simulate_activity();"
```

Console MinIO : http://localhost:9001

Après un redémarrage du PC : `docker start oracle-free m1-postgres m1-minio`.
