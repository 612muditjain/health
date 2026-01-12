import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static LocalStorageService? _instance;
  static SharedPreferences? _preferences;

  static Future<LocalStorageService> getInstance() async {
    _instance ??= LocalStorageService();
    _preferences ??= await SharedPreferences.getInstance();
    return _instance!;
  }

  // Keys
  static const String keyIsFirstTime = 'is_first_time';
  static const String keyIsLoggedIn = 'is_logged_in';
  static const String keyUserData = 'user_data';
  static const String keyThemeMode = 'theme_mode';
  static const String keyWeightUnit = 'weight_unit';
  static const String keyHeightUnit = 'height_unit';
  static const String keyWaterGoal = 'water_goal';
  static const String keyStepsGoal = 'steps_goal';
  static const String keyWeightHistory = 'weight_history';
  static const String keyWaterHistory = 'water_history';
  static const String keyStepsHistory = 'steps_history';
  static const String keyVitalsHistory = 'vitals_history';
  static const String keyMenstrualData = 'menstrual_data';
  static const String keyNotifications = 'notifications';

  // First Time
  bool get isFirstTime => _preferences?.getBool(keyIsFirstTime) ?? true;
  Future<void> setFirstTime(bool value) async {
    await _preferences?.setBool(keyIsFirstTime, value);
  }

  // Login Status
  bool get isLoggedIn => _preferences?.getBool(keyIsLoggedIn) ?? false;
  Future<void> setLoggedIn(bool value) async {
    await _preferences?.setBool(keyIsLoggedIn, value);
  }

  // User Data
  Map<String, dynamic>? get userData {
    final data = _preferences?.getString(keyUserData);
    if (data != null) {
      return json.decode(data);
    }
    return null;
  }

  Future<void> setUserData(Map<String, dynamic> data) async {
    await _preferences?.setString(keyUserData, json.encode(data));
  }

  Future<void> clearUserData() async {
    await _preferences?.remove(keyUserData);
  }

  // Theme Mode
  int get themeMode => _preferences?.getInt(keyThemeMode) ?? 0;
  Future<void> setThemeMode(int value) async {
    await _preferences?.setInt(keyThemeMode, value);
  }

  // Weight Unit (kg or lbs)
  String get weightUnit => _preferences?.getString(keyWeightUnit) ?? 'kg';
  Future<void> setWeightUnit(String value) async {
    await _preferences?.setString(keyWeightUnit, value);
  }

  // Height Unit (cm or ft)
  String get heightUnit => _preferences?.getString(keyHeightUnit) ?? 'cm';
  Future<void> setHeightUnit(String value) async {
    await _preferences?.setString(keyHeightUnit, value);
  }

  // Water Goal (in ml)
  int get waterGoal => _preferences?.getInt(keyWaterGoal) ?? 2500;
  Future<void> setWaterGoal(int value) async {
    await _preferences?.setInt(keyWaterGoal, value);
  }

  // Steps Goal
  int get stepsGoal => _preferences?.getInt(keyStepsGoal) ?? 10000;
  Future<void> setStepsGoal(int value) async {
    await _preferences?.setInt(keyStepsGoal, value);
  }

  // Weight History
  List<Map<String, dynamic>> get weightHistory {
    final data = _preferences?.getString(keyWeightHistory);
    if (data != null) {
      return List<Map<String, dynamic>>.from(json.decode(data));
    }
    return [];
  }

  Future<void> addWeightEntry(Map<String, dynamic> entry) async {
    final history = weightHistory;
    history.add(entry);
    await _preferences?.setString(keyWeightHistory, json.encode(history));
  }

  Future<void> setWeightHistory(List<Map<String, dynamic>> history) async {
    await _preferences?.setString(keyWeightHistory, json.encode(history));
  }

  // Water History
  List<Map<String, dynamic>> get waterHistory {
    final data = _preferences?.getString(keyWaterHistory);
    if (data != null) {
      return List<Map<String, dynamic>>.from(json.decode(data));
    }
    return [];
  }

  Future<void> addWaterEntry(Map<String, dynamic> entry) async {
    final history = waterHistory;
    history.add(entry);
    await _preferences?.setString(keyWaterHistory, json.encode(history));
  }

  Future<void> setWaterHistory(List<Map<String, dynamic>> history) async {
    await _preferences?.setString(keyWaterHistory, json.encode(history));
  }

  // Steps History
  List<Map<String, dynamic>> get stepsHistory {
    final data = _preferences?.getString(keyStepsHistory);
    if (data != null) {
      return List<Map<String, dynamic>>.from(json.decode(data));
    }
    return [];
  }

  Future<void> addStepsEntry(Map<String, dynamic> entry) async {
    final history = stepsHistory;
    history.add(entry);
    await _preferences?.setString(keyStepsHistory, json.encode(history));
  }

  Future<void> setStepsHistory(List<Map<String, dynamic>> history) async {
    await _preferences?.setString(keyStepsHistory, json.encode(history));
  }

  // Vitals History
  List<Map<String, dynamic>> get vitalsHistory {
    final data = _preferences?.getString(keyVitalsHistory);
    if (data != null) {
      return List<Map<String, dynamic>>.from(json.decode(data));
    }
    return [];
  }

  Future<void> addVitalsEntry(Map<String, dynamic> entry) async {
    final history = vitalsHistory;
    history.add(entry);
    await _preferences?.setString(keyVitalsHistory, json.encode(history));
  }

  Future<void> setVitalsHistory(List<Map<String, dynamic>> history) async {
    await _preferences?.setString(keyVitalsHistory, json.encode(history));
  }

  // Menstrual Data
  Map<String, dynamic>? get menstrualData {
    final data = _preferences?.getString(keyMenstrualData);
    if (data != null) {
      return json.decode(data);
    }
    return null;
  }

  Future<void> setMenstrualData(Map<String, dynamic> data) async {
    await _preferences?.setString(keyMenstrualData, json.encode(data));
  }

  // Notifications
  List<Map<String, dynamic>> get notifications {
    final data = _preferences?.getString(keyNotifications);
    if (data != null) {
      return List<Map<String, dynamic>>.from(json.decode(data));
    }
    return [];
  }

  Future<void> addNotification(Map<String, dynamic> notification) async {
    final notifs = notifications;
    notifs.insert(0, notification);
    await _preferences?.setString(keyNotifications, json.encode(notifs));
  }

  Future<void> clearNotifications() async {
    await _preferences?.remove(keyNotifications);
  }

  // Clear All Data
  Future<void> clearAll() async {
    await _preferences?.clear();
  }

  // Logout
  Future<void> logout() async {
    await setLoggedIn(false);
    await clearUserData();
  }
}
