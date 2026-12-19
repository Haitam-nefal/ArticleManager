-- =====================================
-- Requêtes de consultation des données :
-- =====================================
-- Afficher tous les articles avec le nom de leur catégorie :
SELECT
    a.nom,
    a.prix,
    c.nom
FROM
    articles AS a
    INNER JOIN categories AS c ON a.categorie_id = c.id;

-- Afficher les articles appartenant à une catégorie donnée.
SELECT
    *
from
    articles
WHERE
    categorie_id = (
        SELECT
            id
        FROM
            categories
        WHERE
            nom = "Inform"
    );

-- Afficher les articles dont le prix est compris entre 100 et 500 DH.
SELECT
    *
FROM
    articles
WHERE
    prix BETWEEN 100 AND 500;

-- Afficher les articles en rupture de stock.
SELECT
    *
FROM
    articles
WHERE
    quantite <= 0;

-- Afficher les articles dont le nom contient un mot-clé donné
SELECT
    *
FROM
    articles
WHERE
    nom LIKE '%SSD%';

-- Afficher les 5 articles les plus chers par ordre décroissant :
SELECT
    *
FROM
    articles
ORDER BY
    prix DESC
LIMIT
    5;

-- Afficher le nombre total d'articles pour chaque catégorie, y compris les catégories vides
SELECT
    c.id,
    c.nom,
    COUNT(a.id) AS Nombre_Articles
FROM
    categories AS c
    LEFT JOIN articles AS a ON c.id = a.categorie_id
GROUP BY
    c.id,
    c.nom;

-- Afficher le prix moyen des articles pour chaque catégorie.
SELECT
    c.nom,
    AVG(a.prix) AS moyeeen_prix
FROM
    categories AS c
    INNER JOIN articles AS a - > ON c.id = a.categorie_id
GROUP BY
    c.nom;

-- Afficher la valeur totale du stock pour chaque catégorie (prix unitaire multiplié par la quantité).
SELECT
    c.nom,
    SUM(a.prix * a.quantite)
FROM
    categories AS c
    INNER JOIN articles AS a - > ON c.id = a.categorie_id
GROUP BY
    c.nom;

-- Afficher les catégories contenant plus de 3 articles.
SELECT
    c.nom,
    count(a.id) AS count_articles
FROM
    categories AS c
    INNER JOIN articles AS a - > ON c.id = a.categorie_id
GROUP BY
    c.nom
HAVING
    count_articles > 3;