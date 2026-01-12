import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../shared/widgets/widgets.dart';

class RegisterStep3Screen extends StatefulWidget {
  const RegisterStep3Screen({super.key});

  @override
  State<RegisterStep3Screen> createState() => _RegisterStep3ScreenState();
}

class _RegisterStep3ScreenState extends State<RegisterStep3Screen> {
  String? _selectedGender;

  final List<GenderOption> _genders = [
    GenderOption(value: 'male', label: 'Male', icon: Icons.male_rounded, color: Colors.blue),
    GenderOption(value: 'female', label: 'Female', icon: Icons.female_rounded, color: Colors.pink),
    GenderOption(value: 'other', label: 'Other', icon: Icons.transgender_rounded, color: Colors.purple),
  ];

  void _continue() {
    if (_selectedGender == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select your gender')),
      );
      return;
    }

    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    Navigator.pushNamed(
      context,
      AppRoutes.registerStep4,
      arguments: {...?args, 'gender': _selectedGender},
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
          gradient: isDark ? AppColors.darkBackgroundGradient : AppColors.lightBackgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              const CustomAppBar(title: AppStrings.createAccount),
              _buildProgressIndicator(3, 8, isDark),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSizes.paddingXXL),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Step 3 of 8',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: AppSizes.fontS,
                          color: AppColors.primaryGradientStart,
                          fontWeight: FontWeight.w600,
                        ),
                      ).animate().fadeIn(duration: 500.ms),
                      const SizedBox(height: 8),
                      Text(
                        'What\'s your gender?',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: AppSizes.fontXXL,
                          fontWeight: FontWeight.bold,
                          color: isDark ? AppColors.darkText : AppColors.lightText,
                        ),
                      ).animate().fadeIn(delay: 100.ms, duration: 500.ms),
                      const SizedBox(height: 8),
                      Text(
                        'This helps us provide accurate health insights',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: AppSizes.fontM,
                          color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                        ),
                      ).animate().fadeIn(delay: 200.ms, duration: 500.ms),
                      const SizedBox(height: 50),
                      
                      ...List.generate(_genders.length, (index) {
                        final gender = _genders[index];
                        final isSelected = _selectedGender == gender.value;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: GestureDetector(
                            onTap: () => setState(() => _selectedGender = gender.value),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                gradient: isSelected
                                    ? LinearGradient(
                                        colors: [gender.color.withOpacity(0.2), gender.color.withOpacity(0.1)],
                                      )
                                    : null,
                                color: isSelected ? null : (isDark ? AppColors.darkCard : AppColors.lightSurface),
                                borderRadius: BorderRadius.circular(AppSizes.radiusXL),
                                border: Border.all(
                                  color: isSelected ? gender.color : (isDark ? AppColors.darkDivider : AppColors.lightDivider),
                                  width: isSelected ? 2 : 1,
                                ),
                                boxShadow: isSelected
                                    ? [BoxShadow(color: gender.color.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10))]
                                    : null,
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 60,
                                    height: 60,
                                    decoration: BoxDecoration(
                                      color: gender.color.withOpacity(isSelected ? 0.2 : 0.1),
                                      borderRadius: BorderRadius.circular(AppSizes.radiusL),
                                    ),
                                    child: Icon(gender.icon, color: gender.color, size: 30),
                                  ),
                                  const SizedBox(width: 20),
                                  Expanded(
                                    child: Text(
                                      gender.label,
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: AppSizes.fontL,
                                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                                        color: isDark ? AppColors.darkText : AppColors.lightText,
                                      ),
                                    ),
                                  ),
                                  AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: isSelected ? gender.color : Colors.transparent,
                                      border: Border.all(
                                        color: isSelected ? gender.color : (isDark ? AppColors.darkDivider : AppColors.lightDivider),
                                        width: 2,
                                      ),
                                    ),
                                    child: isSelected
                                        ? const Icon(Icons.check_rounded, color: Colors.white, size: 18)
                                        : null,
                                  ),
                                ],
                              ),
                            ),
                          ).animate().fadeIn(delay: Duration(milliseconds: 300 + (index * 100)), duration: 500.ms),
                        );
                      }),
                      
                      const SizedBox(height: 40),
                      
                      CustomButton(
                        text: AppStrings.continueText,
                        onPressed: _continue,
                        icon: const Icon(Icons.arrow_forward_rounded, color: Colors.white),
                        iconAfterText: true,
                      ).animate().fadeIn(delay: 600.ms, duration: 500.ms),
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

class GenderOption {
  final String value;
  final String label;
  final IconData icon;
  final Color color;

  GenderOption({required this.value, required this.label, required this.icon, required this.color});
}
