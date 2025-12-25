import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  bool _showPassword = false;
  bool get showPassword => _showPassword;
  set showPassword(bool value) {
    _showPassword = value;
    notifyListeners();
  }
}
