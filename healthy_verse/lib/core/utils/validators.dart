import '../constants/app_strings.dart';

class Validators {
  Validators._();

  // Email Validation (RFC 5322 Standard)
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.emailRequired;
    }
    
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9.!#$%&*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,253}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,253}[a-zA-Z0-9])?)*$',
    );
    
    if (!emailRegex.hasMatch(value)) {
      return AppStrings.invalidEmail;
    }
    
    return null;
  }

  // Password Validation (min 8 chars, uppercase, lowercase, number, special character)
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.passwordRequired;
    }
    
    if (value.length < 8) {
      return AppStrings.passwordTooShort;
    }
    
    final hasUppercase = value.contains(RegExp(r'[A-Z]'));
    final hasLowercase = value.contains(RegExp(r'[a-z]'));
    final hasDigit = value.contains(RegExp(r'[0-9]'));
    final hasSpecialChar = value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
    
    if (!hasUppercase || !hasLowercase || !hasDigit || !hasSpecialChar) {
      return AppStrings.passwordRequirements;
    }
    
    return null;
  }

  // Confirm Password Validation
  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return AppStrings.passwordRequired;
    }
    
    if (value != password) {
      return AppStrings.passwordsDoNotMatch;
    }
    
    return null;
  }

  // Name Validation
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.nameRequired;
    }
    
    if (value.length < 2) {
      return 'Name must be at least 2 characters';
    }
    
    final nameRegex = RegExp(r'^[a-zA-Z\s]+$');
    if (!nameRegex.hasMatch(value)) {
      return 'Name can only contain letters and spaces';
    }
    
    return null;
  }

  // Phone Validation (Country Based - Generic)
  static String? validatePhone(String? value, {String countryCode = '+91'}) {
    if (value == null || value.isEmpty) {
      return AppStrings.phoneRequired;
    }
    
    // Remove spaces and dashes
    final cleanedValue = value.replaceAll(RegExp(r'[\s-]'), '');
    
    // Country-specific validation
    switch (countryCode) {
      case '+91': // India
        if (!RegExp(r'^[6-9]\d{9}$').hasMatch(cleanedValue)) {
          return AppStrings.invalidPhone;
        }
        break;
      case '+1': // USA/Canada
        if (!RegExp(r'^\d{10}$').hasMatch(cleanedValue)) {
          return AppStrings.invalidPhone;
        }
        break;
      case '+44': // UK
        if (!RegExp(r'^[1-9]\d{9,10}$').hasMatch(cleanedValue)) {
          return AppStrings.invalidPhone;
        }
        break;
      default:
        // Generic validation for other countries
        if (!RegExp(r'^\d{7,15}$').hasMatch(cleanedValue)) {
          return AppStrings.invalidPhone;
        }
    }
    
    return null;
  }

  // OTP Validation (Numeric, 6 digits)
  static String? validateOTP(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.otpRequired;
    }
    
    if (!RegExp(r'^\d{6}$').hasMatch(value)) {
      return AppStrings.invalidOTP;
    }
    
    return null;
  }

  // Height Validation
  static String? validateHeight(String? value, {String unit = 'cm'}) {
    if (value == null || value.isEmpty) {
      return AppStrings.heightRequired;
    }
    
    final height = double.tryParse(value);
    if (height == null) {
      return 'Please enter a valid number';
    }
    
    if (unit == 'cm') {
      if (height < 50 || height > 300) {
        return 'Height must be between 50 and 300 cm';
      }
    } else if (unit == 'ft') {
      if (height < 1.5 || height > 10) {
        return 'Height must be between 1.5 and 10 ft';
      }
    }
    
    return null;
  }

  // Weight Validation
  static String? validateWeight(String? value, {String unit = 'kg'}) {
    if (value == null || value.isEmpty) {
      return AppStrings.weightRequired;
    }
    
    final weight = double.tryParse(value);
    if (weight == null) {
      return 'Please enter a valid number';
    }
    
    if (unit == 'kg') {
      if (weight < 20 || weight > 500) {
        return 'Weight must be between 20 and 500 kg';
      }
    } else if (unit == 'lbs') {
      if (weight < 44 || weight > 1100) {
        return 'Weight must be between 44 and 1100 lbs';
      }
    }
    
    return null;
  }

  // Date of Birth Validation
  static String? validateDateOfBirth(DateTime? value) {
    if (value == null) {
      return AppStrings.dobRequired;
    }
    
    final now = DateTime.now();
    final age = now.year - value.year;
    
    if (age < 13) {
      return 'You must be at least 13 years old';
    }
    
    if (age > 120) {
      return 'Please enter a valid date of birth';
    }
    
    return null;
  }

  // Generic Required Field Validation
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  // Blood Pressure Validation
  static String? validateBloodPressure(String? systolic, String? diastolic) {
    if (systolic == null || systolic.isEmpty) {
      return 'Systolic pressure is required';
    }
    if (diastolic == null || diastolic.isEmpty) {
      return 'Diastolic pressure is required';
    }
    
    final sys = int.tryParse(systolic);
    final dia = int.tryParse(diastolic);
    
    if (sys == null || dia == null) {
      return 'Please enter valid numbers';
    }
    
    if (sys < 70 || sys > 250) {
      return 'Systolic must be between 70 and 250';
    }
    
    if (dia < 40 || dia > 150) {
      return 'Diastolic must be between 40 and 150';
    }
    
    if (sys <= dia) {
      return 'Systolic must be greater than diastolic';
    }
    
    return null;
  }

  // Blood Sugar Validation
  static String? validateBloodSugar(String? value) {
    if (value == null || value.isEmpty) {
      return 'Blood sugar level is required';
    }
    
    final sugar = double.tryParse(value);
    if (sugar == null) {
      return 'Please enter a valid number';
    }
    
    if (sugar < 20 || sugar > 600) {
      return 'Blood sugar must be between 20 and 600 mg/dL';
    }
    
    return null;
  }

  // Heart Rate Validation
  static String? validateHeartRate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Heart rate is required';
    }
    
    final rate = int.tryParse(value);
    if (rate == null) {
      return 'Please enter a valid number';
    }
    
    if (rate < 30 || rate > 250) {
      return 'Heart rate must be between 30 and 250 bpm';
    }
    
    return null;
  }

  // Water Intake Validation
  static String? validateWaterIntake(String? value) {
    if (value == null || value.isEmpty) {
      return 'Water intake is required';
    }
    
    final intake = int.tryParse(value);
    if (intake == null) {
      return 'Please enter a valid number';
    }
    
    if (intake < 0 || intake > 10000) {
      return 'Water intake must be between 0 and 10000 ml';
    }
    
    return null;
  }

  // Steps Validation
  static String? validateSteps(String? value) {
    if (value == null || value.isEmpty) {
      return 'Steps count is required';
    }
    
    final steps = int.tryParse(value);
    if (steps == null) {
      return 'Please enter a valid number';
    }
    
    if (steps < 0 || steps > 100000) {
      return 'Steps must be between 0 and 100,000';
    }
    
    return null;
  }
}
