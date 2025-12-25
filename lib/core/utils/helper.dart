import 'package:intl/intl.dart';

class Helper {
  const Helper._();

  static String? nameValidator(String? name) {
    name = name?.trim() ?? '';
    return name.isEmpty ? 'Name cannot be empty.' : null;
  }

  static const String _emailPattern =
      r"(?:[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'"
      r'*+/=?^_`{|}~-]+)*|"(?:[\x01-\x08\x0b\x0c\x0e-\x1f\x21\x23-\x5b\x5d-'
      r'\x7f]|\\[\x01-\x09\x0b\x0c\x0e-\x7f])*")@(?:(?:[a-z0-9](?:[a-z0-9-]*'
      r'[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?|\[(?:(?:(2(5[0-5]|[0-4]'
      r'[0-9])|1[0-9][0-9]|[1-9]?[0-9]))\.){3}(?:(2(5[0-5]|[0-4][0-9])|1[0-9]'
      r'[0-9]|[1-9]?[0-9])|[a-z0-9-]*[a-z0-9]:(?:[\x01-\x08\x0b\x0c\x0e-\x1f\'
      r'x21-\x5a\x53-\x7f]|\\[\x01-\x09\x0b\x0c\x0e-\x7f])+)\])';

  static String? emailValidator(String? email) {
    email = email?.trim() ?? '';
    return email.isEmpty
        ? 'Email cannot be empty.'
        : !RegExp(_emailPattern).hasMatch(email)
        ? 'Email is not in a valid format!'
        : null;
  }

  static String? passwordValidator(String? pass) {
    pass = pass ?? '';
    String errorMsg = '';
    if (pass.isEmpty) {
      errorMsg += 'Password cannot be empty.\n';
    } else {
      if (pass.length < 8) {
        errorMsg += 'Password must be at least 8 characters long.\n';
      }
      if (!RegExp(r'[A-Z]').hasMatch(pass)) {
        errorMsg += 'Password must contain at least one uppercase letter.\n';
      }
      if (!RegExp(r'[a-z]').hasMatch(pass)) {
        errorMsg += 'Password must contain at least one lowercase letter.\n';
      }
      if (!RegExp(r'[0-9]').hasMatch(pass)) {
        errorMsg += 'Password must contain at least one digit.\n';
      }
    }
    return errorMsg.isEmpty ? null : errorMsg.trim();
  }

  static String formateDate(String pattern, DateTime date) {
    try {
      return DateFormat(pattern).format(date); //dd-MM-yyyy
    } catch (e) {
      return 'error';
    }
  }
}
