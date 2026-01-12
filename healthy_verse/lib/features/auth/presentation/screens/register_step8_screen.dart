import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/services/local_storage_service.dart';
import '../../../../shared/widgets/widgets.dart';

class RegisterStep8Screen extends StatefulWidget {
  const RegisterStep8Screen({super.key});

  @override
  State<RegisterStep8Screen> createState() => _RegisterStep8ScreenState();
}

class _RegisterStep8ScreenState extends State<RegisterStep8Screen> {
  bool _isLoading = false;
  bool _isSuccess = false;

  Future<void> _submitRegistration() async {
    setState(() => _isLoading = true);

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    
    // Save user data
    final storage = await LocalStorageService.getInstance();
    await storage.setLoggedIn(true);
    await storage.setFirstTime(false);
    await storage.setUserData({
      'name': args?['name'] ?? 'User',
      'email': args?['email'] ?? '',
      'phone': args?['phone'] ?? '',
      'dateOfBirth': args?['dateOfBirth'] ?? '',
      'gender': args?['gender'] ?? '',
      'height': args?['height'] ?? '',
      'heightUnit': args?['heightUnit'] ?? 'cm',
      'weight': args?['weight'] ?? '',
      'weightUnit': args?['weightUnit'] ?? 'kg',
      'profilePhoto': args?['profilePhoto'],
    });

    setState(() {
      _isLoading = false;
      _isSuccess = true;
    });

    // Navigate after animation
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.main, (route) => false);
    }
  }

  @override
  void initState() {
    super.initState();
    // Auto submit after a short delay
    Future.delayed(const Duration(milliseconds: 500), _submitRegistration);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    return Scaffold(
      body: Container(
        width: size.width,
        height: size.height,
        decoration: BoxDecoration(
          gradient: isDark ? AppColors.darkBackgroundGradient : AppColors.lightBackgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              const CustomAppBar(title: AppStrings.createAccount, showBackButton: false),
              _buildProgressIndicator(8, 8, isDark),
              Expanded(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSizes.paddingXXL),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (_isLoading) ...[
                          // Loading State
                          Container(
                            width: 150,
                            height: 150,
                            decoration: BoxDecoration(
                              gradient: AppColors.primaryGradient,
                              borderRadius: BorderRadius.circular(40),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primaryGradientStart.withOpacity(0.4),
                                  blurRadius: 30,
                                  offset: const Offset(0, 15),
                                ),
                              ],
                            ),
                            child: const Center(
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 3,
                              ),
                            ),
                          ).animate(onPlay: (c) => c.repeat()).shimmer(duration: 1500.ms),
                          const SizedBox(height: 40),
                          Text(
                            'Creating your account...',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: AppSizes.fontXL,
                              fontWeight: FontWeight.w600,
                              color: isDark ? AppColors.darkText : AppColors.lightText,
                            ),
                          ).animate().fadeIn(duration: 500.ms),
                          const SizedBox(height: 8),
                          Text(
                            'Please wait while we set up your profile',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: AppSizes.fontM,
                              color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                            ),
                          ).animate().fadeIn(delay: 200.ms, duration: 500.ms),
                        ] else if (_isSuccess) ...[
                          // Success State
                          Container(
                            width: 150,
                            height: 150,
                            decoration: BoxDecoration(
                              gradient: AppColors.secondaryGradient,
                              borderRadius: BorderRadius.circular(40),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.secondaryGradientStart.withOpacity(0.4),
                                  blurRadius: 30,
                                  offset: const Offset(0, 15),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.check_rounded,
                              size: 80,
                              color: Colors.white,
                            ),
                          )
                              .animate()
                              .scale(
                                begin: const Offset(0, 0),
                                end: const Offset(1, 1),
                                duration: 600.ms,
                                curve: Curves.elasticOut,
                              )
                              .then()
                              .shimmer(duration: 1000.ms, color: Colors.white.withOpacity(0.3)),
                          const SizedBox(height: 40),
                          Text(
                            'Welcome, ${args?['name'] ?? 'User'}!',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: AppSizes.fontXXL,
                              fontWeight: FontWeight.bold,
                              color: isDark ? AppColors.darkText : AppColors.lightText,
                            ),
                          ).animate().fadeIn(delay: 300.ms, duration: 500.ms),
                          const SizedBox(height: 8),
                          Text(
                            'Your account has been created successfully',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: AppSizes.fontM,
                              color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                            ),
                          ).animate().fadeIn(delay: 500.ms, duration: 500.ms),
                          const SizedBox(height: 40),
                          
                          // Summary Card
                          GlassCard(
                            child: Column(
                              children: [
                                _buildSummaryRow('Email', args?['email'] ?? '-', isDark),
                                _buildSummaryRow('Gender', args?['gender']?.toString().toUpperCase() ?? '-', isDark),
                                _buildSummaryRow('Height', '${args?['height'] ?? '-'} ${args?['heightUnit'] ?? ''}', isDark),
                                _buildSummaryRow('Weight', '${args?['weight'] ?? '-'} ${args?['weightUnit'] ?? ''}', isDark),
                              ],
                            ),
                          ).animate().fadeIn(delay: 700.ms, duration: 500.ms),
                        ],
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

  Widget _buildSummaryRow(String label, String value, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: AppSizes.fontM,
              color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: AppSizes.fontM,
              fontWeight: FontWeight.w600,
              color: isDark ? AppColors.darkText : AppColors.lightText,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator(int current, int total, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingXXL, vertical: AppSizes.paddingM),
      child: Row(
        children: List.generate(total, (index) {
          final isCompleted = index < current;
          return Expanded(
            child: Container(
              height: 4,
              margin: EdgeInsets.only(right: index < total - 1 ? 4 : 0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                gradient: isCompleted ? AppColors.primaryGradient : null,
                color: isCompleted ? null : (isDark ? AppColors.darkDivider : AppColors.lightDivider),
              ),
            ),
          );
        }),
      ),
    );
  }
}
