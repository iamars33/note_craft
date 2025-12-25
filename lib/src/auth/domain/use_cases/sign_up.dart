import 'package:equatable/equatable.dart';
import 'package:note_craft/core/use_case/use_case.dart';
import 'package:note_craft/core/utils/typedefs.dart';
import 'package:note_craft/src/auth/domain/entities/local_user.dart';
import 'package:note_craft/src/auth/domain/repos/auth_repo.dart';

class SignUp extends UseCaseWithParams<LocalUser, SignUpParams> {
  const SignUp(this._authRepo);
  final AuthRepo _authRepo;

  @override
  ResultFuture<LocalUser> call(SignUpParams params) async => _authRepo.signUp(
    fullName: params.fullName,
    email: params.email,
    password: params.password,
  );
}

class SignUpParams extends Equatable {
  const SignUpParams({
    required this.fullName,
    required this.email,
    required this.password,
  });

  const SignUpParams.empty() : this(fullName: '', email: '', password: '');

  final String fullName;
  final String email;
  final String password;

  @override
  List<String> get props => [fullName, email, password];
}
