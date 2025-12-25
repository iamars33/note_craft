import 'package:note_craft/core/utils/typedefs.dart';
import 'package:note_craft/src/auth/domain/entities/local_user.dart';

abstract class AuthRepo {
  ResultFuture<LocalUser> signUp({
    required String fullName,
    required String email,
    required String password,
  });

  ResultFuture<LocalUser> signIn({
    required String email,
    required String password,
  });

  ResultFuture<void> signOut();

  ResultFuture<void> forgotPassword({required String email});

  ResultStream<LocalUser?> authStateChanges();
}
