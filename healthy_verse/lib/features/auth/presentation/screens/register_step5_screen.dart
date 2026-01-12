import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/widgets.dart';

class RegisterStep5Screen extends StatefulWidget {
  const RegisterStep5Screen({super.key});

  @override
  State<RegisterStep5Screen> createState() => _RegisterStep5ScreenState();
}

class _RegisterStep5ScreenState extends State<RegisterStep5Screen> {
  final _weightController = TextEditingController();
  String _selectedUnit = 'kg';
  double _weightValue = 70.0;

  @override
  void dispose() {
    _weightController.dispose();
    super.dispose();
  }

  void _continue() {
    if (_weightController.text.isEmpty && _selectedUnit == 'kg') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your weight')),
      );
      return;
    }

    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    Navigator.pushNamed(
      context,
      AppRoutes.registerStep6,
      arguments: {
        ...?args,
        'weight': _selectedUnit == 'kg' ? _weightController.text : _weightValue.toString(),
        'weightUnit': _selectedUnit,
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
          gradient: isDark ? AppColors.darkBackgroundGradient : AppColors.lightBackgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              const CustomAppBar(title: AppStrings.createAccount),
              _buildProgressIndicator(5, 8, isDark),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSizes.paddingXXL),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Step 5 of 8',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: AppSizes.fontS,
                          color: AppColors.primaryGradientStart,
                          fontWeight: FontWeight.w600,
                        ),
                      ).animate().fadeIn(duration: 500.ms),
                      const SizedBox(height: 8),
                      Text(
                        'What\'s your weight?',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: AppSizes.fontXXL,
                          fontWeight: FontWeight.bold,
                          color: isDark ? AppColors.darkText : AppColors.lightText,
                        ),
                      ).animate().fadeIn(delay: 100.ms, duration: 500.ms),
                      const SizedBox(height: 8),
                      Text(
                        'This helps us track your fitness progress',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: AppSizes.fontM,
                          color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                        ),
                      ).animate().fadeIn(delay: 200.ms, duration: 500.ms),
                      const SizedBox(height: 30),

                      // Weight Icon
                      Center(
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [AppColors.weightColor.withOpacity(0.8), AppColors.weightColor],
                            ),
                            borderRadius: BorderRadius.circular(35),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.weightColor.withOpacity(0.4),
                                blurRadius: 25,
                                offset: const Offset(0, 12),
                              ),
                            ],
                          ),
                          child: const Icon(Icons.monitor_weight_rounded, size: 60, color: Colors.white),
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
                              _buildUnitButton('kg', isDark),
                              _buildUnitButton('lbs', isDark),
                            ],
                          ),
                        ),
                      ).animate().fadeIn(delay: 300.ms, duration: 500.ms),
                      const SizedBox(height: 30),

                      // Weight Input
                      CustomTextField(
                        label: 'Weight (${_selectedUnit})',
                        hint: 'Enter your weight',
                        controller: _weightController,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        validator: (value) => Validators.validateWeight(value, unit: _selectedUnit),
                        prefixIcon: Icon(
                          Icons.fitness_center_rounded,
                          color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                        ),
                        suffixIcon: Padding(
                          padding: const EdgeInsets.only(right: 16),
                          child: Text(
                            _selectedUnit,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: AppSizes.fontM,
                              color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                            ),
                          ),
                        ),
                      ).animate().fadeIn(delay: 400.ms, duration: 500.ms),

                      const SizedBox(height: 20),

                      // Weight Slider
                      GlassCard(
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Quick Select',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: AppSizes.fontS,
                                    color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                                  ),
                                ),
                                Text(
                                  '${_weightValue.toStringAsFixed(1)} ${_selectedUnit}',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: AppSizes.fontM,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.weightColor,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            SliderTheme(
                              data: SliderTheme.of(context).copyWith(
                                activeTrackColor: AppColors.weightColor,
                                inactiveTrackColor: AppColors.weightColor.withOpacity(0.2),
                                thumbColor: AppColors.weightColor,
                                overlayColor: AppColors.weightColor.withOpacity(0.2),
                                trackHeight: 6,
                              ),
                              child: Slider(
                                value: _weightValue,
                                min: _selectedUnit == 'kg' ? 30 : 66,
                                max: _selectedUnit == 'kg' ? 200 : 440,
                                onChanged: (value) {
                                  setState(() {
                                    _weightValue = value;
                                    _weightController.text = value.toStringAsFixed(1);
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                      ).animate().fadeIn(delay: 500.ms, duration: 500.ms),

                      const SizedBox(height: 60),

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

  Widget _buildUnitButton(String unit, bool isDark) {
    final isSelected = _selectedUnit == unit;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedUnit = unit;
          if (unit == 'lbs') {
            _weightValue = _weightValue * 2.20462;
          } else {
            _weightValue = _weightValue / 2.20462;
          }
          _weightController.text = _weightValue.toStringAsFixed(1);
        });
      },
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
