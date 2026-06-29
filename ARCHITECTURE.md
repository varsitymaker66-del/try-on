# Virtual Try-On Application - Architecture Documentation

## Overview

The Virtual Try-On application is built using **Clean Architecture** principles with **Riverpod** for state management. This document outlines the architectural decisions, patterns, and organization.

## Architecture Layers

### 1. Presentation Layer
Handles UI and user interactions.

```
lib/features/*/presentation/
├── screens/          # Full screen widgets
├── widgets/          # Reusable UI components
├── providers/        # Riverpod providers
└── models/           # Presentation models
```

**Responsibilities:**
- Build user interfaces
- Handle user input
- Display data to users
- Navigate between screens

**Key Files:**
- `screens/`: Complete pages/screens
- `widgets/`: Reusable UI components
- `providers/`: State management with Riverpod

### 2. Domain Layer (Business Logic)
Contains pure business logic and interfaces.

```
lib/features/*/domain/
├── entities/         # Core business entities
├── repositories/     # Repository interfaces
└── usecases/        # Business logic operations
```

**Responsibilities:**
- Define business rules
- Entity definitions
- Repository interfaces
- Use cases for operations

**Note:** In this implementation, use cases are simplified using Riverpod providers directly.

### 3. Data Layer
Handles data retrieval and caching.

```
lib/features/*/data/
├── datasources/      # Firebase, API calls
├── models/          # Data models
└── repositories/    # Repository implementations
```

**Responsibilities:**
- Firebase integration
- API calls
- Data transformation
- Caching strategy

## Folder Structure

```
lib/
├── core/
│   ├── config/           # App configuration
│   │   └── firebase_config.dart
│   ├── constants/        # App-wide constants
│   │   └── app_constants.dart
│   ├── extensions/       # Dart extensions
│   │   ├── date_time_extensions.dart
│   │   └── string_extensions.dart
│   ├── models/          # Core data models
│   │   ├── user_model.dart
│   │   ├── try_on_history_model.dart
│   │   └── garment_model.dart
│   ├── router/          # Navigation
│   │   └── app_router.dart
│   ├── theme/           # Theme configuration
│   │   └── app_theme.dart
│   ├── utils/           # Utility functions
│   │   ├── validators.dart
│   │   ├── image_utils.dart
│   │   ├── logger.dart
│   │   └── extensions/
│   └── widgets/         # Reusable widgets
│       ├── error_widget.dart
│       └── shimmer_loading.dart
│
├── features/
│   ├── auth/
│   │   ├── data/
│   │   │   └── repositories/
│   │   │       └── auth_repository.dart
│   │   └── presentation/
│   │       ├── screens/
│   │       │   ├── splash_screen.dart
│   │       │   ├── onboarding_screen.dart
│   │       │   ├── login_screen.dart
│   │       │   ├── signup_screen.dart
│   │       │   └── forgot_password_screen.dart
│   │       └── providers/
│   │           └── auth_provider.dart
│   │
│   ├── home/
│   │   └── presentation/
│   │       └── screens/
│   │           └── home_screen.dart
│   │
│   ├── try_on/
│   │   ├── data/
│   │   │   └── repositories/
│   │   │       └── try_on_repository.dart
│   │   └── presentation/
│   │       ├── screens/
│   │       │   └── try_on_screen.dart
│   │       └── providers/
│   │           └── try_on_provider.dart
│   │
│   ├── history/
│   │   ├── data/
│   │   │   └── repositories/
│   │   │       └── history_repository.dart
│   │   └── presentation/
│   │       ├── screens/
│   │       │   └── history_screen.dart
│   │       └── providers/
│   │           └── history_provider.dart
│   │
│   ├── profile/
│   │   └── presentation/
│   │       └── screens/
│   │           └── profile_screen.dart
│   │
│   └── main/
│       └── presentation/
│           └── screens/
│               └── main_app_screen.dart
│
├── firebase_options.dart
└── main.dart
```

## State Management with Riverpod

### Provider Patterns

#### 1. StateProvider (Simple State)
```dart
final counterProvider = StateProvider<int>((ref) => 0);

// Usage
ref.read(counterProvider); // Get value
ref.watch(counterProvider); // Watch for changes
ref.read(counterProvider.notifier).state++; // Update
```

#### 2. FutureProvider (Async Operations)
```dart
final userProvider = FutureProvider<UserModel>((ref) async {
  return await authRepository.getCurrentUser();
});

// Usage
ref.watch(userProvider).when(
  data: (user) => Text(user.name),
  loading: () => CircularProgressIndicator(),
  error: (err, stack) => Text('Error: $err'),
);
```

#### 3. StateNotifierProvider (Complex State)
```dart
class LoginNotifier extends StateNotifier<AsyncValue<UserModel>> {
  final AuthRepository _authRepository;

  LoginNotifier(this._authRepository) 
      : super(const AsyncValue.loading());

  Future<void> login({
    required String email,
    required String password,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _authRepository.loginWithEmail(
      email: email,
      password: password,
    ));
  }
}

final loginProvider = 
    StateNotifierProvider<LoginNotifier, AsyncValue<UserModel>>(
  (ref) {
    final authRepository = ref.watch(authRepositoryProvider);
    return LoginNotifier(authRepository);
  },
);
```

