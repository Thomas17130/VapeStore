#!/bin/bash
# setup.sh - Script d'installation automatique du projet Vape Store

set -e

echo "================================"
echo "Installation du projet Vape Store"
echo "================================"
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check prerequisites
echo -e "${BLUE}Vérification des prérequis...${NC}"

if ! command -v docker &> /dev/null; then
    echo -e "${RED}❌ Docker n'est pas installé. Veuillez installer Docker Desktop.${NC}"
    exit 1
fi

if ! command -v node &> /dev/null; then
    echo -e "${RED}❌ Node.js n'est pas installé. Veuillez installer Node.js 18+.${NC}"
    exit 1
fi

if ! command -v composer &> /dev/null; then
    echo -e "${RED}❌ Composer n'est pas installé. Veuillez installer Composer.${NC}"
    exit 1
fi

echo -e "${GREEN}✓ Tous les prérequis sont installés${NC}"
echo ""

# Backend setup
echo -e "${BLUE}Configuration du backend...${NC}"
cd vape-store-backend

# Install PHP dependencies
echo "Installation des dépendances PHP..."
composer install

# Setup .env if not exists
if [ ! -f .env.local ]; then
    echo "Création du fichier .env.local..."
    cp .env .env.local
    # Generate APP_SECRET
    APP_SECRET=$(php -r 'echo bin2hex(random_bytes(16));')
    sed -i "s/APP_SECRET=/APP_SECRET=$APP_SECRET/" .env.local
fi

# Start Docker containers
echo "Démarrage des conteneurs Docker..."
docker compose up -d

# Wait for database to be ready
echo "Attente de la base de données..."
sleep 10

# Run migrations
echo "Exécution des migrations..."
php bin/console doctrine:migrations:migrate --no-interaction

echo -e "${GREEN}✓ Backend configuré et démarré${NC}"
echo ""

# Frontend setup
echo -e "${BLUE}Configuration du frontend...${NC}"
cd ../vape-store-frontend

# Install Node dependencies
echo "Installation des dépendances Node..."
npm install

# Create .env if not exists
if [ ! -f .env ]; then
    echo "API_URL=http://localhost:8000/api" > .env
fi

echo -e "${GREEN}✓ Frontend configuré${NC}"
echo ""

echo -e "${GREEN}================================${NC}"
echo -e "${GREEN}✓ Installation complète !${NC}"
echo -e "${GREEN}================================${NC}"
echo ""
echo "Prochaines étapes :"
echo ""
echo "1. Démarrer le backend :"
echo "   cd vape-store-backend"
echo "   symfony serve --no-tls -d"
echo ""
echo "2. Démarrer le frontend (dans un nouveau terminal) :"
echo "   cd vape-store-frontend"
echo "   npm start"
echo ""
echo "3. Accéder à l'application :"
echo "   Frontend: http://localhost:4200"
echo "   Backend API: http://localhost:8000/api"
echo ""
