import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/constants.dart';
import '../../../../shared/widgets/widgets.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final faqs = [
      FAQ('How do I track my water intake?', 'Go to the Hydration section from the dashboard or drawer menu. You can quickly add water using the preset buttons or enter a custom amount.'),
      FAQ('How accurate is the step counter?', 'The step counter uses your device\'s built-in sensors. For best accuracy, keep your phone in your pocket or use a fitness band.'),
      FAQ('Can I sync data with other apps?', 'Currently, HealthyVerse works as a standalone app. We\'re working on integrations with popular fitness platforms.'),
      FAQ('How do I change my goals?', 'Go to Settings > Goals to customize your daily targets for steps, water intake, and other metrics.'),
      FAQ('Is my health data secure?', 'Yes! All your data is encrypted and stored securely. We never share your personal health information with third parties.'),
    ];

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: isDark ? AppColors.darkBackgroundGradient : AppColors.lightBackgroundGradient),
        child: SafeArea(
          child: Column(
            children: [
              const CustomAppBar(title: AppStrings.helpSupport),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSizes.paddingL),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Contact Options
                      Row(
                        children: [
                          Expanded(child: _buildContactCard(Icons.email_rounded, 'Email Us', 'support@healthyverse.com', AppColors.primaryGradientStart, isDark)),
                          const SizedBox(width: 12),
                          Expanded(child: _buildContactCard(Icons.chat_rounded, 'Live Chat', 'Available 24/7', AppColors.secondaryGradientStart, isDark)),
                        ],
                      ).animate().fadeIn(duration: 500.ms),

                      const SizedBox(height: 24),

                      Text('Frequently Asked Questions', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontL, fontWeight: FontWeight.w600, color: isDark ? AppColors.darkText : AppColors.lightText)).animate().fadeIn(delay: 200.ms, duration: 500.ms),
                      const SizedBox(height: 16),

                      ...faqs.asMap().entries.map((entry) {
                        return _buildFAQItem(entry.value, isDark).animate().fadeIn(delay: Duration(milliseconds: 300 + entry.key * 100), duration: 500.ms);
                      }),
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

  Widget _buildContactCard(IconData icon, String title, String subtitle, Color color, bool isDark) {
    return GlassCard(
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(AppSizes.radiusL)),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 12),
          Text(title, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, fontWeight: FontWeight.w600, color: isDark ? AppColors.darkText : AppColors.lightText)),
          Text(subtitle, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
        ],
      ),
    );
  }

  Widget _buildFAQItem(FAQ faq, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.all(AppSizes.paddingL),
        childrenPadding: const EdgeInsets.fromLTRB(AppSizes.paddingL, 0, AppSizes.paddingL, AppSizes.paddingL),
        collapsedBackgroundColor: isDark ? AppColors.darkCard : AppColors.lightSurface,
        backgroundColor: isDark ? AppColors.darkCard : AppColors.lightSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusXL)),
        collapsedShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusXL)),
        title: Text(faq.question, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, fontWeight: FontWeight.w500, color: isDark ? AppColors.darkText : AppColors.lightText)),
        iconColor: AppColors.primaryGradientStart,
        collapsedIconColor: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
        children: [Text(faq.answer, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontS, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary, height: 1.6))],
      ),
    );
  }
}

class FAQ {
  final String question;
  final String answer;
  FAQ(this.question, this.answer);
}
