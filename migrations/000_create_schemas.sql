-- 000 - Création des trois schémas du pipeline.
-- À exécuter avec la connexion ADMINISTRATEUR (oracle-free-admin).
-- Mots de passe simples pour le module ; en entreprise ce serait une variable
-- fixée par l'administrateur au moment d'appliquer.

-- Couche brute : les réponses d'API telles quelles
CREATE USER staging IDENTIFIED BY staging QUOTA UNLIMITED ON users;
GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW, CREATE SEQUENCE TO staging;

-- Couche intégration : données nettoyées, typées, dédupliquées
CREATE USER integration IDENTIFIED BY integration QUOTA UNLIMITED ON users;
GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW, CREATE SEQUENCE TO integration;

-- Couche mart : tables métier prêtes pour les dashboards
CREATE USER mart IDENTIFIED BY mart QUOTA UNLIMITED ON users;
GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW, CREATE SEQUENCE TO mart;
