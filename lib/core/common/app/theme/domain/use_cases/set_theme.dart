import 'package:note_craft/core/common/app/theme/domain/entities/app_theme.dart';
import 'package:note_craft/core/common/app/theme/domain/repo/theme_repo.dart';

class SetTheme {
  SetTheme(this._repo);
  final ThemeRepo _repo;

  Future<void> call(AppTheme theme) => _repo.setTheme(theme);
}
