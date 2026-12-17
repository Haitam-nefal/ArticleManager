-- =====================================
-- Gestion des categories (CRUD) :
-- =====================================
INSERT INTO
    categories (nom, description)
VALUES
    ("", "");

-- Consultation les information d'une categorie :
SELECT
    *
FROM
    categories
WHERE
    id = 6;

-- Update Categorie :
UPDATE
FROM
    categories
SET
    nom = "hhhhhh",
    description = "bbbb bbbb bbbb"
WHERE
    id = 6;

-- Supprimer une categorie ne contenant aucun article :
DELETE FROM categories
WHERE
    id = (
        SELECT
            id
        FROM
            categories (
                SELECT DISTINCT
                    categorie_id
                FROM
                    articles
            )
    );