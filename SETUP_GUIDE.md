# Virtual Try-On Application - Setup Guide

## Prerequisites

- Flutter SDK (version 3.13.0 or higher)
- Dart SDK (version 3.1.0 or higher)
- Android Studio or Xcode (for emulator/simulator)
- Firebase account
- Google Play Console account (for Android deployment)
- Apple Developer account (for iOS deployment)

## Project Setup

### 1. Install Dependencies

```bash
flutter pub get
```

### 2. Firebase Setup

#### 2.1 Create Firebase Project
1. Go to [Firebase Console](https://console.firebase.google.com)
2. Create a new project named "virtual-try-on"
3. Enable Google Analytics

#### 2.2 Configure Firebase for Flutter
```bash
flutter pub global activate flutterfire_cli
flutterfire configure
```

This will:
- Register iOS and Android apps
- Download `GoogleService-Info.plist` for iOS
- Download `google-services.json` for Android
- Update `lib/firebase_options.dart`

#### 2.3 Enable Firebase Services
In Firebase Console:
1. **Authentication**: Enable Email/Password, Google Sign-In, Apple Sign-In
2. **Firestore**: Create database (production mode, US region)
3. **Storage**: Create bucket for images
4. **Analytics**: Enable (automatic)
5. **Crashlytics**: Enable (automatic)
6. **Cloud Messaging**: Enable for push notifications

#### 2.4 Create Firestore Security Rules
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth.uid == userId;
    }
    
    match /try_on_history/{document=**} {
      allow read, write: if request.auth.uid == resource.data.userId;
      allow create: if request.auth.uid == request.resource.data.userId;
    }
  }
}
```

#### 2.5 Create Storage Security Rules
```
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /profile_images/{userId}/{document=**} {
      allow read, write: if request.auth.uid == userId;
    }
    
    match /try_on_images/{userId}/{document=**} {
      allow read, write: if request.auth.uid == userId;
    }
  }
}
```

### 3. Generate Flutter Launcher Icons

```bash
flutter pub get
flutter pub run flutter_launcher_icons:main
```

### 4. Run the Application

#### Development Mode
```bash
flutter run
```

#### Release Mode
```bash
flutter run --release
```

## Android Deployment

### 1. Create Keystore
```bash
keytool -genkey -v -keystore android/app/upload-keystore.jks \
  -keyalg RSA -keysize 2048 -validity 10950 \
  -alias upload
```

### 2. Configure Key Properties
Create `android/key.properties`:
```
storePassword=<your_store_password>
keyPassword=<your_key_password>
keyAlias=upload
storeFile=upload-keystore.jks
```

### 3. Build APK
```bash
flutter build apk --release
```

### 4. Build App Bundle (for Play Store)
```bash
flutter build appbundle --release
```

### 5. Upload to Google Play Console
1. Go to [Google Play Console](https://play.google.com/console)
2. Create new application: "Virtual Try-On"
3. Go to Release → Production
4. Upload the AAB file
5. Fill in store listing with screenshots and description
6. Submit for review

## iOS Deployment

### 1. Update iOS Configuration
Edit `ios/Runner/Info.plist`:
```xml
<key>CFBundleDisplayName</key>
<string>Virtual Try-On</string>

<key>NSCameraUsageDescription</key>
<string>We need camera access to capture your photos for virtual try-ons</string>

<key>NSPhotoLibraryUsageDescription</key>
<string>We need access to your photos for virtual try-ons</string>

<key>NSPhotoLibraryAddUsageDescription</key>
<string>We need to save try-on results to your photos</string>
```

### 2. Update Bundle Identifier
```bash
cd ios
open Runner.xcworkspace
```
- Select Runner in Xcode
- Update Bundle Identifier to `com.virtualtry.on`
- Update Team ID with your Apple Developer account

### 3. Build for Testing
```bash
flutter build ios --release
```

### 4. Deploy to App Store
1. Open `ios/Runner.xcworkspace` in Xcode
2. Select Runner → iOS Device
3. Product → Archive
4. Organizer window opens
5. Click "Distribute App"
6. Select "App Store Connect"
7. Follow the submission process

## Environment Configuration

### Development Environment (.env)
```
API_URL=https://api-dev.virtualtry-on.com
ENVIRONMENT=development
LOG_LEVEL=debug
```

### Production Environment (.env.prod)
```
API_URL=https://api.virtualtry-on.com
ENVIRONMENT=production
LOG_LEVEL=info
```

## Running Tests

### Unit Tests
```bash
flutter test
```

### Integration Tests
```bash
flutter test integration_test/
```

### Coverage
```bash
flutter test --coverage
```

## Building for Different Configurations

### Profile Build (for performance testing)
```bash
flutter run --profile
```

### Debug Build
```bash
flutter run --debug
```

## Troubleshooting

### Build Issues
- Clean: `flutter clean`
- Get dependencies: `flutter pub get`
- Upgrade: `flutter upgrade`

### iOS CocoaPods Issues
```bash
cd ios
rm -rf Pods
rm Podfile.lock
pod install --repo-update
cd ..
```

### Android Gradle Issues
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
```

### Firebase Issues
- Re-run: `flutterfire configure`
- Check Firebase Console for proper configuration
- Ensure GoogleService-Info.plist and google-services.json are in correct locations

## Performance Optimization

### Code Optimization
- Enable code shrinking in release builds
- Use const constructors
- Implement lazy loading
- Optimize image sizes

### App Size Optimization
```bash
flutter build apk --split-per-abi
flutter build appbundle --release
```

### Memory Optimization
- Use image caching
- Implement pagination for lists
- Dispose controllers and streams

## Monitoring

### Firebase Crashlytics
- View crashes in Firebase Console
- Set up email alerts for critical crashes

### Firebase Analytics
- Track user events
- Monitor user funnel
- Analyze retention rates

## Security Checklist

- [ ] Enable Firebase Authentication
- [ ] Configure Firestore security rules
- [ ] Configure Storage security rules
- [ ] Use HTTPS for all API calls
- [ ] Implement certificate pinning
- [ ] Encrypt sensitive data
- [ ] Implement rate limiting
- [ ] Add input validation
- [ ] Enable Firebase App Check

## Versioning Strategy

- Major.Minor.Patch (e.g., 1.0.0)
- Update in `pubspec.yaml`
- Create Git tags for each release
- Maintain CHANGELOG.md

## Continuous Integration

### GitHub Actions Example
```yaml
name: Build and Test
on: [push, pull_request]
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: subosito/flutter-action@v2
      - run: flutter pub get
      - run: flutter test
      - run: flutter build apk --release
```

## Post-Deployment

1. Monitor crash logs in Firebase Crashlytics
2. Check user analytics
3. Monitor API performance
4. Gather user feedback
5. Plan next feature releases

---

For more information, visit:
- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Google Play Console Help](https://support.google.com/googleplay/android-developer)
- [App Store Connect Help](https://help.apple.com/app-store-connect)
