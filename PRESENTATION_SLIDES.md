% Vape Store — Présentation

# Slide 1

## Vape Store

Application e‑commerce (API + SPA)

---

# Slide 2

## Stack technique

- Backend: PHP 8.4+, Symfony 8, API Platform, Doctrine
- Frontend: Angular 21, TypeScript

---

# Slide 3

## Architecture

- API REST centralisée (Symfony + API Platform)
- SPA Angular pour l'UI
- Base de données: MariaDB (Docker Compose)

---

# Slide 4

## Parcours utilisateur

1. Recherche et navigation catalogue
2. Ajout au panier
3. Modification des quantités (boutons + / -)
4. Checkout

---

# Slide 5

## Capture UI — Logo

![Logo](vape-store-frontend/public/images/logo-magasin-vape.webp)

---

# Slide 6

## Capture UI — Background

![Background](vape-store-frontend/public/images/vape-bg-rainbow.jpg)

---

# Slide 7

## Extrait: composant `cart` (HTML)

```html
<div class="qty">
  <button type="button" (click)="decrease(line.product.id, line.quantity, line.variantId)">-</button>
  <span>{{ line.quantity }}</span>
  <button type="button" (click)="increase(line.product.id, line.quantity, line.variantId)">+</button>
</div>
```

---

# Slide 8

## Extrait: style `cart.css` (centrage des signes)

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

---

# Slide 9

## Lancer localement

Backend:

```bash
cd vape-store-backend
docker compose -f compose.yaml up -d
composer install
symfony server:start --no-tls -d
```

Frontend:

```bash
cd vape-store-frontend
npm install
npm start
```

---

# Slide 10

## Points à mettre en avant

- Architecture découplée (API + SPA)
- Entités métier et migrations
- UX: panier réactif et gestion locale
- Extensibilité (API Platform + Doctrine)

---

% Fin de la présentation
