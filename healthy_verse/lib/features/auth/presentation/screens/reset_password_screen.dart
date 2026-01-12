import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/widgets.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isLoading = false;
  bool _isSuccess = false;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _resetPassword() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      _isLoading = false;
      _isSuccess = true;
    });

    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (route) => false);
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
              CustomAppBar(title: AppStrings.createNewPassword, showBackButton: !_isSuccess),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSizes.paddingXXL),
                  child: _isSuccess ? _buildSuccessState(isDark) : _buildForm(isDark),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildForm(bool isDark) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          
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
              child: const Icon(Icons.password_rounded, size: 60, color: Colors.white),
            ).animate().scale(
              begin: const Offset(0.5, 0.5),
              end: const Offset(1, 1),
              duration: 600.ms,
              curve: Curves.elasticOut,
            ),
          ),
          
          const SizedBox(height: 40),
          
          Text(
            'Create new password',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: AppSizes.fontXXL,
              fontWeight: FontWeight.bold,
              color: isDark ? AppColors.darkText : AppColors.lightText,
            ),
          ).animate().fadeIn(delay: 200.ms, duration: 500.ms),
          
          const SizedBox(height: 8),
          
          Text(
            'Your new password must be different from previously used passwords',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: AppSizes.fontM,
              color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
            ),
          ).animate().fadeIn(delay: 300.ms, duration: 500.ms),
          
          const SizedBox(height: 40),
          
          CustomTextField(
            label: AppStrings.newPassword,
            hint: 'Enter new password',
            controller: _passwordController,
            obscureText: true,
            validator: Validators.validatePassword,
            prefixIcon: Icon(
              Icons.lock_outline_rounded,
              color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
            ),
          ).animate().fadeIn(delay: 400.ms, duration: 500.ms),
          
          const SizedBox(height: 20),
          
          CustomTextField(
            label: AppStrings.confirmPassword,
            hint: 'Confirm new password',
            controller: _confirmPasswordController,
            obscureText: true,
            validator: (value) => Validators.validateConfirmPassword(value, _passwordController.text),
            prefixIcon: Icon(
              Icons.lock_outline_rounded,
              color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
            ),
          ).animate().fadeIn(delay: 500.ms, duration: 500.ms),
          
          const SizedBox(height: 40),
          
          CustomButton(
            text: 'Reset Password',
            onPressed: _resetPassword,
            isLoading: _isLoading,
          ).animate().fadeIn(delay: 600.ms, duration: 500.ms),
        ],
      ),
    );
  }

  Widget _buildSuccessState(bool isDark) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 60),
        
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
          child: const Icon(Icons.check_rounded, size: 80, color: Colors.white),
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
          'Password Reset Successful!',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: AppSizes.fontXXL,
            fontWeight: FontWeight.bold,
            color: isDark ? AppColors.darkText : AppColors.lightText,
          ),
        ).animate().fadeIn(delay: 300.ms, duration: 500.ms),
        
        const SizedBox(height: 8),
        
        Text(
          'Your password has been reset successfully.\nRedirecting to login...',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: AppSizes.fontM,
            color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
          ),
        ).animate().fadeIn(delay: 500.ms, duration: 500.ms),
      ],
    );
  }
}
