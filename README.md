# Virtual Try-On - AI-Powered Fashion App

A production-ready Flutter application that leverages artificial intelligence to provide users with realistic virtual try-on experiences for fashion items.

## 📱 Features

### Authentication & Onboarding
- **Secure Authentication**: Email/password, Google Sign-In, Apple Sign-In
- **Splash Screen**: Auto-login detection with smooth animations
- **Onboarding**: 3 engaging screens introducing the app
- **Account Management**: Password reset, profile management

### Virtual Try-On (Core Feature)
- **Photo Upload**: Capture or choose from gallery
- **AI Integration**: Support for FASHN AI, Kling, CatVTON, IDM-VTON
- **Real-time Processing**: Progress tracking with visual feedback
- **Result Management**: Save, download, share, regenerate

### Try-On History
- **Complete History**: All generated try-ons with metadata
- **Search & Filter**: Find by garment category and date
- **Smart Management**: Delete, re-generate, download
- **Cross-Device Sync**: History syncs across all devices

### Premium Features
- **Subscription Plans**: Free (5 try-ons/day) and Premium (unlimited)
- **HD Downloads**: Download high-resolution images
- **Faster Processing**: Priority queue for premium users
- **In-App Billing**: Google Play & App Store integration

### User Profile
- **Profile Management**: Edit name, email, photo
- **Settings**: Notifications, privacy, preferences
- **Account Security**: Change password, logout
- **Analytics**: View usage statistics

## 🏗️ Architecture

Built with **Clean Architecture** principles:

```
Data Layer (Firebase, APIs)
         ↓
Domain Layer (Business Logic)
         ↓
Presentation Layer (UI with Riverpod)
```

**Technology Stack:**
- **Frontend**: Flutter with Material 3 Design
- **State Management**: Riverpod
- **Backend**: Firebase (Auth, Firestore, Storage, Analytics)
- **Image Processing**: Google ML Kit for detection
- **AI Integration**: FASHN AI, Kling, CatVTON, IDM-VTON APIs

## 🚀 Quick Start

### Prerequisites
- Flutter SDK 3.13.0+
- Dart SDK 3.1.0+
- Firebase account
- iOS 12.0+ or Android API 21+

### Installation

```bash
# Clone the repository
git clone https://github.com/varsitymaker66/try-on.git
cd try-on

# Get dependencies
flutter pub get

# Configure Firebase
flutterfire configure

# Run the app
flutter run
```

For detailed setup instructions, see [SETUP_GUIDE.md](SETUP_GUIDE.md)

## 📁 Project Structure

```
lib/
├── core/                 # Core functionality
│   ├── config/          # Firebase configuration
│   ├── constants/       # App constants
│   ├── extensions/      # Dart extensions
│   ├── models/          # Core models
│   ├── router/          # Navigation
│   ├── theme/           # Theme & styling
│   ├── utils/           # Utilities
│   └── widgets/         # Reusable widgets
│
├── features/            # Feature modules
│   ├── auth/            # Authentication
│   ├── home/            # Home screen
│   ├── try_on/          # Virtual try-on
│   ├── history/         # Try-on history
│   ├── profile/         # User profile
│   └── main/            # Main app shell
│
├── firebase_options.dart
└── main.dart
```

## 🎨 UI/UX

- **Material 3 Design**: Modern, premium aesthetics
- **Dark Mode**: Full dark mode support
- **Responsive Design**: Works on all screen sizes
- **Smooth Animations**: Lottie animations and transitions
- **Skeleton Loading**: Shimmer effects for loading states
- **Accessibility**: WCAG compliant

## 🔐 Security

- **Firebase Authentication**: Secure user accounts
- **Firestore Security Rules**: Field-level access control
- **Storage Rules**: Encrypted image storage
- **Data Encryption**: Sensitive data at rest
- **HTTPS**: All API calls secured
- **API Key Management**: Environment-based configuration

## 📊 Analytics & Monitoring

- **Firebase Analytics**: Track user behavior
- **Crashlytics**: Real-time crash reporting
- **Performance Monitoring**: Track app performance
- **Custom Events**: Track feature usage

## 💳 Subscription & Billing

- **Google Play Billing**: Android in-app purchases
- **App Store**: iOS in-app purchases
- **Free Plan**: 5 try-ons per day
- **Premium Plan**: Unlimited try-ons, HD downloads, faster processing

## 🧪 Testing

```bash
# Run unit tests
flutter test

# Run integration tests
flutter test integration_test/

# Generate coverage report
flutter test --coverage
```

## 📝 API Integration

The app integrates with AI virtual try-on APIs:

- **FASHN AI** (Recommended): High-quality, fast processing
- **Kling AI**: Advanced cloth simulation
- **CatVTON**: Open-source option
- **IDM-VTON**: Enterprise-grade results

See [API_INTEGRATION.md](API_INTEGRATION.md) for detailed API documentation.

## 🏗️ Architecture Details

The app follows Clean Architecture with three layers:

1. **Data Layer**: Firebase, APIs, caching
2. **Domain Layer**: Business logic, interfaces
3. **Presentation Layer**: UI, state management with Riverpod

See [ARCHITECTURE.md](ARCHITECTURE.md) for comprehensive architecture documentation.

## 📦 Build & Release

### Android
```bash
# Build APK
flutter build apk --release

# Build App Bundle (for Play Store)
flutter build appbundle --release
```

### iOS
```bash
# Build iOS app
flutter build ios --release

# Archive for App Store
cd ios && xcodebuild -workspace Runner.xcworkspace -scheme Runner -archivePath build/Runner.xcarchive archive
```

## 🔄 Version Management

- **Version Format**: Major.Minor.Patch (e.g., 1.0.0)
- **Build Number**: Auto-incremented with each release
- **Changelog**: Maintained in CHANGELOG.md

## 📚 Documentation

- [SETUP_GUIDE.md](SETUP_GUIDE.md) - Installation and setup instructions
- [ARCHITECTURE.md](ARCHITECTURE.md) - Architecture documentation
- [API_INTEGRATION.md](API_INTEGRATION.md) - API integration guide
- [DEPLOYMENT.md](DEPLOYMENT.md) - Deployment instructions

## 🤝 Contributing

1. Create a feature branch
2. Commit changes with clear messages
3. Push to remote
4. Create pull request
5. Wait for review and merge

## 📄 License

Proprietary - Virtual Try-On © 2024

## 💬 Support

For issues and questions:
- GitHub Issues: Create an issue
- Email: support@virtualtry-on.com
- Documentation: See docs/ folder

## 🎯 Roadmap

- [ ] AR Try-On using ARCore/ARKit
- [ ] Social sharing features
- [ ] Influencer collaborations
- [ ] Multi-language support
- [ ] Advanced body detection
- [ ] Style recommendations
- [ ] Size recommendation engine
- [ ] Live shopping events

## 📊 Performance Metrics

- **App Size**: ~50-80 MB
- **Startup Time**: < 2 seconds
- **Try-On Generation**: 15-40 seconds (depends on AI provider)
- **Memory Usage**: ~100-150 MB average

## 🔗 Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Riverpod Documentation](https://riverpod.dev)
- [Material Design 3](https://m3.material.io)

---

**Made with ❤️ by Virtual Try-On Team**
