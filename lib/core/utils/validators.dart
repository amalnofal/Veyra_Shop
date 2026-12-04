abstract final class Validators {
  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static String? name(String? value) {
    if ((value ?? '').trim().length < 2) return 'Please enter your full name';
    return null;
  }

  static String? phone(String? value) {
    final text = (value ?? '').trim();
    if (text.isEmpty) return 'Please enter a phone number';
    final digits = text.replaceAll(RegExp(r'\D'), '');
    final validChars = RegExp(r'^\+?[\d\s\-()]+$').hasMatch(text);
    if (!validChars || digits.length < 8 || digits.length > 15) {
      return 'Enter a valid phone number';
    }
    return null;
  }

  /// A required text field: at least [minLength] characters after trimming.
  static String? Function(String?) required(
    String message, {
    int minLength = 3,
  }) {
    return (value) => (value ?? '').trim().length < minLength ? message : null;
  }

  static String? email(String? value) {
    final text = (value ?? '').trim();
    if (text.isEmpty) return 'Please enter your email';
    if (!_email.hasMatch(text)) return 'Enter a valid email address';
    return null;
  }

  static String? password(String? value) {
    final text = value ?? '';
    if (text.isEmpty) return 'Please enter your password';
    if (text.length < 6) return 'Use at least 6 characters';
    return null;
  }
}
