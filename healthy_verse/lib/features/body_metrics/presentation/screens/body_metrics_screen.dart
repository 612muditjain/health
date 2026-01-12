import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/utils/helpers.dart';
import '../../../../shared/widgets/widgets.dart';

class BodyMetricsScreen extends StatefulWidget {
  const BodyMetricsScreen({super.key});

  @override
  State<BodyMetricsScreen> createState() => _BodyMetricsScreenState();
}

class _BodyMetricsScreenState extends State<BodyMetricsScreen> {
  double _currentWeight = 70.0;
  double _goalWeight = 65.0;
  double _height = 175.0;
  
  double get _bmi => Helpers.calculateBMI(_currentWeight, _height);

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
                  title: AppStrings.bodyMetrics,
                  actions: [
                    IconButton(
                      onPressed: () => Navigator.pushNamed(context, AppRoutes.addWeight),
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

              // Current Stats
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.paddingL),
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildStatCard(
                          title: 'Current',
                          value: _currentWeight.toStringAsFixed(1),
                          unit: 'kg',
                          color: AppColors.weightColor,
                          isDark: isDark,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildStatCard(
                          title: 'Goal',
                          value: _goalWeight.toStringAsFixed(1),
                          unit: 'kg',
                          color: AppColors.success,
                          isDark: isDark,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildStatCard(
                          title: 'To Go',
                          value: (_currentWeight - _goalWeight).abs().toStringAsFixed(1),
                          unit: 'kg',
                          color: AppColors.primaryGradientStart,
                          isDark: isDark,
                        ),
                      ),
                    ],
                  ).animate().fadeIn(duration: 500.ms),
                ),
              ),

              // BMI Card
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingL),
                  child: GlassCard(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'BMI',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: AppSizes.fontM,
                                    color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                                  ),
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      _bmi.toStringAsFixed(1),
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: AppSizes.fontHuge,
                                        fontWeight: FontWeight.bold,
                                        color: Helpers.getBMIColor(_bmi),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Padding(
                                      padding: const EdgeInsets.only(bottom: 8),
                                      child: Text(
                                        Helpers.getBMICategory(_bmi),
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: AppSizes.fontM,
                                          fontWeight: FontWeight.w600,
                                          color: Helpers.getBMIColor(_bmi),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                color: Helpers.getBMIColor(_bmi).withOpacity(0.15),
                                borderRadius: BorderRadius.circular(AppSizes.radiusXL),
                              ),
                              child: Icon(
                                Icons.accessibility_new_rounded,
                                color: Helpers.getBMIColor(_bmi),
                                size: 40,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        _buildBMIScale(isDark),
                      ],
                    ),
                  ).animate().fadeIn(delay: 200.ms, duration: 500.ms),
                ),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 20)),

              // Weight History Chart
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingL),
                  child: GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Weight History',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: AppSizes.fontL,
                            fontWeight: FontWeight.w600,
                            color: isDark ? AppColors.darkText : AppColors.lightText,
                          ),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          height: 200,
                          child: LineChart(
                            LineChartData(
                              gridData: FlGridData(
                                show: true,
                                drawVerticalLine: false,
                                horizontalInterval: 5,
                                getDrawingHorizontalLine: (value) => FlLine(
                                  color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
                                  strokeWidth: 1,
                                ),
                              ),
                              titlesData: FlTitlesData(
                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    getTitlesWidget: (value, meta) {
                                      const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                                      if (value.toInt() < days.length) {
                                        return Padding(
                                          padding: const EdgeInsets.only(top: 8),
                                          child: Text(
                                            days[value.toInt()],
                                            style: TextStyle(
                                              fontFamily: 'Poppins',
                                              fontSize: AppSizes.fontXS,
                                              color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                                            ),
                                          ),
                                        );
                                      }
                                      return const SizedBox();
                                    },
                                  ),
                                ),
                                leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                              ),
                              borderData: FlBorderData(show: false),
                              lineBarsData: [
                                LineChartBarData(
                                  spots: const [
                                    FlSpot(0, 71.5),
                                    FlSpot(1, 71.2),
                                    FlSpot(2, 70.8),
                                    FlSpot(3, 70.5),
                                    FlSpot(4, 70.3),
                                    FlSpot(5, 70.1),
                                    FlSpot(6, 70.0),
                                  ],
                                  isCurved: true,
                                  gradient: AppColors.primaryGradient,
                                  barWidth: 3,
                                  isStrokeCapRound: true,
                                  dotData: FlDotData(
                                    show: true,
                                    getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(
                                      radius: 4,
                                      color: AppColors.primaryGradientStart,
                                      strokeWidth: 2,
                                      strokeColor: Colors.white,
                                    ),
                                  ),
                                  belowBarData: BarAreaData(
                                    show: true,
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        AppColors.primaryGradientStart.withOpacity(0.3),
                                        AppColors.primaryGradientStart.withOpacity(0.0),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 400.ms, duration: 500.ms),
                ),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required String unit,
    required Color color,
    required bool isDark,
  }) {
    return GlassCard(
      padding: const EdgeInsets.all(AppSizes.paddingM),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: AppSizes.fontXS,
              color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: AppSizes.fontXXL,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  unit,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: AppSizes.fontS,
                    color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBMIScale(bool isDark) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(flex: 185, child: Container(height: 8, decoration: BoxDecoration(color: Colors.blue, borderRadius: const BorderRadius.horizontal(left: Radius.circular(4))))),
            Expanded(flex: 65, child: Container(height: 8, color: Colors.green)),
            Expanded(flex: 50, child: Container(height: 8, color: Colors.orange)),
            Expanded(flex: 100, child: Container(height: 8, decoration: BoxDecoration(color: Colors.red, borderRadius: const BorderRadius.horizontal(right: Radius.circular(4))))),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Underweight', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
            Text('Normal', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
            Text('Overweight', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
            Text('Obese', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
          ],
        ),
      ],
    );
  }
}
