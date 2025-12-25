import 'package:note_craft/core/use_case/use_case.dart';
import 'package:note_craft/core/utils/typedefs.dart';
import 'package:note_craft/src/auth/domain/repos/auth_repo.dart';

class SignOut extends UseCaseWithoutParams<void> {
  const SignOut(this._authRepo);
  final AuthRepo _authRepo;

  @override
  ResultFuture<void> call() async => _authRepo.signOut();
}
