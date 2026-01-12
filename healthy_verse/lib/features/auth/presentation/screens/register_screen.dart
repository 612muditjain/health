import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/widgets.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _continue() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.pushNamed(
      context,
      AppRoutes.registerStep2,
      arguments: {
        'name': _nameController.text,
        'email': _emailController.text,
        'password': _passwordController.text,
      },
    );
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
          gradient: isDark
              ? AppColors.darkBackgroundGradient
              : AppColors.lightBackgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // App Bar
              const CustomAppBar(
                title: AppStrings.createAccount,
              ),

              // Progress Indicator
              _buildProgressIndicator(1, 8, isDark),

              // Form
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSizes.paddingXXL),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Step 1 of 8',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: AppSizes.fontS,
                            color: AppColors.primaryGradientStart,
                            fontWeight: FontWeight.w600,
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 500.ms),

                        const SizedBox(height: 8),

                        Text(
                          'Personal Information',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: AppSizes.fontXXL,
                            fontWeight: FontWeight.bold,
                            color: isDark ? AppColors.darkText : AppColors.lightText,
                          ),
                        )
                            .animate()
                            .fadeIn(delay: 100.ms, duration: 500.ms)
                            .slideX(begin: -0.1, end: 0, delay: 100.ms, duration: 500.ms),

                        const SizedBox(height: 8),

                        Text(
                          'Enter your basic details to get started',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: AppSizes.fontM,
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary,
                          ),
                        )
                            .animate()
                            .fadeIn(delay: 200.ms, duration: 500.ms),

                        const SizedBox(height: 30),

                        // Full Name
                        CustomTextField(
                          label: AppStrings.fullName,
                          hint: 'Enter your full name',
                          controller: _nameController,
                          validator: Validators.validateName,
                          textCapitalization: TextCapitalization.words,
                          prefixIcon: Icon(
                            Icons.person_outline_rounded,
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary,
                          ),
                        )
                            .animate()
                            .fadeIn(delay: 300.ms, duration: 500.ms)
                            .slideY(begin: 0.1, end: 0, delay: 300.ms, duration: 500.ms),

                        const SizedBox(height: 20),

                        // Email
                        CustomTextField(
                          label: AppStrings.email,
                          hint: 'Enter your email',
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          validator: Validators.validateEmail,
                          prefixIcon: Icon(
                            Icons.email_outlined,
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary,
                          ),
                        )
                            .animate()
                            .fadeIn(delay: 400.ms, duration: 500.ms)
                            .slideY(begin: 0.1, end: 0, delay: 400.ms, duration: 500.ms),

                        const SizedBox(height: 20),

                        // Password
                        CustomTextField(
                          label: AppStrings.password,
                          hint: 'Create a password',
                          controller: _passwordController,
                          obscureText: true,
                          validator: Validators.validatePassword,
                          prefixIcon: Icon(
                            Icons.lock_outline_rounded,
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary,
                          ),
                        )
                            .animate()
                            .fadeIn(delay: 500.ms, duration: 500.ms)
                            .slideY(begin: 0.1, end: 0, delay: 500.ms, duration: 500.ms),

                        const SizedBox(height: 20),

                        // Confirm Password
                        CustomTextField(
                          label: AppStrings.confirmPassword,
                          hint: 'Confirm your password',
                          controller: _confirmPasswordController,
                          obscureText: true,
                          validator: (value) => Validators.validateConfirmPassword(
                            value,
                            _passwordController.text,
                          ),
                          prefixIcon: Icon(
                            Icons.lock_outline_rounded,
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary,
                          ),
                        )
                            .animate()
                            .fadeIn(delay: 600.ms, duration: 500.ms)
                            .slideY(begin: 0.1, end: 0, delay: 600.ms, duration: 500.ms),

                        const SizedBox(height: 12),

                        // Password Requirements
                        _buildPasswordRequirements(isDark)
                            .animate()
                            .fadeIn(delay: 700.ms, duration: 500.ms),

                        const SizedBox(height: 40),

                        // Continue Button
                        CustomButton(
                          text: AppStrings.continueText,
                          onPressed: _continue,
                          icon: const Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.white,
                          ),
                          iconAfterText: true,
                        )
                            .animate()
                            .fadeIn(delay: 800.ms, duration: 500.ms)
                            .slideY(begin: 0.1, end: 0, delay: 800.ms, duration: 500.ms),

                        const SizedBox(height: 20),

                        // Login Link
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              AppStrings.alreadyHaveAccount,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: AppSizes.fontM,
                                color: isDark
                                    ? AppColors.darkTextSecondary
                                    : AppColors.lightTextSecondary,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: Text(
                                AppStrings.login,
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: AppSizes.fontM,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primaryGradientStart,
                                ),
                              ),
                            ),
                          ],
                        )
                            .animate()
                            .fadeIn(delay: 900.ms, duration: 500.ms),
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

  Widget _buildProgressIndicator(int current, int total, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.paddingXXL,
        vertical: AppSizes.paddingM,
      ),
      child: Row(
        children: List.generate(total, (index) {
          final isCompleted = index < current;
          final isCurrent = index == current - 1;
          return Expanded(
            child: Container(
              height: 4,
              margin: EdgeInsets.only(right: index < total - 1 ? 4 : 0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                gradient: isCompleted || isCurrent
                    ? AppColors.primaryGradient
                    : null,
                color: isCompleted || isCurrent
                    ? null
                    : (isDark ? AppColors.darkDivider : AppColors.lightDivider),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildPasswordRequirements(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.paddingL),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkCard.withOpacity(0.5)
            : AppColors.lightSurface.withOpacity(0.5),
        borderRadius: BorderRadius.circular(AppSizes.radiusL),
        border: Border.all(
          color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Password must contain:',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: AppSizes.fontS,
              fontWeight: FontWeight.w600,
              color: isDark ? AppColors.darkText : AppColors.lightText,
            ),
          ),
          const SizedBox(height: 8),
          _buildRequirement('At least 8 characters', isDark),
          _buildRequirement('One uppercase letter', isDark),
          _buildRequirement('One lowercase letter', isDark),
          _buildRequirement('One number', isDark),
          _buildRequirement('One special character (!@#\$%^&*)', isDark),
        ],
      ),
    );
  }

  Widget _buildRequirement(String text, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        children: [
          Icon(
            Icons.check_circle_outline_rounded,
            size: 16,
            color: isDark
                ? AppColors.darkTextSecondary
                : AppColors.lightTextSecondary,
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: AppSizes.fontXS,
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.lightTextSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
