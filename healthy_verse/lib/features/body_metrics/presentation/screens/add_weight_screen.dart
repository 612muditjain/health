import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/services/local_storage_service.dart';
import '../../../../shared/widgets/widgets.dart';

class AddWeightScreen extends StatefulWidget {
  const AddWeightScreen({super.key});

  @override
  State<AddWeightScreen> createState() => _AddWeightScreenState();
}

class _AddWeightScreenState extends State<AddWeightScreen> {
  final _weightController = TextEditingController();
  String _unit = 'kg';
  DateTime _selectedDate = DateTime.now();
  bool _isLoading = false;

  @override
  void dispose() {
    _weightController.dispose();
    super.dispose();
  }

  Future<void> _saveWeight() async {
    if (_weightController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your weight')),
      );
      return;
    }

    setState(() => _isLoading = true);

    final storage = await LocalStorageService.getInstance();
    await storage.addWeightEntry({
      'weight': double.parse(_weightController.text),
      'unit': _unit,
      'date': _selectedDate.toIso8601String(),
    });

    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Weight logged successfully!')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: isDark ? AppColors.darkBackgroundGradient : AppColors.lightBackgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              const CustomAppBar(title: 'Log Weight'),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSizes.paddingXXL),
                  child: Column(
                    children: [
                      // Weight Icon
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          gradient: AppColors.weightGradient,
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
                      ).animate().scale(begin: const Offset(0.5, 0.5), end: const Offset(1, 1), duration: 600.ms, curve: Curves.elasticOut),

                      const SizedBox(height: 40),

                      // Unit Toggle
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.darkCard : AppColors.lightSurface,
                          borderRadius: BorderRadius.circular(AppSizes.radiusL),
                          border: Border.all(color: isDark ? AppColors.darkDivider : AppColors.lightDivider),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: ['kg', 'lbs'].map((unit) {
                            final isSelected = _unit == unit;
                            return GestureDetector(
                              onTap: () => setState(() => _unit = unit),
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
                          }).toList(),
                        ),
                      ).animate().fadeIn(delay: 200.ms, duration: 500.ms),

                      const SizedBox(height: 30),

                      // Weight Input
                      CustomTextField(
                        label: 'Weight ($_unit)',
                        hint: 'Enter your weight',
                        controller: _weightController,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        prefixIcon: Icon(Icons.fitness_center_rounded, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary),
                      ).animate().fadeIn(delay: 300.ms, duration: 500.ms),

                      const SizedBox(height: 20),

                      // Date Picker
                      CustomDatePicker(
                        label: 'Date',
                        selectedDate: _selectedDate,
                        lastDate: DateTime.now(),
                        onDateSelected: (date) => setState(() => _selectedDate = date),
                      ).animate().fadeIn(delay: 400.ms, duration: 500.ms),

                      const SizedBox(height: 40),

                      // Save Button
                      CustomButton(
                        text: 'Save Weight',
                        onPressed: _saveWeight,
                        isLoading: _isLoading,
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
}
