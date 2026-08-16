class Validators {
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your full name';
    }

    final name = value.trim();

    if (name.length < 2) {
      return 'Name must contain at least 2 characters';
    }

    final nameRegex = RegExp(r'^[a-zA-Z\s]+$');

    if (!nameRegex.hasMatch(name)) {
      return 'Name must contain letters only';
    }

    return null;
  }

  static String? validateContact(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your contact number';
    }

    final phoneRegex = RegExp(r'^[0-9]{10}$');

    if (!phoneRegex.hasMatch(value.trim())) {
      return 'Enter a valid 10-digit contact number';
    }

    return null;
  }

  static String? validateChurchGroup(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please select your church group';
    }

    return null;
  }
}