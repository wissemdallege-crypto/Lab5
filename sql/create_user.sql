-- Utilisateur applicatif (exécuter en root sur le serveur MySQL)
-- '%' = accepte les connexions du serveur Node.js distant ; restreindre par pare-feu.
CREATE USER IF NOT EXISTS 'lab5user'@'%' IDENTIFIED BY 'ChangezMoi!2026';
GRANT SELECT, INSERT, UPDATE, DELETE ON gestionproduit.* TO 'lab5user'@'%';
FLUSH PRIVILEGES;
