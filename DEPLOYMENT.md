# Virtual Try-On - Deployment Guide

## Pre-Deployment Checklist

### Code Quality
- [ ] All tests passing (`flutter test`)
- [ ] No linting errors (`flutter analyze`)
- [ ] Code coverage > 80%
- [ ] Documentation complete

### Security
- [ ] API keys removed from code
- [ ] Firebase security rules configured
- [ ] HTTPS enabled for all endpoints
- [ ] Sensitive data encrypted

### Performance
- [ ] App bundle size optimized
- [ ] Images compressed
- [ ] Unnecessary dependencies removed
- [ ] Build time acceptable

### Analytics & Monitoring
- [ ] Firebase Analytics configured
- [ ] Crashlytics enabled
- [ ] Custom events tracked
- [ ] Alerts configured

## Android Deployment

### 1. Prepare Release Build

```bash
# Update version in pubspec.yaml
version: 1.0.0+1

# Build signed APK
flutter build apk --release

# Build App Bundle (recommended for Play Store)
flutter build appbundle --release
```

### 2. Create Keystore (One-time)

```bash
keytool -genkey -v -keystore ~/key.jks \
  -keyalg RSA -keysize 2048 -validity 10950 \
  -alias virtualtry

# Copy keystore to project
cp ~/key.jks android/app/upload-keystore.jks

# Create key.properties
cat > android/key.properties << EOF
storePassword=<your_password>
keyPassword=<your_key_password>
keyAlias=virtualtry
storeFile=upload-keystore.jks
EOF
```

### 3. Update build.gradle

Ensure `android/app/build.gradle` includes:

```gradle
android {
    signingConfigs {
        release {
            keyAlias keystoreProperties['keyAlias']
            keyPassword keystoreProperties['keyPassword']
            storeFile file(keystoreProperties['storeFile'])
            storePassword keystoreProperties['storePassword']
        }
    }

    buildTypes {
        release {
            signingConfig signingConfigs.release
            minifyEnabled true
            proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro'
        }
    }
}
```

### 4. Upload to Google Play Console

1. Visit [Google Play Console](https://play.google.com/console)
2. Create new app: "Virtual Try-On"
3. Fill in app details:
   - Category: Shopping
   - Content rating questionnaire
   - Privacy policy
   - Target audience

4. Add app listing:
   - App title: "Virtual Try-On"
   - Short description (80 chars max)
   - Full description (4000 chars max)
   - Screenshots (min. 2)
   - Feature graphic (1024x500)
   - Icon (512x512)
   - Promotional graphics

5. Upload App Bundle:
   - Go to Release → Production
   - Upload AAB file (build/app/outputs/bundle/release/)

6. Create release notes:
   - What's new in this version
   - Bug fixes and improvements

7. Submit for review:
   - Review store listing
   - Accept agreements
   - Submit for review

### 5. Post-Deployment

```bash
# Monitor crash logs
# Go to Play Console → Crashes & ANRs

# Check user feedback
# Go to Play Console → Ratings & reviews

# Monitor analytics
# Check Firebase Console → Analytics
```

## iOS Deployment

### 1. Prepare for Release

```bash
# Update version in pubspec.yaml
version: 1.0.0+1

# Update build number in iOS project
# ios/Runner.xcodeproj/project.pbxproj
# Or via Xcode: Runner → General → Version/Build

# Build for iOS
flutter build ios --release
```

### 2. Configure Signing

In Xcode (ios/Runner.xcworkspace):

1. Select Runner project
2. Select Runner target
3. Go to Signing & Capabilities tab
4. Select your Apple Developer team
5. Update Bundle Identifier: `com.virtualtry.on`
6. Configure provisioning profiles

### 3. Create Archive

```bash
# Open Xcode workspace
open ios/Runner.xcworkspace

# Archive the app
# Product → Archive

# Or use command line
cd ios
xcodebuild -workspace Runner.xcworkspace \
  -scheme Runner \
  -archivePath build/Runner.xcarchive \
  archive
```

### 4. Upload to App Store

1. In Xcode Organizer (after archive):
   - Select latest archive
   - Click "Distribute App"
   - Select "App Store Connect"
   - Select "Upload" (not export)
   - Sign with Apple ID

2. In App Store Connect:
   - Go to Apps → Virtual Try-On
   - Version or Platform
   - Add release notes
   - Fill in app information:
     - Keywords
     - Support URL
     - Marketing URL
     - Privacy Policy URL

3. Add app materials:
   - App icon
   - Screenshots (min. 2 required per device)
   - Preview video (optional)

4. Review app information:
   - Category
   - Content rating
   - Age restrictions
   - Export compliance

5. Submit for Review:
   - Review all settings
   - Accept agreements
   - Submit for review

### 5. Post-Deployment

- Monitor TestFlight feedback
- Check crash logs in Xcode
- Monitor App Store reviews
- Track downloads and engagement

## Firebase Setup for Production

### 1. Create Production Firebase Project

```bash
# Create project in Firebase Console
# Name: virtual-try-on-prod
# Enable Google Analytics

# Install Firebase CLI
npm install -g firebase-tools

# Login
firebase login

# Initialize
firebase init
```

### 2. Configure Firestore

Create database with production security rules:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection
    match /users/{userId} {
      allow read, write: if request.auth.uid == userId;
    }
    
    // Try-on history
    match /try_on_history/{document=**} {
      allow read, write: if request.auth.uid == resource.data.userId;
      allow create: if request.auth.uid == request.resource.data.userId;
    }
    
    // Garments collection (public read)
    match /garments/{document=**} {
      allow read: if request.auth != null;
      allow write: if false; // Admin only
    }
    
    // Subscriptions
    match /subscriptions/{document=**} {
      allow read, write: if request.auth.uid == resource.data.userId;
    }
  }
}
```

### 3. Configure Storage

```
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    // User profile images
    match /profile_images/{userId}/{document=**} {
      allow read: if request.auth.uid == userId || request.auth != null;
      allow write: if request.auth.uid == userId;
    }
    
    // Try-on original images
    match /try_on_images/{userId}/original/{document=**} {
      allow read: if request.auth.uid == userId;
      allow write: if request.auth.uid == userId;
    }
    
    // Try-on results
    match /try_on_images/{userId}/results/{document=**} {
      allow read: if request.auth.uid == userId;
      allow write: if request.auth.uid == userId;
    }
  }
}
```

### 4. Enable Services

In Firebase Console:
- ✅ Authentication (Email/Password, Google, Apple)
- ✅ Firestore Database
- ✅ Storage
- ✅ Cloud Functions (for processing)
- ✅ Analytics
- ✅ Crashlytics
- ✅ Performance Monitoring

### 5. Set Environment Variables

Create `.env.prod`:
```
FIREBASE_PROJECT_ID=virtual-try-on-prod
FIREBASE_API_KEY=xxx
FIREBASE_MESSAGING_SENDER_ID=xxx
FIREBASE_APP_ID=xxx

