# Rapport de stage — Projet Vape Store

## 1. Introduction

Ce rapport présente mon travail réalisé lors de mon stage sur le projet **Vape Store**, une application e-commerce dédiée à la vente de cigarettes électroniques, d’e-liquides, de kits et d’accessoires.

Le projet se compose de deux parties principales :
- un backend RESTful construit avec **Symfony 8** et **API Platform** ;
- un frontend SPA développé avec **Angular 21** et **TypeScript**.

L’objectif principal était de concevoir une plateforme fonctionnelle, modulaire et évolutive, capable de gérer un catalogue de produits, un panier, des commandes, des utilisateurs et l’inventaire.

## 2. Contexte et objectifs du projet

### 2.1 Contexte général

Le marché des cigarettes électroniques requiert une expérience utilisateur fluide, une gestion précise du stock, et la capacité de générer des commandes en ligne.

Ce projet vise à démontrer la maîtrise des technologies web modernes et la capacité à mettre en place une architecture découplée entre backend et frontend.

### 2.2 Objectifs pédagogiques

- comprendre et mettre en place une API REST avec Symfony et API Platform ;
- modéliser les entités métier avec Doctrine ORM ;
- développer une interface utilisateur réactive avec Angular ;
- assurer la communication entre backend et frontend ;
- gérer les migrations de base de données et les évolutions du schéma ;
- livrer un produit utilisable et testé.

## 3. Architecture technique

### 3.1 Architecture globale

Le projet est organisé en deux dossiers principaux :
- `vape-store-backend/` pour le serveur et l’API ;
- `vape-store-frontend/` pour l’application web cliente.

Cette séparation favorise la maintenance, la réutilisation et l’évolutivité.

### 3.2 Backend

Le backend utilise :
- **Symfony 8** comme framework principal ;
- **API Platform** pour exposer automatiquement des ressources REST et générer des opérations CRUD ;
- **Doctrine ORM** pour la persistance des entités et le mapping objet-relationnel ;
- **MariaDB** comme base de données, orchestrée via Docker Compose.

La configuration métier est enrichie par `vape-store-backend/composer.json`, qui montre l’usage de packages comme `doctrine/doctrine-bundle`, `doctrine/migrations-bundle`, `nelmio/cors-bundle` et `symfony/security-bundle`.

Le fichier `vape-store-backend/compose.yaml` expose un service `database` sur le port local `3307`, avec les variables d’environnement suivantes :
- `MARIADB_DATABASE` = `vape` par défaut ;
- `MARIADB_USER` = `app` ;
- `MARIADB_PASSWORD` = `app` ;
- `MARIADB_ROOT_PASSWORD` = `root`.

Le backend modélise les entités suivantes dans `vape-store-backend/src/Entity/` :
- `Product` avec héritage de type `SINGLE_TABLE` et un champ de discrimination (`product`, `e-liquid`, `box`) ;
- `Eliquid` et `Box` comme spécialisations de `Product` ;
- `ProductVariant` pour gérer des déclinaisons de produits ;
- `ProductImage` pour la galerie produit ;
- `Order` et `OrderLine` pour les achats clients ;
- `StoreOrder` et `StoreOrderItem` pour les commandes internes ;
- `User` et `CustomerAddress` pour la gestion de profils clients ;
- `InventoryMovement` pour tracer les mouvements de stock ;
- `Cartline` pour représenter les lignes de panier persistées ;
- `WishlistItem` pour les listes de souhaits.

La classe `Product` expose des champs essentiels : `name`, `sku`, `slug`, `quantity`, `description`, `price`, `salePrice`, `isActive`, `seenCount`, `createdAt`, `updatedAt`. Une méthode `touch()` est utilisée pour mettre à jour automatiquement la date de modification lors des changements de propriétés.

Les répertoires `src/Repository/` centralisent les requêtes métier spécifiques, par exemple la recherche de produits ou le filtrage par catégorie.

Le backend contient également des contrôleurs métiers (`ProductController`, `OrderController`, `AuthController`, `BrandController`, etc.) et une commande personnalisée `CatalogFakerCommand` pour générer des données de démonstration.

### 3.3 Frontend

Le frontend est une application Angular construite à partir d’un projet généré par Angular CLI.

La configuration des dépendances dans `vape-store-frontend/package.json` montre :
- Angular 21 (`@angular/core`, `@angular/router`, `@angular/forms`, etc.) ;
- `rxjs` pour la programmation réactive ;
- `dotenv` pour la gestion des variables d’environnement ;
- `typescript` 5.9 et `vitest` pour les tests.

