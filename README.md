# Vape Store — E-commerce Application

Application e-commerce moderne pour la vente de cigarettes électroniques, e-liquides et accessoires.

## 🚀 Démarrage rapide

### Prérequis
- Docker Desktop
- PHP 8.4+
- Node.js 18+
- Composer

### Installation
```bash
# Windows
setup.bat

# macOS/Linux
./setup.sh
```

Pour une installation manuelle, consultez [SETUP.md](./SETUP.md).

## 📋 Architecture

### Stack technique
- **Backend** : Symfony 8 + API Platform + Doctrine ORM + MariaDB
- **Frontend** : Angular 21 + TypeScript + RxJS
- **Base de données** : MariaDB (orchestrée via Docker Compose)

### Structure du projet
```
ProjectVapeStore/
├── vape-store-backend/        # API REST Symfony
│   ├── src/Entity/            # Entités Doctrine
│   ├── src/Controller/        # Contrôleurs API
│   ├── migrations/            # Migrations Doctrine
│   ├── tests/                 # Tests fonctionnels
│   └── compose.yaml           # Configuration Docker
├── vape-store-frontend/       # Application Angular
│   ├── src/app/               # Composants et services
│   ├── src/app/pages/         # Pages (panier, catalogue, etc.)
│   └── src/app/services/      # Services (CartService, ApiService)
├── SETUP.md                   # Guide d'installation
├── RAPPORT_DE_STAGE.md        # Documentation complète
└── README.md                  # Ce fichier
```

## 🎯 Fonctionnalités principales

### Côté client (Frontend)
- 📦 Catalogue de produits avec recherche et filtres
- 🛒 Panier dynamique avec gestion des variantes
- 👤 Système d'authentification utilisateur
- 📱 Interface responsive et moderne

### Côté serveur (Backend)
- 🔌 API REST complète (CRUD pour produits, commandes, utilisateurs)
- 🛡️ Authentification et autorisation
- 📊 Gestion du stock et des mouvements d'inventaire
- 🗄️ Modèle de données flexible avec héritage Doctrine

## 🗄️ Entités principales

- **Product** : Produits avec héritage (Eliquid, Box, etc.)
- **ProductVariant** : Déclinaisons de produits (couleur, saveur, etc.)
- **Order** / **OrderLine** : Commandes clients
- **User** : Utilisateurs et authentification
- **InventoryMovement** : Suivi du stock
- **Brand** : Marques de produits
- **CartLine** : Lignes de panier persistées

## 🧪 Tests

### Tests fonctionnels Symfony
```bash
cd vape-store-backend
./bin/phpunit
```

21 tests couvrant :
- ProductController (7 tests)
- AuthController (8 tests)
- BrandController (3 tests)
- OrderController (3 tests)

### Tests unitaires Angular
```bash
cd vape-store-frontend
npm test
```

## 📚 Documentation

- **[SETUP.md](./SETUP.md)** — Guide complet d'installation et dépannage
- **[RAPPORT_DE_STAGE.md](./RAPPORT_DE_STAGE.md)** — Documentation détaillée du projet
- **[vape-store-backend/TESTS.md](./vape-store-backend/TESTS.md)** — Guide des tests fonctionnels
- **[vape-store-frontend/README.md](./vape-store-frontend/README.md)** — Documentation Angular
- **[PRESENTATION.md](./PRESENTATION.md)** — Présentation du projet
- **[PRESENTATION_SLIDES.md](./PRESENTATION_SLIDES.md)** — Diapositives de présentation

## 🔗 Accès à l'application

Une fois lancée :
- **Frontend** : http://localhost:4200
- **Backend API** : http://localhost:8000/api
- **Swagger/Docs** : http://localhost:8000/api/docs

## 🛠️ Commandes utiles

### Backend
```bash
cd vape-store-backend

# Créer la base de données
php bin/console doctrine:database:create

# Exécuter les migrations
php bin/console doctrine:migrations:migrate

# Générer des données de test
php bin/console app:catalog:faker

# Lancer les tests
./bin/phpunit
```

### Frontend
```bash
cd vape-store-frontend

# Serveur de développement
npm start

# Build de production
npm run build

# Tests unitaires
npm test
```

## 📦 Dépendances principales

### Backend
- symfony/framework-bundle
- api-platform/symfony
- doctrine/orm
- doctrine/migrations
- nelmio/cors-bundle

### Frontend
- @angular/core
- @angular/router
- rxjs
- typescript

## 🚀 Déploiement

Pour déployer en production :
1. Compiler le frontend : `npm run build`
2. Builder l'image Docker : `docker build -t vape-store-backend .`
3. Déployer les conteneurs via docker-compose
4. Exécuter les migrations : `php bin/console doctrine:migrations:migrate`

## 📝 Licence

Propriétaire — Projet pédagogique

## 👨‍💻 Auteur

Rapport de stage — Mai 2026

---

**Besoin d'aide ?** Consultez [SETUP.md](./SETUP.md) pour le dépannage ou les questions fréquentes.
