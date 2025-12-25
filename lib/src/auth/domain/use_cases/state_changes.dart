import 'package:note_craft/core/use_case/use_case.dart';
import 'package:note_craft/core/utils/typedefs.dart';
import 'package:note_craft/src/auth/domain/entities/local_user.dart';
import 'package:note_craft/src/auth/domain/repos/auth_repo.dart';

class StateChanges extends StreamUseCaseWithoutParams<LocalUser?> {
  const StateChanges(this._authRepo);
  final AuthRepo _authRepo;

  @override
  ResultStream<LocalUser?> call() => _authRepo.authStateChanges();
}
