import 'package:equatable/equatable.dart';
import 'package:note_craft/core/use_case/use_case.dart';
import 'package:note_craft/core/utils/typedefs.dart';
import 'package:note_craft/src/auth/domain/entities/local_user.dart';
import 'package:note_craft/src/auth/domain/repos/auth_repo.dart';

class SignIn extends UseCaseWithParams<LocalUser, SignInParams> {
  const SignIn(this._authRepo);
  final AuthRepo _authRepo;

  @override
  ResultFuture<LocalUser> call(SignInParams params) async =>
      _authRepo.signIn(email: params.email, password: params.password);
}

class SignInParams extends Equatable {
  const SignInParams({required this.email, required this.password});

  const SignInParams.empty() : this(email: '', password: '');

  final String email;
  final String password;

  @override
  List<String> get props => [email, password];
}
