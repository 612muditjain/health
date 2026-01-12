import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/constants.dart';

class AppTheme {
  AppTheme._();

  // Light Theme
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: AppColors.primaryGradientStart,
    scaffoldBackgroundColor: AppColors.lightBackground,
    fontFamily: 'Poppins',
    
    colorScheme: const ColorScheme.light(
      primary: AppColors.primaryGradientStart,
      secondary: AppColors.secondaryGradientStart,
      surface: AppColors.lightSurface,
      error: AppColors.error,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: AppColors.lightText,
      onError: Colors.white,
    ),
    
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: Colors.transparent,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
      iconTheme: IconThemeData(color: AppColors.lightText),
      titleTextStyle: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontXL,
        fontWeight: FontWeight.w600,
        color: AppColors.lightText,
      ),
    ),
    
    cardTheme: CardTheme(
      elevation: 0,
      color: AppColors.lightCard,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusXL),
      ),
    ),
    
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: AppColors.primaryGradientStart,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, AppSizes.buttonHeightL),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusL),
        ),
        textStyle: const TextStyle(
          fontFamily: 'Poppins',
          fontSize: AppSizes.fontL,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primaryGradientStart,
        minimumSize: const Size(double.infinity, AppSizes.buttonHeightL),
        side: const BorderSide(color: AppColors.primaryGradientStart, width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusL),
        ),
        textStyle: const TextStyle(
          fontFamily: 'Poppins',
          fontSize: AppSizes.fontL,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primaryGradientStart,
        textStyle: const TextStyle(
          fontFamily: 'Poppins',
          fontSize: AppSizes.fontM,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
    
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.lightSurface,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSizes.paddingL,
        vertical: AppSizes.paddingL,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusL),
        borderSide: const BorderSide(color: AppColors.lightDivider),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusL),
        borderSide: const BorderSide(color: AppColors.lightDivider),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusL),
        borderSide: const BorderSide(color: AppColors.primaryGradientStart, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusL),
        borderSide: const BorderSide(color: AppColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusL),
        borderSide: const BorderSide(color: AppColors.error, width: 2),
      ),
      hintStyle: const TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.lightTextSecondary,
        fontSize: AppSizes.fontM,
      ),
      labelStyle: const TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.lightTextSecondary,
        fontSize: AppSizes.fontM,
      ),
      errorStyle: const TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.error,
        fontSize: AppSizes.fontS,
      ),
    ),
    
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.lightSurface,
      selectedItemColor: AppColors.primaryGradientStart,
      unselectedItemColor: AppColors.lightTextSecondary,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
      selectedLabelStyle: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontS,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontS,
      ),
    ),
    
    drawerTheme: const DrawerThemeData(
      backgroundColor: AppColors.lightSurface,
    ),
    
    dividerTheme: const DividerThemeData(
      color: AppColors.lightDivider,
      thickness: 1,
    ),
    
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontDisplay,
        fontWeight: FontWeight.bold,
        color: AppColors.lightText,
      ),
      displayMedium: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontHuge,
        fontWeight: FontWeight.bold,
        color: AppColors.lightText,
      ),
      displaySmall: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontXXXL,
        fontWeight: FontWeight.bold,
        color: AppColors.lightText,
      ),
      headlineLarge: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontXXL,
        fontWeight: FontWeight.w600,
        color: AppColors.lightText,
      ),
      headlineMedium: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontXL,
        fontWeight: FontWeight.w600,
        color: AppColors.lightText,
      ),
      headlineSmall: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontL,
        fontWeight: FontWeight.w600,
        color: AppColors.lightText,
      ),
      titleLarge: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontL,
        fontWeight: FontWeight.w500,
        color: AppColors.lightText,
      ),
      titleMedium: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontM,
        fontWeight: FontWeight.w500,
        color: AppColors.lightText,
      ),
      titleSmall: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontS,
        fontWeight: FontWeight.w500,
        color: AppColors.lightText,
      ),
      bodyLarge: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontL,
        fontWeight: FontWeight.normal,
        color: AppColors.lightText,
      ),
      bodyMedium: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontM,
        fontWeight: FontWeight.normal,
        color: AppColors.lightText,
      ),
      bodySmall: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontS,
        fontWeight: FontWeight.normal,
        color: AppColors.lightTextSecondary,
      ),
      labelLarge: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontM,
        fontWeight: FontWeight.w500,
        color: AppColors.lightText,
      ),
      labelMedium: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontS,
        fontWeight: FontWeight.w500,
        color: AppColors.lightTextSecondary,
      ),
      labelSmall: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontXS,
        fontWeight: FontWeight.w500,
        color: AppColors.lightTextSecondary,
      ),
    ),
  );

  // Dark Theme
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: AppColors.primaryGradientStart,
    scaffoldBackgroundColor: AppColors.darkBackground,
    fontFamily: 'Poppins',
    
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primaryGradientStart,
      secondary: AppColors.secondaryGradientStart,
      surface: AppColors.darkSurface,
      error: AppColors.error,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: AppColors.darkText,
      onError: Colors.white,
    ),
    
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: Colors.transparent,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      iconTheme: IconThemeData(color: AppColors.darkText),
      titleTextStyle: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontXL,
        fontWeight: FontWeight.w600,
        color: AppColors.darkText,
      ),
    ),
    
    cardTheme: CardTheme(
      elevation: 0,
      color: AppColors.darkCard,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusXL),
      ),
    ),
    
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: AppColors.primaryGradientStart,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, AppSizes.buttonHeightL),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusL),
        ),
        textStyle: const TextStyle(
          fontFamily: 'Poppins',
          fontSize: AppSizes.fontL,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primaryGradientStart,
        minimumSize: const Size(double.infinity, AppSizes.buttonHeightL),
        side: const BorderSide(color: AppColors.primaryGradientStart, width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusL),
        ),
        textStyle: const TextStyle(
          fontFamily: 'Poppins',
          fontSize: AppSizes.fontL,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primaryGradientStart,
        textStyle: const TextStyle(
          fontFamily: 'Poppins',
          fontSize: AppSizes.fontM,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
    
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.darkCard,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSizes.paddingL,
        vertical: AppSizes.paddingL,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusL),
        borderSide: const BorderSide(color: AppColors.darkDivider),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusL),
        borderSide: const BorderSide(color: AppColors.darkDivider),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusL),
        borderSide: const BorderSide(color: AppColors.primaryGradientStart, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusL),
        borderSide: const BorderSide(color: AppColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusL),
        borderSide: const BorderSide(color: AppColors.error, width: 2),
      ),
      hintStyle: const TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.darkTextSecondary,
        fontSize: AppSizes.fontM,
      ),
      labelStyle: const TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.darkTextSecondary,
        fontSize: AppSizes.fontM,
      ),
      errorStyle: const TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.error,
        fontSize: AppSizes.fontS,
      ),
    ),
    
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.darkSurface,
      selectedItemColor: AppColors.primaryGradientStart,
      unselectedItemColor: AppColors.darkTextSecondary,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
      selectedLabelStyle: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontS,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontS,
      ),
    ),
    
    drawerTheme: const DrawerThemeData(
      backgroundColor: AppColors.darkSurface,
    ),
    
    dividerTheme: const DividerThemeData(
      color: AppColors.darkDivider,
      thickness: 1,
    ),
    
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontDisplay,
        fontWeight: FontWeight.bold,
        color: AppColors.darkText,
      ),
      displayMedium: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontHuge,
        fontWeight: FontWeight.bold,
        color: AppColors.darkText,
      ),
      displaySmall: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontXXXL,
        fontWeight: FontWeight.bold,
        color: AppColors.darkText,
      ),
      headlineLarge: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontXXL,
        fontWeight: FontWeight.w600,
        color: AppColors.darkText,
      ),
      headlineMedium: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontXL,
        fontWeight: FontWeight.w600,
        color: AppColors.darkText,
      ),
      headlineSmall: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontL,
        fontWeight: FontWeight.w600,
        color: AppColors.darkText,
      ),
      titleLarge: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontL,
        fontWeight: FontWeight.w500,
        color: AppColors.darkText,
      ),
      titleMedium: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontM,
        fontWeight: FontWeight.w500,
        color: AppColors.darkText,
      ),
      titleSmall: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontS,
        fontWeight: FontWeight.w500,
        color: AppColors.darkText,
      ),
      bodyLarge: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontL,
        fontWeight: FontWeight.normal,
        color: AppColors.darkText,
      ),
      bodyMedium: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontM,
        fontWeight: FontWeight.normal,
        color: AppColors.darkText,
      ),
      bodySmall: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontS,
        fontWeight: FontWeight.normal,
        color: AppColors.darkTextSecondary,
      ),
      labelLarge: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontM,
        fontWeight: FontWeight.w500,
        color: AppColors.darkText,
      ),
      labelMedium: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontS,
        fontWeight: FontWeight.w500,
        color: AppColors.darkTextSecondary,
      ),
      labelSmall: TextStyle(
        fontFamily: 'Poppins',
        fontSize: AppSizes.fontXS,
        fontWeight: FontWeight.w500,
        color: AppColors.darkTextSecondary,
      ),
    ),
  );
}
