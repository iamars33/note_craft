import 'package:note_craft/core/common/app/theme/domain/entities/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class ThemeLocalRemoteDataSource {
  Future<void> saveTheme(AppTheme theme);
  Future<AppTheme> getTheme();
}

const themeKey = 'app_theme_key';

class ThemeLocalRemoteDataSourceImpl implements ThemeLocalRemoteDataSource {
  ThemeLocalRemoteDataSourceImpl({required SharedPreferences prefs})
    : _prefs = prefs;

  final SharedPreferences _prefs;

  @override
  Future<AppTheme> getTheme() async {
    final value = _prefs.getString(themeKey) ?? AppTheme.light.toString();
    return value == AppTheme.dark.toString() ? AppTheme.dark : AppTheme.light;
  }

  @override
  Future<void> saveTheme(AppTheme theme) async {
    await _prefs.setString(themeKey, theme.toString());
  }
}