Le frontend utilise la nouvelle syntaxe Angular `standalone components` et le système de signaux (`signal`, `computed`) dans `CartService` et le composant `Cart`.

Les pages principales sont :
- `src/app/pages/cart/cart.ts` pour la page panier ;
- `src/app/pages/catalog/` pour la consultation des produits ;
- `src/app/pages/checkout/` pour la validation de commande.

Le composant panier affiche une interface responsive via `cart.css`, et le service `CartService` persiste les lignes de panier dans `localStorage` avec la clé `vsb_cart_lines`.

La logique Angular inclut :
- `CartService.add()` pour ajouter ou fusionner une ligne de panier ;
- `CartService.setQuantity()` pour ajuster la quantité ou supprimer automatiquement une ligne si elle passe à zéro ;
- `CartService.remove()` pour retirer une ligne ;
- `CartService.clear()` pour vider le panier.

Le frontend s’appuie sur `src/app/services/api.service.ts` (API centralisée) pour consommer les ressources exposées par l’API et sur `@angular/common` pour formater les prix.

## 4. Réalisations principales

### 4.1 Mise en place du backend API

- création des entités et de leurs relations ;
- configuration de API Platform pour exposer les ressources REST ;
- gestion des migrations Doctrine dans `vape-store-backend/migrations/` ;
- intégration de la sécurité, des utilisateurs et des adresses clients ;
- mise en place d’un système d’inventaire avec `InventoryMovement`.

### 4.2 Développement du frontend Angular

- réalisation de l’interface catalogue pour afficher les produits et leurs variantes ;
- intégration d’un panier dynamique avec ajout, modification de quantité et suppression ;
- implémentation des boutons `+` / `-` et du rafraîchissement immédiat du total ;
- utilisation des signaux Angular (`signal`, `computed`) pour maintenir un état réactif et performant ;
- persistante du panier en `localStorage` pour conserver la session utilisateur entre les rechargements ;
- mise en place d’un parcours utilisateur simple : consultation du catalogue, ajout au panier, modification des quantités, navigation vers le checkout.

Le composant `src/app/pages/cart/cart.ts` utilise :
- `CartService` injecté comme service singleton ;
- `computed(() => this.lines().length === 0)` pour afficher l’état du panier ;
- `increase()` et `decrease()` pour ajuster les quantités ;
- `remove()` pour retirer un produit du panier ;
- `goCheckout()` pour rediriger vers `/checkout`.

Le service `src/app/services/cart.service.ts` gère le modèle de panier suivant :
- `product` (donnée produit complète) ;
- `quantity` ;
- `variantId` et `variantTitle` pour les déclinaisons ;
- `unitPrice` calculé selon la variante ou le prix promotionnel.

### 4.3 Synchronisation des environnements

- gestion des fichiers de configuration pour le backend et le frontend ;
- élaboration de commandes de démarrage local : `docker compose`, `composer install`, `symfony server:start`, `npm install`, `npm start` ;
- utilisation de `scripts/sync-env.mjs` pour assurer la cohérence des variables d’environnement.

### 4.4 Documentation technique et présentation

- rédaction d’une documentation succincte dans `PRESENTATION.md` et `PRESENTATION_SLIDES.md` ;
- mise en avant des points forts du projet : architecture API + SPA, entités métier, parcours utilisateur.
### 4.5 Tests fonctionnels Symfony

Mise en place d'une suite complète de tests fonctionnels pour assurer la qualité du code et la fiabilité de l'API :

- ajout des dépendances de test : `symfony/test-pack`, `phpunit/phpunit`, `symfony/browser-kit`, `symfony/dom-crawler` ;\n- création d'une classe de base `WebTestCase.php` fournissant des utilitaires pour les tests (méthodes HTTP, assertions, gestion de la base de données) ;
- rédaction de tests pour les principaux contrôleurs :
  - **ProductControllerTest** : listage, recherche, filtrage, affichage et création de produits (7 tests) ;\n  - **AuthControllerTest** : inscription, validation d'email, vérification de la longueur du mot de passe, connexion, gestion des doublons (8 tests) ;\n  - **BrandControllerTest** : listage et affichage des marques (3 tests) ;
  - **OrderControllerTest** : création et détails des commandes (3 tests) ;
