# Docker Setup Guide for Shortzz TikTok Clone

## Prerequisites

1. **Docker Desktop for Windows** installed and running
2. **WSL2** enabled (Docker Desktop will guide you through this)
3. At least **4GB RAM** allocated to Docker
4. **10GB free disk space**

## Quick Start

### Step 1: Prepare Environment File

1. Navigate to the `shortzz_backend` folder
2. Copy the Docker environment file:
```bash
copy .env.docker .env
```

### Step 2: Start Docker Containers

Open PowerShell or Command Prompt as Administrator and run:

```bash
# Navigate to the project root directory
cd K:\Downloads\Scripts\TikTokClone

# Build and start all containers
docker-compose up -d --build
```

This will start:
- MySQL database (port 3306)
- Laravel backend (port 8000)
- phpMyAdmin (port 8080)
- Redis cache (port 6379)
- Mailhog email testing (port 8025)

### Step 3: Initial Setup (First Time Only)

Wait for containers to fully start (about 2-3 minutes), then run:

```bash
# Generate Laravel application key
docker exec shortzz_laravel php artisan key:generate

# Run database migrations
docker exec shortzz_laravel php artisan migrate

# Create storage symlink
docker exec shortzz_laravel php artisan storage:link

# Set permissions
docker exec shortzz_laravel chmod -R 777 storage bootstrap/cache
```

## Accessing the Application

### Web Services
- **Laravel Backend**: http://localhost:8000
- **Admin Panel**: http://localhost:8000/login
  - Default username: `admin`
  - Default password: `admin123`
- **phpMyAdmin**: http://localhost:8080
  - Username: `shortzz_user`
  - Password: `shortzz_password`
- **Mailhog (Email Testing)**: http://localhost:8025
- **API Endpoints**: http://localhost:8000/api/

### Database Access
- Host: `localhost`
- Port: `3306`
- Database: `shortzz_db`
- Username: `shortzz_user`
- Password: `shortzz_password`

## Flutter App Configuration

### Step 1: Find Your Windows IP Address

Open Command Prompt and run:
```bash
ipconfig
```
Look for your IPv4 address (e.g., 192.168.1.100)

### Step 2: Update Flutter Configuration

Edit `Shortzz/lib/utilities/const_res.dart`:

```dart
// Replace 'your_base_url' with your Windows IP
const String baseURL = 'http://192.168.1.100:8000/';  // Use your actual IP
const String apiURL = '${baseURL}api/';
const String apiKey = 'retry123';
```

### Step 3: Configure Firebase

1. Place your `google-services.json` in `Shortzz/android/app/`
2. Place your `GoogleService-Info.plist` in `Shortzz/ios/Runner/`
3. Update Firebase configuration in the backend:
   - Ensure `googleCredentials.json` exists in `shortzz_backend/`

### Step 4: Run Flutter App

```bash
cd Shortzz
flutter pub get
flutter run
```

For physical devices, ensure your phone and computer are on the same network.

## Docker Commands Reference

### Start containers
```bash
docker-compose up -d
```

### Stop containers
```bash
docker-compose down
```

### View logs
```bash
# All containers
docker-compose logs -f

# Specific container
docker-compose logs -f laravel
docker-compose logs -f mysql
```

### Execute commands in Laravel container
```bash
# Run artisan commands
docker exec shortzz_laravel php artisan [command]

# Run composer
docker exec shortzz_laravel composer [command]

# Access bash shell
docker exec -it shortzz_laravel bash
```

### Reset everything
```bash
# Stop and remove all containers, volumes
docker-compose down -v

# Rebuild from scratch
docker-compose up -d --build
```

## Troubleshooting

### Issue: "Cannot connect to database"
**Solution**: Wait 2-3 minutes for MySQL to fully initialize, then restart Laravel container:
```bash
docker-compose restart laravel
```

### Issue: "Permission denied" errors
**Solution**: Fix permissions:
```bash
docker exec shortzz_laravel chmod -R 777 storage bootstrap/cache
```

### Issue: "SQLSTATE[HY000] [2002] Connection refused"
**Solution**: Ensure MySQL container is running:
```bash
docker-compose ps
docker-compose restart mysql
```

### Issue: Flutter app cannot connect to backend
**Solution**: 
1. Check Windows Firewall - allow Docker Desktop
2. Use your actual Windows IP address, not `localhost`
3. Ensure containers are running: `docker-compose ps`

### Issue: Storage images/videos not showing
**Solution**: Create storage link:
```bash
docker exec shortzz_laravel php artisan storage:link
```

## File Upload Configuration

The system is configured to handle:
- Maximum file size: 100MB
- Supported formats: Images (jpg, png, gif), Videos (mp4, mov, avi)
- Upload directory: `shortzz_backend/storage/app/public/uploads/`

## Production Deployment Notes

For production deployment:

1. Update `.env` file with production values:
   - Set `APP_ENV=production`
   - Set `APP_DEBUG=false`
   - Use strong database passwords
   - Configure real email service (not Mailhog)

2. Use HTTPS:
   - Update `APP_URL` to use `https://`
   - Configure SSL certificates in Nginx

3. Optimize Laravel:
```bash
docker exec shortzz_laravel php artisan config:cache
docker exec shortzz_laravel php artisan route:cache
docker exec shortzz_laravel php artisan view:cache
```

## Backup and Restore

### Backup Database
```bash
docker exec shortzz_mysql mysqldump -u root -proot_password shortzz_db > backup.sql
```

### Restore Database
```bash
docker exec -i shortzz_mysql mysql -u root -proot_password shortzz_db < backup.sql
```

## Support

If you encounter issues:
1. Check container logs: `docker-compose logs -f`
2. Ensure all prerequisites are met
3. Restart Docker Desktop
4. Check the documentation files in the project

## Security Notes

⚠️ **Important**: The default passwords in this setup are for development only. 
Before deploying to production:
- Change all default passwords
- Use environment-specific `.env` files
- Enable HTTPS
- Configure proper firewall rules
- Remove phpMyAdmin and Mailhog containers