#### 4. StreamProvider (Real-time Data)
```dart
final authStateProvider = StreamProvider<User?>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return authRepository.authStateChanges;
});
```

## Data Flow

### Authentication Flow
```
User Input (Login Screen)
    ↓
LoginNotifier.login()
    ↓
AuthRepository.loginWithEmail()
    ↓
Firebase Authentication
    ↓
Firestore (Get User Data)
    ↓
Update State (loginProvider)
    ↓
UI Updates / Navigate
```

### Virtual Try-On Flow
```
User Uploads Photo
    ↓
ImageUtils.validateAndCompress()
    ↓
Upload to Firebase Storage
    ↓
Select Garment
    ↓
TryOnRepository.generateTryOn()
    ↓
Call AI API (FASHN AI / etc.)
    ↓
Save to Firestore
    ↓
Display Result
```

## Design Patterns

### 1. Repository Pattern
Abstracts data sources from business logic.

```dart
abstract class AuthRepository {
  Future<UserModel> loginWithEmail({
    required String email,
    required String password,
  });
}

class FirebaseAuthRepository implements AuthRepository {
  // Implementation
}
```

### 2. Service Locator Pattern
Uses GetIt for dependency injection.

```dart
// Setup
final getIt = GetIt.instance;
getIt.registerSingleton<AuthRepository>(
  FirebaseAuthRepository(),
);

// Usage
final authRepository = getIt<AuthRepository>();
```

### 3. Singleton Pattern
Firebase instances are singletons.

```dart
final firebaseAuth = FirebaseAuth.instance;
final firestore = FirebaseFirestore.instance;
final storage = FirebaseStorage.instance;
```

### 4. Builder Pattern
Used for complex objects like UI widgets.

```dart
class ProfileCard {
  final String name;
  final String email;
  final String photoUrl;
  
  ProfileCard({
    required this.name,
    required this.email,
    required this.photoUrl,
  });
}
```

## Error Handling

### Custom Exception Classes
```dart
class AuthException implements Exception {
  final String message;
  AuthException(this.message);
  
  @override
  String toString() => 'AuthException: $message';
}

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  ApiException(this.message, {this.statusCode});
}
```

### Error Handling in Riverpod
```dart
ref.watch(loginProvider).when(
  data: (user) => HomeScreen(),
  loading: () => LoadingScreen(),
  error: (error, stackTrace) {
    if (error is AuthException) {
      return ErrorScreen(message: error.message);
    }
    return ErrorScreen(message: 'Unknown error occurred');
  },
);
```

## Performance Optimization

### 1. Image Optimization
- Compress before upload
- Cache downloaded images
- Use lazy loading

### 2. Firebase Optimization
- Use pagination for Firestore queries
- Implement offline persistence
- Optimize security rules

### 3. Memory Management
- Dispose streams and controllers
- Remove unused providers
- Implement image cleanup

### 4. Build Optimization
- Use const constructors
- Implement tree shaking
- Minimize dependencies

## Testing Strategy

### Unit Tests
```dart
test('Login with valid credentials succeeds', () async {
  final authRepository = MockAuthRepository();
  final result = await authRepository.loginWithEmail(
    email: 'test@example.com',
    password: 'password123',
  );
  
  expect(result, isNotNull);
  expect(result.email, 'test@example.com');
});
```

### Widget Tests
```dart
testWidgets('Login button is clickable', (WidgetTester tester) async {
  await tester.pumpWidget(MyApp());
  
  expect(find.text('Sign In'), findsOneWidget);
  await tester.tap(find.byType(ElevatedButton));
  await tester.pumpAndSettle();
});
```

### Integration Tests
```dart
testWidgets('Complete login flow', (WidgetTester tester) async {
  await tester.pumpWidget(MyApp());
  
  // Enter credentials
  await tester.enterText(find.byType(TextField).first, 'test@example.com');
  await tester.enterText(find.byType(TextField).last, 'password123');
  
  // Tap login
  await tester.tap(find.text('Sign In'));
  await tester.pumpAndSettle();
  
  // Verify home screen
  expect(find.text('Home'), findsWidgets);
});
```

## Security Architecture

### 1. Authentication
- JWT tokens via Firebase Auth
- Token refresh mechanism
- Secure token storage

### 2. Data Protection
- Firestore security rules
- Storage bucket rules
- Encrypted field values

### 3. Network Security
- HTTPS only
- Certificate pinning
- API key management

### 4. Code Obfuscation
- Enable for release builds
- Protect sensitive strings
- MinifyEnabled in ProGuard

## Scalability

### Database Design
- Efficient indexes on Firestore
- Denormalized data for read performance
- Subcollections for related data

### API Design
- Pagination for large datasets
- Caching strategies
- Rate limiting

### Deployment
- CI/CD pipeline
- A/B testing framework
- Feature flags

---

For additional information, refer to the specific feature documentation and inline code comments.