- création d'une configuration PHPUnit avec `phpunit.xml.dist` et d'un fichier `.env.test` pour l'environnement de test ;
- rédaction d'une documentation complète dans `TESTS.md` expliquant comment exécuter et étendre les tests.
## 5. Analyse fonctionnelle détaillée

### 5.1 Catalogue et produits

Le catalogue couvre plusieurs types de produits de vape : e-liquides, kits, accessoires.
Chaque produit peut posséder des variantes et des images associées.
La recherche et les filtres possibles sont mentionnés dans le projet comme des axes d’amélioration.

### 5.2 Gestion du panier

Le panier est un composant central du frontend :
- `CartService` gère l’état local du panier avec `signal<CartLine[]>` et calcule automatiquement le nombre total d’articles (`count`) et le sous-total (`subtotal`) via `computed` ;
- les lignes de panier (`CartLine`) contiennent le produit, la quantité, le `variantId`, le `variantTitle` et le `unitPrice` ;
- la logique garantit que la quantité minimale est de `1`, et que la suppression est déclenchée automatiquement si la quantité devient `0` ou moins ;
- les lignes de panier sont persistées dans `localStorage` pour conserver le contenu après rechargement de la page ;
- les prix sont formatés en euros via le pipe `currency:'EUR':'symbol':'1.0-0'`.

Le composant `src/app/pages/cart/cart.html` affiche :
- un message « Votre panier est vide » si aucune ligne n’est présente ;
- une liste de lignes de panier avec nom, description, variante, prix unitaire et total par ligne ;
- un module de synthèse du panier `app-cart-summary` qui présente le total général et propose le passage au checkout.

Le style CSS du panier (fichier `cart.css`) est conçu pour offrir :
- une mise en page responsive avec une grille adaptative ;
- un panneau de panier clair et structuré (`cart-shell`) ;
- des boutons de quantité circulaires et centrés ;
- une apparence de ligne de panier lisible et accessible sur mobile.

### 5.3 Commandes et paiement

Le backend prend en charge la création des commandes (`Order`, `OrderLine`) et les commandes de magasin (`StoreOrder`, `StoreOrderItem`).
Cette architecture permet de différencier une commande utilisateur classique et des commandes internes de gestion de stock.

### 5.4 Gestion des utilisateurs

La classe `User` contient les informations de connexion et permet la gestion des profils clients.
Les adresses clients sont modélisées avec `CustomerAddress`, ce qui prépare le terrain pour un checkout réaliste.

### 5.5 Inventaire

Le suivi des mouvements de stock via `InventoryMovement` est un point fort du projet : il permet de tracer les entrées et sorties de marchandises.
Cela facilite la gestion du stock et la synchronisation entre les ventes et l’inventaire.

### 5.6 Architecture métier approfondie

Le modèle produit utilise l’héritage Doctrine `SINGLE_TABLE` avec une colonne de discrimination `discr`, ce qui permet de représenter des catégories produit différentes tout en partageant un schéma unique.

La classe `Product` gère des relations importantes :
- `ManyToOne` vers `Brand` ;
- `ManyToMany` vers `Category` ;
- `OneToMany` vers `ProductImage`, `ProductVariant`, `OrderLine`, `Cartline`, et `InventoryMovement`.

Cette architecture offre :
- une grande flexibilité pour ajouter de nouvelles typologies produit ;
- une gestion native des variantes et des images associées ;
- une traçabilité des commandes et du stock.

## 6. Outils et technologies utilisés

### 6.1 Backend
- PHP 8.4+
- Symfony 8
- API Platform
- Doctrine ORM
- MariaDB
- Docker Compose
- Composer

### 6.2 Frontend
- Angular 21
- TypeScript
- RxJS
- HTML / CSS
- Vitest (pour les tests unitaires, mentionné dans `README.md`)

### 6.3 Environnement de développement
- Visual Studio Code
- Symfony CLI
- Node.js / npm
- Docker

## 7. Difficultés rencontrées et solutions

### 7.1 Intégration API / frontend

La synchronisation entre l’API REST et la SPA nécessite une attention particulière sur les formats de données, les identifiants de variantes, et le calcul des totaux.
Solution : centraliser les services Angular pour consommer proprement les ressources exposées par API Platform.

### 7.2 Gestion des migrations

Le schéma évolue souvent pendant le développement. La gestion des migrations Doctrine est essentielle pour conserver la base de données à jour.
Solution : créer des migrations régulières et tester chaque modification de schéma.

