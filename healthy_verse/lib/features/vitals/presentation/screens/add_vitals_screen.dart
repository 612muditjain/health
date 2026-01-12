import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/constants.dart';
import '../../../../shared/widgets/widgets.dart';

class AddVitalsScreen extends StatefulWidget {
  const AddVitalsScreen({super.key});

  @override
  State<AddVitalsScreen> createState() => _AddVitalsScreenState();
}

class _AddVitalsScreenState extends State<AddVitalsScreen> {
  final _heartRateController = TextEditingController();
  final _systolicController = TextEditingController();
  final _diastolicController = TextEditingController();
  final _bloodSugarController = TextEditingController();
  bool _isFasting = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _heartRateController.dispose();
    _systolicController.dispose();
    _diastolicController.dispose();
    _bloodSugarController.dispose();
    super.dispose();
  }

  Future<void> _saveVitals() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Vitals logged successfully!')));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: isDark ? AppColors.darkBackgroundGradient : AppColors.lightBackgroundGradient),
        child: SafeArea(
          child: Column(
            children: [
              const CustomAppBar(title: 'Add Vitals'),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSizes.paddingXXL),
                  child: Column(
                    children: [
                      // Heart Rate
                      CustomTextField(
                        label: 'Heart Rate (bpm)',
                        hint: 'Enter heart rate',
                        controller: _heartRateController,
                        keyboardType: TextInputType.number,
                        prefixIcon: Icon(Icons.favorite_rounded, color: AppColors.heartRateColor),
                      ).animate().fadeIn(delay: 100.ms, duration: 500.ms),
                      const SizedBox(height: 20),

                      // Blood Pressure
                      Row(
                        children: [
                          Expanded(
                            child: CustomTextField(
                              label: 'Systolic',
                              hint: 'mmHg',
                              controller: _systolicController,
                              keyboardType: TextInputType.number,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: CustomTextField(
                              label: 'Diastolic',
                              hint: 'mmHg',
                              controller: _diastolicController,
                              keyboardType: TextInputType.number,
                            ),
                          ),
                        ],
                      ).animate().fadeIn(delay: 200.ms, duration: 500.ms),
                      const SizedBox(height: 20),

                      // Blood Sugar
                      CustomTextField(
                        label: 'Blood Sugar (mg/dL)',
                        hint: 'Enter blood sugar level',
                        controller: _bloodSugarController,
                        keyboardType: TextInputType.number,
                        prefixIcon: Icon(Icons.water_drop_rounded, color: AppColors.bloodSugarColor),
                      ).animate().fadeIn(delay: 300.ms, duration: 500.ms),
                      const SizedBox(height: 12),

                      // Fasting Toggle
                      GlassCard(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Fasting', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, color: isDark ? AppColors.darkText : AppColors.lightText)),
                            Switch(
                              value: _isFasting,
                              onChanged: (v) => setState(() => _isFasting = v),
                              activeColor: AppColors.primaryGradientStart,
                            ),
                          ],
                        ),
                      ).animate().fadeIn(delay: 400.ms, duration: 500.ms),
                      const SizedBox(height: 40),

                      CustomButton(text: 'Save Vitals', onPressed: _saveVitals, isLoading: _isLoading).animate().fadeIn(delay: 500.ms, duration: 500.ms),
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
