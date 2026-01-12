import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/widgets.dart';

class RegisterStep4Screen extends StatefulWidget {
  const RegisterStep4Screen({super.key});

  @override
  State<RegisterStep4Screen> createState() => _RegisterStep4ScreenState();
}

class _RegisterStep4ScreenState extends State<RegisterStep4Screen> {
  final _heightController = TextEditingController();
  String _selectedUnit = 'cm';
  int _feetValue = 5;
  int _inchesValue = 6;

  @override
  void dispose() {
    _heightController.dispose();
    super.dispose();
  }

  void _continue() {
    String heightValue;
    if (_selectedUnit == 'cm') {
      if (_heightController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please enter your height')),
        );
        return;
      }
      heightValue = _heightController.text;
    } else {
      heightValue = '${_feetValue}\'${_inchesValue}"';
    }

    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    Navigator.pushNamed(
      context,
      AppRoutes.registerStep5,
      arguments: {...?args, 'height': heightValue, 'heightUnit': _selectedUnit},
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
              _buildProgressIndicator(4, 8, isDark),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSizes.paddingXXL),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Step 4 of 8',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: AppSizes.fontS,
                          color: AppColors.primaryGradientStart,
                          fontWeight: FontWeight.w600,
                        ),
                      ).animate().fadeIn(duration: 500.ms),
                      const SizedBox(height: 8),
                      Text(
                        'What\'s your height?',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: AppSizes.fontXXL,
                          fontWeight: FontWeight.bold,
                          color: isDark ? AppColors.darkText : AppColors.lightText,
                        ),
                      ).animate().fadeIn(delay: 100.ms, duration: 500.ms),
                      const SizedBox(height: 8),
                      Text(
                        'This helps us calculate your BMI accurately',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: AppSizes.fontM,
                          color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                        ),
                      ).animate().fadeIn(delay: 200.ms, duration: 500.ms),
                      const SizedBox(height: 30),

                      // Height Icon
                      Center(
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            gradient: AppColors.secondaryGradient,
                            borderRadius: BorderRadius.circular(35),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.secondaryGradientStart.withOpacity(0.4),
                                blurRadius: 25,
                                offset: const Offset(0, 12),
                              ),
                            ],
                          ),
                          child: const Icon(Icons.height_rounded, size: 60, color: Colors.white),
                        ).animate().scale(
                          begin: const Offset(0.5, 0.5),
                          end: const Offset(1, 1),
                          duration: 600.ms,
                          curve: Curves.elasticOut,
                        ),
                      ),
                      const SizedBox(height: 40),

                      // Unit Toggle
                      Center(
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: isDark ? AppColors.darkCard : AppColors.lightSurface,
                            borderRadius: BorderRadius.circular(AppSizes.radiusL),
                            border: Border.all(color: isDark ? AppColors.darkDivider : AppColors.lightDivider),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _buildUnitButton('cm', isDark),
                              _buildUnitButton('ft', isDark),
                            ],
                          ),
                        ),
                      ).animate().fadeIn(delay: 300.ms, duration: 500.ms),
                      const SizedBox(height: 30),

                      // Height Input
                      if (_selectedUnit == 'cm')
                        CustomTextField(
                          label: 'Height (cm)',
                          hint: 'Enter your height in cm',
                          controller: _heightController,
                          keyboardType: TextInputType.number,
                          validator: (value) => Validators.validateHeight(value, unit: 'cm'),
                          prefixIcon: Icon(
                            Icons.straighten_rounded,
                            color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                          ),
                          suffixIcon: Padding(
                            padding: const EdgeInsets.only(right: 16),
                            child: Text(
                              'cm',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: AppSizes.fontM,
                                color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                              ),
                            ),
                          ),
                        ).animate().fadeIn(delay: 400.ms, duration: 500.ms)
                      else
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Feet',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: AppSizes.fontS,
                                      fontWeight: FontWeight.w600,
                                      color: isDark ? AppColors.darkText : AppColors.lightText,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  _buildNumberPicker(
                                    value: _feetValue,
                                    min: 3,
                                    max: 8,
                                    onChanged: (v) => setState(() => _feetValue = v),
                                    isDark: isDark,
                                    suffix: 'ft',
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Inches',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: AppSizes.fontS,
                                      fontWeight: FontWeight.w600,
                                      color: isDark ? AppColors.darkText : AppColors.lightText,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  _buildNumberPicker(
                                    value: _inchesValue,
                                    min: 0,
                                    max: 11,
                                    onChanged: (v) => setState(() => _inchesValue = v),
                                    isDark: isDark,
                                    suffix: 'in',
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ).animate().fadeIn(delay: 400.ms, duration: 500.ms),

                      const SizedBox(height: 60),

                      CustomButton(
                        text: AppStrings.continueText,
                        onPressed: _continue,
                        icon: const Icon(Icons.arrow_forward_rounded, color: Colors.white),
                        iconAfterText: true,
                      ).animate().fadeIn(delay: 500.ms, duration: 500.ms),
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

  Widget _buildUnitButton(String unit, bool isDark) {
    final isSelected = _selectedUnit == unit;
    return GestureDetector(
      onTap: () => setState(() => _selectedUnit = unit),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
        decoration: BoxDecoration(
          gradient: isSelected ? AppColors.primaryGradient : null,
          borderRadius: BorderRadius.circular(AppSizes.radiusM),
        ),
        child: Text(
          unit.toUpperCase(),
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: AppSizes.fontM,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : (isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary),
          ),
        ),
      ),
    );
  }

  Widget _buildNumberPicker({
    required int value,
    required int min,
    required int max,
    required Function(int) onChanged,
    required bool isDark,
    required String suffix,
  }) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: value > min ? () => onChanged(value - 1) : null,
            icon: Icon(
              Icons.remove_rounded,
              color: value > min ? AppColors.primaryGradientStart : (isDark ? AppColors.darkDivider : AppColors.lightDivider),
            ),
          ),
          Text(
            '$value $suffix',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: AppSizes.fontXXL,
              fontWeight: FontWeight.bold,
              color: isDark ? AppColors.darkText : AppColors.lightText,
            ),
          ),
          IconButton(
            onPressed: value < max ? () => onChanged(value + 1) : null,
            icon: Icon(
              Icons.add_rounded,
              color: value < max ? AppColors.primaryGradientStart : (isDark ? AppColors.darkDivider : AppColors.lightDivider),
            ),
          ),
        ],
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
