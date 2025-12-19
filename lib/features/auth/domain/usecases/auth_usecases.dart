import 'package:dartz/dartz.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase({required this.repository});

  Future<Either<Exception, UserEntity>> call(
    String email,
    String password,
  ) async {
    return repository.loginWithEmail(email, password);
  }
}

class SignupUseCase {
  final AuthRepository repository;

  SignupUseCase({required this.repository});

  Future<Either<Exception, UserEntity>> call(
    String email,
    String password,
    String displayName,
  ) async {
    return repository.signupWithEmail(email, password, displayName);
  }
}

class LogoutUseCase {
  final AuthRepository repository;

  LogoutUseCase({required this.repository});

  Future<Either<Exception, void>> call() async {
    return repository.logout();
  }
}

class GetCurrentUserUseCase {
  final AuthRepository repository;

  GetCurrentUserUseCase({required this.repository});

  Future<Either<Exception, UserEntity?>> call() async {
    return repository.getCurrentUser();
  }
}

class SendPasswordResetEmailUseCase {
  final AuthRepository repository;

  SendPasswordResetEmailUseCase({required this.repository});

  Future<Either<Exception, void>> call(String email) async {
    return repository.sendPasswordResetEmail(email);
  }
}

class UpdateUserProfileUseCase {
  final AuthRepository repository;

  UpdateUserProfileUseCase({required this.repository});

  Future<Either<Exception, void>> call({
    required String displayName,
    required String? photoUrl,
  }) async {
    return repository.updateUserProfile(
      displayName: displayName,
      photoUrl: photoUrl,
    );
  }
}
