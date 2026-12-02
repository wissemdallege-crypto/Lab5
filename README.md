# Lab5 – Gestion des produits (déploiement AWS et Azure)

Architecture trois-tiers :

| Dossier     | Rôle                                   | Serveur          |
|-------------|----------------------------------------|------------------|
| `frontend/` | HTML/CSS/JS client                     | Apache (port 80) |
| `backend/`  | API REST Express (`/api/...`)          | Node.js (3000)   |
| `sql/`      | Scripts de création de la BD `lab5`    | MySQL (3306)     |

## Lancer en local
```bash
mysql -u root -p < sql/lab5.sql
mysql -u root -p < sql/create_user.sql
cd backend && cp .env.example .env && npm install && npm start
```
Ouvrir `frontend/index.html` (l'URL de l'API se règle dans `frontend/config.js`).

## Routes de l'API
| Méthode | Route                     |
|---------|---------------------------|
| GET     | /api/getProducts          |
| GET     | /api/getProduct/:id       |
| POST    | /api/createProduct        |
| PUT     | /api/updateProduct/:id    |
| DELETE  | /api/deleteProduct/:id    |
