/// Lightweight form validators used by the Contact feature.
class AppValidators {
  AppValidators._();

  static String? required(String? value, {String? message}) {
    if (value == null || value.trim().isEmpty) {
      return message ?? 'This field is required';
    }
    return null;
  }

  static String? email(String? value, {String? message}) {
    final error = required(value, message: message);
    if (error != null) return error;

    final emailRegex = RegExp(r'^[\w\.\-+]+@[\w\-]+(\.[\w\-]+)+$');
    if (!emailRegex.hasMatch(value!.trim())) {
      return message ?? 'Please enter a valid email address';
    }
    return null;
  }
}
