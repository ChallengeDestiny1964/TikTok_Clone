# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is **Shortzz**, a TikTok clone application consisting of:
- **Flutter mobile app** (`/Shortzz/`) - Cross-platform mobile client for iOS and Android
- **Laravel backend** (`/shortzz_backend/`) - RESTful API server and admin panel
- **MySQL database** (`shortzz_database.sql`) - Database schema and initial data

## Key Commands

### Flutter App (in `/Shortzz/` directory)

```bash
# Install dependencies
flutter pub get

# Run the app in debug mode
flutter run

# Build for release
flutter build apk --release  # Android
flutter build ios --release  # iOS

# Analyze code for issues
flutter analyze

# Run tests
flutter test

# Clean build artifacts
flutter clean
```

### Laravel Backend (in `/shortzz_backend/` directory)

```bash
# Install PHP dependencies
composer install

# Install Node dependencies for frontend assets
npm install

# Set up environment
cp .env.example .env
php artisan key:generate

# Run database migrations
php artisan migrate

# Seed database with initial data
php artisan db:seed

# Start development server
php artisan serve

# Build frontend assets
npm run dev     # Development
npm run prod    # Production

# Clear caches
php artisan cache:clear
php artisan config:clear
php artisan route:clear
php artisan view:clear
```

## Architecture Overview

### Flutter App Structure

The Flutter app follows a **GetX MVC architecture** with clear separation of concerns:

- **`lib/screen/`** - UI screens, each with its own controller
  - Each screen has a dedicated controller (e.g., `home_screen.dart` + `home_screen_controller.dart`)
  - Controllers handle business logic, state management, and API calls
  
- **`lib/model/`** - Data models for API responses and domain entities
  - Organized by feature (chat, livestream, post_story, user_model, etc.)
  
- **`lib/common/`** - Shared utilities and components
  - `controller/` - Base controllers and global state managers
  - `service/` - API services, navigation, network helpers
  - `widget/` - Reusable UI components
  - `manager/` - Singleton managers for ads, notifications, sessions, etc.

- **Key Features**:
  - **Live Streaming** with PK battles using Zego SDK
  - **Video/Reels** with filters using DeepAR
  - **Real-time Chat** using Firebase Firestore
  - **Stories** with 24-hour expiration
  - **Monetization** via coins, gifts, and subscriptions (RevenueCat)

### Backend Structure

Laravel 10 backend with traditional MVC pattern:

- **`app/Http/Controllers/`** - API endpoints and admin panel controllers
- **`app/Models/`** - Eloquent ORM models
- **`routes/`** - API (`api.php`) and web (`web.php`) routes
- **`resources/views/`** - Blade templates for admin panel
- **`public/`** - Public assets and entry point

### Key Integrations

- **Firebase** - Authentication, Firestore (chat), Cloud Messaging (push notifications)
- **Zego Express** - Live streaming and video calls
- **DeepAR** - AR filters and effects
- **Google AdMob** - Advertisement monetization
- **RevenueCat** - In-app purchases and subscriptions
- **Branch.io** - Deep linking and attribution
- **Giphy** - GIF integration
- **Sight Engine** - Content moderation

### Database Schema

Key tables:
- `tbl_users` - User profiles and settings
- `tbl_post` - Posts/Reels content
- `stories` - User stories (24-hour content)
- `tbl_comments`, `comment_replies` - Nested comments system
- `tbl_followers` - Social graph
- `tbl_sound` - Audio tracks for videos
- `tbl_coin_plan`, `tbl_gifts` - Monetization features
- `tbl_settings` - Global app configuration

## Development Notes

### Authentication Flow
1. Users authenticate via Firebase Auth (email/password, Google, Apple Sign-In)
2. Firebase token is exchanged for app JWT token via Laravel API
3. All API requests include JWT in Authorization header

### Real-time Features
- **Chat**: Direct Firebase Firestore integration in Flutter
- **Live Stream**: Zego SDK handles streaming, Laravel manages metadata
- **Notifications**: Firebase Cloud Messaging with Laravel triggering

### Content Upload Flow
1. Media compressed/processed on device (Flutter)
2. Uploaded to server storage (configured in Laravel - local/S3)
3. Metadata saved to database
4. CDN URLs returned to client

### Important Configuration Files
- Flutter: `lib/utilities/const_res.dart` - API endpoints, keys
- Laravel: `.env` - Database, storage, service credentials
- Firebase: `google-services.json` (Android), `GoogleService-Info.plist` (iOS)

## Common Development Tasks

### Adding a New API Endpoint
1. Create route in `shortzz_backend/routes/api.php`
2. Add controller method in appropriate controller
3. Create/update model if needed
4. Add service method in Flutter (`lib/common/service/api/`)
5. Update controller in Flutter to consume API

### Adding a New Screen
1. Create screen file in `lib/screen/[feature]/`
2. Create corresponding controller extending `BaseController`
3. Add route in navigation service
4. Implement GetX bindings if needed

### Modifying Database Schema
1. Create Laravel migration: `php artisan make:migration [name]`
2. Update corresponding Eloquent model
3. Update Flutter models to match new structure
4. Run migration: `php artisan migrate`

## Testing Approach

- Flutter: Unit tests in `test/` directory, run with `flutter test`
- Laravel: PHPUnit tests in `tests/`, run with `php artisan test`
- Manual testing recommended for live streaming and AR features

## Version History

Current version: 2.0 (Released June 2025)
- Major rewrite of both Flutter and Laravel codebases
- Added live streaming with PK battles
- Enhanced security and performance
- New features: Stories, user levels, content moderation

See `Shortzz/README.md` and `shortzz_backend/README.md` for detailed changelog.