# Guide de démarrage — Vape Store

## Prérequis

Avant de commencer, assurez-vous que vous avez installé :

- **Docker Desktop** — Pour exécuter la base de données MariaDB
  - [Installer Docker Desktop](https://www.docker.com/products/docker-desktop)
  
- **PHP 8.4+** avec Composer
  - [Installer PHP](https://www.php.net/downloads)
  - [Installer Composer](https://getcomposer.org/download/)
  
- **Node.js 18+** avec npm
  - [Installer Node.js](https://nodejs.org/)
  
- **Symfony CLI** (optionnel mais recommandé)
  - [Installer Symfony CLI](https://symfony.com/download)

## Installation rapide

### Option 1 : Script d'installation automatique

**Sur Windows :**
```bash
setup.bat
```

**Sur macOS/Linux :**
```bash
chmod +x setup.sh
./setup.sh
```

### Option 2 : Installation manuelle

#### 1. Cloner le repository
```bash
git clone <repository-url>
cd ProjectVapeStore
```

#### 2. Configuration du backend

```bash
cd vape-store-backend

# Installer les dépendances PHP
composer install

# Créer le fichier .env.local (copie de .env)
cp .env .env.local

# Générer APP_SECRET (optionnel si non défini)
php -r 'echo "APP_SECRET=" . bin2hex(random_bytes(16)) . PHP_EOL;'
# Puis copier la valeur dans .env.local
```

#### 3. Démarrer la base de données

```bash
# Depuis le répertoire vape-store-backend
docker compose up -d

# Attendre ~10 secondes que MariaDB démarre
```

#### 4. Exécuter les migrations

```bash
php bin/console doctrine:migrations:migrate --no-interaction
```

#### 5. Démarrer le serveur Symfony

```bash
symfony serve --no-tls -d
# Ou
php -S localhost:8000 -t public
```

Le backend est maintenant accessible sur `http://localhost:8000`

#### 6. Configuration du frontend

Ouvrir un **nouveau terminal** et naviguer vers le frontend :

```bash
cd vape-store-frontend

# Installer les dépendances Node
npm install

# Créer le fichier .env (optionnel)
echo "API_URL=http://localhost:8000/api" > .env
```

#### 7. Démarrer le serveur Angular

```bash
npm start
```

Le frontend est maintenant accessible sur `http://localhost:4200`

## Accès à l'application

- **Frontend** : http://localhost:4200
- **Backend API** : http://localhost:8000/api
- **Base de données** : MariaDB sur localhost:3307
  - Utilisateur : `app`
  - Mot de passe : `app`
  - Base de données : `vape`

## Arrêter l'application

### Arrêter le serveur Symfony
```bash
symfony server:stop
```

### Arrêter les conteneurs Docker
```bash
cd vape-store-backend
docker compose down
```

### Arrêter le serveur Angular
Appuyer sur `Ctrl+C` dans le terminal

## Exécuter les tests

### Tests fonctionnels Symfony
```bash
cd vape-store-backend
./bin/phpunit
```

### Tests unitaires Angular
```bash
cd vape-store-frontend
npm test
```

## Variables d'environnement importantes

### Backend (.env.local)

| Variable | Description | Exemple |
|----------|-------------|---------|
| `APP_ENV` | Environnement (dev/test/prod) | `dev` |
| `APP_SECRET` | Clé secrète pour Symfony | Généré automatiquement |
| `DATABASE_URL` | URL de connexion à la base | `mysql://app:app@127.0.0.1:3307/vape` |
| `CORS_ALLOW_ORIGIN` | Origine CORS autorisée | `^https?://(localhost\|127\.0\.0\.1)` |

### Frontend (.env)

| Variable | Description | Exemple |
|----------|-------------|---------|
| `API_URL` | URL de l'API backend (dev) | `http://localhost:8000/api` |
| `API_URL_PROD` | URL de l'API backend (prod) | `https://api.example.com/api` |

## Dépannage

### "Database connection refused"
1. Vérifier que Docker Desktop est lancé
2. Vérifier que les conteneurs sont en cours d'exécution : `docker ps`
3. Vérifier les logs : `docker compose logs database`
4. Redémarrer les conteneurs : `docker compose restart`

### "PORT 8000 already in use"
Utiliser un autre port :
```bash
symfony serve -p 8001
```

### "Migrations failed"
```bash
# Vérifier l'état des migrations
php bin/console doctrine:migrations:status

# Rollback une migration si nécessaire
php bin/console doctrine:migrations:execute --down Version20260519122000

# Ré-exécuter les migrations
php bin/console doctrine:migrations:migrate
```

### "CORS error"
Vérifier que `CORS_ALLOW_ORIGIN` dans `.env.local` corresponds à l'URL du frontend.

### "npm: command not found"
Assurez-vous que Node.js est installé et ajouté au PATH système.

## Documentation complète

- [Rapport de stage](./RAPPORT_DE_STAGE.md) — Description détaillée du projet
- [Guide des tests](./vape-store-backend/TESTS.md) — Tests fonctionnels Symfony
- [README Frontend](./vape-store-frontend/README.md) — Documentation Angular
- [Configuration Symfony](./vape-store-backend/config/) — Fichiers de configuration

## Support

Pour toute question ou problème, consulter :
- [Documentation Symfony](https://symfony.com/doc)
- [Documentation Angular](https://angular.io/docs)
- [Documentation Docker Compose](https://docs.docker.com/compose/)
