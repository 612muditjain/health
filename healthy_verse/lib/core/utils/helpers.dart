import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../constants/app_strings.dart';

class Helpers {
  Helpers._();

  // Get Greeting based on time
  static String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return AppStrings.goodMorning;
    } else if (hour < 17) {
      return AppStrings.goodAfternoon;
    } else {
      return AppStrings.goodEvening;
    }
  }

  // Format Date
  static String formatDate(DateTime date, {String format = 'dd MMM yyyy'}) {
    return DateFormat(format).format(date);
  }

  // Format Time
  static String formatTime(DateTime time, {bool is24Hour = false}) {
    return DateFormat(is24Hour ? 'HH:mm' : 'hh:mm a').format(time);
  }

  // Format DateTime
  static String formatDateTime(DateTime dateTime) {
    return DateFormat('dd MMM yyyy, hh:mm a').format(dateTime);
  }

  // Calculate Age
  static int calculateAge(DateTime birthDate) {
    final now = DateTime.now();
    int age = now.year - birthDate.year;
    if (now.month < birthDate.month ||
        (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }
    return age;
  }

  // Calculate BMI
  static double calculateBMI(double weightKg, double heightCm) {
    final heightM = heightCm / 100;
    return weightKg / (heightM * heightM);
  }

  // Get BMI Category
  static String getBMICategory(double bmi) {
    if (bmi < 18.5) {
      return 'Underweight';
    } else if (bmi < 25) {
      return 'Normal';
    } else if (bmi < 30) {
      return 'Overweight';
    } else {
      return 'Obese';
    }
  }

  // Get BMI Color
  static Color getBMIColor(double bmi) {
    if (bmi < 18.5) {
      return Colors.blue;
    } else if (bmi < 25) {
      return Colors.green;
    } else if (bmi < 30) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  // Convert Height (cm to ft)
  static String cmToFeet(double cm) {
    final totalInches = cm / 2.54;
    final feet = (totalInches / 12).floor();
    final inches = (totalInches % 12).round();
    return "$feet'$inches\"";
  }

  // Convert Height (ft to cm)
  static double feetToCm(int feet, int inches) {
    return (feet * 12 + inches) * 2.54;
  }

  // Convert Weight (kg to lbs)
  static double kgToLbs(double kg) {
    return kg * 2.20462;
  }

  // Convert Weight (lbs to kg)
  static double lbsToKg(double lbs) {
    return lbs / 2.20462;
  }

  // Format Number with Commas
  static String formatNumber(num number) {
    return NumberFormat('#,###').format(number);
  }

  // Format Decimal
  static String formatDecimal(double number, {int decimals = 1}) {
    return number.toStringAsFixed(decimals);
  }

  // Get Blood Pressure Status
  static String getBloodPressureStatus(int systolic, int diastolic) {
    if (systolic < 120 && diastolic < 80) {
      return 'Normal';
    } else if (systolic < 130 && diastolic < 80) {
      return 'Elevated';
    } else if (systolic < 140 || diastolic < 90) {
      return 'High (Stage 1)';
    } else if (systolic >= 140 || diastolic >= 90) {
      return 'High (Stage 2)';
    } else if (systolic > 180 || diastolic > 120) {
      return 'Crisis';
    }
    return 'Unknown';
  }

  // Get Blood Pressure Color
  static Color getBloodPressureColor(int systolic, int diastolic) {
    if (systolic < 120 && diastolic < 80) {
      return Colors.green;
    } else if (systolic < 130 && diastolic < 80) {
      return Colors.yellow.shade700;
    } else if (systolic < 140 || diastolic < 90) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  // Get Blood Sugar Status
  static String getBloodSugarStatus(double value, {bool isFasting = true}) {
    if (isFasting) {
      if (value < 70) return 'Low';
      if (value < 100) return 'Normal';
      if (value < 126) return 'Pre-diabetic';
      return 'Diabetic';
    } else {
      if (value < 70) return 'Low';
      if (value < 140) return 'Normal';
      if (value < 200) return 'Pre-diabetic';
      return 'Diabetic';
    }
  }

  // Get Heart Rate Zone
  static String getHeartRateZone(int heartRate, int age) {
    final maxHR = 220 - age;
    final percentage = (heartRate / maxHR) * 100;
    
    if (percentage < 50) return 'Resting';
    if (percentage < 60) return 'Very Light';
    if (percentage < 70) return 'Light';
    if (percentage < 80) return 'Moderate';
    if (percentage < 90) return 'Hard';
    return 'Maximum';
  }

  // Calculate Calories Burned from Steps
  static int calculateCaloriesFromSteps(int steps, double weightKg) {
    // Average: 0.04 calories per step per kg of body weight
    return (steps * 0.04 * weightKg / 70).round();
  }

  // Calculate Distance from Steps (in km)
  static double calculateDistanceFromSteps(int steps, {double strideLength = 0.762}) {
    // Average stride length is 0.762 meters (2.5 feet)
    return (steps * strideLength) / 1000;
  }

  // Get Water Intake Recommendation (in ml)
  static int getWaterRecommendation(double weightKg) {
    // General recommendation: 30-35 ml per kg of body weight
    return (weightKg * 33).round();
  }

  // Show Snackbar
  static void showSnackBar(BuildContext context, String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  // Show Loading Dialog
  static void showLoadingDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  // Hide Loading Dialog
  static void hideLoadingDialog(BuildContext context) {
    Navigator.of(context).pop();
  }

  // Get Day Name
  static String getDayName(int weekday) {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[weekday - 1];
  }

  // Get Month Name
  static String getMonthName(int month) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months[month - 1];
  }

  // Check if Same Day
  static bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  // Get Start of Week
  static DateTime getStartOfWeek(DateTime date) {
    return date.subtract(Duration(days: date.weekday - 1));
  }

  // Get End of Week
  static DateTime getEndOfWeek(DateTime date) {
    return date.add(Duration(days: 7 - date.weekday));
  }
}
