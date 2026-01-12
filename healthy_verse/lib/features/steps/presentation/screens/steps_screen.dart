import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/utils/helpers.dart';
import '../../../../shared/widgets/widgets.dart';

class StepsScreen extends StatelessWidget {
  const StepsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    const steps = 7500;
    const goal = 10000;
    final progress = steps / goal;
    final calories = Helpers.calculateCaloriesFromSteps(steps, 70);
    final distance = Helpers.calculateDistanceFromSteps(steps);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: isDark ? AppColors.darkBackgroundGradient : AppColors.lightBackgroundGradient),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(child: CustomAppBar(title: AppStrings.stepsTracker)),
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
                            Icon(Icons.directions_walk_rounded, size: 40, color: AppColors.stepsColor),
                            const SizedBox(height: 8),
                            Text(Helpers.formatNumber(steps), style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontHuge, fontWeight: FontWeight.bold, color: isDark ? AppColors.darkText : AppColors.lightText)),
                            Text('of ${Helpers.formatNumber(goal)}', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
                          ],
                        ),
                        progressColor: AppColors.stepsColor,
                        backgroundColor: AppColors.stepsColor.withOpacity(0.2),
                        circularStrokeCap: CircularStrokeCap.round,
                        animation: true,
                        animationDuration: 1000,
                      ).animate().scale(begin: const Offset(0.5, 0.5), end: const Offset(1, 1), duration: 600.ms, curve: Curves.elasticOut),

                      const SizedBox(height: 30),

                      // Stats Row
                      Row(
                        children: [
                          Expanded(child: _buildStatCard('Distance', '${distance.toStringAsFixed(2)} km', Icons.straighten_rounded, AppColors.primaryGradientStart, isDark)),
                          const SizedBox(width: 12),
                          Expanded(child: _buildStatCard('Calories', '$calories kcal', Icons.local_fire_department_rounded, AppColors.caloriesColor, isDark)),
                          const SizedBox(width: 12),
                          Expanded(child: _buildStatCard('Time', '45 min', Icons.timer_rounded, AppColors.info, isDark)),
                        ],
                      ).animate().fadeIn(delay: 300.ms, duration: 500.ms),

                      const SizedBox(height: 30),

                      // Weekly Chart
                      GlassCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('This Week', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontL, fontWeight: FontWeight.w600, color: isDark ? AppColors.darkText : AppColors.lightText)),
                            const SizedBox(height: 20),
                            SizedBox(
                              height: 180,
                              child: BarChart(
                                BarChartData(
                                  alignment: BarChartAlignment.spaceAround,
                                  maxY: 15000,
                                  barTouchData: BarTouchData(enabled: true),
                                  titlesData: FlTitlesData(
                                    bottomTitles: AxisTitles(
                                      sideTitles: SideTitles(
                                        showTitles: true,
                                        getTitlesWidget: (value, meta) {
                                          const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                                          return Padding(
                                            padding: const EdgeInsets.only(top: 8),
                                            child: Text(days[value.toInt()], style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
                                          );
                                        },
                                      ),
                                    ),
                                    leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                  ),
                                  borderData: FlBorderData(show: false),
                                  gridData: const FlGridData(show: false),
                                  barGroups: [
                                    _buildBarGroup(0, 8500),
                                    _buildBarGroup(1, 10200),
                                    _buildBarGroup(2, 7800),
                                    _buildBarGroup(3, 12000),
                                    _buildBarGroup(4, 9500),
                                    _buildBarGroup(5, 11000),
                                    _buildBarGroup(6, 7500),
                                  ],
                                ),
                              ),
                            ),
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

  Widget _buildStatCard(String title, String value, IconData icon, Color color, bool isDark) {
    return GlassCard(
      padding: const EdgeInsets.all(AppSizes.paddingM),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, fontWeight: FontWeight.bold, color: isDark ? AppColors.darkText : AppColors.lightText)),
          Text(title, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
        ],
      ),
    );
  }

  BarChartGroupData _buildBarGroup(int x, double y) {
    return BarChartGroupData(
      x: x,
      barRods: [BarChartRodData(toY: y, gradient: AppColors.stepsGradient, width: 16, borderRadius: const BorderRadius.vertical(top: Radius.circular(6)))],
    );
  }
}
