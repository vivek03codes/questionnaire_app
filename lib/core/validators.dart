class Validators {
  static final _phoneRegExp = RegExp(r'^\d{10}$');

  static String? validatePhone(String value) {
    if (value.isEmpty) return 'Phone number is required';
    if (!_phoneRegExp.hasMatch(value)) return 'Phone number must be exactly 10 digits';
    return null;
  }

  static String? validatePassword(String value) {
    if (value.isEmpty) return 'Password is required';
    if (value.length < 6) return 'Password must be at least 6 characters';
    return null;
  }
}
