-- ============================================
-- LAB 4 : OPERATIONS CRUD AVANCEES
-- Base de données : bibliotheque
-- SGBD : MySQL
-- ============================================

USE bibliotheque;

-- 1. VERIFICATION DES TABLES
SHOW TABLES;

-- 2. STRUCTURE DES TABLES
DESCRIBE auteur;
DESCRIBE ouvrage;
DESCRIBE abonne;
DESCRIBE emprunt;

-- 3. VERIFICATION DES DONNEES
SELECT * FROM auteur;
SELECT * FROM ouvrage;
SELECT * FROM abonne;
SELECT * FROM emprunt;

-- 4. VERIFICATION DES CLES ETRANGERES
SHOW CREATE TABLE ouvrage;
SHOW CREATE TABLE emprunt;

-- 5. VERIFICATION DES INDEX
SHOW INDEX FROM ouvrage;

-- 6. VERIFICATION DES TRANSACTIONS
SELECT @@autocommit;
SELECT @@transaction_isolation;

-- 7. VERIFICATION DU MOTEUR DE STOCKAGE
SHOW TABLE STATUS
WHERE Name IN ('auteur', 'ouvrage', 'abonne', 'emprunt');

-- ============================================
-- 8. OPERATIONS INSERT AVANCEES
-- ============================================

-- Verification des donnees avant insertion
-- SELECT * FROM auteur;

-- Exemple du professeur :
-- INSERT INTO AUTEUR (nom) VALUES ('Albert Camus');

-- Tentative executee sur MySQL :
-- INSERT INTO auteur (nom) VALUES ('Albert Camus');

-- Resultat :
-- ERROR 1364 : Field 'prenom' doesn't have a default value.
-- L'insertion a echoue car prenom est obligatoire.

-- ============================================
-- 9. OPERATIONS UPDATE COMPLEXES
-- ============================================

-- Exemple du professeur :
-- UPDATE ouvrage SET disponible = TRUE WHERE id = 3;

-- Verification avant modification :
-- SELECT * FROM ouvrage WHERE id = 3;

-- Resultat :
-- Empty set

-- Aucun UPDATE effectue car l'ouvrage id = 3 n'existe pas.

-- ============================================
-- 10. DELETE ET INTEGRITE REFERENTIELLE
-- ============================================

-- Verification des contraintes de suppression :
-- SHOW CREATE TABLE ouvrage;
-- SHOW CREATE TABLE emprunt;

-- Resultats :
-- AUTEUR -> OUVRAGE : ON DELETE RESTRICT
-- OUVRAGE -> EMPRUNT : ON DELETE RESTRICT
-- ABONNE -> EMPRUNT : ON DELETE RESTRICT

-- Aucune suppression effectuee afin de proteger les donnees.

-- ============================================
-- 11. INTRODUCTION AUX TRANSACTIONS
-- ============================================

-- Verification du mode autocommit :
-- SELECT @@autocommit;

-- Resultat :
-- @@autocommit = 1

-- Le mode autocommit est active.
-- Chaque instruction SQL est validee automatiquement.

-- ============================================
-- 12. GESTION DES ROLLBACKS ET ERREURS
-- ============================================

-- Verification du moteur de stockage :
-- SHOW TABLE STATUS
-- WHERE Name IN ('auteur', 'ouvrage', 'abonne', 'emprunt');

-- Resultat :
-- Les quatre tables utilisent le moteur InnoDB.

-- Aucune transaction de modification ou rollback execute.

-- ============================================
-- 13. TRANSACTIONS ET CONFLITS DE CONCURRENCE
-- ============================================

-- Verification du niveau d'isolation :
-- SELECT @@transaction_isolation;

-- Resultat :
-- REPEATABLE-READ

-- Niveau d'isolation par defaut de MySQL.
-- Aucun test de deadlock execute.

-- ============================================
-- 14. OPTIMISATION DES OPERATIONS CRUD
-- ============================================

-- Verification des index de la table ouvrage :
-- SHOW INDEX FROM ouvrage;

-- Index existants :
-- PRIMARY KEY : id
-- UNIQUE INDEX : isbn
-- INDEX : auteur_id
-- INDEX : disponible

-- Aucun index supprime ou modifie.
-- Aucune insertion massive executee.

-- ============================================
-- 15. EXERCICE PRATIQUE : EMPRUNT COMPLET
-- ============================================

-- Verification de l'emprunt existant :
-- SELECT * FROM emprunt;

-- Resultat :
-- ouvrage_id = 1
-- abonne_id = 1
-- date_debut = 2026-12-01
-- date_fin = NULL
-- date_fin_prevue = NULL
-- date_retour_effective = NULL

-- Le livre 1 possede deja un enregistrement d'emprunt.
-- Aucun nouvel emprunt n'a ete cree.

-- ============================================
-- 16. EXERCICE PRATIQUE : RETOUR D'UN LIVRE
-- ============================================

-- Verification de la disponibilite du livre :
-- SELECT id, titre, disponible
-- FROM ouvrage
-- WHERE id = 1;

-- Verification de l'emprunt actif :
-- SELECT *
-- FROM emprunt
-- WHERE ouvrage_id = 1 AND abonne_id = 1;

-- Resultats :
-- Le livre 1 est disponible = 1.
-- L'emprunt existe.
-- date_retour_effective = NULL.

-- Incoherence constatee entre la disponibilite
-- du livre et son enregistrement d'emprunt.
-- Aucune suppression ou modification effectuee.

-- ============================================
-- 17. GESTION DES CONTRAINTES ET DEPENDANCES
-- ============================================

-- Strategie demandee par le professeur :

-- AUTEUR -> OUVRAGE :
-- ON DELETE RESTRICT

-- OUVRAGE -> EMPRUNT :
-- ON DELETE CASCADE

-- ABONNE -> EMPRUNT :
-- ON DELETE CASCADE

-- Contraintes actuellement presentes dans notre base :

-- AUTEUR -> OUVRAGE : ON DELETE RESTRICT
-- OUVRAGE -> EMPRUNT : ON DELETE RESTRICT
-- ABONNE -> EMPRUNT : ON DELETE RESTRICT

-- Les contraintes n'ont pas ete modifiees.


