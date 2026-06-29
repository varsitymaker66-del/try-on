import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:virtual_try_on/features/auth/data/repositories/auth_repository.dart';
import 'package:virtual_try_on/core/models/user_model.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    firebaseAuth: FirebaseAuth.instance,
    firestore: FirebaseFirestore.instance,
  );
});

final authStateProvider = StreamProvider<User?>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return authRepository.authStateChanges;
});

final currentUserProvider = FutureProvider<UserModel?>((ref) async {
  final authRepository = ref.watch(authRepositoryProvider);
  return authRepository.getCurrentUser();
});

class SignUpNotifier extends StateNotifier<AsyncValue<UserModel>> {
  final AuthRepository _authRepository;

  SignUpNotifier(this._authRepository) : super(const AsyncValue.loading());

  Future<void> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _authRepository.signUpWithEmail(
      email: email,
      password: password,
      fullName: fullName,
    ));
  }
}

final signUpProvider = StateNotifierProvider<SignUpNotifier, AsyncValue<UserModel>>(
  (ref) {
    final authRepository = ref.watch(authRepositoryProvider);
    return SignUpNotifier(authRepository);
  },
);

class LoginNotifier extends StateNotifier<AsyncValue<UserModel>> {
  final AuthRepository _authRepository;

  LoginNotifier(this._authRepository) : super(const AsyncValue.loading());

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

final loginProvider = StateNotifierProvider<LoginNotifier, AsyncValue<UserModel>>(
  (ref) {
    final authRepository = ref.watch(authRepositoryProvider);
    return LoginNotifier(authRepository);
  },
);

class ForgotPasswordNotifier extends StateNotifier<AsyncValue<void>> {
  final AuthRepository _authRepository;

  ForgotPasswordNotifier(this._authRepository) : super(const AsyncValue.data(null));

  Future<void> resetPassword(String email) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _authRepository.resetPassword(email));
  }
}

final forgotPasswordProvider = StateNotifierProvider<ForgotPasswordNotifier, AsyncValue<void>>(
  (ref) {
    final authRepository = ref.watch(authRepositoryProvider);
    return ForgotPasswordNotifier(authRepository);
  },
);

final signOutProvider = FutureProvider<void>((ref) async {
  final authRepository = ref.watch(authRepositoryProvider);
  await authRepository.signOut();
});
