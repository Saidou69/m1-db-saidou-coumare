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

Dans SQL Developer : ouvrir le fichier, vérifier le nom de la connexion dans
l'onglet, puis **F5** (exécuter le script).

En ligne de commande (SQLcl / sqlplus) :

```bash
sql admin@localhost:1521/FREEPDB1   @migrations/000_create_schemas.sql
sql staging/staging@localhost:1521/FREEPDB1 @migrations/001_staging_meteo_raw.sql
sql staging/staging@localhost:1521/FREEPDB1 @migrations/002_staging_velib_raw.sql
```

## Vérifier

Connexion `oracle-free-staging` :

```sql
SELECT table_name FROM user_tables;   -- doit lister METEO_RAW et VELIB_RAW
DESC velib_raw;                        -- 8 colonnes
```
