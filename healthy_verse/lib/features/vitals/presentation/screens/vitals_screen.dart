import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../shared/widgets/widgets.dart';

class VitalsScreen extends StatelessWidget {
  const VitalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: isDark ? AppColors.darkBackgroundGradient : AppColors.lightBackgroundGradient,
        ),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: CustomAppBar(
                  title: AppStrings.vitals,
                  actions: [
                    IconButton(
                      onPressed: () => Navigator.pushNamed(context, AppRoutes.addVitals),
                      icon: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(AppSizes.radiusM),
                        ),
                        child: const Icon(Icons.add_rounded, color: Colors.white, size: 20),
                      ),
                    ),
                  ],
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.all(AppSizes.paddingL),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 1,
                  ),
                  delegate: SliverChildListDelegate([
                    HealthMetricCard(
                      title: AppStrings.heartRate,
                      value: '72',
                      unit: AppStrings.bpm,
                      subtitle: 'Resting',
                      icon: Icons.favorite_rounded,
                      color: AppColors.heartRateColor,
                    ).animate().fadeIn(delay: 100.ms, duration: 500.ms),
                    HealthMetricCard(
                      title: AppStrings.bloodPressure,
                      value: '120/80',
                      unit: AppStrings.mmHg,
                      subtitle: 'Normal',
                      icon: Icons.bloodtype_rounded,
                      color: AppColors.bloodPressureColor,
                    ).animate().fadeIn(delay: 200.ms, duration: 500.ms),
                    HealthMetricCard(
                      title: AppStrings.bloodSugar,
                      value: '95',
                      unit: AppStrings.mgdL,
                      subtitle: 'Fasting',
                      icon: Icons.water_drop_rounded,
                      color: AppColors.bloodSugarColor,
                    ).animate().fadeIn(delay: 300.ms, duration: 500.ms),
                    HealthMetricCard(
                      title: 'SpO2',
                      value: '98',
                      unit: '%',
                      subtitle: 'Normal',
                      icon: Icons.air_rounded,
                      color: AppColors.info,
                    ).animate().fadeIn(delay: 400.ms, duration: 500.ms),
                  ]),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.paddingL),
                  child: GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Recent Readings',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: AppSizes.fontL,
                            fontWeight: FontWeight.w600,
                            color: isDark ? AppColors.darkText : AppColors.lightText,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildReadingItem('Heart Rate', '72 bpm', 'Today, 9:30 AM', AppColors.heartRateColor, isDark),
                        _buildReadingItem('Blood Pressure', '120/80 mmHg', 'Today, 9:30 AM', AppColors.bloodPressureColor, isDark),
                        _buildReadingItem('Blood Sugar', '95 mg/dL', 'Today, 7:00 AM', AppColors.bloodSugarColor, isDark),
                      ],
                    ),
                  ).animate().fadeIn(delay: 500.ms, duration: 500.ms),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReadingItem(String title, String value, String time, Color color, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 40,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, fontWeight: FontWeight.w500, color: isDark ? AppColors.darkText : AppColors.lightText)),
                Text(time, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
              ],
            ),
          ),
          Text(value, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, fontWeight: FontWeight.w600, color: color)),
        ],
      ),
    );
  }
}
