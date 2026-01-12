import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../shared/widgets/widgets.dart';

class RegisterStep2Screen extends StatefulWidget {
  const RegisterStep2Screen({super.key});

  @override
  State<RegisterStep2Screen> createState() => _RegisterStep2ScreenState();
}

class _RegisterStep2ScreenState extends State<RegisterStep2Screen> {
  DateTime? _selectedDate;

  void _continue() {
    if (_selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select your date of birth')),
      );
      return;
    }

    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    Navigator.pushNamed(
      context,
      AppRoutes.registerStep3,
      arguments: {
        ...?args,
        'dateOfBirth': _selectedDate!.toIso8601String(),
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: size.width,
        height: size.height,
        decoration: BoxDecoration(
          gradient: isDark
              ? AppColors.darkBackgroundGradient
              : AppColors.lightBackgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              const CustomAppBar(title: AppStrings.createAccount),
              _buildProgressIndicator(2, 8, isDark),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSizes.paddingXXL),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Step 2 of 8',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: AppSizes.fontS,
                          color: AppColors.primaryGradientStart,
                          fontWeight: FontWeight.w600,
                        ),
                      ).animate().fadeIn(duration: 500.ms),
                      const SizedBox(height: 8),
                      Text(
                        'When were you born?',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: AppSizes.fontXXL,
                          fontWeight: FontWeight.bold,
                          color: isDark ? AppColors.darkText : AppColors.lightText,
                        ),
                      ).animate().fadeIn(delay: 100.ms, duration: 500.ms),
                      const SizedBox(height: 8),
                      Text(
                        'This helps us personalize your health recommendations',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: AppSizes.fontM,
                          color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                        ),
                      ).animate().fadeIn(delay: 200.ms, duration: 500.ms),
                      const SizedBox(height: 40),
                      
                      // Date Picker Illustration
                      Center(
                        child: Container(
                          width: 150,
                          height: 150,
                          decoration: BoxDecoration(
                            gradient: AppColors.primaryGradient,
                            borderRadius: BorderRadius.circular(40),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primaryGradientStart.withOpacity(0.4),
                                blurRadius: 30,
                                offset: const Offset(0, 15),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.cake_rounded,
                            size: 70,
                            color: Colors.white,
                          ),
                        ).animate().scale(
                          begin: const Offset(0.5, 0.5),
                          end: const Offset(1, 1),
                          duration: 600.ms,
                          curve: Curves.elasticOut,
                        ),
                      ),
                      
                      const SizedBox(height: 40),
                      
                      CustomDatePicker(
                        label: AppStrings.dateOfBirth,
                        hint: 'Select your date of birth',
                        selectedDate: _selectedDate,
                        firstDate: DateTime(1900),
                        lastDate: DateTime.now().subtract(const Duration(days: 365 * 13)),
                        onDateSelected: (date) {
                          setState(() => _selectedDate = date);
                        },
                      ).animate().fadeIn(delay: 300.ms, duration: 500.ms),
                      
                      if (_selectedDate != null) ...[
                        const SizedBox(height: 20),
                        Center(
                          child: GlassCard(
                            padding: const EdgeInsets.all(AppSizes.paddingL),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.info_outline_rounded,
                                  color: AppColors.primaryGradientStart,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'You are ${_calculateAge(_selectedDate!)} years old',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: AppSizes.fontM,
                                    color: isDark ? AppColors.darkText : AppColors.lightText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ).animate().fadeIn(duration: 300.ms),
                      ],
                      
                      const SizedBox(height: 60),
                      
                      CustomButton(
                        text: AppStrings.continueText,
                        onPressed: _continue,
                        icon: const Icon(Icons.arrow_forward_rounded, color: Colors.white),
                        iconAfterText: true,
                      ).animate().fadeIn(delay: 400.ms, duration: 500.ms),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  int _calculateAge(DateTime birthDate) {
    final now = DateTime.now();
    int age = now.year - birthDate.year;
    if (now.month < birthDate.month || (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }
    return age;
  }

  Widget _buildProgressIndicator(int current, int total, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingXXL, vertical: AppSizes.paddingM),
      child: Row(
        children: List.generate(total, (index) {
          final isCompleted = index < current;
          return Expanded(
            child: Container(
              height: 4,
              margin: EdgeInsets.only(right: index < total - 1 ? 4 : 0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                gradient: isCompleted ? AppColors.primaryGradient : null,
                color: isCompleted ? null : (isDark ? AppColors.darkDivider : AppColors.lightDivider),
              ),
            ),
          );
        }),
      ),
    );
  }
}
