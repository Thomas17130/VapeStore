@echo off
REM setup.bat - Script d'installation automatique du projet Vape Store (Windows)

setlocal enabledelayedexpansion

echo ================================
echo Installation du projet Vape Store
echo ================================
echo.

REM Check Docker
docker --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Docker n'est pas installe. Veuillez installer Docker Desktop.
    exit /b 1
)

REM Check Node
node --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Node.js n'est pas installe. Veuillez installer Node.js 18+.
    exit /b 1
)

REM Check Composer
composer --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Composer n'est pas installe. Veuillez installer Composer.
    exit /b 1
)

echo OK: Tous les prerequisites sont installes
echo.

REM Backend setup
echo Configuration du backend...
cd vape-store-backend

REM Install PHP dependencies
echo Installation des dependances PHP...
call composer install

REM Setup .env.local if not exists
if not exist .env.local (
    echo Creation du fichier .env.local...
    copy .env .env.local
)

REM Start Docker containers
echo Demarrage des conteneurs Docker...
docker compose up -d

REM Wait for database
echo Attente de la base de donnees...
timeout /t 10 /nobreak

REM Run migrations
echo Execution des migrations...
php bin/console doctrine:migrations:migrate --no-interaction

echo Backend configure et demarré
echo.

REM Frontend setup
echo Configuration du frontend...
cd ..\vape-store-frontend

REM Install Node dependencies
echo Installation des dependances Node...
call npm install

REM Create .env if not exists
if not exist .env (
    echo API_URL=http://localhost:8000/api > .env
)

echo Frontend configure
echo.

echo ================================
echo OK: Installation complete !
echo ================================
echo.
echo Prochaines etapes :
echo.
echo 1. Demarrer le backend :
echo    cd vape-store-backend
echo    symfony serve --no-tls -d
echo.
echo 2. Demarrer le frontend (dans un nouveau terminal) :
echo    cd vape-store-frontend
echo    npm start
echo.
echo 3. Acceder a l'application :
echo    Frontend: http://localhost:4200
echo    Backend API: http://localhost:8000/api
echo.
