import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/constants.dart';
import '../../../../shared/widgets/widgets.dart';

class AddWaterScreen extends StatefulWidget {
  const AddWaterScreen({super.key});

  @override
  State<AddWaterScreen> createState() => _AddWaterScreenState();
}

class _AddWaterScreenState extends State<AddWaterScreen> {
  int _amount = 250;
  bool _isLoading = false;

  Future<void> _saveWater() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Water intake logged!')));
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
              const CustomAppBar(title: 'Add Water'),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.paddingXXL),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 150,
                        height: 150,
                        decoration: BoxDecoration(
                          gradient: AppColors.waterGradient,
                          borderRadius: BorderRadius.circular(40),
                          boxShadow: [BoxShadow(color: AppColors.waterColor.withOpacity(0.4), blurRadius: 30, offset: const Offset(0, 15))],
                        ),
                        child: const Icon(Icons.water_drop_rounded, size: 80, color: Colors.white),
                      ).animate().scale(begin: const Offset(0.5, 0.5), end: const Offset(1, 1), duration: 600.ms, curve: Curves.elasticOut),
                      const SizedBox(height: 40),
                      Text('$_amount ml', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontDisplay, fontWeight: FontWeight.bold, color: AppColors.waterColor)),
                      const SizedBox(height: 30),
                      SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          activeTrackColor: AppColors.waterColor,
                          inactiveTrackColor: AppColors.waterColor.withOpacity(0.2),
                          thumbColor: AppColors.waterColor,
                          overlayColor: AppColors.waterColor.withOpacity(0.2),
                          trackHeight: 8,
                        ),
                        child: Slider(
                          value: _amount.toDouble(),
                          min: 50,
                          max: 1000,
                          divisions: 19,
                          onChanged: (v) => setState(() => _amount = v.toInt()),
                        ),
                      ).animate().fadeIn(delay: 300.ms, duration: 500.ms),
                      const SizedBox(height: 20),
                      Wrap(
                        spacing: 12,
                        children: [100, 200, 250, 500, 750, 1000].map((v) {
                          final isSelected = _amount == v;
                          return GestureDetector(
                            onTap: () => setState(() => _amount = v),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                gradient: isSelected ? AppColors.waterGradient : null,
                                color: isSelected ? null : (isDark ? AppColors.darkCard : AppColors.lightSurface),
                                borderRadius: BorderRadius.circular(AppSizes.radiusCircular),
                                border: Border.all(color: isSelected ? Colors.transparent : (isDark ? AppColors.darkDivider : AppColors.lightDivider)),
                              ),
                              child: Text('${v}ml', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontS, fontWeight: FontWeight.w600, color: isSelected ? Colors.white : (isDark ? AppColors.darkText : AppColors.lightText))),
                            ),
                          );
                        }).toList(),
                      ).animate().fadeIn(delay: 400.ms, duration: 500.ms),
                      const Spacer(),
                      CustomButton(text: 'Add Water', onPressed: _saveWater, isLoading: _isLoading, gradient: AppColors.waterGradient).animate().fadeIn(delay: 500.ms, duration: 500.ms),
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
