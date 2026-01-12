import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../../core/services/local_storage_service.dart';
import '../../../../shared/widgets/widgets.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: isDark ? AppColors.darkBackgroundGradient : AppColors.lightBackgroundGradient),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(child: CustomAppBar(title: AppStrings.settings)),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.paddingL),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Appearance
                      Text(AppStrings.appearance, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, fontWeight: FontWeight.w600, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)).animate().fadeIn(duration: 500.ms),
                      const SizedBox(height: 12),
                      GlassCard(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(color: AppColors.primaryGradientStart.withOpacity(0.15), borderRadius: BorderRadius.circular(AppSizes.radiusM)),
                                  child: Icon(isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded, color: AppColors.primaryGradientStart, size: 20),
                                ),
                                const SizedBox(width: 12),
                                Text(AppStrings.darkMode, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, color: isDark ? AppColors.darkText : AppColors.lightText)),
                              ],
                            ),
                            Switch(value: isDark, onChanged: (_) => themeProvider.toggleTheme(), activeColor: AppColors.primaryGradientStart),
                          ],
                        ),
                      ).animate().fadeIn(delay: 100.ms, duration: 500.ms),

                      const SizedBox(height: 24),

                      // Account
                      Text('Account', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, fontWeight: FontWeight.w600, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)).animate().fadeIn(delay: 200.ms, duration: 500.ms),
                      const SizedBox(height: 12),
                      _buildSettingItem(Icons.lock_outline_rounded, AppStrings.changePassword, () => Navigator.pushNamed(context, AppRoutes.changePassword), isDark).animate().fadeIn(delay: 300.ms, duration: 500.ms),
                      _buildSettingItem(Icons.notifications_outlined, AppStrings.notifications_, () {}, isDark, trailing: Switch(value: true, onChanged: (_) {}, activeColor: AppColors.primaryGradientStart)).animate().fadeIn(delay: 400.ms, duration: 500.ms),

                      const SizedBox(height: 24),

                      // Support
                      Text('Support', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, fontWeight: FontWeight.w600, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)).animate().fadeIn(delay: 500.ms, duration: 500.ms),
                      const SizedBox(height: 12),
                      _buildSettingItem(Icons.privacy_tip_outlined, AppStrings.privacyPolicy, () => Navigator.pushNamed(context, AppRoutes.privacyPolicy), isDark).animate().fadeIn(delay: 600.ms, duration: 500.ms),
                      _buildSettingItem(Icons.help_outline_rounded, AppStrings.helpSupport, () => Navigator.pushNamed(context, AppRoutes.helpSupport), isDark).animate().fadeIn(delay: 700.ms, duration: 500.ms),
                      _buildSettingItem(Icons.feedback_outlined, AppStrings.feedback, () => Navigator.pushNamed(context, AppRoutes.feedback), isDark).animate().fadeIn(delay: 800.ms, duration: 500.ms),

                      const SizedBox(height: 24),

                      // About
                      Text(AppStrings.about, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, fontWeight: FontWeight.w600, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)).animate().fadeIn(delay: 900.ms, duration: 500.ms),
                      const SizedBox(height: 12),
                      GlassCard(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(AppSizes.radiusM)),
                                  child: const Icon(Icons.info_outline_rounded, color: Colors.white, size: 20),
                                ),
                                const SizedBox(width: 12),
                                Text('App Version', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, color: isDark ? AppColors.darkText : AppColors.lightText)),
                              ],
                            ),
                            Text(AppStrings.appVersion, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
                          ],
                        ),
                      ).animate().fadeIn(delay: 1000.ms, duration: 500.ms),

                      const SizedBox(height: 30),

                      // Logout Button
                      CustomButton(
                        text: AppStrings.logout,
                        type: ButtonType.outline,
                        textColor: AppColors.error,
                        onPressed: () async {
                          final storage = await LocalStorageService.getInstance();
                          await storage.logout();
                          if (context.mounted) {
                            Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (route) => false);
                          }
                        },
                        icon: const Icon(Icons.logout_rounded, color: AppColors.error),
                      ).animate().fadeIn(delay: 1100.ms, duration: 500.ms),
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

  Widget _buildSettingItem(IconData icon, String title, VoidCallback onTap, bool isDark, {Widget? trailing}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: GlassCard(
        onTap: onTap,
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(color: AppColors.primaryGradientStart.withOpacity(0.15), borderRadius: BorderRadius.circular(AppSizes.radiusM)),
              child: Icon(icon, color: AppColors.primaryGradientStart, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(title, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, color: isDark ? AppColors.darkText : AppColors.lightText))),
            trailing ?? Icon(Icons.arrow_forward_ios_rounded, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary, size: 16),
          ],
        ),
      ),
    );
  }
}
