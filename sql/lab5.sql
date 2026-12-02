-- Base de données du Laboratoire 5
CREATE DATABASE IF NOT EXISTS lab5 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE lab5;

DROP TABLE IF EXISTS Produit;
CREATE TABLE Produit (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    description VARCHAR(255)   NOT NULL,
    image       VARCHAR(255),
    prix        DECIMAL(10,2)  NOT NULL,
    details     TEXT
);

INSERT INTO Produit (description, image, prix, details) VALUES
('Portable 1', 'portable1.jpg', 899.99,  'Ordinateur portable 15 pouces'),
('Portable 2', 'portable2.jpg', 1199.99, 'Ordinateur portable 14 pouces'),
('Portable 3', 'portable3.jpg', 749.50,  'Ordinateur portable 13 pouces'),
('Portable 4', 'portable4.jpg', 1499.00, 'Ordinateur portable 16 pouces');
