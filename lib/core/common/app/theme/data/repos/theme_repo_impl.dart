import 'package:note_craft/core/common/app/theme/data/data_sources/theme_local_remote_data_source.dart';
import 'package:note_craft/core/common/app/theme/domain/entities/app_theme.dart';
import 'package:note_craft/core/common/app/theme/domain/repo/theme_repo.dart';

class ThemeRepoImpl implements ThemeRepo {
  ThemeRepoImpl(this._dataSource);

  final ThemeLocalRemoteDataSource _dataSource;
  @override
  @override
  Future<void> setTheme(AppTheme theme) => _dataSource.saveTheme(theme);

  @override
  Future<AppTheme> getTheme() => _dataSource.getTheme();
}
