import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/utils/helpers.dart';
import '../../../../core/services/local_storage_service.dart';
import '../../../../shared/widgets/widgets.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  Map<String, dynamic>? _userData;
  int _waterIntake = 1500;
  int _waterGoal = 2500;
  int _steps = 7500;
  int _stepsGoal = 10000;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final storage = await LocalStorageService.getInstance();
    setState(() {
      _userData = storage.userData;
      _waterGoal = storage.waterGoal;
      _stepsGoal = storage.stepsGoal;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          // App Bar
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.paddingL),
              child: Row(
                children: [
                  Builder(
                    builder: (context) => GestureDetector(
                      onTap: () => Scaffold.of(context).openDrawer(),
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(AppSizes.radiusL),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryGradientStart.withOpacity(0.3),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: const Icon(Icons.menu_rounded, color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          Helpers.getGreeting(),
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: AppSizes.fontS,
                            color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                          ),
                        ),
                        Text(
                          _userData?['name'] ?? 'User',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: AppSizes.fontXL,
                            fontWeight: FontWeight.bold,
                            color: isDark ? AppColors.darkText : AppColors.lightText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, AppRoutes.notifications),
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkCard : AppColors.lightSurface,
                        borderRadius: BorderRadius.circular(AppSizes.radiusL),
                        border: Border.all(
                          color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
                        ),
                      ),
                      child: Badge(
                        label: const Text('3'),
                        child: Icon(
                          Icons.notifications_outlined,
                          color: isDark ? AppColors.darkText : AppColors.lightText,
                        ),
                      ),
                    ),
                  ),
                ],
              ).animate().fadeIn(duration: 500.ms),
            ),
          ),

          // Today's Summary Header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingL),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppStrings.todaysSummary,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: AppSizes.fontXL,
                      fontWeight: FontWeight.bold,
                      color: isDark ? AppColors.darkText : AppColors.lightText,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      AppStrings.viewAll,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: AppSizes.fontM,
                        color: AppColors.primaryGradientStart,
                      ),
                    ),
                  ),
                ],
              ).animate().fadeIn(delay: 100.ms, duration: 500.ms),
            ),
          ),

          // Main Stats Cards
          SliverToBoxAdapter(
            child: SizedBox(
              height: 180,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingL),
                children: [
                  _buildMainStatCard(
                    title: 'Steps',
                    value: Helpers.formatNumber(_steps),
                    subtitle: 'of ${Helpers.formatNumber(_stepsGoal)}',
                    icon: Icons.directions_walk_rounded,
                    gradient: AppColors.stepsGradient,
                    progress: _steps / _stepsGoal,
                    onTap: () => Navigator.pushNamed(context, AppRoutes.steps),
                  ).animate().fadeIn(delay: 200.ms, duration: 500.ms).slideX(begin: 0.2, end: 0),
                  const SizedBox(width: 16),
                  _buildMainStatCard(
                    title: 'Water',
                    value: '${(_waterIntake / 1000).toStringAsFixed(1)}L',
                    subtitle: 'of ${(_waterGoal / 1000).toStringAsFixed(1)}L',
                    icon: Icons.water_drop_rounded,
                    gradient: AppColors.waterGradient,
                    progress: _waterIntake / _waterGoal,
                    onTap: () => Navigator.pushNamed(context, AppRoutes.hydration),
                  ).animate().fadeIn(delay: 300.ms, duration: 500.ms).slideX(begin: 0.2, end: 0),
                  const SizedBox(width: 16),
                  _buildMainStatCard(
                    title: 'Calories',
                    value: '1,850',
                    subtitle: 'kcal burned',
                    icon: Icons.local_fire_department_rounded,
                    gradient: LinearGradient(colors: [AppColors.caloriesColor.withOpacity(0.8), AppColors.caloriesColor]),
                    progress: 0.65,
                    onTap: () {},
                  ).animate().fadeIn(delay: 400.ms, duration: 500.ms).slideX(begin: 0.2, end: 0),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),

          // Health Metrics Grid
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingL),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 1.1,
              ),
              delegate: SliverChildListDelegate([
                HealthMetricCard(
                  title: AppStrings.weight,
                  value: _userData?['weight'] ?? '70',
                  unit: _userData?['weightUnit'] ?? 'kg',
                  icon: Icons.monitor_weight_rounded,
                  color: AppColors.weightColor,
                  onTap: () => Navigator.pushNamed(context, AppRoutes.bodyMetrics),
                  showTrend: true,
                  trendValue: 2.5,
                  isPositiveTrend: false,
                ).animate().fadeIn(delay: 500.ms, duration: 500.ms).scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1)),
                HealthMetricCard(
                  title: AppStrings.bmi,
                  value: '22.5',
                  subtitle: 'Normal',
                  icon: Icons.accessibility_new_rounded,
                  color: AppColors.bmiColor,
                  onTap: () => Navigator.pushNamed(context, AppRoutes.bodyMetrics),
                ).animate().fadeIn(delay: 600.ms, duration: 500.ms).scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1)),
                HealthMetricCard(
                  title: AppStrings.heartRate,
                  value: '72',
                  unit: AppStrings.bpm,
                  subtitle: 'Resting',
                  icon: Icons.favorite_rounded,
                  color: AppColors.heartRateColor,
                  onTap: () => Navigator.pushNamed(context, AppRoutes.vitals),
                ).animate().fadeIn(delay: 700.ms, duration: 500.ms).scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1)),
                HealthMetricCard(
                  title: AppStrings.bloodPressure,
                  value: '120/80',
                  unit: AppStrings.mmHg,
                  subtitle: 'Normal',
                  icon: Icons.bloodtype_rounded,
                  color: AppColors.bloodPressureColor,
                  onTap: () => Navigator.pushNamed(context, AppRoutes.vitals),
                ).animate().fadeIn(delay: 800.ms, duration: 500.ms).scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1)),
              ]),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),

          // Weekly Progress Chart
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingL),
              child: GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Weekly Progress',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: AppSizes.fontL,
                            fontWeight: FontWeight.w600,
                            color: isDark ? AppColors.darkText : AppColors.lightText,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.primaryGradientStart.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(AppSizes.radiusCircular),
                          ),
                          child: Text(
                            'Steps',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: AppSizes.fontS,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryGradientStart,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 200,
                      child: BarChart(
                        BarChartData(
                          alignment: BarChartAlignment.spaceAround,
                          maxY: 15000,
                          barTouchData: BarTouchData(enabled: true),
                          titlesData: FlTitlesData(
                            show: true,
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                getTitlesWidget: (value, meta) {
                                  const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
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
              ).animate().fadeIn(delay: 900.ms, duration: 500.ms),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),

          // Quick Actions
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingL),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quick Actions',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: AppSizes.fontXL,
                      fontWeight: FontWeight.bold,
                      color: isDark ? AppColors.darkText : AppColors.lightText,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _buildQuickAction(
                          icon: Icons.add_rounded,
                          label: 'Add Water',
                          color: AppColors.waterColor,
                          onTap: () => Navigator.pushNamed(context, AppRoutes.addWater),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildQuickAction(
                          icon: Icons.monitor_weight_rounded,
                          label: 'Log Weight',
                          color: AppColors.weightColor,
                          onTap: () => Navigator.pushNamed(context, AppRoutes.addWeight),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildQuickAction(
                          icon: Icons.favorite_rounded,
                          label: 'Add Vitals',
                          color: AppColors.heartRateColor,
                          onTap: () => Navigator.pushNamed(context, AppRoutes.addVitals),
                        ),
                      ),
                    ],
                  ),
                ],
              ).animate().fadeIn(delay: 1000.ms, duration: 500.ms),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }

  Widget _buildMainStatCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required LinearGradient gradient,
    required double progress,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
        padding: const EdgeInsets.all(AppSizes.paddingL),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(AppSizes.radiusXXL),
          boxShadow: [
            BoxShadow(
              color: gradient.colors.first.withOpacity(0.4),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(AppSizes.radiusM),
                  ),
                  child: Icon(icon, color: Colors.white, size: 22),
                ),
                CircularPercentIndicator(
                  radius: 20,
                  lineWidth: 3,
                  percent: progress.clamp(0, 1),
                  backgroundColor: Colors.white.withOpacity(0.2),
                  progressColor: Colors.white,
                  center: Text(
                    '${(progress * 100).toInt()}%',
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              value,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: AppSizes.fontXXL,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              subtitle,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: AppSizes.fontXS,
                color: Colors.white.withOpacity(0.8),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: AppSizes.fontS,
                fontWeight: FontWeight.w500,
                color: Colors.white.withOpacity(0.9),
              ),
            ),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _buildBarGroup(int x, double y) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          gradient: AppColors.primaryGradient,
          width: 20,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
        ),
      ],
    );
  }

  Widget _buildQuickAction({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: GlassCard(
        padding: const EdgeInsets.all(AppSizes.paddingM),
        child: Column(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(AppSizes.radiusL),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: AppSizes.fontXS,
                fontWeight: FontWeight.w500,
                color: isDark ? AppColors.darkText : AppColors.lightText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
