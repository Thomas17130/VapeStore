# Présentation du projet — Vape Store

## Résumé
Vape Store est une application e‑commerce pour la vente de cigarettes électroniques, e‑liquides, kits et accessoires. Le projet est composé d'un backend Symfony/API Platform et d'un frontend Angular.

## Structure du projet
- `vape-store-backend/` : API REST (Symfony 8 + API Platform), gestion des entités (Product, Eliquid, Order, User, etc.), migrations Doctrine.
- `vape-store-frontend/` : SPA Angular (v21), interface utilisateur (catalogue, panier, checkout, espace vendeur).

## Stack technique
- Backend : PHP 8.4+, Symfony 8, API Platform, Doctrine ORM, MariaDB
- Frontend : Angular 21, TypeScript, RxJS
- Dev : Docker (compose), NPM, Composer

## Dépendances clés
- Backend: voir `vape-store-backend/composer.json` (Symfony, API Platform, Doctrine)
- Frontend: voir `vape-store-frontend/package.json` (Angular 21, TypeScript)

## Comment lancer le projet (local)
1. Backend (base de données MariaDB via Docker) :

```bash
cd vape-store-backend
# lance le service de base de données (le projet expose un volume database_data)
docker compose -f compose.yaml up -d
# puis installez les dépendances PHP et démarrez le serveur Symfony si nécessaire
composer install
symfony server:start --no-tls -d
```

2. Frontend :

```bash
cd vape-store-frontend
npm install
npm start
# ouvre http://localhost:4200/
```

Remarque: les versions et variables d'environnement sont définies dans les fichiers `compose.yaml` et `scripts/sync-env.mjs`.

## Principales entités et fonctionnalités
- Produits (`Product`, `Eliquid`, `ProductVariant`, `ProductImage`)
- Catalogue avec recherche et filtres
- Panier côté client (`CartService`), gestion des quantités, suppression
- Commandes et lignes de commande (`Order`, `OrderLine`, `StoreOrder`)
- Gestion des utilisateurs (`User`) et adresses (`CustomerAddress`)
- Inventaire et mouvements (`InventoryMovement`)

## Migrations
Les migrations sont dans `vape-store-backend/migrations/` — elles montrent l'évolution du schéma de données.

## Scripts utiles
- Frontend: `npm start` (serveur dev), `npm run build` (build prod)
- Backend: `composer install`, `symfony console doctrine:migrations:migrate`

## Démonstration et tests rapides
1. Démarrer la base : `docker compose -f vape-store-backend/compose.yaml up -d`
2. Lancer le backend et le frontend comme indiqué
3. Ouvrir `http://localhost:4200/cart` pour tester le panier (boutons + / - centrés)

## Fichiers utiles à consulter
- [vape-store-backend/composer.json](vape-store-backend/composer.json)
- [vape-store-backend/compose.yaml](vape-store-backend/compose.yaml)
- [vape-store-frontend/package.json](vape-store-frontend/package.json)
- [vape-store-frontend/README.md](vape-store-frontend/README.md)
- `src/Entity/` et `src/Repository/` du backend pour la logique métier
- `src/app/pages/cart/` du frontend pour le composant panier

## Captures / UI
Les images et captures d'écran se trouvent dans `vape-store-frontend/public/images/`.

## Notes pour la présentation
- Mettre en avant l'architecture découplée (API + SPA)
- Insister sur les entités métiers (produit, stock, commande)
- Démontrer le parcours utilisateur : catalogue → panier → checkout
- Montrer les migrations et la facilité d'évolution du schéma

---
*Généré automatiquement à partir du code du dépôt.*

## Extraits de code utiles

### Composant panier (HTML)
```html
<div class="line-actions">
	<div class="qty">
		<button type="button" (click)="decrease(line.product.id, line.quantity, line.variantId)">-</button>
		<span>{{ line.quantity }}</span>
		<button type="button" (click)="increase(line.product.id, line.quantity, line.variantId)">+</button>
	</div>

	<strong>{{ line.unitPrice * line.quantity | currency:'EUR':'symbol':'1.0-0' }}</strong>
	<button type="button" class="remove" (click)="remove(line.product.id, line.variantId)">Remove</button>
</div>
```

### Style CSS (extrait) — centrage des signes `+` / `-`
```css
.qty button {
	width: 1.8rem;
	height: 1.8rem;
	border-radius: 999px;
	border: 1px solid var(--line);
	background: rgba(0, 0, 0, 0.24);
	display: inline-flex;
	align-items: center;
	justify-content: center;
	padding: 0;
	line-height: 1;
}
```

## Diapositives
- Fichier de diapositives créé: `PRESENTATION_SLIDES.md`
- Contient un jeu de diapositives prêt à être utilisé en export ou copié dans un présentateur Markdown (Reveal.js, etc.)

## Captures incluses
- `vape-store-frontend/public/images/logo-magasin-vape.webp`
- `vape-store-frontend/public/images/vape-bg-rainbow.jpg`

---
*Mises à jour: extraits de code et fichier de diapositives ajoutés.*
