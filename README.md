# Article Manager – Gestion des Articles et des Catégories

## Description

Article Manager est un projet de gestion de stock développé avec MySQL. Il permet de gérer les articles et leurs catégories à travers des opérations CRUD et différentes requêtes SQL pour consulter, filtrer et analyser les données.

## Technologies utilisées

- MySQL
- SQL

### Gestion des articles

- Ajouter un nouvel article.
- Consulter les informations d'un article.
- Modifier les informations d'un article.
- Supprimer un article.

### Gestion des catégories

- Ajouter une catégorie.
- Consulter les informations d'une catégorie.
- Modifier une catégorie.
- Supprimer une catégorie ne contenant aucun article.

### Requêtes SQL

- Afficher les articles avec leurs catégories.
- Filtrer les articles par catégorie.
- Rechercher les articles par prix ou par nom.
- Afficher les articles en rupture de stock.
- Afficher les articles les plus chers.
- Calculer le nombre d'articles par catégorie.
- Calculer le prix moyen par catégorie.
- Calculer la valeur totale du stock.
- Filtrer les catégories selon le nombre d'articles.

## Relations entre les tables

Une catégorie peut contenir plusieurs articles, tandis qu'un article appartient à une seule catégorie.

**Relation : One-to-Many (1:N)**

`categories (1) ---- (N) articles`

## Installation et utilisation

1. Installer MySQL.
2. Ouvrir MySQL Workbench ou un autre client SQL.
3. Exécuter le script SQL pour créer la base de données et les tables.
4. Insérer les données de test.
5. Exécuter les différentes requêtes SQL.

## Objectif pédagogique

Ce projet a pour objectif de pratiquer et de maîtriser les bases du langage SQL, notamment :

- DDL (Data Definition Language).
- DML (Data Manipulation Language).
- DQL (Data Query Language).
- CRUD.
- Jointures (INNER JOIN, LEFT JOIN).
- Sous-requêtes.
- Fonctions d'agrégation (COUNT, SUM, AVG).
- GROUP BY et HAVING.
- Contraintes et clés étrangères.

---

**Projet réalisé dans le cadre de l'apprentissage de la conception et de la manipulation des bases de données relationnelles.**
