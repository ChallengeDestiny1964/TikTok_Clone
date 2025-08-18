@echo off
echo ========================================
echo Shortzz TikTok Clone - Docker Setup
echo ========================================
echo.

REM Check if Docker is running
docker version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Docker is not running!
    echo Please start Docker Desktop and try again.
    pause
    exit /b 1
)

echo [1/5] Preparing environment file...
cd shortzz_backend
if not exist .env (
    copy .env.docker .env
    echo Environment file created.
) else (
    echo Environment file already exists.
)
cd ..

echo.
echo [2/5] Building and starting Docker containers...
echo This may take 5-10 minutes on first run...
docker-compose up -d --build

echo.
echo [3/5] Waiting for MySQL to initialize (30 seconds)...
timeout /t 30 /nobreak >nul

echo.
echo [4/5] Running Laravel setup...
docker exec shortzz_laravel php artisan key:generate
docker exec shortzz_laravel php artisan migrate --force
docker exec shortzz_laravel php artisan storage:link
docker exec shortzz_laravel chmod -R 777 storage bootstrap/cache

echo.
echo [5/5] Verifying services...
docker-compose ps

echo.
echo ========================================
echo Setup Complete!
echo ========================================
echo.
echo Services are available at:
echo - Laravel Backend: http://localhost:8000
echo - Admin Panel: http://localhost:8000/login (admin/admin123)
echo - phpMyAdmin: http://localhost:8080
echo - Mailhog: http://localhost:8025
echo.
echo To stop containers: docker-compose down
echo To view logs: docker-compose logs -f
echo.
pause