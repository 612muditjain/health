import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/constants.dart';
import '../../../../shared/widgets/widgets.dart';

class LogPeriodScreen extends StatefulWidget {
  const LogPeriodScreen({super.key});

  @override
  State<LogPeriodScreen> createState() => _LogPeriodScreenState();
}

class _LogPeriodScreenState extends State<LogPeriodScreen> {
  DateTime _startDate = DateTime.now();
  String _flow = 'Medium';
  final List<String> _symptoms = [];
  bool _isLoading = false;

  final List<String> _flowOptions = ['Light', 'Medium', 'Heavy'];
  final List<String> _symptomOptions = ['Cramps', 'Headache', 'Bloating', 'Fatigue', 'Mood Swings', 'Back Pain', 'Nausea', 'Acne'];

  Future<void> _savePeriod() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Period logged successfully!')));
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
              const CustomAppBar(title: 'Log Period'),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSizes.paddingXXL),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Start Date
                      CustomDatePicker(
                        label: 'Start Date',
                        selectedDate: _startDate,
                        onDateSelected: (date) => setState(() => _startDate = date),
                      ).animate().fadeIn(duration: 500.ms),

                      const SizedBox(height: 24),

                      // Flow
                      Text('Flow', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, fontWeight: FontWeight.w600, color: isDark ? AppColors.darkText : AppColors.lightText)),
                      const SizedBox(height: 12),
                      Row(
                        children: _flowOptions.map((flow) {
                          final isSelected = _flow == flow;
                          return Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => _flow = flow),
                              child: Container(
                                margin: EdgeInsets.only(right: flow != _flowOptions.last ? 12 : 0),
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                decoration: BoxDecoration(
                                  gradient: isSelected ? const LinearGradient(colors: [Colors.pink, Colors.pinkAccent]) : null,
                                  color: isSelected ? null : (isDark ? AppColors.darkCard : AppColors.lightSurface),
                                  borderRadius: BorderRadius.circular(AppSizes.radiusL),
                                  border: Border.all(color: isSelected ? Colors.transparent : (isDark ? AppColors.darkDivider : AppColors.lightDivider)),
                                ),
                                child: Column(
                                  children: [
                                    Icon(Icons.water_drop_rounded, color: isSelected ? Colors.white : Colors.pink, size: flow == 'Light' ? 16 : flow == 'Medium' ? 24 : 32),
                                    const SizedBox(height: 4),
                                    Text(flow, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontS, fontWeight: FontWeight.w500, color: isSelected ? Colors.white : (isDark ? AppColors.darkText : AppColors.lightText))),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ).animate().fadeIn(delay: 200.ms, duration: 500.ms),

                      const SizedBox(height: 24),

                      // Symptoms
                      Text('Symptoms', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, fontWeight: FontWeight.w600, color: isDark ? AppColors.darkText : AppColors.lightText)),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _symptomOptions.map((symptom) {
                          final isSelected = _symptoms.contains(symptom);
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                if (isSelected) {
                                  _symptoms.remove(symptom);
                                } else {
                                  _symptoms.add(symptom);
                                }
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                              decoration: BoxDecoration(
                                gradient: isSelected ? const LinearGradient(colors: [Colors.pink, Colors.pinkAccent]) : null,
                                color: isSelected ? null : (isDark ? AppColors.darkCard : AppColors.lightSurface),
                                borderRadius: BorderRadius.circular(AppSizes.radiusCircular),
                                border: Border.all(color: isSelected ? Colors.transparent : (isDark ? AppColors.darkDivider : AppColors.lightDivider)),
                              ),
                              child: Text(symptom, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontS, color: isSelected ? Colors.white : (isDark ? AppColors.darkText : AppColors.lightText))),
                            ),
                          );
                        }).toList(),
                      ).animate().fadeIn(delay: 300.ms, duration: 500.ms),

                      const SizedBox(height: 40),

                      CustomButton(
                        text: 'Save',
                        onPressed: _savePeriod,
                        isLoading: _isLoading,
                        gradient: const LinearGradient(colors: [Colors.pink, Colors.pinkAccent]),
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
}
