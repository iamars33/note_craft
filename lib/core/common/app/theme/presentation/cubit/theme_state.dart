part of 'theme_cubit.dart';

class ThemeState extends Equatable {
  const ThemeState(this.appTheme, this.themeData);
  final AppTheme appTheme;
  final ThemeData themeData;

  @override
  List<Object> get props => [appTheme, themeData];
}
