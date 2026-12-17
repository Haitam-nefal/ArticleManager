CREATE DATABSE articleManager;

USE articleManager;

CREATE TABLE
    categories (
        id INT PRIMARY KEY AUTO_INCREMENT,
        nom VARCHAR(255) UNIQUE,
        description TEXT
    );

CREATE TABLE
    articles (
        id INT PRIMARY KEY AUTO_INCREMENT,
        reference VARCHAR(255) UNIQUE,
        nom VARCHAR(255),
        description TEXT,
        prix DECIMAL(10, 2),
        quantite INT,
        date_creation DATE DEFAULT (CURRENT_DATE),
        categorie_id INT NOT NULL,
        FOREIGN KEY (categorie_id) REFERENCES categories (id)
    );