import 'package:flutter/material.dart';
import '../../../../core/constants/constants.dart';
import '../../../../shared/widgets/widgets.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: isDark ? AppColors.darkBackgroundGradient : AppColors.lightBackgroundGradient),
        child: SafeArea(
          child: Column(
            children: [
              const CustomAppBar(title: AppStrings.privacyPolicy),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSizes.paddingXXL),
                  child: GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSection('Introduction', 'Welcome to HealthyVerse. We are committed to protecting your personal information and your right to privacy.', isDark),
                        _buildSection('Information We Collect', 'We collect personal information that you voluntarily provide to us when you register on the app, including:\n\n• Name and contact information\n• Health and fitness data\n• Device information', isDark),
                        _buildSection('How We Use Your Information', 'We use your information to:\n\n• Provide and maintain our services\n• Personalize your experience\n• Send you health insights and reminders\n• Improve our app', isDark),
                        _buildSection('Data Security', 'We implement appropriate security measures to protect your personal information. Your data is encrypted and stored securely.', isDark),
                        _buildSection('Your Rights', 'You have the right to:\n\n• Access your personal data\n• Request correction of your data\n• Request deletion of your data\n• Opt-out of marketing communications', isDark),
                        _buildSection('Contact Us', 'If you have questions about this Privacy Policy, please contact us at:\n\nsupport@healthyverse.com', isDark),
                        const SizedBox(height: 16),
                        Text('Last updated: January 2026', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontL, fontWeight: FontWeight.w600, color: isDark ? AppColors.darkText : AppColors.lightText)),
          const SizedBox(height: 8),
          Text(content, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary, height: 1.6)),
        ],
      ),
    );
  }
}