API_URL=https://api.virtualtry-on.com
FASHN_API_KEY=xxx
```

## Continuous Integration/Deployment

### GitHub Actions Example

Create `.github/workflows/deploy.yml`:

```yaml
name: Build and Deploy

on:
  push:
    tags:
      - 'v*'

jobs:
  build-android:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: subosito/flutter-action@v2
      - run: flutter pub get
      - run: flutter test
      - run: flutter build appbundle --release
      - uses: r0adkll/upload-google-play@v1
        with:
          serviceAccountJsonPlainText: ${{ secrets.PLAY_STORE_SERVICE_ACCOUNT }}
          packageName: com.virtualtry.on
          releaseFiles: 'build/app/outputs/bundle/release/app-release.aab'
          track: production

  build-ios:
    runs-on: macos-latest
    steps:
      - uses: actions/checkout@v2
      - uses: subosito/flutter-action@v2
      - run: flutter pub get
      - run: flutter test
      - run: flutter build ios --release
```

## Rollout Strategy

### Phased Rollout (Recommended)

1. **Week 1**: 5% of users
   - Monitor crash rate
   - Check user feedback
   - Monitor performance metrics

2. **Week 2**: 25% of users
   - Continue monitoring
   - Gather feedback

3. **Week 3**: 50% of users
   - Final testing
   - Performance validation

4. **Week 4**: 100% of users
   - Full release

### Rollback Plan

```bash
# If critical issues found:
# 1. Pause rollout in Play/App Store Console
# 2. Investigate issue
# 3. Create hotfix
# 4. Increment version number
# 5. Deploy patch version
```

## Monitoring Post-Deployment

### Key Metrics to Track

1. **Crash Rate**: Should be < 0.5%
2. **ANR Rate**: Should be < 0.1%
3. **User Retention**: Day 1, 7, 30
4. **Session Length**: Average session duration
5. **Conversion Rate**: Free to Premium
6. **API Response Time**: < 2 seconds
7. **Try-On Success Rate**: > 95%

### Alert Thresholds

Set up alerts in Firebase for:
- Crash rate > 1%
- ANR rate > 0.5%
- API latency > 5 seconds
- Error rate > 5%

## Version Management

### Semantic Versioning

- **Major**: Breaking changes (x.0.0)
- **Minor**: New features (1.x.0)
- **Patch**: Bug fixes (1.0.x)

Example:
- 1.0.0: Initial release
- 1.1.0: Add new feature
- 1.0.1: Bug fix

### Build Numbers

Android/iOS: {year}{month}{day}{build_count}

Example: 2024122801 (Dec 28, 2024, build 1)

## Security Deployment Checklist

- [ ] API keys not exposed
- [ ] Secrets in environment variables
- [ ] SSL/TLS enabled
- [ ] Firestore rules tested
- [ ] Storage rules tested
- [ ] Rate limiting enabled
- [ ] Input validation implemented
- [ ] Error messages don't leak info

## Post-Launch Monitoring

### First 24 Hours
- Monitor crash logs continuously
- Check user feedback in stores
- Monitor API performance
- Be ready for quick hotfix

### First Week
- Analyze user behavior
- Identify bottlenecks
- Collect user feedback
- Plan improvements

### Ongoing
- Regular performance monitoring
- Security updates
- Bug fixes
- Feature development

---

**Ready to launch? Double-check the pre-deployment checklist!**
