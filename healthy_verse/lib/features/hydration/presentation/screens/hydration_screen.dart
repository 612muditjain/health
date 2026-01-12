import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../shared/widgets/widgets.dart';

class HydrationScreen extends StatefulWidget {
  const HydrationScreen({super.key});

  @override
  State<HydrationScreen> createState() => _HydrationScreenState();
}

class _HydrationScreenState extends State<HydrationScreen> {
  int _waterIntake = 1500;
  final int _waterGoal = 2500;
  final List<int> _quickAddOptions = [100, 200, 250, 500];

  void _addWater(int amount) {
    setState(() => _waterIntake = (_waterIntake + amount).clamp(0, 10000));
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final progress = _waterIntake / _waterGoal;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: isDark ? AppColors.darkBackgroundGradient : AppColors.lightBackgroundGradient),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: CustomAppBar(
                  title: AppStrings.hydration,
                  actions: [
                    IconButton(
                      onPressed: () => Navigator.pushNamed(context, AppRoutes.addWater),
                      icon: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(AppSizes.radiusM)),
                        child: const Icon(Icons.add_rounded, color: Colors.white, size: 20),
                      ),
                    ),
                  ],
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.paddingXXL),
                  child: Column(
                    children: [
                      // Progress Circle
                      CircularPercentIndicator(
                        radius: 120,
                        lineWidth: 15,
                        percent: progress.clamp(0, 1),
                        center: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.water_drop_rounded, size: 40, color: AppColors.waterColor),
                            const SizedBox(height: 8),
                            Text(
                              '${(_waterIntake / 1000).toStringAsFixed(1)}L',
                              style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontHuge, fontWeight: FontWeight.bold, color: isDark ? AppColors.darkText : AppColors.lightText),
                            ),
                            Text(
                              'of ${(_waterGoal / 1000).toStringAsFixed(1)}L',
                              style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary),
                            ),
                          ],
                        ),
                        progressColor: AppColors.waterColor,
                        backgroundColor: AppColors.waterColor.withOpacity(0.2),
                        circularStrokeCap: CircularStrokeCap.round,
                        animation: true,
                        animationDuration: 1000,
                      ).animate().scale(begin: const Offset(0.5, 0.5), end: const Offset(1, 1), duration: 600.ms, curve: Curves.elasticOut),

                      const SizedBox(height: 40),

                      // Quick Add Buttons
                      Text('Quick Add', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontL, fontWeight: FontWeight.w600, color: isDark ? AppColors.darkText : AppColors.lightText)),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: _quickAddOptions.map((amount) {
                          return GestureDetector(
                            onTap: () => _addWater(amount),
                            child: Container(
                              width: 70,
                              height: 70,
                              decoration: BoxDecoration(
                                gradient: AppColors.waterGradient,
                                borderRadius: BorderRadius.circular(AppSizes.radiusXL),
                                boxShadow: [BoxShadow(color: AppColors.waterColor.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 8))],
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.water_drop_rounded, color: Colors.white, size: 20),
                                  Text('+${amount}ml', style: const TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS, fontWeight: FontWeight.w600, color: Colors.white)),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ).animate().fadeIn(delay: 300.ms, duration: 500.ms),

                      const SizedBox(height: 30),

                      // Today's Log
                      GlassCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Today's Log", style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontL, fontWeight: FontWeight.w600, color: isDark ? AppColors.darkText : AppColors.lightText)),
                            const SizedBox(height: 16),
                            _buildLogItem('9:00 AM', '250 ml', isDark),
                            _buildLogItem('11:30 AM', '500 ml', isDark),
                            _buildLogItem('1:00 PM', '250 ml', isDark),
                            _buildLogItem('3:30 PM', '500 ml', isDark),
                          ],
                        ),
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

  Widget _buildLogItem(String time, String amount, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(width: 8, height: 8, decoration: BoxDecoration(color: AppColors.waterColor, shape: BoxShape.circle)),
          const SizedBox(width: 12),
          Text(time, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
          const Spacer(),
          Text(amount, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, fontWeight: FontWeight.w600, color: AppColors.waterColor)),
        ],
      ),
    );
  }
}
