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
    categories c
    LEFT JOIN articles a ON c.id = a.categorie_id
GROUP BY
    c.id,
    c.nom;

-- Afficher le prix moyen des articles pour chaque catégorie.
SELECT
    categorie_id,
    AVG(prix) AS Prix - Moyenne
FROM
    articles
GROUP BY
    categorie_id;

-- Afficher la valeur totale du stock pour chaque catégorie (prix unitaire multiplié par la quantité).
SELECT
    categorie_id,
    SUM(prix * quantite) AS ValeurTotal
FROM
    articles
GROUP BY
    categorie_id;

-- Afficher les catégories contenant plus de 3 articles.
SELECT
    c.id,
    c.nom,
    COUNT(a.id) AS Nombre_Articles
FROM
    categories c
    INNER JOIN articles a ON c.id = a.categorie_id
GROUP BY
    c.id,
    c.nom
HAVING
    COUNT(a.id) > 3;