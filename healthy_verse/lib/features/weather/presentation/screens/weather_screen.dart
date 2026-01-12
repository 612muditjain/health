import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/constants.dart';
import '../../../../shared/widgets/widgets.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: CustomAppBar(title: AppStrings.weather, showBackButton: false)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.paddingL),
              child: Column(
                children: [
                  // Current Weather Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppSizes.paddingXXL),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF4A90E2), Color(0xFF67B8DE)],
                      ),
                      borderRadius: BorderRadius.circular(AppSizes.radiusXXL),
                      boxShadow: [BoxShadow(color: const Color(0xFF4A90E2).withOpacity(0.4), blurRadius: 30, offset: const Offset(0, 15))],
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('New Delhi', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXL, fontWeight: FontWeight.w600, color: Colors.white)),
                                Text('Sunday, Jan 12', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, color: Colors.white.withOpacity(0.8))),
                              ],
                            ),
                            const Icon(Icons.location_on_rounded, color: Colors.white, size: 24),
                          ],
                        ),
                        const SizedBox(height: 30),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('28°', style: TextStyle(fontFamily: 'Poppins', fontSize: 72, fontWeight: FontWeight.w300, color: Colors.white, height: 1)),
                                Text('Feels like 30°', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, color: Colors.white.withOpacity(0.8))),
                              ],
                            ),
                            Column(
                              children: [
                                const Icon(Icons.wb_sunny_rounded, color: Colors.yellow, size: 64),
                                const SizedBox(height: 8),
                                const Text('Sunny', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontL, fontWeight: FontWeight.w500, color: Colors.white)),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.2, end: 0),

                  const SizedBox(height: 24),

                  // Weather Details
                  Row(
                    children: [
                      Expanded(child: _buildWeatherDetail('Humidity', '45%', Icons.water_drop_rounded, isDark)),
                      const SizedBox(width: 12),
                      Expanded(child: _buildWeatherDetail('Wind', '12 km/h', Icons.air_rounded, isDark)),
                      const SizedBox(width: 12),
                      Expanded(child: _buildWeatherDetail('UV Index', '6', Icons.wb_sunny_outlined, isDark)),
                    ],
                  ).animate().fadeIn(delay: 200.ms, duration: 500.ms),

                  const SizedBox(height: 24),

                  // Air Quality
                  GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Air Quality', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontL, fontWeight: FontWeight.w600, color: isDark ? AppColors.darkText : AppColors.lightText)),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(color: Colors.orange.withOpacity(0.15), borderRadius: BorderRadius.circular(AppSizes.radiusCircular)),
                              child: const Text('Moderate', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontS, fontWeight: FontWeight.w600, color: Colors.orange)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildAQIItem('PM2.5', '45', isDark),
                            _buildAQIItem('PM10', '78', isDark),
                            _buildAQIItem('O3', '32', isDark),
                            _buildAQIItem('NO2', '28', isDark),
                          ],
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 300.ms, duration: 500.ms),

                  const SizedBox(height: 24),

                  // Health Tips
                  GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Health Tips for Today', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontL, fontWeight: FontWeight.w600, color: isDark ? AppColors.darkText : AppColors.lightText)),
                        const SizedBox(height: 16),
                        _buildHealthTip(Icons.water_drop_rounded, 'Stay hydrated - drink at least 3L of water', AppColors.waterColor, isDark),
                        _buildHealthTip(Icons.wb_sunny_rounded, 'Apply sunscreen before going out', Colors.orange, isDark),
                        _buildHealthTip(Icons.directions_walk_rounded, 'Best time for outdoor exercise: 6-8 AM', AppColors.stepsColor, isDark),
                      ],
                    ),
                  ).animate().fadeIn(delay: 400.ms, duration: 500.ms),

                  const SizedBox(height: 24),

                  // 7-Day Forecast
                  GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('7-Day Forecast', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontL, fontWeight: FontWeight.w600, color: isDark ? AppColors.darkText : AppColors.lightText)),
                        const SizedBox(height: 16),
                        SizedBox(
                          height: 100,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: [
                              _buildForecastDay('Mon', Icons.wb_sunny_rounded, '28°', '18°', isDark),
                              _buildForecastDay('Tue', Icons.cloud_rounded, '26°', '17°', isDark),
                              _buildForecastDay('Wed', Icons.wb_cloudy_rounded, '25°', '16°', isDark),
                              _buildForecastDay('Thu', Icons.grain_rounded, '24°', '15°', isDark),
                              _buildForecastDay('Fri', Icons.wb_sunny_rounded, '27°', '17°', isDark),
                              _buildForecastDay('Sat', Icons.wb_sunny_rounded, '29°', '19°', isDark),
                              _buildForecastDay('Sun', Icons.cloud_rounded, '26°', '18°', isDark),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 500.ms, duration: 500.ms),

                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeatherDetail(String title, String value, IconData icon, bool isDark) {
    return GlassCard(
      padding: const EdgeInsets.all(AppSizes.paddingM),
      child: Column(
        children: [
          Icon(icon, color: AppColors.primaryGradientStart, size: 24),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontL, fontWeight: FontWeight.bold, color: isDark ? AppColors.darkText : AppColors.lightText)),
          Text(title, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
        ],
      ),
    );
  }

  Widget _buildAQIItem(String label, String value, bool isDark) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXL, fontWeight: FontWeight.bold, color: isDark ? AppColors.darkText : AppColors.lightText)),
        Text(label, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
      ],
    );
  }

  Widget _buildHealthTip(IconData icon, String tip, Color color, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(AppSizes.radiusM)),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(tip, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontS, color: isDark ? AppColors.darkText : AppColors.lightText))),
        ],
      ),
    );
  }

  Widget _buildForecastDay(String day, IconData icon, String high, String low, bool isDark) {
    return Container(
      width: 70,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard.withOpacity(0.5) : AppColors.lightSurface.withOpacity(0.5),
        borderRadius: BorderRadius.circular(AppSizes.radiusL),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(day, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
          const SizedBox(height: 8),
          Icon(icon, color: Colors.orange, size: 24),
          const SizedBox(height: 8),
          Text(high, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontS, fontWeight: FontWeight.w600, color: isDark ? AppColors.darkText : AppColors.lightText)),
          Text(low, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
        ],
      ),
    );
  }
}
