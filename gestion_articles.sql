-- =====================================
-- Gestion des articles (CRUD) :
-- =====================================
-- Ajouter un nouvelle article :
INSERT INTO
    articles (
        reference,
        nom,
        description,
        prix,
        quantite,
        categorie_id
    )
VALUES
    (
        "REF-021",
        "Souri sans fil",
        "Souri nadya",
        2899,
        22,
        2
    );

-- Consulter Les informations d'un article par son identifiant :
SELECT
    *
FROM
    articles
WHERE
    id = 2;

-- Modifier les informations, le prix, la quantité ou la catégorie d'un article.
UPDATE
FROM
    articles
set
    nom = "SSD Interne Crucial P3",
    prix = 980,
    quantite = 22
WHERE
    id = 20
    -- Supprimer un article à partir de son identifiant :
DELETE FROM articles
WHERE
    id = 19;