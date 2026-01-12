import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/services/local_storage_service.dart';
import '../../../../shared/widgets/widgets.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Map<String, dynamic>? _userData;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final storage = await LocalStorageService.getInstance();
    setState(() => _userData = storage.userData);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: isDark ? AppColors.darkBackgroundGradient : AppColors.lightBackgroundGradient),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: CustomAppBar(
                  title: AppStrings.profile,
                  actions: [
                    IconButton(
                      onPressed: () => Navigator.pushNamed(context, AppRoutes.editProfile),
                      icon: Icon(Icons.edit_rounded, color: isDark ? AppColors.darkText : AppColors.lightText),
                    ),
                  ],
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.paddingXXL),
                  child: Column(
                    children: [
                      // Profile Header
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: AppColors.primaryGradient,
                          boxShadow: [BoxShadow(color: AppColors.primaryGradientStart.withOpacity(0.4), blurRadius: 25, offset: const Offset(0, 12))],
                        ),
                        child: const Icon(Icons.person_rounded, size: 60, color: Colors.white),
                      ).animate().scale(begin: const Offset(0.5, 0.5), end: const Offset(1, 1), duration: 600.ms, curve: Curves.elasticOut),
                      const SizedBox(height: 20),
                      Text(_userData?['name'] ?? 'User', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXXL, fontWeight: FontWeight.bold, color: isDark ? AppColors.darkText : AppColors.lightText)).animate().fadeIn(delay: 200.ms, duration: 500.ms),
                      Text(_userData?['email'] ?? 'user@example.com', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)).animate().fadeIn(delay: 300.ms, duration: 500.ms),
                      const SizedBox(height: 30),

                      // Stats Row
                      Row(
                        children: [
                          Expanded(child: _buildStatCard('Weight', '${_userData?['weight'] ?? '70'} ${_userData?['weightUnit'] ?? 'kg'}', Icons.monitor_weight_rounded, AppColors.weightColor, isDark)),
                          const SizedBox(width: 12),
                          Expanded(child: _buildStatCard('Height', '${_userData?['height'] ?? '175'} ${_userData?['heightUnit'] ?? 'cm'}', Icons.height_rounded, AppColors.secondaryGradientStart, isDark)),
                          const SizedBox(width: 12),
                          Expanded(child: _buildStatCard('BMI', '22.5', Icons.accessibility_new_rounded, AppColors.bmiColor, isDark)),
                        ],
                      ).animate().fadeIn(delay: 400.ms, duration: 500.ms),

                      const SizedBox(height: 24),

                      // Personal Info
                      GlassCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(AppStrings.personalInfo, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontL, fontWeight: FontWeight.w600, color: isDark ? AppColors.darkText : AppColors.lightText)),
                            const SizedBox(height: 16),
                            _buildInfoRow(Icons.email_outlined, 'Email', _userData?['email'] ?? '-', isDark),
                            _buildInfoRow(Icons.phone_outlined, 'Phone', _userData?['phone'] ?? '-', isDark),
                            _buildInfoRow(Icons.cake_outlined, 'Date of Birth', _userData?['dateOfBirth']?.toString().split('T')[0] ?? '-', isDark),
                            _buildInfoRow(Icons.person_outline_rounded, 'Gender', (_userData?['gender'] ?? '-').toString().toUpperCase(), isDark),
                          ],
                        ),
                      ).animate().fadeIn(delay: 500.ms, duration: 500.ms),

                      const SizedBox(height: 24),

                      // Achievements
                      GlassCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(AppStrings.achievements, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontL, fontWeight: FontWeight.w600, color: isDark ? AppColors.darkText : AppColors.lightText)),
                                TextButton(onPressed: () {}, child: Text(AppStrings.viewAll, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontS, color: AppColors.primaryGradientStart))),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _buildAchievement(Icons.local_fire_department_rounded, '7 Day\nStreak', Colors.orange, isDark),
                                _buildAchievement(Icons.water_drop_rounded, 'Hydration\nHero', AppColors.waterColor, isDark),
                                _buildAchievement(Icons.directions_walk_rounded, '10K Steps\nMaster', AppColors.stepsColor, isDark),
                                _buildAchievement(Icons.emoji_events_rounded, 'Early\nBird', Colors.amber, isDark),
                              ],
                            ),
                          ],
                        ),
                      ).animate().fadeIn(delay: 600.ms, duration: 500.ms),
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

  Widget _buildInfoRow(IconData icon, String label, String value, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primaryGradientStart, size: 20),
          const SizedBox(width: 12),
          Text(label, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
          const Spacer(),
          Text(value, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, fontWeight: FontWeight.w500, color: isDark ? AppColors.darkText : AppColors.lightText)),
        ],
      ),
    );
  }

  Widget _buildAchievement(IconData icon, String label, Color color, bool isDark) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(AppSizes.radiusL)),
          child: Icon(icon, color: color, size: 28),
        ),
        const SizedBox(height: 8),
        Text(label, textAlign: TextAlign.center, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS, color: isDark ? AppColors.darkText : AppColors.lightText)),
      ],
    );
  }
}
