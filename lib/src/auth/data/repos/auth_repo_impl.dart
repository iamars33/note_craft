import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:note_craft/core/errors/failure.dart';
import 'package:note_craft/core/utils/typedefs.dart';
import 'package:note_craft/src/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:note_craft/src/auth/domain/entities/local_user.dart';
import 'package:note_craft/src/auth/domain/repos/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  const AuthRepoImpl(this._remoteDataSource);
  final AuthRemoteDataSource _remoteDataSource;

  @override
  ResultStream<LocalUser?> authStateChanges() async* {
    try {
      await for (final model in _remoteDataSource.authStateChanges()) {
        // model is LocalUserModel?
        yield Right<Failure, LocalUser?>(model);
      }
    } catch (e) {
      yield Left(ServerFailure(message: e.toString(), statusCode: '500'));
    }
  }

  @override
  ResultFuture<LocalUser> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final result = await _remoteDataSource.signIn(
        email: email,
        password: password,
      );
      return Right(result); // LocalUserModel extends LocalUser
    } on FirebaseAuthException catch (e) {
      return Left(
        ServerFailure(
          message: e.message ?? 'Authentication Error',
          statusCode: e.code,
        ),
      );
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), statusCode: '500'));
    }
  }

  @override
  ResultFuture<void> signOut() async {
    try {
      final result = await _remoteDataSource.signOut();
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), statusCode: '500'));
    }
  }

  @override
  ResultFuture<LocalUser> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      final result = await _remoteDataSource.signUp(
        fullName: fullName,
        email: email,
        password: password,
      );
      return Right(result); // LocalUserModel extends LocalUser
    } on FirebaseAuthException catch (e) {
      return Left(
        ServerFailure(
          message: e.message ?? 'Authentication Error',
          statusCode: e.code,
        ),
      );
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), statusCode: '500'));
    }
  }

  @override
  ResultFuture<void> forgotPassword({required String email}) async {
    try {
      final result = await _remoteDataSource.forgotPassword(email: email);
      return Right(result); // LocalUserModel extends LocalUser
    } on FirebaseAuthException catch (e) {
      return Left(
        ServerFailure(
          message: e.message ?? 'Forgot Password Error',
          statusCode: e.code,
        ),
      );
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), statusCode: '500'));
    }
  }
}
