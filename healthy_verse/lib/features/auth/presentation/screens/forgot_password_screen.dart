import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/widgets.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _sendCode() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _isLoading = false);

    if (mounted) {
      Navigator.pushNamed(
        context,
        AppRoutes.verifyOTP,
        arguments: _emailController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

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
              const CustomAppBar(title: AppStrings.resetPassword),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSizes.paddingXXL),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        
                        // Icon
                        Center(
                          child: Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              gradient: AppColors.primaryGradient,
                              borderRadius: BorderRadius.circular(35),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primaryGradientStart.withOpacity(0.4),
                                  blurRadius: 25,
                                  offset: const Offset(0, 12),
                                ),
                              ],
                            ),
                            child: const Icon(Icons.lock_reset_rounded, size: 60, color: Colors.white),
                          ).animate().scale(
                            begin: const Offset(0.5, 0.5),
                            end: const Offset(1, 1),
                            duration: 600.ms,
                            curve: Curves.elasticOut,
                          ),
                        ),
                        
                        const SizedBox(height: 40),
                        
                        Text(
                          'Forgot your password?',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: AppSizes.fontXXL,
                            fontWeight: FontWeight.bold,
                            color: isDark ? AppColors.darkText : AppColors.lightText,
                          ),
                        ).animate().fadeIn(delay: 200.ms, duration: 500.ms),
                        
                        const SizedBox(height: 8),
                        
                        Text(
                          AppStrings.resetPasswordSubtitle,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: AppSizes.fontM,
                            color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                          ),
                        ).animate().fadeIn(delay: 300.ms, duration: 500.ms),
                        
                        const SizedBox(height: 40),
                        
                        CustomTextField(
                          label: AppStrings.email,
                          hint: 'Enter your registered email',
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          validator: Validators.validateEmail,
                          prefixIcon: Icon(
                            Icons.email_outlined,
                            color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                          ),
                        ).animate().fadeIn(delay: 400.ms, duration: 500.ms),
                        
                        const SizedBox(height: 40),
                        
                        CustomButton(
                          text: AppStrings.sendCode,
                          onPressed: _sendCode,
                          isLoading: _isLoading,
                        ).animate().fadeIn(delay: 500.ms, duration: 500.ms),
                        
                        const SizedBox(height: 20),
                        
                        Center(
                          child: TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text(
                              'Back to Login',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: AppSizes.fontM,
                                fontWeight: FontWeight.w500,
                                color: AppColors.primaryGradientStart,
                              ),
                            ),
                          ),
                        ).animate().fadeIn(delay: 600.ms, duration: 500.ms),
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
}
