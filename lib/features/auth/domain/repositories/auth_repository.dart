import 'package:dartz/dartz.dart';
import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<Either<Exception, UserEntity>> loginWithEmail(
    String email,
    String password,
  );

  Future<Either<Exception, UserEntity>> signupWithEmail(
    String email,
    String password,
    String displayName,
  );

  Future<Either<Exception, void>> logout();

  Future<Either<Exception, UserEntity?>> getCurrentUser();

  Future<Either<Exception, void>> sendPasswordResetEmail(String email);

  Future<Either<Exception, void>> updateUserProfile({
    required String displayName,
    required String? photoUrl,
  });
}
