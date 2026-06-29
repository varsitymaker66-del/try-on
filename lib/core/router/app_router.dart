import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:virtual_try_on/features/auth/presentation/screens/splash_screen.dart';
import 'package:virtual_try_on/features/auth/presentation/screens/onboarding_screen.dart';
import 'package:virtual_try_on/features/auth/presentation/screens/login_screen.dart';
import 'package:virtual_try_on/features/auth/presentation/screens/signup_screen.dart';
import 'package:virtual_try_on/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:virtual_try_on/features/home/presentation/screens/home_screen.dart';
import 'package:virtual_try_on/features/try_on/presentation/screens/try_on_screen.dart';
import 'package:virtual_try_on/features/history/presentation/screens/history_screen.dart';
import 'package:virtual_try_on/features/profile/presentation/screens/profile_screen.dart';
import 'package:virtual_try_on/features/main/presentation/screens/main_app_screen.dart';

final goRouterProvider = Provider((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
        routes: [
          GoRoute(
            path: 'onboarding',
            builder: (context, state) => const OnboardingScreen(),
          ),
          GoRoute(
            path: 'login',
            builder: (context, state) => const LoginScreen(),
          ),
          GoRoute(
            path: 'signup',
            builder: (context, state) => const SignupScreen(),
          ),
          GoRoute(
            path: 'forgot-password',
            builder: (context, state) => const ForgotPasswordScreen(),
          ),
          GoRoute(
            path: 'app',
            builder: (context, state) => const MainAppScreen(),
            routes: [
              GoRoute(
                path: 'home',
                builder: (context, state) => const HomeScreen(),
              ),
              GoRoute(
                path: 'try-on',
                builder: (context, state) => const TryOnScreen(),
              ),
              GoRoute(
                path: 'history',
                builder: (context, state) => const HistoryScreen(),
              ),
              GoRoute(
                path: 'profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
