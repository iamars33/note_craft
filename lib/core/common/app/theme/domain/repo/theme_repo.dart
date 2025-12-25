import 'package:note_craft/core/common/app/theme/domain/entities/app_theme.dart';

abstract class ThemeRepo {
  Future<void> setTheme(AppTheme theme);
  Future<AppTheme> getTheme();
}