### 7.3 Ergonomie du panier

Un panier efficace doit permettre de modifier les quantités et d’afficher le prix final immédiatement.
Solution : implémenter les actions d’augmentation, de diminution et de suppression avec un rendu visuel clair.

## 8. Améliorations possibles

### 8.1 Frontend
- ajouter une page de checkout complète avec paiement simulé ;
- intégrer un système d’authentification / inscription dans Angular ;
- ajouter des filtres de recherche et un système de tri dans le catalogue ;
- améliorer l’accessibilité et le responsive design.

### 8.2 Backend
- sécuriser les endpoints avec JWT ou OAuth ;
- ✅ **ajouter des tests fonctionnels Symfony** (réalisé — 21 tests fonctionnels couvrant ProductController, AuthController, BrandController et OrderController) ;
- créer des endpoints personnalisés pour la gestion du stock ;
- enrichir les ressources API Platform avec des sous-ressources et des opérations personnalisées ;
- ajouter des tests unitaires pour les services métier et les repositories.

### 8.3 Tests et qualité
- étendre la couverture de tests aux autres contrôleurs (`StorefrontController`, `AdminController`, `CustomerCommerceController`) ;
- ajouter des tests de performance et de charge ;
- intégrer SonarQube ou PHPStan pour analyser la qualité du code.

### 8.4 Exploitation et déploiement
- automatiser le déploiement avec CI/CD (exécuter les tests à chaque commit) ;
- préparer un build Docker complet pour le frontend et le backend ;
- ajouter un système de monitoring ou de logs centralisé.

## 9. Résultats obtenus

- une application e-commerce complète et fonctionnelle ;
- une architecture découplée et modulaire ;
- une suite de tests fonctionnels Symfony complète (21 tests couvrant les contrôleurs principaux) ;
- une documentation technique et une présentation opérationnelle ;
- une expérience concrète de développement fullstack avec test-driven development.

## 10. Portabilité et déploiement sur d'autres machines

Le projet est conçu pour être facilement portable sur d'autres PC. Voici les améliorations apportées :

### Configuration centralisée
- Fichier `.env` avec configuration par défaut pour le backend
- Fichier `.env.example` pour documenter les variables requises
- Fichier `.env.test` pour l'environnement de test
- Scripts de synchronisation d'environnement pour le frontend (`scripts/sync-env.mjs`)

### Docker Compose pour la base de données
La base de données MariaDB est orchestrée via Docker Compose (`compose.yaml`), ce qui garantit que n'importe quel PC avec Docker Desktop peut lancer le service sans installation manuelle de MySQL/MariaDB.

### Scripts d'installation automatisés
Deux scripts d'installation sont fournis :
- `setup.bat` pour Windows — Installe les dépendances, configure les fichiers `.env`, lance Docker et exécute les migrations
- `setup.sh` pour macOS/Linux — Même fonctionnalité que la version Windows

### Migrations Doctrine
7 migrations Doctrine sont présentes dans `vape-store-backend/migrations/`, permettant de recréer le schéma de base de données complet sur n'importe quelle machine.

### Documentation complète
- **[SETUP.md](SETUP.md)** — Guide détaillé d'installation manuelle, avec dépannage
- **[README.md](README.md)** — Vue d'ensemble du projet et accès rapide aux infos
- **[.env.example](vape-store-backend/.env.example)** — Template de configuration

### Prérequis clarifiés
Le projet ne nécessite que :
1. Docker Desktop (pour MariaDB)
2. PHP 8.4+ et Composer
3. Node.js 18+ et npm

Tous les prérequis sont vérifiés par les scripts d'installation.

## 11. Conclusion

Ce stage m’a permis de consolider mes compétences sur un projet réel en combinant backend Symfony/API Platform avec un frontend Angular riche.

J’ai appris à modéliser des entités métier, à organiser un projet fullstack, et à proposer des interfaces utilisateur pratiques. Le projet Vape Store constitue une base solide pour une application e-commerce professionnelle, évolutive et facilement maintenable.

De plus, j'ai mis en place une suite complète de tests fonctionnels Symfony et une documentation détaillée permettant à tout développeur de relancer le projet sur sa machine en quelques minutes grâce aux scripts d'installation automatisés et au guide SETUP.md.

Le projet est prêt pour être présenté, déployé ou étendu par d'autres développeurs.

---

> Rapport de stage finalisé — Mai 2026
> Projet complet avec documentation, tests et scripts de déploiement
