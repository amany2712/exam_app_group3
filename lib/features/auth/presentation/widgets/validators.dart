/// Put this in e.g. lib/core/utils/validators.dart
/// Every validator returns null when valid, or the message to show.
class Validators {
  static final _usernameRx = RegExp(r'^[a-zA-Z0-9_.]{3,20}$');
  static final _nameRx = RegExp(r"^[\p{L} '-]{2,}$", unicode: true);
  static final _emailRx = RegExp(r'^[\w.+-]+@([\w-]+\.)+[\w-]{2,}$');
  static final _phoneRx = RegExp(r'^\+?[0-9]{8,15}$');

  // Email
  static bool validateEmail(String? email) {
    final value = email?.trim() ?? '';
    return value.isNotEmpty && _emailRx.hasMatch(value);
  }

  static String? username(String? v) {
    final value = v?.trim() ?? '';
    if (value.isEmpty) return 'User name is required';
    return _usernameRx.hasMatch(value) ? null : 'This user name is not valid';
  }

  static String? name(String? v) {
    final value = v?.trim() ?? '';
    if (value.isEmpty) return 'Required';
    return _nameRx.hasMatch(value) ? null : 'Name is not valid';
  }

  static String? email(String? v) {
    final value = v?.trim() ?? '';
    if (value.isEmpty) return 'Email is required';
    return _emailRx.hasMatch(value) ? null : 'This Email is not valid';
  }

  static String? password(String? v) {
    final value = v ?? '';
    if (value.isEmpty) return 'Password is required';
    return value.length >= 8 ? null : 'Minimum 8 characters';
  }

  static String? confirmPassword(String? v, String password) {
    final value = v ?? '';
    if (value.isEmpty) return 'Confirm your password';
    return value == password ? null : 'Password not matched';
  }

  static String? phone(String? v) {
    final value = v?.trim() ?? '';
    if (value.isEmpty) return 'Phone number is required';
    return _phoneRx.hasMatch(value) ? null : 'Phone number is not valid';
  }
}
