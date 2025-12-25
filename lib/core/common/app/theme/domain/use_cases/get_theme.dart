import 'package:note_craft/core/common/app/theme/domain/entities/app_theme.dart';
import 'package:note_craft/core/common/app/theme/domain/repo/theme_repo.dart';

class GetTheme {
  GetTheme(this._repo);
  final ThemeRepo _repo;

  Future<AppTheme> call() => _repo.getTheme();
}
