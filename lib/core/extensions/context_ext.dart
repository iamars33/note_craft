import 'package:flutter/material.dart';
import 'package:note_craft/core/common/app/providers/user_provider.dart';
import 'package:note_craft/src/auth/domain/entities/local_user.dart';
import 'package:provider/provider.dart';

extension ContextExt on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => theme.colorScheme;
  TargetPlatform get platform => theme.platform;
  FocusScopeNode get focusScope => FocusScope.of(this);
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  UserProvider get userProvider => read<UserProvider>();

  T provider<T>({bool listen = true}) => Provider.of<T>(this, listen: listen);

  Size get size => mediaQuery.size;
  double get height => size.height;
  double get width => size.width;

  void pop({bool result = false}) => Navigator.pop(this, result);
  void openDrawer() => Scaffold.of(this).openDrawer();
  void closeDrawer() => Scaffold.of(this).closeDrawer();

  bool isCurrentDialogShowing() => ModalRoute.of(this)?.isCurrent != true;

  void unfocus() => focusScope.unfocus();

  LocalUser? get currentUser => userProvider.user;
}
