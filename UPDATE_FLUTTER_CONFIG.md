# Flutter App Configuration for Docker Backend

## Quick Setup

### 1. Find Your Computer's IP Address

Open Command Prompt and run:
```cmd
ipconfig
```

Look for "IPv4 Address" under your active network adapter (usually starts with 192.168.x.x or 10.x.x.x)

### 2. Update Flutter Configuration

Open the file: `Shortzz/lib/utilities/const_res.dart`

Replace the first lines with your IP address:

```dart
// Example: If your IP is 192.168.1.100
const String baseURL = 'http://192.168.1.100:8000/';
const String apiURL = '${baseURL}api/';
const String apiKey = 'retry123';
```

### 3. Firebase Configuration (Required)

#### Android Setup:
1. Get your `google-services.json` from Firebase Console
2. Place it in: `Shortzz/android/app/google-services.json`

#### iOS Setup:
1. Get your `GoogleService-Info.plist` from Firebase Console
2. Place it in: `Shortzz/ios/Runner/GoogleService-Info.plist`

### 4. Update Third-Party Service Keys (Optional)

In the same `const_res.dart` file, update these if you have them:

```dart
// RevenueCat (for in-app purchases)
String revenueCatAndroidApiKey = "your_actual_android_key_here";
String revenueCatAppleApiKey = "your_actual_ios_key_here";

// Branch.io (for deep linking)
String branchKey = "your_actual_branch_key_here";
```

### 5. Additional Services Configuration

If you're using these services, update in the admin panel (http://localhost:8000/login):

- **Zego** (Live Streaming): Add App ID and App Sign in Settings
- **DeepAR** (AR Filters): Add Android and iOS keys in Settings
- **Giphy** (GIFs): Add API key in Settings
- **AdMob** (Ads): Configure in Google AdMob console

## Running the Flutter App

### On Android Emulator:
```bash
cd Shortzz
flutter pub get
flutter run
```

The emulator can use `10.0.2.2:8000` as the base URL to connect to localhost.

### On Physical Android Device:
1. Enable Developer Mode and USB Debugging
2. Connect via USB cable
3. Ensure phone and computer are on same Wi-Fi network
4. Use your computer's IP address (found in step 1)
5. Run:
```bash
flutter run
```

### On iOS Simulator (Mac only):
```bash
cd Shortzz
flutter pub get
flutter run
```

The simulator can use your Mac's IP address or `localhost:8000`.

### On Physical iOS Device:
1. Requires Apple Developer account
2. Configure signing in Xcode
3. Use your computer's IP address
4. Device must be on same network

## Testing the Connection

After updating the configuration:

1. Run the Flutter app
2. Try to register/login
3. Check Docker logs if there are issues:
```bash
docker-compose logs -f laravel
```

## Common Issues and Solutions

### "Connection refused" or "Network error"
- ✅ Check Docker containers are running: `docker-compose ps`
- ✅ Verify IP address is correct
- ✅ Ensure Windows Firewall allows Docker
- ✅ Check phone and computer are on same network

### "API key invalid"
- ✅ Ensure `apiKey` in Flutter matches backend
- ✅ Default is: `retry123`

### Images/Videos not loading
- ✅ Check storage link: `docker exec shortzz_laravel php artisan storage:link`
- ✅ Verify base URL includes port: `http://192.168.x.x:8000/`

### Firebase errors
- ✅ Ensure Firebase files are in correct locations
- ✅ Backend needs `googleCredentials.json` in `shortzz_backend/`
- ✅ Check Firebase project is active

## Network Requirements

For the app to work properly:
- 📱 Mobile device and computer must be on same network
- 🔥 Port 8000 must be accessible (check Windows Firewall)
- 🌐 Internet connection needed for Firebase services
- 💾 At least 500MB free space on device

## Development Tips

1. **Hot Reload**: Use `r` in terminal while app is running
2. **Debug Mode**: Check console for API call logs
3. **Network Inspector**: Use Flutter DevTools to monitor API calls
4. **Clear Cache**: If issues persist, try:
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

## Production Build

When ready for production:

### Android APK:
```bash
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

### Android App Bundle:
```bash
flutter build appbundle --release
```
Output: `build/app/outputs/bundle/release/app-release.aab`

### iOS (Mac required):
```bash
flutter build ios --release
```
Then archive and upload via Xcode.

Remember to update the `baseURL` to your production server URL before building!