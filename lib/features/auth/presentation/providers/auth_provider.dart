import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/auth_usecases.dart';
import 'package:bharat_eservices/core/utils/logger.dart';

// Firebase Auth Provider
final firebaseAuthProvider = Provider<FirebaseAuth>((ref) {
  return FirebaseAuth.instance;
});

// Remote Data Source Provider
final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  final firebaseAuth = ref.watch(firebaseAuthProvider);
  return AuthRemoteDataSourceImpl(firebaseAuth: firebaseAuth);
});

// Repository Provider
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final remoteDataSource = ref.watch(authRemoteDataSourceProvider);
  return AuthRepositoryImpl(remoteDataSource: remoteDataSource);
});

// Use Cases Providers
final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return LoginUseCase(repository: repository);
});

final signupUseCaseProvider = Provider<SignupUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return SignupUseCase(repository: repository);
});

final logoutUseCaseProvider = Provider<LogoutUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return LogoutUseCase(repository: repository);
});

final getCurrentUserUseCaseProvider = Provider<GetCurrentUserUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return GetCurrentUserUseCase(repository: repository);
});

final sendPasswordResetEmailUseCaseProvider =
    Provider<SendPasswordResetEmailUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return SendPasswordResetEmailUseCase(repository: repository);
});

final updateUserProfileUseCaseProvider =
    Provider<UpdateUserProfileUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return UpdateUserProfileUseCase(repository: repository);
});

// Auth State Notifier
class AuthState {
  final bool isLoading;
  final bool isAuthenticated;
  final String? errorMessage;
  final String? userId;
  final String? userEmail;
  final String? displayName;

  AuthState({
    this.isLoading = false,
    this.isAuthenticated = false,
    this.errorMessage,
    this.userId,
    this.userEmail,
    this.displayName,
  });

  AuthState copyWith({
    bool? isLoading,
    bool? isAuthenticated,
    String? errorMessage,
    String? userId,
    String? userEmail,
    String? displayName,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      errorMessage: errorMessage ?? this.errorMessage,
      userId: userId ?? this.userId,
      userEmail: userEmail ?? this.userEmail,
      displayName: displayName ?? this.displayName,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  final LoginUseCase loginUseCase;
  final SignupUseCase signupUseCase;
  final LogoutUseCase logoutUseCase;
  final GetCurrentUserUseCase getCurrentUserUseCase;
  final SendPasswordResetEmailUseCase sendPasswordResetEmailUseCase;
  final UpdateUserProfileUseCase updateUserProfileUseCase;

  AuthNotifier({
    required this.loginUseCase,
    required this.signupUseCase,
    required this.logoutUseCase,
    required this.getCurrentUserUseCase,
    required this.sendPasswordResetEmailUseCase,
    required this.updateUserProfileUseCase,
  }) : super(AuthState());

  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final result = await loginUseCase(email, password);
      result.fold(
        (exception) {
          AppLogger.error('Login failed: ${exception.toString()}');
          state = state.copyWith(
            isLoading: false,
            errorMessage: exception.toString(),
          );
        },
        (user) {
          AppLogger.info('Login successful for user: ${user.email}');
          state = state.copyWith(
            isLoading: false,
            isAuthenticated: true,
            userId: user.id,
            userEmail: user.email,
            displayName: user.displayName,
          );
        },
      );
    } catch (e) {
      AppLogger.error('Login error: $e');
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> signup(
    String email,
    String password,
    String displayName,
  ) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final result = await signupUseCase(email, password, displayName);
      result.fold(
        (exception) {
          AppLogger.error('Signup failed: ${exception.toString()}');
          state = state.copyWith(
            isLoading: false,
            errorMessage: exception.toString(),
          );
        },
        (user) {
          AppLogger.info('Signup successful for user: ${user.email}');
          state = state.copyWith(
            isLoading: false,
            isAuthenticated: true,
            userId: user.id,
            userEmail: user.email,
            displayName: user.displayName,
          );
        },
      );
    } catch (e) {
      AppLogger.error('Signup error: $e');
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> logout() async {
    state = state.copyWith(isLoading: true);
    try {
      final result = await logoutUseCase();
      result.fold(
        (exception) {
          AppLogger.error('Logout failed: ${exception.toString()}');
          state = state.copyWith(
            isLoading: false,
            errorMessage: exception.toString(),
          );
        },
        (_) {
          AppLogger.info('Logout successful');
          state = AuthState();
        },
      );
    } catch (e) {
      AppLogger.error('Logout error: $e');
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> checkCurrentUser() async {
    try {
      final result = await getCurrentUserUseCase();
      result.fold(
        (exception) {
          AppLogger.warning('Get current user failed: ${exception.toString()}');
        },
        (user) {
          if (user != null) {
            AppLogger.info('Current user loaded: ${user.email}');
            state = state.copyWith(
              isAuthenticated: true,
              userId: user.id,
              userEmail: user.email,
              displayName: user.displayName,
            );
          }
        },
      );
    } catch (e) {
      AppLogger.error('Check current user error: $e');
    }
  }

  Future<void> sendPasswordResetEmail(String email) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final result = await sendPasswordResetEmailUseCase(email);
      result.fold(
        (exception) {
          AppLogger.error('Send password reset email failed: ${exception.toString()}');
          state = state.copyWith(
            isLoading: false,
            errorMessage: exception.toString(),
          );
        },
        (_) {
          AppLogger.info('Password reset email sent to: $email');
          state = state.copyWith(isLoading: false);
        },
      );
    } catch (e) {
      AppLogger.error('Send password reset email error: $e');
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> updateUserProfile({
    required String displayName,
    required String? photoUrl,
  }) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final result = await updateUserProfileUseCase(
        displayName: displayName,
        photoUrl: photoUrl,
      );
      result.fold(
        (exception) {
          AppLogger.error('Update profile failed: ${exception.toString()}');
          state = state.copyWith(
            isLoading: false,
            errorMessage: exception.toString(),
          );
        },
        (_) {
          AppLogger.info('Profile updated successfully');
          state = state.copyWith(
            isLoading: false,
            displayName: displayName,
          );
        },
      );
    } catch (e) {
      AppLogger.error('Update profile error: $e');
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }
}

// Auth State Provider
final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(
    loginUseCase: ref.watch(loginUseCaseProvider),
    signupUseCase: ref.watch(signupUseCaseProvider),
    logoutUseCase: ref.watch(logoutUseCaseProvider),
    getCurrentUserUseCase: ref.watch(getCurrentUserUseCaseProvider),
    sendPasswordResetEmailUseCase:
        ref.watch(sendPasswordResetEmailUseCaseProvider),
    updateUserProfileUseCase: ref.watch(updateUserProfileUseCaseProvider),
  );
});
