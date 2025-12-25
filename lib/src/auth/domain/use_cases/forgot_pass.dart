import 'package:equatable/equatable.dart';
import 'package:note_craft/core/use_case/use_case.dart';
import 'package:note_craft/core/utils/typedefs.dart';
import 'package:note_craft/src/auth/domain/repos/auth_repo.dart';

class ForgotPass extends UseCaseWithParams<void, ForgotPassParams> {
  const ForgotPass(this._authRepo);
  final AuthRepo _authRepo;

  @override
  ResultFuture<void> call(ForgotPassParams params) async =>
      _authRepo.forgotPassword(email: params.email);
}

class ForgotPassParams extends Equatable {
  const ForgotPassParams({required this.email});

  const ForgotPassParams.empty() : this(email: '');

  final String email;

  @override
  List<String> get props => [email];
}
